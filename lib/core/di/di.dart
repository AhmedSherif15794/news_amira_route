// di => Dependency Injection

// Sources View Model       => Sources Repository
// Sources Repository       => Sources source model
// Sources source model     => Api Manager

import 'package:news_amira_route/api/http_api_manager.dart';
import 'package:news_amira_route/data/repositories/categories/data_sources/local/impl/category_local_ds_impl.dart';
import 'package:news_amira_route/data/repositories/categories/repository/impl/category_repository_impl.dart';
import 'package:news_amira_route/data/repositories/news/data_sources/local/impl/news_local_data_source_impl.dart';
import 'package:news_amira_route/data/repositories/news/data_sources/local/news_local_data_source.dart';
import 'package:news_amira_route/data/repositories/news/data_sources/remote/impl/news_remote_data_source_impl.dart';
import 'package:news_amira_route/data/repositories/news/data_sources/remote/news_remote_data_source.dart';
import 'package:news_amira_route/data/repositories/news/repository/impl/news_repository_impl.dart';
import 'package:news_amira_route/data/repositories/news/repository/news_repository.dart';
import 'package:news_amira_route/data/repositories/sources/data_sources/local/impl/sources_local_data_source_impl.dart';
import 'package:news_amira_route/data/repositories/sources/data_sources/local/sources_local_data_source.dart';
import 'package:news_amira_route/data/repositories/sources/data_sources/remote/impl/sources_remote_data_source_impl.dart';
import 'package:news_amira_route/data/repositories/sources/data_sources/remote/sources_remote_data_source.dart';
import 'package:news_amira_route/data/repositories/sources/repository/impl/sources_repository_impl.dart';
import 'package:news_amira_route/data/repositories/sources/repository/sources_repository.dart';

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

HttpApiManager injectApiManager() {
  return HttpApiManager();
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

CategoryRepositoryImpl injectCategoryRepositry() {
  return CategoryRepositoryImpl(categoryLocalDS: injectCategoryLocalDS());
}

CategoryLocalDSImpl injectCategoryLocalDS() {
  return CategoryLocalDSImpl();
}
