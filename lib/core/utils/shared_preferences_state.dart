
///for error handeling
abstract class SharedPreferencesState<T>{
  final T? data;
  final String? error;

  const SharedPreferencesState(this.data, this.error);
}

class DataSaveToPhone<T> extends SharedPreferencesState<T>{

  DataSaveToPhone(T? data) : super(data, null);
}
class GetDataofPhone<T> extends SharedPreferencesState<T>{
  GetDataofPhone(String? error) : super(null, error);
}