import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:sawa/features/chats/presentation/views/chats_view.dart';
import 'package:sawa/features/contacts/presentation/views/contacts_view.dart';
import 'package:sawa/features/contacts/presentation/views/new_group_view.dart';
import 'package:sawa/features/contacts/presentation/views/sync_contacts_view.dart';
import 'package:sawa/features/conversation/presentation/args/conversation_args.dart';
import 'package:sawa/features/conversation/presentation/args/conversation_profile_args.dart';
import 'package:sawa/features/conversation/presentation/views/conversation_profile_view.dart';
import 'package:sawa/features/profile/presentation/views/profile_view.dart';
import 'package:sawa/features/profile/presentation/views/update_profile_name_view.dart';
import 'package:sawa/features/settings/presentation/view/account_view.dart';
import 'package:sawa/features/settings/presentation/view/settings_view.dart';
import 'package:sawa/features/splash/message_test_View.dart';
import 'package:sawa/features/splash/splash_view.dart';
import 'package:sawa/features/statuses/presentation/views/add_status_view.dart';
import 'package:sawa/features/statuses/presentation/views/statuses_view.dart';

import '../../features/auth/presentation/views/complete_your_profile_view.dart';
import '../../features/auth/presentation/views/phone_login_view.dart';
import '../../features/auth/presentation/views/verify_otp_view.dart';
import '../../features/calls/presentation/views/calls_view.dart';
import '../../features/conversation/presentation/views/conversation_view.dart';
import '../../features/profile/presentation/views/update_bio_view.dart';
import '../../features/settings/presentation/view/appearance_view.dart';
import '../../features/statuses/presentation/args/status_viewer_args.dart';
import '../../features/statuses/presentation/views/status_preview_view.dart';
import '../../features/statuses/presentation/views/status_viewer_view.dart';
import '../../features/statuses/presentation/views/text_status_view.dart';
import '../layout/main_layout/main_layout.dart';
import 'app_route_name.dart';
import 'app_route_path.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoutePaths.splash,
  // debugLogDiagnostics: true,
  routes: [
    GoRoute(
      name: AppRouteNames.splash,
      path: AppRoutePaths.splash,
      builder: (context, state) => const SplashView(),
    ),
    GoRoute(
      name: AppRouteNames.login,
      path: AppRoutePaths.login,
      builder: (context, state) => const PhoneLoginView(),
    ),
    GoRoute(
      name: AppRouteNames.verifyOtp,
      path: AppRoutePaths.verifyOtp,
      builder: (context, state) {
        final phoneNumber = state.extra as String;
        return VerifyOtpView(phoneNumber: phoneNumber);
      },
    ),
    GoRoute(
      name: AppRouteNames.completeProfile,
      path: AppRoutePaths.completeProfile,
      builder: (context, state) {
        return const CompleteYourProfileView();
      },
    ),

    // Main App Routes with Bottom Nav
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainLayout(navigationShell: navigationShell),

      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRouteNames.chats,
              path: AppRoutePaths.chats,
              builder: (context, state) => const ChatsView(),
            ),
          ],
        ),
        // Add empty branches for now if using more tabs
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRouteNames.statuses,
              path: AppRoutePaths.statuses,
              builder: (context, state) => const StatusesView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRouteNames.calls,
              path: AppRoutePaths.calls,
              builder: (context, state) => const CallsView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/calls',
              builder: (context, state) =>
                  const Scaffold(body: Center(child: Text("Calls"))),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      name: AppRouteNames.contacts,
      path: AppRoutePaths.contacts,
      builder: (context, state) => const ContactsView(),
    ),
    GoRoute(
      name: AppRouteNames.newGroup,
      path: AppRoutePaths.newGroup,
      builder: (context, state) => const NewGroupView(),
    ),

    GoRoute(
      name: AppRouteNames.settings,
      path: AppRoutePaths.settings,
      builder: (context, state) => const SettingsView(),
      routes: [
        GoRoute(
          name: AppRouteNames.appearance,
          path: AppRoutePaths.appearance,
          builder: (context, state) => const AppearanceView(),
        ),
        GoRoute(
          name: AppRouteNames.profile,
          path: AppRoutePaths.profile,
          builder: (context, state) => const ProfileView(),
        ),
        GoRoute(
          name: AppRouteNames.account,
          path: AppRoutePaths.account,
          builder: (context, state) => const AccountView(),
        ),
      ],
    ),

    GoRoute(
      name: AppRouteNames.conversation,
      path: AppRoutePaths.conversation,
      // Slide transition
      pageBuilder: (context, state) {
        final args = state.extra as ConversationArgs;
        return buildTransitionPage(
          context,
          state,
          child: ConversationView(args: args),
        );
      },
      routes: [
        GoRoute(
          name: AppRouteNames.conversationProfile,
          path: AppRoutePaths.conversationProfile,
          builder: (context, state) {
            final args = state.extra as ConversationProfileArgs;
            return ConversationProfileView(args: args);
          },
        ),
      ],
    ),
    GoRoute(
      name: AppRouteNames.syncContacts,
      path: AppRoutePaths.syncContacts,
      builder: (context, state) => const SyncContactsView(),
    ),
    GoRoute(
      name: AppRouteNames.updateProfileName,
      path: AppRoutePaths.updateProfileName,
      builder: (context, state) => const UpdateProfileNameView(),
    ),
    GoRoute(
      name: AppRouteNames.updateBio,
      path: AppRoutePaths.updateBio,
      builder: (context, state) => const UpdateBioView(),
    ),
    GoRoute(
      name: AppRouteNames.messageTest,
      path: AppRoutePaths.messageTest,
      builder: (context, state) => const MessageTestView(),
    ),
    GoRoute(
      name: AppRouteNames.textStatus,
      path: AppRoutePaths.textStatus,
      builder: (context, state) => const TextStatusView(),
    ),
    GoRoute(
      name: AppRouteNames.addStatus,
      path: AppRoutePaths.addStatus,
      builder: (context, state) => const AddStatusView(),
    ),
    GoRoute(
      name: AppRouteNames.statusPreview,
      path: AppRoutePaths.statusPreview,
      builder: (context, state) {
        final assets = state.extra as List<AssetEntity>;
        return StatusPreviewView(assets: assets);
      },
    ),
    GoRoute(
      name: AppRouteNames.statusViewer,
      path: AppRoutePaths.statusViewer,
      builder: (context, state) {
        final args = state.extra as StatusViewerArgs;
        return StatusViewerView(args: args);
      },
    ),
  ],
);

// ANIMATION //
CustomTransitionPage buildTransitionPage(
  BuildContext context,
  GoRouterState state, {
  required Widget child,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 500), // <-- slower
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: animation.drive(
          Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeInOut)), // smooth curve
        ),
        child: child,
      );
    },
  );
}
