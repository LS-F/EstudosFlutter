import 'dart:convert';
import 'package:playgroundflutter/model/get_menus_model.dart';
import 'package:http/http.dart' as http;

class ApiGetMenus {
    var request = http.Request('GET', Uri.parse('http://localhost:9971/rest/wsmenus'));      
    Future <List<GetMenus>>fGetMenus(String token) async{

        try{
            request.headers.addAll({
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $token',
                'tenantId':'99,01'
            });
            request.body = jsonEncode({});
            var response = await request.send();
            var responseBody = await http.Response.fromStream(response);

            if(response.statusCode != 200){
                print('fGetProds StastusCode: ${response.statusCode}');
                return [];
            }else{
                var json = jsonDecode(utf8.decode(responseBody.bodyBytes));

                List<GetMenus> Menus = [];
                for (var n in json) {
                  Menus.add(GetMenus.fromJson(n));
                }
                return Menus;
            }   
        }catch(e){
            print('fGetProds StastusCode: ${e.toString()}');
            return [ ];
        }
    }
}