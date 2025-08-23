part of 'get_list_details_bloc.dart';

@freezed
class GetListDetailsEvent with _$GetListDetailsEvent {
  const factory GetListDetailsEvent.getListDetails(String listId) = _GetListDetails;
}
