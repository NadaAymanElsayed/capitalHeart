
import '../entities/service.dart';

abstract class ServiceRepository {
  List<Service> getServices();
  List<InfoRowData> getInfoItems();
}
