/// Simple enum to describe the loading state of shared preferences
/// or any async settings-related operation.
enum SharedPrefsStatus {
  idle,
  loading,
  success,
  failure,
}
