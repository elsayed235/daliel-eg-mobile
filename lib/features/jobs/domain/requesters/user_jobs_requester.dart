
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/jobs_list_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/repositories/jobs_repositories.dart';

class UserJobsRequester extends Requester<List<JobModel>>{

  late JobsListEntity params;

  UserJobsRequester({required this.params}){
    request(fromRemote: true);
    request();
  }
  @override
  Future<void> request({bool fromRemote = true, JobsListEntity?  params}) async {
    var result = await getIt<JobsRepositories>().getUserJob(params??this.params);
    result.when(
      isSuccess: (data) {
        successState(data!);
      },

      isError: (error) {
        failedState(error, () {
          request(fromRemote: fromRemote);
        });
      },
    );
  }

  void setLoadingState () => loadingState();
  void refresh()=> successState(data!);

}