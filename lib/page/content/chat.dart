import 'dart:async';

import 'package:bible_app/component/app/chat.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:bible_app/model/chat_model.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Chat extends StatefulWidget {
  final String title;

  const Chat({super.key, required this.title});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final List<MessageModel> messages = [];
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

  void _scrollToBottom({bool animated = true}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;
      final double target = scrollController.position.maxScrollExtent;
      if (animated) {
        scrollController.animateTo(
          target,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      } else {
        scrollController.jumpTo(target);
      }
    });
  }

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add(MessageModel(text: text, isUser: true));
    });
    _scrollToBottom(animated: false);

    controller.clear();
    FocusScope.of(context).unfocus();

    // bot reply (typing animation)
    final reply = "🙏 Response to: $text";
    final botMessage = MessageModel(text: "", isUser: false);

    setState(() {
      messages.add(botMessage);
    });
    _scrollToBottom(animated: false);

    int index = 0;

    Timer.periodic(const Duration(milliseconds: 40), (timer) {
      if (index < reply.length) {
        setState(() {
          botMessage.text += reply[index];
        });
        index++;
        _scrollToBottom(animated: false);
      } else {
        timer.cancel();
        _scrollToBottom(animated: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);
    final isFirstChat = messages.isEmpty ? true : false;

    return ContentLayout(
      appBar: chatAppBar(theme: theme, context: context, title: widget.title),
      customHorizontalPadding: 14,
      customBottomPadding: 8,
      child: Column(
        children: [
          chatMessage(
            messages: messages,
            theme: theme,
            controller: scrollController,
          ),
          chatInput(
            controller: controller,
            sendMessage: sendMessage,
            theme: theme,
            isFirstChat: isFirstChat,
          ),
        ],
      ),
    );
  }
}
