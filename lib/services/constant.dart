 import '../prefbox.dart';

// const root = 'http://192.168.1.6:118/api/';
// const root = 'http://192.168.1.131:8001/api/';

// local
//const root = 'http://45.64.8.46:118/api/';

// minda root
//const root = 'http://100.100.100.25/api/';

// const root = 'http://192.168.1.148:8000/api/';

 //live
//  const root= 'http://103.25.128.20/api/';
  const root= 'https://emitra.mindasilca.in/api/';

const headers = <String, String>{
  'Accept': 'Application/json',
  'Content-Type' : 'Application/json',
  'Authorization' : "Basic bW9iaWxlLWFuZHJvaWQ6c2VjcmV0"
};

Map<String, String> getHeaders() {
  final token = prefsBox.get("token");
  return {
    'Accept': 'Application/json',
    'Content-Type': 'Application/json',
    "Authorization": "Bearer $token"
  };
}

// Dealer = D088
// new user = KC00207
// Employee = E172440207

 //Prachi login - E1587 password - 123456
 //Deepak login - E1744 password - 123456