import 'package:flutter_application_1/data/model/song.dart';
import 'package:flutter_application_1/data/source/source.dart';

abstract interface class Respository {
  Future<List<Song>?> loadData();
}

class DefaultRespository implements Respository {
  final localDataSource = LocalDataSource();
  final remoteDataSource = RemoteDataSourse();

  @override
  Future<List<Song>?> loadData() async {
    List<Song> songs = [];
    await remoteDataSource.loadData().then((remoteSongs) {
      if (remoteSongs == null) {
        localDataSource.loadData().then((localSongs) {
          if (localSongs != null) {
            songs.addAll(localSongs);
          }
        });
      } else {
        songs.addAll(remoteSongs);
      }
    });
    return songs;
  }
}
