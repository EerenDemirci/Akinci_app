part of 'daily_report_bloc.dart';

@freezed
class DailyReportState with _$DailyReportState {
  const factory DailyReportState.loading() = _Loading;
  const factory DailyReportState.loaded({
    required List<BranchModel> branches,
    required List<ListCashBoxesModel> cashBoxes,
    required List<ListActiveEodModel> eodSessions,
    required DailyReportData reportData,
    int? selectedBranchId,
    int? selectedCashBoxId,
    @Default(TimeRange.year) TimeRange selectedTimeRange,
  }) = _Loaded;
  const factory DailyReportState.error(String message) = _Error;
}

