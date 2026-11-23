
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/jobs/data/data_source/jobs_data_source.dart';
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/add_job_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/jobs_list_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/update_job_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/repositories/jobs_repositories.dart';
import 'package:injectable/injectable.dart';


@Injectable(as: JobsRepositories)
class ImplJobsRepositories extends JobsRepositories {
  var jobDataSource = getIt.get<JobsDataSource>();
  @override
  Future<MyResult<List<JobModel>>> getJobs(JobsListEntity params) {
    return jobDataSource.getJobs(params);
  }

  @override
  Future<MyResult<bool>> removeJob(String param) {
    return jobDataSource.removeJob(param);
  }

  @override
  Future<MyResult<List<JobModel>>> getUserJob(JobsListEntity params) {
    return jobDataSource.getUserJob(params);
  }

  @override
  Future<MyResult<bool>> addJob(AddJobsEntity param) {
    return jobDataSource.addJob(param);
  }

  @override
  Future<MyResult<bool>> updateJob(UpdateJobEntity param) {
    return jobDataSource.updateJob(param);
  }
}