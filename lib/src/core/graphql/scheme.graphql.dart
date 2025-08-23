// ignore_for_file: type=lint
class Input_AddItemToListInput {
  factory Input_AddItemToListInput({
    Input_ListItemAttachmentInput? attachment,
    required String itemId,
    required String listId,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    required String workspaceId,
  }) =>
      Input_AddItemToListInput._({
        if (attachment != null) r'attachment': attachment,
        r'itemId': itemId,
        r'listId': listId,
        if (quantity != null) r'quantity': quantity,
        if (quantityType != null) r'quantityType': quantityType,
        if (unitPrice != null) r'unitPrice': unitPrice,
        r'workspaceId': workspaceId,
      });

  Input_AddItemToListInput._(this._$data);

  factory Input_AddItemToListInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('attachment')) {
      final l$attachment = data['attachment'];
      result$data['attachment'] = l$attachment == null
          ? null
          : Input_ListItemAttachmentInput.fromJson(
              (l$attachment as Map<String, dynamic>));
    }
    final l$itemId = data['itemId'];
    result$data['itemId'] = (l$itemId as String);
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    if (data.containsKey('quantity')) {
      final l$quantity = data['quantity'];
      result$data['quantity'] = (l$quantity as num?)?.toDouble();
    }
    if (data.containsKey('quantityType')) {
      final l$quantityType = data['quantityType'];
      result$data['quantityType'] = l$quantityType == null
          ? null
          : fromJson_Enum_QuantityType((l$quantityType as String));
    }
    if (data.containsKey('unitPrice')) {
      final l$unitPrice = data['unitPrice'];
      result$data['unitPrice'] = (l$unitPrice as num?)?.toDouble();
    }
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Input_AddItemToListInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_ListItemAttachmentInput? get attachment =>
      (_$data['attachment'] as Input_ListItemAttachmentInput?);

  String get itemId => (_$data['itemId'] as String);

  String get listId => (_$data['listId'] as String);

  double? get quantity => (_$data['quantity'] as double?);

  Enum_QuantityType? get quantityType =>
      (_$data['quantityType'] as Enum_QuantityType?);

  double? get unitPrice => (_$data['unitPrice'] as double?);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('attachment')) {
      final l$attachment = attachment;
      result$data['attachment'] = l$attachment?.toJson();
    }
    final l$itemId = itemId;
    result$data['itemId'] = l$itemId;
    final l$listId = listId;
    result$data['listId'] = l$listId;
    if (_$data.containsKey('quantity')) {
      final l$quantity = quantity;
      result$data['quantity'] = l$quantity;
    }
    if (_$data.containsKey('quantityType')) {
      final l$quantityType = quantityType;
      result$data['quantityType'] = l$quantityType == null
          ? null
          : toJson_Enum_QuantityType(l$quantityType);
    }
    if (_$data.containsKey('unitPrice')) {
      final l$unitPrice = unitPrice;
      result$data['unitPrice'] = l$unitPrice;
    }
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Input_AddItemToListInput<Input_AddItemToListInput> get copyWith =>
      CopyWith_Input_AddItemToListInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_AddItemToListInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$attachment = attachment;
    final lOther$attachment = other.attachment;
    if (_$data.containsKey('attachment') !=
        other._$data.containsKey('attachment')) {
      return false;
    }
    if (l$attachment != lOther$attachment) {
      return false;
    }
    final l$itemId = itemId;
    final lOther$itemId = other.itemId;
    if (l$itemId != lOther$itemId) {
      return false;
    }
    final l$listId = listId;
    final lOther$listId = other.listId;
    if (l$listId != lOther$listId) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (_$data.containsKey('quantity') !=
        other._$data.containsKey('quantity')) {
      return false;
    }
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$quantityType = quantityType;
    final lOther$quantityType = other.quantityType;
    if (_$data.containsKey('quantityType') !=
        other._$data.containsKey('quantityType')) {
      return false;
    }
    if (l$quantityType != lOther$quantityType) {
      return false;
    }
    final l$unitPrice = unitPrice;
    final lOther$unitPrice = other.unitPrice;
    if (_$data.containsKey('unitPrice') !=
        other._$data.containsKey('unitPrice')) {
      return false;
    }
    if (l$unitPrice != lOther$unitPrice) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$attachment = attachment;
    final l$itemId = itemId;
    final l$listId = listId;
    final l$quantity = quantity;
    final l$quantityType = quantityType;
    final l$unitPrice = unitPrice;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      _$data.containsKey('attachment') ? l$attachment : const {},
      l$itemId,
      l$listId,
      _$data.containsKey('quantity') ? l$quantity : const {},
      _$data.containsKey('quantityType') ? l$quantityType : const {},
      _$data.containsKey('unitPrice') ? l$unitPrice : const {},
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Input_AddItemToListInput<TRes> {
  factory CopyWith_Input_AddItemToListInput(
    Input_AddItemToListInput instance,
    TRes Function(Input_AddItemToListInput) then,
  ) = _CopyWithImpl_Input_AddItemToListInput;

  factory CopyWith_Input_AddItemToListInput.stub(TRes res) =
      _CopyWithStubImpl_Input_AddItemToListInput;

  TRes call({
    Input_ListItemAttachmentInput? attachment,
    String? itemId,
    String? listId,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    String? workspaceId,
  });
  CopyWith_Input_ListItemAttachmentInput<TRes> get attachment;
}

class _CopyWithImpl_Input_AddItemToListInput<TRes>
    implements CopyWith_Input_AddItemToListInput<TRes> {
  _CopyWithImpl_Input_AddItemToListInput(
    this._instance,
    this._then,
  );

  final Input_AddItemToListInput _instance;

  final TRes Function(Input_AddItemToListInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? attachment = _undefined,
    Object? itemId = _undefined,
    Object? listId = _undefined,
    Object? quantity = _undefined,
    Object? quantityType = _undefined,
    Object? unitPrice = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Input_AddItemToListInput._({
        ..._instance._$data,
        if (attachment != _undefined)
          'attachment': (attachment as Input_ListItemAttachmentInput?),
        if (itemId != _undefined && itemId != null)
          'itemId': (itemId as String),
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
        if (quantity != _undefined) 'quantity': (quantity as double?),
        if (quantityType != _undefined)
          'quantityType': (quantityType as Enum_QuantityType?),
        if (unitPrice != _undefined) 'unitPrice': (unitPrice as double?),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));

  CopyWith_Input_ListItemAttachmentInput<TRes> get attachment {
    final local$attachment = _instance.attachment;
    return local$attachment == null
        ? CopyWith_Input_ListItemAttachmentInput.stub(_then(_instance))
        : CopyWith_Input_ListItemAttachmentInput(
            local$attachment, (e) => call(attachment: e));
  }
}

class _CopyWithStubImpl_Input_AddItemToListInput<TRes>
    implements CopyWith_Input_AddItemToListInput<TRes> {
  _CopyWithStubImpl_Input_AddItemToListInput(this._res);

  TRes _res;

  call({
    Input_ListItemAttachmentInput? attachment,
    String? itemId,
    String? listId,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    String? workspaceId,
  }) =>
      _res;

  CopyWith_Input_ListItemAttachmentInput<TRes> get attachment =>
      CopyWith_Input_ListItemAttachmentInput.stub(_res);
}

class Input_CreateNotificationInput {
  factory Input_CreateNotificationInput({
    String? body,
    String? informId,
    String? title,
    String? userId,
    List<String>? userIds,
  }) =>
      Input_CreateNotificationInput._({
        if (body != null) r'body': body,
        if (informId != null) r'informId': informId,
        if (title != null) r'title': title,
        if (userId != null) r'userId': userId,
        if (userIds != null) r'userIds': userIds,
      });

  Input_CreateNotificationInput._(this._$data);

  factory Input_CreateNotificationInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('body')) {
      final l$body = data['body'];
      result$data['body'] = (l$body as String?);
    }
    if (data.containsKey('informId')) {
      final l$informId = data['informId'];
      result$data['informId'] = (l$informId as String?);
    }
    if (data.containsKey('title')) {
      final l$title = data['title'];
      result$data['title'] = (l$title as String?);
    }
    if (data.containsKey('userId')) {
      final l$userId = data['userId'];
      result$data['userId'] = (l$userId as String?);
    }
    if (data.containsKey('userIds')) {
      final l$userIds = data['userIds'];
      result$data['userIds'] =
          (l$userIds as List<dynamic>?)?.map((e) => (e as String)).toList();
    }
    return Input_CreateNotificationInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get body => (_$data['body'] as String?);

  String? get informId => (_$data['informId'] as String?);

  String? get title => (_$data['title'] as String?);

  String? get userId => (_$data['userId'] as String?);

  List<String>? get userIds => (_$data['userIds'] as List<String>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('body')) {
      final l$body = body;
      result$data['body'] = l$body;
    }
    if (_$data.containsKey('informId')) {
      final l$informId = informId;
      result$data['informId'] = l$informId;
    }
    if (_$data.containsKey('title')) {
      final l$title = title;
      result$data['title'] = l$title;
    }
    if (_$data.containsKey('userId')) {
      final l$userId = userId;
      result$data['userId'] = l$userId;
    }
    if (_$data.containsKey('userIds')) {
      final l$userIds = userIds;
      result$data['userIds'] = l$userIds?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith_Input_CreateNotificationInput<Input_CreateNotificationInput>
      get copyWith => CopyWith_Input_CreateNotificationInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_CreateNotificationInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$body = body;
    final lOther$body = other.body;
    if (_$data.containsKey('body') != other._$data.containsKey('body')) {
      return false;
    }
    if (l$body != lOther$body) {
      return false;
    }
    final l$informId = informId;
    final lOther$informId = other.informId;
    if (_$data.containsKey('informId') !=
        other._$data.containsKey('informId')) {
      return false;
    }
    if (l$informId != lOther$informId) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (_$data.containsKey('title') != other._$data.containsKey('title')) {
      return false;
    }
    if (l$title != lOther$title) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (_$data.containsKey('userId') != other._$data.containsKey('userId')) {
      return false;
    }
    if (l$userId != lOther$userId) {
      return false;
    }
    final l$userIds = userIds;
    final lOther$userIds = other.userIds;
    if (_$data.containsKey('userIds') != other._$data.containsKey('userIds')) {
      return false;
    }
    if (l$userIds != null && lOther$userIds != null) {
      if (l$userIds.length != lOther$userIds.length) {
        return false;
      }
      for (int i = 0; i < l$userIds.length; i++) {
        final l$userIds$entry = l$userIds[i];
        final lOther$userIds$entry = lOther$userIds[i];
        if (l$userIds$entry != lOther$userIds$entry) {
          return false;
        }
      }
    } else if (l$userIds != lOther$userIds) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$body = body;
    final l$informId = informId;
    final l$title = title;
    final l$userId = userId;
    final l$userIds = userIds;
    return Object.hashAll([
      _$data.containsKey('body') ? l$body : const {},
      _$data.containsKey('informId') ? l$informId : const {},
      _$data.containsKey('title') ? l$title : const {},
      _$data.containsKey('userId') ? l$userId : const {},
      _$data.containsKey('userIds')
          ? l$userIds == null
              ? null
              : Object.hashAll(l$userIds.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith_Input_CreateNotificationInput<TRes> {
  factory CopyWith_Input_CreateNotificationInput(
    Input_CreateNotificationInput instance,
    TRes Function(Input_CreateNotificationInput) then,
  ) = _CopyWithImpl_Input_CreateNotificationInput;

  factory CopyWith_Input_CreateNotificationInput.stub(TRes res) =
      _CopyWithStubImpl_Input_CreateNotificationInput;

  TRes call({
    String? body,
    String? informId,
    String? title,
    String? userId,
    List<String>? userIds,
  });
}

class _CopyWithImpl_Input_CreateNotificationInput<TRes>
    implements CopyWith_Input_CreateNotificationInput<TRes> {
  _CopyWithImpl_Input_CreateNotificationInput(
    this._instance,
    this._then,
  );

  final Input_CreateNotificationInput _instance;

  final TRes Function(Input_CreateNotificationInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? body = _undefined,
    Object? informId = _undefined,
    Object? title = _undefined,
    Object? userId = _undefined,
    Object? userIds = _undefined,
  }) =>
      _then(Input_CreateNotificationInput._({
        ..._instance._$data,
        if (body != _undefined) 'body': (body as String?),
        if (informId != _undefined) 'informId': (informId as String?),
        if (title != _undefined) 'title': (title as String?),
        if (userId != _undefined) 'userId': (userId as String?),
        if (userIds != _undefined) 'userIds': (userIds as List<String>?),
      }));
}

class _CopyWithStubImpl_Input_CreateNotificationInput<TRes>
    implements CopyWith_Input_CreateNotificationInput<TRes> {
  _CopyWithStubImpl_Input_CreateNotificationInput(this._res);

  TRes _res;

  call({
    String? body,
    String? informId,
    String? title,
    String? userId,
    List<String>? userIds,
  }) =>
      _res;
}

class Input_CreatePermissionsInput {
  factory Input_CreatePermissionsInput({
    String? basemodule,
    String? id,
    bool? isActive,
    String? operationType,
    String? submodule,
    String? title,
  }) =>
      Input_CreatePermissionsInput._({
        if (basemodule != null) r'basemodule': basemodule,
        if (id != null) r'id': id,
        if (isActive != null) r'isActive': isActive,
        if (operationType != null) r'operationType': operationType,
        if (submodule != null) r'submodule': submodule,
        if (title != null) r'title': title,
      });

  Input_CreatePermissionsInput._(this._$data);

  factory Input_CreatePermissionsInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('basemodule')) {
      final l$basemodule = data['basemodule'];
      result$data['basemodule'] = (l$basemodule as String?);
    }
    if (data.containsKey('id')) {
      final l$id = data['id'];
      result$data['id'] = (l$id as String?);
    }
    if (data.containsKey('isActive')) {
      final l$isActive = data['isActive'];
      result$data['isActive'] = (l$isActive as bool?);
    }
    if (data.containsKey('operationType')) {
      final l$operationType = data['operationType'];
      result$data['operationType'] = (l$operationType as String?);
    }
    if (data.containsKey('submodule')) {
      final l$submodule = data['submodule'];
      result$data['submodule'] = (l$submodule as String?);
    }
    if (data.containsKey('title')) {
      final l$title = data['title'];
      result$data['title'] = (l$title as String?);
    }
    return Input_CreatePermissionsInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get basemodule => (_$data['basemodule'] as String?);

  String? get id => (_$data['id'] as String?);

  bool? get isActive => (_$data['isActive'] as bool?);

  String? get operationType => (_$data['operationType'] as String?);

  String? get submodule => (_$data['submodule'] as String?);

  String? get title => (_$data['title'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('basemodule')) {
      final l$basemodule = basemodule;
      result$data['basemodule'] = l$basemodule;
    }
    if (_$data.containsKey('id')) {
      final l$id = id;
      result$data['id'] = l$id;
    }
    if (_$data.containsKey('isActive')) {
      final l$isActive = isActive;
      result$data['isActive'] = l$isActive;
    }
    if (_$data.containsKey('operationType')) {
      final l$operationType = operationType;
      result$data['operationType'] = l$operationType;
    }
    if (_$data.containsKey('submodule')) {
      final l$submodule = submodule;
      result$data['submodule'] = l$submodule;
    }
    if (_$data.containsKey('title')) {
      final l$title = title;
      result$data['title'] = l$title;
    }
    return result$data;
  }

  CopyWith_Input_CreatePermissionsInput<Input_CreatePermissionsInput>
      get copyWith => CopyWith_Input_CreatePermissionsInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_CreatePermissionsInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$basemodule = basemodule;
    final lOther$basemodule = other.basemodule;
    if (_$data.containsKey('basemodule') !=
        other._$data.containsKey('basemodule')) {
      return false;
    }
    if (l$basemodule != lOther$basemodule) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (_$data.containsKey('id') != other._$data.containsKey('id')) {
      return false;
    }
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (_$data.containsKey('isActive') !=
        other._$data.containsKey('isActive')) {
      return false;
    }
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$operationType = operationType;
    final lOther$operationType = other.operationType;
    if (_$data.containsKey('operationType') !=
        other._$data.containsKey('operationType')) {
      return false;
    }
    if (l$operationType != lOther$operationType) {
      return false;
    }
    final l$submodule = submodule;
    final lOther$submodule = other.submodule;
    if (_$data.containsKey('submodule') !=
        other._$data.containsKey('submodule')) {
      return false;
    }
    if (l$submodule != lOther$submodule) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (_$data.containsKey('title') != other._$data.containsKey('title')) {
      return false;
    }
    if (l$title != lOther$title) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$basemodule = basemodule;
    final l$id = id;
    final l$isActive = isActive;
    final l$operationType = operationType;
    final l$submodule = submodule;
    final l$title = title;
    return Object.hashAll([
      _$data.containsKey('basemodule') ? l$basemodule : const {},
      _$data.containsKey('id') ? l$id : const {},
      _$data.containsKey('isActive') ? l$isActive : const {},
      _$data.containsKey('operationType') ? l$operationType : const {},
      _$data.containsKey('submodule') ? l$submodule : const {},
      _$data.containsKey('title') ? l$title : const {},
    ]);
  }
}

abstract class CopyWith_Input_CreatePermissionsInput<TRes> {
  factory CopyWith_Input_CreatePermissionsInput(
    Input_CreatePermissionsInput instance,
    TRes Function(Input_CreatePermissionsInput) then,
  ) = _CopyWithImpl_Input_CreatePermissionsInput;

  factory CopyWith_Input_CreatePermissionsInput.stub(TRes res) =
      _CopyWithStubImpl_Input_CreatePermissionsInput;

  TRes call({
    String? basemodule,
    String? id,
    bool? isActive,
    String? operationType,
    String? submodule,
    String? title,
  });
}

class _CopyWithImpl_Input_CreatePermissionsInput<TRes>
    implements CopyWith_Input_CreatePermissionsInput<TRes> {
  _CopyWithImpl_Input_CreatePermissionsInput(
    this._instance,
    this._then,
  );

  final Input_CreatePermissionsInput _instance;

  final TRes Function(Input_CreatePermissionsInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? basemodule = _undefined,
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? operationType = _undefined,
    Object? submodule = _undefined,
    Object? title = _undefined,
  }) =>
      _then(Input_CreatePermissionsInput._({
        ..._instance._$data,
        if (basemodule != _undefined) 'basemodule': (basemodule as String?),
        if (id != _undefined) 'id': (id as String?),
        if (isActive != _undefined) 'isActive': (isActive as bool?),
        if (operationType != _undefined)
          'operationType': (operationType as String?),
        if (submodule != _undefined) 'submodule': (submodule as String?),
        if (title != _undefined) 'title': (title as String?),
      }));
}

class _CopyWithStubImpl_Input_CreatePermissionsInput<TRes>
    implements CopyWith_Input_CreatePermissionsInput<TRes> {
  _CopyWithStubImpl_Input_CreatePermissionsInput(this._res);

  TRes _res;

  call({
    String? basemodule,
    String? id,
    bool? isActive,
    String? operationType,
    String? submodule,
    String? title,
  }) =>
      _res;
}

class Input_CreateRolesInput {
  factory Input_CreateRolesInput({
    String? id,
    bool? isActive,
    List<double>? permissions,
    String? title,
    String? type,
  }) =>
      Input_CreateRolesInput._({
        if (id != null) r'id': id,
        if (isActive != null) r'isActive': isActive,
        if (permissions != null) r'permissions': permissions,
        if (title != null) r'title': title,
        if (type != null) r'type': type,
      });

  Input_CreateRolesInput._(this._$data);

  factory Input_CreateRolesInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('id')) {
      final l$id = data['id'];
      result$data['id'] = (l$id as String?);
    }
    if (data.containsKey('isActive')) {
      final l$isActive = data['isActive'];
      result$data['isActive'] = (l$isActive as bool?);
    }
    if (data.containsKey('permissions')) {
      final l$permissions = data['permissions'];
      result$data['permissions'] = (l$permissions as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList();
    }
    if (data.containsKey('title')) {
      final l$title = data['title'];
      result$data['title'] = (l$title as String?);
    }
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = (l$type as String?);
    }
    return Input_CreateRolesInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get id => (_$data['id'] as String?);

  bool? get isActive => (_$data['isActive'] as bool?);

  List<double>? get permissions => (_$data['permissions'] as List<double>?);

  String? get title => (_$data['title'] as String?);

  String? get type => (_$data['type'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('id')) {
      final l$id = id;
      result$data['id'] = l$id;
    }
    if (_$data.containsKey('isActive')) {
      final l$isActive = isActive;
      result$data['isActive'] = l$isActive;
    }
    if (_$data.containsKey('permissions')) {
      final l$permissions = permissions;
      result$data['permissions'] = l$permissions?.map((e) => e).toList();
    }
    if (_$data.containsKey('title')) {
      final l$title = title;
      result$data['title'] = l$title;
    }
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type;
    }
    return result$data;
  }

  CopyWith_Input_CreateRolesInput<Input_CreateRolesInput> get copyWith =>
      CopyWith_Input_CreateRolesInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_CreateRolesInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (_$data.containsKey('id') != other._$data.containsKey('id')) {
      return false;
    }
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (_$data.containsKey('isActive') !=
        other._$data.containsKey('isActive')) {
      return false;
    }
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$permissions = permissions;
    final lOther$permissions = other.permissions;
    if (_$data.containsKey('permissions') !=
        other._$data.containsKey('permissions')) {
      return false;
    }
    if (l$permissions != null && lOther$permissions != null) {
      if (l$permissions.length != lOther$permissions.length) {
        return false;
      }
      for (int i = 0; i < l$permissions.length; i++) {
        final l$permissions$entry = l$permissions[i];
        final lOther$permissions$entry = lOther$permissions[i];
        if (l$permissions$entry != lOther$permissions$entry) {
          return false;
        }
      }
    } else if (l$permissions != lOther$permissions) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (_$data.containsKey('title') != other._$data.containsKey('title')) {
      return false;
    }
    if (l$title != lOther$title) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$isActive = isActive;
    final l$permissions = permissions;
    final l$title = title;
    final l$type = type;
    return Object.hashAll([
      _$data.containsKey('id') ? l$id : const {},
      _$data.containsKey('isActive') ? l$isActive : const {},
      _$data.containsKey('permissions')
          ? l$permissions == null
              ? null
              : Object.hashAll(l$permissions.map((v) => v))
          : const {},
      _$data.containsKey('title') ? l$title : const {},
      _$data.containsKey('type') ? l$type : const {},
    ]);
  }
}

