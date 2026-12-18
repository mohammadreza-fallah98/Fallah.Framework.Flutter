/// Every backend path of this app lives here, relative to
/// `AppConfig.apiBaseUrl`. Base-entity paths (users, roles, ...) are owned by
/// `fallah_api`; add only project-specific resources.
abstract final class Endpoints {
  static const products = '/products';
  static const provinces = '/provinces';
  // fallah:endpoints
}
