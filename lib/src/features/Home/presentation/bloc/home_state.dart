part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<ListRetailSalesModel> recentSales;
  final double monthlyTotalAmount;
  final double? growthPercentage;
  final String currency;

  // Pie chart verileri
  final double totalRevenue; // Toplam gelir (mevcut ay)
  final double totalExpenses; // İşletme giderleri (mevcut ay)
  
  // Area chart verileri (son 3 ay)
  final List<Map<String, dynamic>> monthlyChartData; // [{month: 'Eylül', amount: 50000}, ...]

  const HomeLoaded({
    required this.recentSales,
    required this.monthlyTotalAmount,
    this.growthPercentage,
    this.currency = 'TRY',
    required this.totalRevenue,
    required this.totalExpenses,
    required this.monthlyChartData,
  });

  @override
  List<Object?> get props => [
        recentSales,
        monthlyTotalAmount,
        growthPercentage,
        currency,
        totalRevenue,
        totalExpenses,
        monthlyChartData,
      ];
}

class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}

