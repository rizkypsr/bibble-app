import 'package:bible_app/component/ui/toast.dart';
import 'package:bible_app/model/chat_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

AppBar chatAppBar({
  required ShadThemeData theme,
  required BuildContext context,
  required String title
}) {
  return AppBar(
    backgroundColor: Colors.white,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => Navigator.pop(context),
          child: Container(
            padding: EdgeInsets.all(8), // space around the icon
            decoration: BoxDecoration(
              color: theme.colorScheme.card, // background color
              shape: BoxShape.circle, // makes it circular
            ),
            child: Icon(
              Icons.chevron_left,
              color: theme.colorScheme.primary, // icon color
              size: 28, // icon size
            ),
          ),
        ),
        Text(title, style: theme.textTheme.h3),
        Container(
          padding: EdgeInsets.all(8), // space around the icon
          decoration: BoxDecoration(
            color: theme.colorScheme.card, // background color
            shape: BoxShape.circle, // makes it circular
          ),
          child: Icon(
            Icons.flag,
            color: theme.colorScheme.primary, // icon color
            size: 28, // icon size
          ),
        ),
      ],
    ),
    automaticallyImplyLeading: false,
  );
}

Widget chatMessage({
  required List<MessageModel> messages,
  required ShadThemeData theme,
  required ScrollController controller,
}) {
  return Expanded(
    child: ListView.builder(
      controller: controller,
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final msg = messages[index];
        return Align(
          alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: EdgeInsets.only(
              bottom: 4,
              top: 4,
              right: msg.isUser ? 8 : 36,
              left: msg.isUser ? 36 : 8,
            ),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
            decoration: BoxDecoration(
              color: msg.isUser
                  ? theme.colorScheme.primary
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // message text
                Text(
                  msg.text,
                  style: TextStyle(
                    color: msg.isUser
                        ? Colors.white
                        : theme.colorScheme.primary,
                  ),
                ),

                // only show copy + send icon for chatbot replies
                if (!msg.isUser) ...[
                  const SizedBox(height: 4),
                  Row(
                    spacing: 2,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // copy icon
                      GestureDetector(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: msg.text));
                          CustomToast().successToast(
                            context: context,
                            title: 'Copied to clipboard',
                          );
                        },
                        child: Icon(Icons.copy, size: 18, color: Colors.black),
                      ),
                      const SizedBox(width: 8),
                      // send icon
                      GestureDetector(
                        onTap: () {
                          // do something when send is tapped
                        },
                        child: Icon(Icons.share, size: 18, color: Colors.black),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    ),
  );
}

Widget chatInput({
  required TextEditingController controller,
  required VoidCallback sendMessage,
  required ShadThemeData theme,
  required bool isFirstChat,
}) {
  return Column(
    spacing: 8,
    children: [
      if (isFirstChat)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 5,
            children: [
              InkWell(
                onTap: () {
                  controller.text = "How to deepen my faith?";
                  sendMessage(); // then send
                },
                child: Container(
                  width: 200,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      width: 2,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  child: Text(
                    "How to deepen my faith?'",
                    style: theme.textTheme.p,
                    maxLines: 2,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  controller.text = "How to understand the bible better?";
                  sendMessage(); // then send
                },
                child: Container(
                  width: 200,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      width: 2,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  child: Text(
                    "How to understand the bible better?'",
                    style: theme.textTheme.p,
                    maxLines: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: theme.colorScheme.card, // light beige background
          borderRadius: BorderRadius.circular(40), // pill shape
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                style: theme.textTheme.p,
                controller: controller,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => sendMessage(),
                decoration: const InputDecoration(
                  hintText: "Ask me anything...",
                  hintStyle: TextStyle(color: Colors.black),
                  border: InputBorder.none,
                ),
              ),
            ),
            GestureDetector(
              onTap: sendMessage,
              child: Icon(
                Icons.send,
                color: theme.colorScheme.primary,
                size: 28,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

