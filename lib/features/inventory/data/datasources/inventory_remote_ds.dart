import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import '../models/inventory_item_model.dart';

part 'inventory_remote_ds.g.dart';

@RestApi()
abstract class InventoryRemoteDS {
  factory InventoryRemoteDS(Dio dio, {String baseUrl}) = _InventoryRemoteDS;

  @GET('/api/my/products/')
  Future<List<InventoryItemModel>> list(@Query('limit') int limit, @Query('offset') int offset);

  @POST('/api/my/products/')
  Future<InventoryItemModel> add(@Body() Map<String, dynamic> body);

  @PUT('/api/my/products/{id}/')
  Future<InventoryItemModel> update(@Path('id') int id, @Body() Map<String, dynamic> body);

  @DELETE('/api/my/products/{id}/')
  Future<void> delete(@Path('id') int id);
}
