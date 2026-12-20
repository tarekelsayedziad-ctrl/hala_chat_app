import 'package:flutter/material.dart';
import 'chats_list_screen.dart';

class ProfileScreen extends StatelessWidget {
  final ChatItemData? chat;

  const ProfileScreen({super.key, this.chat});

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3F6F5),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF102A27),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ProfileBody(chat: chat),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Color(0xFFE5ECEB), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: 2,
          onTap: (index) {
            if (index != 2) {
              Navigator.popUntil(context, (route) => route.isFirst);
            }
          },
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: const Color(0xFF0A4D46),
          unselectedItemColor: const Color(0xFF5A6E6B),
          selectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.chat_bubble_outline_rounded),
              label: isArabic ? 'المحادثات' : 'Chats',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.people_outline_rounded),
              label: isArabic ? 'جهات الاتصال' : 'Contacts',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline_rounded),
              label: isArabic ? 'حسابي' : 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileBody extends StatefulWidget {
  final ChatItemData? chat;

  const ProfileBody({super.key, this.chat});

  @override
  State<ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<ProfileBody> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final String initial = widget.chat?.initial ?? (isArabic ? 'س' : 'S');
    final String name =
        widget.chat?.name ?? (isArabic ? 'سارة أحمد' : 'Sara Ahmed');
    final Color avatarBg = widget.chat?.avatarBg ?? const Color(0xFFF3D5B5);
    final Color avatarText = widget.chat?.avatarText ?? const Color(0xFF5C3A10);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            isArabic ? 'حسابي' : 'Profile',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF102A27),
            ),
          ),

          const SizedBox(height: 18),


          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE5ECEB)),
            ),
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 82,
                      height: 82,
                      decoration: BoxDecoration(
                        color: avatarBg,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        initial,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: avatarText,
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      bottom: 2,
                      end: 2,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A4D46),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2.5),
                        ),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          size: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF102A27),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'sara@example.com',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF6B7F7C),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD7F0EA),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircleAvatar(
                        radius: 4,
                        backgroundColor: Color(0xFF149E75),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        isArabic ? 'متاح' : 'Available',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0A4D46),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),


          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE5ECEB)),
            ),
            child: Column(
              children: [
                _ProfileOptionTile(
                  icon: Icons.edit_outlined,
                  title: isArabic ? 'تعديل الملف الشخصي' : 'Edit profile',
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFF6B7F7C),
                  ),
                  onTap: () {},
                ),
                const Divider(height: 1, color: Color(0xFFE5ECEB)),
                _ProfileOptionTile(
                  icon: Icons.language_rounded,
                  title: isArabic ? 'اللغة' : 'Language',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isArabic ? 'العربية' : 'English',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6B7F7C),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: Color(0xFF6B7F7C),
                      ),
                    ],
                  ),
                  onTap: () {},
                ),
                const Divider(height: 1, color: Color(0xFFE5ECEB)),
                _ProfileOptionTile(
                  icon: Icons.notifications_none_rounded,
                  title: isArabic ? 'الإشعارات' : 'Notifications',
                  trailing: Checkbox(
                    value: _notificationsEnabled,
                    activeColor: const Color(0xFF0A4D46),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    onChanged: (val) {
                      setState(() {
                        _notificationsEnabled = val ?? false;
                      });
                    },
                  ),
                  onTap: () {
                    setState(() {
                      _notificationsEnabled = !_notificationsEnabled;
                    });
                  },
                ),
                const Divider(height: 1, color: Color(0xFFE5ECEB)),
                _ProfileOptionTile(
                  icon: Icons.dark_mode_outlined,
                  title: isArabic ? 'الوضع الداكن' : 'Dark mode',
                  trailing: Checkbox(
                    value: _darkModeEnabled,
                    activeColor: const Color(0xFF0A4D46),
                    side: const BorderSide(color: Color(0xFF9FB0AD)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    onChanged: (val) {
                      setState(() {
                        _darkModeEnabled = val ?? false;
                      });
                    },
                  ),
                  onTap: () {
                    setState(() {
                      _darkModeEnabled = !_darkModeEnabled;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),


          SizedBox(
            width: double.infinity,
            height: 52,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              icon: const Icon(
                Icons.logout_rounded,
                size: 20,
                color: Color(0xFFC0392B),
              ),
              label: Text(
                isArabic ? 'تسجيل الخروج' : 'Log out',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFC0392B),
                ),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                side: const BorderSide(color: Color(0xFFF2C6C2)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget trailing;
  final VoidCallback onTap;

  const _ProfileOptionTile({
    required this.icon,
    required this.title,
    required this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22,
              color: const Color(0xFF0A4D46),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF102A27),
                ),
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}