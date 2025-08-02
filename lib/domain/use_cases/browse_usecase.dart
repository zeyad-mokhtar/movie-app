import 'package:injectable/injectable.dart';
import 'package:movie/domain/repository_concrete/browse_repository.dart';
@injectable
class BrowseUseCase {
  BrowseRepository browseRepository;
@factoryMethod
  BrowseUseCase({required this.browseRepository});

  invoke(String genre) async {
    return await browseRepository.browseMovie(genre);
  }
}