abstract class CopyWith_Input_CreateRolesInput<TRes> {
  factory CopyWith_Input_CreateRolesInput(
    Input_CreateRolesInput instance,
    TRes Function(Input_CreateRolesInput) then,
  ) = _CopyWithImpl_Input_CreateRolesInput;

  factory CopyWith_Input_CreateRolesInput.stub(TRes res) =
      _CopyWithStubImpl_Input_CreateRolesInput;

  TRes call({
    String? id,
    bool? isActive,
    List<double>? permissions,
    String? title,
    String? type,
  });
}

class _CopyWithImpl_Input_CreateRolesInput<TRes>
    implements CopyWith_Input_CreateRolesInput<TRes> {
  _CopyWithImpl_Input_CreateRolesInput(
    this._instance,
    this._then,
  );

  final Input_CreateRolesInput _instance;

  final TRes Function(Input_CreateRolesInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? permissions = _undefined,
    Object? title = _undefined,
    Object? type = _undefined,
  }) =>
      _then(Input_CreateRolesInput._({
        ..._instance._$data,
        if (id != _undefined) 'id': (id as String?),
        if (isActive != _undefined) 'isActive': (isActive as bool?),
        if (permissions != _undefined)
          'permissions': (permissions as List<double>?),
        if (title != _undefined) 'title': (title as String?),
        if (type != _undefined) 'type': (type as String?),
      }));
}

class _CopyWithStubImpl_Input_CreateRolesInput<TRes>
    implements CopyWith_Input_CreateRolesInput<TRes> {
  _CopyWithStubImpl_Input_CreateRolesInput(this._res);

  TRes _res;

  call({
    String? id,
    bool? isActive,
    List<double>? permissions,
    String? title,
    String? type,
  }) =>
      _res;
}

class Input_CreateUsersInput {
  factory Input_CreateUsersInput({
    bool? askPasswordChange,
    String? email,
    String? firstname,
    String? id,
    bool? isActive,
    bool? isEmailActive,
    String? lastname,
    String? password,
    String? role,
    bool? twoStep,
    String? type,
  }) =>
      Input_CreateUsersInput._({
        if (askPasswordChange != null) r'askPasswordChange': askPasswordChange,
        if (email != null) r'email': email,
        if (firstname != null) r'firstname': firstname,
        if (id != null) r'id': id,
        if (isActive != null) r'isActive': isActive,
        if (isEmailActive != null) r'isEmailActive': isEmailActive,
        if (lastname != null) r'lastname': lastname,
        if (password != null) r'password': password,
        if (role != null) r'role': role,
        if (twoStep != null) r'twoStep': twoStep,
        if (type != null) r'type': type,
      });

  Input_CreateUsersInput._(this._$data);

  factory Input_CreateUsersInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('askPasswordChange')) {
      final l$askPasswordChange = data['askPasswordChange'];
      result$data['askPasswordChange'] = (l$askPasswordChange as bool?);
    }
    if (data.containsKey('email')) {
      final l$email = data['email'];
      result$data['email'] = (l$email as String?);
    }
    if (data.containsKey('firstname')) {
      final l$firstname = data['firstname'];
      result$data['firstname'] = (l$firstname as String?);
    }
    if (data.containsKey('id')) {
      final l$id = data['id'];
      result$data['id'] = (l$id as String?);
    }
    if (data.containsKey('isActive')) {
      final l$isActive = data['isActive'];
      result$data['isActive'] = (l$isActive as bool?);
    }
    if (data.containsKey('isEmailActive')) {
      final l$isEmailActive = data['isEmailActive'];
      result$data['isEmailActive'] = (l$isEmailActive as bool?);
    }
    if (data.containsKey('lastname')) {
      final l$lastname = data['lastname'];
      result$data['lastname'] = (l$lastname as String?);
    }
    if (data.containsKey('password')) {
      final l$password = data['password'];
      result$data['password'] = (l$password as String?);
    }
    if (data.containsKey('role')) {
      final l$role = data['role'];
      result$data['role'] = (l$role as String?);
    }
    if (data.containsKey('twoStep')) {
      final l$twoStep = data['twoStep'];
      result$data['twoStep'] = (l$twoStep as bool?);
    }
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = (l$type as String?);
    }
    return Input_CreateUsersInput._(result$data);
  }

  Map<String, dynamic> _$data;

  bool? get askPasswordChange => (_$data['askPasswordChange'] as bool?);

  String? get email => (_$data['email'] as String?);

  String? get firstname => (_$data['firstname'] as String?);

  String? get id => (_$data['id'] as String?);

  bool? get isActive => (_$data['isActive'] as bool?);

  bool? get isEmailActive => (_$data['isEmailActive'] as bool?);

  String? get lastname => (_$data['lastname'] as String?);

  String? get password => (_$data['password'] as String?);

  String? get role => (_$data['role'] as String?);

  bool? get twoStep => (_$data['twoStep'] as bool?);

  String? get type => (_$data['type'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('askPasswordChange')) {
      final l$askPasswordChange = askPasswordChange;
      result$data['askPasswordChange'] = l$askPasswordChange;
    }
    if (_$data.containsKey('email')) {
      final l$email = email;
      result$data['email'] = l$email;
    }
    if (_$data.containsKey('firstname')) {
      final l$firstname = firstname;
      result$data['firstname'] = l$firstname;
    }
    if (_$data.containsKey('id')) {
      final l$id = id;
      result$data['id'] = l$id;
    }
    if (_$data.containsKey('isActive')) {
      final l$isActive = isActive;
      result$data['isActive'] = l$isActive;
    }
    if (_$data.containsKey('isEmailActive')) {
      final l$isEmailActive = isEmailActive;
      result$data['isEmailActive'] = l$isEmailActive;
    }
    if (_$data.containsKey('lastname')) {
      final l$lastname = lastname;
      result$data['lastname'] = l$lastname;
    }
    if (_$data.containsKey('password')) {
      final l$password = password;
      result$data['password'] = l$password;
    }
    if (_$data.containsKey('role')) {
      final l$role = role;
      result$data['role'] = l$role;
    }
    if (_$data.containsKey('twoStep')) {
      final l$twoStep = twoStep;
      result$data['twoStep'] = l$twoStep;
    }
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type;
    }
    return result$data;
  }

  CopyWith_Input_CreateUsersInput<Input_CreateUsersInput> get copyWith =>
      CopyWith_Input_CreateUsersInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_CreateUsersInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$askPasswordChange = askPasswordChange;
    final lOther$askPasswordChange = other.askPasswordChange;
    if (_$data.containsKey('askPasswordChange') !=
        other._$data.containsKey('askPasswordChange')) {
      return false;
    }
    if (l$askPasswordChange != lOther$askPasswordChange) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (_$data.containsKey('email') != other._$data.containsKey('email')) {
      return false;
    }
    if (l$email != lOther$email) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (_$data.containsKey('firstname') !=
        other._$data.containsKey('firstname')) {
      return false;
    }
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (_$data.containsKey('id') != other._$data.containsKey('id')) {
      return false;
    }
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (_$data.containsKey('isActive') !=
        other._$data.containsKey('isActive')) {
      return false;
    }
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$isEmailActive = isEmailActive;
    final lOther$isEmailActive = other.isEmailActive;
    if (_$data.containsKey('isEmailActive') !=
        other._$data.containsKey('isEmailActive')) {
      return false;
    }
    if (l$isEmailActive != lOther$isEmailActive) {
      return false;
    }
    final l$lastname = lastname;
    final lOther$lastname = other.lastname;
    if (_$data.containsKey('lastname') !=
        other._$data.containsKey('lastname')) {
      return false;
    }
    if (l$lastname != lOther$lastname) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (_$data.containsKey('password') !=
        other._$data.containsKey('password')) {
      return false;
    }
    if (l$password != lOther$password) {
      return false;
    }
    final l$role = role;
    final lOther$role = other.role;
    if (_$data.containsKey('role') != other._$data.containsKey('role')) {
      return false;
    }
    if (l$role != lOther$role) {
      return false;
    }
    final l$twoStep = twoStep;
    final lOther$twoStep = other.twoStep;
    if (_$data.containsKey('twoStep') != other._$data.containsKey('twoStep')) {
      return false;
    }
    if (l$twoStep != lOther$twoStep) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$askPasswordChange = askPasswordChange;
    final l$email = email;
    final l$firstname = firstname;
    final l$id = id;
    final l$isActive = isActive;
    final l$isEmailActive = isEmailActive;
    final l$lastname = lastname;
    final l$password = password;
    final l$role = role;
    final l$twoStep = twoStep;
    final l$type = type;
    return Object.hashAll([
      _$data.containsKey('askPasswordChange') ? l$askPasswordChange : const {},
      _$data.containsKey('email') ? l$email : const {},
      _$data.containsKey('firstname') ? l$firstname : const {},
      _$data.containsKey('id') ? l$id : const {},
      _$data.containsKey('isActive') ? l$isActive : const {},
      _$data.containsKey('isEmailActive') ? l$isEmailActive : const {},
      _$data.containsKey('lastname') ? l$lastname : const {},
      _$data.containsKey('password') ? l$password : const {},
      _$data.containsKey('role') ? l$role : const {},
      _$data.containsKey('twoStep') ? l$twoStep : const {},
      _$data.containsKey('type') ? l$type : const {},
    ]);
  }
}

abstract class CopyWith_Input_CreateUsersInput<TRes> {
  factory CopyWith_Input_CreateUsersInput(
    Input_CreateUsersInput instance,
    TRes Function(Input_CreateUsersInput) then,
  ) = _CopyWithImpl_Input_CreateUsersInput;

  factory CopyWith_Input_CreateUsersInput.stub(TRes res) =
      _CopyWithStubImpl_Input_CreateUsersInput;

  TRes call({
    bool? askPasswordChange,
    String? email,
    String? firstname,
    String? id,
    bool? isActive,
    bool? isEmailActive,
    String? lastname,
    String? password,
    String? role,
    bool? twoStep,
    String? type,
  });
}

class _CopyWithImpl_Input_CreateUsersInput<TRes>
    implements CopyWith_Input_CreateUsersInput<TRes> {
  _CopyWithImpl_Input_CreateUsersInput(
    this._instance,
    this._then,
  );

  final Input_CreateUsersInput _instance;

  final TRes Function(Input_CreateUsersInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? askPasswordChange = _undefined,
    Object? email = _undefined,
    Object? firstname = _undefined,
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? isEmailActive = _undefined,
    Object? lastname = _undefined,
    Object? password = _undefined,
    Object? role = _undefined,
    Object? twoStep = _undefined,
    Object? type = _undefined,
  }) =>
      _then(Input_CreateUsersInput._({
        ..._instance._$data,
        if (askPasswordChange != _undefined)
          'askPasswordChange': (askPasswordChange as bool?),
        if (email != _undefined) 'email': (email as String?),
        if (firstname != _undefined) 'firstname': (firstname as String?),
        if (id != _undefined) 'id': (id as String?),
        if (isActive != _undefined) 'isActive': (isActive as bool?),
        if (isEmailActive != _undefined)
          'isEmailActive': (isEmailActive as bool?),
        if (lastname != _undefined) 'lastname': (lastname as String?),
        if (password != _undefined) 'password': (password as String?),
        if (role != _undefined) 'role': (role as String?),
        if (twoStep != _undefined) 'twoStep': (twoStep as bool?),
        if (type != _undefined) 'type': (type as String?),
      }));
}

class _CopyWithStubImpl_Input_CreateUsersInput<TRes>
    implements CopyWith_Input_CreateUsersInput<TRes> {
  _CopyWithStubImpl_Input_CreateUsersInput(this._res);

  TRes _res;

  call({
    bool? askPasswordChange,
    String? email,
    String? firstname,
    String? id,
    bool? isActive,
    bool? isEmailActive,
    String? lastname,
    String? password,
    String? role,
    bool? twoStep,
    String? type,
  }) =>
      _res;
}

class Input_ListItemAttachmentInput {
  factory Input_ListItemAttachmentInput({
    String? description,
    String? image,
  }) =>
      Input_ListItemAttachmentInput._({
        if (description != null) r'description': description,
        if (image != null) r'image': image,
      });

  Input_ListItemAttachmentInput._(this._$data);

  factory Input_ListItemAttachmentInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('description')) {
      final l$description = data['description'];
      result$data['description'] = (l$description as String?);
    }
    if (data.containsKey('image')) {
      final l$image = data['image'];
      result$data['image'] = (l$image as String?);
    }
    return Input_ListItemAttachmentInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get description => (_$data['description'] as String?);

  String? get image => (_$data['image'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('description')) {
      final l$description = description;
      result$data['description'] = l$description;
    }
    if (_$data.containsKey('image')) {
      final l$image = image;
      result$data['image'] = l$image;
    }
    return result$data;
  }

  CopyWith_Input_ListItemAttachmentInput<Input_ListItemAttachmentInput>
      get copyWith => CopyWith_Input_ListItemAttachmentInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_ListItemAttachmentInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$description = description;
    final lOther$description = other.description;
    if (_$data.containsKey('description') !=
        other._$data.containsKey('description')) {
      return false;
    }
    if (l$description != lOther$description) {
      return false;
    }
    final l$image = image;
    final lOther$image = other.image;
    if (_$data.containsKey('image') != other._$data.containsKey('image')) {
      return false;
    }
    if (l$image != lOther$image) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$description = description;
    final l$image = image;
    return Object.hashAll([
      _$data.containsKey('description') ? l$description : const {},
      _$data.containsKey('image') ? l$image : const {},
    ]);
  }
}

abstract class CopyWith_Input_ListItemAttachmentInput<TRes> {
  factory CopyWith_Input_ListItemAttachmentInput(
    Input_ListItemAttachmentInput instance,
    TRes Function(Input_ListItemAttachmentInput) then,
  ) = _CopyWithImpl_Input_ListItemAttachmentInput;

  factory CopyWith_Input_ListItemAttachmentInput.stub(TRes res) =
      _CopyWithStubImpl_Input_ListItemAttachmentInput;

  TRes call({
    String? description,
    String? image,
  });
}

class _CopyWithImpl_Input_ListItemAttachmentInput<TRes>
    implements CopyWith_Input_ListItemAttachmentInput<TRes> {
  _CopyWithImpl_Input_ListItemAttachmentInput(
    this._instance,
    this._then,
  );

  final Input_ListItemAttachmentInput _instance;

  final TRes Function(Input_ListItemAttachmentInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? description = _undefined,
    Object? image = _undefined,
  }) =>
      _then(Input_ListItemAttachmentInput._({
        ..._instance._$data,
        if (description != _undefined) 'description': (description as String?),
        if (image != _undefined) 'image': (image as String?),
      }));
}

class _CopyWithStubImpl_Input_ListItemAttachmentInput<TRes>
    implements CopyWith_Input_ListItemAttachmentInput<TRes> {
  _CopyWithStubImpl_Input_ListItemAttachmentInput(this._res);

  TRes _res;

  call({
    String? description,
    String? image,
  }) =>
      _res;
}

class Input_LoginDto {
  factory Input_LoginDto({
    required String email,
    required String password,
    required String recaptcha,
  }) =>
      Input_LoginDto._({
        r'email': email,
        r'password': password,
        r'recaptcha': recaptcha,
      });

  Input_LoginDto._(this._$data);

  factory Input_LoginDto.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    final l$recaptcha = data['recaptcha'];
    result$data['recaptcha'] = (l$recaptcha as String);
    return Input_LoginDto._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get password => (_$data['password'] as String);

  String get recaptcha => (_$data['recaptcha'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$password = password;
    result$data['password'] = l$password;
    final l$recaptcha = recaptcha;
    result$data['recaptcha'] = l$recaptcha;
    return result$data;
  }

  CopyWith_Input_LoginDto<Input_LoginDto> get copyWith =>
      CopyWith_Input_LoginDto(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_LoginDto || runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    final l$recaptcha = recaptcha;
    final lOther$recaptcha = other.recaptcha;
    if (l$recaptcha != lOther$recaptcha) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$password = password;
    final l$recaptcha = recaptcha;
    return Object.hashAll([
      l$email,
      l$password,
      l$recaptcha,
    ]);
  }
}

abstract class CopyWith_Input_LoginDto<TRes> {
  factory CopyWith_Input_LoginDto(
    Input_LoginDto instance,
    TRes Function(Input_LoginDto) then,
  ) = _CopyWithImpl_Input_LoginDto;

  factory CopyWith_Input_LoginDto.stub(TRes res) =
      _CopyWithStubImpl_Input_LoginDto;

  TRes call({
    String? email,
    String? password,
    String? recaptcha,
  });
}

class _CopyWithImpl_Input_LoginDto<TRes>
    implements CopyWith_Input_LoginDto<TRes> {
  _CopyWithImpl_Input_LoginDto(
    this._instance,
    this._then,
  );

  final Input_LoginDto _instance;

  final TRes Function(Input_LoginDto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? password = _undefined,
    Object? recaptcha = _undefined,
  }) =>
      _then(Input_LoginDto._({
        ..._instance._$data,
        if (email != _undefined && email != null) 'email': (email as String),
        if (password != _undefined && password != null)
          'password': (password as String),
        if (recaptcha != _undefined && recaptcha != null)
          'recaptcha': (recaptcha as String),
      }));
}

class _CopyWithStubImpl_Input_LoginDto<TRes>
    implements CopyWith_Input_LoginDto<TRes> {
  _CopyWithStubImpl_Input_LoginDto(this._res);

  TRes _res;

  call({
    String? email,
    String? password,
    String? recaptcha,
  }) =>
      _res;
}

class Input_MarkItemAsPurchasedInput {
  factory Input_MarkItemAsPurchasedInput({
    required String listId,
    required String listItemId,
    double? purchase_unit_price,
    required String workspaceId,
  }) =>
      Input_MarkItemAsPurchasedInput._({
        r'listId': listId,
        r'listItemId': listItemId,
        if (purchase_unit_price != null)
          r'purchase_unit_price': purchase_unit_price,
        r'workspaceId': workspaceId,
      });

  Input_MarkItemAsPurchasedInput._(this._$data);

  factory Input_MarkItemAsPurchasedInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    final l$listItemId = data['listItemId'];
    result$data['listItemId'] = (l$listItemId as String);
    if (data.containsKey('purchase_unit_price')) {
      final l$purchase_unit_price = data['purchase_unit_price'];
      result$data['purchase_unit_price'] =
          (l$purchase_unit_price as num?)?.toDouble();
    }
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Input_MarkItemAsPurchasedInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get listId => (_$data['listId'] as String);

  String get listItemId => (_$data['listItemId'] as String);

