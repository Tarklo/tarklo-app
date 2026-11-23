import 'package:material_ui/material_ui.dart';
import 'desktop/profile_page_desktop.dart';
import 'mobile/profile_page_mobile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Simple responsive switch
    if (MediaQuery.of(context).size.width > 600) {
      return const ProfilePageDesktop();
    } else {
      return const ProfilePageMobile();
    }
  }
}
