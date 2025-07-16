import 'package:movie/domain/repository_concrete/browse_repository.dart';

class BrowseUseCase {
  BrowseRepository browseRepository;

  BrowseUseCase({required this.browseRepository});

  invoke(String genre) async {
    return await browseRepository.browseMovie(genre);
  }
}