  double? get purchase_unit_price => (_$data['purchase_unit_price'] as double?);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$listId = listId;
    result$data['listId'] = l$listId;
    final l$listItemId = listItemId;
    result$data['listItemId'] = l$listItemId;
    if (_$data.containsKey('purchase_unit_price')) {
      final l$purchase_unit_price = purchase_unit_price;
      result$data['purchase_unit_price'] = l$purchase_unit_price;
    }
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Input_MarkItemAsPurchasedInput<Input_MarkItemAsPurchasedInput>
      get copyWith => CopyWith_Input_MarkItemAsPurchasedInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_MarkItemAsPurchasedInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$listId = listId;
    final lOther$listId = other.listId;
    if (l$listId != lOther$listId) {
      return false;
    }
    final l$listItemId = listItemId;
    final lOther$listItemId = other.listItemId;
    if (l$listItemId != lOther$listItemId) {
      return false;
    }
    final l$purchase_unit_price = purchase_unit_price;
    final lOther$purchase_unit_price = other.purchase_unit_price;
    if (_$data.containsKey('purchase_unit_price') !=
        other._$data.containsKey('purchase_unit_price')) {
      return false;
    }
    if (l$purchase_unit_price != lOther$purchase_unit_price) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$listId = listId;
    final l$listItemId = listItemId;
    final l$purchase_unit_price = purchase_unit_price;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      l$listId,
      l$listItemId,
      _$data.containsKey('purchase_unit_price')
          ? l$purchase_unit_price
          : const {},
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Input_MarkItemAsPurchasedInput<TRes> {
  factory CopyWith_Input_MarkItemAsPurchasedInput(
    Input_MarkItemAsPurchasedInput instance,
    TRes Function(Input_MarkItemAsPurchasedInput) then,
  ) = _CopyWithImpl_Input_MarkItemAsPurchasedInput;

  factory CopyWith_Input_MarkItemAsPurchasedInput.stub(TRes res) =
      _CopyWithStubImpl_Input_MarkItemAsPurchasedInput;

  TRes call({
    String? listId,
    String? listItemId,
    double? purchase_unit_price,
    String? workspaceId,
  });
}

class _CopyWithImpl_Input_MarkItemAsPurchasedInput<TRes>
    implements CopyWith_Input_MarkItemAsPurchasedInput<TRes> {
  _CopyWithImpl_Input_MarkItemAsPurchasedInput(
    this._instance,
    this._then,
  );

  final Input_MarkItemAsPurchasedInput _instance;

  final TRes Function(Input_MarkItemAsPurchasedInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? listId = _undefined,
    Object? listItemId = _undefined,
    Object? purchase_unit_price = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Input_MarkItemAsPurchasedInput._({
        ..._instance._$data,
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
        if (listItemId != _undefined && listItemId != null)
          'listItemId': (listItemId as String),
        if (purchase_unit_price != _undefined)
          'purchase_unit_price': (purchase_unit_price as double?),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Input_MarkItemAsPurchasedInput<TRes>
    implements CopyWith_Input_MarkItemAsPurchasedInput<TRes> {
  _CopyWithStubImpl_Input_MarkItemAsPurchasedInput(this._res);

  TRes _res;

  call({
    String? listId,
    String? listItemId,
    double? purchase_unit_price,
    String? workspaceId,
  }) =>
      _res;
}

class Input_MobileCreateItemInput {
  factory Input_MobileCreateItemInput({
    String? icon,
    required String name,
    required String related_workspace,
  }) =>
      Input_MobileCreateItemInput._({
        if (icon != null) r'icon': icon,
        r'name': name,
        r'related_workspace': related_workspace,
      });

  Input_MobileCreateItemInput._(this._$data);

  factory Input_MobileCreateItemInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('icon')) {
      final l$icon = data['icon'];
      result$data['icon'] = (l$icon as String?);
    }
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    final l$related_workspace = data['related_workspace'];
    result$data['related_workspace'] = (l$related_workspace as String);
    return Input_MobileCreateItemInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get icon => (_$data['icon'] as String?);

  String get name => (_$data['name'] as String);

  String get related_workspace => (_$data['related_workspace'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('icon')) {
      final l$icon = icon;
      result$data['icon'] = l$icon;
    }
    final l$name = name;
    result$data['name'] = l$name;
    final l$related_workspace = related_workspace;
    result$data['related_workspace'] = l$related_workspace;
    return result$data;
  }

  CopyWith_Input_MobileCreateItemInput<Input_MobileCreateItemInput>
      get copyWith => CopyWith_Input_MobileCreateItemInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_MobileCreateItemInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$icon = icon;
    final lOther$icon = other.icon;
    if (_$data.containsKey('icon') != other._$data.containsKey('icon')) {
      return false;
    }
    if (l$icon != lOther$icon) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$related_workspace = related_workspace;
    final lOther$related_workspace = other.related_workspace;
    if (l$related_workspace != lOther$related_workspace) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$icon = icon;
    final l$name = name;
    final l$related_workspace = related_workspace;
    return Object.hashAll([
      _$data.containsKey('icon') ? l$icon : const {},
      l$name,
      l$related_workspace,
    ]);
  }
}

abstract class CopyWith_Input_MobileCreateItemInput<TRes> {
  factory CopyWith_Input_MobileCreateItemInput(
    Input_MobileCreateItemInput instance,
    TRes Function(Input_MobileCreateItemInput) then,
  ) = _CopyWithImpl_Input_MobileCreateItemInput;

  factory CopyWith_Input_MobileCreateItemInput.stub(TRes res) =
      _CopyWithStubImpl_Input_MobileCreateItemInput;

  TRes call({
    String? icon,
    String? name,
    String? related_workspace,
  });
}

class _CopyWithImpl_Input_MobileCreateItemInput<TRes>
    implements CopyWith_Input_MobileCreateItemInput<TRes> {
  _CopyWithImpl_Input_MobileCreateItemInput(
    this._instance,
    this._then,
  );

  final Input_MobileCreateItemInput _instance;

  final TRes Function(Input_MobileCreateItemInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? icon = _undefined,
    Object? name = _undefined,
    Object? related_workspace = _undefined,
  }) =>
      _then(Input_MobileCreateItemInput._({
        ..._instance._$data,
        if (icon != _undefined) 'icon': (icon as String?),
        if (name != _undefined && name != null) 'name': (name as String),
        if (related_workspace != _undefined && related_workspace != null)
          'related_workspace': (related_workspace as String),
      }));
}

class _CopyWithStubImpl_Input_MobileCreateItemInput<TRes>
    implements CopyWith_Input_MobileCreateItemInput<TRes> {
  _CopyWithStubImpl_Input_MobileCreateItemInput(this._res);

  TRes _res;

  call({
    String? icon,
    String? name,
    String? related_workspace,
  }) =>
      _res;
}

class Input_MobileCreateListInput {
  factory Input_MobileCreateListInput({
    required String name,
    required String workspaceId,
  }) =>
      Input_MobileCreateListInput._({
        r'name': name,
        r'workspaceId': workspaceId,
      });

  Input_MobileCreateListInput._(this._$data);

  factory Input_MobileCreateListInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Input_MobileCreateListInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Input_MobileCreateListInput<Input_MobileCreateListInput>
      get copyWith => CopyWith_Input_MobileCreateListInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_MobileCreateListInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      l$name,
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Input_MobileCreateListInput<TRes> {
  factory CopyWith_Input_MobileCreateListInput(
    Input_MobileCreateListInput instance,
    TRes Function(Input_MobileCreateListInput) then,
  ) = _CopyWithImpl_Input_MobileCreateListInput;

  factory CopyWith_Input_MobileCreateListInput.stub(TRes res) =
      _CopyWithStubImpl_Input_MobileCreateListInput;

  TRes call({
    String? name,
    String? workspaceId,
  });
}

class _CopyWithImpl_Input_MobileCreateListInput<TRes>
    implements CopyWith_Input_MobileCreateListInput<TRes> {
  _CopyWithImpl_Input_MobileCreateListInput(
    this._instance,
    this._then,
  );

  final Input_MobileCreateListInput _instance;

  final TRes Function(Input_MobileCreateListInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Input_MobileCreateListInput._({
        ..._instance._$data,
        if (name != _undefined && name != null) 'name': (name as String),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Input_MobileCreateListInput<TRes>
    implements CopyWith_Input_MobileCreateListInput<TRes> {
  _CopyWithStubImpl_Input_MobileCreateListInput(this._res);

  TRes _res;

  call({
    String? name,
    String? workspaceId,
  }) =>
      _res;
}

class Input_MobileCreateWorkspaceInput {
  factory Input_MobileCreateWorkspaceInput({required String name}) =>
      Input_MobileCreateWorkspaceInput._({
        r'name': name,
      });

  Input_MobileCreateWorkspaceInput._(this._$data);

  factory Input_MobileCreateWorkspaceInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    return Input_MobileCreateWorkspaceInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    return result$data;
  }

  CopyWith_Input_MobileCreateWorkspaceInput<Input_MobileCreateWorkspaceInput>
      get copyWith => CopyWith_Input_MobileCreateWorkspaceInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_MobileCreateWorkspaceInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    return Object.hashAll([l$name]);
  }
}

abstract class CopyWith_Input_MobileCreateWorkspaceInput<TRes> {
  factory CopyWith_Input_MobileCreateWorkspaceInput(
    Input_MobileCreateWorkspaceInput instance,
    TRes Function(Input_MobileCreateWorkspaceInput) then,
  ) = _CopyWithImpl_Input_MobileCreateWorkspaceInput;

  factory CopyWith_Input_MobileCreateWorkspaceInput.stub(TRes res) =
      _CopyWithStubImpl_Input_MobileCreateWorkspaceInput;

  TRes call({String? name});
}

class _CopyWithImpl_Input_MobileCreateWorkspaceInput<TRes>
    implements CopyWith_Input_MobileCreateWorkspaceInput<TRes> {
  _CopyWithImpl_Input_MobileCreateWorkspaceInput(
    this._instance,
    this._then,
  );

  final Input_MobileCreateWorkspaceInput _instance;

  final TRes Function(Input_MobileCreateWorkspaceInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? name = _undefined}) =>
      _then(Input_MobileCreateWorkspaceInput._({
        ..._instance._$data,
        if (name != _undefined && name != null) 'name': (name as String),
      }));
}

class _CopyWithStubImpl_Input_MobileCreateWorkspaceInput<TRes>
    implements CopyWith_Input_MobileCreateWorkspaceInput<TRes> {
  _CopyWithStubImpl_Input_MobileCreateWorkspaceInput(this._res);

  TRes _res;

  call({String? name}) => _res;
}

class Input_MobileDeviceInfoInput {
  factory Input_MobileDeviceInfoInput({
    double? appVersion,
    String? deviceId,
    String? osVersion,
    String? platform,
  }) =>
      Input_MobileDeviceInfoInput._({
        if (appVersion != null) r'appVersion': appVersion,
        if (deviceId != null) r'deviceId': deviceId,
        if (osVersion != null) r'osVersion': osVersion,
        if (platform != null) r'platform': platform,
      });

  Input_MobileDeviceInfoInput._(this._$data);

  factory Input_MobileDeviceInfoInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('appVersion')) {
      final l$appVersion = data['appVersion'];
      result$data['appVersion'] = (l$appVersion as num?)?.toDouble();
    }
    if (data.containsKey('deviceId')) {
      final l$deviceId = data['deviceId'];
      result$data['deviceId'] = (l$deviceId as String?);
    }
    if (data.containsKey('osVersion')) {
      final l$osVersion = data['osVersion'];
      result$data['osVersion'] = (l$osVersion as String?);
    }
    if (data.containsKey('platform')) {
      final l$platform = data['platform'];
      result$data['platform'] = (l$platform as String?);
    }
    return Input_MobileDeviceInfoInput._(result$data);
  }

  Map<String, dynamic> _$data;

  double? get appVersion => (_$data['appVersion'] as double?);

  String? get deviceId => (_$data['deviceId'] as String?);

  String? get osVersion => (_$data['osVersion'] as String?);

  String? get platform => (_$data['platform'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('appVersion')) {
      final l$appVersion = appVersion;
      result$data['appVersion'] = l$appVersion;
    }
    if (_$data.containsKey('deviceId')) {
      final l$deviceId = deviceId;
      result$data['deviceId'] = l$deviceId;
    }
    if (_$data.containsKey('osVersion')) {
      final l$osVersion = osVersion;
      result$data['osVersion'] = l$osVersion;
    }
    if (_$data.containsKey('platform')) {
      final l$platform = platform;
      result$data['platform'] = l$platform;
    }
    return result$data;
  }

  CopyWith_Input_MobileDeviceInfoInput<Input_MobileDeviceInfoInput>
      get copyWith => CopyWith_Input_MobileDeviceInfoInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_MobileDeviceInfoInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$appVersion = appVersion;
    final lOther$appVersion = other.appVersion;
    if (_$data.containsKey('appVersion') !=
        other._$data.containsKey('appVersion')) {
      return false;
    }
    if (l$appVersion != lOther$appVersion) {
      return false;
    }
    final l$deviceId = deviceId;
    final lOther$deviceId = other.deviceId;
    if (_$data.containsKey('deviceId') !=
        other._$data.containsKey('deviceId')) {
      return false;
    }
    if (l$deviceId != lOther$deviceId) {
      return false;
    }
    final l$osVersion = osVersion;
    final lOther$osVersion = other.osVersion;
    if (_$data.containsKey('osVersion') !=
        other._$data.containsKey('osVersion')) {
      return false;
    }
    if (l$osVersion != lOther$osVersion) {
      return false;
    }
    final l$platform = platform;
    final lOther$platform = other.platform;
    if (_$data.containsKey('platform') !=
        other._$data.containsKey('platform')) {
      return false;
    }
    if (l$platform != lOther$platform) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$appVersion = appVersion;
    final l$deviceId = deviceId;
    final l$osVersion = osVersion;
    final l$platform = platform;
    return Object.hashAll([
      _$data.containsKey('appVersion') ? l$appVersion : const {},
      _$data.containsKey('deviceId') ? l$deviceId : const {},
      _$data.containsKey('osVersion') ? l$osVersion : const {},
      _$data.containsKey('platform') ? l$platform : const {},
    ]);
  }
}

abstract class CopyWith_Input_MobileDeviceInfoInput<TRes> {
  factory CopyWith_Input_MobileDeviceInfoInput(
    Input_MobileDeviceInfoInput instance,
    TRes Function(Input_MobileDeviceInfoInput) then,
  ) = _CopyWithImpl_Input_MobileDeviceInfoInput;

  factory CopyWith_Input_MobileDeviceInfoInput.stub(TRes res) =
      _CopyWithStubImpl_Input_MobileDeviceInfoInput;

  TRes call({
    double? appVersion,
    String? deviceId,
    String? osVersion,
    String? platform,
  });
}

class _CopyWithImpl_Input_MobileDeviceInfoInput<TRes>
    implements CopyWith_Input_MobileDeviceInfoInput<TRes> {
  _CopyWithImpl_Input_MobileDeviceInfoInput(
    this._instance,
    this._then,
  );

  final Input_MobileDeviceInfoInput _instance;

  final TRes Function(Input_MobileDeviceInfoInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? appVersion = _undefined,
    Object? deviceId = _undefined,
    Object? osVersion = _undefined,
    Object? platform = _undefined,
  }) =>
      _then(Input_MobileDeviceInfoInput._({
        ..._instance._$data,
        if (appVersion != _undefined) 'appVersion': (appVersion as double?),
        if (deviceId != _undefined) 'deviceId': (deviceId as String?),
        if (osVersion != _undefined) 'osVersion': (osVersion as String?),
        if (platform != _undefined) 'platform': (platform as String?),
      }));
}

class _CopyWithStubImpl_Input_MobileDeviceInfoInput<TRes>
    implements CopyWith_Input_MobileDeviceInfoInput<TRes> {
  _CopyWithStubImpl_Input_MobileDeviceInfoInput(this._res);

  TRes _res;

  call({
    double? appVersion,
    String? deviceId,
    String? osVersion,
    String? platform,
  }) =>
      _res;
}

class Input_MobileLoginDto {
  factory Input_MobileLoginDto({
    required String email,
    String? firebaseToken,
    String? languageCode,
    Input_MobileDeviceInfoInput? mobileDeviceInfo,
    required String password,
    required String recaptcha,
  }) =>
      Input_MobileLoginDto._({
        r'email': email,
        if (firebaseToken != null) r'firebaseToken': firebaseToken,
        if (languageCode != null) r'languageCode': languageCode,
        if (mobileDeviceInfo != null) r'mobileDeviceInfo': mobileDeviceInfo,
        r'password': password,
        r'recaptcha': recaptcha,
      });

  Input_MobileLoginDto._(this._$data);

  factory Input_MobileLoginDto.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    if (data.containsKey('firebaseToken')) {
      final l$firebaseToken = data['firebaseToken'];
      result$data['firebaseToken'] = (l$firebaseToken as String?);
    }
    if (data.containsKey('languageCode')) {
      final l$languageCode = data['languageCode'];
      result$data['languageCode'] = (l$languageCode as String?);
    }
    if (data.containsKey('mobileDeviceInfo')) {
      final l$mobileDeviceInfo = data['mobileDeviceInfo'];
      result$data['mobileDeviceInfo'] = l$mobileDeviceInfo == null
          ? null
          : Input_MobileDeviceInfoInput.fromJson(
              (l$mobileDeviceInfo as Map<String, dynamic>));
    }
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    final l$recaptcha = data['recaptcha'];
    result$data['recaptcha'] = (l$recaptcha as String);
    return Input_MobileLoginDto._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String? get firebaseToken => (_$data['firebaseToken'] as String?);

  String? get languageCode => (_$data['languageCode'] as String?);

  Input_MobileDeviceInfoInput? get mobileDeviceInfo =>
      (_$data['mobileDeviceInfo'] as Input_MobileDeviceInfoInput?);

  String get password => (_$data['password'] as String);

  String get recaptcha => (_$data['recaptcha'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    if (_$data.containsKey('firebaseToken')) {
      final l$firebaseToken = firebaseToken;
      result$data['firebaseToken'] = l$firebaseToken;
    }
    if (_$data.containsKey('languageCode')) {
      final l$languageCode = languageCode;
      result$data['languageCode'] = l$languageCode;
    }
    if (_$data.containsKey('mobileDeviceInfo')) {
      final l$mobileDeviceInfo = mobileDeviceInfo;
      result$data['mobileDeviceInfo'] = l$mobileDeviceInfo?.toJson();
    }
    final l$password = password;
    result$data['password'] = l$password;
    final l$recaptcha = recaptcha;
    result$data['recaptcha'] = l$recaptcha;
    return result$data;
  }

  CopyWith_Input_MobileLoginDto<Input_MobileLoginDto> get copyWith =>
      CopyWith_Input_MobileLoginDto(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_MobileLoginDto || runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$firebaseToken = firebaseToken;
    final lOther$firebaseToken = other.firebaseToken;
    if (_$data.containsKey('firebaseToken') !=
        other._$data.containsKey('firebaseToken')) {
      return false;
    }
    if (l$firebaseToken != lOther$firebaseToken) {
      return false;
    }
    final l$languageCode = languageCode;
    final lOther$languageCode = other.languageCode;
    if (_$data.containsKey('languageCode') !=
        other._$data.containsKey('languageCode')) {
      return false;
    }
    if (l$languageCode != lOther$languageCode) {
      return false;
    }
    final l$mobileDeviceInfo = mobileDeviceInfo;
    final lOther$mobileDeviceInfo = other.mobileDeviceInfo;
    if (_$data.containsKey('mobileDeviceInfo') !=
        other._$data.containsKey('mobileDeviceInfo')) {
      return false;
    }
    if (l$mobileDeviceInfo != lOther$mobileDeviceInfo) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    final l$recaptcha = recaptcha;
    final lOther$recaptcha = other.recaptcha;
    if (l$recaptcha != lOther$recaptcha) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$firebaseToken = firebaseToken;
    final l$languageCode = languageCode;
    final l$mobileDeviceInfo = mobileDeviceInfo;
    final l$password = password;
    final l$recaptcha = recaptcha;
    return Object.hashAll([
      l$email,
      _$data.containsKey('firebaseToken') ? l$firebaseToken : const {},
      _$data.containsKey('languageCode') ? l$languageCode : const {},
      _$data.containsKey('mobileDeviceInfo') ? l$mobileDeviceInfo : const {},
      l$password,
      l$recaptcha,
    ]);
  }
}

abstract class CopyWith_Input_MobileLoginDto<TRes> {
  factory CopyWith_Input_MobileLoginDto(
    Input_MobileLoginDto instance,
    TRes Function(Input_MobileLoginDto) then,
  ) = _CopyWithImpl_Input_MobileLoginDto;

  factory CopyWith_Input_MobileLoginDto.stub(TRes res) =
      _CopyWithStubImpl_Input_MobileLoginDto;

