import 'dart:io';

/// Validates target URLs to allow only public http/https destinations.
class UrlSafety {
  static Uri validateTargetUrl(String raw) {
    final trimmed = raw.trim();
    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      throw Exception('Invalid URL.');
    }
    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      throw Exception('Only http and https URLs are allowed.');
    }
    final host = uri.host.toLowerCase();
    if (host.isEmpty ||
        host == 'localhost' ||
        host.endsWith('.local') ||
        host == '::1' ||
        host == '0.0.0.0') {
      throw Exception('Private or localhost URLs are not allowed.');
    }
    final ip = InternetAddress.tryParse(host);
    if (ip != null && _isPrivateIp(ip)) {
      throw Exception('Private IP addresses are not allowed.');
    }
    return uri;
  }

  static bool _isPrivateIp(InternetAddress ip) {
    if (ip.isLoopback || ip.isLinkLocal || ip.isMulticast) return true;
    final bytes = ip.rawAddress;
    if (bytes.length == 4) {
      final a = bytes[0];
      final b = bytes[1];
      if (a == 10) return true;
      if (a == 127) return true;
      if (a == 0) return true;
      if (a == 169 && b == 254) return true;
      if (a == 172 && b >= 16 && b <= 31) return true;
      if (a == 192 && b == 168) return true;
    }
    return false;
  }
}
