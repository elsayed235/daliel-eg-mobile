

import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/jobs_list_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/repositories/jobs_repositories.dart';

class JobsListRequester extends Requester<List<JobModel>> {

  late JobsListEntity params;

  JobsListRequester({required this.params}){
    request(fromRemote: false);
    request();
  }

  @override
  Future<void> request({bool fromRemote = true, JobsListEntity?  params}) async {
    var result = await getIt<JobsRepositories>().getJobs(params??this.params);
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