  TRes call({
    String? email,
    String? firebaseToken,
    String? languageCode,
    Input_MobileDeviceInfoInput? mobileDeviceInfo,
    String? password,
    String? recaptcha,
  });
  CopyWith_Input_MobileDeviceInfoInput<TRes> get mobileDeviceInfo;
}

class _CopyWithImpl_Input_MobileLoginDto<TRes>
    implements CopyWith_Input_MobileLoginDto<TRes> {
  _CopyWithImpl_Input_MobileLoginDto(
    this._instance,
    this._then,
  );

  final Input_MobileLoginDto _instance;

  final TRes Function(Input_MobileLoginDto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? firebaseToken = _undefined,
    Object? languageCode = _undefined,
    Object? mobileDeviceInfo = _undefined,
    Object? password = _undefined,
    Object? recaptcha = _undefined,
  }) =>
      _then(Input_MobileLoginDto._({
        ..._instance._$data,
        if (email != _undefined && email != null) 'email': (email as String),
        if (firebaseToken != _undefined)
          'firebaseToken': (firebaseToken as String?),
        if (languageCode != _undefined)
          'languageCode': (languageCode as String?),
        if (mobileDeviceInfo != _undefined)
          'mobileDeviceInfo':
              (mobileDeviceInfo as Input_MobileDeviceInfoInput?),
        if (password != _undefined && password != null)
          'password': (password as String),
        if (recaptcha != _undefined && recaptcha != null)
          'recaptcha': (recaptcha as String),
      }));

  CopyWith_Input_MobileDeviceInfoInput<TRes> get mobileDeviceInfo {
    final local$mobileDeviceInfo = _instance.mobileDeviceInfo;
    return local$mobileDeviceInfo == null
        ? CopyWith_Input_MobileDeviceInfoInput.stub(_then(_instance))
        : CopyWith_Input_MobileDeviceInfoInput(
            local$mobileDeviceInfo, (e) => call(mobileDeviceInfo: e));
  }
}

class _CopyWithStubImpl_Input_MobileLoginDto<TRes>
    implements CopyWith_Input_MobileLoginDto<TRes> {
  _CopyWithStubImpl_Input_MobileLoginDto(this._res);

  TRes _res;

  call({
    String? email,
    String? firebaseToken,
    String? languageCode,
    Input_MobileDeviceInfoInput? mobileDeviceInfo,
    String? password,
    String? recaptcha,
  }) =>
      _res;

  CopyWith_Input_MobileDeviceInfoInput<TRes> get mobileDeviceInfo =>
      CopyWith_Input_MobileDeviceInfoInput.stub(_res);
}

class Input_MobileRegisterDto {
  factory Input_MobileRegisterDto({
    required String email,
    required String firstname,
    String? languageCode,
    required String lastname,
    required String password,
    required String recaptcha,
  }) =>
      Input_MobileRegisterDto._({
        r'email': email,
        r'firstname': firstname,
        if (languageCode != null) r'languageCode': languageCode,
        r'lastname': lastname,
        r'password': password,
        r'recaptcha': recaptcha,
      });

  Input_MobileRegisterDto._(this._$data);

  factory Input_MobileRegisterDto.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$firstname = data['firstname'];
    result$data['firstname'] = (l$firstname as String);
    if (data.containsKey('languageCode')) {
      final l$languageCode = data['languageCode'];
      result$data['languageCode'] = (l$languageCode as String?);
    }
    final l$lastname = data['lastname'];
    result$data['lastname'] = (l$lastname as String);
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    final l$recaptcha = data['recaptcha'];
    result$data['recaptcha'] = (l$recaptcha as String);
    return Input_MobileRegisterDto._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get firstname => (_$data['firstname'] as String);

  String? get languageCode => (_$data['languageCode'] as String?);

  String get lastname => (_$data['lastname'] as String);

  String get password => (_$data['password'] as String);

  String get recaptcha => (_$data['recaptcha'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$firstname = firstname;
    result$data['firstname'] = l$firstname;
    if (_$data.containsKey('languageCode')) {
      final l$languageCode = languageCode;
      result$data['languageCode'] = l$languageCode;
    }
    final l$lastname = lastname;
    result$data['lastname'] = l$lastname;
    final l$password = password;
    result$data['password'] = l$password;
    final l$recaptcha = recaptcha;
    result$data['recaptcha'] = l$recaptcha;
    return result$data;
  }

  CopyWith_Input_MobileRegisterDto<Input_MobileRegisterDto> get copyWith =>
      CopyWith_Input_MobileRegisterDto(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_MobileRegisterDto || runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$languageCode = languageCode;
    final lOther$languageCode = other.languageCode;
    if (_$data.containsKey('languageCode') !=
        other._$data.containsKey('languageCode')) {
      return false;
    }
    if (l$languageCode != lOther$languageCode) {
      return false;
    }
    final l$lastname = lastname;
    final lOther$lastname = other.lastname;
    if (l$lastname != lOther$lastname) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    final l$recaptcha = recaptcha;
    final lOther$recaptcha = other.recaptcha;
    if (l$recaptcha != lOther$recaptcha) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$firstname = firstname;
    final l$languageCode = languageCode;
    final l$lastname = lastname;
    final l$password = password;
    final l$recaptcha = recaptcha;
    return Object.hashAll([
      l$email,
      l$firstname,
      _$data.containsKey('languageCode') ? l$languageCode : const {},
      l$lastname,
      l$password,
      l$recaptcha,
    ]);
  }
}

abstract class CopyWith_Input_MobileRegisterDto<TRes> {
  factory CopyWith_Input_MobileRegisterDto(
    Input_MobileRegisterDto instance,
    TRes Function(Input_MobileRegisterDto) then,
  ) = _CopyWithImpl_Input_MobileRegisterDto;

  factory CopyWith_Input_MobileRegisterDto.stub(TRes res) =
      _CopyWithStubImpl_Input_MobileRegisterDto;

  TRes call({
    String? email,
    String? firstname,
    String? languageCode,
    String? lastname,
    String? password,
    String? recaptcha,
  });
}

class _CopyWithImpl_Input_MobileRegisterDto<TRes>
    implements CopyWith_Input_MobileRegisterDto<TRes> {
  _CopyWithImpl_Input_MobileRegisterDto(
    this._instance,
    this._then,
  );

  final Input_MobileRegisterDto _instance;

  final TRes Function(Input_MobileRegisterDto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? firstname = _undefined,
    Object? languageCode = _undefined,
    Object? lastname = _undefined,
    Object? password = _undefined,
    Object? recaptcha = _undefined,
  }) =>
      _then(Input_MobileRegisterDto._({
        ..._instance._$data,
        if (email != _undefined && email != null) 'email': (email as String),
        if (firstname != _undefined && firstname != null)
          'firstname': (firstname as String),
        if (languageCode != _undefined)
          'languageCode': (languageCode as String?),
        if (lastname != _undefined && lastname != null)
          'lastname': (lastname as String),
        if (password != _undefined && password != null)
          'password': (password as String),
        if (recaptcha != _undefined && recaptcha != null)
          'recaptcha': (recaptcha as String),
      }));
}

class _CopyWithStubImpl_Input_MobileRegisterDto<TRes>
    implements CopyWith_Input_MobileRegisterDto<TRes> {
  _CopyWithStubImpl_Input_MobileRegisterDto(this._res);

  TRes _res;

  call({
    String? email,
    String? firstname,
    String? languageCode,
    String? lastname,
    String? password,
    String? recaptcha,
  }) =>
      _res;
}

class Input_OtpSendInput {
  factory Input_OtpSendInput({
    required String email,
    required String recaptcha,
  }) =>
      Input_OtpSendInput._({
        r'email': email,
        r'recaptcha': recaptcha,
      });

  Input_OtpSendInput._(this._$data);

  factory Input_OtpSendInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$recaptcha = data['recaptcha'];
    result$data['recaptcha'] = (l$recaptcha as String);
    return Input_OtpSendInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get recaptcha => (_$data['recaptcha'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$recaptcha = recaptcha;
    result$data['recaptcha'] = l$recaptcha;
    return result$data;
  }

  CopyWith_Input_OtpSendInput<Input_OtpSendInput> get copyWith =>
      CopyWith_Input_OtpSendInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_OtpSendInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$recaptcha = recaptcha;
    final lOther$recaptcha = other.recaptcha;
    if (l$recaptcha != lOther$recaptcha) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$recaptcha = recaptcha;
    return Object.hashAll([
      l$email,
      l$recaptcha,
    ]);
  }
}

abstract class CopyWith_Input_OtpSendInput<TRes> {
  factory CopyWith_Input_OtpSendInput(
    Input_OtpSendInput instance,
    TRes Function(Input_OtpSendInput) then,
  ) = _CopyWithImpl_Input_OtpSendInput;

  factory CopyWith_Input_OtpSendInput.stub(TRes res) =
      _CopyWithStubImpl_Input_OtpSendInput;

  TRes call({
    String? email,
    String? recaptcha,
  });
}

class _CopyWithImpl_Input_OtpSendInput<TRes>
    implements CopyWith_Input_OtpSendInput<TRes> {
  _CopyWithImpl_Input_OtpSendInput(
    this._instance,
    this._then,
  );

  final Input_OtpSendInput _instance;

  final TRes Function(Input_OtpSendInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? recaptcha = _undefined,
  }) =>
      _then(Input_OtpSendInput._({
        ..._instance._$data,
        if (email != _undefined && email != null) 'email': (email as String),
        if (recaptcha != _undefined && recaptcha != null)
          'recaptcha': (recaptcha as String),
      }));
}

class _CopyWithStubImpl_Input_OtpSendInput<TRes>
    implements CopyWith_Input_OtpSendInput<TRes> {
  _CopyWithStubImpl_Input_OtpSendInput(this._res);

  TRes _res;

  call({
    String? email,
    String? recaptcha,
  }) =>
      _res;
}

class Input_PaginateItemInput {
  factory Input_PaginateItemInput({
    int? page,
    String? search,
    int? size,
    String? workspaceId,
  }) =>
      Input_PaginateItemInput._({
        if (page != null) r'page': page,
        if (search != null) r'search': search,
        if (size != null) r'size': size,
        if (workspaceId != null) r'workspaceId': workspaceId,
      });

  Input_PaginateItemInput._(this._$data);

  factory Input_PaginateItemInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    if (data.containsKey('search')) {
      final l$search = data['search'];
      result$data['search'] = (l$search as String?);
    }
    if (data.containsKey('size')) {
      final l$size = data['size'];
      result$data['size'] = (l$size as int?);
    }
    if (data.containsKey('workspaceId')) {
      final l$workspaceId = data['workspaceId'];
      result$data['workspaceId'] = (l$workspaceId as String?);
    }
    return Input_PaginateItemInput._(result$data);
  }

  Map<String, dynamic> _$data;

  int? get page => (_$data['page'] as int?);

  String? get search => (_$data['search'] as String?);

  int? get size => (_$data['size'] as int?);

  String? get workspaceId => (_$data['workspaceId'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    if (_$data.containsKey('search')) {
      final l$search = search;
      result$data['search'] = l$search;
    }
    if (_$data.containsKey('size')) {
      final l$size = size;
      result$data['size'] = l$size;
    }
    if (_$data.containsKey('workspaceId')) {
      final l$workspaceId = workspaceId;
      result$data['workspaceId'] = l$workspaceId;
    }
    return result$data;
  }

  CopyWith_Input_PaginateItemInput<Input_PaginateItemInput> get copyWith =>
      CopyWith_Input_PaginateItemInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_PaginateItemInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (_$data.containsKey('page') != other._$data.containsKey('page')) {
      return false;
    }
    if (l$page != lOther$page) {
      return false;
    }
    final l$search = search;
    final lOther$search = other.search;
    if (_$data.containsKey('search') != other._$data.containsKey('search')) {
      return false;
    }
    if (l$search != lOther$search) {
      return false;
    }
    final l$size = size;
    final lOther$size = other.size;
    if (_$data.containsKey('size') != other._$data.containsKey('size')) {
      return false;
    }
    if (l$size != lOther$size) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (_$data.containsKey('workspaceId') !=
        other._$data.containsKey('workspaceId')) {
      return false;
    }
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$page = page;
    final l$search = search;
    final l$size = size;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      _$data.containsKey('page') ? l$page : const {},
      _$data.containsKey('search') ? l$search : const {},
      _$data.containsKey('size') ? l$size : const {},
      _$data.containsKey('workspaceId') ? l$workspaceId : const {},
    ]);
  }
}

abstract class CopyWith_Input_PaginateItemInput<TRes> {
  factory CopyWith_Input_PaginateItemInput(
    Input_PaginateItemInput instance,
    TRes Function(Input_PaginateItemInput) then,
  ) = _CopyWithImpl_Input_PaginateItemInput;

  factory CopyWith_Input_PaginateItemInput.stub(TRes res) =
      _CopyWithStubImpl_Input_PaginateItemInput;

  TRes call({
    int? page,
    String? search,
    int? size,
    String? workspaceId,
  });
}

class _CopyWithImpl_Input_PaginateItemInput<TRes>
    implements CopyWith_Input_PaginateItemInput<TRes> {
  _CopyWithImpl_Input_PaginateItemInput(
    this._instance,
    this._then,
  );

  final Input_PaginateItemInput _instance;

  final TRes Function(Input_PaginateItemInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? page = _undefined,
    Object? search = _undefined,
    Object? size = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Input_PaginateItemInput._({
        ..._instance._$data,
        if (page != _undefined) 'page': (page as int?),
        if (search != _undefined) 'search': (search as String?),
        if (size != _undefined) 'size': (size as int?),
        if (workspaceId != _undefined) 'workspaceId': (workspaceId as String?),
      }));
}

class _CopyWithStubImpl_Input_PaginateItemInput<TRes>
    implements CopyWith_Input_PaginateItemInput<TRes> {
  _CopyWithStubImpl_Input_PaginateItemInput(this._res);

  TRes _res;

  call({
    int? page,
    String? search,
    int? size,
    String? workspaceId,
  }) =>
      _res;
}

class Input_PasswordResetInput {
  factory Input_PasswordResetInput({
    required String password,
    String? passwordResetToken,
    required String recaptcha,
  }) =>
      Input_PasswordResetInput._({
        r'password': password,
        if (passwordResetToken != null)
          r'passwordResetToken': passwordResetToken,
        r'recaptcha': recaptcha,
      });

  Input_PasswordResetInput._(this._$data);

  factory Input_PasswordResetInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    if (data.containsKey('passwordResetToken')) {
      final l$passwordResetToken = data['passwordResetToken'];
      result$data['passwordResetToken'] = (l$passwordResetToken as String?);
    }
    final l$recaptcha = data['recaptcha'];
    result$data['recaptcha'] = (l$recaptcha as String);
    return Input_PasswordResetInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get password => (_$data['password'] as String);

  String? get passwordResetToken => (_$data['passwordResetToken'] as String?);

  String get recaptcha => (_$data['recaptcha'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$password = password;
    result$data['password'] = l$password;
    if (_$data.containsKey('passwordResetToken')) {
      final l$passwordResetToken = passwordResetToken;
      result$data['passwordResetToken'] = l$passwordResetToken;
    }
    final l$recaptcha = recaptcha;
    result$data['recaptcha'] = l$recaptcha;
    return result$data;
  }

  CopyWith_Input_PasswordResetInput<Input_PasswordResetInput> get copyWith =>
      CopyWith_Input_PasswordResetInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_PasswordResetInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    final l$passwordResetToken = passwordResetToken;
    final lOther$passwordResetToken = other.passwordResetToken;
    if (_$data.containsKey('passwordResetToken') !=
        other._$data.containsKey('passwordResetToken')) {
      return false;
    }
    if (l$passwordResetToken != lOther$passwordResetToken) {
      return false;
    }
    final l$recaptcha = recaptcha;
    final lOther$recaptcha = other.recaptcha;
    if (l$recaptcha != lOther$recaptcha) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$password = password;
    final l$passwordResetToken = passwordResetToken;
    final l$recaptcha = recaptcha;
    return Object.hashAll([
      l$password,
      _$data.containsKey('passwordResetToken')
          ? l$passwordResetToken
          : const {},
      l$recaptcha,
    ]);
  }
}

abstract class CopyWith_Input_PasswordResetInput<TRes> {
  factory CopyWith_Input_PasswordResetInput(
    Input_PasswordResetInput instance,
    TRes Function(Input_PasswordResetInput) then,
  ) = _CopyWithImpl_Input_PasswordResetInput;

  factory CopyWith_Input_PasswordResetInput.stub(TRes res) =
      _CopyWithStubImpl_Input_PasswordResetInput;

  TRes call({
    String? password,
    String? passwordResetToken,
    String? recaptcha,
  });
}

class _CopyWithImpl_Input_PasswordResetInput<TRes>
    implements CopyWith_Input_PasswordResetInput<TRes> {
  _CopyWithImpl_Input_PasswordResetInput(
    this._instance,
    this._then,
  );

  final Input_PasswordResetInput _instance;

  final TRes Function(Input_PasswordResetInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? password = _undefined,
    Object? passwordResetToken = _undefined,
    Object? recaptcha = _undefined,
  }) =>
      _then(Input_PasswordResetInput._({
        ..._instance._$data,
        if (password != _undefined && password != null)
          'password': (password as String),
        if (passwordResetToken != _undefined)
          'passwordResetToken': (passwordResetToken as String?),
        if (recaptcha != _undefined && recaptcha != null)
          'recaptcha': (recaptcha as String),
      }));
}

class _CopyWithStubImpl_Input_PasswordResetInput<TRes>
    implements CopyWith_Input_PasswordResetInput<TRes> {
  _CopyWithStubImpl_Input_PasswordResetInput(this._res);

  TRes _res;

  call({
    String? password,
    String? passwordResetToken,
    String? recaptcha,
  }) =>
      _res;
}

class Input_RestoreListInput {
  factory Input_RestoreListInput({
    required String listId,
    required String workspaceId,
  }) =>
      Input_RestoreListInput._({
        r'listId': listId,
        r'workspaceId': workspaceId,
      });

  Input_RestoreListInput._(this._$data);

  factory Input_RestoreListInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Input_RestoreListInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get listId => (_$data['listId'] as String);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$listId = listId;
    result$data['listId'] = l$listId;
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Input_RestoreListInput<Input_RestoreListInput> get copyWith =>
      CopyWith_Input_RestoreListInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_RestoreListInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$listId = listId;
    final lOther$listId = other.listId;
    if (l$listId != lOther$listId) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$listId = listId;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      l$listId,
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Input_RestoreListInput<TRes> {
  factory CopyWith_Input_RestoreListInput(
    Input_RestoreListInput instance,
    TRes Function(Input_RestoreListInput) then,
  ) = _CopyWithImpl_Input_RestoreListInput;

  factory CopyWith_Input_RestoreListInput.stub(TRes res) =
      _CopyWithStubImpl_Input_RestoreListInput;

  TRes call({
    String? listId,
    String? workspaceId,
  });
}

class _CopyWithImpl_Input_RestoreListInput<TRes>
    implements CopyWith_Input_RestoreListInput<TRes> {
  _CopyWithImpl_Input_RestoreListInput(
    this._instance,
    this._then,
  );

  final Input_RestoreListInput _instance;

  final TRes Function(Input_RestoreListInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? listId = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Input_RestoreListInput._({
        ..._instance._$data,
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));
}

class _CopyWithStubImpl_Input_RestoreListInput<TRes>
    implements CopyWith_Input_RestoreListInput<TRes> {
  _CopyWithStubImpl_Input_RestoreListInput(this._res);

  TRes _res;

  call({
    String? listId,
    String? workspaceId,
  }) =>
      _res;
}

class Input_SendEmailAndSmsNotificationInput {
  factory Input_SendEmailAndSmsNotificationInput({
    String? informId,
    String? message,
    String? to,
    String? type,
  }) =>
      Input_SendEmailAndSmsNotificationInput._({
        if (informId != null) r'informId': informId,
        if (message != null) r'message': message,
        if (to != null) r'to': to,
        if (type != null) r'type': type,
      });

  Input_SendEmailAndSmsNotificationInput._(this._$data);

  factory Input_SendEmailAndSmsNotificationInput.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('informId')) {
      final l$informId = data['informId'];
      result$data['informId'] = (l$informId as String?);
    }
    if (data.containsKey('message')) {
      final l$message = data['message'];
      result$data['message'] = (l$message as String?);
    }
    if (data.containsKey('to')) {
      final l$to = data['to'];
      result$data['to'] = (l$to as String?);
    }
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = (l$type as String?);
    }
    return Input_SendEmailAndSmsNotificationInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get informId => (_$data['informId'] as String?);

