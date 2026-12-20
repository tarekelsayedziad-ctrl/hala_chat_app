import 'package:flutter/material.dart';
import 'conversationscreen.dart';
import 'profile_screen.dart';

class ChatItemData {
  final String initial;
  final String name;
  final String message;
  final String time;
  final Color avatarBg;
  final Color avatarText;
  final int unreadCount;
  final bool isOnline;
  final bool isGroup;

  const ChatItemData({
    required this.initial,
    required this.name,
    required this.message,
    required this.time,
    required this.avatarBg,
    required this.avatarText,
    required this.unreadCount,
    required this.isOnline,
    required this.isGroup,
  });
}

class ChatsListScreen extends StatefulWidget {
  const ChatsListScreen({super.key});

  @override
  State<ChatsListScreen> createState() => _ChatsListScreenState();
}

class _ChatsListScreenState extends State<ChatsListScreen> {
  int _selectedFilterIndex = 0;
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final List<String> filters = isArabic
        ? ['الكل', 'غير مقروءة', 'المجموعات']
        : ['All', 'Unread', 'Groups'];

    final List<ChatItemData> chats = [
      ChatItemData(
        initial: isArabic ? 'ع' : 'O',
        name: isArabic ? 'عمر حسن' : 'Omar Hassan',
        message: isArabic ? 'نشوفك الساعة 7 إذن!' : 'See you at 7 then!',
        time: '10:42',
        avatarBg: const Color(0xFFDCEAFB),
        avatarText: const Color(0xFF1E3A5F),
        unreadCount: 2,
        isOnline: true,
        isGroup: false,
      ),
      ChatItemData(
        initial: isArabic ? 'م' : 'F',
        name: isArabic ? 'مجموعة دراسة فلاتر' : 'Flutter Study Group',
        message: isArabic
            ? 'منى: مين خلّص المهمة 3؟'
            : 'Mona: who finished task 3?',
        time: '09:15',
        avatarBg: const Color(0xFFD7F0EA),
        avatarText: const Color(0xFF0A4D46),
        unreadCount: 5,
        isOnline: false,
        isGroup: true,
      ),
      ChatItemData(
        initial: isArabic ? 'ل' : 'L',
        name: isArabic ? 'لينا محمود' : 'Lina Mahmoud',
        message: isArabic ? 'شكراً جزيلاً' : 'Thanks a lot',
        time: isArabic ? 'أمس' : 'Yesterday',
        avatarBg: const Color(0xFFFBE1E1),
        avatarText: const Color(0xFF7D2E2E),
        unreadCount: 0,
        isOnline: true,
        isGroup: false,
      ),
      ChatItemData(
        initial: isArabic ? 'ي' : 'Y',
        name: isArabic ? 'يوسف عادل' : 'Youssef Adel',
        message: isArabic ? 'أنت: أرسلت الملف' : 'You: Sent the file',
        time: isArabic ? 'أمس' : 'Yesterday',
        avatarBg: const Color(0xFFF8E0C0),
        avatarText: const Color(0xFF7A4B16),
        unreadCount: 0,
        isOnline: false,
        isGroup: false,
      ),
      ChatItemData(
        initial: isArabic ? 'م' : 'M',
        name: isArabic ? 'منى إبراهيم' : 'Mona Ibrahim',
        message: isArabic ? 'رسالة صوتية' : 'Voice message',
        time: isArabic ? 'الإثنين' : 'Mon',
        avatarBg: const Color(0xFFEBE2F8),
        avatarText: const Color(0xFF4F2F7F),
        unreadCount: 0,
        isOnline: false,
        isGroup: false,
      ),
      ChatItemData(
        initial: isArabic ? 'ك' : 'K',
        name: isArabic ? 'كريم نبيل' : 'Karim Nabil',
        message: isArabic ? 'تمام، اتفقنا' : 'Okay, deal',
        time: isArabic ? 'الأحد' : 'Sun',
        avatarBg: const Color(0xFFE6ECEF),
        avatarText: const Color(0xFF2F3E46),
        unreadCount: 0,
        isOnline: false,
        isGroup: false,
      ),
    ];

    final List<ChatItemData> filteredChats = chats.where((chat) {
      if (_selectedFilterIndex == 1) return chat.unreadCount > 0;
      if (_selectedFilterIndex == 2) return chat.isGroup;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F5),
      floatingActionButton: _selectedNavIndex == 0
          ? FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF0A4D46),
        foregroundColor: Colors.white,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Icon(Icons.add_rounded, size: 28),
      )
          : null,
      body: SafeArea(
        child: _selectedNavIndex == 2
            ? const ProfileBody()
            : Column(
          children: [

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isArabic ? 'المحادثات' : 'Chats',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF102A27),
                    ),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF8E0C0),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      isArabic ? 'س' : 'S',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5C3A10),
                      ),
                    ),
                  ),
                ],
              ),
            ),


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                decoration: InputDecoration(
                  hintText:
                  isArabic ? 'ابحث في المحادثات' : 'Search chats',
                  hintStyle: const TextStyle(
                    color: Color(0xFF6B7F7C),
                    fontSize: 15,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF4F6461),
                    size: 22,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 12),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide:
                    const BorderSide(color: Color(0xFFE5ECEB)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: Color(0xFF0A4D46),
                      width: 1.2,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),


            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final bool isSelected = _selectedFilterIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedFilterIndex = index;
                      });
                    },
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 18),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF0A4D46)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: isSelected
                            ? null
                            : Border.all(
                          color: const Color(0xFFDDE5E4),
                        ),
                      ),
                      child: Text(
                        filters[index],
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF102A27),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),


            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 80),
                itemCount: filteredChats.length,
                itemBuilder: (context, index) {
                  final chat = filteredChats[index];
                  return _ChatTile(chat: chat);
                },
              ),
            ),
          ],
        ),
      ),


      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Color(0xFFE5ECEB), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedNavIndex,
          onTap: (index) {
            setState(() {
              _selectedNavIndex = index;
            });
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

class _ChatTile extends StatelessWidget {
  final ChatItemData chat;

  const _ChatTile({required this.chat});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ConversationScreen(chat: chat),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: chat.avatarBg,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    chat.initial,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: chat.avatarText,
                    ),
                  ),
                ),
                if (chat.isOnline)
                  PositionedDirectional(
                    bottom: 0,
                    end: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: const Color(0xFF149E75),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFF3F6F5),
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF102A27),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    chat.message,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF5A6E6B),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat.time,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: chat.unreadCount > 0
                        ? FontWeight.w600
                        : FontWeight.normal,
                    color: chat.unreadCount > 0
                        ? const Color(0xFF0A4D46)
                        : const Color(0xFF6B7F7C),
                  ),
                ),
                const SizedBox(height: 6),
                if (chat.unreadCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFF0A4D46),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${chat.unreadCount}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  )
                else
                  const SizedBox(height: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}