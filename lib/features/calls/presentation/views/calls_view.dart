import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:sawa/features/calls/presentation/widgets/call_tile.dart';

enum CallType { incoming, outgoing, missed }

class CallModel {
  final String name;
  final String time;
  final CallType type;

  const CallModel({required this.name, required this.time, required this.type});
}

class CallsView extends StatelessWidget {
  const CallsView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // Example data - usually this comes from a Provider or Bloc
    final List<CallModel> history = List.generate(
      20,
      (index) => CallModel(
        name: "Contact $index",
        time: "March 7, 10:${index}0 PM",
        type: index % 3 == 0 ? CallType.missed : CallType.incoming,
      ),
    );

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: const Text("Calls"),
          pinned: true,
          backgroundColor: colors.surfaceContainerHigh,
          actions: [
            IconButton(
              icon: const Icon(IconsaxPlusLinear.search_normal_1),
              onPressed: () {},
            ),
          ],
        ),

        /// Action Buttons Header
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionBtn(icon: IconsaxPlusLinear.call, label: "Call"),
                _ActionBtn(icon: IconsaxPlusLinear.calculator, label: "Keypad"),
                _ActionBtn(icon: IconsaxPlusLinear.lovely, label: "Favorites"),
              ],
            ),
          ),
        ),

        /// Recent Section Title
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          sliver: SliverToBoxAdapter(
            child: Text(
              "Recent",
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ),

        /// Call History List
        SliverList.builder(
          itemCount: history.length,
          itemBuilder: (context, index) => CallTile(call: history[index]),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }
}

/// Internal helper for the header buttons
class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionBtn({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton.filledTonal(
          onPressed: () {},
          icon: Icon(icon),
          padding: const EdgeInsets.all(16),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}