  String? get message => (_$data['message'] as String?);

  String? get to => (_$data['to'] as String?);

  String? get type => (_$data['type'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('informId')) {
      final l$informId = informId;
      result$data['informId'] = l$informId;
    }
    if (_$data.containsKey('message')) {
      final l$message = message;
      result$data['message'] = l$message;
    }
    if (_$data.containsKey('to')) {
      final l$to = to;
      result$data['to'] = l$to;
    }
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type;
    }
    return result$data;
  }

  CopyWith_Input_SendEmailAndSmsNotificationInput<
          Input_SendEmailAndSmsNotificationInput>
      get copyWith => CopyWith_Input_SendEmailAndSmsNotificationInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_SendEmailAndSmsNotificationInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$informId = informId;
    final lOther$informId = other.informId;
    if (_$data.containsKey('informId') !=
        other._$data.containsKey('informId')) {
      return false;
    }
    if (l$informId != lOther$informId) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (_$data.containsKey('message') != other._$data.containsKey('message')) {
      return false;
    }
    if (l$message != lOther$message) {
      return false;
    }
    final l$to = to;
    final lOther$to = other.to;
    if (_$data.containsKey('to') != other._$data.containsKey('to')) {
      return false;
    }
    if (l$to != lOther$to) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$informId = informId;
    final l$message = message;
    final l$to = to;
    final l$type = type;
    return Object.hashAll([
      _$data.containsKey('informId') ? l$informId : const {},
      _$data.containsKey('message') ? l$message : const {},
      _$data.containsKey('to') ? l$to : const {},
      _$data.containsKey('type') ? l$type : const {},
    ]);
  }
}

abstract class CopyWith_Input_SendEmailAndSmsNotificationInput<TRes> {
  factory CopyWith_Input_SendEmailAndSmsNotificationInput(
    Input_SendEmailAndSmsNotificationInput instance,
    TRes Function(Input_SendEmailAndSmsNotificationInput) then,
  ) = _CopyWithImpl_Input_SendEmailAndSmsNotificationInput;

  factory CopyWith_Input_SendEmailAndSmsNotificationInput.stub(TRes res) =
      _CopyWithStubImpl_Input_SendEmailAndSmsNotificationInput;

  TRes call({
    String? informId,
    String? message,
    String? to,
    String? type,
  });
}

class _CopyWithImpl_Input_SendEmailAndSmsNotificationInput<TRes>
    implements CopyWith_Input_SendEmailAndSmsNotificationInput<TRes> {
  _CopyWithImpl_Input_SendEmailAndSmsNotificationInput(
    this._instance,
    this._then,
  );

  final Input_SendEmailAndSmsNotificationInput _instance;

  final TRes Function(Input_SendEmailAndSmsNotificationInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? informId = _undefined,
    Object? message = _undefined,
    Object? to = _undefined,
    Object? type = _undefined,
  }) =>
      _then(Input_SendEmailAndSmsNotificationInput._({
        ..._instance._$data,
        if (informId != _undefined) 'informId': (informId as String?),
        if (message != _undefined) 'message': (message as String?),
        if (to != _undefined) 'to': (to as String?),
        if (type != _undefined) 'type': (type as String?),
      }));
}

class _CopyWithStubImpl_Input_SendEmailAndSmsNotificationInput<TRes>
    implements CopyWith_Input_SendEmailAndSmsNotificationInput<TRes> {
  _CopyWithStubImpl_Input_SendEmailAndSmsNotificationInput(this._res);

  TRes _res;

  call({
    String? informId,
    String? message,
    String? to,
    String? type,
  }) =>
      _res;
}

class Input_SendTwoStepOtpDto {
  factory Input_SendTwoStepOtpDto({
    required String email,
    String? method,
  }) =>
      Input_SendTwoStepOtpDto._({
        r'email': email,
        if (method != null) r'method': method,
      });

  Input_SendTwoStepOtpDto._(this._$data);

  factory Input_SendTwoStepOtpDto.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    if (data.containsKey('method')) {
      final l$method = data['method'];
      result$data['method'] = (l$method as String);
    }
    return Input_SendTwoStepOtpDto._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String? get method => (_$data['method'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    if (_$data.containsKey('method')) {
      final l$method = method;
      result$data['method'] = (l$method as String);
    }
    return result$data;
  }

  CopyWith_Input_SendTwoStepOtpDto<Input_SendTwoStepOtpDto> get copyWith =>
      CopyWith_Input_SendTwoStepOtpDto(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_SendTwoStepOtpDto || runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$method = method;
    final lOther$method = other.method;
    if (_$data.containsKey('method') != other._$data.containsKey('method')) {
      return false;
    }
    if (l$method != lOther$method) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$method = method;
    return Object.hashAll([
      l$email,
      _$data.containsKey('method') ? l$method : const {},
    ]);
  }
}

abstract class CopyWith_Input_SendTwoStepOtpDto<TRes> {
  factory CopyWith_Input_SendTwoStepOtpDto(
    Input_SendTwoStepOtpDto instance,
    TRes Function(Input_SendTwoStepOtpDto) then,
  ) = _CopyWithImpl_Input_SendTwoStepOtpDto;

  factory CopyWith_Input_SendTwoStepOtpDto.stub(TRes res) =
      _CopyWithStubImpl_Input_SendTwoStepOtpDto;

  TRes call({
    String? email,
    String? method,
  });
}

class _CopyWithImpl_Input_SendTwoStepOtpDto<TRes>
    implements CopyWith_Input_SendTwoStepOtpDto<TRes> {
  _CopyWithImpl_Input_SendTwoStepOtpDto(
    this._instance,
    this._then,
  );

  final Input_SendTwoStepOtpDto _instance;

  final TRes Function(Input_SendTwoStepOtpDto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? method = _undefined,
  }) =>
      _then(Input_SendTwoStepOtpDto._({
        ..._instance._$data,
        if (email != _undefined && email != null) 'email': (email as String),
        if (method != _undefined && method != null)
          'method': (method as String),
      }));
}

class _CopyWithStubImpl_Input_SendTwoStepOtpDto<TRes>
    implements CopyWith_Input_SendTwoStepOtpDto<TRes> {
  _CopyWithStubImpl_Input_SendTwoStepOtpDto(this._res);

  TRes _res;

  call({
    String? email,
    String? method,
  }) =>
      _res;
}

class Input_SocialLoginDto {
  factory Input_SocialLoginDto({
    required String firebaseIdToken,
    String? firebaseToken,
    String? languageCode,
    Input_MobileDeviceInfoInput? mobileDeviceInfo,
    required String recaptcha,
  }) =>
      Input_SocialLoginDto._({
        r'firebaseIdToken': firebaseIdToken,
        if (firebaseToken != null) r'firebaseToken': firebaseToken,
        if (languageCode != null) r'languageCode': languageCode,
        if (mobileDeviceInfo != null) r'mobileDeviceInfo': mobileDeviceInfo,
        r'recaptcha': recaptcha,
      });

  Input_SocialLoginDto._(this._$data);

  factory Input_SocialLoginDto.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$firebaseIdToken = data['firebaseIdToken'];
    result$data['firebaseIdToken'] = (l$firebaseIdToken as String);
    if (data.containsKey('firebaseToken')) {
      final l$firebaseToken = data['firebaseToken'];
      result$data['firebaseToken'] = (l$firebaseToken as String?);
    }
    if (data.containsKey('languageCode')) {
      final l$languageCode = data['languageCode'];
      result$data['languageCode'] = (l$languageCode as String?);
    }
    if (data.containsKey('mobileDeviceInfo')) {
      final l$mobileDeviceInfo = data['mobileDeviceInfo'];
      result$data['mobileDeviceInfo'] = l$mobileDeviceInfo == null
          ? null
          : Input_MobileDeviceInfoInput.fromJson(
              (l$mobileDeviceInfo as Map<String, dynamic>));
    }
    final l$recaptcha = data['recaptcha'];
    result$data['recaptcha'] = (l$recaptcha as String);
    return Input_SocialLoginDto._(result$data);
  }

  Map<String, dynamic> _$data;

  String get firebaseIdToken => (_$data['firebaseIdToken'] as String);

  String? get firebaseToken => (_$data['firebaseToken'] as String?);

  String? get languageCode => (_$data['languageCode'] as String?);

  Input_MobileDeviceInfoInput? get mobileDeviceInfo =>
      (_$data['mobileDeviceInfo'] as Input_MobileDeviceInfoInput?);

  String get recaptcha => (_$data['recaptcha'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$firebaseIdToken = firebaseIdToken;
    result$data['firebaseIdToken'] = l$firebaseIdToken;
    if (_$data.containsKey('firebaseToken')) {
      final l$firebaseToken = firebaseToken;
      result$data['firebaseToken'] = l$firebaseToken;
    }
    if (_$data.containsKey('languageCode')) {
      final l$languageCode = languageCode;
      result$data['languageCode'] = l$languageCode;
    }
    if (_$data.containsKey('mobileDeviceInfo')) {
      final l$mobileDeviceInfo = mobileDeviceInfo;
      result$data['mobileDeviceInfo'] = l$mobileDeviceInfo?.toJson();
    }
    final l$recaptcha = recaptcha;
    result$data['recaptcha'] = l$recaptcha;
    return result$data;
  }

  CopyWith_Input_SocialLoginDto<Input_SocialLoginDto> get copyWith =>
      CopyWith_Input_SocialLoginDto(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_SocialLoginDto || runtimeType != other.runtimeType) {
      return false;
    }
    final l$firebaseIdToken = firebaseIdToken;
    final lOther$firebaseIdToken = other.firebaseIdToken;
    if (l$firebaseIdToken != lOther$firebaseIdToken) {
      return false;
    }
    final l$firebaseToken = firebaseToken;
    final lOther$firebaseToken = other.firebaseToken;
    if (_$data.containsKey('firebaseToken') !=
        other._$data.containsKey('firebaseToken')) {
      return false;
    }
    if (l$firebaseToken != lOther$firebaseToken) {
      return false;
    }
    final l$languageCode = languageCode;
    final lOther$languageCode = other.languageCode;
    if (_$data.containsKey('languageCode') !=
        other._$data.containsKey('languageCode')) {
      return false;
    }
    if (l$languageCode != lOther$languageCode) {
      return false;
    }
    final l$mobileDeviceInfo = mobileDeviceInfo;
    final lOther$mobileDeviceInfo = other.mobileDeviceInfo;
    if (_$data.containsKey('mobileDeviceInfo') !=
        other._$data.containsKey('mobileDeviceInfo')) {
      return false;
    }
    if (l$mobileDeviceInfo != lOther$mobileDeviceInfo) {
      return false;
    }
    final l$recaptcha = recaptcha;
    final lOther$recaptcha = other.recaptcha;
    if (l$recaptcha != lOther$recaptcha) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$firebaseIdToken = firebaseIdToken;
    final l$firebaseToken = firebaseToken;
    final l$languageCode = languageCode;
    final l$mobileDeviceInfo = mobileDeviceInfo;
    final l$recaptcha = recaptcha;
    return Object.hashAll([
      l$firebaseIdToken,
      _$data.containsKey('firebaseToken') ? l$firebaseToken : const {},
      _$data.containsKey('languageCode') ? l$languageCode : const {},
      _$data.containsKey('mobileDeviceInfo') ? l$mobileDeviceInfo : const {},
      l$recaptcha,
    ]);
  }
}

abstract class CopyWith_Input_SocialLoginDto<TRes> {
  factory CopyWith_Input_SocialLoginDto(
    Input_SocialLoginDto instance,
    TRes Function(Input_SocialLoginDto) then,
  ) = _CopyWithImpl_Input_SocialLoginDto;

  factory CopyWith_Input_SocialLoginDto.stub(TRes res) =
      _CopyWithStubImpl_Input_SocialLoginDto;

  TRes call({
    String? firebaseIdToken,
    String? firebaseToken,
    String? languageCode,
    Input_MobileDeviceInfoInput? mobileDeviceInfo,
    String? recaptcha,
  });
  CopyWith_Input_MobileDeviceInfoInput<TRes> get mobileDeviceInfo;
}

class _CopyWithImpl_Input_SocialLoginDto<TRes>
    implements CopyWith_Input_SocialLoginDto<TRes> {
  _CopyWithImpl_Input_SocialLoginDto(
    this._instance,
    this._then,
  );

  final Input_SocialLoginDto _instance;

  final TRes Function(Input_SocialLoginDto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? firebaseIdToken = _undefined,
    Object? firebaseToken = _undefined,
    Object? languageCode = _undefined,
    Object? mobileDeviceInfo = _undefined,
    Object? recaptcha = _undefined,
  }) =>
      _then(Input_SocialLoginDto._({
        ..._instance._$data,
        if (firebaseIdToken != _undefined && firebaseIdToken != null)
          'firebaseIdToken': (firebaseIdToken as String),
        if (firebaseToken != _undefined)
          'firebaseToken': (firebaseToken as String?),
        if (languageCode != _undefined)
          'languageCode': (languageCode as String?),
        if (mobileDeviceInfo != _undefined)
          'mobileDeviceInfo':
              (mobileDeviceInfo as Input_MobileDeviceInfoInput?),
        if (recaptcha != _undefined && recaptcha != null)
          'recaptcha': (recaptcha as String),
      }));

  CopyWith_Input_MobileDeviceInfoInput<TRes> get mobileDeviceInfo {
    final local$mobileDeviceInfo = _instance.mobileDeviceInfo;
    return local$mobileDeviceInfo == null
        ? CopyWith_Input_MobileDeviceInfoInput.stub(_then(_instance))
        : CopyWith_Input_MobileDeviceInfoInput(
            local$mobileDeviceInfo, (e) => call(mobileDeviceInfo: e));
  }
}

class _CopyWithStubImpl_Input_SocialLoginDto<TRes>
    implements CopyWith_Input_SocialLoginDto<TRes> {
  _CopyWithStubImpl_Input_SocialLoginDto(this._res);

  TRes _res;

  call({
    String? firebaseIdToken,
    String? firebaseToken,
    String? languageCode,
    Input_MobileDeviceInfoInput? mobileDeviceInfo,
    String? recaptcha,
  }) =>
      _res;

  CopyWith_Input_MobileDeviceInfoInput<TRes> get mobileDeviceInfo =>
      CopyWith_Input_MobileDeviceInfoInput.stub(_res);
}

class Input_UpdateItemDetailsInput {
  factory Input_UpdateItemDetailsInput({
    Input_ListItemAttachmentInput? attachment,
    String? icon,
    required String itemId,
    required String listId,
    required String listItemId,
    String? name,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    required String workspaceId,
  }) =>
      Input_UpdateItemDetailsInput._({
        if (attachment != null) r'attachment': attachment,
        if (icon != null) r'icon': icon,
        r'itemId': itemId,
        r'listId': listId,
        r'listItemId': listItemId,
        if (name != null) r'name': name,
        if (quantity != null) r'quantity': quantity,
        if (quantityType != null) r'quantityType': quantityType,
        if (unitPrice != null) r'unitPrice': unitPrice,
        r'workspaceId': workspaceId,
      });

  Input_UpdateItemDetailsInput._(this._$data);

  factory Input_UpdateItemDetailsInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('attachment')) {
      final l$attachment = data['attachment'];
      result$data['attachment'] = l$attachment == null
          ? null
          : Input_ListItemAttachmentInput.fromJson(
              (l$attachment as Map<String, dynamic>));
    }
    if (data.containsKey('icon')) {
      final l$icon = data['icon'];
      result$data['icon'] = (l$icon as String?);
    }
    final l$itemId = data['itemId'];
    result$data['itemId'] = (l$itemId as String);
    final l$listId = data['listId'];
    result$data['listId'] = (l$listId as String);
    final l$listItemId = data['listItemId'];
    result$data['listItemId'] = (l$listItemId as String);
    if (data.containsKey('name')) {
      final l$name = data['name'];
      result$data['name'] = (l$name as String?);
    }
    if (data.containsKey('quantity')) {
      final l$quantity = data['quantity'];
      result$data['quantity'] = (l$quantity as num?)?.toDouble();
    }
    if (data.containsKey('quantityType')) {
      final l$quantityType = data['quantityType'];
      result$data['quantityType'] = l$quantityType == null
          ? null
          : fromJson_Enum_QuantityType((l$quantityType as String));
    }
    if (data.containsKey('unitPrice')) {
      final l$unitPrice = data['unitPrice'];
      result$data['unitPrice'] = (l$unitPrice as num?)?.toDouble();
    }
    final l$workspaceId = data['workspaceId'];
    result$data['workspaceId'] = (l$workspaceId as String);
    return Input_UpdateItemDetailsInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input_ListItemAttachmentInput? get attachment =>
      (_$data['attachment'] as Input_ListItemAttachmentInput?);

  String? get icon => (_$data['icon'] as String?);

  String get itemId => (_$data['itemId'] as String);

  String get listId => (_$data['listId'] as String);

  String get listItemId => (_$data['listItemId'] as String);

  String? get name => (_$data['name'] as String?);

  double? get quantity => (_$data['quantity'] as double?);

  Enum_QuantityType? get quantityType =>
      (_$data['quantityType'] as Enum_QuantityType?);

  double? get unitPrice => (_$data['unitPrice'] as double?);

  String get workspaceId => (_$data['workspaceId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('attachment')) {
      final l$attachment = attachment;
      result$data['attachment'] = l$attachment?.toJson();
    }
    if (_$data.containsKey('icon')) {
      final l$icon = icon;
      result$data['icon'] = l$icon;
    }
    final l$itemId = itemId;
    result$data['itemId'] = l$itemId;
    final l$listId = listId;
    result$data['listId'] = l$listId;
    final l$listItemId = listItemId;
    result$data['listItemId'] = l$listItemId;
    if (_$data.containsKey('name')) {
      final l$name = name;
      result$data['name'] = l$name;
    }
    if (_$data.containsKey('quantity')) {
      final l$quantity = quantity;
      result$data['quantity'] = l$quantity;
    }
    if (_$data.containsKey('quantityType')) {
      final l$quantityType = quantityType;
      result$data['quantityType'] = l$quantityType == null
          ? null
          : toJson_Enum_QuantityType(l$quantityType);
    }
    if (_$data.containsKey('unitPrice')) {
      final l$unitPrice = unitPrice;
      result$data['unitPrice'] = l$unitPrice;
    }
    final l$workspaceId = workspaceId;
    result$data['workspaceId'] = l$workspaceId;
    return result$data;
  }

  CopyWith_Input_UpdateItemDetailsInput<Input_UpdateItemDetailsInput>
      get copyWith => CopyWith_Input_UpdateItemDetailsInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_UpdateItemDetailsInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$attachment = attachment;
    final lOther$attachment = other.attachment;
    if (_$data.containsKey('attachment') !=
        other._$data.containsKey('attachment')) {
      return false;
    }
    if (l$attachment != lOther$attachment) {
      return false;
    }
    final l$icon = icon;
    final lOther$icon = other.icon;
    if (_$data.containsKey('icon') != other._$data.containsKey('icon')) {
      return false;
    }
    if (l$icon != lOther$icon) {
      return false;
    }
    final l$itemId = itemId;
    final lOther$itemId = other.itemId;
    if (l$itemId != lOther$itemId) {
      return false;
    }
    final l$listId = listId;
    final lOther$listId = other.listId;
    if (l$listId != lOther$listId) {
      return false;
    }
    final l$listItemId = listItemId;
    final lOther$listItemId = other.listItemId;
    if (l$listItemId != lOther$listItemId) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (_$data.containsKey('name') != other._$data.containsKey('name')) {
      return false;
    }
    if (l$name != lOther$name) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (_$data.containsKey('quantity') !=
        other._$data.containsKey('quantity')) {
      return false;
    }
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$quantityType = quantityType;
    final lOther$quantityType = other.quantityType;
    if (_$data.containsKey('quantityType') !=
        other._$data.containsKey('quantityType')) {
      return false;
    }
    if (l$quantityType != lOther$quantityType) {
      return false;
    }
    final l$unitPrice = unitPrice;
    final lOther$unitPrice = other.unitPrice;
    if (_$data.containsKey('unitPrice') !=
        other._$data.containsKey('unitPrice')) {
      return false;
    }
    if (l$unitPrice != lOther$unitPrice) {
      return false;
    }
    final l$workspaceId = workspaceId;
    final lOther$workspaceId = other.workspaceId;
    if (l$workspaceId != lOther$workspaceId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$attachment = attachment;
    final l$icon = icon;
    final l$itemId = itemId;
    final l$listId = listId;
    final l$listItemId = listItemId;
    final l$name = name;
    final l$quantity = quantity;
    final l$quantityType = quantityType;
    final l$unitPrice = unitPrice;
    final l$workspaceId = workspaceId;
    return Object.hashAll([
      _$data.containsKey('attachment') ? l$attachment : const {},
      _$data.containsKey('icon') ? l$icon : const {},
      l$itemId,
      l$listId,
      l$listItemId,
      _$data.containsKey('name') ? l$name : const {},
      _$data.containsKey('quantity') ? l$quantity : const {},
      _$data.containsKey('quantityType') ? l$quantityType : const {},
      _$data.containsKey('unitPrice') ? l$unitPrice : const {},
      l$workspaceId,
    ]);
  }
}

