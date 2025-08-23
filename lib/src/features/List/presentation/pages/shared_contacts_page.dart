import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/features/List/presentation/widgets/share_list_dialog.dart';
import 'package:synclist/src/features/List/presentation/widgets/shared_contact_item.dart';
import 'package:synclist/src/features/List/presentation/widgets/user_action_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Blocs/workspaceIdBloc/workspace_id_bloc.dart';
import '../../../../core/graphql/List/MGetWorkspaceId.graphql.dart';

class ContactData {
  final String name;
  final String? role;
  final String? imageUrl;
  final bool isPending;
  final bool canEdit;
  final String? userId;
  final bool? isCreator;

  ContactData({
    required this.name,
    this.role,
    this.imageUrl,
    this.isPending = false,
    this.canEdit = false,
    this.userId,
    this.isCreator,
  });
}

class SharedContactsPage extends StatefulWidget {
  final String listTitle;
  final String workspaceId;

  const SharedContactsPage({
    super.key,
    required this.listTitle,
    required this.workspaceId,
  });

  @override
  State<SharedContactsPage> createState() => _SharedContactsPageState();
}

class _SharedContactsPageState extends State<SharedContactsPage> {
  @override
  void initState() {
    super.initState();
    // Trigger workspace data fetch
    context.read<WorkspaceIdBloc>().add(WorkspaceIdEvent.getWorkspaceId(widget.workspaceId));
  }

  List<ContactData> _convertToContactData(
      List<Query_MGetWorkspaceId_mGetWorkspace_users> users, Query_MGetWorkspaceId_mGetWorkspace_creator creator) {
    if (kDebugMode) {
      print(creator.id);
    }
    return users.map((userWithRole) {
      final user = userWithRole.user;
      final fullName = '${user.firstname ?? ''} ${user.lastname ?? ''}'.trim();
      final role = userWithRole.can_edit ? 'Düzenleyen' : 'Görüntüleyen';

      return ContactData(
        name: fullName.isNotEmpty ? fullName : 'İsimsiz Kullanıcı',
        role: role,
        imageUrl: user.avatar,
        isPending: false, // API'den pending bilgisi gelmediği için false
        canEdit: userWithRole.can_edit,
        userId: user.id,
        isCreator: user.id == creator.id,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 30.w,
        centerTitle: false,
        title: Text(
          '"${widget.listTitle}" ${LocaleKeys.sharePersons.tr()}',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: IconButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,
                  builder: (context) => ShareListDialog(workspaceId: widget.workspaceId),
                );
              },
              icon: AssetSvg.personAdd.svg(
                width: 25.r,
                height: 25.r,
              ),
            ),
          ),
        ],
      ),
      body: BlocBuilder<WorkspaceIdBloc, WorkspaceIdState>(
        builder: (context, state) {
          return state.when(
            initial: () => Center(child: Text(LocaleKeys.initializing.tr())),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64.r,
                    color: Colors.red,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    LocaleKeys.errorOccurred.tr(),
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    message,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: theme.theme.textTheme.bodySmall?.color,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    onPressed: () {
                      context.read<WorkspaceIdBloc>().add(
                            WorkspaceIdEvent.getWorkspaceId(widget.workspaceId),
                          );
                    },
                    child: Text(LocaleKeys.tryAgain.tr()),
                  ),
                ],
              ),
            ),
            loaded: (workspaceData) {
              final users = workspaceData.users ?? [];
              final creator = workspaceData.creator;
              if (users.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.people_outline,
                        size: 64.r,
                        color: theme.theme.textTheme.bodySmall?.color,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        LocaleKeys.noOneAdded.tr(),
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        LocaleKeys.noOneAddedHint.tr(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: theme.theme.textTheme.bodySmall?.color,
                        ),
                      ),
                    ],
                  ),
                );
              }

              final contacts = _convertToContactData(users, creator!);
              return ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                separatorBuilder: (context, index) => SizedBox(height: 16.h),
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  return SharedContactItem(
                    name: contact.name,
                    role: contact.role,
                    isCreator: contact.isCreator ?? false,
                    imageUrl: '${Config.fileUrl}${contact.imageUrl}',
                    isPending: contact.isPending,
                    onAccept: contact.isPending
                        ? () {
                            // Handle accept
                          }
                        : null,
                    onReject: contact.isPending
                        ? () {
                            // Handle reject
                          }
                        : null,
                    onMoreTap: !contact.isPending
                        ? () {
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.transparent,
                              isScrollControlled: true,
                              builder: (context) => UserActionBottomSheet(
                                userName: contact.name,
                              ),
                            );
                          }
                        : null,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
