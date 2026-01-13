import 'dart:developer';


import 'package:api_test/core/network_caller/endpoints.dart';
import 'package:api_test/core/network_caller/network_config.dart';
import 'package:api_test/feature/get_call.dart/notification_model.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController{
  final NetworkConfig _networkConfig = NetworkConfig();
  final RxList<NotificationModel> notifications = <NotificationModel>[].obs;
  final RxBool isLoading = false.obs;


  @override
  void onInit(){
    super.onInit();
    getNotifications();
  }

  //Get Notification 
  Future<bool> getNotifications() async{
    try{
      isLoading.value=true;
      final response= await _networkConfig.ApiRequestHandler(RequestMethod.GET,Urls.notification,{},is_auth: true);

      if(response != null && response["success"]== true){
        notifications.value = List<NotificationModel>.from(response["data"].map((e)=> NotificationModel.fromJson(e)));
        log(  "get notification success ${response["message"]}");
        return true;
      }else{
        log("get notification failed ${response["message"]}");
        return false;
      }

    }catch(e){
     log("get notification failed $e");
      return false;
    }finally{
      isLoading.value = false;
    }
  }

  Future<bool> getSingleNotificaion(String id) async{
    try{
      final response = await _networkConfig.ApiRequestHandler(RequestMethod.GET, "${Urls.singleNotification}/$id",{},is_auth: true);
      if(response !=null && response["sucess"]== true){
        await getNotifications();
        log("get single notification success ${response["message"]}");
        return true;
      }else{
        log("get single notification failed ${response["message"]}");
        return Future.value(false);
      }

    }catch(e){
      log("get single notification failed $e");
      return Future.value(false);
    }
  }

}