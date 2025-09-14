
abstract class GoogleApiState{}

final class GoogleApiInitial extends GoogleApiState{}

final class LoadingApiState extends GoogleApiState{}

final class LoadedApiState extends GoogleApiState{}

final class ErrorState extends GoogleApiState{
  final String msg;
  ErrorState({required this.msg});
}