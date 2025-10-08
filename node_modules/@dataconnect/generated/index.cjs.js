const { queryRef, executeQuery, mutationRef, executeMutation, validateArgs } = require('firebase/data-connect');

const connectorConfig = {
  connector: 'example',
  service: 'taqreerpro',
  location: 'us-east4'
};
exports.connectorConfig = connectorConfig;

const createUserRef = (dc) => {
  const { dc: dcInstance} = validateArgs(connectorConfig, dc, undefined);
  dcInstance._useGeneratedSdk();
  return mutationRef(dcInstance, 'createUser');
}
createUserRef.operationName = 'createUser';
exports.createUserRef = createUserRef;

exports.createUser = function createUser(dc) {
  return executeMutation(createUserRef(dc));
};

const listPublicMovieListsRef = (dc) => {
  const { dc: dcInstance} = validateArgs(connectorConfig, dc, undefined);
  dcInstance._useGeneratedSdk();
  return queryRef(dcInstance, 'listPublicMovieLists');
}
listPublicMovieListsRef.operationName = 'listPublicMovieLists';
exports.listPublicMovieListsRef = listPublicMovieListsRef;

exports.listPublicMovieLists = function listPublicMovieLists(dc) {
  return executeQuery(listPublicMovieListsRef(dc));
};

const addMovieToListRef = (dc) => {
  const { dc: dcInstance} = validateArgs(connectorConfig, dc, undefined);
  dcInstance._useGeneratedSdk();
  return mutationRef(dcInstance, 'addMovieToList');
}
addMovieToListRef.operationName = 'addMovieToList';
exports.addMovieToListRef = addMovieToListRef;

exports.addMovieToList = function addMovieToList(dc) {
  return executeMutation(addMovieToListRef(dc));
};

const listMyWatchesRef = (dc) => {
  const { dc: dcInstance} = validateArgs(connectorConfig, dc, undefined);
  dcInstance._useGeneratedSdk();
  return queryRef(dcInstance, 'listMyWatches');
}
listMyWatchesRef.operationName = 'listMyWatches';
exports.listMyWatchesRef = listMyWatchesRef;

exports.listMyWatches = function listMyWatches(dc) {
  return executeQuery(listMyWatchesRef(dc));
};
