import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:story_app/data/model/auth/login_response.dart';
import 'package:story_app/data/model/auth/register_response.dart';
import 'package:story_app/data/model/story/add_story_response.dart';
import 'package:story_app/data/model/story/all_stories_response.dart';
import 'package:story_app/data/model/story/detail_story_response.dart';

class HttpService {
  static const _baseUrl = "https://story-api.dicoding.dev/v1";
  static const registerUrl = "$_baseUrl/register";
  static const loginUrl = "$_baseUrl/login";
  static const storiesUrl = "$_baseUrl/stories";

  Future<RegisterResponse> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(registerUrl),
      body: {"name": name, "email": email, "password": password},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return RegisterResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to register: ${response.statusCode}");
    }
  }

  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(loginUrl),
      body: {"email": email, "password": password},
    );

    if (response.statusCode == 200) {
      return LoginResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to login: ${response.statusCode}");
    }
  }

  Future<AllStoriesResponse> getAllStories({required String token}) async {
    final uri = Uri.parse(storiesUrl);
    final response = await http.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return AllStoriesResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to get stories: ${response.statusCode}");
    }
  }

  Future<DetailStoryResponse> getStoryDetail({
    required String token,
    required String storyId,
  }) async {
    final uri = Uri.parse("$storiesUrl/$storyId");
    final response = await http.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return DetailStoryResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to get story detail: ${response.statusCode}");
    }
  }

  Future<AddStoryResponse> addStory({
    required String token,
    required String description,
    required File photo,
  }) async {
    final request = http.MultipartRequest('POST', Uri.parse(storiesUrl));
    request.headers['Authorization'] = 'Bearer $token';
    request.fields['description'] = description;
    request.files.add(await http.MultipartFile.fromPath('photo', photo.path));

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AddStoryResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add story: ${response.statusCode}');
    }
  }
}
