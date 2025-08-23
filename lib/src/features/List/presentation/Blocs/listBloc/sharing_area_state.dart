part of 'sharing_area_bloc.dart';

class SharingAreaState extends Equatable {
  final List<SharingArea> areas;
  final String? selectedAreaId;
  final List<ShoppingList> lists;

  const SharingAreaState({
    this.areas = const [],
    this.selectedAreaId,
    this.lists = const [],
  });

  SharingArea? get selectedArea => areas.isEmpty
      ? null
      : areas.firstWhere(
          (area) => area.id == selectedAreaId,
          orElse: () => areas.first,
        );

  SharingAreaState copyWith({
    List<SharingArea>? areas,
    String? selectedAreaId,
    List<ShoppingList>? lists,
  }) {
    return SharingAreaState(
      areas: areas ?? this.areas,
      selectedAreaId: selectedAreaId ?? this.selectedAreaId,
      lists: lists ?? this.lists,
    );
  }

  @override
  List<Object?> get props => [areas, selectedAreaId, lists];
}
