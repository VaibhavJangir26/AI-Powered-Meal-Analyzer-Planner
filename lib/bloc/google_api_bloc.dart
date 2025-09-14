
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food/bloc/google_api_event.dart';
import '../service/google_api_service.dart';
import 'google_api_state.dart';

class GoogleApiBloc extends Bloc<GoogleApiEvent,GoogleApiState>{
  final GoogleApiService googleApiService;
  GoogleApiBloc({required this.googleApiService}) : super(GoogleApiInitial()){
    on<GetSuggestion>(getSuggestion);
  }

  List suggested = [];

  Future<void> getSuggestion(GetSuggestion event,Emitter<GoogleApiState> emit) async{
    try{
      if(suggested.isEmpty){
        emit(LoadingApiState());
        suggested = await googleApiService.getAnaysis();
        emit(LoadedApiState());
      }else{
        emit(LoadedApiState());
      }
    }catch(e){
      emit(ErrorState(msg: "something went wrong $e"));
    }
  }

}