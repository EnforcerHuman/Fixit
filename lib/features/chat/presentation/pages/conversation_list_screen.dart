import 'package:fixit/common/ui/fixit_ui.dart';
import 'package:fixit/features/authentication/data/datasources/auth_local%20_data_service.dart';
import 'package:fixit/features/chat/data/models/conversation_model.dart';
import 'package:fixit/features/chat/presentation/bloc/conversation_bloc/conversation_bloc.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'chat_screen.dart';

/// The messages tab: one row per conversation, newest first as the bloc returns
/// them. Same bloc, same destination on tap.
class ConversationListScreen extends StatelessWidget {
  const ConversationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<ConversationBloc>().add(LoadConversations());
    return Scaffold(
      backgroundColor: FixitColors.canvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                FixitSpace.space5,
                FixitSpace.space4,
                FixitSpace.space5,
                FixitSpace.space2,
              ),
              child: Text('Messages', style: FixitType.titleXl),
            ),
            Expanded(
              child: BlocBuilder<ConversationBloc, ConversationState>(
                builder: (context, state) {
                  if (state is ConversationsLoaded) {
                    if (state.conversations.isEmpty) {
                      return FixitEmptyState(
                        icon: Icons.forum_outlined,
                        title: 'No conversations yet',
                        message:
                            'Chats with your service providers appear here once a booking is accepted.',
                        actionLabel: 'Refresh',
                        onAction: () => context
                            .read<ConversationBloc>()
                            .add(LoadConversations()),
                      );
                    }
                    return _ConversationList(state: state);
                  }
                  return const FixitLoadingState(label: 'Loading messages');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConversationList extends StatelessWidget {
  final ConversationsLoaded state;

  const _ConversationList({required this.state});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        FixitSpace.space5,
        FixitSpace.space2,
        FixitSpace.space5,
        FixitSpace.space6,
      ),
      itemCount: state.conversations.length,
      separatorBuilder: (_, __) => const SizedBox(height: FixitSpace.space2),
      itemBuilder: (context, index) {
        final ConversationModel conversation = state.conversations[index];
        return ConversationRow(
          providerName: conversation.providerName,
          lastMessage: conversation.lastMessage.text,
          time: DateFormat.jm().format(conversation.lastMessage.timestamp),
          onTap: () => _open(context, conversation),
        );
      },
    );
  }

  void _open(BuildContext context, ConversationModel conversation) async {
    String userId = await AuthLocalDataService.getUserId();
    // ignore: use_build_context_synchronously
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ChatScreen(
          conversationId: conversation.id,
          conversation1: conversation,
          currentUser: userId,
          providerName: conversation.providerName,
          currentUserName: conversation.userName,
        ),
      ),
    );
  }
}

/// One conversation. Public so the preview build can show it with a real name
/// and a real message rather than an empty list.
class ConversationRow extends StatelessWidget {
  final String providerName;
  final String lastMessage;
  final String time;
  final VoidCallback? onTap;

  const ConversationRow({
    super.key,
    required this.providerName,
    required this.lastMessage,
    required this.time,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FixitCard(
      padding: const EdgeInsets.all(FixitSpace.space3),
      onTap: onTap,
      child: Row(
        children: [
          FixitAvatar(name: providerName, size: 46),
          const SizedBox(width: FixitSpace.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  providerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FixitType.bodyStrong.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 2),
                Text(
                  lastMessage,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FixitType.small.copyWith(
                    color: FixitColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: FixitSpace.space2),
          Text(
            time,
            style: FixitType.small.copyWith(
              fontSize: 11.5,
              color: FixitColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