abstract class CopyWith_Input_UpdateItemDetailsInput<TRes> {
  factory CopyWith_Input_UpdateItemDetailsInput(
    Input_UpdateItemDetailsInput instance,
    TRes Function(Input_UpdateItemDetailsInput) then,
  ) = _CopyWithImpl_Input_UpdateItemDetailsInput;

  factory CopyWith_Input_UpdateItemDetailsInput.stub(TRes res) =
      _CopyWithStubImpl_Input_UpdateItemDetailsInput;

  TRes call({
    Input_ListItemAttachmentInput? attachment,
    String? icon,
    String? itemId,
    String? listId,
    String? listItemId,
    String? name,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    String? workspaceId,
  });
  CopyWith_Input_ListItemAttachmentInput<TRes> get attachment;
}

class _CopyWithImpl_Input_UpdateItemDetailsInput<TRes>
    implements CopyWith_Input_UpdateItemDetailsInput<TRes> {
  _CopyWithImpl_Input_UpdateItemDetailsInput(
    this._instance,
    this._then,
  );

  final Input_UpdateItemDetailsInput _instance;

  final TRes Function(Input_UpdateItemDetailsInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? attachment = _undefined,
    Object? icon = _undefined,
    Object? itemId = _undefined,
    Object? listId = _undefined,
    Object? listItemId = _undefined,
    Object? name = _undefined,
    Object? quantity = _undefined,
    Object? quantityType = _undefined,
    Object? unitPrice = _undefined,
    Object? workspaceId = _undefined,
  }) =>
      _then(Input_UpdateItemDetailsInput._({
        ..._instance._$data,
        if (attachment != _undefined)
          'attachment': (attachment as Input_ListItemAttachmentInput?),
        if (icon != _undefined) 'icon': (icon as String?),
        if (itemId != _undefined && itemId != null)
          'itemId': (itemId as String),
        if (listId != _undefined && listId != null)
          'listId': (listId as String),
        if (listItemId != _undefined && listItemId != null)
          'listItemId': (listItemId as String),
        if (name != _undefined) 'name': (name as String?),
        if (quantity != _undefined) 'quantity': (quantity as double?),
        if (quantityType != _undefined)
          'quantityType': (quantityType as Enum_QuantityType?),
        if (unitPrice != _undefined) 'unitPrice': (unitPrice as double?),
        if (workspaceId != _undefined && workspaceId != null)
          'workspaceId': (workspaceId as String),
      }));

  CopyWith_Input_ListItemAttachmentInput<TRes> get attachment {
    final local$attachment = _instance.attachment;
    return local$attachment == null
        ? CopyWith_Input_ListItemAttachmentInput.stub(_then(_instance))
        : CopyWith_Input_ListItemAttachmentInput(
            local$attachment, (e) => call(attachment: e));
  }
}

class _CopyWithStubImpl_Input_UpdateItemDetailsInput<TRes>
    implements CopyWith_Input_UpdateItemDetailsInput<TRes> {
  _CopyWithStubImpl_Input_UpdateItemDetailsInput(this._res);

  TRes _res;

  call({
    Input_ListItemAttachmentInput? attachment,
    String? icon,
    String? itemId,
    String? listId,
    String? listItemId,
    String? name,
    double? quantity,
    Enum_QuantityType? quantityType,
    double? unitPrice,
    String? workspaceId,
  }) =>
      _res;

  CopyWith_Input_ListItemAttachmentInput<TRes> get attachment =>
      CopyWith_Input_ListItemAttachmentInput.stub(_res);
}

class Input_UpdatePermissionsInput {
  factory Input_UpdatePermissionsInput({
    String? basemodule,
    String? id,
    bool? isActive,
    String? operationType,
    String? submodule,
    String? title,
    List<String>? updateIds,
  }) =>
      Input_UpdatePermissionsInput._({
        if (basemodule != null) r'basemodule': basemodule,
        if (id != null) r'id': id,
        if (isActive != null) r'isActive': isActive,
        if (operationType != null) r'operationType': operationType,
        if (submodule != null) r'submodule': submodule,
        if (title != null) r'title': title,
        if (updateIds != null) r'updateIds': updateIds,
      });

  Input_UpdatePermissionsInput._(this._$data);

