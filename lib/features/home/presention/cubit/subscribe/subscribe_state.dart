import '../../../domian/entities/subscribe_item.dart';

abstract class SubscribeState {}

class SubscribeInitial extends SubscribeState {}

class SubscribeLoaded extends SubscribeState {
  final SubscribeItem subscribeItem;

  SubscribeLoaded(this.subscribeItem);
}
