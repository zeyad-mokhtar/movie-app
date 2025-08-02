// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/apis_service/apis_service.dart' as _i530;
import '../../data/repository_impl/browse_repository_impl.dart' as _i618;
import '../../data/repository_impl/home_repository_impl.dart' as _i505;
import '../../data/repository_impl/login_repository.dart' as _i255;
import '../../data/repository_impl/moviedetails_repository_impl.dart' as _i909;
import '../../data/repository_impl/profile_repository_impl.dart' as _i854;
import '../../data/repository_impl/register_repository.dart' as _i332;
import '../../data/repository_impl/search_repository_impl.dart' as _i613;
import '../../data/source_data_concrete/auth_source_data_contrect/login_source_data_local.dart'
    as _i660;
import '../../data/source_data_concrete/browse_data_source.dart' as _i902;
import '../../data/source_data_concrete/home_data_source.dart' as _i894;
import '../../data/source_data_concrete/login_source_data_remote.dart' as _i624;
import '../../data/source_data_concrete/moviedetails_data_source_contrect.dart'
    as _i465;
import '../../data/source_data_concrete/profile_data_source.dart' as _i287;
import '../../data/source_data_concrete/register_source_data.dart' as _i947;
import '../../data/source_data_concrete/search_data_source.dart' as _i362;
import '../../data/source_data_impl/browse_data_surce_api_impl.dart' as _i282;
import '../../data/source_data_impl/home_data_source_api_impl.dart' as _i1058;
import '../../data/source_data_impl/login_shared_prefs_local_datasource.dart';
import '../../data/source_data_impl/login_source_data_api.dart' as _i1045;
import '../../data/source_data_impl/moviedetails_data_souece_api_impl.dart'
    as _i1042;