  factory Input_UpdatePermissionsInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('basemodule')) {
      final l$basemodule = data['basemodule'];
      result$data['basemodule'] = (l$basemodule as String?);
    }
    if (data.containsKey('id')) {
      final l$id = data['id'];
      result$data['id'] = (l$id as String?);
    }
    if (data.containsKey('isActive')) {
      final l$isActive = data['isActive'];
      result$data['isActive'] = (l$isActive as bool?);
    }
    if (data.containsKey('operationType')) {
      final l$operationType = data['operationType'];
      result$data['operationType'] = (l$operationType as String?);
    }
    if (data.containsKey('submodule')) {
      final l$submodule = data['submodule'];
      result$data['submodule'] = (l$submodule as String?);
    }
    if (data.containsKey('title')) {
      final l$title = data['title'];
      result$data['title'] = (l$title as String?);
    }
    if (data.containsKey('updateIds')) {
      final l$updateIds = data['updateIds'];
      result$data['updateIds'] =
          (l$updateIds as List<dynamic>?)?.map((e) => (e as String)).toList();
    }
    return Input_UpdatePermissionsInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get basemodule => (_$data['basemodule'] as String?);

  String? get id => (_$data['id'] as String?);

  bool? get isActive => (_$data['isActive'] as bool?);

  String? get operationType => (_$data['operationType'] as String?);

  String? get submodule => (_$data['submodule'] as String?);

  String? get title => (_$data['title'] as String?);

  List<String>? get updateIds => (_$data['updateIds'] as List<String>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('basemodule')) {
      final l$basemodule = basemodule;
      result$data['basemodule'] = l$basemodule;
    }
    if (_$data.containsKey('id')) {
      final l$id = id;
      result$data['id'] = l$id;
    }
    if (_$data.containsKey('isActive')) {
      final l$isActive = isActive;
      result$data['isActive'] = l$isActive;
    }
    if (_$data.containsKey('operationType')) {
      final l$operationType = operationType;
      result$data['operationType'] = l$operationType;
    }
    if (_$data.containsKey('submodule')) {
      final l$submodule = submodule;
      result$data['submodule'] = l$submodule;
    }
    if (_$data.containsKey('title')) {
      final l$title = title;
      result$data['title'] = l$title;
    }
    if (_$data.containsKey('updateIds')) {
      final l$updateIds = updateIds;
      result$data['updateIds'] = l$updateIds?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith_Input_UpdatePermissionsInput<Input_UpdatePermissionsInput>
      get copyWith => CopyWith_Input_UpdatePermissionsInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_UpdatePermissionsInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$basemodule = basemodule;
    final lOther$basemodule = other.basemodule;
    if (_$data.containsKey('basemodule') !=
        other._$data.containsKey('basemodule')) {
      return false;
    }
    if (l$basemodule != lOther$basemodule) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (_$data.containsKey('id') != other._$data.containsKey('id')) {
      return false;
    }
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (_$data.containsKey('isActive') !=
        other._$data.containsKey('isActive')) {
      return false;
    }
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$operationType = operationType;
    final lOther$operationType = other.operationType;
    if (_$data.containsKey('operationType') !=
        other._$data.containsKey('operationType')) {
      return false;
    }
    if (l$operationType != lOther$operationType) {
      return false;
    }
    final l$submodule = submodule;
    final lOther$submodule = other.submodule;
    if (_$data.containsKey('submodule') !=
        other._$data.containsKey('submodule')) {
      return false;
    }
    if (l$submodule != lOther$submodule) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (_$data.containsKey('title') != other._$data.containsKey('title')) {
      return false;
    }
    if (l$title != lOther$title) {
      return false;
    }
    final l$updateIds = updateIds;
    final lOther$updateIds = other.updateIds;
    if (_$data.containsKey('updateIds') !=
        other._$data.containsKey('updateIds')) {
      return false;
    }
    if (l$updateIds != null && lOther$updateIds != null) {
      if (l$updateIds.length != lOther$updateIds.length) {
        return false;
      }
      for (int i = 0; i < l$updateIds.length; i++) {
        final l$updateIds$entry = l$updateIds[i];
        final lOther$updateIds$entry = lOther$updateIds[i];
        if (l$updateIds$entry != lOther$updateIds$entry) {
          return false;
        }
      }
    } else if (l$updateIds != lOther$updateIds) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$basemodule = basemodule;
    final l$id = id;
    final l$isActive = isActive;
    final l$operationType = operationType;
    final l$submodule = submodule;
    final l$title = title;
    final l$updateIds = updateIds;
    return Object.hashAll([
      _$data.containsKey('basemodule') ? l$basemodule : const {},
      _$data.containsKey('id') ? l$id : const {},
      _$data.containsKey('isActive') ? l$isActive : const {},
      _$data.containsKey('operationType') ? l$operationType : const {},
      _$data.containsKey('submodule') ? l$submodule : const {},
      _$data.containsKey('title') ? l$title : const {},
      _$data.containsKey('updateIds')
          ? l$updateIds == null
              ? null
              : Object.hashAll(l$updateIds.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith_Input_UpdatePermissionsInput<TRes> {
  factory CopyWith_Input_UpdatePermissionsInput(
    Input_UpdatePermissionsInput instance,
    TRes Function(Input_UpdatePermissionsInput) then,
  ) = _CopyWithImpl_Input_UpdatePermissionsInput;

  factory CopyWith_Input_UpdatePermissionsInput.stub(TRes res) =
      _CopyWithStubImpl_Input_UpdatePermissionsInput;

  TRes call({
    String? basemodule,
    String? id,
    bool? isActive,
    String? operationType,
    String? submodule,
    String? title,
    List<String>? updateIds,
  });
}

class _CopyWithImpl_Input_UpdatePermissionsInput<TRes>
    implements CopyWith_Input_UpdatePermissionsInput<TRes> {
  _CopyWithImpl_Input_UpdatePermissionsInput(
    this._instance,
    this._then,
  );

  final Input_UpdatePermissionsInput _instance;

  final TRes Function(Input_UpdatePermissionsInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? basemodule = _undefined,
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? operationType = _undefined,
    Object? submodule = _undefined,
    Object? title = _undefined,
    Object? updateIds = _undefined,
  }) =>
      _then(Input_UpdatePermissionsInput._({
        ..._instance._$data,
        if (basemodule != _undefined) 'basemodule': (basemodule as String?),
        if (id != _undefined) 'id': (id as String?),
        if (isActive != _undefined) 'isActive': (isActive as bool?),
        if (operationType != _undefined)
          'operationType': (operationType as String?),
        if (submodule != _undefined) 'submodule': (submodule as String?),
        if (title != _undefined) 'title': (title as String?),
        if (updateIds != _undefined) 'updateIds': (updateIds as List<String>?),
      }));
}

class _CopyWithStubImpl_Input_UpdatePermissionsInput<TRes>
    implements CopyWith_Input_UpdatePermissionsInput<TRes> {
  _CopyWithStubImpl_Input_UpdatePermissionsInput(this._res);

  TRes _res;

  call({
    String? basemodule,
    String? id,
    bool? isActive,
    String? operationType,
    String? submodule,
    String? title,
    List<String>? updateIds,
  }) =>
      _res;
}

class Input_UpdateRolesInput {
  factory Input_UpdateRolesInput({
    String? id,
    bool? isActive,
    List<double>? permissions,
    String? title,
    String? type,
    List<String>? updateIds,
  }) =>
      Input_UpdateRolesInput._({
        if (id != null) r'id': id,
        if (isActive != null) r'isActive': isActive,
        if (permissions != null) r'permissions': permissions,
        if (title != null) r'title': title,
        if (type != null) r'type': type,
        if (updateIds != null) r'updateIds': updateIds,
      });

  Input_UpdateRolesInput._(this._$data);

  factory Input_UpdateRolesInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('id')) {
      final l$id = data['id'];
      result$data['id'] = (l$id as String?);
    }
    if (data.containsKey('isActive')) {
      final l$isActive = data['isActive'];
      result$data['isActive'] = (l$isActive as bool?);
    }
    if (data.containsKey('permissions')) {
      final l$permissions = data['permissions'];
      result$data['permissions'] = (l$permissions as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList();
    }
    if (data.containsKey('title')) {
      final l$title = data['title'];
      result$data['title'] = (l$title as String?);
    }
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = (l$type as String?);
    }
    if (data.containsKey('updateIds')) {
      final l$updateIds = data['updateIds'];
      result$data['updateIds'] =
          (l$updateIds as List<dynamic>?)?.map((e) => (e as String)).toList();
    }
    return Input_UpdateRolesInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get id => (_$data['id'] as String?);

  bool? get isActive => (_$data['isActive'] as bool?);

  List<double>? get permissions => (_$data['permissions'] as List<double>?);

  String? get title => (_$data['title'] as String?);

  String? get type => (_$data['type'] as String?);

  List<String>? get updateIds => (_$data['updateIds'] as List<String>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('id')) {
      final l$id = id;
      result$data['id'] = l$id;
    }
    if (_$data.containsKey('isActive')) {
      final l$isActive = isActive;
      result$data['isActive'] = l$isActive;
    }
    if (_$data.containsKey('permissions')) {
      final l$permissions = permissions;
      result$data['permissions'] = l$permissions?.map((e) => e).toList();
    }
    if (_$data.containsKey('title')) {
      final l$title = title;
      result$data['title'] = l$title;
    }
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type;
    }
    if (_$data.containsKey('updateIds')) {
      final l$updateIds = updateIds;
      result$data['updateIds'] = l$updateIds?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith_Input_UpdateRolesInput<Input_UpdateRolesInput> get copyWith =>
      CopyWith_Input_UpdateRolesInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_UpdateRolesInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (_$data.containsKey('id') != other._$data.containsKey('id')) {
      return false;
    }
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (_$data.containsKey('isActive') !=
        other._$data.containsKey('isActive')) {
      return false;
    }
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$permissions = permissions;
    final lOther$permissions = other.permissions;
    if (_$data.containsKey('permissions') !=
        other._$data.containsKey('permissions')) {
      return false;
    }
    if (l$permissions != null && lOther$permissions != null) {
      if (l$permissions.length != lOther$permissions.length) {
        return false;
      }
      for (int i = 0; i < l$permissions.length; i++) {
        final l$permissions$entry = l$permissions[i];
        final lOther$permissions$entry = lOther$permissions[i];
        if (l$permissions$entry != lOther$permissions$entry) {
          return false;
        }
      }
    } else if (l$permissions != lOther$permissions) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (_$data.containsKey('title') != other._$data.containsKey('title')) {
      return false;
    }
    if (l$title != lOther$title) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != lOther$type) {
      return false;
    }
    final l$updateIds = updateIds;
    final lOther$updateIds = other.updateIds;
    if (_$data.containsKey('updateIds') !=
        other._$data.containsKey('updateIds')) {
      return false;
    }
    if (l$updateIds != null && lOther$updateIds != null) {
      if (l$updateIds.length != lOther$updateIds.length) {
        return false;
      }
      for (int i = 0; i < l$updateIds.length; i++) {
        final l$updateIds$entry = l$updateIds[i];
        final lOther$updateIds$entry = lOther$updateIds[i];
        if (l$updateIds$entry != lOther$updateIds$entry) {
          return false;
        }
      }
    } else if (l$updateIds != lOther$updateIds) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$isActive = isActive;
    final l$permissions = permissions;
    final l$title = title;
    final l$type = type;
    final l$updateIds = updateIds;
    return Object.hashAll([
      _$data.containsKey('id') ? l$id : const {},
      _$data.containsKey('isActive') ? l$isActive : const {},
      _$data.containsKey('permissions')
          ? l$permissions == null
              ? null
              : Object.hashAll(l$permissions.map((v) => v))
          : const {},
      _$data.containsKey('title') ? l$title : const {},
      _$data.containsKey('type') ? l$type : const {},
      _$data.containsKey('updateIds')
          ? l$updateIds == null
              ? null
              : Object.hashAll(l$updateIds.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith_Input_UpdateRolesInput<TRes> {
  factory CopyWith_Input_UpdateRolesInput(
    Input_UpdateRolesInput instance,
    TRes Function(Input_UpdateRolesInput) then,
  ) = _CopyWithImpl_Input_UpdateRolesInput;

  factory CopyWith_Input_UpdateRolesInput.stub(TRes res) =
      _CopyWithStubImpl_Input_UpdateRolesInput;

  TRes call({
    String? id,
    bool? isActive,
    List<double>? permissions,
    String? title,
    String? type,
    List<String>? updateIds,
  });
}

class _CopyWithImpl_Input_UpdateRolesInput<TRes>
    implements CopyWith_Input_UpdateRolesInput<TRes> {
  _CopyWithImpl_Input_UpdateRolesInput(
    this._instance,
    this._then,
  );

  final Input_UpdateRolesInput _instance;

  final TRes Function(Input_UpdateRolesInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? permissions = _undefined,
    Object? title = _undefined,
    Object? type = _undefined,
    Object? updateIds = _undefined,
  }) =>
      _then(Input_UpdateRolesInput._({
        ..._instance._$data,
        if (id != _undefined) 'id': (id as String?),
        if (isActive != _undefined) 'isActive': (isActive as bool?),
        if (permissions != _undefined)
          'permissions': (permissions as List<double>?),
        if (title != _undefined) 'title': (title as String?),
        if (type != _undefined) 'type': (type as String?),
        if (updateIds != _undefined) 'updateIds': (updateIds as List<String>?),
      }));
}

class _CopyWithStubImpl_Input_UpdateRolesInput<TRes>
    implements CopyWith_Input_UpdateRolesInput<TRes> {
  _CopyWithStubImpl_Input_UpdateRolesInput(this._res);

  TRes _res;

  call({
    String? id,
    bool? isActive,
    List<double>? permissions,
    String? title,
    String? type,
    List<String>? updateIds,
  }) =>
      _res;
}

class Input_UpdateUsersInput {
  factory Input_UpdateUsersInput({
    bool? askPasswordChange,
    String? email,
    String? firstname,
    String? id,
    bool? isActive,
    bool? isEmailActive,
    String? lastname,
    String? password,
    String? role,
    bool? twoStep,
    String? type,
    List<String>? updateIds,
  }) =>
      Input_UpdateUsersInput._({
        if (askPasswordChange != null) r'askPasswordChange': askPasswordChange,
        if (email != null) r'email': email,
        if (firstname != null) r'firstname': firstname,
        if (id != null) r'id': id,
        if (isActive != null) r'isActive': isActive,
        if (isEmailActive != null) r'isEmailActive': isEmailActive,
        if (lastname != null) r'lastname': lastname,
        if (password != null) r'password': password,
        if (role != null) r'role': role,
        if (twoStep != null) r'twoStep': twoStep,
        if (type != null) r'type': type,
        if (updateIds != null) r'updateIds': updateIds,
      });

  Input_UpdateUsersInput._(this._$data);

  factory Input_UpdateUsersInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('askPasswordChange')) {
      final l$askPasswordChange = data['askPasswordChange'];
      result$data['askPasswordChange'] = (l$askPasswordChange as bool?);
    }
    if (data.containsKey('email')) {
      final l$email = data['email'];
      result$data['email'] = (l$email as String?);
    }
    if (data.containsKey('firstname')) {
      final l$firstname = data['firstname'];
      result$data['firstname'] = (l$firstname as String?);
    }
    if (data.containsKey('id')) {
      final l$id = data['id'];
      result$data['id'] = (l$id as String?);
    }
    if (data.containsKey('isActive')) {
      final l$isActive = data['isActive'];
      result$data['isActive'] = (l$isActive as bool?);
    }
    if (data.containsKey('isEmailActive')) {
      final l$isEmailActive = data['isEmailActive'];
      result$data['isEmailActive'] = (l$isEmailActive as bool?);
    }
    if (data.containsKey('lastname')) {
      final l$lastname = data['lastname'];
      result$data['lastname'] = (l$lastname as String?);
    }
    if (data.containsKey('password')) {
      final l$password = data['password'];
      result$data['password'] = (l$password as String?);
    }
    if (data.containsKey('role')) {
      final l$role = data['role'];
      result$data['role'] = (l$role as String?);
    }
    if (data.containsKey('twoStep')) {
      final l$twoStep = data['twoStep'];
      result$data['twoStep'] = (l$twoStep as bool?);
    }
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = (l$type as String?);
    }
    if (data.containsKey('updateIds')) {
      final l$updateIds = data['updateIds'];
      result$data['updateIds'] =
          (l$updateIds as List<dynamic>?)?.map((e) => (e as String)).toList();
    }
    return Input_UpdateUsersInput._(result$data);
  }

  Map<String, dynamic> _$data;

  bool? get askPasswordChange => (_$data['askPasswordChange'] as bool?);

  String? get email => (_$data['email'] as String?);

  String? get firstname => (_$data['firstname'] as String?);

  String? get id => (_$data['id'] as String?);

  bool? get isActive => (_$data['isActive'] as bool?);

  bool? get isEmailActive => (_$data['isEmailActive'] as bool?);

  String? get lastname => (_$data['lastname'] as String?);

  String? get password => (_$data['password'] as String?);

  String? get role => (_$data['role'] as String?);

  bool? get twoStep => (_$data['twoStep'] as bool?);

  String? get type => (_$data['type'] as String?);

  List<String>? get updateIds => (_$data['updateIds'] as List<String>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('askPasswordChange')) {
      final l$askPasswordChange = askPasswordChange;
      result$data['askPasswordChange'] = l$askPasswordChange;
    }
    if (_$data.containsKey('email')) {
      final l$email = email;
      result$data['email'] = l$email;
    }
    if (_$data.containsKey('firstname')) {
      final l$firstname = firstname;
      result$data['firstname'] = l$firstname;
    }
    if (_$data.containsKey('id')) {
      final l$id = id;
      result$data['id'] = l$id;
    }
    if (_$data.containsKey('isActive')) {
      final l$isActive = isActive;
      result$data['isActive'] = l$isActive;
    }
    if (_$data.containsKey('isEmailActive')) {
      final l$isEmailActive = isEmailActive;
      result$data['isEmailActive'] = l$isEmailActive;
    }
    if (_$data.containsKey('lastname')) {
      final l$lastname = lastname;
      result$data['lastname'] = l$lastname;
    }
    if (_$data.containsKey('password')) {
      final l$password = password;
      result$data['password'] = l$password;
    }
    if (_$data.containsKey('role')) {
      final l$role = role;
      result$data['role'] = l$role;
    }
    if (_$data.containsKey('twoStep')) {
      final l$twoStep = twoStep;
      result$data['twoStep'] = l$twoStep;
    }
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type;
    }
    if (_$data.containsKey('updateIds')) {
      final l$updateIds = updateIds;
      result$data['updateIds'] = l$updateIds?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith_Input_UpdateUsersInput<Input_UpdateUsersInput> get copyWith =>
      CopyWith_Input_UpdateUsersInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_UpdateUsersInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$askPasswordChange = askPasswordChange;
    final lOther$askPasswordChange = other.askPasswordChange;
    if (_$data.containsKey('askPasswordChange') !=
        other._$data.containsKey('askPasswordChange')) {
      return false;
    }
    if (l$askPasswordChange != lOther$askPasswordChange) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (_$data.containsKey('email') != other._$data.containsKey('email')) {
      return false;
    }
    if (l$email != lOther$email) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (_$data.containsKey('firstname') !=
        other._$data.containsKey('firstname')) {
      return false;
    }
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (_$data.containsKey('id') != other._$data.containsKey('id')) {
      return false;
    }
    if (l$id != lOther$id) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (_$data.containsKey('isActive') !=
        other._$data.containsKey('isActive')) {
      return false;
    }
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$isEmailActive = isEmailActive;
    final lOther$isEmailActive = other.isEmailActive;
    if (_$data.containsKey('isEmailActive') !=
        other._$data.containsKey('isEmailActive')) {
      return false;
    }
    if (l$isEmailActive != lOther$isEmailActive) {
      return false;
    }
    final l$lastname = lastname;
    final lOther$lastname = other.lastname;
    if (_$data.containsKey('lastname') !=
        other._$data.containsKey('lastname')) {
      return false;
    }
    if (l$lastname != lOther$lastname) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (_$data.containsKey('password') !=
        other._$data.containsKey('password')) {
      return false;
    }
    if (l$password != lOther$password) {
      return false;
    }
    final l$role = role;
    final lOther$role = other.role;
    if (_$data.containsKey('role') != other._$data.containsKey('role')) {
      return false;
    }
    if (l$role != lOther$role) {
      return false;
    }
    final l$twoStep = twoStep;
    final lOther$twoStep = other.twoStep;
    if (_$data.containsKey('twoStep') != other._$data.containsKey('twoStep')) {
      return false;
    }
    if (l$twoStep != lOther$twoStep) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != lOther$type) {
      return false;
    }
    final l$updateIds = updateIds;
    final lOther$updateIds = other.updateIds;
    if (_$data.containsKey('updateIds') !=
        other._$data.containsKey('updateIds')) {
      return false;
    }
    if (l$updateIds != null && lOther$updateIds != null) {
      if (l$updateIds.length != lOther$updateIds.length) {
        return false;
      }
      for (int i = 0; i < l$updateIds.length; i++) {
        final l$updateIds$entry = l$updateIds[i];
        final lOther$updateIds$entry = lOther$updateIds[i];
        if (l$updateIds$entry != lOther$updateIds$entry) {
          return false;
        }
      }
    } else if (l$updateIds != lOther$updateIds) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$askPasswordChange = askPasswordChange;
    final l$email = email;
    final l$firstname = firstname;
    final l$id = id;
    final l$isActive = isActive;
    final l$isEmailActive = isEmailActive;
    final l$lastname = lastname;
    final l$password = password;
    final l$role = role;
    final l$twoStep = twoStep;
    final l$type = type;
    final l$updateIds = updateIds;
    return Object.hashAll([
      _$data.containsKey('askPasswordChange') ? l$askPasswordChange : const {},
      _$data.containsKey('email') ? l$email : const {},
      _$data.containsKey('firstname') ? l$firstname : const {},
      _$data.containsKey('id') ? l$id : const {},
      _$data.containsKey('isActive') ? l$isActive : const {},
      _$data.containsKey('isEmailActive') ? l$isEmailActive : const {},
      _$data.containsKey('lastname') ? l$lastname : const {},
      _$data.containsKey('password') ? l$password : const {},
      _$data.containsKey('role') ? l$role : const {},
      _$data.containsKey('twoStep') ? l$twoStep : const {},
      _$data.containsKey('type') ? l$type : const {},
      _$data.containsKey('updateIds')
          ? l$updateIds == null
              ? null
              : Object.hashAll(l$updateIds.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith_Input_UpdateUsersInput<TRes> {
  factory CopyWith_Input_UpdateUsersInput(
    Input_UpdateUsersInput instance,
    TRes Function(Input_UpdateUsersInput) then,
  ) = _CopyWithImpl_Input_UpdateUsersInput;

  factory CopyWith_Input_UpdateUsersInput.stub(TRes res) =
      _CopyWithStubImpl_Input_UpdateUsersInput;

  TRes call({
    bool? askPasswordChange,
    String? email,
    String? firstname,
    String? id,
    bool? isActive,
    bool? isEmailActive,
    String? lastname,
    String? password,
    String? role,
    bool? twoStep,
    String? type,
    List<String>? updateIds,
  });
}

class _CopyWithImpl_Input_UpdateUsersInput<TRes>
    implements CopyWith_Input_UpdateUsersInput<TRes> {
  _CopyWithImpl_Input_UpdateUsersInput(
    this._instance,
    this._then,
  );

  final Input_UpdateUsersInput _instance;

  final TRes Function(Input_UpdateUsersInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? askPasswordChange = _undefined,
    Object? email = _undefined,
    Object? firstname = _undefined,
    Object? id = _undefined,
    Object? isActive = _undefined,
    Object? isEmailActive = _undefined,
    Object? lastname = _undefined,
    Object? password = _undefined,
    Object? role = _undefined,
    Object? twoStep = _undefined,
    Object? type = _undefined,
    Object? updateIds = _undefined,
  }) =>
      _then(Input_UpdateUsersInput._({
        ..._instance._$data,
        if (askPasswordChange != _undefined)
          'askPasswordChange': (askPasswordChange as bool?),
        if (email != _undefined) 'email': (email as String?),
        if (firstname != _undefined) 'firstname': (firstname as String?),
        if (id != _undefined) 'id': (id as String?),
        if (isActive != _undefined) 'isActive': (isActive as bool?),
        if (isEmailActive != _undefined)
          'isEmailActive': (isEmailActive as bool?),
        if (lastname != _undefined) 'lastname': (lastname as String?),
        if (password != _undefined) 'password': (password as String?),
        if (role != _undefined) 'role': (role as String?),
        if (twoStep != _undefined) 'twoStep': (twoStep as bool?),
        if (type != _undefined) 'type': (type as String?),
        if (updateIds != _undefined) 'updateIds': (updateIds as List<String>?),
      }));
}

class _CopyWithStubImpl_Input_UpdateUsersInput<TRes>
    implements CopyWith_Input_UpdateUsersInput<TRes> {
  _CopyWithStubImpl_Input_UpdateUsersInput(this._res);

  TRes _res;

  call({
    bool? askPasswordChange,
    String? email,
    String? firstname,
    String? id,
    bool? isActive,
    bool? isEmailActive,
    String? lastname,
    String? password,
    String? role,
    bool? twoStep,
    String? type,
    List<String>? updateIds,
  }) =>
      _res;
}

class Input_Verify2faOtpInput {
  factory Input_Verify2faOtpInput({
    required String email,
    required String otp,
    required String recaptcha,
    required String tempToken,
  }) =>
      Input_Verify2faOtpInput._({
        r'email': email,
        r'otp': otp,
        r'recaptcha': recaptcha,
        r'tempToken': tempToken,
      });

  Input_Verify2faOtpInput._(this._$data);

  factory Input_Verify2faOtpInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$otp = data['otp'];
    result$data['otp'] = (l$otp as String);
    final l$recaptcha = data['recaptcha'];
    result$data['recaptcha'] = (l$recaptcha as String);
    final l$tempToken = data['tempToken'];
    result$data['tempToken'] = (l$tempToken as String);
    return Input_Verify2faOtpInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get otp => (_$data['otp'] as String);

  String get recaptcha => (_$data['recaptcha'] as String);

  String get tempToken => (_$data['tempToken'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$otp = otp;
    result$data['otp'] = l$otp;
    final l$recaptcha = recaptcha;
    result$data['recaptcha'] = l$recaptcha;
    final l$tempToken = tempToken;
    result$data['tempToken'] = l$tempToken;
    return result$data;
  }

  CopyWith_Input_Verify2faOtpInput<Input_Verify2faOtpInput> get copyWith =>
      CopyWith_Input_Verify2faOtpInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_Verify2faOtpInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$otp = otp;
    final lOther$otp = other.otp;
    if (l$otp != lOther$otp) {
      return false;
    }
    final l$recaptcha = recaptcha;
    final lOther$recaptcha = other.recaptcha;
    if (l$recaptcha != lOther$recaptcha) {
      return false;
    }
    final l$tempToken = tempToken;
    final lOther$tempToken = other.tempToken;
    if (l$tempToken != lOther$tempToken) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$otp = otp;
    final l$recaptcha = recaptcha;
    final l$tempToken = tempToken;
    return Object.hashAll([
      l$email,
      l$otp,
      l$recaptcha,
      l$tempToken,
    ]);
  }
}

abstract class CopyWith_Input_Verify2faOtpInput<TRes> {
  factory CopyWith_Input_Verify2faOtpInput(
    Input_Verify2faOtpInput instance,
    TRes Function(Input_Verify2faOtpInput) then,
  ) = _CopyWithImpl_Input_Verify2faOtpInput;

  factory CopyWith_Input_Verify2faOtpInput.stub(TRes res) =
      _CopyWithStubImpl_Input_Verify2faOtpInput;

  TRes call({
    String? email,
    String? otp,
    String? recaptcha,
    String? tempToken,
  });
}

class _CopyWithImpl_Input_Verify2faOtpInput<TRes>
    implements CopyWith_Input_Verify2faOtpInput<TRes> {
  _CopyWithImpl_Input_Verify2faOtpInput(
    this._instance,
    this._then,
  );

  final Input_Verify2faOtpInput _instance;

  final TRes Function(Input_Verify2faOtpInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? otp = _undefined,
    Object? recaptcha = _undefined,
    Object? tempToken = _undefined,
  }) =>
      _then(Input_Verify2faOtpInput._({
        ..._instance._$data,
        if (email != _undefined && email != null) 'email': (email as String),
        if (otp != _undefined && otp != null) 'otp': (otp as String),
        if (recaptcha != _undefined && recaptcha != null)
          'recaptcha': (recaptcha as String),
        if (tempToken != _undefined && tempToken != null)
          'tempToken': (tempToken as String),
      }));
}

class _CopyWithStubImpl_Input_Verify2faOtpInput<TRes>
    implements CopyWith_Input_Verify2faOtpInput<TRes> {
  _CopyWithStubImpl_Input_Verify2faOtpInput(this._res);

  TRes _res;

  call({
    String? email,
    String? otp,
    String? recaptcha,
    String? tempToken,
  }) =>
      _res;
}

class Input_VerifyOtpInput {
  factory Input_VerifyOtpInput({
    required String email,
    required String otp,
    required String recaptcha,
  }) =>
      Input_VerifyOtpInput._({
        r'email': email,
        r'otp': otp,
        r'recaptcha': recaptcha,
      });

  Input_VerifyOtpInput._(this._$data);

  factory Input_VerifyOtpInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$otp = data['otp'];
    result$data['otp'] = (l$otp as String);
    final l$recaptcha = data['recaptcha'];
    result$data['recaptcha'] = (l$recaptcha as String);
    return Input_VerifyOtpInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get otp => (_$data['otp'] as String);

  String get recaptcha => (_$data['recaptcha'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$otp = otp;
    result$data['otp'] = l$otp;
    final l$recaptcha = recaptcha;
    result$data['recaptcha'] = l$recaptcha;
    return result$data;
  }

  CopyWith_Input_VerifyOtpInput<Input_VerifyOtpInput> get copyWith =>
      CopyWith_Input_VerifyOtpInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_VerifyOtpInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$otp = otp;
    final lOther$otp = other.otp;
    if (l$otp != lOther$otp) {
      return false;
    }
    final l$recaptcha = recaptcha;
    final lOther$recaptcha = other.recaptcha;
    if (l$recaptcha != lOther$recaptcha) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$otp = otp;
    final l$recaptcha = recaptcha;
    return Object.hashAll([
      l$email,
      l$otp,
      l$recaptcha,
    ]);
  }
}

abstract class CopyWith_Input_VerifyOtpInput<TRes> {
  factory CopyWith_Input_VerifyOtpInput(
    Input_VerifyOtpInput instance,
    TRes Function(Input_VerifyOtpInput) then,
  ) = _CopyWithImpl_Input_VerifyOtpInput;

  factory CopyWith_Input_VerifyOtpInput.stub(TRes res) =
      _CopyWithStubImpl_Input_VerifyOtpInput;

  TRes call({
    String? email,
    String? otp,
    String? recaptcha,
  });
}

class _CopyWithImpl_Input_VerifyOtpInput<TRes>
    implements CopyWith_Input_VerifyOtpInput<TRes> {
  _CopyWithImpl_Input_VerifyOtpInput(
    this._instance,
    this._then,
  );

  final Input_VerifyOtpInput _instance;

  final TRes Function(Input_VerifyOtpInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? otp = _undefined,
    Object? recaptcha = _undefined,
  }) =>
      _then(Input_VerifyOtpInput._({
        ..._instance._$data,
        if (email != _undefined && email != null) 'email': (email as String),
        if (otp != _undefined && otp != null) 'otp': (otp as String),
        if (recaptcha != _undefined && recaptcha != null)
          'recaptcha': (recaptcha as String),
      }));
}

class _CopyWithStubImpl_Input_VerifyOtpInput<TRes>
    implements CopyWith_Input_VerifyOtpInput<TRes> {
  _CopyWithStubImpl_Input_VerifyOtpInput(this._res);

  TRes _res;

  call({
    String? email,
    String? otp,
    String? recaptcha,
  }) =>
      _res;
}

class Input_VerifyTwoStepDto {
  factory Input_VerifyTwoStepDto({
    required String email,
    required String otp,
    String? tempToken,
  }) =>
      Input_VerifyTwoStepDto._({
        r'email': email,
        r'otp': otp,
        if (tempToken != null) r'tempToken': tempToken,
      });

  Input_VerifyTwoStepDto._(this._$data);

  factory Input_VerifyTwoStepDto.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$otp = data['otp'];
    result$data['otp'] = (l$otp as String);
    if (data.containsKey('tempToken')) {
      final l$tempToken = data['tempToken'];
      result$data['tempToken'] = (l$tempToken as String?);
    }
    return Input_VerifyTwoStepDto._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get otp => (_$data['otp'] as String);

  String? get tempToken => (_$data['tempToken'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$otp = otp;
    result$data['otp'] = l$otp;
    if (_$data.containsKey('tempToken')) {
      final l$tempToken = tempToken;
      result$data['tempToken'] = l$tempToken;
    }
    return result$data;
  }

  CopyWith_Input_VerifyTwoStepDto<Input_VerifyTwoStepDto> get copyWith =>
      CopyWith_Input_VerifyTwoStepDto(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_VerifyTwoStepDto || runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$otp = otp;
    final lOther$otp = other.otp;
    if (l$otp != lOther$otp) {
      return false;
    }
    final l$tempToken = tempToken;
    final lOther$tempToken = other.tempToken;
    if (_$data.containsKey('tempToken') !=
        other._$data.containsKey('tempToken')) {
      return false;
    }
    if (l$tempToken != lOther$tempToken) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$otp = otp;
    final l$tempToken = tempToken;
    return Object.hashAll([
      l$email,
      l$otp,
      _$data.containsKey('tempToken') ? l$tempToken : const {},
    ]);
  }
}

abstract class CopyWith_Input_VerifyTwoStepDto<TRes> {
  factory CopyWith_Input_VerifyTwoStepDto(
    Input_VerifyTwoStepDto instance,
    TRes Function(Input_VerifyTwoStepDto) then,
  ) = _CopyWithImpl_Input_VerifyTwoStepDto;

  factory CopyWith_Input_VerifyTwoStepDto.stub(TRes res) =
      _CopyWithStubImpl_Input_VerifyTwoStepDto;

  TRes call({
    String? email,
    String? otp,
    String? tempToken,
  });
}

class _CopyWithImpl_Input_VerifyTwoStepDto<TRes>
    implements CopyWith_Input_VerifyTwoStepDto<TRes> {
  _CopyWithImpl_Input_VerifyTwoStepDto(
    this._instance,
    this._then,
  );

  final Input_VerifyTwoStepDto _instance;

  final TRes Function(Input_VerifyTwoStepDto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? otp = _undefined,
    Object? tempToken = _undefined,
  }) =>
      _then(Input_VerifyTwoStepDto._({
        ..._instance._$data,
        if (email != _undefined && email != null) 'email': (email as String),
        if (otp != _undefined && otp != null) 'otp': (otp as String),
        if (tempToken != _undefined) 'tempToken': (tempToken as String?),
      }));
}

class _CopyWithStubImpl_Input_VerifyTwoStepDto<TRes>
    implements CopyWith_Input_VerifyTwoStepDto<TRes> {
  _CopyWithStubImpl_Input_VerifyTwoStepDto(this._res);

  TRes _res;

  call({
    String? email,
    String? otp,
    String? tempToken,
  }) =>
      _res;
}

class Input_updateProfileDto {
  factory Input_updateProfileDto({
    String? about,
    String? address,
    bool? askPasswordChange,
    String? avatar,
    String? firstname,
    String? lastname,
    String? phone,
    String? title,
    bool? twoStep,
  }) =>
      Input_updateProfileDto._({
        if (about != null) r'about': about,
        if (address != null) r'address': address,
        if (askPasswordChange != null) r'askPasswordChange': askPasswordChange,
        if (avatar != null) r'avatar': avatar,
        if (firstname != null) r'firstname': firstname,
        if (lastname != null) r'lastname': lastname,
        if (phone != null) r'phone': phone,
        if (title != null) r'title': title,
        if (twoStep != null) r'twoStep': twoStep,
      });

  Input_updateProfileDto._(this._$data);

  factory Input_updateProfileDto.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('about')) {
      final l$about = data['about'];
      result$data['about'] = (l$about as String?);
    }
    if (data.containsKey('address')) {
      final l$address = data['address'];
      result$data['address'] = (l$address as String?);
    }
    if (data.containsKey('askPasswordChange')) {
      final l$askPasswordChange = data['askPasswordChange'];
      result$data['askPasswordChange'] = (l$askPasswordChange as bool?);
    }
    if (data.containsKey('avatar')) {
      final l$avatar = data['avatar'];
      result$data['avatar'] = (l$avatar as String?);
    }
    if (data.containsKey('firstname')) {
      final l$firstname = data['firstname'];
      result$data['firstname'] = (l$firstname as String?);
    }
    if (data.containsKey('lastname')) {
      final l$lastname = data['lastname'];
      result$data['lastname'] = (l$lastname as String?);
    }
    if (data.containsKey('phone')) {
      final l$phone = data['phone'];
      result$data['phone'] = (l$phone as String?);
    }
    if (data.containsKey('title')) {
      final l$title = data['title'];
      result$data['title'] = (l$title as String?);
    }
    if (data.containsKey('twoStep')) {
      final l$twoStep = data['twoStep'];
      result$data['twoStep'] = (l$twoStep as bool?);
    }
    return Input_updateProfileDto._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get about => (_$data['about'] as String?);

  String? get address => (_$data['address'] as String?);

  bool? get askPasswordChange => (_$data['askPasswordChange'] as bool?);

  String? get avatar => (_$data['avatar'] as String?);

  String? get firstname => (_$data['firstname'] as String?);

  String? get lastname => (_$data['lastname'] as String?);

  String? get phone => (_$data['phone'] as String?);

  String? get title => (_$data['title'] as String?);

  bool? get twoStep => (_$data['twoStep'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('about')) {
      final l$about = about;
      result$data['about'] = l$about;
    }
    if (_$data.containsKey('address')) {
      final l$address = address;
      result$data['address'] = l$address;
    }
    if (_$data.containsKey('askPasswordChange')) {
      final l$askPasswordChange = askPasswordChange;
      result$data['askPasswordChange'] = l$askPasswordChange;
    }
    if (_$data.containsKey('avatar')) {
      final l$avatar = avatar;
      result$data['avatar'] = l$avatar;
    }
    if (_$data.containsKey('firstname')) {
      final l$firstname = firstname;
      result$data['firstname'] = l$firstname;
    }
    if (_$data.containsKey('lastname')) {
      final l$lastname = lastname;
      result$data['lastname'] = l$lastname;
    }
    if (_$data.containsKey('phone')) {
      final l$phone = phone;
      result$data['phone'] = l$phone;
    }
    if (_$data.containsKey('title')) {
      final l$title = title;
      result$data['title'] = l$title;
    }
    if (_$data.containsKey('twoStep')) {
      final l$twoStep = twoStep;
      result$data['twoStep'] = l$twoStep;
    }
    return result$data;
  }

  CopyWith_Input_updateProfileDto<Input_updateProfileDto> get copyWith =>
      CopyWith_Input_updateProfileDto(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_updateProfileDto || runtimeType != other.runtimeType) {
      return false;
    }
    final l$about = about;
    final lOther$about = other.about;
    if (_$data.containsKey('about') != other._$data.containsKey('about')) {
      return false;
    }
    if (l$about != lOther$about) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (_$data.containsKey('address') != other._$data.containsKey('address')) {
      return false;
    }
    if (l$address != lOther$address) {
      return false;
    }
    final l$askPasswordChange = askPasswordChange;
    final lOther$askPasswordChange = other.askPasswordChange;
    if (_$data.containsKey('askPasswordChange') !=
        other._$data.containsKey('askPasswordChange')) {
      return false;
    }
    if (l$askPasswordChange != lOther$askPasswordChange) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (_$data.containsKey('avatar') != other._$data.containsKey('avatar')) {
      return false;
    }
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (_$data.containsKey('firstname') !=
        other._$data.containsKey('firstname')) {
      return false;
    }
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$lastname = lastname;
    final lOther$lastname = other.lastname;
    if (_$data.containsKey('lastname') !=
        other._$data.containsKey('lastname')) {
      return false;
    }
    if (l$lastname != lOther$lastname) {
      return false;
    }
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (_$data.containsKey('phone') != other._$data.containsKey('phone')) {
      return false;
    }
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (_$data.containsKey('title') != other._$data.containsKey('title')) {
      return false;
    }
    if (l$title != lOther$title) {
      return false;
    }
    final l$twoStep = twoStep;
    final lOther$twoStep = other.twoStep;
    if (_$data.containsKey('twoStep') != other._$data.containsKey('twoStep')) {
      return false;
    }
    if (l$twoStep != lOther$twoStep) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$about = about;
    final l$address = address;
    final l$askPasswordChange = askPasswordChange;
    final l$avatar = avatar;
    final l$firstname = firstname;
    final l$lastname = lastname;
    final l$phone = phone;
    final l$title = title;
    final l$twoStep = twoStep;
    return Object.hashAll([
      _$data.containsKey('about') ? l$about : const {},
      _$data.containsKey('address') ? l$address : const {},
      _$data.containsKey('askPasswordChange') ? l$askPasswordChange : const {},
      _$data.containsKey('avatar') ? l$avatar : const {},
      _$data.containsKey('firstname') ? l$firstname : const {},
      _$data.containsKey('lastname') ? l$lastname : const {},
      _$data.containsKey('phone') ? l$phone : const {},
      _$data.containsKey('title') ? l$title : const {},
      _$data.containsKey('twoStep') ? l$twoStep : const {},
    ]);
  }
}

