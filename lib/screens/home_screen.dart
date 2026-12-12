import 'package:flutter/material.dart';

import 'rule_form_screen.dart';
import '../services/call_blocker_service.dart';
import 'allowed_numbers_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  int _ruleCount = 0;
  int _blockedCallCount = 0;
  int _allowedNumberCount = 0;
  bool _loading = true;

  bool _roleHeld = false;
  bool _checkingRole = true;
  bool _requestingRole = false;

  bool _contactsGranted = false;
  bool _checkingContacts = true;
  bool _requestingContacts = false;

  bool _phoneStateGranted = false;
  bool _checkingPhoneState = true;
  bool _requestingPhoneState = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    _loadData();
    _checkPermissions();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkPermissions();
    }
  }

  Future<void> _loadData() async {
    try {
      final results = await Future.wait([
        CallBlockerService.getRules(),
        CallBlockerService.getBlockedCalls(),
        CallBlockerService.getAllowedNumbers(),
      ]);

      final rules = results[0];
      final blockedCalls = results[1];
      final allowedNumbers = results[2];

      if (!mounted) return;

      setState(() {
        _ruleCount = rules.length;
        _blockedCallCount = blockedCalls.length;
        _allowedNumberCount = allowedNumbers.length;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _loading = false);

      _showMessage('Veriler yüklenemedi: $e');
    }
  }

  Future<void> _checkPermissions() async {
    try {
      final contacts = await CallBlockerService.hasContactsPermission();

      final phoneState = await CallBlockerService.hasPhoneStatePermission();

      if (!mounted) return;

      setState(() {
        _contactsGranted = contacts;
        _phoneStateGranted = phoneState;
        _checkingContacts = false;
        _checkingPhoneState = false;
      });

      if (contacts && phoneState) {
        await _checkRoleStatus();
      } else {
        setState(() {
          _roleHeld = false;
          _checkingRole = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _checkingContacts = false;
        _checkingPhoneState = false;
        _checkingRole = false;
      });

      _showMessage('İzin durumu kontrol edilemedi: $e');
    }
  }

  Future<void> _checkRoleStatus() async {
    try {
      final result = await CallBlockerService.isCallScreeningRoleHeld();

      if (!mounted) return;

      setState(() {
        _roleHeld = result;
        _checkingRole = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _checkingRole = false;
        _roleHeld = false;
      });

      _showMessage('Arama filtreleme rolü kontrol edilemedi: $e');
    }
  }

  Future<bool> _showContactsExplanation() async {
    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.contacts_outlined,
            size: 40,
            color: Colors.blue,
          ),
          title: const Text('Kişiler izni gerekli'),
          content: const Text(
            'CallBlocker uygulamasının çift SIM kartlı '
            'telefonlarda arama filtreleme hizmetinin '
            'doğru çalışabilmesi için Kişiler iznine '
            'ihtiyacı vardır.\n\n'
            'Bu izin, uygulamanın Android tarafından '
            'sağlanan arama filtreleme mekanizmasıyla '
            'uyumlu çalışması amacıyla istenmektedir.\n\n'
            'İzniniz olmadan arama engelleme özelliği '
            'çalışmayabilir.\n\n'
            'Devam ettiğinizde Android izin ekranı açılacaktır.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Şimdi değil'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Devam et'),
            ),
          ],
        );
      },
    );

    return approved == true;
  }

  Future<void> _requestContacts() async {
    if (_requestingContacts || _contactsGranted) return;

    final approved = await _showContactsExplanation();

    if (approved != true || !mounted) return;

    setState(() => _requestingContacts = true);

    try {
      await CallBlockerService.requestContactsPermission();

      await Future.delayed(const Duration(milliseconds: 500));

      final granted = await CallBlockerService.hasContactsPermission();

      if (!mounted) return;

      setState(() {
        _contactsGranted = granted;
      });

      if (granted) {
        _showMessage('Kişiler izni başarıyla verildi.');

        await _checkRoleStatus();
      } else {
        _showMessage('Kişiler izni verilmedi.');
      }
    } catch (e) {
      if (!mounted) return;

      _showMessage('Kişiler izni alınamadı: $e');
    } finally {
      if (mounted) {
        setState(() => _requestingContacts = false);
      }
    }
  }

  Future<void> _requestPhoneState() async {
    if (_requestingPhoneState || _phoneStateGranted) return;

    setState(() => _requestingPhoneState = true);

    try {
      await CallBlockerService.requestPhoneStatePermission();

      if (!mounted) return;

      final granted = await CallBlockerService.hasPhoneStatePermission();

      setState(() {
        _phoneStateGranted = granted;
      });

      _showMessage(
        granted
            ? 'Telefon durumu izni başarıyla verildi.'
            : 'Telefon durumu izni verilmedi.',
      );

      if (granted && _contactsGranted) {
        await _checkRoleStatus();
      }
    } catch (e) {
      if (!mounted) return;
      _showMessage('Telefon izni alınamadı: $e');
    } finally {
      if (mounted) {
        setState(() => _requestingPhoneState = false);
      }
    }
  }

  Future<void> _enableBlocking() async {
    if (!_contactsGranted) {
      await _requestContacts();
      return;
    }

    if (!_phoneStateGranted) {
      await _requestPhoneState();
      return;
    }

    if (_requestingRole || _roleHeld) return;

    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(Icons.shield_outlined, size: 40, color: Colors.blue),
          title: const Text('Arama engellemeyi etkinleştir'),
          content: const Text(
            'CallBlocker uygulamasının gelen aramaları '
            'oluşturduğunuz engelleme kurallarına göre '
            'kontrol edebilmesi için Android arama '
            'filtreleme rolüne ihtiyacı vardır.\n\n'
            'Devam ettiğinizde Android tarafından sunulan '
            'resmi rol ekranı açılacaktır.\n\n'
            'İstediğiniz zaman bu rolü geri alabilirsiniz.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Devam et'),
            ),
          ],
        );
      },
    );

    if (approved != true || !mounted) return;

    setState(() => _requestingRole = true);

    try {
      final granted = await CallBlockerService.requestCallScreeningRole();

      if (!mounted) return;

      setState(() {
        _roleHeld = granted;
      });

      _showMessage(
        granted
            ? 'Arama filtreleme rolü etkinleştirildi.'
            : 'Arama filtreleme rolü verilmedi.',
      );
    } catch (e) {
      if (!mounted) return;

      _showMessage('İzin isteği başarısız: $e');
    } finally {
      if (mounted) {
        setState(() => _requestingRole = false);
      }
    }
  }

  void refresh() {
    _loadData();
    _checkPermissions();
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _buildPermissionCard() {
    if (_checkingContacts || _checkingPhoneState || _checkingRole) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Row(
            children: [
              SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              SizedBox(width: 16),
              Expanded(child: Text('İzin durumları kontrol ediliyor...')),
            ],
          ),
        ),
      );
    }

    if (!_contactsGranted) {
      return Card(
        color: Colors.orange.withValues(alpha: 0.10),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.contacts_outlined, color: Colors.orange),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Kişiler izni gerekli',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'Çift SIM kartlı telefonlarda arama '
                'filtreleme hizmetinin çalışması için '
                'Kişiler iznini etkinleştirmeniz gerekiyor.',
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _requestingContacts ? null : _requestContacts,
                  icon: _requestingContacts
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.contacts),
                  label: Text(
                    _requestingContacts
                        ? 'İşlem yapılıyor...'
                        : 'Kişiler İznini Ver',
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (!_phoneStateGranted) {
      return Card(
        color: Colors.orange.withValues(alpha: 0.10),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.phone_android, color: Colors.orange),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Telefon durumu izni gerekli',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'Çift SIM kartlı telefonlarda SIM abonelik '
                'bilgilerini kontrol edebilmek için telefon '
                'durumu iznini etkinleştirmelisiniz.',
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _requestingPhoneState ? null : _requestPhoneState,
                  icon: _requestingPhoneState
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.phone_android),
                  label: Text(
                    _requestingPhoneState
                        ? 'İşlem yapılıyor...'
                        : 'Telefon Durumu İznini Ver',
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_roleHeld) {
      return Card(
        color: Colors.green.withValues(alpha: 0.10),
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.verified_user, color: Colors.green, size: 30),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Arama engelleme etkin',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Kişiler izni ve Android arama filtreleme '
                      'rolü etkin.',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      color: Colors.orange.withValues(alpha: 0.10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.shield_outlined, color: Colors.orange),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Engelleme henüz etkin değil',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Kişiler izni mevcut. Arama engelleme '
              'özelliğini kullanabilmek için Android '
              'arama filtreleme rolünü etkinleştirin.',
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _requestingRole ? null : _enableBlocking,
                icon: _requestingRole
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.shield),
                label: Text(
                  _requestingRole
                      ? 'İşlem yapılıyor...'
                      : 'Engellemeyi Etkinleştir',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.shield, color: Colors.blue),
            SizedBox(width: 10),
            Text('CallBlocker'),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.wait([_loadData(), _checkPermissions()]);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildPermissionCard(),

            const SizedBox(height: 20),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,
              children: [
                _StatCard(
                  icon: Icons.shield,
                  title: 'Engelleme kuralları',
                  value: _loading ? '...' : '$_ruleCount',
                ),
                _StatCard(
                  icon: Icons.phone_disabled,
                  title: 'Engellenen aramalar',
                  value: _loading ? '...' : '$_blockedCallCount',
                ),
                _StatCard(
                  icon: Icons.verified_user,
                  title: 'İzin verilen numaralar',
                  value: _loading ? '...' : '$_allowedNumberCount',
                ),
              ],
            ),

            const SizedBox(height: 24),

            Text('Hızlı işlemler', style: theme.textTheme.titleLarge),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: const Icon(Icons.add_circle_outline),
                title: const Text('Yeni engelleme kuralı ekle'),
                subtitle: const Text('Yeni numara şablonu oluştur'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RuleFormScreen(),
                    ),
                  ).then((_) => _loadData());
                },
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.verified_user_outlined,
                  color: Colors.green,
                ),
                title: const Text('İzin verilen numaralar'),
                subtitle: const Text(
                  'Güvenilir numaraları yönet ve engellemeden muaf tut.',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final result = await Navigator.push<bool>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AllowedNumbersScreen(),
                    ),
                  );

                  if (!mounted) return;

                  if (result == true) {
                    await _loadData();
                  } else {
                    await _loadData();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: Colors.blue),
            const SizedBox(height: 10),
            Text(value, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