import '../../data/source_data_impl/profile_data_source_api_impl.dart' as _i726;
import '../../data/source_data_impl/register_source_data_api.dart' as _i647;
import '../../data/source_data_impl/search_data_source_api_impl.dart' as _i356;
import '../../domain/repository_concrete/browse_repository.dart' as _i744;
import '../../domain/repository_concrete/home_repository.dart' as _i997;
import '../../domain/repository_concrete/login_repository.dart' as _i858;
import '../../domain/repository_concrete/moviedetails_repository.dart' as _i355;
import '../../domain/repository_concrete/profile_repository.dart' as _i876;
import '../../domain/repository_concrete/register_repository.dart' as _i578;
import '../../domain/repository_concrete/search_repository.dart' as _i378;
import '../../domain/use_cases/browse_usecase.dart' as _i435;
import '../../domain/use_cases/home_usecase.dart' as _i623;
import '../../domain/use_cases/login_usecase.dart' as _i645;
import '../../domain/use_cases/moviedetails_usecase.dart' as _i1023;
import '../../domain/use_cases/profile_usecase.dart' as _i109;
import '../../domain/use_cases/rgeister_usecase.dart' as _i948;
import '../../domain/use_cases/search_usecase.dart' as _i34;
import '../../presentation/view_model/browse_view_model.dart' as _i946;
import '../../presentation/view_model/home_view_model.dart' as _i544;
import '../../presentation/view_model/login_view_model.dart' as _i363;
import '../../presentation/view_model/movie_detils_view_model.dart' as _i907;
import '../../presentation/view_model/profile_view_model.dart' as _i151;
import '../../presentation/view_model/regester_view_model.dart' as _i599;
import '../../presentation/view_model/search_view_model.dart' as _i489;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i530.ApisService>(() => _i530.ApisService());
    gh.lazySingleton<_i660.LoginSourceDataLocal>(
        () => LoginSharedPrefsLocalDatasource());
    gh.factory<_i894.HomeTabDataSource>(() =>
        _i1058.HomeTabDataSourceApiImpl(apisService: gh<_i530.ApisService>()));
    gh.factory<_i287.ProfileDataSource>(() =>
        _i726.ProfileDataSourceApiImpl(apisService: gh<_i530.ApisService>()));
    gh.factory<_i947.RegisterSourceData>(() =>
        _i647.RegisterSourceDataApiImpl(apisService: gh<_i530.ApisService>()));
    gh.factory<_i876.ProfileRepository>(() => _i854.ProfileRepositoryImpl(
        profileDataSource: gh<_i287.ProfileDataSource>()));
    gh.factory<_i109.ProfileUseCase>(() =>
        _i109.ProfileUseCase(profileRepository: gh<_i876.ProfileRepository>()));
    gh.factory<_i465.MovieDetailsDataSource>(() =>
        _i1042.MovieDetailsDataSourceApiImpl(
            apisService: gh<_i530.ApisService>()));
    gh.factory<_i362.SearchDataSource>(() =>
        _i356.SearchDataSourceApiImpl(apisService: gh<_i530.ApisService>()));
    gh.factory<_i902.BrowseDataSource>(() =>
        _i282.BrowseDataSourceApiImpl(apisService: gh<_i530.ApisService>()));
    gh.factory<_i151.ProfileViewModel>(() =>
        _i151.ProfileViewModel(profileUseCase: gh<_i109.ProfileUseCase>()));
    gh.factory<_i624.LoginSourceData>(() =>
        _i1045.LoginSourceDataApiImpl(apisService: gh<_i530.ApisService>()));
    gh.factory<_i378.SearchRepository>(() => _i613.SearchRepositoryImpl(
        searchDataSource: gh<_i362.SearchDataSource>()));
    gh.factory<_i997.HomeTabRepository>(() => _i505.HomeTabRepositoryImpl(
        homeTabDataSource: gh<_i894.HomeTabDataSource>()));
    gh.factory<_i578.RegisterRepository>(() => _i332.RegisterRepositoryImpl(
        dataSource: gh<_i947.RegisterSourceData>()));
    gh.factory<_i948.RegisterUseCase>(() =>
        _i948.RegisterUseCase(repository: gh<_i578.RegisterRepository>()));
    gh.factory<_i34.SearchUseCase>(() =>
        _i34.SearchUseCase(searchRepository: gh<_i378.SearchRepository>()));
    gh.factory<_i355.MovieDetailsRepository>(() =>
        _i909.MovieDetailsRepositoryImpl(
            movieDetailsDataSource: gh<_i465.MovieDetailsDataSource>()));
    gh.factory<_i744.BrowseRepository>(() => _i618.BrowseRepositoryImpl(
        browseDataSource: gh<_i902.BrowseDataSource>()));
    gh.factory<_i489.SearchViewModel>(
        () => _i489.SearchViewModel(searchUseCase: gh<_i34.SearchUseCase>()));
    gh.factory<_i1023.MovieDetailsUseCase>(() => _i1023.MovieDetailsUseCase(
        repository: gh<_i355.MovieDetailsRepository>()));
    gh.factory<_i435.BrowseUseCase>(() =>
        _i435.BrowseUseCase(browseRepository: gh<_i744.BrowseRepository>()));
    gh.factory<_i858.LoginRepository>(() => _i255.LoginRepositoryImpl(
          loginSourceData: gh<_i624.LoginSourceData>(),
          loginSourceDataLocal: gh<_i660.LoginSourceDataLocal>(),
        ));
    gh.factory<_i645.LoginUseCase>(
        () => _i645.LoginUseCase(repository: gh<_i858.LoginRepository>()));
    gh.factory<_i623.HomeTabUseCase>(() =>
        _i623.HomeTabUseCase(homeTabRepository: gh<_i997.HomeTabRepository>()));
    gh.factory<_i599.RegesterViewModel>(() =>
        _i599.RegesterViewModel(registerUseCase: gh<_i948.RegisterUseCase>()));
    gh.factory<_i363.LoginViewModel>(
        () => _i363.LoginViewModel(loginUseCase: gh<_i645.LoginUseCase>()));
    gh.factory<_i544.HomeViewModel>(
        () => _i544.HomeViewModel(homeTabUseCase: gh<_i623.HomeTabUseCase>()));
    gh.factory<_i946.BrowseViewModel>(
        () => _i946.BrowseViewModel(browseUseCase: gh<_i435.BrowseUseCase>()));
    gh.factory<_i907.MovieDetailsViewModel>(() => _i907.MovieDetailsViewModel(
        movieDetailsUseCase: gh<_i1023.MovieDetailsUseCase>()));
    return this;
  }
}