abstract class CopyWith_Input_updateProfileDto<TRes> {
  factory CopyWith_Input_updateProfileDto(
    Input_updateProfileDto instance,
    TRes Function(Input_updateProfileDto) then,
  ) = _CopyWithImpl_Input_updateProfileDto;

  factory CopyWith_Input_updateProfileDto.stub(TRes res) =
      _CopyWithStubImpl_Input_updateProfileDto;

  TRes call({
    String? about,
    String? address,
    bool? askPasswordChange,
    String? avatar,
    String? firstname,
    String? lastname,
    String? phone,
    String? title,
    bool? twoStep,
  });
}

class _CopyWithImpl_Input_updateProfileDto<TRes>
    implements CopyWith_Input_updateProfileDto<TRes> {
  _CopyWithImpl_Input_updateProfileDto(
    this._instance,
    this._then,
  );

  final Input_updateProfileDto _instance;

  final TRes Function(Input_updateProfileDto) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? about = _undefined,
    Object? address = _undefined,
    Object? askPasswordChange = _undefined,
    Object? avatar = _undefined,
    Object? firstname = _undefined,
    Object? lastname = _undefined,
    Object? phone = _undefined,
    Object? title = _undefined,
    Object? twoStep = _undefined,
  }) =>
      _then(Input_updateProfileDto._({
        ..._instance._$data,
        if (about != _undefined) 'about': (about as String?),
        if (address != _undefined) 'address': (address as String?),
        if (askPasswordChange != _undefined)
          'askPasswordChange': (askPasswordChange as bool?),
        if (avatar != _undefined) 'avatar': (avatar as String?),
        if (firstname != _undefined) 'firstname': (firstname as String?),
        if (lastname != _undefined) 'lastname': (lastname as String?),
        if (phone != _undefined) 'phone': (phone as String?),
        if (title != _undefined) 'title': (title as String?),
        if (twoStep != _undefined) 'twoStep': (twoStep as bool?),
      }));
}

class _CopyWithStubImpl_Input_updateProfileDto<TRes>
    implements CopyWith_Input_updateProfileDto<TRes> {
  _CopyWithStubImpl_Input_updateProfileDto(this._res);

  TRes _res;

  call({
    String? about,
    String? address,
    bool? askPasswordChange,
    String? avatar,
    String? firstname,
    String? lastname,
    String? phone,
    String? title,
    bool? twoStep,
  }) =>
      _res;
}

class Input_updateProfileInput {
  factory Input_updateProfileInput({
    String? avatar,
    String? firstname,
    String? lastname,
    String? phone,
  }) =>
      Input_updateProfileInput._({
        if (avatar != null) r'avatar': avatar,
        if (firstname != null) r'firstname': firstname,
        if (lastname != null) r'lastname': lastname,
        if (phone != null) r'phone': phone,
      });

  Input_updateProfileInput._(this._$data);

  factory Input_updateProfileInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('avatar')) {
      final l$avatar = data['avatar'];
      result$data['avatar'] = (l$avatar as String?);
    }
    if (data.containsKey('firstname')) {
      final l$firstname = data['firstname'];
      result$data['firstname'] = (l$firstname as String?);
    }
    if (data.containsKey('lastname')) {
      final l$lastname = data['lastname'];
      result$data['lastname'] = (l$lastname as String?);
    }
    if (data.containsKey('phone')) {
      final l$phone = data['phone'];
      result$data['phone'] = (l$phone as String?);
    }
    return Input_updateProfileInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get avatar => (_$data['avatar'] as String?);

  String? get firstname => (_$data['firstname'] as String?);

  String? get lastname => (_$data['lastname'] as String?);

  String? get phone => (_$data['phone'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('avatar')) {
      final l$avatar = avatar;
      result$data['avatar'] = l$avatar;
    }
    if (_$data.containsKey('firstname')) {
      final l$firstname = firstname;
      result$data['firstname'] = l$firstname;
    }
    if (_$data.containsKey('lastname')) {
      final l$lastname = lastname;
      result$data['lastname'] = l$lastname;
    }
    if (_$data.containsKey('phone')) {
      final l$phone = phone;
      result$data['phone'] = l$phone;
    }
    return result$data;
  }

  CopyWith_Input_updateProfileInput<Input_updateProfileInput> get copyWith =>
      CopyWith_Input_updateProfileInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input_updateProfileInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$avatar = avatar;
    final lOther$avatar = other.avatar;
    if (_$data.containsKey('avatar') != other._$data.containsKey('avatar')) {
      return false;
    }
    if (l$avatar != lOther$avatar) {
      return false;
    }
    final l$firstname = firstname;
    final lOther$firstname = other.firstname;
    if (_$data.containsKey('firstname') !=
        other._$data.containsKey('firstname')) {
      return false;
    }
    if (l$firstname != lOther$firstname) {
      return false;
    }
    final l$lastname = lastname;
    final lOther$lastname = other.lastname;
    if (_$data.containsKey('lastname') !=
        other._$data.containsKey('lastname')) {
      return false;
    }
    if (l$lastname != lOther$lastname) {
      return false;
    }
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (_$data.containsKey('phone') != other._$data.containsKey('phone')) {
      return false;
    }
    if (l$phone != lOther$phone) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$avatar = avatar;
    final l$firstname = firstname;
    final l$lastname = lastname;
    final l$phone = phone;
    return Object.hashAll([
      _$data.containsKey('avatar') ? l$avatar : const {},
      _$data.containsKey('firstname') ? l$firstname : const {},
      _$data.containsKey('lastname') ? l$lastname : const {},
      _$data.containsKey('phone') ? l$phone : const {},
    ]);
  }
}

abstract class CopyWith_Input_updateProfileInput<TRes> {
  factory CopyWith_Input_updateProfileInput(
    Input_updateProfileInput instance,
    TRes Function(Input_updateProfileInput) then,
  ) = _CopyWithImpl_Input_updateProfileInput;

  factory CopyWith_Input_updateProfileInput.stub(TRes res) =
      _CopyWithStubImpl_Input_updateProfileInput;

  TRes call({
    String? avatar,
    String? firstname,
    String? lastname,
    String? phone,
  });
}

class _CopyWithImpl_Input_updateProfileInput<TRes>
    implements CopyWith_Input_updateProfileInput<TRes> {
  _CopyWithImpl_Input_updateProfileInput(
    this._instance,
    this._then,
  );

  final Input_updateProfileInput _instance;

  final TRes Function(Input_updateProfileInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? avatar = _undefined,
    Object? firstname = _undefined,
    Object? lastname = _undefined,
    Object? phone = _undefined,
  }) =>
      _then(Input_updateProfileInput._({
        ..._instance._$data,
        if (avatar != _undefined) 'avatar': (avatar as String?),
        if (firstname != _undefined) 'firstname': (firstname as String?),
        if (lastname != _undefined) 'lastname': (lastname as String?),
        if (phone != _undefined) 'phone': (phone as String?),
      }));
}

class _CopyWithStubImpl_Input_updateProfileInput<TRes>
    implements CopyWith_Input_updateProfileInput<TRes> {
  _CopyWithStubImpl_Input_updateProfileInput(this._res);

  TRes _res;

  call({
    String? avatar,
    String? firstname,
    String? lastname,
    String? phone,
  }) =>
      _res;
}

enum Enum_QuantityType {
  Adet,
  Gram,
  Kilogram,
  Litre,
  Paket,
  $unknown;

  factory Enum_QuantityType.fromJson(String value) =>
      fromJson_Enum_QuantityType(value);

  String toJson() => toJson_Enum_QuantityType(this);
}

String toJson_Enum_QuantityType(Enum_QuantityType e) {
  switch (e) {
    case Enum_QuantityType.Adet:
      return r'Adet';
    case Enum_QuantityType.Gram:
      return r'Gram';
    case Enum_QuantityType.Kilogram:
      return r'Kilogram';
    case Enum_QuantityType.Litre:
      return r'Litre';
    case Enum_QuantityType.Paket:
      return r'Paket';
    case Enum_QuantityType.$unknown:
      return r'$unknown';
  }
}

Enum_QuantityType fromJson_Enum_QuantityType(String value) {
  switch (value) {
    case r'Adet':
      return Enum_QuantityType.Adet;
    case r'Gram':
      return Enum_QuantityType.Gram;
    case r'Kilogram':
      return Enum_QuantityType.Kilogram;
    case r'Litre':
      return Enum_QuantityType.Litre;
    case r'Paket':
      return Enum_QuantityType.Paket;
    default:
      return Enum_QuantityType.$unknown;
  }
}

enum Enum___TypeKind {
  SCALAR,
  OBJECT,
  INTERFACE,
  UNION,
  ENUM,
  INPUT_OBJECT,
  LIST,
  NON_NULL,
  $unknown;

  factory Enum___TypeKind.fromJson(String value) =>
      fromJson_Enum___TypeKind(value);

  String toJson() => toJson_Enum___TypeKind(this);
}

String toJson_Enum___TypeKind(Enum___TypeKind e) {
  switch (e) {
    case Enum___TypeKind.SCALAR:
      return r'SCALAR';
    case Enum___TypeKind.OBJECT:
      return r'OBJECT';
    case Enum___TypeKind.INTERFACE:
      return r'INTERFACE';
    case Enum___TypeKind.UNION:
      return r'UNION';
    case Enum___TypeKind.ENUM:
      return r'ENUM';
    case Enum___TypeKind.INPUT_OBJECT:
      return r'INPUT_OBJECT';
    case Enum___TypeKind.LIST:
      return r'LIST';
    case Enum___TypeKind.NON_NULL:
      return r'NON_NULL';
    case Enum___TypeKind.$unknown:
      return r'$unknown';
  }
}

Enum___TypeKind fromJson_Enum___TypeKind(String value) {
  switch (value) {
    case r'SCALAR':
      return Enum___TypeKind.SCALAR;
    case r'OBJECT':
      return Enum___TypeKind.OBJECT;
    case r'INTERFACE':
      return Enum___TypeKind.INTERFACE;
    case r'UNION':
      return Enum___TypeKind.UNION;
    case r'ENUM':
      return Enum___TypeKind.ENUM;
    case r'INPUT_OBJECT':
      return Enum___TypeKind.INPUT_OBJECT;
    case r'LIST':
      return Enum___TypeKind.LIST;
    case r'NON_NULL':
      return Enum___TypeKind.NON_NULL;
    default:
      return Enum___TypeKind.$unknown;
  }
}

enum Enum___DirectiveLocation {
  QUERY,
  MUTATION,
  SUBSCRIPTION,
  FIELD,
  FRAGMENT_DEFINITION,
  FRAGMENT_SPREAD,
  INLINE_FRAGMENT,
  VARIABLE_DEFINITION,
  SCHEMA,
  SCALAR,
  OBJECT,
  FIELD_DEFINITION,
  ARGUMENT_DEFINITION,
  INTERFACE,
  UNION,
  ENUM,
  ENUM_VALUE,
  INPUT_OBJECT,
  INPUT_FIELD_DEFINITION,
  $unknown;

  factory Enum___DirectiveLocation.fromJson(String value) =>
      fromJson_Enum___DirectiveLocation(value);

  String toJson() => toJson_Enum___DirectiveLocation(this);
}

String toJson_Enum___DirectiveLocation(Enum___DirectiveLocation e) {
  switch (e) {
    case Enum___DirectiveLocation.QUERY:
      return r'QUERY';
    case Enum___DirectiveLocation.MUTATION:
      return r'MUTATION';
    case Enum___DirectiveLocation.SUBSCRIPTION:
      return r'SUBSCRIPTION';
    case Enum___DirectiveLocation.FIELD:
      return r'FIELD';
    case Enum___DirectiveLocation.FRAGMENT_DEFINITION:
      return r'FRAGMENT_DEFINITION';
    case Enum___DirectiveLocation.FRAGMENT_SPREAD:
      return r'FRAGMENT_SPREAD';
    case Enum___DirectiveLocation.INLINE_FRAGMENT:
      return r'INLINE_FRAGMENT';
    case Enum___DirectiveLocation.VARIABLE_DEFINITION:
      return r'VARIABLE_DEFINITION';
    case Enum___DirectiveLocation.SCHEMA:
      return r'SCHEMA';
    case Enum___DirectiveLocation.SCALAR:
      return r'SCALAR';
    case Enum___DirectiveLocation.OBJECT:
      return r'OBJECT';
    case Enum___DirectiveLocation.FIELD_DEFINITION:
      return r'FIELD_DEFINITION';
    case Enum___DirectiveLocation.ARGUMENT_DEFINITION:
      return r'ARGUMENT_DEFINITION';
    case Enum___DirectiveLocation.INTERFACE:
      return r'INTERFACE';
    case Enum___DirectiveLocation.UNION:
      return r'UNION';
    case Enum___DirectiveLocation.ENUM:
      return r'ENUM';
    case Enum___DirectiveLocation.ENUM_VALUE:
      return r'ENUM_VALUE';
    case Enum___DirectiveLocation.INPUT_OBJECT:
      return r'INPUT_OBJECT';
    case Enum___DirectiveLocation.INPUT_FIELD_DEFINITION:
      return r'INPUT_FIELD_DEFINITION';
    case Enum___DirectiveLocation.$unknown:
      return r'$unknown';
  }
}

Enum___DirectiveLocation fromJson_Enum___DirectiveLocation(String value) {
  switch (value) {
    case r'QUERY':
      return Enum___DirectiveLocation.QUERY;
    case r'MUTATION':
      return Enum___DirectiveLocation.MUTATION;
    case r'SUBSCRIPTION':
      return Enum___DirectiveLocation.SUBSCRIPTION;
    case r'FIELD':
      return Enum___DirectiveLocation.FIELD;
    case r'FRAGMENT_DEFINITION':
      return Enum___DirectiveLocation.FRAGMENT_DEFINITION;
    case r'FRAGMENT_SPREAD':
      return Enum___DirectiveLocation.FRAGMENT_SPREAD;
    case r'INLINE_FRAGMENT':
      return Enum___DirectiveLocation.INLINE_FRAGMENT;
    case r'VARIABLE_DEFINITION':
      return Enum___DirectiveLocation.VARIABLE_DEFINITION;
    case r'SCHEMA':
      return Enum___DirectiveLocation.SCHEMA;
    case r'SCALAR':
      return Enum___DirectiveLocation.SCALAR;
    case r'OBJECT':
      return Enum___DirectiveLocation.OBJECT;
    case r'FIELD_DEFINITION':
      return Enum___DirectiveLocation.FIELD_DEFINITION;
    case r'ARGUMENT_DEFINITION':
      return Enum___DirectiveLocation.ARGUMENT_DEFINITION;
    case r'INTERFACE':
      return Enum___DirectiveLocation.INTERFACE;
    case r'UNION':
      return Enum___DirectiveLocation.UNION;
    case r'ENUM':
      return Enum___DirectiveLocation.ENUM;
    case r'ENUM_VALUE':
      return Enum___DirectiveLocation.ENUM_VALUE;
    case r'INPUT_OBJECT':
      return Enum___DirectiveLocation.INPUT_OBJECT;
    case r'INPUT_FIELD_DEFINITION':
      return Enum___DirectiveLocation.INPUT_FIELD_DEFINITION;
    default:
      return Enum___DirectiveLocation.$unknown;
  }
}

const possibleTypesMap = <String, Set<String>>{};
