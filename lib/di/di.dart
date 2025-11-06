// di => Dependency Injection

// Sources View Model       => Sources Repository
// Sources Repository       => Sources source model
// Sources source model     => Api Manager

import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/data/repository/news/data_sources/local/impl/news_local_data_source_impl.dart';
import 'package:news_amira_route/data/repository/news/data_sources/local/news_local_data_source.dart';
import 'package:news_amira_route/data/repository/news/data_sources/remote/impl/news_remote_data_source_impl.dart';
import 'package:news_amira_route/data/repository/news/data_sources/remote/news_remote_data_source.dart';
import 'package:news_amira_route/data/repository/news/repository/impl/news_repository_impl.dart';
import 'package:news_amira_route/data/repository/news/repository/news_repository.dart';
import 'package:news_amira_route/data/repository/sources/data_sources/local/impl/sources_local_data_source_impl.dart';
import 'package:news_amira_route/data/repository/sources/data_sources/local/sources_local_data_source.dart';
import 'package:news_amira_route/data/repository/sources/data_sources/remote/impl/sources_remote_data_source_impl.dart';
import 'package:news_amira_route/data/repository/sources/data_sources/remote/sources_remote_data_source.dart';
import 'package:news_amira_route/data/repository/sources/repository/impl/sources_repository_impl.dart';
import 'package:news_amira_route/data/repository/sources/repository/sources_repository.dart';

SourcesRepository injectSourcesRepository() {
  return SourcesRepositoryImpl(
    remoteDataSource: injectRemoteHttpDataSource(),
    localDataSource: injectSourcesLocalDataSource(),
  );
}

SourcesLocalDataSource injectSourcesLocalDataSource() {
  return SourcesLocalDataSourceImpl();
}

SourcesRemoteDataSource injectRemoteHttpDataSource() {
  return SourcesRemoteDataSourceHttpImpl(apiManager: injectApiManager());
}

// SourcesRemoteDataSource injectRemoteDioDataSource() {
//   return SourcesRemoteDataSourceDioImpl(apiManager: apiManager);
// }

ApiManager injectApiManager() {
  return ApiManager();
}

NewsRepository injectNewsRepository() {
  return NewsRepositoryImpl(
    newsRemoteDataSource: injectNewsRemoteDataSource(),
    newsLocalDataSource: injectNewsLocalDataSource(),
  );
}

NewsRemoteDataSource injectNewsRemoteDataSource() {
  return NewsRemoteDataSourceHttpImpl(apiManager: injectApiManager());
}

NewsLocalDataSource injectNewsLocalDataSource() {
  return NewsLocalDataSourceImpl();
}
