part of 'get_user_bloc.dart';

@freezed
class GetUserState with _$GetUserState {
  const factory GetUserState.loading() = _Loading;
  const factory GetUserState.loaded({required Query_MobileGetUser_mobileGetUser user}) = _Loaded;
  const factory GetUserState.error(String message) = _Error;
}
