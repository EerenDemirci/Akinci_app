// GoRouter configuration

import 'package:synclist/src/core/services/navigaton_services.dart';
import 'package:synclist/src/features/Auth/presentation/pages/login_page.dart';
import 'package:synclist/src/features/Auth/presentation/pages/new_password_page.dart';
import 'package:synclist/src/features/Auth/presentation/pages/profile_create_page.dart';
import 'package:synclist/src/features/Auth/presentation/pages/register_page.dart';
import 'package:synclist/src/features/Auth/presentation/pages/verify_forgot_password_page.dart';
import 'package:synclist/src/features/Auth/presentation/pages/verify_register_page.dart';
import 'package:synclist/src/features/Auth/presentation/pages/forgot_password_page.dart';
import 'package:synclist/src/features/Auth/presentation/pages/reset_password_verify_page.dart';
import 'package:synclist/src/features/FastSale/presentation/pages/fast_sale_page.dart';
import 'package:synclist/src/features/FastSale/presentation/pages/cart_page.dart';
import 'package:synclist/src/features/FastSale/presentation/pages/barcode_scanner_page.dart';
import 'package:synclist/src/features/FastSale/data/models/list_products_model.dart';
import 'package:synclist/src/features/List/presentation/pages/deleted_list_page.dart';
import 'package:synclist/src/features/List/presentation/pages/list_detail_page.dart';
import 'package:synclist/src/features/List/presentation/pages/list_page.dart';
import 'package:synclist/src/features/List/presentation/pages/product_add_page.dart';
import 'package:synclist/src/features/List/presentation/pages/share_persons_page.dart';
import 'package:synclist/src/features/List/presentation/pages/shared_contacts_page.dart';
import 'package:synclist/src/features/List/presentation/pages/transaction_history_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/workspaceIdBloc/workspace_id_bloc.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/Retail/presentation/pages/retail_detail_page.dart';
import 'package:synclist/src/features/Retail/presentation/pages/retail_page.dart';
import 'package:synclist/src/features/Retail/presentation/pages/retail_sale_detail_page.dart';
import 'package:synclist/src/features/Retail/presentation/pages/retail_sales_list_page.dart';
import 'package:synclist/src/features/Settings/presentation/page/change_password_page.dart';
import 'package:synclist/src/features/Settings/presentation/page/help_support_page.dart';
import 'package:synclist/src/features/Settings/presentation/page/settings_page.dart';
import 'package:synclist/src/features/Settings/presentation/page/profile_page.dart';
import 'package:synclist/src/features/Settings/presentation/page/edit_profile_page.dart';
import 'package:synclist/src/features/QrLogin/presentation/pages/qr_login_page.dart';
import 'package:synclist/src/features/Splash/presentation/pages/splash_page.dart';
import 'package:synclist/src/features/Home/presentation/pages/home_page.dart';
import 'package:synclist/src/features/Invoice/presentation/pages/new_invoice_page.dart';
import 'package:synclist/src/features/Invoice/presentation/pages/invoice_list_page.dart';
import 'package:synclist/src/features/Invoice/presentation/pages/invoice_detail_page.dart';
import 'package:synclist/src/features/Customer/presentation/pages/customer_list_page.dart';
import 'package:synclist/src/features/Customer/presentation/pages/add_customer_page.dart';
import 'package:synclist/src/features/Customer/presentation/pages/customer_detail_page.dart';
import 'package:synclist/src/features/Customer/presentation/pages/financial_transaction_detail_page.dart';
import 'package:synclist/src/features/Product/presentation/pages/product_list_page.dart';
import 'package:synclist/src/features/Product/presentation/pages/product_detail_page.dart';
import 'package:synclist/src/features/Product/presentation/pages/edit_product_page.dart';
import 'package:synclist/src/features/Product/presentation/pages/add_product_page.dart';
import 'package:synclist/src/features/Accounting/presentation/pages/accounting_report_page.dart' show AccountingReportPageWrapper;
import 'package:synclist/src/features/DailyReport/presentation/pages/daily_report_page.dart';
import 'package:synclist/src/features/Reports/presentation/pages/financial_reports_page.dart';
import 'package:synclist/src/features/Reports/presentation/pages/sales_reports_page.dart';
import 'package:synclist/src/features/Reports/presentation/pages/customer_reports_page.dart';
import 'package:synclist/src/widgets/permission_widget_example.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/NavBar/pages/navbar.dart';
import '../../core/network/config.dart';

