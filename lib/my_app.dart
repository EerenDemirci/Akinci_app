import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:app_links/app_links.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/bloc/active_list_eod_bloc.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/listCashBoxesBloc/list_cash_boxes_bloc.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/fastsale_bloc.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/get_workspaces_with_lists_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/bloc/get_deleted_lists_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/workspaceIdBloc/workspace_id_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/itemPaginationBloc/item_pagination_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/getListDetailsBloc/get_list_details_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/listBloc/sharing_area_bloc.dart';
import 'package:synclist/src/features/Retail/data/repositories/retail_repository.dart';
import 'package:synclist/src/features/Retail/presentation/bloc/retail_bloc.dart';
import 'package:synclist/src/features/Retail/presentation/bloc/retail_detail_bloc.dart';
import 'package:synclist/src/features/Invoice/data/repositories/invoice_repository.dart';
import 'package:synclist/src/features/Invoice/presentation/bloc/invoice_bloc.dart';
import 'package:synclist/src/features/Home/data/repository/home_repository.dart';
import 'package:synclist/src/features/Home/presentation/bloc/home_bloc.dart';
import 'package:synclist/src/features/Settings/data/repository/settings_repository.dart';
import 'package:synclist/src/features/Settings/presentation/Blocs/bloc/get_user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:toastification/toastification.dart';
import 'package:go_router/go_router.dart';
// import 'package:firebase_messaging/firebase_messaging.dart'; // Firebase devre dışı

import 'src/config/theme/app_theme.dart';
import 'src/core/models/user_permissions_bloc.dart';
import 'src/core/network/config.dart';
import 'src/features/Connectivity/presentation/bloc/network_bloc.dart';
import 'src/features/Connectivity/presentation/bloc/network_event.dart';
import 'src/features/Connectivity/presentation/bloc/network_state.dart';

class MyApp extends StatefulWidget {
  final AdaptiveThemeMode? savedThemeMode;
  final GoRouter routerConfig;

  const MyApp({
    super.key,
    required this.savedThemeMode,
    required this.routerConfig,
  });

  static final GlobalKey<State<MyApp>> globalKey = GlobalKey<State<MyApp>>();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  Key _appKey = UniqueKey();
  final _appLinks = AppLinks();

