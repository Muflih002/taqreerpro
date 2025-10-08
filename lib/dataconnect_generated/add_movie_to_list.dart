part of 'example.dart';

class AddMovieToListVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  AddMovieToListVariablesBuilder(this._dataConnect, );
  Deserializer<AddMovieToListData> dataDeserializer = (dynamic json)  => AddMovieToListData.fromJson(jsonDecode(json));
  
  Future<OperationResult<AddMovieToListData, void>> execute() {
    return ref().execute();
  }

  MutationRef<AddMovieToListData, void> ref() {
    
    return _dataConnect.mutation("addMovieToList", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class AddMovieToListMovieListEntryInsert {
  final String id;
  AddMovieToListMovieListEntryInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddMovieToListMovieListEntryInsert otherTyped = other as AddMovieToListMovieListEntryInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AddMovieToListMovieListEntryInsert({
    required this.id,
  });
}

@immutable
class AddMovieToListData {
  final AddMovieToListMovieListEntryInsert movieListEntry_insert;
  AddMovieToListData.fromJson(dynamic json):
  
  movieListEntry_insert = AddMovieToListMovieListEntryInsert.fromJson(json['movieListEntry_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddMovieToListData otherTyped = other as AddMovieToListData;
    return movieListEntry_insert == otherTyped.movieListEntry_insert;
    
  }
  @override
  int get hashCode => movieListEntry_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['movieListEntry_insert'] = movieListEntry_insert.toJson();
    return json;
  }

  AddMovieToListData({
    required this.movieListEntry_insert,
  });
}

