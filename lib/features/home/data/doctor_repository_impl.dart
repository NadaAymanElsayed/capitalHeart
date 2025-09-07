

import '../../../core/constant/assets/assets.dart';
import '../domian/entities/doctor.dart';

class DoctorRepositoryImpl {
  List<Doctor> getDoctors() {
    return [
      Doctor(
        image: AppAssets.doc1,
        smallImage: AppAssets.icondrwalid,
        name: "Walid Hishalawy",
        description: "Podcasting operational change management inside of workflows to establish a framework.\n ",
        title: 'FOUNDER / CHIEF SURGEON',
        isAdjusted: true,
      ),
      Doctor(
        image: AppAssets.doc2,
        smallImage: AppAssets.icondrs,
        name: "Anna Wilson",
        description: "Quickly disseminate superior deliverables whereas web-enabled applications. Quickly drive clicks-and-mortar catalysts.",
        title: 'ASSISTANT SURGEON',
        isAdjusted: true,
      ),
      Doctor(
        image: AppAssets.doc3,
        smallImage: AppAssets.icondrwalid,
        name: "Peggie Cannon",
        description: "Seamlessly visualize quality intellectual capital without superior collaboration and installed base portals.",
        title: 'LEAD NURSE',
        isAdjusted: false,
      ),
      Doctor(
        image: AppAssets.doc4,
        smallImage: AppAssets.icondrwalid,
        name: "Hubert Jackson",
        description: "Energistically scale future-proof core competencies vis-a-vis impactful experiences with optimal networks.\n ",
        title: 'NURSE',
        isAdjusted: false,
      ),
    ];
  }
}