  void resetApp() {
    setState(() {
      _appKey = UniqueKey(); // rebuild bütün ağacı
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _setupInteractedMessage();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    // Uygulama kapanınca (paused veya detached) "Beni Hatırla" seçilmediyse token'ı sil
    if (state == AppLifecycleState.paused || state == AppLifecycleState.detached) {
      _handleAppPaused();
    }
  }

  Future<void> _handleAppPaused() async {
    try {
      final rememberMe = await Config.storage.read(key: 'remember_me');
      
      // "Beni Hatırla" seçilmediyse token'ı ve ilgili verileri sil
      if (rememberMe != 'true') {
        await Config.storage.delete(key: 'access_token');
        await Config.storage.delete(key: 'user_token');
        await Config.storage.delete(key: 'is_logged_in');
        await Config.storage.delete(key: 'user_name');
        await Config.storage.delete(key: 'user_email');
        await Config.storage.delete(key: 'user_phone');
        await Config.storage.delete(key: 'user_avatar');
        await Config.storage.delete(key: 'session_only');
        
        // GraphQL client'ı da temizle
        Config.setClient(null);
      }
    } catch (e) {
      debugPrint('Error clearing token on app pause: $e');
    }
  }

  // Handle notification taps when app is in background or terminated
  Future<void> _setupInteractedMessage() async {
    // Firebase Messaging devre dışı
    // try {
    //   // Get any messages which caused the application to open from
    //   // a terminated state.
    //   RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    //   if (initialMessage != null) {
    //     _handleMessage(initialMessage);
    //   }
    // } catch (e) {
    //   debugPrint('Firebase Messaging başlatılamadı: $e');
    // }
    
    _appLinks.uriLinkStream.listen((uri) {
      // örnek: https://synclist.app/detail?id=42
      final id = uri.queryParameters['id'];
      if (id != null) {
        widget.routerConfig.push('/detail', extra: id);
      }
    });

    // Firebase Messaging devre dışı
    // try {
    //   FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
    // } catch (e) {
    //   debugPrint('Firebase Messaging listener kurulamadı: $e');
    // }
  }

  // Firebase Messaging devre dışı
  // void _handleMessage(RemoteMessage message) {
  //   if (message.data['isExternal'] == "false") {
  //     if (message.data['viewName'] == "DreamDetail") {
  //       // Navigate to dream detail page with the provided id
  //       widget.routerConfig.push('/dream-detail/${message.data['relatedId']}', extra: message.data['relatedId']);
  //     } else if (message.data['viewName'] == "/symbol-detail") {
  //       widget.routerConfig.push('${message.data['viewName']}/${message.data['relatedId']}', extra: true);
  //     } else {
  //       widget.routerConfig.push('${message.data['viewName']}', extra: true);
  //     }
  //   } else {
  //     // Handle external URLs
  //     final Uri url = Uri.parse(message.data['url']);
  //     launchUrl(url, mode: LaunchMode.externalApplication);
  //   }
  // }

  ThemeMode _themeModeFromAdaptive(AdaptiveThemeMode mode) {
    switch (mode) {
      case AdaptiveThemeMode.dark:
        return ThemeMode.dark;
      case AdaptiveThemeMode.light:
        return ThemeMode.light;
      case AdaptiveThemeMode.system:
        return ThemeMode.system;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: MultiRepositoryProvider(
        providers: [
          RepositoryProvider(create: (context) => ListRepository()),
          RepositoryProvider(create: (context) => SettingsRepository()),
          RepositoryProvider(create: (context) => FastSaleRepository()),
          RepositoryProvider(create: (context) => RetailRepository()),
          RepositoryProvider(create: (context) => InvoiceRepository()),
          RepositoryProvider(
            create: (context) => HomeRepository(
              retailRepository: context.read<RetailRepository>(),
              invoiceRepository: context.read<InvoiceRepository>(),
            ),
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => NetworkBloc()..add(NetworkObserve()),
            ),
            BlocProvider(
              create: (context) => UserPermissionsBloc(),
            ),
            BlocProvider(
              create: (context) => SharingAreaBloc()..add(LoadSharingAreas()),
            ),
            BlocProvider(
              create: (context) => GetWorkspacesWithListsBloc(listRepository: context.read<ListRepository>())
                ..add(GetWorkspacesWithListsEvent.getWorkspacesWithLists()),
            ),
            BlocProvider(
              create: (context) => GetListDetailsBloc(listRepository: context.read<ListRepository>()),
            ),
            BlocProvider(
              create: (context) => GetDeletedListsBloc(listRepository: context.read<ListRepository>()),
            ),
            BlocProvider(
              create: (context) => WorkspaceIdBloc(listRepository: context.read<ListRepository>()),
            ),
            BlocProvider(
              create: (context) => ItemPaginationBloc(listRepository: context.read<ListRepository>()),
            ),
            BlocProvider(
              create: (context) =>
                  GetUserBloc(settingsRepository: context.read<SettingsRepository>())..add(GetUserEvent.getUser()),
            ),
            BlocProvider(
              create: (context) => FastsaleBloc(fastSaleRepository: context.read<FastSaleRepository>()),
            ),
            BlocProvider(
              create: (context) => ListCashBoxesBloc(fastSaleRepository: context.read<FastSaleRepository>())
                ..add(ListCashBoxesEvent.getListCashBoxes()),
            ),
            BlocProvider(
              create: (context) => RetailBloc(retailRepository: context.read<RetailRepository>()),
            ),
            BlocProvider(
              create: (context) => RetailDetailBloc(retailRepository: context.read<RetailRepository>()),
            ),
            BlocProvider(
              create: (context) => ActiveListEodBloc(fastSaleRepository: context.read<FastSaleRepository>())
                ..add(ActiveListEodEvent.getListActiveEod()),
            ),
            BlocProvider(
              create: (context) => HomeBloc(
                homeRepository: context.read<HomeRepository>(),
              ),
            ),
            BlocProvider(
              create: (context) => InvoiceBloc(
                invoiceRepository: context.read<InvoiceRepository>(),
              ),
            ),
          ],
          child: ScreenUtilInit(
              designSize: const Size(390, 844),
              minTextAdapt: true,
              splitScreenMode: true,
            builder: (context, child) {
              final materialLightTheme = AppTheme.lightTheme(context);
              final materialDarkTheme = AppTheme.darkTheme(context);
              final cupertinoLightTheme = AppTheme.cupertinoLightTheme();
              final cupertinoDarkTheme = AppTheme.cupertinoDarkTheme();

                return AdaptiveTheme(
                light: materialLightTheme,
                dark: materialDarkTheme,
                  initial: widget.savedThemeMode ?? AdaptiveThemeMode.light,
                  debugShowFloatingThemeButton: false,
                builder: (theme, darkTheme) {
                  return Builder(
                    builder: (themeContext) {
                      final themeMode = _themeModeFromAdaptive(AdaptiveTheme.of(themeContext).mode);
                      return ToastificationWrapper(
                    child: BlocBuilder<NetworkBloc, NetworkState>(
                      builder: (context, state) {
                        // iOS gerçek cihazlarda network kontrolü çalışmıyor
                        // Bu durumda NetworkInitial veya NetworkSuccess state'inde uygulamayı aç
                        if (state is NetworkSuccess || state is NetworkInitial) {
                              return AdaptiveApp.router(
                            key: _appKey,
                                routerConfig: widget.routerConfig,
                                materialLightTheme: theme,
                                materialDarkTheme: darkTheme,
                                cupertinoLightTheme: cupertinoLightTheme,
                                cupertinoDarkTheme: cupertinoDarkTheme,
                                themeMode: themeMode,
                                locale: context.locale,
                            localizationsDelegates: context.localizationDelegates,
                            supportedLocales: context.supportedLocales,
                                material: (context, platform) => const MaterialAppData(
                                  debugShowCheckedModeBanner: false,
                                ),
                                cupertino: (context, platform) => const CupertinoAppData(
                            debugShowCheckedModeBanner: false,
                                ),
                          );
                        } else if (state is NetworkFailure) {
                              return AdaptiveApp(
                                materialLightTheme: theme,
                                materialDarkTheme: darkTheme,
                                cupertinoLightTheme: cupertinoLightTheme,
                                cupertinoDarkTheme: cupertinoDarkTheme,
                                themeMode: themeMode,
                                locale: context.locale,
                                localizationsDelegates: context.localizationDelegates,
                                supportedLocales: context.supportedLocales,
                                material: (context, platform) => const MaterialAppData(
                                  debugShowCheckedModeBanner: false,
                                ),
                                cupertino: (context, platform) => const CupertinoAppData(
                            debugShowCheckedModeBanner: false,
                                ),
                            home: Scaffold(
                              backgroundColor: theme.scaffoldBackgroundColor,
                              body: SafeArea(
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(24.0),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.wifi_off_rounded,
                                          size: 80,
                                          color: AppColors.primary,
                                        ),
                                        const SizedBox(height: 24),
                                        Text(
                                          LocaleKeys.noInternetConnection.tr(),
                                          style: TextStyle(
                                            fontFamily: "Inter",
                                            fontSize: 24.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          LocaleKeys.pleaseCheckYourInternetConnection.tr(),
                                          style: TextStyle(
                                            color: theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
                                            fontFamily: "Inter",
                                            fontSize: 16.sp,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(height: 32),
                                        ElevatedButton.icon(
                                          onPressed: () {
                                            context.read<NetworkBloc>().add(NetworkObserve());
                                          },
                                          icon: Icon(
                                            Icons.refresh_rounded,
                                            color: AppColors.white,
                                          ),
                                          label: Text(
                                            LocaleKeys.tryAgain.tr(),
                                            style: TextStyle(
                                              fontFamily: "Inter",
                                              fontSize: 16.sp,
                                            ),
                                          ),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.primary,
                                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        } else {
                          // NetworkInitial state'inde de uygulamayı aç (iOS gerçek cihazlar için)
                          return AdaptiveApp.router(
                            key: _appKey,
                                routerConfig: widget.routerConfig,
                                materialLightTheme: theme,
                                materialDarkTheme: darkTheme,
                                cupertinoLightTheme: cupertinoLightTheme,
                                cupertinoDarkTheme: cupertinoDarkTheme,
                                themeMode: themeMode,
                                locale: context.locale,
                            localizationsDelegates: context.localizationDelegates,
                            supportedLocales: context.supportedLocales,
                                material: (context, platform) => const MaterialAppData(
                                  debugShowCheckedModeBanner: false,
                                ),
                                cupertino: (context, platform) => const CupertinoAppData(
                            debugShowCheckedModeBanner: false,
                                ),
                          );
                        }
                      },
                    ),
                      );
                    },
                  );
                },
                );
            },
          ),
        ),
      ),
    );
  }
}
