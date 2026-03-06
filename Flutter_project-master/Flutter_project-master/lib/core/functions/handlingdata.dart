import 'package:skin_fungus_ui_only/core/class/StatusRequest.dart';

handlingData(response){
  if(response is StatusRequest){
    return response;
  }else{
    return StatusRequest.success;
  }

}