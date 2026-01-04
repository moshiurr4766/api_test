// ignore_for_file: file_names, constant_identifier_names, non_constant_identifier_names, avoid_print

import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:api_test/core/global_widgets/app_snackbar.dart';
import 'package:api_test/core/local/local_data.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:http/http.dart' as http;


enum RequestMethod { GET, POST, PUT, PATCH, PUT_V2, MULTIPART, DELETE }

class NetworkConfig {
  Future ApiRequestHandler(
    RequestMethod method,
    url,
    json_body, {
    is_auth = false,
    imagePath = "",
    dataPathName = "data",
    filePathName = "image",
  }) async {
    if (await InternetConnectionChecker.instance.hasConnection) {
      var header = <String, String>{"Content-type": "application/json"};
      if (is_auth == true) {
        var localService = LocalService();
        String? token = await localService.getValue<String>(
          PreferenceKey.token,
        );
         header["Authorization"] = token!;
        // header["Authorization"] =
            // "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4YmQ0Mzk3MWY1NGNhZWQyYmZjZjg1NiIsImVtYWlsIjoiYWtvbmhhc2FuNjgwQGdtYWlsLmNvbSIsInJvbGUiOiJVU0VSIiwiaWF0IjoxNzU4NjA1MjU0LCJleHAiOjE3NjExOTcyNTR9.ojsaLuWHL-RERHMlHRbPTqCZ8BFJIPxd3fztGPCoixg";
        //"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4YWJmYmExMTFhNGJmY2NiNGQ1NWNkYiIsImVtYWlsIjoiYWRtaW5AZ21haWwuY29tIiwicm9sZSI6IkFETUlOIiwiY29tbW9uSWQiOiI2OGFiZmJhMTUwYTE3Zjc3ZjI1NWIxYzUiLCJpYXQiOjE3NTYxMDM0OTgsImV4cCI6MTc1ODY5NTQ5OH0.ly_zxx_QJrIDR28zHldu1OlwMUemVBKXhG-KDSN6yAM";
        // "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4YTZjNWFjMzFmMDYyMTVjNjRiNjg2YSIsImVtYWlsIjoicm9tZUBpZG9pZHJhdy5jb20iLCJyb2xlIjoiVVNFUiIsImlhdCI6MTc1NjM3MjQyMSwiZXhwIjoxNzU4OTY0NDIxfQ.YS9b_gZx5wFB41zoAtJoNhac8meKXBYTh7thrcdbndg";
      }
      if (method.name == RequestMethod.GET.name) {
        try {
          var req = await http.get(Uri.parse(url), headers: header);
          print(req.body);
          print(req.statusCode);
          if (req.statusCode == 200 || req.statusCode == 201) {
            return json.decode(req.body);
          }else if (req.statusCode == 400 || req.statusCode == 401) {
            return json.decode(req.body);
          } else {
            final data = json.decode(req.body); // decode to Map

            var errorMsg = data['message'] ?? 'Server Error';
          }
        } catch (e) {
          ShowError(e);
        }
      } else if (method.name == RequestMethod.POST.name) {
        try {
          var req = await http.post(
            Uri.parse(url),
            headers: header,
            body: json_body,
          );

          log("RESPONSE STATUS CODE : ${req.statusCode}");
          log("RESPONSE  BODY : ${req.body}");
          log("RESPONSE  HEADER : ${req.headers}");
          log("RESPONSE  URL : ${Uri.parse(url)}");


          if (req.statusCode == 200 || req.statusCode == 201) {
            return json.decode(req.body);
          }else if(req.statusCode == 400 || req.statusCode == 401){
            return json.decode(req.body);
          }else if(req.statusCode == 300 || req.statusCode == 308){
            return json.decode(req.body);
          } else if (req.statusCode == 500) {
            final data = json.decode(req.body); // decode to Map
            var errorMsg = data['message'] ?? 'Server Error';
            ShowError(errorMsg);
          } else {
            final data = json.decode(req.body); // decode to Map
            var errorMsg = data['message'] ?? 'Try again after some time';
            ShowError(errorMsg);
            // throw Exception('Try aging after some time');
          }
        } catch (e) {
          ShowError(e);
        }
      } else if (method.name == RequestMethod.PATCH.name) {
        try {
          var req = await http.patch(
            Uri.parse(url),
            headers: header,
            body: json_body,
          );
          print(req.statusCode);
          if (req.statusCode == 200 || req.statusCode == 201) {
            return json.decode(req.body);
          } else {
            final data = json.decode(req.body); // decode to Map
            var errorMsg = data['message'] ?? 'Server Error';
            ShowError(errorMsg);
          }
        } catch (e) {
          ShowError(e);
        }
      } else if (method.name == RequestMethod.PUT.name) {
        try {
          var req = await http.put(
            Uri.parse(url),
            headers: header,
            body: json_body,
          );
          print(req.statusCode);
          if (req.statusCode == 200 || req.statusCode == 201) {
            return json.decode(req.body);
          } else {
            final data = json.decode(req.body); // decode to Map
            var errorMsg = data['message'] ?? 'Server Error';
            ShowError(errorMsg);
          }
        } catch (e) {
          ShowError(e);
        }
      } else if (method.name == RequestMethod.MULTIPART.name) {
        // var localService = LocalService();
        // String? token = await localService.getValue<String>(
        //   PreferenceKey.token,
        // );

        String? token =
            "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4YmQ1NDc4Y2NiMDFmODBmY2YyYTU0MSIsImVtYWlsIjoiSm9saWUyQGhvdG1haWwuY29tIiwicm9sZSI6IlVTRVIiLCJpYXQiOjE3NTg5NDkzNTUsImV4cCI6MTc2MTU0MTM1NX0.EB3XvbmuE9ukr7lepMCM8ZicrQSJErJhRIi5UER5By8";

        try {
          var request = http.MultipartRequest(
            'POST',
            Uri.parse(url), // Adjust URL as needed
          );
          request.headers.addAll({
            'Accept': 'application/json',
            if (token != null) 'Authorization': token,
          });

          print("MULTIPART request URL: $url");
          print("MULTIPART dataPathName: $dataPathName");
          print("MULTIPART filePathName: $filePathName");
          print("MULTIPART json_body: $json_body");
          print("MULTIPART imagePath: $imagePath");

          request.fields['$dataPathName'] = json_body;
          if (imagePath.isNotEmpty) {
            File imageFile = File(imagePath);
            if (await imageFile.exists()) {
              request.files.add(
                await http.MultipartFile.fromPath(
                  '$filePathName',
                  imagePath,
                  filename: 'img_${DateTime.now().millisecondsSinceEpoch}.jpg',
                ),
              );
              log("Image file added to request: $imagePath");
            }
          }

          final streamedResponse = await request.send();
          final response = await http.Response.fromStream(streamedResponse);
          print("MULTIPART response status: ${response.statusCode}");
          print("MULTIPART response body: ${response.body}");

          if (response.statusCode == 200 || response.statusCode == 201) {
            return json.decode(response.body);
          } else {
            try {
              final data = json.decode(response.body);
              var errorMsg = data['message'] ?? 'Server Error';
              print("MULTIPART error: $errorMsg");
              ShowError(errorMsg);
            } catch (e) {
              print("MULTIPART error parsing response: $e");
              ShowError("Server Error");
            }
            return null;
          }
        } catch (e) {
          print("MULTIPART exception: $e");
          ShowError(e);
          return null;
        }
      } else if (method.name == RequestMethod.PUT_V2.name) {
        try {
          var request = http.MultipartRequest("PUT", Uri.parse(url));
          request.headers.addAll(header);

          if (json_body != null) {
            request.fields["data"] = json_body;
          }
          var streamedResponse = await request.send();
          var response = await http.Response.fromStream(streamedResponse);
          print("PUT response: ${response.statusCode}");
          print(response.body);
          if (response.statusCode == 200 || response.statusCode == 201) {
            return json.decode(response.body);
          } else {
            final data = json.decode(response.body); // decode to Map
            var errorMsg = data['message'] ?? 'Server Error';
            ShowError(errorMsg);
          }
        } catch (e) {
          ShowError(e);
        }
      } else if (method.name == RequestMethod.DELETE.name) {
        try {
          var req = await http.delete(Uri.parse(url), headers: header);

          print(req.statusCode);
          print(req);
          if (req.statusCode == 200) {
            return json.decode(req.body);
          } else {
            final data = json.decode(req.body); // decode to Map
            var errorMsg = data['message'] ?? 'Server Error';
            ShowError(errorMsg);
          }
        } catch (e) {
          ShowError(e);
        }
      }
    } else {
      Fluttertoast.showToast(msg: "Please Connect Internet");
    }
  }

  ShowError(msg) {
    AppSnackbar.show(message: msg.toString(), isSuccess: false);
  }
}
