// lib/features/recipes/data/datasources/purpose_remote_ds.dart
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import '../models/purpose_model.dart';

part 'purpose_remote_ds.g.dart';

@RestApi()
abstract class PurposeRemoteDS {
  factory PurposeRemoteDS(Dio dio, {String baseUrl}) = _PurposeRemoteDS;

  @GET('/api/purposes')
  Future<List<PurposeModel>> list(
    @Query('limit') int limit,
    @Query('offset') int offset,
  );
}
