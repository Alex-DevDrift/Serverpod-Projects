import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'auth_helper.dart';

class ProviderEndpoint extends Endpoint {
  static String maskKey(String rawKey) {
    final trimmed = rawKey.trim();
    if (trimmed.isEmpty) return '';
    if (trimmed.length <= 6) return '******';
    return '${trimmed.substring(0, 3)}...${trimmed.substring(trimmed.length - 4)}';
  }

  static ApiProviderSummary toSummary(ApiProviderConfig config) {
    return ApiProviderSummary(
      id: config.id,
      providerName: config.providerName,
      mode: config.mode,
      baseUrl: config.baseUrl,
      modelName: config.modelName,
      hasApiKey: config.apiKey.trim().isNotEmpty,
      maskedApiKey: maskKey(config.apiKey),
      isActive: config.isActive,
      updatedAt: config.updatedAt,
    );
  }

  Future<ApiProviderSummary> saveProvider(
    Session session, {
    required String providerName,
    required String mode,
    required String baseUrl,
    required String modelName,
    required String apiKey,
    bool activate = true,
  }) async {
    final userId = requireAuthUserId(session);
    final cleanName = providerName.trim();
    final cleanMode = mode.trim().toLowerCase();
    final cleanUrl = baseUrl.trim();
    final cleanModel = modelName.trim();
    final cleanKey = apiKey.trim();

    if (cleanName.isEmpty || cleanName.length > 60) {
      throw ArgumentError('Provider name must be 1 to 60 characters.');
    }
    if (cleanMode != 'local' && cleanMode != 'external') {
      throw ArgumentError('Mode must be "local" or "external".');
    }

    if (cleanUrl.isNotEmpty) {
      final uri = Uri.tryParse(cleanUrl);
      if (uri == null || !uri.hasScheme) {
        throw ArgumentError('Base URL must be a valid http/https URL.');
      }
      if (cleanMode == 'external' && uri.scheme != 'https') {
        throw ArgumentError('External providers must use an https:// URL.');
      }
      if (cleanMode == 'local' &&
          uri.scheme != 'http' &&
          uri.scheme != 'https') {
        throw ArgumentError('Local providers must use http:// or https://.');
      }
    } else if (cleanMode == 'external') {
      throw ArgumentError('External providers require a Base URL.');
    }

    if (cleanMode == 'external' && cleanKey.isEmpty) {
      throw ArgumentError('External providers require an API key.');
    }

    final now = DateTime.now().toUtc();
    final saved = await session.db.transaction((transaction) async {
      if (activate) {
        final existing = await ApiProviderConfig.db.find(
          session,
          where: (t) => t.ownerId.equals(userId) & t.isActive.equals(true),
          transaction: transaction,
        );
        for (final row in existing) {
          await ApiProviderConfig.db.updateRow(
            session,
            row.copyWith(isActive: false, updatedAt: now),
            transaction: transaction,
          );
        }
      }

      return ApiProviderConfig.db.insertRow(
        session,
        ApiProviderConfig(
          ownerId: userId,
          providerName: cleanName,
          mode: cleanMode,
          baseUrl: cleanUrl,
          modelName: cleanModel,
          apiKey: cleanKey,
          isActive: activate,
          updatedAt: now,
        ),
        transaction: transaction,
      );
    });

    return toSummary(saved);
  }

  Future<List<ApiProviderSummary>> listProviders(Session session) async {
    final userId = requireAuthUserId(session);
    final rows = await ApiProviderConfig.db.find(
      session,
      where: (t) => t.ownerId.equals(userId),
      orderByList: (t) => [t.updatedAt.desc()],
    );
    return rows.map(toSummary).toList();
  }

  Future<ApiProviderSummary> setActiveProvider(
    Session session,
    int configId,
  ) async {
    final userId = requireAuthUserId(session);
    final target = await ApiProviderConfig.db.findById(session, configId);
    if (target == null || target.ownerId != userId) {
      throw Exception('Provider config not found.');
    }

    final now = DateTime.now().toUtc();
    final updated = await session.db.transaction((transaction) async {
      final all = await ApiProviderConfig.db.find(
        session,
        where: (t) => t.ownerId.equals(userId) & t.isActive.equals(true),
        transaction: transaction,
      );
      for (final row in all) {
        await ApiProviderConfig.db.updateRow(
          session,
          row.copyWith(isActive: false, updatedAt: now),
          transaction: transaction,
        );
      }
      return ApiProviderConfig.db.updateRow(
        session,
        target.copyWith(isActive: true, updatedAt: now),
        transaction: transaction,
      );
    });
    return toSummary(updated);
  }

  Future<bool> deleteProvider(Session session, int configId) async {
    final userId = requireAuthUserId(session);
    final target = await ApiProviderConfig.db.findById(session, configId);
    if (target == null || target.ownerId != userId) {
      throw Exception('Provider config not found.');
    }
    await ApiProviderConfig.db.deleteRow(session, target);
    return true;
  }
}
