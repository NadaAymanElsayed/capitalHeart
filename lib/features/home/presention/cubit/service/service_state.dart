import 'dart:developer';

import 'package:flutter/material.dart';

import '../../../domian/entities/service.dart';

@immutable
abstract class ServiceState {}

class ServiceInitial extends ServiceState {}

class ServiceLoaded extends ServiceState {
  final List<Service> services;
  final List<InfoRowData> infoItems;

  ServiceLoaded({
    required this.services,
    required this.infoItems,
  });
}

