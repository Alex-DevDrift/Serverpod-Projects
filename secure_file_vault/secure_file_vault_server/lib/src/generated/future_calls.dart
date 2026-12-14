/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: depend_on_referenced_packages

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:clock/clock.dart' as _io0w16m8;
import 'package:secure_file_vault_server/src/generated/vault_cleanup_payload.dart'
    as _iqe35cau;
import 'package:serverpod/serverpod.dart' as _is;
import '../future_calls/vault_cleanup_call.dart' as _irq7soao;

/// Invokes a future call.
typedef _InvokeFutureCall =
    Future<void> Function(
      String name,
      _is.SerializableModel? object, {
      _is.FutureCallRetryPolicy? retryPolicy,
    });

extension ServerpodFutureCallsGetter on _is.Serverpod {
  /// Generated future calls.
  FutureCalls get futureCalls => FutureCalls();
}

class FutureCalls extends _is.FutureCallDispatch<_FutureCallRef> {
  FutureCalls._();

  factory FutureCalls() {
    return _instance;
  }

  static final FutureCalls _instance = FutureCalls._();

  _is.FutureCallManager? _futureCallManager;

  String? _serverId;

  String get _effectiveServerId {
    if (_serverId == null) {
      throw StateError('FutureCalls is not initialized.');
    }
    return _serverId!;
  }

  _is.FutureCallManager get _effectiveFutureCallManager {
    if (_futureCallManager == null) {
      throw StateError('FutureCalls is not initialized.');
    }
    return _futureCallManager!;
  }

  @override
  void initialize(
    _is.FutureCallManager futureCallManager,
    String serverId,
  ) {
    var registeredFutureCalls = <String, _is.InvokableFutureCall>{
      'VaultCleanupCallInvokeFutureCall': VaultCleanupCallInvokeFutureCall(),
    };
    _futureCallManager = futureCallManager;
    _serverId = serverId;
    for (final entry in registeredFutureCalls.entries) {
      _futureCallManager?.registerFutureCall(entry.value, entry.key);
    }
  }

  @override
  _FutureCallRef callAtTime(
    DateTime time, {
    String? identifier,
  }) {
    return _FutureCallRef(
      (name, object, {retryPolicy}) {
        return _effectiveFutureCallManager.scheduleFutureCall(
          name,
          object,
          time,
          _effectiveServerId,
          identifier,
          retryPolicy: retryPolicy,
        );
      },
    );
  }

  @override
  _FutureCallRef callWithDelay(
    Duration delay, {
    String? identifier,
  }) {
    return _FutureCallRef(
      (name, object, {retryPolicy}) {
        return _effectiveFutureCallManager.scheduleFutureCall(
          name,
          object,
          DateTime.now().toUtc().add(delay),
          _effectiveServerId,
          identifier,
          retryPolicy: retryPolicy,
        );
      },
    );
  }

  @override
  _is.RecurringFutureCallDispatch<_FutureCallRef> callRecurring({
    String? identifier,
  }) {
    return _RecurringFutureCallDispatchImpl(
      _effectiveFutureCallManager,
      _effectiveServerId,
      identifier,
    );
  }

  @override
  Future<void> cancel(String identifier) async {
    await _effectiveFutureCallManager.cancelFutureCall(identifier);
  }
}

class _RecurringFutureCallDispatchImpl
    extends _is.RecurringFutureCallDispatch<_FutureCallRef> {
  _RecurringFutureCallDispatchImpl(
    this._futureCallManager,
    this._serverId,
    this._identifier,
  );

  final _is.FutureCallManager _futureCallManager;

  final String _serverId;

  final String? _identifier;

  @override
  _FutureCallRef cron(String cronExpression) {
    return _FutureCallRef(
      (name, object, {retryPolicy}) {
        return _futureCallManager.scheduleFutureCall(
          name,
          object,
          _is.Cron.parse(cronExpression).nextTime(),
          _serverId,
          _identifier,
          scheduling: _is.CronFutureCallScheduling(cron: cronExpression),
          retryPolicy: retryPolicy,
        );
      },
    );
  }

  @override
  _FutureCallRef every(
    Duration interval, {
    DateTime? start,
  }) {
    final now = _io0w16m8.clock.now().toUtc();
    return _FutureCallRef(
      (name, object, {retryPolicy}) {
        return _futureCallManager.scheduleFutureCall(
          name,
          object,
          start ?? now.add(interval),
          _serverId,
          _identifier,
          scheduling: _is.IntervalFutureCallScheduling(
            interval: interval,
            start: start,
          ),
          retryPolicy: retryPolicy,
        );
      },
    );
  }
}

class _FutureCallRefBase {
  _FutureCallRefBase(this._invokeFutureCall);

  final _InvokeFutureCall _invokeFutureCall;

  late final vaultCleanupCall = _VaultCleanupCallFutureCallDispatcher(
    _invokeFutureCall,
  );
}

class _FutureCallRef extends _FutureCallRefBase {
  _FutureCallRef(_InvokeFutureCall invokeFutureCall) : super(invokeFutureCall);

  /// Retries the future call according to [retryPolicy] when it fails.
  _FutureCallRefBase withRetryPolicy(_is.FutureCallRetryPolicy retryPolicy) {
    final policy = retryPolicy;
    return _FutureCallRefBase(
      (name, object, {retryPolicy}) => _invokeFutureCall(
        name,
        object,
        retryPolicy: policy,
      ),
    );
  }
}

class _VaultCleanupCallFutureCallDispatcher {
  _VaultCleanupCallFutureCallDispatcher(this._invokeFutureCall);

  final _InvokeFutureCall _invokeFutureCall;

  Future<void> invoke(_iqe35cau.VaultCleanupPayload? object) {
    return _invokeFutureCall(
      'VaultCleanupCallInvokeFutureCall',
      object,
    );
  }
}

class VaultCleanupCallInvokeFutureCall
    extends _is.FutureCall<_iqe35cau.VaultCleanupPayload>
    implements _is.InvokableFutureCall<_iqe35cau.VaultCleanupPayload> {
  @override
  _ida.Future<void> invoke(
    _is.Session session,
    _iqe35cau.VaultCleanupPayload? object,
  ) async {
    await _irq7soao.VaultCleanupCall().invoke(
      session,
      object,
    );
  }

  @override
  _ida.FutureOr<bool> shouldRetry(
    _is.Session session,
    _is.FutureCallRetryContext context,
  ) => _irq7soao.VaultCleanupCall().shouldRetry(
    session,
    context,
  );
}
