import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double height;
  final bool isSettings;
  final void Function()? onToggle;
  String title;
  bool isleading;

  CustomAppBar({
    super.key,
    this.height = kToolbarHeight,
    this.isSettings = false,
    this.onToggle,
    this.title = "MediTrack",
    this.isleading = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actionsPadding: EdgeInsets.all(15),
      forceMaterialTransparency: true,
      leading: isleading
          ? InkWell(
              onTap: () {
                context.pop();
              },
              child: Icon(Icons.cancel_outlined),
            )
          : SizedBox(),
      title: Text(title),
      centerTitle: true,
      actions: isSettings
          ? []
          : [
              InkWell(
                onTap: () {
                  print("theme changed");
                },
                child: Icon(Icons.dark_mode_outlined),
              ),
            ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
