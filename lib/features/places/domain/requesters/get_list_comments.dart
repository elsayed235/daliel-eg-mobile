import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/comment_model/comment_model.dart';
import 'package:flutter_tdd/features/places/domain/entities/list_comments_params.dart';
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart';

class GetListComments extends Requester<List<CommentModel>> {
  late ListCommentsParams params ;
  @override
  Future<void> request({bool fromRemote = true}) async {
    var result = await getIt<PlacesRepository>().getListComments(params);
    result.when(
      isSuccess: (data) {
        successState(data!);
      },
      isError: (error) {
        failedState(
          error,
              () => request(fromRemote: fromRemote),
        );
      },
    );
  }

  void setLoadingState() {
    loadingState();
  }
}
