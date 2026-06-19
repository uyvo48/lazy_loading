part of 'dragonball_bloc.dart';

@immutable
sealed class DragonBallEvent {}

class GetDragonBallCharactersEvent extends DragonBallEvent {
  final int page;

  GetDragonBallCharactersEvent({required this.page});
}

class RefreshDragonBallCharactersEvent extends DragonBallEvent {}
