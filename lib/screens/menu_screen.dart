import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../utils/format.dart';
import '../widgets/net_image.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  Future<void> _openOrder(BuildContext context) async {
    final placed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _OrderSheet(),
    );
    if (placed == true && context.mounted) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 700),
                curve: Curves.elasticOut,
                builder: (context, v, child) =>
                    Transform.scale(scale: v, child: child),
                child: const Icon(Icons.check_circle,
                    color: Colors.green, size: 80),
              ),
              const SizedBox(height: 12),
              Text('Order placed!',
                  style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: 4),
              const Text(
                'Your meal will be ready in about 10 minutes.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Done'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final s = AppState.instance;
        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                child: Text(
                  'Cafeteria',
                  style: text.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: Text("Today's menu  •  Pay with M-Pesa",
                    style: text.bodyMedium),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  itemCount: meals.length,
                  itemBuilder: (context, i) => _MealCard(meals[i]),
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 250),
                child: s.cartCount == 0
                    ? const SizedBox(width: double.infinity)
                    : Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                        child: SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: FilledButton.icon(
                            onPressed: () => _openOrder(context),
                            icon: const Icon(Icons.shopping_bag_outlined),
                            label: Text(
                              'View order  •  ${s.cartCount} '
                              '${s.cartCount == 1 ? 'item' : 'items'}  •  '
                              '${kes(s.cartTotal)}',
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MealCard extends StatelessWidget {
  const _MealCard(this.meal);

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final s = AppState.instance;
    final qty = s.qty(meal.id);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          NetImage(meal.imageUrl, width: 104, height: 112),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal.name,
                    style: text.titleSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    meal.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        kes(meal.price),
                        style: text.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const Spacer(),
                      if (qty == 0)
                        FilledButton.tonal(
                          onPressed: () => s.addMeal(meal.id),
                          child: const Text('Add'),
                        )
                      else
                        Row(
                          children: [
                            IconButton.filledTonal(
                              visualDensity: VisualDensity.compact,
                              onPressed: () => s.removeMeal(meal.id),
                              icon: const Icon(Icons.remove),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Text('$qty', style: text.titleMedium),
                            ),
                            IconButton.filled(
                              visualDensity: VisualDensity.compact,
                              onPressed: () => s.addMeal(meal.id),
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderSheet extends StatefulWidget {
  const _OrderSheet();

  @override
  State<_OrderSheet> createState() => _OrderSheetState();
}

class _OrderSheetState extends State<_OrderSheet> {
  bool _loading = false;

  Future<void> _place() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    AppState.instance.checkout();
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    final text = Theme.of(context).textTheme;
    final entries = s.cart.entries.toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your order',
              style: text.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          for (final e in entries)
            Builder(builder: (context) {
              final meal = meals.firstWhere((m) => m.id == e.key);
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Expanded(child: Text('${e.value} x ${meal.name}')),
                    Text(kes(meal.price * e.value)),
                  ],
                ),
              );
            }),
          const Divider(height: 24),
          Row(
            children: [
              Text('Total', style: text.titleMedium),
              const Spacer(),
              Text(
                kes(s.cartTotal),
                style:
                    text.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: _loading ? null : _place,
              child: _loading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : const Text('Place order (pay with M-Pesa)'),
            ),
          ),
        ],
      ),
    );
  }
}
