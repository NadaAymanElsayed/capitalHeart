import '../entities/stat.dart';

class StatRepository {
  List<Stat> getStats() {
    return [
      Stat(
        title: "10K+",
        subtitle: "VISITORS",
        description: "Visitors welcomed, reflecting our community’s trust in our care.",
      ),
      Stat(
        title: "95%",
        subtitle: "HEALING SUCCESS",
        description: "Progressively maintain extensive infomediaries via extensible niches.",
      ),
      Stat(
        title: "500+",
        subtitle: "PATIENTS SERVED",
        description: "Proactively fabricate one-to-one materials via effective e-business.",
      ),
      Stat(
        title: "15+",
        subtitle: "CERTIFICATES & AWARDS",
        description: "Objectively innovate empowered manufactured products whereas parallel platforms.",
      ),
      Stat(
        title: "20+",
        subtitle: "YEARS OF EXPERIENCE",
        description: "Dynamically reinvent market-driven opportunities and ubiquitous interfaces.",
      ),
    ];
  }
}