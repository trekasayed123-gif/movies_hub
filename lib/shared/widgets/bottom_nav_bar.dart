
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../cubit/nav_cubit.dart';


class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  static const items = [
    {'icon': Icons.home_filled, 'label': 'Home'},
    {'icon': Icons.search, 'label': 'Search'},
    {'icon': Icons.settings, 'label': 'Settings'},
    {'icon': Icons.category_outlined, 'label': 'Category'},
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavCubit, NavState>(
      builder: (context, state) {
        return Container(
          height: 70,
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: Colors.white12, width: 0.5)),
          ),
          child: Row(
            children: List.generate(items.length, (i) {
              final chosen = i == state.index;
              final color = chosen ? AppColors.cyan : AppColors.textSecondary;
              return Expanded(
                child: InkWell(
                  onTap: () => context.read<NavCubit>().changePage(i),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(items[i]['icon'] as IconData, color: color),
                      const SizedBox(height: 2),
                      Text(
                        items[i]['label'] as String,
                        style: TextStyle(color: color, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}