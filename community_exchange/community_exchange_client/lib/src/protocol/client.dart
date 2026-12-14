/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:community_exchange_client/src/protocol/community.dart'
    as _ib0vqiy0;
import 'package:community_exchange_client/src/protocol/community_member.dart'
    as _itafwsi9;
import 'package:community_exchange_client/src/protocol/conversation.dart'
    as _ixhmsfzm;
import 'package:community_exchange_client/src/protocol/greetings/greeting.dart'
    as _iltbofli;
import 'package:community_exchange_client/src/protocol/listing.dart'
    as _i9b8utf8;
import 'package:community_exchange_client/src/protocol/listing_photo.dart'
    as _isthpxct;
import 'package:community_exchange_client/src/protocol/message.dart'
    as _iqw7tkmm;
import 'package:community_exchange_client/src/protocol/moderation_action.dart'
    as _iclb8rgs;
import 'package:community_exchange_client/src/protocol/report.dart'
    as _ijbedjhy;
import 'package:community_exchange_client/src/protocol/user_profile.dart'
    as _imyu73tt;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Real-time listing chat with Found-item verification lock and user blocking.
/// {@category Endpoint}
class EndpointChat extends _isc.EndpointRef {
  EndpointChat(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'chat';

  _ida.Future<_ixhmsfzm.Conversation> startOrGetConversation(
    int listingId, {
    String? claimAnswer,
  }) => caller.callServerEndpoint<_ixhmsfzm.Conversation>(
    'chat',
    'startOrGetConversation',
    {
      'listingId': listingId,
      'claimAnswer': claimAnswer,
    },
  );

  _ida.Future<_ixhmsfzm.Conversation> acceptFoundClaim(int conversationId) =>
      caller.callServerEndpoint<_ixhmsfzm.Conversation>(
        'chat',
        'acceptFoundClaim',
        {'conversationId': conversationId},
      );

  _ida.Future<_ixhmsfzm.Conversation> rejectFoundClaim(int conversationId) =>
      caller.callServerEndpoint<_ixhmsfzm.Conversation>(
        'chat',
        'rejectFoundClaim',
        {'conversationId': conversationId},
      );

  _ida.Future<_iqw7tkmm.Message> sendMessage(
    int conversationId,
    String body,
  ) => caller.callServerEndpoint<_iqw7tkmm.Message>(
    'chat',
    'sendMessage',
    {
      'conversationId': conversationId,
      'body': body,
    },
  );

  _ida.Future<List<_iqw7tkmm.Message>> listMessages(int conversationId) =>
      caller.callServerEndpoint<List<_iqw7tkmm.Message>>(
        'chat',
        'listMessages',
        {'conversationId': conversationId},
      );

  _ida.Stream<_iqw7tkmm.Message> streamMessages(int conversationId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iqw7tkmm.Message>,
        _iqw7tkmm.Message
      >(
        'chat',
        'streamMessages',
        {'conversationId': conversationId},
        {},
      );

  _ida.Future<_ixhmsfzm.Conversation> blockConversation(int conversationId) =>
      caller.callServerEndpoint<_ixhmsfzm.Conversation>(
        'chat',
        'blockConversation',
        {'conversationId': conversationId},
      );

  _ida.Future<List<_ixhmsfzm.Conversation>> listMyConversations() =>
      caller.callServerEndpoint<List<_ixhmsfzm.Conversation>>(
        'chat',
        'listMyConversations',
        {},
      );
}

/// Creates, joins, and lists communities with server-enforced membership.
/// {@category Endpoint}
class EndpointCommunity extends _isc.EndpointRef {
  EndpointCommunity(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'community';

  _ida.Future<_ib0vqiy0.Community> createCommunity(
    String name,
    String description,
    String mode,
  ) => caller.callServerEndpoint<_ib0vqiy0.Community>(
    'community',
    'createCommunity',
    {
      'name': name,
      'description': description,
      'mode': mode,
    },
  );

  _ida.Future<_itafwsi9.CommunityMember> joinByInviteCode(String inviteCode) =>
      caller.callServerEndpoint<_itafwsi9.CommunityMember>(
        'community',
        'joinByInviteCode',
        {'inviteCode': inviteCode},
      );

  _ida.Future<List<_ib0vqiy0.Community>> myCommunities() =>
      caller.callServerEndpoint<List<_ib0vqiy0.Community>>(
        'community',
        'myCommunities',
        {},
      );

  _ida.Future<List<_ib0vqiy0.Community>> listPublicCommunities() =>
      caller.callServerEndpoint<List<_ib0vqiy0.Community>>(
        'community',
        'listPublicCommunities',
        {},
      );

  _ida.Future<_itafwsi9.CommunityMember?> getMyMembership(int communityId) =>
      caller.callServerEndpoint<_itafwsi9.CommunityMember?>(
        'community',
        'getMyMembership',
        {'communityId': communityId},
      );
}

/// Listings CRUD, feed filtering, photo uploads, favourites, and 30-day renewal.
/// {@category Endpoint}
class EndpointListing extends _isc.EndpointRef {
  EndpointListing(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'listing';

  _ida.Future<_i9b8utf8.Listing> create(
    int communityId,
    String type,
    String category,
    String title,
    String description,
    int? price,
    String zone,
    String zoneNote, {
    String? verificationQuestion,
  }) => caller.callServerEndpoint<_i9b8utf8.Listing>(
    'listing',
    'create',
    {
      'communityId': communityId,
      'type': type,
      'category': category,
      'title': title,
      'description': description,
      'price': price,
      'zone': zone,
      'zoneNote': zoneNote,
      'verificationQuestion': verificationQuestion,
    },
  );

  _ida.Future<_isthpxct.ListingPhoto> addPhoto(
    int listingId,
    String mimeType,
    _idt.ByteData bytes,
  ) => caller.callServerEndpoint<_isthpxct.ListingPhoto>(
    'listing',
    'addPhoto',
    {
      'listingId': listingId,
      'mimeType': mimeType,
      'bytes': bytes,
    },
  );

  _ida.Future<List<_isthpxct.ListingPhoto>> listPhotos(int listingId) =>
      caller.callServerEndpoint<List<_isthpxct.ListingPhoto>>(
        'listing',
        'listPhotos',
        {'listingId': listingId},
      );

  _ida.Future<List<_i9b8utf8.Listing>> feed(
    int communityId, {
    String? search,
    String? type,
    String? category,
    required String sortBy,
  }) => caller.callServerEndpoint<List<_i9b8utf8.Listing>>(
    'listing',
    'feed',
    {
      'communityId': communityId,
      'search': search,
      'type': type,
      'category': category,
      'sortBy': sortBy,
    },
  );

  _ida.Future<_i9b8utf8.Listing> getById(int listingId) =>
      caller.callServerEndpoint<_i9b8utf8.Listing>(
        'listing',
        'getById',
        {'listingId': listingId},
      );

  _ida.Future<_i9b8utf8.Listing> update(
    int listingId,
    String title,
    String description,
    int? price,
    String zone,
    String zoneNote,
  ) => caller.callServerEndpoint<_i9b8utf8.Listing>(
    'listing',
    'update',
    {
      'listingId': listingId,
      'title': title,
      'description': description,
      'price': price,
      'zone': zone,
      'zoneNote': zoneNote,
    },
  );

  _ida.Future<_i9b8utf8.Listing> updateStatus(
    int listingId,
    String status,
  ) => caller.callServerEndpoint<_i9b8utf8.Listing>(
    'listing',
    'updateStatus',
    {
      'listingId': listingId,
      'status': status,
    },
  );

  _ida.Future<_i9b8utf8.Listing> renew(int listingId) =>
      caller.callServerEndpoint<_i9b8utf8.Listing>(
        'listing',
        'renew',
        {'listingId': listingId},
      );

  _ida.Future<bool> delete(int listingId) => caller.callServerEndpoint<bool>(
    'listing',
    'delete',
    {'listingId': listingId},
  );

  _ida.Future<List<_i9b8utf8.Listing>> listMyListings() =>
      caller.callServerEndpoint<List<_i9b8utf8.Listing>>(
        'listing',
        'listMyListings',
        {},
      );

  _ida.Future<bool> toggleFavourite(int listingId) =>
      caller.callServerEndpoint<bool>(
        'listing',
        'toggleFavourite',
        {'listingId': listingId},
      );

  _ida.Future<List<_i9b8utf8.Listing>> listSaved() =>
      caller.callServerEndpoint<List<_i9b8utf8.Listing>>(
        'listing',
        'listSaved',
        {},
      );
}

/// Community reporting, moderation actions, invite rotation, and audit log.
/// {@category Endpoint}
class EndpointModeration extends _isc.EndpointRef {
  EndpointModeration(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'moderation';

  _ida.Future<_ijbedjhy.Report> reportTarget(
    int communityId,
    String targetType,
    String targetId,
    String reason,
  ) => caller.callServerEndpoint<_ijbedjhy.Report>(
    'moderation',
    'reportTarget',
    {
      'communityId': communityId,
      'targetType': targetType,
      'targetId': targetId,
      'reason': reason,
    },
  );

  _ida.Future<List<_ijbedjhy.Report>> getOpenReports(int communityId) =>
      caller.callServerEndpoint<List<_ijbedjhy.Report>>(
        'moderation',
        'getOpenReports',
        {'communityId': communityId},
      );

  _ida.Future<List<_itafwsi9.CommunityMember>> getPendingMembers(
    int communityId,
  ) => caller.callServerEndpoint<List<_itafwsi9.CommunityMember>>(
    'moderation',
    'getPendingMembers',
    {'communityId': communityId},
  );

  _ida.Future<_itafwsi9.CommunityMember> approveMember(
    int communityId,
    String targetUserId,
  ) => caller.callServerEndpoint<_itafwsi9.CommunityMember>(
    'moderation',
    'approveMember',
    {
      'communityId': communityId,
      'targetUserId': targetUserId,
    },
  );

  _ida.Future<_i9b8utf8.Listing> removeListing(
    int listingId,
    String reason,
  ) => caller.callServerEndpoint<_i9b8utf8.Listing>(
    'moderation',
    'removeListing',
    {
      'listingId': listingId,
      'reason': reason,
    },
  );

  _ida.Future<_i9b8utf8.Listing> restoreListing(
    int listingId,
    String reason,
  ) => caller.callServerEndpoint<_i9b8utf8.Listing>(
    'moderation',
    'restoreListing',
    {
      'listingId': listingId,
      'reason': reason,
    },
  );

  _ida.Future<_itafwsi9.CommunityMember> suspendMember(
    int communityId,
    String targetUserId,
    String reason,
  ) => caller.callServerEndpoint<_itafwsi9.CommunityMember>(
    'moderation',
    'suspendMember',
    {
      'communityId': communityId,
      'targetUserId': targetUserId,
      'reason': reason,
    },
  );

  _ida.Future<_ib0vqiy0.Community> rotateInviteCode(int communityId) =>
      caller.callServerEndpoint<_ib0vqiy0.Community>(
        'moderation',
        'rotateInviteCode',
        {'communityId': communityId},
      );

  _ida.Future<List<_iclb8rgs.ModerationAction>> getAuditLog(int communityId) =>
      caller.callServerEndpoint<List<_iclb8rgs.ModerationAction>>(
        'moderation',
        'getAuditLog',
        {'communityId': communityId},
      );
}

/// Manages the authenticated user's display profile.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  _ida.Future<_imyu73tt.UserProfile> getProfile() =>
      caller.callServerEndpoint<_imyu73tt.UserProfile>(
        'profile',
        'getProfile',
        {},
      );

  _ida.Future<_imyu73tt.UserProfile> updateProfile(String displayName) =>
      caller.callServerEndpoint<_imyu73tt.UserProfile>(
        'profile',
        'updateProfile',
        {'displayName': displayName},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_iltbofli.Greeting> hello(String name) =>
      caller.callServerEndpoint<_iltbofli.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointChat chat = EndpointChat(this);

  late final EndpointCommunity community = EndpointCommunity(this);

  late final EndpointListing listing = EndpointListing(this);

  late final EndpointModeration moderation = EndpointModeration(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'chat': chat,
    'community': community,
    'listing': listing,
    'moderation': moderation,
    'profile': profile,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
