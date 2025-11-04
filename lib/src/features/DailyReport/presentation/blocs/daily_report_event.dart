part of 'daily_report_bloc.dart';

@freezed
class DailyReportEvent with _$DailyReportEvent {
  const factory DailyReportEvent.loadData() = LoadDataEvent;
  const factory DailyReportEvent.filterByBranch(int? branchId) = FilterByBranchEvent;
  const factory DailyReportEvent.filterByCashBox(int? cashBoxId) = FilterByCashBoxEvent;
  const factory DailyReportEvent.filterByTimeRange(TimeRange timeRange) = FilterByTimeRangeEvent;
}

