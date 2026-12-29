abstract final class Routes {
  /// The showcase page, which visitors see first.
  static const String home = '/';

  /// Home of the classic site.
  static const String classic = '/classic';
  static const String projects = '/projects';
  static const String experience = '/experience';
  static const String skills = '/skills';
  static const String contact = '/contact';
  static const String projectPrefix = '/projects/';

  static String project(String slug) => '$projectPrefix$slug';
}
