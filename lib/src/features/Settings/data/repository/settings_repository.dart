import 'package:synclist/src/core/graphql/authgraphql/MobileGetUser.graphql.dart';
import 'package:synclist/src/core/graphql/profile/UpdateProfile.graphql.dart';
import 'package:synclist/src/core/graphql/scheme.graphql.dart';

import 'package:synclist/src/core/network/config.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import '../../../../core/graphql/profile/ChangeUserPrefferedLanguage.graphql.dart';

abstract class ISettingsRepository {
  Future<QueryResult<Query_MobileGetUser>?> getUser();
  Future<QueryResult<Mutation_UpdateProfile>?> updateProfile(
      bool changeAvatar, Input_updateProfileDto updateProfileInput);
  Future<QueryResult<Mutation_ChangeUserPrefferedLanguage>?> changeUserPrefferedLanguage(String langCode);
}

class SettingsRepository extends ISettingsRepository {
  @override
  Future<QueryResult<Query_MobileGetUser>?> getUser() async {
    try {
      final result = await Config.client.query_MobileGetUser();
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_UpdateProfile>?> updateProfile(
      bool changeAvatar, Input_updateProfileDto updateProfileInput) async {
    try {
      final result = await Config.client.mutate_UpdateProfile(Options_Mutation_UpdateProfile(
          variables:
              Variables_Mutation_UpdateProfile(changeAvatar: changeAvatar, updateProfileInput: updateProfileInput)));
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<QueryResult<Mutation_ChangeUserPrefferedLanguage>?> changeUserPrefferedLanguage(String langCode) async {
    try {
      final result = await Config.client.mutate_ChangeUserPrefferedLanguage(
          Options_Mutation_ChangeUserPrefferedLanguage(
              variables: Variables_Mutation_ChangeUserPrefferedLanguage(langCode: langCode)));
      print(result);
      return result;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
