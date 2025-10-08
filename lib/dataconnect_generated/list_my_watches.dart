part of 'example.dart';

class ListMyWatchesVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListMyWatchesVariablesBuilder(this._dataConnect, );
  Deserializer<ListMyWatchesData> dataDeserializer = (dynamic json)  => ListMyWatchesData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListMyWatchesData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListMyWatchesData, void> ref() {
    
    return _dataConnect.query("listMyWatches", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListMyWatchesWatches {
  final String id;
  final ListMyWatchesWatchesMovie movie;
  final DateTime watchDate;
  final String? location;
  ListMyWatchesWatches.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  movie = ListMyWatchesWatchesMovie.fromJson(json['movie']),
  watchDate = nativeFromJson<DateTime>(json['watchDate']),
  location = json['location'] == null ? null : nativeFromJson<String>(json['location']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyWatchesWatches otherTyped = other as ListMyWatchesWatches;
    return id == otherTyped.id && 
    movie == otherTyped.movie && 
    watchDate == otherTyped.watchDate && 
    location == otherTyped.location;
    
  }
  @override
  int get hashCode => Object.hash(id.hashCode, movie.hashCode, watchDate.hashCode, location.hashCode);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['movie'] = movie.toJson();
    json['watchDate'] = nativeToJson<DateTime>(watchDate);
    if (location != null) {
      json['location'] = nativeToJson<String?>(location);
    }
    return json;
  }

  ListMyWatchesWatches({
    required this.id,
    required this.movie,
    required this.watchDate,
    this.location,
  });
}

@immutable
class ListMyWatchesWatchesMovie {
  final String title;
  final int year;
  ListMyWatchesWatchesMovie.fromJson(dynamic json):
  
  title = nativeFromJson<String>(json['title']),
  year = nativeFromJson<int>(json['year']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyWatchesWatchesMovie otherTyped = other as ListMyWatchesWatchesMovie;
    return title == otherTyped.title && 
    year == otherTyped.year;
    
  }
  @override
  int get hashCode => Object.hash(title.hashCode, year.hashCode);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['title'] = nativeToJson<String>(title);
    json['year'] = nativeToJson<int>(year);
    return json;
  }

  ListMyWatchesWatchesMovie({
    required this.title,
    required this.year,
  });
}

@immutable
class ListMyWatchesData {
  final List<ListMyWatchesWatches> watches;
  ListMyWatchesData.fromJson(dynamic json):
  
  watches = (json['watches'] as List<dynamic>)
        .map((e) => ListMyWatchesWatches.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMyWatchesData otherTyped = other as ListMyWatchesData;
    return watches == otherTyped.watches;
    
  }
  @override
  int get hashCode => watches.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['watches'] = watches.map((e) => e.toJson()).toList();
    return json;
  }

  ListMyWatchesData({
    required this.watches,
  });
}

