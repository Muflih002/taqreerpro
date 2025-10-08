library dataconnect_generated;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'create_user.dart';

part 'list_public_movie_lists.dart';

part 'add_movie_to_list.dart';

part 'list_my_watches.dart';







class ExampleConnector {
  
  
  CreateUserVariablesBuilder createUser () {
    return CreateUserVariablesBuilder(dataConnect, );
  }
  
  
  ListPublicMovieListsVariablesBuilder listPublicMovieLists () {
    return ListPublicMovieListsVariablesBuilder(dataConnect, );
  }
  
  
  AddMovieToListVariablesBuilder addMovieToList () {
    return AddMovieToListVariablesBuilder(dataConnect, );
  }
  
  
  ListMyWatchesVariablesBuilder listMyWatches () {
    return ListMyWatchesVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'us-east4',
    'example',
    'taqreerpro',
  );

  ExampleConnector({required this.dataConnect});
  static ExampleConnector get instance {
    return ExampleConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}

