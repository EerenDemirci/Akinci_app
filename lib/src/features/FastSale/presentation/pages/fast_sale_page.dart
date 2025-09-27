import 'package:flutter/material.dart';
import 'package:custom_sliding_segmented_control/custom_sliding_segmented_control.dart';
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/fastsale_bloc.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/listCashBoxesBloc/list_cash_boxes_bloc.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/bloc/active_list_eod_bloc.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/cart_sheet.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/product_card.dart';

class FastSalePage extends StatefulWidget {
  const FastSalePage({super.key});

  @override
  State<FastSalePage> createState() => _FastSalePageState();
}

class _FastSalePageState extends State<FastSalePage> {
  final TextEditingController _barcodeOrSearchController = TextEditingController();
  final TextEditingController _productSearchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_Product> _products = [];
  int _currentPage = 1;
  final int _perPage = 20;
  bool _isLoading = false;
  bool _hasMore = true;
  Timer? _searchDebounce;
  String _lastSearch = '';
  String _requestSearchSnapshot = '';
  late final FastsaleBloc _bloc;

  final Map<String, _CartItem> _cart = {};

  @override
  void initState() {
    super.initState();
    _bloc = FastsaleBloc(fastSaleRepository: FastSaleRepository());
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(FastsaleEvent.getListProducts('desc', null, _currentPage, _perPage, '', 'id'));
    });
  }

  void _openCashSheet() {
    String selectedKey = 'overview';
    int segmentNonce = 0;
    final TextEditingController openingBalanceCtrl = TextEditingController(text: '0');
    final TextEditingController notesCtrl = TextEditingController();
    bool isSubmitting = false;
    List<_CashRegister> cashRegisters = [];
    int? selectedCashId;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      clipBehavior: Clip.antiAlias,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheet) {
            final _CashRegister? selectedCash =
                selectedCashId == null ? null : cashRegisters.firstWhere((e) => e.id == selectedCashId);
            Widget buildContent() {
              switch (selectedKey) {
                case 'open_day':
                  Future<void> submit() async {
                    if (isSubmitting) return;
                    if (selectedCashId == null) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(const SnackBar(content: Text('Lütfen bir kasa seçin')));
                      return;
                    }
                    setSheet(() => isSubmitting = true);
                    final double openingBalance = double.tryParse(openingBalanceCtrl.text.trim()) ?? 0.0;
                    final String notesOpening = notesCtrl.text.trim();
                    final String sessionDate = DateTime.now().toUtc().toIso8601String().split('.').first + 'Z';
                    final repo = FastSaleRepository();
                    final bool ok = await repo.openEod(
                      selectedCashId!,
                      sessionDate,
                      openingBalance,
                      notesOpening,
                    );
                    setSheet(() => isSubmitting = false);
                    if (!mounted) return;
                    if (ok) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gün başarıyla açıldı')));
                      // Seçili kasayı aktif yap ve aktif oturum sekmesine geç
                      setSheet(() {
                        final int idx = cashRegisters.indexWhere((e) => e.id == selectedCashId);
                        if (idx != -1) {
                          final current = cashRegisters[idx];
                          cashRegisters[idx] = _CashRegister(
                            id: current.id,
                            name: current.name,
                            currencyValue: current.currencyValue,
                            currencyLabel: current.currencyLabel,
                            currencySymbol: current.currencySymbol,
                            hasActiveSession: true,
                            colorHex: current.colorHex,
                          );
                        }
                        selectedKey = 'active_session';
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Gün açılırken bir hata oluştu')),
                      );
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Yeni Gün Aç', style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 16),
                        Text('Açılış Bakiyesi', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 6),
                        TextField(
                          controller: openingBalanceCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(hintText: '0'),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Text('Notlar', style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(width: 6),
                            Text('(isteğe bağlı)', style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: notesCtrl,
                          minLines: 4,
                          maxLines: 6,
                          decoration: const InputDecoration(hintText: 'Açılış ile ilgili notlar...'),
                        ),
                        const SizedBox(height: 28),
                        Row(
                          children: [
                            OutlinedButton(
                              onPressed: () => Navigator.of(context).pop(),
                              style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
                              child: const Text('İptal'),
                            ),
                            const Spacer(),
                            ElevatedButton(
                              onPressed: isSubmitting ? null : submit,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                shape: const StadiumBorder(),
                              ),
                              child: isSubmitting
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                    )
                                  : const Text('Gün Aç'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                case 'active_session':
                  return BlocProvider(
                    create: (_) => ActiveListEodBloc(fastSaleRepository: FastSaleRepository())
                      ..add(const ActiveListEodEvent.getListActiveEod()),
                    child: BlocBuilder<ActiveListEodBloc, ActiveListEodState>(
                      builder: (context, state) {
                        return Padding(
                          padding: const EdgeInsets.all(16),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(.2),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Theme.of(context).dividerColor.withOpacity(.3)),
                            ),
                            padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                            child: state.when(
                              initial: () => const Center(child: CircularProgressIndicator()),
                              loading: () => const Center(child: CircularProgressIndicator()),
                              error: (message) => Center(child: Text(message)),
                              loaded: (list) {
                                if (list.isEmpty) {
                                  return Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Text('Aktif oturum bulunamadı',
                                          style: Theme.of(context).textTheme.bodyMedium),
                                    ),
                                  );
                                }
                                return ListView.separated(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: list.length,
                                  separatorBuilder: (_, __) => const Divider(height: 24),
                                  itemBuilder: (context, index) {
                                    final item = list[index];
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('${selectedCash?.name ?? 'Kasa'} - Aktif Oturum',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(fontWeight: FontWeight.w700)),
                                        const SizedBox(height: 16),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('Oturum Bilgileri',
                                                      style: Theme.of(context).textTheme.titleSmall),
                                                  const SizedBox(height: 12),
                                                  Row(children: [
                                                    const Expanded(child: Text('Oturum Tarihi:')),
                                                    Text(
                                                        '${item.sessionDate.day.toString().padLeft(2, '0')}.${item.sessionDate.month.toString().padLeft(2, '0')}.${item.sessionDate.year}')
                                                  ]),
                                                  const SizedBox(height: 10),
                                                  Row(children: [
                                                    const Expanded(child: Text('Açılış Zamanı:')),
                                                    Text(TimeOfDay.fromDateTime(item.openedAt).format(context))
                                                  ]),
                                                  const SizedBox(height: 10),
                                                  Row(children: [
                                                    const Expanded(child: Text('Açan Kullanıcı:')),
                                                    Text(item.openedByUserName)
                                                  ]),
                                                  const SizedBox(height: 10),
                                                  Row(children: [
                                                    const Expanded(child: Text('Açılış Bakiyesi:')),
                                                    Text('${item.openingBalance} ${item.currencySymbol}')
                                                  ]),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 24),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('İşlem Özeti', style: Theme.of(context).textTheme.titleSmall),
                                                  const SizedBox(height: 12),
                                                  Row(children: [
                                                    const Expanded(child: Text('Nakit Satışlar:')),
                                                    Text('${item.calculatedCashSales} ${item.currencySymbol}')
                                                  ]),
                                                  const SizedBox(height: 10),
                                                  Row(children: [
                                                    const Expanded(child: Text('Kart Satışları:')),
                                                    Text('${item.calculatedCardSales} ${item.currencySymbol}')
                                                  ]),
                                                  const SizedBox(height: 10),
                                                  Row(children: [
                                                    const Expanded(child: Text('Diğer Ödemeler:')),
                                                    Text('${item.calculatedOtherPaymentsTotal} ${item.currencySymbol}')
                                                  ]),
                                                  const SizedBox(height: 10),
                                                  Divider(color: Theme.of(context).dividerColor.withOpacity(.3)),
                                                  const SizedBox(height: 10),
                                                  Row(children: [
                                                    const Expanded(child: Text('Toplam Satışlar:')),
                                                    Text('${item.calculatedTotalSales} ${item.currencySymbol}')
                                                  ]),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 24),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('İadeler', style: Theme.of(context).textTheme.titleSmall),
                                                  const SizedBox(height: 12),
                                                  Row(children: [
                                                    const Expanded(child: Text('Nakit iadeler:')),
                                                    Text('${item.calculatedCashRefunds} ${item.currencySymbol}')
                                                  ]),
                                                  const SizedBox(height: 10),
                                                  Row(children: [
                                                    const Expanded(child: Text('Kart iadeleri:')),
                                                    Text('${item.calculatedCardRefunds} ${item.currencySymbol}')
                                                  ]),
                                                  const SizedBox(height: 10),
                                                  Divider(color: Theme.of(context).dividerColor.withOpacity(.3)),
                                                  const SizedBox(height: 10),
                                                  Row(children: [
                                                    const Expanded(child: Text('Toplam iadeler:')),
                                                    Text('${item.calculatedTotalRefunds} ${item.currencySymbol}')
                                                  ]),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 24),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('Beklenen Durum', style: Theme.of(context).textTheme.titleSmall),
                                                  const SizedBox(height: 12),
                                                  Row(children: [
                                                    const Expanded(child: Text('Toplam İşlem Sayısı:')),
                                                    Text('${item.totalTransactionsCount}')
                                                  ]),
                                                  const SizedBox(height: 10),
                                                  Row(children: [
                                                    const Expanded(child: Text('Beklenen Kapanış Bakiyesi:')),
                                                    Text('${item.expectedClosingBalance} ${item.currencySymbol}')
                                                  ]),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 16),
                                        Row(
                                          children: [
                                            const Spacer(),
                                            ElevatedButton(
                                              onPressed: () {
                                                final TextEditingController actualCtrl =
                                                    TextEditingController(text: '0');
                                                final TextEditingController notesCtrl = TextEditingController();
                                                final int expected = item.expectedClosingBalance;

                                                showModalBottomSheet(
                                                  context: context,
                                                  isScrollControlled: true,
                                                  useSafeArea: true,
                                                  backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
                                                  shape: const RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                                  ),
                                                  builder: (context) {
                                                    bool isClosing = false;
                                                    return StatefulBuilder(
                                                      builder: (context, setClose) {
                                                        Future<void> onCloseDay() async {
                                                          if (isClosing) return;
                                                          final double actual =
                                                              double.tryParse(actualCtrl.text.trim()) ?? 0.0;
                                                          setClose(() => isClosing = true);
                                                          final repo = FastSaleRepository();
                                                          final res = await repo.getCloseEodSession(
                                                            item.id,
                                                            notesCtrl.text.trim(),
                                                            actual,
                                                          );
                                                          setClose(() => isClosing = false);
                                                          if (!mounted) return;
                                                          if ((res?.success ?? false) || res?.data != null) {
                                                            Navigator.of(context).pop();
                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                              const SnackBar(content: Text('Gün başarıyla kapatıldı')),
                                                            );
                                                            setSheet(() {
                                                              final int idx = cashRegisters
                                                                  .indexWhere((e) => e.id == selectedCashId);
                                                              if (idx != -1) {
                                                                final current = cashRegisters[idx];
                                                                cashRegisters[idx] = _CashRegister(
                                                                  id: current.id,
                                                                  name: current.name,
                                                                  currencyValue: current.currencyValue,
                                                                  currencyLabel: current.currencyLabel,
                                                                  currencySymbol: current.currencySymbol,
                                                                  hasActiveSession: false,
                                                                  colorHex: current.colorHex,
                                                                );
                                                              }
                                                              selectedKey = 'overview';
                                                            });
                                                            try {
                                                              context
                                                                  .read<ActiveListEodBloc>()
                                                                  .add(const ActiveListEodEvent.getListActiveEod());
                                                            } catch (_) {}
                                                          } else {
                                                            final String message = res?.message?.toString() ??
                                                                'Gün kapatma işlemi başarısız';
                                                            ScaffoldMessenger.of(context)
                                                                .showSnackBar(SnackBar(content: Text(message)));
                                                          }
                                                        }

                                                        return SingleChildScrollView(
                                                          padding: EdgeInsets.only(
                                                            left: 16,
                                                            right: 16,
                                                            top: 16,
                                                            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                                                          ),
                                                          child: Column(
                                                            mainAxisSize: MainAxisSize.min,
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text('Gün Kapat',
                                                                  style: Theme.of(context).textTheme.titleLarge),
                                                              const SizedBox(height: 12),
                                                              Container(
                                                                width: double.infinity,
                                                                padding: const EdgeInsets.all(16),
                                                                decoration: BoxDecoration(
                                                                  color: Theme.of(context)
                                                                      .colorScheme
                                                                      .surfaceVariant
                                                                      .withOpacity(.2),
                                                                  borderRadius: BorderRadius.circular(12),
                                                                  border: Border.all(
                                                                    color:
                                                                        Theme.of(context).dividerColor.withOpacity(.3),
                                                                  ),
                                                                ),
                                                                child: Column(
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        const Icon(Icons.info_outline_rounded,
                                                                            size: 18),
                                                                        const SizedBox(width: 8),
                                                                        Text('Beklenen Kapanış Bakiyesi Bilgisi',
                                                                            style:
                                                                                Theme.of(context).textTheme.titleSmall),
                                                                      ],
                                                                    ),
                                                                    const SizedBox(height: 8),
                                                                    Text(
                                                                      'Beklenen kapanış bakiyesi = Açılış bakiyesi (${item.openingBalance} ${item.currencySymbol}) + Nakit Satışlar (${item.calculatedCashSales} ${item.currencySymbol}) - Nakit İadeler (${item.calculatedCashRefunds} ${item.currencySymbol})',
                                                                      style: Theme.of(context).textTheme.bodySmall,
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              const SizedBox(height: 16),
                                                              Row(
                                                                children: [
                                                                  Expanded(
                                                                    child: Column(
                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                      children: [
                                                                        Text('Beklenen Kapanış Bakiyesi',
                                                                            style:
                                                                                Theme.of(context).textTheme.titleSmall),
                                                                        const SizedBox(height: 6),
                                                                        TextField(
                                                                          readOnly: true,
                                                                          decoration: InputDecoration(
                                                                            hintText:
                                                                                '$expected ${item.currencySymbol}',
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  const SizedBox(width: 16),
                                                                  Expanded(
                                                                    child: Column(
                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                      children: [
                                                                        Text('Gerçek Kapanış Bakiyesi',
                                                                            style:
                                                                                Theme.of(context).textTheme.titleSmall),
                                                                        const SizedBox(height: 6),
                                                                        TextField(
                                                                          controller: actualCtrl,
                                                                          keyboardType:
                                                                              const TextInputType.numberWithOptions(
                                                                                  decimal: true),
                                                                          decoration: InputDecoration(
                                                                            hintText: '0',
                                                                            suffixText: item.currencyLabel,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              const SizedBox(height: 16),
                                                              Text('Notlar (İsteğe Bağlı)',
                                                                  style: Theme.of(context).textTheme.titleSmall),
                                                              const SizedBox(height: 6),
                                                              TextField(
                                                                controller: notesCtrl,
                                                                minLines: 3,
                                                                maxLines: 5,
                                                                decoration: const InputDecoration(
                                                                    hintText: 'Kapanış ile ilgili notlar...'),
                                                              ),
                                                              const SizedBox(height: 16),
                                                              Row(
                                                                children: [
                                                                  OutlinedButton(
                                                                    onPressed: () => Navigator.of(context).pop(),
                                                                    style: OutlinedButton.styleFrom(
                                                                        shape: const StadiumBorder()),
                                                                    child: const Text('İptal'),
                                                                  ),
                                                                  const Spacer(),
                                                                  ElevatedButton(
                                                                    onPressed: isClosing ? null : onCloseDay,
                                                                    style: ElevatedButton.styleFrom(
                                                                      backgroundColor: AppColors.primary,
                                                                      foregroundColor: Colors.white,
                                                                      shape: const StadiumBorder(),
                                                                    ),
                                                                    child: isClosing
                                                                        ? const SizedBox(
                                                                            height: 18,
                                                                            width: 18,
                                                                            child: CircularProgressIndicator(
                                                                                strokeWidth: 2, color: Colors.white),
                                                                          )
                                                                        : const Text('Gün Kapat'),
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: AppColors.primary,
                                                foregroundColor: Colors.white,
                                                shape: const StadiumBorder(),
                                              ),
                                              child: const Text('Günü Kapat'),
                                            ),
                                          ],
                                        )
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  );
                case 'overview':
                default:
                  final Color statusColor =
                      (selectedCash?.hasActiveSession ?? false) ? Colors.greenAccent : Colors.redAccent;
                  final IconData statusIcon =
                      (selectedCash?.hasActiveSession ?? false) ? Icons.check_circle_rounded : Icons.cancel_rounded;
                  final String statusText = (selectedCash?.hasActiveSession ?? false) ? 'Açık' : 'Kapalı';
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Genel Bakış', style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text('Durum: ', style: Theme.of(context).textTheme.titleMedium),
                                      const SizedBox(width: 4),
                                      Icon(statusIcon, color: statusColor, size: 18),
                                      const SizedBox(width: 6),
                                      Text(statusText,
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(color: statusColor)),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Text('Kasa ID: ${selectedCash?.id ?? '-'}',
                                      style: Theme.of(context).textTheme.titleMedium),
                                  const SizedBox(height: 16),
                                  Text('Para Birimi: ${selectedCash?.currencyValue ?? '-'}',
                                      style: Theme.of(context).textTheme.titleMedium),
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                ElevatedButton(
                                  onPressed: () => setSheet(
                                    () => selectedKey =
                                        (selectedCash?.hasActiveSession ?? false) ? 'active_session' : 'open_day',
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: Colors.white,
                                    shape: const StadiumBorder(),
                                  ),
                                  child: Text(
                                    (selectedCash?.hasActiveSession ?? false) ? 'Aktif Oturumu Yönet' : 'Yeni Gün Aç',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  );
              }
            }

            return SafeArea(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.9,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 8),
                    Center(
                      child: Container(
                        height: 4,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.outlineVariant,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Expanded(
                      child: BlocProvider(
                        create: (_) => ListCashBoxesBloc(fastSaleRepository: FastSaleRepository())
                          ..add(const ListCashBoxesEvent.getListCashBoxes()),
                        child: BlocListener<ListCashBoxesBloc, ListCashBoxesState>(
                          listener: (context, state) {
                            state.maybeWhen(
                              loaded: (list) {
                                final mapped = list
                                    .map((m) => _CashRegister(
                                          id: m.id,
                                          name: m.name,
                                          currencyValue: m.currency.value,
                                          currencyLabel: m.currency.label,
                                          currencySymbol: m.currency.symbol,
                                          hasActiveSession: m.hasActiveSession,
                                          colorHex: m.color,
                                        ))
                                    .toList();
                                setSheet(() {
                                  cashRegisters = mapped;
                                  selectedCashId ??= mapped.isNotEmpty ? mapped.first.id : null;
                                });
                              },
                              orElse: () {},
                            );
                          },
                          child: Scaffold(
                            backgroundColor: Colors.transparent,
                            drawer: Drawer(
                              width: 300,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(16),
                                  bottomRight: Radius.circular(16),
                                ),
                              ),
                              child: SafeArea(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Kasalar', style: Theme.of(context).textTheme.titleMedium),
                                      const SizedBox(height: 12),
                                      Expanded(
                                        child: cashRegisters.isEmpty
                                            ? const Center(child: CircularProgressIndicator())
                                            : ListView.separated(
                                                itemCount: cashRegisters.length,
                                                separatorBuilder: (_, __) => const SizedBox(height: 10),
                                                itemBuilder: (context, index) {
                                                  final item = cashRegisters[index];
                                                  final bool selected = item.id == selectedCashId;
                                                  final Color selectedColor = AppColors.primary;
                                                  return TextButton(
                                                    onPressed: () {
                                                      setSheet(() {
                                                        selectedCashId = item.id;
                                                        selectedKey = 'overview';
                                                      });
                                                      Navigator.of(context).maybePop();
                                                    },
                                                    style: TextButton.styleFrom(
                                                      backgroundColor: selected
                                                          ? selectedColor
                                                          : Theme.of(context)
                                                              .colorScheme
                                                              .surfaceVariant
                                                              .withOpacity(.08),
                                                      foregroundColor: selected ? Colors.white : null,
                                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                                                      shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.circular(28)),
                                                    ),
                                                    child: Align(
                                                      alignment: Alignment.centerLeft,
                                                      child: Text(item.name,
                                                          style: Theme.of(context)
                                                              .textTheme
                                                              .titleSmall
                                                              ?.copyWith(fontWeight: FontWeight.w600)),
                                                    ),
                                                  );
                                                },
                                              ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            body: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(8, 16, 16, 8),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Builder(
                                        builder: (ctx) => IconButton(
                                          onPressed: () => Scaffold.of(ctx).openDrawer(),
                                          icon: const Icon(Icons.menu_rounded),
                                          tooltip: 'Kasaları Aç',
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const SizedBox(width: 8),
                                      IconButton(
                                        onPressed: () => Navigator.of(context).pop(),
                                        icon: const Icon(Icons.close_rounded),
                                        tooltip: 'Kapat',
                                      ),
                                    ],
                                  ),
                                ),
                                const Divider(height: 1),
                                SizedBox(height: 16),
                                CustomSlidingSegmentedControl<String>(
                                  key: ValueKey('$selectedKey:$segmentNonce'),
                                  initialValue: selectedKey,
                                  fixedWidth: null,
                                  children: {
                                    'overview': Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.dashboard_rounded, size: 18),
                                          const SizedBox(width: 8),
                                          Text('Genel Bakış',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium
                                                  ?.copyWith(fontWeight: FontWeight.w600)),
                                        ],
                                      ),
                                    ),
                                    'open_day': Opacity(
                                      opacity: (selectedCash?.hasActiveSession ?? false) ? .35 : 1,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.wb_sunny_outlined, size: 18),
                                            const SizedBox(width: 8),
                                            Text('Gün Aç',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelMedium
                                                    ?.copyWith(fontWeight: FontWeight.w600)),
                                          ],
                                        ),
                                      ),
                                    ),
                                    'active_session': Opacity(
                                      opacity: (selectedCash?.hasActiveSession ?? false) ? 1 : .35,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.play_circle_outline, size: 18),
                                            const SizedBox(width: 8),
                                            Text('Aktif',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelMedium
                                                    ?.copyWith(fontWeight: FontWeight.w600)),
                                          ],
                                        ),
                                      ),
                                    ),
                                  },
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(.5),
                                    borderRadius: BorderRadius.circular(32),
                                    border: Border.all(
                                      color: Theme.of(context).colorScheme.outlineVariant.withOpacity(.6),
                                    ),
                                  ),
                                  thumbDecoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(28),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.primary.withOpacity(.25),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  duration: const Duration(milliseconds: 200),
                                  curve: Curves.easeOutCubic,
                                  onValueChanged: (value) {
                                    final String v = value;
                                    final bool isOpenDayDisabled = (selectedCash?.hasActiveSession ?? false);
                                    final bool isActiveSessionDisabled = !(selectedCash?.hasActiveSession ?? false);
                                    if (v == 'open_day' && isOpenDayDisabled) {
                                      setSheet(() => segmentNonce += 1);
                                      return;
                                    }
                                    if (v == 'active_session' && isActiveSessionDisabled) {
                                      setSheet(() => segmentNonce += 1);
                                      return;
                                    }
                                    setSheet(() => selectedKey = v);
                                  },
                                ),
                                Expanded(
                                  child: SingleChildScrollView(
                                    padding: const EdgeInsets.only(right: 8, bottom: 16),
                                    child: buildContent(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  double get _subTotal =>
      _cart.values.fold(0.0, (sum, item) => sum + (item.product.price * item.quantity) - item.discount);
  double get _vat => _cart.values.fold(
      0.0, (sum, item) => sum + (((item.product.price * item.quantity) - item.discount) * item.product.vatRate / 100));
  double get _total => _subTotal + _vat;

  void _addToCart(_Product product, int quantity, double discount) {
    final current = _cart[product.id];
    setState(() {
      if (current == null) {
        _cart[product.id] = _CartItem(product: product, quantity: quantity, discount: discount);
      } else {
        _cart[product.id] =
            current.copyWith(quantity: current.quantity + quantity, discount: current.discount + discount);
      }
    });
  }

  void _removeFromCart(String productId) {
    setState(() {
      _cart.remove(productId);
    });
  }

  void _updateCartItem(String productId, {int? quantity, double? discount}) {
    final current = _cart[productId];
    if (current == null) return;
    setState(() {
      _cart[productId] =
          current.copyWith(quantity: quantity ?? current.quantity, discount: discount ?? current.discount);
    });
  }

  void _openCartSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
      builder: (context) {
        return CartSheet(
          items: _cart.values
              .map((e) => CartSheetItem(
                    id: e.product.id,
                    title: e.product.name,
                    note: e.product.sku,
                    price: e.product.price,
                    vatRate: e.product.vatRate,
                    quantity: e.quantity,
                    discount: e.discount,
                  ))
              .toList(),
          onQuantityChanged: (id, q) => _updateCartItem(id, quantity: q),
          onDiscountChanged: (id, d) => _updateCartItem(id, discount: d),
          onRemove: _removeFromCart,
          subTotal: _subTotal,
          vatTotal: _vat,
          grandTotal: _total,
        );
      },
    );
  }

  void _onAddProduct() {
    final barcodeCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    final priceCtrl = TextEditingController(text: '0');
    final openingStockCtrl = TextEditingController(text: '0');
    String currency = 'TRY';
    int vatPercentage = 0;
    String unit = 'C62';
    String type = 'tracked';
    bool isSaving = false;

    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: Theme.of(context).bottomSheetTheme.backgroundColor,
        builder: (context) {
          return StatefulBuilder(builder: (context, setSheet) {
            Future<void> onSave() async {
              if (isSaving) return;
              setSheet(() => isSaving = true);
              final res = await FastSaleRepository().createProductWithParams(
                name: nameCtrl.text.trim(),
                barcode: barcodeCtrl.text.trim(),
                retailSellingPrice: double.tryParse(priceCtrl.text.trim()) ?? 0,
                retailCurrency: currency,
                taxRate: '${vatPercentage}_kdv',
                unitCode: unit,
                type: type,
                quantity: int.tryParse(openingStockCtrl.text.trim()) ?? 0,
                categoryIds: const <int>[],
              );
              setSheet(() => isSaving = false);
              final bool success =
                  res is Map<String, dynamic> ? (res['success'] == true) : (res is bool ? res == true : false);
              if (success) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ürün oluşturuldu')));
                  Navigator.of(context).pop();
                  _resetAndFetch();
                }
              } else {
                final String message =
                    res is Map<String, dynamic> ? (res['message']?.toString() ?? 'Kayıt başarısız') : 'Kayıt başarısız';
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
                }
              }
            }

            return SingleChildScrollView(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.add_circle_outline),
                          const SizedBox(width: 8),
                          Text('Yeni Ürün Ekle', style: Theme.of(context).textTheme.titleLarge),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Temel bilgileri doldurup kaydedin.', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 16),
                  Text('Barkod'),
                  TextField(controller: barcodeCtrl, decoration: const InputDecoration(hintText: 'Barkod girin...')),
                  const SizedBox(height: 12),
                  Text('Ürün Adı'),
                  TextField(controller: nameCtrl, decoration: const InputDecoration(hintText: 'Ürün adı...')),
                  const SizedBox(height: 12),
                  Text('Fiyat'),
                  TextField(
                    controller: priceCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(hintText: '0'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('Para Birimi'),
                          DropdownButtonFormField<String>(
                            value: currency,
                            items: const [
                              DropdownMenuItem(value: 'TRY', child: Text('Türk Lirası')),
                              DropdownMenuItem(value: 'USD', child: Text('Amerikan Doları')),
                              DropdownMenuItem(value: 'EUR', child: Text('Euro')),
                              DropdownMenuItem(value: 'GBP', child: Text('İngiliz Sterlini')),
                            ],
                            onChanged: (v) => setSheet(() => currency = v ?? 'TRY'),
                          ),
                        ]),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('KDV'),
                          DropdownButtonFormField<int>(
                            value: vatPercentage,
                            items: const [
                              DropdownMenuItem(value: 0, child: Text('%0 KDV')),
                              DropdownMenuItem(value: 1, child: Text('%1 KDV')),
                              DropdownMenuItem(value: 10, child: Text('%10 KDV')),
                              DropdownMenuItem(value: 20, child: Text('%20 KDV')),
                            ],
                            onChanged: (v) => setSheet(() => vatPercentage = v ?? 0),
                          ),
                        ]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('Birim'),
                          DropdownButtonFormField<String>(
                            value: unit,
                            items: const [
                              DropdownMenuItem(value: 'C62', child: Text('C62')),
                              DropdownMenuItem(value: 'MON', child: Text('MON')),
                              DropdownMenuItem(value: '5C', child: Text('5C')),
                              DropdownMenuItem(value: 'T3', child: Text('T3')),
                              DropdownMenuItem(value: 'QB', child: Text('QB')),
                              DropdownMenuItem(value: 'PR', child: Text('PR')),
                              DropdownMenuItem(value: 'SA', child: Text('SA')),
                              DropdownMenuItem(value: 'MIN', child: Text('MIN')),
                              DropdownMenuItem(value: 'DMQ', child: Text('DMQ')),
                              DropdownMenuItem(value: 'BE', child: Text('BE')),
                              DropdownMenuItem(value: 'LM', child: Text('LM')),
                              DropdownMenuItem(value: 'DZN', child: Text('DZN')),
                              DropdownMenuItem(value: 'GRM', child: Text('GRM')),
                              DropdownMenuItem(value: 'DAY', child: Text('DAY')),
                              DropdownMenuItem(value: 'WEE', child: Text('WEE')),
                              DropdownMenuItem(value: 'H18', child: Text('H18')),
                              DropdownMenuItem(value: 'INQ', child: Text('INQ')),
                              DropdownMenuItem(value: 'CT', child: Text('CT')),
                              DropdownMenuItem(value: 'KGM', child: Text('KGM')),
                              DropdownMenuItem(value: 'B32', child: Text('B32')),
                              DropdownMenuItem(value: 'KMT', child: Text('KMT')),
                              DropdownMenuItem(value: 'KWH', child: Text('KWH')),
                              DropdownMenuItem(value: 'PK', child: Text('PK')),
                              DropdownMenuItem(value: 'BB', child: Text('BB')),
                              DropdownMenuItem(value: 'BX', child: Text('BX')),
                              DropdownMenuItem(value: 'LTR', child: Text('LTR')),
                              DropdownMenuItem(value: 'MTR', child: Text('MTR')),
                              DropdownMenuItem(value: 'MTK', child: Text('MTK')),
                              DropdownMenuItem(value: 'MTQ', child: Text('MTQ')),
                              DropdownMenuItem(value: 'MLT', child: Text('MLT')),
                              DropdownMenuItem(value: 'MMT', child: Text('MMT')),
                              DropdownMenuItem(value: 'MMK', child: Text('MMK')),
                              DropdownMenuItem(value: 'MMQ', child: Text('MMQ')),
                              DropdownMenuItem(value: 'PA', child: Text('PA')),
                              DropdownMenuItem(value: 'RO', child: Text('RO')),
                              DropdownMenuItem(value: 'HUR', child: Text('HUR')),
                              DropdownMenuItem(value: 'SEC', child: Text('SEC')),
                              DropdownMenuItem(value: 'CLT', child: Text('CLT')),
                              DropdownMenuItem(value: 'CMT', child: Text('CMT')),
                              DropdownMenuItem(value: 'CMK', child: Text('CMK')),
                              DropdownMenuItem(value: 'CMQ', child: Text('CMQ')),
                              DropdownMenuItem(value: 'NIU', child: Text('NIU')),
                              DropdownMenuItem(value: 'SET', child: Text('SET')),
                              DropdownMenuItem(value: '5B', child: Text('5B')),
                              DropdownMenuItem(value: 'EA', child: Text('EA')),
                              DropdownMenuItem(value: 'T0', child: Text('T0')),
                              DropdownMenuItem(value: 'TN', child: Text('TN')),
                              DropdownMenuItem(value: '26', child: Text('26')),
                              DropdownMenuItem(value: 'CCT', child: Text('CCT')),
                              DropdownMenuItem(value: 'SW', child: Text('SW')),
                              DropdownMenuItem(value: 'ANN', child: Text('ANN')),
                            ],
                            onChanged: (v) => setSheet(() => unit = v ?? 'C62'),
                          ),
                        ]),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('Ürün Tipi'),
                          DropdownButtonFormField<String>(
                            value: type,
                            items: const [
                              DropdownMenuItem(value: 'tracked', child: Text('Takipli')),
                              DropdownMenuItem(value: 'untracked', child: Text('Takipsiz')),
                            ],
                            onChanged: (v) => setSheet(() => type = v ?? 'tracked'),
                          ),
                        ]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Başlangıç Stok'),
                  TextField(
                    controller: openingStockCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(hintText: '0'),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: isSaving ? null : onSave,
                          child: isSaving
                              ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2))
                              : const Text('Kaydet'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Vazgeç'),
                  ),
                ],
              ),
            );
          });
        });
  }

  @override
  void dispose() {
    _barcodeOrSearchController.dispose();
    _productSearchController.dispose();
    _scrollController.dispose();
    _searchDebounce?.cancel();
    _bloc.close();
    super.dispose();
  }

  void _onScroll() {
    if (!_hasMore || _isLoading) return;
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _fetchPage();
    }
  }

  void _resetAndFetch() {
    setState(() {
      _products.clear();
      _currentPage = 1;
      _hasMore = true;
    });
    _fetchPage(force: true);
  }

  void _fetchPage({bool force = false}) {
    if (_isLoading && !force) return;
    setState(() {
      _isLoading = true;
    });
    _requestSearchSnapshot = _productSearchController.text.trim();
    _bloc.add(FastsaleEvent.getListProducts(
      'desc',
      null,
      _currentPage,
      _perPage,
      _requestSearchSnapshot,
      'id',
    ));
  }

  void _onSearchChanged() {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 400), () {
      final q = _productSearchController.text.trim();
      if (q.isEmpty || q.length >= 2) {
        if (q == _lastSearch) return;
        _lastSearch = q;
        _resetAndFetch();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(
          title: SizedBox(
            height: 44,
            child: TextField(
              controller: _barcodeOrSearchController,
              decoration: InputDecoration(
                hintText: 'Barkod girin veya taratın…',
                prefixIcon: const Icon(Icons.qr_code_scanner_rounded),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search_rounded),
                  onPressed: () {
                    _productSearchController.text = _barcodeOrSearchController.text;
                    _resetAndFetch();
                  },
                ),
              ),
              onChanged: (v) {
                _productSearchController.text = v;
                _onSearchChanged();
              },
              onSubmitted: (_) {
                _productSearchController.text = _barcodeOrSearchController.text;
                _resetAndFetch();
              },
            ),
          ),
          actions: [
            IconButton(
              onPressed: _onAddProduct,
              tooltip: 'Ürün Ekle',
              icon: const Icon(Icons.add_circle_outline),
            ),
            IconButton(
              onPressed: _openCashSheet,
              tooltip: 'Varsayılan Kasa',
              icon: const Icon(Icons.point_of_sale_rounded),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () {},
              tooltip: 'Müşteri Seç',
              icon: const Icon(Icons.person_search_rounded),
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: BlocListener<FastsaleBloc, FastsaleState>(
          listener: (context, state) {
            state.maybeWhen(
              loaded: (listProducts) {
                if (_requestSearchSnapshot != _productSearchController.text.trim()) {
                  // Stale response for a previous search; stop spinner but don't mutate list
                  setState(() {
                    _isLoading = false;
                  });
                  return;
                }
                final items = listProducts
                    .map((m) => _Product(
                          id: m.id.toString(),
                          name: m.name,
                          sku: m.sku ?? '',
                          barcode: m.barcode ?? '',
                          price: m.retailSellingPrice?.toDouble() ?? 0,
                          stock: m.stockQuantity ?? 0,
                          vatRate: m.retailTaxRate?.percentage ?? 0,
                          currency: m.retailCurrency?.symbol ?? 'TRY',
                        ))
                    .toList();
                setState(() {
                  _products.addAll(items);
                  _isLoading = false;
                  _currentPage += 1;
                  if (items.length < _perPage) {
                    _hasMore = false;
                  }
                });
              },
              error: (message) {
                // Even if stale, ensure spinner is cleared
                setState(() {
                  _isLoading = false;
                  _hasMore = false;
                });
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
              },
              orElse: () {},
            );
          },
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  controller: _productSearchController,
                  decoration: InputDecoration(
                    hintText: 'Ürün ara…',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search_rounded),
                      onPressed: _resetAndFetch,
                    ),
                  ),
                  onChanged: (_) => _onSearchChanged(),
                  onSubmitted: (_) => _resetAndFetch(),
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    if (_products.isEmpty && !_isLoading)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 64,
                                color: Theme.of(context).hintColor,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Sonuç bulunamadı',
                                style: Theme.of(context).textTheme.titleMedium,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Arama kriterlerinizi değiştirip tekrar deneyin.',
                                style: Theme.of(context).textTheme.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                              if (_productSearchController.text.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                TextButton.icon(
                                  onPressed: () {
                                    _productSearchController.clear();
                                    _resetAndFetch();
                                  },
                                  icon: const Icon(Icons.clear_rounded),
                                  label: const Text('Aramayı temizle'),
                                ),
                              ],
                            ],
                          ),
                        ),
                      )
                    else
                      GridView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: .45,
                        ),
                        itemCount: _products.length,
                        itemBuilder: (context, index) {
                          final p = _products[index];
                          final inCart = _cart.containsKey(p.id);
                          final existing = _cart[p.id];
                          return ProductCard(
                            barcode: p.barcode,
                            title: p.name,
                            sku: p.sku,
                            price: p.price,
                            vatRate: p.vatRate,
                            stockInfo: 'Stok: ${p.stock} Adet',
                            initialQuantity: inCart ? existing!.quantity : 1,
                            onAddToCart: (q, d) => _addToCart(p, q, d),
                            onRemoveFromCart: inCart ? () => _removeFromCart(p.id) : null,
                            currency: p.currency,
                          );
                        },
                      ),
                    if (_isLoading)
                      const Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: _cart.isEmpty
            ? null
            : FloatingActionButton.extended(
                backgroundColor: AppColors.primary,
                onPressed: _openCartSheet,
                icon: const Icon(Icons.shopping_cart_rounded, color: Colors.white),
                label: Text(
                  'Sepet • ${_cart.length} • ${_total.toStringAsFixed(2)} TRY',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
      ),
    );
  }
}

class _Product {
  final String id;
  final String name;
  final String sku;
  final String barcode;
  final double price;
  final int stock;
  final int vatRate;
  final String currency;

  const _Product({
    required this.id,
    required this.name,
    required this.sku,
    required this.barcode,
    required this.price,
    required this.stock,
    required this.vatRate,
    required this.currency,
  });
}

class _CartItem {
  final _Product product;
  final int quantity;
  final double discount;

  const _CartItem({required this.product, required this.quantity, required this.discount});

  _CartItem copyWith({_Product? product, int? quantity, double? discount}) {
    return _CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      discount: discount ?? this.discount,
    );
  }
}

class _CashRegister {
  final int id;
  final String name;
  final String currencyValue;
  final String currencyLabel;
  final String currencySymbol;
  final bool hasActiveSession;
  final String colorHex;

  const _CashRegister({
    required this.id,
    required this.name,
    required this.currencyValue,
    required this.currencyLabel,
    required this.currencySymbol,
    required this.hasActiveSession,
    required this.colorHex,
  });
}
