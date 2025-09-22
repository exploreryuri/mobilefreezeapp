import '../../data/datasources/purpose_remote_ds.dart';
import '../../data/models/purpose_model.dart';

class PurposeCatalog {
  final PurposeRemoteDS ds;
  PurposeCatalog(this.ds);

  List<PurposeModel>? _all;
  Map<int, String> _byId = {};
  Map<int, String> get nameByIdMap => _byId;

  Future<void> ensureLoaded() async {
    if (_all != null) return;
    final list = await ds.list(200, 0);
    _all = list;
    _byId = { for (final p in list) p.id : p.name };
  }

  String? nameById(int id) => _byId[id];
}
