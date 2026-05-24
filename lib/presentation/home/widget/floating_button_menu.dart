import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lab_flutter/presentation/home/controller/home_controller.dart';
import 'package:lab_flutter/theme/app_theme.dart';


class FloatingButtonMenu extends GetView<HomeController> {
  const FloatingButtonMenu({super.key});

  @override
  Widget build(BuildContext context) {
     return Positioned(
      left: 20,
      right: 20,
      bottom: 18,
      child: Obx(
        () => DecoratedBox(
          decoration: BoxDecoration(
            color: AppTheme.pokeballRed,
            borderRadius: BorderRadius.circular(26),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 24,
                offset: Offset(0, 14),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: _BottomItem(
                    selected: controller.selectedTab.value == 0,
                    icon: Icons.home_rounded,
                    label: 'Home',
                    onTap: () => controller.selectTab(0),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _BottomItem(
                    selected: controller.selectedTab.value == 1,
                    icon: Icons.favorite_rounded,
                    label: 'Favoritos',
                    onTap: () => controller.selectTab(1),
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



class _BottomItem extends StatelessWidget {
  const _BottomItem({
    required this.selected,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? AppTheme.electricYellow
              : AppTheme.pokeballRed.withAlpha(10),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: selected ? Colors.white : AppTheme.shell,),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: selected ? Colors.white : AppTheme.shell,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
