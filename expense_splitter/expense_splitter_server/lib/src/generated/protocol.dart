/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:expense_splitter_server/src/generated/expense_group.dart'
    as _ij2ykiwr;
import 'package:expense_splitter_server/src/generated/expense_with_shares.dart'
    as _ic4tvh2i;
import 'package:expense_splitter_server/src/generated/group_member.dart'
    as _i88iaez4;
import 'package:expense_splitter_server/src/generated/settlement.dart'
    as _i5zzhfy9;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'expense.dart' as _i46d3r1q;
import 'expense_group.dart' as _iwoqnsru;
import 'expense_share.dart' as _i6lv7tbp;
import 'expense_with_shares.dart' as _iwhl9f1b;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'group_balances_summary.dart' as _ifoquy04;
import 'group_member.dart' as _igiek2ee;
import 'member_balance.dart' as _iqlvsnfo;
import 'settlement.dart' as _isjiyiwy;
import 'simplified_transfer.dart' as _iv90v3e0;
import 'user_profile.dart' as _ir2mn8w1;
export 'expense.dart';
export 'expense_group.dart';
export 'expense_share.dart';
export 'expense_with_shares.dart';
export 'greetings/greeting.dart';
export 'group_balances_summary.dart';
export 'group_member.dart';
export 'member_balance.dart';
export 'settlement.dart';
export 'simplified_transfer.dart';
export 'user_profile.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i46d3r1q.Expense>,
          _is.getType<_iwoqnsru.ExpenseGroup>,
          _is.getType<_i6lv7tbp.ExpenseShare>,
          _is.getType<_iwhl9f1b.ExpenseWithShares>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ifoquy04.GroupBalancesSummary>,
          _is.getType<_igiek2ee.GroupMember>,
          _is.getType<_iqlvsnfo.MemberBalance>,
          _is.getType<_isjiyiwy.Settlement>,
          _is.getType<_iv90v3e0.SimplifiedTransfer>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_i46d3r1q.Expense?>,
          _is.getType<_iwoqnsru.ExpenseGroup?>,
          _is.getType<_i6lv7tbp.ExpenseShare?>,
          _is.getType<_iwhl9f1b.ExpenseWithShares?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ifoquy04.GroupBalancesSummary?>,
          _is.getType<_igiek2ee.GroupMember?>,
          _is.getType<_iqlvsnfo.MemberBalance?>,
          _is.getType<_isjiyiwy.Settlement?>,
          _is.getType<_iv90v3e0.SimplifiedTransfer?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<List<_i6lv7tbp.ExpenseShare>>,
          _is.getType<List<_iqlvsnfo.MemberBalance>>,
          _is.getType<List<_iv90v3e0.SimplifiedTransfer>>,
          _is.getType<List<String>>,
          _is.getType<Map<String, int>>,
          _is.getType<Map<String, int>?>,
          _is.getType<List<_ic4tvh2i.ExpenseWithShares>>,
          _is.getType<List<_i5zzhfy9.Settlement>>,
          _is.getType<List<_ij2ykiwr.ExpenseGroup>>,
          _is.getType<List<_i88iaez4.GroupMember>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Expense',
          'ExpenseGroup',
          'ExpenseShare',
          'ExpenseWithShares',
          'Greeting',
          'GroupBalancesSummary',
          'GroupMember',
          'MemberBalance',
          'Settlement',
          'SimplifiedTransfer',
          'UserProfile',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'expense',
      dartName: 'Expense',
      schema: 'public',
      module: 'expense_splitter',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'groupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'payerId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'amountCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'splitType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'expense_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'groupId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'expense_group',
      dartName: 'ExpenseGroup',
      schema: 'public',
      module: 'expense_splitter',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inviteCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdByUserId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'expense_group_invite_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inviteCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'expense_share',
      dartName: 'ExpenseShare',
      schema: 'public',
      module: 'expense_splitter',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'expenseId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'shareCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'expense_share_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expenseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'group_member',
      dartName: 'GroupMember',
      schema: 'public',
      module: 'expense_splitter',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'groupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'group_member_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'groupId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'group_member_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'settlement',
      dartName: 'Settlement',
      schema: 'public',
      module: 'expense_splitter',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'groupId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fromUserId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toUserId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'amountCents',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'settlement_group_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'groupId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'expense_splitter',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i46d3r1q.Expense) {
      return _i46d3r1q.Expense.fromJson(data) as T;
    }
    if (t == _iwoqnsru.ExpenseGroup) {
      return _iwoqnsru.ExpenseGroup.fromJson(data) as T;
    }
    if (t == _i6lv7tbp.ExpenseShare) {
      return _i6lv7tbp.ExpenseShare.fromJson(data) as T;
    }
    if (t == _iwhl9f1b.ExpenseWithShares) {
      return _iwhl9f1b.ExpenseWithShares.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ifoquy04.GroupBalancesSummary) {
      return _ifoquy04.GroupBalancesSummary.fromJson(data) as T;
    }
    if (t == _igiek2ee.GroupMember) {
      return _igiek2ee.GroupMember.fromJson(data) as T;
    }
    if (t == _iqlvsnfo.MemberBalance) {
      return _iqlvsnfo.MemberBalance.fromJson(data) as T;
    }
    if (t == _isjiyiwy.Settlement) {
      return _isjiyiwy.Settlement.fromJson(data) as T;
    }
    if (t == _iv90v3e0.SimplifiedTransfer) {
      return _iv90v3e0.SimplifiedTransfer.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _is.getType<_i46d3r1q.Expense?>()) {
      return (data != null ? _i46d3r1q.Expense.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwoqnsru.ExpenseGroup?>()) {
      return (data != null ? _iwoqnsru.ExpenseGroup.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6lv7tbp.ExpenseShare?>()) {
      return (data != null ? _i6lv7tbp.ExpenseShare.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwhl9f1b.ExpenseWithShares?>()) {
      return (data != null ? _iwhl9f1b.ExpenseWithShares.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifoquy04.GroupBalancesSummary?>()) {
      return (data != null
              ? _ifoquy04.GroupBalancesSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_igiek2ee.GroupMember?>()) {
      return (data != null ? _igiek2ee.GroupMember.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqlvsnfo.MemberBalance?>()) {
      return (data != null ? _iqlvsnfo.MemberBalance.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isjiyiwy.Settlement?>()) {
      return (data != null ? _isjiyiwy.Settlement.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iv90v3e0.SimplifiedTransfer?>()) {
      return (data != null ? _iv90v3e0.SimplifiedTransfer.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_i6lv7tbp.ExpenseShare>) {
      return (data as List)
              .map((e) => deserialize<_i6lv7tbp.ExpenseShare>(e))
              .toList()
          as T;
    }
    if (t == List<_iqlvsnfo.MemberBalance>) {
      return (data as List)
              .map((e) => deserialize<_iqlvsnfo.MemberBalance>(e))
              .toList()
          as T;
    }
    if (t == List<_iv90v3e0.SimplifiedTransfer>) {
      return (data as List)
              .map((e) => deserialize<_iv90v3e0.SimplifiedTransfer>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == _is.getType<Map<String, int>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<int>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_ic4tvh2i.ExpenseWithShares>) {
      return (data as List)
              .map((e) => deserialize<_ic4tvh2i.ExpenseWithShares>(e))
              .toList()
          as T;
    }
    if (t == List<_i5zzhfy9.Settlement>) {
      return (data as List)
              .map((e) => deserialize<_i5zzhfy9.Settlement>(e))
              .toList()
          as T;
    }
    if (t == List<_ij2ykiwr.ExpenseGroup>) {
      return (data as List)
              .map((e) => deserialize<_ij2ykiwr.ExpenseGroup>(e))
              .toList()
          as T;
    }
    if (t == List<_i88iaez4.GroupMember>) {
      return (data as List)
              .map((e) => deserialize<_i88iaez4.GroupMember>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i46d3r1q.Expense => 'Expense',
      _iwoqnsru.ExpenseGroup => 'ExpenseGroup',
      _i6lv7tbp.ExpenseShare => 'ExpenseShare',
      _iwhl9f1b.ExpenseWithShares => 'ExpenseWithShares',
      _izw8z7ou.Greeting => 'Greeting',
      _ifoquy04.GroupBalancesSummary => 'GroupBalancesSummary',
      _igiek2ee.GroupMember => 'GroupMember',
      _iqlvsnfo.MemberBalance => 'MemberBalance',
      _isjiyiwy.Settlement => 'Settlement',
      _iv90v3e0.SimplifiedTransfer => 'SimplifiedTransfer',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'expense_splitter.',
        '',
      );
    }

    switch (data) {
      case _i46d3r1q.Expense():
        return 'Expense';
      case _iwoqnsru.ExpenseGroup():
        return 'ExpenseGroup';
      case _i6lv7tbp.ExpenseShare():
        return 'ExpenseShare';
      case _iwhl9f1b.ExpenseWithShares():
        return 'ExpenseWithShares';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ifoquy04.GroupBalancesSummary():
        return 'GroupBalancesSummary';
      case _igiek2ee.GroupMember():
        return 'GroupMember';
      case _iqlvsnfo.MemberBalance():
        return 'MemberBalance';
      case _isjiyiwy.Settlement():
        return 'Settlement';
      case _iv90v3e0.SimplifiedTransfer():
        return 'SimplifiedTransfer';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Expense') {
      return deserialize<_i46d3r1q.Expense>(data['data']);
    }
    if (dataClassName == 'ExpenseGroup') {
      return deserialize<_iwoqnsru.ExpenseGroup>(data['data']);
    }
    if (dataClassName == 'ExpenseShare') {
      return deserialize<_i6lv7tbp.ExpenseShare>(data['data']);
    }
    if (dataClassName == 'ExpenseWithShares') {
      return deserialize<_iwhl9f1b.ExpenseWithShares>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'GroupBalancesSummary') {
      return deserialize<_ifoquy04.GroupBalancesSummary>(data['data']);
    }
    if (dataClassName == 'GroupMember') {
      return deserialize<_igiek2ee.GroupMember>(data['data']);
    }
    if (dataClassName == 'MemberBalance') {
      return deserialize<_iqlvsnfo.MemberBalance>(data['data']);
    }
    if (dataClassName == 'Settlement') {
      return deserialize<_isjiyiwy.Settlement>(data['data']);
    }
    if (dataClassName == 'SimplifiedTransfer') {
      return deserialize<_iv90v3e0.SimplifiedTransfer>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('expense_splitter', this);
    _iacs.Protocol().registerHostProtocol('expense_splitter', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i46d3r1q.Expense:
        return _i46d3r1q.Expense.t;
      case _iwoqnsru.ExpenseGroup:
        return _iwoqnsru.ExpenseGroup.t;
      case _i6lv7tbp.ExpenseShare:
        return _i6lv7tbp.ExpenseShare.t;
      case _igiek2ee.GroupMember:
        return _igiek2ee.GroupMember.t;
      case _isjiyiwy.Settlement:
        return _isjiyiwy.Settlement.t;
      case _ir2mn8w1.UserProfile:
        return _ir2mn8w1.UserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'expense_splitter';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
