import { queryRef, executeQuery, mutationRef, executeMutation, validateArgs } from 'firebase/data-connect';

export const connectorConfig = {
  connector: 'example',
  service: 'taqreerpro',
  location: 'us-east4'
};

export const createUserRef = (dc) => {
  const { dc: dcInstance} = validateArgs(connectorConfig, dc, undefined);
  dcInstance._useGeneratedSdk();
  return mutationRef(dcInstance, 'createUser');
}
createUserRef.operationName = 'createUser';

export function createUser(dc) {
  return executeMutation(createUserRef(dc));
}

export const listPublicMovieListsRef = (dc) => {
  const { dc: dcInstance} = validateArgs(connectorConfig, dc, undefined);
  dcInstance._useGeneratedSdk();
  return queryRef(dcInstance, 'listPublicMovieLists');
}
listPublicMovieListsRef.operationName = 'listPublicMovieLists';

export function listPublicMovieLists(dc) {
  return executeQuery(listPublicMovieListsRef(dc));
}

export const addMovieToListRef = (dc) => {
  const { dc: dcInstance} = validateArgs(connectorConfig, dc, undefined);
  dcInstance._useGeneratedSdk();
  return mutationRef(dcInstance, 'addMovieToList');
}
addMovieToListRef.operationName = 'addMovieToList';

export function addMovieToList(dc) {
  return executeMutation(addMovieToListRef(dc));
}

export const listMyWatchesRef = (dc) => {
  const { dc: dcInstance} = validateArgs(connectorConfig, dc, undefined);
  dcInstance._useGeneratedSdk();
  return queryRef(dcInstance, 'listMyWatches');
}
listMyWatchesRef.operationName = 'listMyWatches';

export function listMyWatches(dc) {
  return executeQuery(listMyWatchesRef(dc));
}

