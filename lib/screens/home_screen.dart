import 'package:flutter/material.dart';
import 'package:callblocker/l10n/app_localizations.dart';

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

      if (!mounted) return;

      setState(() {
        _ruleCount = results[0].length;
        _blockedCallCount = results[1].length;
        _allowedNumberCount = results[2].length;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => _loading = false);

      final l10n = AppLocalizations.of(context)!;
      _showMessage('${l10n.dataLoadError}: $e');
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

      _showMessage('${AppLocalizations.of(context)!.permissionCheckError}: $e');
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

      _showMessage('${AppLocalizations.of(context)!.roleCheckError}: $e');
    }
  }

  Future<bool> _showContactsExplanation() async {
    final l10n = AppLocalizations.of(context)!;

    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        scrollable: true,
        icon: const Icon(Icons.contacts_outlined, size: 40, color: Colors.blue),
        title: Text(l10n.contactsExplanationTitle),
        content: Text(l10n.contactsExplanation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.notNow),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.continueButton),
          ),
        ],
      ),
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

      setState(() => _contactsGranted = granted);

      _showMessage(
        granted
            ? AppLocalizations.of(context)!.contactsPermissionGranted
            : AppLocalizations.of(context)!.contactsPermissionDenied,
      );

      if (granted && _phoneStateGranted) {
        await _checkRoleStatus();
      }
    } catch (e) {
      if (!mounted) return;

      _showMessage(
        '${AppLocalizations.of(context)!.contactsPermissionError}: $e',
      );
    } finally {
      if (mounted) {
        setState(() => _requestingContacts = false);
      }
    }
  }

  Future<void> _requestPhoneState() async {
    if (_requestingPhoneState || _phoneStateGranted) return;

    final l10n = AppLocalizations.of(context)!;

    setState(() => _requestingPhoneState = true);

    try {
      await CallBlockerService.requestPhoneStatePermission();

      if (!mounted) return;

      final granted = await CallBlockerService.hasPhoneStatePermission();

      if (!mounted) return;

      setState(() => _phoneStateGranted = granted);

      _showMessage(
        granted ? l10n.phonePermissionGranted : l10n.phonePermissionDenied,
      );

      if (granted && _contactsGranted) {
        await _checkRoleStatus();
      }
    } catch (e) {
      if (!mounted) return;

      _showMessage('${l10n.phonePermissionError}: $e');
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

    final l10n = AppLocalizations.of(context)!;

    final approved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        scrollable: true,
        icon: const Icon(Icons.shield_outlined, size: 40, color: Colors.blue),
        title: Text(l10n.roleExplanationTitle),
        content: Text(l10n.roleExplanation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.continueButton),
          ),
        ],
      ),
    );

    if (approved != true || !mounted) return;

    setState(() => _requestingRole = true);

    try {
      final granted = await CallBlockerService.requestCallScreeningRole();

      if (!mounted) return;

      setState(() => _roleHeld = granted);

      _showMessage(granted ? l10n.roleGranted : l10n.roleDenied);
    } catch (e) {
      if (!mounted) return;

      _showMessage('${l10n.permissionRequestError}: $e');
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

    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(SnackBar(content: Text(message)));
  }

  Widget _buildPermissionCard() {
    final l10n = AppLocalizations.of(context)!;

    if (_checkingContacts || _checkingPhoneState || _checkingRole) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(width: 16),
              Expanded(child: Text(l10n.permissionChecking)),
            ],
          ),
        ),
      );
    }

    if (!_contactsGranted) {
      return _permissionCard(
        icon: Icons.contacts_outlined,
        title: l10n.contactsPermissionRequired,
        description: l10n.contactsPermissionDescription,
        buttonText: l10n.grantContactsPermission,
        loading: _requestingContacts,
        onPressed: _requestContacts,
      );
    }

    if (!_phoneStateGranted) {
      return _permissionCard(
        icon: Icons.phone_android,
        title: l10n.phonePermissionRequired,
        description: l10n.phonePermissionDescription,
        buttonText: l10n.grantPhonePermission,
        loading: _requestingPhoneState,
        onPressed: _requestPhoneState,
      );
    }

    if (_roleHeld) {
      return Card(
        color: Colors.green.withValues(alpha: 0.10),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.verified_user, color: Colors.green, size: 30),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.blockingEnabled,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(l10n.blockingEnabledDescription),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return _permissionCard(
      icon: Icons.shield_outlined,
      title: l10n.blockingNotEnabled,
      description: l10n.blockingNotEnabledDescription,
      buttonText: l10n.enableBlocking,
      loading: _requestingRole,
      onPressed: _enableBlocking,
    );
  }

  Widget _permissionCard({
    required IconData icon,
    required String title,
    required String description,
    required String buttonText,
    required bool loading,
    required VoidCallback onPressed,
  }) {
    return Card(
      color: Colors.orange.withValues(alpha: 0.10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.orange),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(description),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: loading ? null : onPressed,
                icon: loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(icon),
                label: Text(
                  loading
                      ? AppLocalizations.of(context)!.processing
                      : buttonText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  // Bu bölüm HomeScreenState sınıfının içine gelmeli.
  // İlk parçadaki son } karakterini kaldırıp burayı onun yerine ekle.

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
                  'assets/icons/callblocker.png',
                  width: 50,height: 50,
                  fit: BoxFit.contain,
                ),
            const SizedBox(width: 10),
            Text(l10n.appName),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.wait([_loadData(), _checkPermissions()]);
        },
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              children: [
                _buildPermissionCard(),
                const SizedBox(height: 20),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final isSmall = constraints.maxWidth < 375;

                    final cards = [
                      _StatCard(
                        imagePath: 'assets/icons/spamcall.png',
                        title: l10n.blockingRules,
                        value: _loading ? '...' : '$_ruleCount',
                      ),
                      _StatCard(
                        imagePath: 'assets/icons/blockedcall.png',
                        title: l10n.blockedCalls,
                        value: _loading ? '...' : '$_blockedCallCount',
                      ),
                      _StatCard(
                        imagePath: 'assets/icons/safecall.png',
                        title: l10n.allowedNumbersCount,
                        value: _loading ? '...' : '$_allowedNumberCount',
                      ),
                    ];

                    if (isSmall) {
                      return Column(
                        children: [
                          for (int i = 0; i < cards.length; i++) ...[
                            if (i > 0) const SizedBox(height: 12),
                            cards[i],
                          ],
                        ],
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (int i = 0; i < cards.length; i++) ...[
                          if (i > 0) const SizedBox(width: 8),
                          Expanded(child: cards[i]),
                        ],
                      ],
                    );
                  },
                ),

                const SizedBox(height: 24),

                Text(l10n.quickActions, style: theme.textTheme.titleLarge),

                const SizedBox(height: 10),

                Card(
                  child: ListTile(
                    leading: Image.asset(
                  'assets/icons/add-red.png',
                  width: 50,height: 50,
                  fit: BoxFit.contain,
                ),
                    title: Text(l10n.addRule),
                    subtitle: Text(l10n.addRuleSubtitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RuleFormScreen(),
                        ),
                      ).then((_) => _loadData());
                    },
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: Image.asset(
                  'assets/icons/add-green.png',
                  width: 50,height: 50,
                  fit: BoxFit.contain,
                ),
                    title: Text(l10n.allowedNumbers),
                    subtitle: Text(l10n.addAllowedNumberSubtitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AllowedNumbersScreen(),
                        ),
                      );

                      if (!mounted) return;
                      await _loadData();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String value;

  const _StatCard({
    required this.imagePath,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 125),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(imagePath,width: 50,height: 50,fit: BoxFit.contain),
              const SizedBox(height: 10),
              Text(
                value,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 6),
              Text(
                title,
                textAlign: TextAlign.center,
                softWrap: true,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
