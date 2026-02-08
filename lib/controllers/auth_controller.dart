import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:logging/logging.dart';
import 'package:ride_share/common/widgets/custom_snackbar.dart';
import 'package:ride_share/services/storage_service.dart';
import 'package:ride_share/utils/constants/api_endpoints.dart';
import 'package:shared_preferences/shared_preferences.dart';


final logger = Logger('AuthController');

class AuthController {  
  // method to login users
  static Future<Map<String, dynamic>?> login(String username, String password) async {
    await dotenv.load(); // Load .env file
    final url = Uri.parse(ApiConstants.login);
    var isLoading = false.obs;

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'username': username,
          'password': password,
        },
      ).timeout(Duration(minutes: 3));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final accessToken = data['access_token'];
        return {'access_token': accessToken};

      } else {
        return null;
      }
    } on TimeoutException catch(timeoutError) {
      isLoading(false);
      throw Exception('$timeoutError');
    } on http.ClientException catch(e) {
      throw Exception('$e');
    } catch (e) {
      logger.shout('[Auth Error]: $e');
      return null; 
    } finally {
      Get.offNamed('/login');
    }
  }


  static Future<Map<String, dynamic>?> signup(
      String firstName,
      String lastName,
      String username,
      String email,
      String mobileNumber,
      String gender,
      String password,
      File? profileImage,
      ) async {

    try {

      /// 🔥 Step 1 — Create user in Firebase Auth
      UserCredential userCredential =
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      User? user = userCredential.user;

      if (user == null) {
        throw Exception("User creation failed");
      }

      String? imageUrl;

      /// 🔥 Step 2 — Upload Profile Image to Firebase Storage
      if (profileImage != null) {
        final ref = FirebaseStorage.instance
            .ref()
            .child('users')
            .child(user.uid)
            .child('profile.jpg');

        await ref.putFile(profileImage);
        imageUrl = await ref.getDownloadURL();
      }

      /// 🔥 Step 3 — Prepare User Data
      Map<String, dynamic> userData = {
        "uid": user.uid,
        "first_name": firstName,
        "last_name": lastName,
        "username": username,
        "email": email,
        "mobile_number": mobileNumber,
        "gender": gender,
        "profile_image": imageUrl ?? "",
        "created_at": FieldValue.serverTimestamp(),
      };

      /// 🔥 Step 4 — Save Data to Firestore
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)   // you can also use email if you want
          .set(userData);

      /// 🔥 Step 5 — Success Snackbar
      SnackbarUtils.showSnackbar(
        title: 'Wohoo! 🥳🥳',
        message: "Account created successfully!",
        contentType: ContentType.success,
      );

      return userData;

    }

    /// ❌ Firebase Auth Errors
    on FirebaseAuthException catch (e) {

      String message = "Signup failed";

      if (e.code == 'email-already-in-use') {
        message = "Email already registered";
      } else if (e.code == 'weak-password') {
        message = "Password is too weak";
      }

      SnackbarUtils.showSnackbar(
        title: 'Oh no! 😢',
        message: message,
        contentType: ContentType.failure,
      );

      return null;
    }

    catch (e) {
      logger.shout('[Signup Error]: $e');
      return null;
    }
  }

  // method to logout a signed in user
  Future<void> logout() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');    // get access token
      

      if (token == null) {
        return Get.offAllNamed('/login');       // Remove all routes and navigate to login
      }

      // Make the logout request
      final response = await http.post(
        Uri.parse(ApiConstants.logout),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        // Logout successful, clear user info
        await StorageService.clearUserInfo();
        Get.offAllNamed('/login');        // Remove all routes and navigate to login
      } else {
        // Handle logout failure
        final Map<String, dynamic> responseBody = json.decode(response.body);
        SnackbarUtils.showSnackbar(title: 'Oh snap! 😔', message: "${responseBody['detail']}", contentType: ContentType.failure);

      }
    } catch (e) {
      SnackbarUtils.showSnackbar(title: 'Oh snap! 😔', message: "$e", contentType: ContentType.failure);

    }
  }
}
