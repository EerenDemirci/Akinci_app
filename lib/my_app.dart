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
import 'package:synclist/src/features/Accounting/data/repositories/accounting_repository.dart';
import 'package:synclist/src/features/Settings/data/repository/settings_repository.dart';
import 'package:synclist/src/features/Settings/presentation/Blocs/bloc/get_user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:toastification/toastification.dart';
import 'package:go_router/go_router.dart';

import 'src/config/theme/app_theme.dart';
import 'package:synclist/src/features/DailyReport/data/repositories/daily_report_repository.dart';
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _setupInteractedMessage();
  }

  void resetApp() {
    setState(() {
      _appKey = UniqueKey();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused || state == AppLifecycleState.detached) {
      _handleAppPaused();
    }
  }

  Future<void> _handleAppPaused() async {
    try {
      final rememberMe = await Config.storage.read(key: 'remember_me');
      if (rememberMe != 'true') {
        await Config.storage.delete(key: 'access_token');
        await Config.storage.delete(key: 'user_token');
        await Config.storage.delete(key: 'is_logged_in');
        await Config.storage.delete(key: 'user_name');
        await Config.storage.delete(key: 'user_email');
        await Config.storage.delete(key: 'user_phone');
        await Config.storage.delete(key: 'user_avatar');
        await Config.storage.delete(key: 'session_only');
        Config.setClient(null);
      }
    } catch (e) {
      debugPrint('Error clearing token on app pause: $e');
    }
  }

  Future<void> _setupInteractedMessage() async {
    _appLinks.uriLinkStream.listen((uri) {
      final id = uri.queryParameters['id'];
      if (id != null) {
        widget.routerConfig.push('/detail', extra: id);
      }
    });
  }

  ThemeMode _themeModeFromAdaptive(AdaptiveThemeMode mode) {
    switch (mode) {
      case AdaptiveThemeMode.dark: return ThemeMode.dark;
      case AdaptiveThemeMode.light: return ThemeMode.light;
      case AdaptiveThemeMode.system: return ThemeMode.system;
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
          RepositoryProvider<IFastSaleRepository>(create: (context) => context.read<FastSaleRepository>()),
          RepositoryProvider(create: (context) => RetailRepository()),
          RepositoryProvider<IRetailRepository>(create: (context) => context.read<RetailRepository>()),
          RepositoryProvider(create: (context) => DailyReportRepository()),
          RepositoryProvider<IDailyReportRepository>(create: (context) => context.read<DailyReportRepository>()),
          RepositoryProvider(create: (context) => InvoiceRepository()),
          RepositoryProvider<IAccountingRepository>(create: (context) => AccountingRepository()),
          RepositoryProvider(
            create: (context) => HomeRepository(
              retailRepository: context.read<RetailRepository>(),
              invoiceRepository: context.read<InvoiceRepository>(),
            ),
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider.value(
              value: NetworkBloc()..add(NetworkObserve()),
            ),
            BlocProvider(create: (context) => UserPermissionsBloc()),
            BlocProvider(create: (context) => SharingAreaBloc()..add(LoadSharingAreas())),
            BlocProvider(
              create: (context) => GetWorkspacesWithListsBloc(listRepository: context.read<ListRepository>())
                ..add(GetWorkspacesWithListsEvent.getWorkspacesWithLists()),
            ),
            BlocProvider(create: (context) => GetListDetailsBloc(listRepository: context.read<ListRepository>())),
            BlocProvider(create: (context) => GetDeletedListsBloc(listRepository: context.read<ListRepository>())),
            BlocProvider(create: (context) => WorkspaceIdBloc(listRepository: context.read<ListRepository>())),
            BlocProvider(create: (context) => ItemPaginationBloc(listRepository: context.read<ListRepository>())),
            BlocProvider(
              create: (context) => GetUserBloc(settingsRepository: context.read<SettingsRepository>())..add(GetUserEvent.getUser()),
            ),
            BlocProvider(create: (context) => FastsaleBloc(fastSaleRepository: context.read<FastSaleRepository>())),
            BlocProvider(
              create: (context) => ListCashBoxesBloc(fastSaleRepository: context.read<FastSaleRepository>())..add(ListCashBoxesEvent.getListCashBoxes()),
            ),
            BlocProvider(create: (context) => RetailBloc(retailRepository: context.read<RetailRepository>())),
            BlocProvider(create: (context) => RetailDetailBloc(retailRepository: context.read<RetailRepository>())),
            BlocProvider(
              create: (context) => ActiveListEodBloc(fastSaleRepository: context.read<FastSaleRepository>())..add(ActiveListEodEvent.getListActiveEod()),
            ),
            BlocProvider(create: (context) => HomeBloc(homeRepository: context.read<HomeRepository>())),
            BlocProvider(create: (context) => InvoiceBloc(invoiceRepository: context.read<InvoiceRepository>())),
          ],
          child: ScreenUtilInit(
            designSize: const Size(390, 844),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return AdaptiveTheme(
                light: AppTheme.lightTheme(context),
                dark: AppTheme.darkTheme(context),
                initial: widget.savedThemeMode ?? AdaptiveThemeMode.light,
                debugShowFloatingThemeButton: false,
                builder: (theme, darkTheme) {
                  return Builder(
                    builder: (themeContext) {
                      final themeMode = _themeModeFromAdaptive(AdaptiveTheme.of(themeContext).mode);
                      return ToastificationWrapper(
                        child: BlocBuilder<NetworkBloc, NetworkState>(
                          builder: (context, state) {
                            if (state is NetworkSuccess || state is NetworkInitial) {
                              return AdaptiveApp.router(
                                key: _appKey,
                                routerConfig: widget.routerConfig,
                                materialLightTheme: theme,
                                materialDarkTheme: darkTheme,
                                cupertinoLightTheme: AppTheme.cupertinoLightTheme(),
                                cupertinoDarkTheme: AppTheme.cupertinoDarkTheme(),
                                themeMode: themeMode,
                                locale: context.locale,
                                localizationsDelegates: context.localizationDelegates,
                                supportedLocales: context.supportedLocales,
                                material: (context, platform) => const MaterialAppData(debugShowCheckedModeBanner: false),
                                cupertino: (context, platform) => const CupertinoAppData(debugShowCheckedModeBanner: false),
                              );
                            } else {
                              return AdaptiveApp(
                                materialLightTheme: theme,
                                materialDarkTheme: darkTheme,
                                cupertinoLightTheme: AppTheme.cupertinoLightTheme(),
                                cupertinoDarkTheme: AppTheme.cupertinoDarkTheme(),
                                themeMode: themeMode,
                                locale: context.locale,
                                localizationsDelegates: context.localizationDelegates,
                                supportedLocales: context.supportedLocales,
                                home: Scaffold(
                                  backgroundColor: theme.scaffoldBackgroundColor,
                                  body: Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Icon(Icons.wifi_off_rounded, size: 80, color: AppColors.primary),
                                        const SizedBox(height: 24),
                                        Text(LocaleKeys.noInternetConnection.tr(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
                                        const SizedBox(height: 32),
                                        ElevatedButton(
                                          onPressed: () => context.read<NetworkBloc>().add(NetworkObserve()),
                                          child: Text(LocaleKeys.tryAgain.tr()),
                                        ),
                                      ],
                                    ),
                                  ),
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
