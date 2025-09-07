import 'package:capital_heart/features/home/presentation/cubit/subscribe/subscribe_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domian/entities/subscribe_item.dart';

class SubscribeCubit extends Cubit<SubscribeState> {
  SubscribeCubit() : super(SubscribeInitial());

  void loadSubscribeData() {
    final item = SubscribeItem(
      title: "GET THE NOTIFICATION",
      description: "Sign up for Medicare newsletter to receive all the new offers and\ndiscounts from Medicare clinic. Discounts are only valid for\nour newsletter subscribers.",
    );

    emit(SubscribeLoaded(item));
  }
}
