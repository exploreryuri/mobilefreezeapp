import '../../data/datasources/purpose_remote_ds.dart';
import '../../data/models/purpose_model.dart';
import '../../domain/repositories/purpose_repository.dart';

class PurposeRepositoryImpl implements PurposeRepository {
  final PurposeRemoteDS _ds;
  PurposeRepositoryImpl(this._ds);

  @override
  Future<List<PurposeModel>> list({int limit = 50, int offset = 0}) => _ds.list(limit, offset);
}
