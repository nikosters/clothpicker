part of '../../main.dart';

class _ChatGptAccountSection extends ConsumerStatefulWidget {
  const _ChatGptAccountSection();

  @override
  ConsumerState<_ChatGptAccountSection> createState() =>
      _ChatGptAccountSectionState();
}

class _ChatGptAccountSectionState
    extends ConsumerState<_ChatGptAccountSection> {
  bool _waiting = false;
  bool _signingOut = false;

  void _message(String message) {
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _signIn({CodexAuthTokens? enableFor}) async {
    final service = ref.read(codexAuthServiceProvider);
    setState(() => _waiting = true);
    try {
      final accounts = await service.sessions.accounts();
      if (!mounted) return;
      ChatGptAccount? selected;
      if (enableFor != null) {
        selected = accounts.singleWhere(
          (e) => e.clientId == enableFor.clientId,
        );
      } else if (accounts.isNotEmpty) {
        final active = ref.read(codexTokensProvider).asData?.value;
        final choice = await showModalBottomSheet<String>(
          context: context,
          useSafeArea: true,
          showDragHandle: true,
          builder: (context) => ListView(
            shrinkWrap: true,
            children: [
              for (final account in accounts)
                ListTile(
                  title: Text(account.label),
                  trailing: account.clientId == active?.clientId
                      ? const Icon(Icons.check)
                      : null,
                  onTap: () => Navigator.pop(context, account.clientId),
                ),
              ListTile(
                leading: const Icon(Icons.add),
                title: const Text('Add account or workspace'),
                onTap: () => Navigator.pop(context, ''),
              ),
            ],
          ),
        );
        if (choice == null || !mounted) return;
        if (choice.isNotEmpty) {
          selected = accounts.singleWhere((e) => e.clientId == choice);
        }
      }
      final session = await service.signIn(
        account: selected,
        enablePlan: enableFor != null,
      );
      if (!mounted) return;
      if (!session.canUsePlan) {
        _message('Signed in. Enable plan usage to use AI features.');
      } else if (await service.sessions.showWelcomeOnce() && mounted) {
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Your ChatGPT plan is connected'),
            content: const Text(
              'Classification, fit analysis and outfit suggestions use your ChatGPT plan. You can review usage and set limits in ChatGPT settings.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Got it'),
              ),
            ],
          ),
        );
      } else {
        _message('Signed in with ChatGPT.');
      }
    } on ChatGptAuthException catch (error) {
      _message(error.message);
    } catch (_) {
      _message(
        'Could not sign in with ChatGPT. Check your browser and connection, then try again.',
      );
    } finally {
      if (mounted) setState(() => _waiting = false);
    }
  }

  Future<void> _signOut() async {
    setState(() => _signingOut = true);
    try {
      if (!await ref.read(codexAuthServiceProvider).signOut()) {
        _message(
          'Signed out locally. Disconnect Clothpicker in ChatGPT settings to confirm revocation.',
        );
      }
    } catch (_) {
      _message('Could not finish signing out. Please try again.');
    } finally {
      if (mounted) setState(() => _signingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(codexTokensProvider);
    final tokens = auth.asData?.value;
    final busy = _waiting || _signingOut || auth.isLoading;
    final enable = tokens != null && !tokens.canUsePlan;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('ChatGPT', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        if (auth.hasError)
          const Text('Could not read your secure sign-in. Try again.')
        else if (tokens != null)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              ChatGptAccount(
                tokens.clientId,
                tokens.subject,
                tokens.email,
              ).label,
            ),
            subtitle: Text(enable ? 'Plan usage is off' : 'Plan usage enabled'),
            trailing: TextButton(
              onPressed: busy ? null : _signOut,
              child: Text(_signingOut ? 'Signing out…' : 'Sign out'),
            ),
          )
        else
          const Text(
            'Use your ChatGPT plan to classify clothes, analyze fit and suggest outfits. Approve plan usage in your browser.',
          ),
        const SizedBox(height: 12),
        if (_waiting)
          OutlinedButton(
            onPressed: ref.read(codexAuthServiceProvider).cancelSignIn,
            child: const Text('Cancel sign-in'),
          )
        else ...[
          if (enable)
            FilledButton(
              onPressed: busy ? null : () => _signIn(enableFor: tokens),
              child: const Text('Enable ChatGPT plan usage'),
            ),
          if (tokens == null)
            FilledButton(
              onPressed: busy ? null : () => _signIn(),
              child: const Text('Continue with ChatGPT'),
            )
          else
            OutlinedButton(
              onPressed: busy ? null : () => _signIn(),
              child: const Text('Switch account or sign in again'),
            ),
        ],
        if (tokens != null)
          TextButton(
            onPressed: () async {
              try {
                if (!await launchUrl(
                  Uri.parse('https://chatgpt.com/settings/usage'),
                  mode: LaunchMode.externalApplication,
                )) {
                  _message('Open Usage in ChatGPT settings.');
                }
              } catch (_) {
                _message('Open Usage in ChatGPT settings.');
              }
            },
            child: const Text('Manage usage in ChatGPT'),
          ),
      ],
    );
  }
}
