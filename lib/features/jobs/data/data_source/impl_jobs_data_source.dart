// ignore_for_file: avoid_dynamic_calls

import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/jobs/data/data_source/jobs_data_source.dart';
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/add_job_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/jobs_list_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/update_job_entity.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: JobsDataSource)
class ImplJobsDataSource extends JobsDataSource {
  @override
  Future<MyResult<List<JobModel>>> getJobs(JobsListEntity params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.listJob,
      requestMethod: RequestMethod.post,
      responseType: ResType.list,
      refresh: params.refresh,
      requestBody: params.toMap(),
      responseKey: (data) => data["data"],
      toJsonFunc: (json) => List<JobModel>.from(json.map((x) => JobModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<JobModel>>()(model);
  }

  @override
  Future<MyResult<List<JobModel>>> getUserJob(JobsListEntity params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.userJobs,
      requestMethod: RequestMethod.post,
      responseType: ResType.list,
      refresh: params.refresh,
      requestBody: params.toMap(),
      responseKey: (data) => data["data"],
      toJsonFunc: (json) => List<JobModel>.from(json.map((x) => JobModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<JobModel>>()(model);
  }

  @override
  Future<MyResult<bool>> removeJob(String param) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.removeJob,
      requestMethod: RequestMethod.delete,
      requestBody: {"id": param},
      isFormData: true,
      responseType: ResType.type,
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<bool>> addJob(AddJobsEntity param) async{
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.addJob,
      requestMethod: RequestMethod.post,
      requestBody: param.toMap(),
      isFormData: true,
      responseType: ResType.type,
      showLoader: true,
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<bool>> updateJob(UpdateJobEntity param) async{
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.updateJob,
      requestMethod: RequestMethod.put,
      requestBody: param.toMap(),
      isFormData: true,
      responseType: ResType.type,
      showLoader: true,
    );
    return await GenericHttpImpl<bool>()(model);
  }
}
