import 'package:family_app/core/design_system/design_system.dart';
import 'package:family_app/features/auth/ui/view_models/login_view_model.dart';
import 'package:family_app/features/profile/domain/models/profile_failure.dart';
import 'package:family_app/features/profile/ui/view_models/my_profile_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(myProfileProvider);

    final c = context.colors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SsLogo(size: 28),
            SizedBox(width: SsSpacing.s8),
            Text('Swapsitters'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(loginViewModelProvider.notifier).signOut();
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: const EdgeInsets.all(SsSpacing.screen),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  switch (profile) {
                    AsyncData(:final value) => Text(
                        'Welcome, ${value.fullName}',
                        style: textTheme.headlineMedium,
                      ),
                    AsyncError(:final error) => Text(
                        error is ProfileFailure
                            ? error.message
                            : 'Something went wrong',
                        style: textTheme.bodyLarge?.copyWith(color: c.berry),
                      ),
                    AsyncLoading() => const Align(
                        alignment: Alignment.centerLeft,
                        child: CircularProgressIndicator(),
                      ),
                  },
                  const SizedBox(height: SsSpacing.s24),
                  Container(
                    padding: const EdgeInsets.all(SsSpacing.s24),
                    decoration: BoxDecoration(
                      color: c.surface,
                      borderRadius: BorderRadius.circular(SsRadius.card),
                      border: Border.all(color: c.line),
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.event_available_outlined,
                            size: 40, color: c.sage),
                        const SizedBox(height: SsSpacing.s12),
                        Text('No swaps yet', style: textTheme.titleMedium),
                        const SizedBox(height: SsSpacing.s4),
                        Text(
                          'Your upcoming care swaps will show here.',
                          textAlign: TextAlign.center,
                          style:
                              textTheme.bodyMedium?.copyWith(color: c.muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