final _rootNavigatorKey = NavigationService().navigatorKey;
final _shellNavigatorKey = GlobalKey<NavigatorState>();
final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();
Future<GoRouter> createRouter() async {
  // İlk kurulum kontrolü - splash ekranı sadece ilk kurulumda gösterilir
  final hasSeenSplash = await Config.storage.read(key: 'has_seen_splash');
  
  // İlk kurulum ise splash ekranını göster
  String initialLocation;
  if (hasSeenSplash == null || hasSeenSplash != 'true') {
    initialLocation = '/splash';
  } else {
    // İlk kurulum değilse, token ve remember_me kontrolü yaparak initial location'ı belirle
    final token = await Config.storage.read(key: 'access_token');
    final rememberMe = await Config.storage.read(key: 'remember_me');
    
  if (token != null && rememberMe == 'true') {
    // Token var ve "Beni Hatırla" aktifse direkt ana sayfa
    initialLocation = '/';
  } else {
    // Token yok veya "Beni Hatırla" aktif değilse login
    initialLocation = '/login';
    }
  }
  
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/permission-widget-example',
        builder: (context, state) => const PermissionWidgetExample(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/verify-register',
        builder: (context, state) => VerifyRegisterPage(
          email: state.extra as String? ?? '',
        ),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/reset-password-verify',
        builder: (context, state) => const ResetPasswordVerifyPage(),
      ),
      GoRoute(
        path: '/verify-forgot-password',
        builder: (context, state) => VerifyForgotPasswordPage(
          email: state.extra as String? ?? '',
        ),
      ),
      GoRoute(
        path: '/change-password',
        builder: (context, state) => const ChangePasswordPage(),
      ),
      GoRoute(
        path: '/new-password',
        builder: (context, state) => NewPasswordPage(
          resetToken: state.extra as String?,
        ),
      ),
      GoRoute(
        path: '/profile-create',
        builder: (context, state) => const ProfileCreatePage(),
      ),
      GoRoute(
        path: '/help-support',
        builder: (context, state) => const HelpSupportPage(),
      ),
      GoRoute(
        path: '/settings/change-password',
        builder: (context, state) => const ChangePasswordPage(),
      ),
      GoRoute(
        path: '/edit-profile',
        builder: (context, state) => const EditProfilePage(),
      ),
      GoRoute(
        path: '/qr-login',
        builder: (context, state) => const QrLoginPage(),
      ),
      GoRoute(
        path: '/share-persons',
        builder: (context, state) => const SharePersonsPage(),
      ),
      GoRoute(
        path: '/list-detail/:listId',
        builder: (context, state) {
          final listId = state.pathParameters['listId']!;
          return ListDetailPage(listId: listId);
        },
      ),
      GoRoute(
        path: '/transaction-history',
        builder: (context, state) => const TransactionHistoryPage(),
      ),
      GoRoute(
        path: '/product-add/:listId/:workspaceId',
        builder: (context, state) => ProductAddPage(
          listId: state.pathParameters['listId']!,
          workspaceId: state.pathParameters['workspaceId']!,
        ),
      ),
      GoRoute(
        path: '/shared-contacts/:listTitle/:workspaceId',
        builder: (context, state) => BlocProvider(
          create: (context) => WorkspaceIdBloc(listRepository: ListRepository()),
          child: SharedContactsPage(
            listTitle: state.pathParameters['listTitle']!,
            workspaceId: state.pathParameters['workspaceId']!,
          ),
        ),
      ),
      GoRoute(
        path: '/deleted-list/:workspaceId',
        builder: (context, state) => DeletedListPage(
          workspaceId: state.pathParameters['workspaceId']!,
        ),
      ),
      GoRoute(
        path: '/retail-detail/:saleId',
        builder: (context, state) {
          final saleIdStr = state.pathParameters['saleId'];
          final saleId = int.tryParse(saleIdStr ?? '');
          if (saleId == null) {
            // Invalid ID, redirect or show error
            return const Scaffold(
              body: Center(child: Text('Geçersiz satış ID')),
            );
          }
          return RetailDetailPageWrapper(saleId: saleId);
        },
      ),
      GoRoute(
        path: '/barcode-scanner',
        builder: (context, state) => const BarcodeScannerPage(),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        pageBuilder: (context, state, child) {
          return NoTransitionPage(
            child: Navbar(
              location: state.uri.path,
              child: child,
            ),
          );
        },
        routes: [
          GoRoute(
            name: 'home',
            path: '/',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(key: ValueKey('home'), child: HomePage());
            },
          ),
          GoRoute(
            name: 'list',
            path: '/list',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(key: ValueKey('list'), child: ListPage());
            },
          ),
          GoRoute(
            name: 'profile',
            path: '/profile',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(key: ValueKey('profile'), child: ProfilePage());
            },
          ),
          GoRoute(
            name: 'fast-sale',
            path: '/fast-sale',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(key: ValueKey('fast-sale'), child: FastSalePage());
            },
          ),
          GoRoute(
            name: 'retail',
            path: '/retail',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(key: ValueKey('retail'), child: RetailPageWrapper());
            },
          ),
          GoRoute(
            name: 'new-invoice',
            path: '/new-invoice',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(key: ValueKey('new-invoice'), child: NewInvoicePage());
            },
          ),
          GoRoute(
            name: 'sales-invoices',
            path: '/sales-invoices',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('sales-invoices'),
                child: InvoiceListPage(type: InvoiceListType.sales),
              );
            },
          ),
          GoRoute(
            name: 'purchase-invoices',
            path: '/purchase-invoices',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('purchase-invoices'),
                child: InvoiceListPage(type: InvoiceListType.purchase),
              );
            },
          ),
          GoRoute(
            name: 'invoice-inbox',
            path: '/invoice-inbox',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('invoice-inbox'),
                child: InvoiceListPage(type: InvoiceListType.inbox),
              );
            },
          ),
          GoRoute(
            name: 'invoice-detail',
            path: '/invoice-detail/:id',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              final idStr = state.pathParameters['id'] ?? '';
              final id = int.tryParse(idStr) ?? 0;
              return NoTransitionPage(
                key: ValueKey('invoice-detail-$id'),
                child: InvoiceDetailPage(invoiceId: id),
              );
            },
          ),
          GoRoute(
            name: 'customers',
            path: '/customers',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('customers'),
                child: CustomerListPage(),
              );
            },
          ),
          GoRoute(
            name: 'add-customer',
            path: '/add-customer',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('add-customer'),
                child: AddCustomerPage(),
              );
            },
          ),
          GoRoute(
            name: 'edit-customer',
            path: '/edit-customer/:id',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '0') ?? 0;
              return NoTransitionPage(
                key: ValueKey('edit-customer-$id'),
                child: AddCustomerPage(customerId: id),
              );
            },
          ),
          GoRoute(
            name: 'customer-detail',
            path: '/customer-detail/:id',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              final id = int.tryParse(state.pathParameters['id'] ?? '0') ?? 0;
              return NoTransitionPage(
                key: ValueKey('customer-detail-$id'),
                child: CustomerDetailPage(customerId: id),
              );
            },
          ),
          GoRoute(
            name: 'retail-sale-detail',
            path: '/retail-sale-detail/:id',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              final idStr = state.pathParameters['id'];
              final id = int.tryParse(idStr ?? '');
              if (id == null) {
                return const NoTransitionPage(
                  child: Scaffold(
                    body: Center(child: Text('Geçersiz satış ID')),
                  ),
                );
              }
              return NoTransitionPage(
                key: ValueKey('retail-sale-detail-$id'),
                child: RetailSaleDetailPage(saleId: id),
              );
            },
          ),
          GoRoute(
            name: 'financial-transaction-detail',
            path: '/financial-transaction-detail/:id',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              final idStr = state.pathParameters['id'];
              final id = int.tryParse(idStr ?? '');
              if (id == null) {
                return const NoTransitionPage(
                  child: Scaffold(
                    body: Center(child: Text('Geçersiz işlem ID')),
                  ),
                );
              }
              return NoTransitionPage(
                key: ValueKey('financial-transaction-detail-$id'),
                child: FinancialTransactionDetailPage(transactionId: id),
              );
            },
          ),
          GoRoute(
            name: 'retail-sales-list',
            path: '/retail-sales-list',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('retail-sales-list'),
                child: RetailSalesListPage(),
              );
            },
          ),
          GoRoute(
            name: 'products',
            path: '/products',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('products'),
                child: ProductListPage(),
              );
            },
          ),
          GoRoute(
            name: 'product-detail',
            path: '/product-detail/:productId',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              final productId = state.pathParameters['productId'] ?? '';
              return NoTransitionPage(
                key: ValueKey('product-detail-$productId'),
                child: ProductDetailPage(productId: productId),
              );
            },
          ),
          GoRoute(
            name: 'edit-product',
            path: '/edit-product/:productId',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              final productId = state.pathParameters['productId'] ?? '';
              return NoTransitionPage(
                key: ValueKey('edit-product-$productId'),
                child: EditProductPage(productId: productId),
              );
            },
          ),
          GoRoute(
            name: 'add-product',
            path: '/add-product',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('add-product'),
                child: AddProductPage(),
              );
            },
          ),
          GoRoute(
            name: 'accounting-report',
            path: '/accounting-report',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(key: ValueKey('accounting-report'), child: AccountingReportPageWrapper());
            },
          ),
          GoRoute(
            name: 'daily-report',
            path: '/daily-report',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(key: ValueKey('daily-report'), child: DailyReportPage());
            },
          ),
          GoRoute(
            name: 'financial-reports',
            path: '/financial-reports',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('financial-reports'),
                child: FinancialReportsPage(),
              );
            },
          ),
          GoRoute(
            name: 'sales-reports',
            path: '/sales-reports',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('sales-reports'),
                child: SalesReportsPage(),
              );
            },
          ),
          GoRoute(
            name: 'customer-reports',
            path: '/customer-reports',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('customer-reports'),
                child: CustomerReportsPage(),
              );
            },
          ),
          GoRoute(
            name: 'cart',
            path: '/cart',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              final extra = state.extra as Map<String, dynamic>?;
              if (extra != null &&
                  extra.containsKey('cartItems') &&
                  extra.containsKey('products')) {
                return NoTransitionPage(
                  key: const ValueKey('cart'),
                  child: CartPage(
                    cartItems: extra['cartItems'] as Map<int, int>,
                    products: (extra['products'] as List).cast<ListProductsModel>(),
                  ),
                );
              }
              // Eğer veri yoksa boş sepet göster
              return const NoTransitionPage(
                key: ValueKey('cart'),
                child: CartPage(
                  cartItems: {},
                  products: [],
                ),
              );
            },
          ),
          GoRoute(
            name: 'settings',
            path: '/settings',
            parentNavigatorKey: _shellNavigatorKey,
            pageBuilder: (context, state) {
              return const NoTransitionPage(
                key: ValueKey('settings'),
                child: SettingsPage(),
              );
            },
          ),
        ],
      )
    ],
  );
}

final router = createRouter();
