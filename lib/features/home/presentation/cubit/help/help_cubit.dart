
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../domian/entities/help_service.dart';
part 'help_state.dart';


class HelpCubit extends Cubit<HelpState> {
  HelpCubit()
      : super(
    HelpLoaded([
      HelpService(
        image: AppAssets.help1,
        title: "Heart surgery",
        description: "Interactively procrastinate high-payoff content without backward-compatible data.",
      ),
      HelpService(
        image: AppAssets.help2,
        title: "Heart transplant",
        description: "Globally incubate standards compliant channels before scalable benefits.",
      ),
      HelpService(
        image: AppAssets.help3,
        title: "Valve diseases",
        description: "Continually reintermediate integrated processes through technically sound intellectual capital.",
      ),
    ]),
  );
}




