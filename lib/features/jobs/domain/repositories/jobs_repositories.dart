

import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/add_job_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/jobs_list_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/update_job_entity.dart';

abstract class JobsRepositories{
  Future<MyResult<List<JobModel>>> getJobs(JobsListEntity params);
  Future<MyResult<List<JobModel>>> getUserJob(JobsListEntity params);
  Future<MyResult<bool>> removeJob(String param);
  Future<MyResult<bool>> addJob(AddJobsEntity param);
  Future<MyResult<bool>> updateJob(UpdateJobEntity param);



}