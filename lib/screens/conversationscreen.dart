import 'package:flutter/material.dart';
import 'chats_list_screen.dart';
import 'profile_screen.dart';

class _MessageModel {
  final String text;
  final String time;
  final bool isMe;

  _MessageModel({
    required this.text,
    required this.time,
    required this.isMe,
  });
}

class ConversationScreen extends StatefulWidget {
  final ChatItemData chat;

  const ConversationScreen({super.key, required this.chat});

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> {
  final TextEditingController _messageController = TextEditingController();
  late List<_MessageModel> _messages;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';
      _messages = [
        _MessageModel(
          text: isArabic
              ? 'أهلاً! خلّصت شاشة تسجيل الدخول؟'
              : 'Hey! Did you finish the login screen?',
          time: '10:30',
          isMe: false,
        ),
        _MessageModel(
          text: isArabic
              ? 'أيوه، وربطتها بـ Firebase Auth كمان'
              : 'Yes, and I hooked it up to Firebase Auth too',
          time: '10:31',
          isMe: true,
        ),
        _MessageModel(
          text: isArabic
              ? 'رائع! باقي شاشة المحادثات'
              : 'Nice! Only the chats screen is left',
          time: '10:33',
          isMe: false,
        ),
        _MessageModel(
          text: isArabic
              ? 'هشتغل عليها الليلة إن شاء الله'
              : "I'll work on it tonight",
          time: '10:35',
          isMe: true,
        ),
        _MessageModel(
          text: isArabic
              ? 'تمام، نراجعها سوا بكرة؟'
              : 'Cool, review it together tomorrow?',
          time: '10:40',
          isMe: false,
        ),
        _MessageModel(
          text: isArabic ? 'نشوفك الساعة 7 إذن!' : 'See you at 7 then!',
          time: '10:42',
          isMe: true,
        ),
      ];
      _isInitialized = true;
    }
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final now = TimeOfDay.now();
    final formattedTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    setState(() {
      _messages.add(
        _MessageModel(
          text: text,
          time: formattedTime,
          isMe: true,
        ),
      );
    });
    _messageController.clear();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFFEAF1EF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF102A27),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),

        title: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfileScreen(chat: widget.chat),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            child: Row(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: widget.chat.avatarBg,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        widget.chat.initial,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: widget.chat.avatarText,
                        ),
                      ),
                    ),
                    if (widget.chat.isOnline)
                      PositionedDirectional(
                        bottom: 0,
                        end: 0,
                        child: Container(
                          width: 11,
                          height: 11,
                          decoration: BoxDecoration(
                            color: const Color(0xFF149E75),
                            shape: BoxShape.circle,
                            border:
                            Border.all(color: Colors.white, width: 1.8),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.chat.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF102A27),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isArabic ? 'يكتب الآن...' : 'typing...',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF149E75),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.more_vert_rounded,
              color: Color(0xFF102A27),
            ),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: const Color(0xFFE5ECEB),
            height: 1,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              children: [
                Center(
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      isArabic ? 'اليوم' : 'Today',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF5A6E6B),
                      ),
                    ),
                  ),
                ),
                ..._messages.map((msg) => _MessageBubble(message: msg)),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Container(
                    margin: const EdgeInsets.only(top: 6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadiusDirectional.only(
                        topStart: Radius.circular(16),
                        topEnd: Radius.circular(16),
                        bottomEnd: Radius.circular(16),
                        bottomStart: Radius.circular(4),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 3.5,
                          backgroundColor: Color(0xFF6B7F7C),
                        ),
                        SizedBox(width: 5),
                        CircleAvatar(
                          radius: 3.5,
                          backgroundColor: Color(0xFF9FB0AD),
                        ),
                        SizedBox(width: 5),
                        CircleAvatar(
                          radius: 3.5,
                          backgroundColor: Color(0xFFC5D0CE),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F6F5),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.add_rounded,
                        color: Color(0xFF4F6461),
                      ),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: isArabic ? 'اكتب رسالة' : 'Type a message',
                        hintStyle: const TextStyle(
                          color: Color(0xFF6B7F7C),
                          fontSize: 15,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF3F6F5),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0A4D46),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      onPressed: _sendMessage,
                    ),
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

class _MessageBubble extends StatelessWidget {
  final _MessageModel message;

  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final bool isMe = message.isMe;

    return Align(
      alignment: isMe
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.76,
        ),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFF0A4D46) : Colors.white,
          borderRadius: BorderRadiusDirectional.only(
            topStart: const Radius.circular(18),
            topEnd: const Radius.circular(18),
            bottomStart: Radius.circular(isMe ? 18 : 4),
            bottomEnd: Radius.circular(isMe ? 4 : 18),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: 1,
              child: Text(
                message.text,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.35,
                  color: isMe ? Colors.white : const Color(0xFF102A27),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.time,
                  style: TextStyle(
                    fontSize: 11,
                    color: isMe
                        ? const Color(0xFFB3CBC8)
                        : const Color(0xFF6B7F7C),
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.done_all_rounded,
                    size: 14,
                    color: Color(0xFFB3CBC8),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}