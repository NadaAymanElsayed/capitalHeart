import 'package:bloc/bloc.dart';
import 'package:capital_heart/features/home/presentation/cubit/service/service_state.dart';
import '../../../domian/repo/service_repo.dart';


class ServiceCubit extends Cubit<ServiceState> {
  final ServiceRepository repository;

  ServiceCubit(this.repository) : super(ServiceInitial());

  void fetchServices() {
    final services = repository.getServices();
    final infoItems = repository.getInfoItems();
    emit(ServiceLoaded(services: services, infoItems: infoItems));
  }
}
