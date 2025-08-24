import 'package:bloc/bloc.dart';
import 'package:capital_heart/features/home/presention/cubit/service/service_state.dart';
import 'package:flutter/material.dart';
import '../../../domian/entities/service.dart';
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
