import '../../data/models/purpose_model.dart';

abstract class PurposeRepository {
  Future<List<PurposeModel>> list({int limit, int offset});
}
