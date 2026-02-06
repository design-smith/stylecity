/// Local storage service stub for persisting data
/// TODO: Implement with shared_preferences or secure_storage
class StorageService {
  StorageService._();

  static final StorageService _instance = StorageService._();
  static StorageService get instance => _instance;

  // Storage operations (stubs)
  Future<void> write(String key, dynamic value) async {
    throw UnimplementedError('Storage service not yet configured');
  }

  Future<dynamic> read(String key) async {
    throw UnimplementedError('Storage service not yet configured');
  }

  Future<void> delete(String key) async {
    throw UnimplementedError('Storage service not yet configured');
  }

  Future<void> clear() async {
    throw UnimplementedError('Storage service not yet configured');
  }

  Future<bool> contains(String key) async {
    throw UnimplementedError('Storage service not yet configured');
  }
}
