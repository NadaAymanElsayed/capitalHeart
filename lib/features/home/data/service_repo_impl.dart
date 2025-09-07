import 'dart:developer';

import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../core/constant/assets/assets.dart';
import '../domian/entities/service.dart';
import '../domian/repo/service_repo.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  @override
  List<Service> getServices() {
    return [
      Service(
        backgroundColor: AppColors.orange1,
        image: AppAssets.service1,
        subtitle: "A BETTER LIFE",
        title: "Heart surgery",
        description: "Uniquely deploy cross-unit benefits with wireless testing procedures. "
            "Collaboratively build backward-compatible relationships whereas tactical paradigms.",
      ),
      Service(
        backgroundColor: AppColors.orange2,
        image: AppAssets.service2,
        subtitle: "GETTING A NEW CHANCE",
        title: "Valve prolapse",
        description: "Quickly incentivize impactful action items before tactical collaboration and idea-sharing. "
            "Monotonically engage intellectual capital through wireless opportunities.",
      ),
      Service(
        backgroundColor: AppColors.orange3,
        image: AppAssets.service3,
        subtitle: "SAVING LIVES",
        title: "Emergencies",
        description: "Globally harness multimedia based collaboration and idea-sharing with backend products. "
            "Continually whiteboard superior opportunities via covalent scenarios.",
      ),
      Service(
        backgroundColor: AppColors.orange4,
        image: AppAssets.service4,
        subtitle: "ONLINE CARE",
        title: "Virtual",
        description: "Get expert medical advice, video consultations, and digital prescriptions – all from the comfort "
            "of your home, anytime you need it.",
      ),
    ];
  }

  @override
  List<InfoRowData> getInfoItems() {
    return [
      InfoRowData(
        leadingImagePath: AppAssets.phone,
        subtitle: "24/7 EMERGENCY",
        title: "+20 155 777 2331",
      ),
      InfoRowData(
        leadingImagePath: AppAssets.location,
        subtitle: "OUR LOCATION",
        title: "Medical City, R2 District \n New Administrative Capital, Egypt",
      ),
      InfoRowData(
        leadingImagePath: AppAssets.heartS,
        subtitle: "DEDICATED DOCTOR",
        title: "Contact us to get a dedicated \n doctor for your issues.",
      ),
    ];
  }
}
