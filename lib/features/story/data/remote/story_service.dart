import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:story_app/features/story/data/models/add_story/add_story_response.dart';
import 'package:story_app/features/story/data/models/all_story/all_stories_response.dart';
import 'package:story_app/features/story/data/models/detail_story/detail_story_response.dart';

class StoryService {
  static const _baseUrl = "https://story-api.dicoding.dev/v1";
  static const registerUrl = "$_baseUrl/register";
  static const loginUrl = "$_baseUrl/login";
  static const storiesUrl = "$_baseUrl/stories";

  Future<AllStoriesResponse> getAllStories({
    required String token,
    int page = 1,
    int size = 10,
  }) async {
    final uri = Uri.parse(storiesUrl).replace(
      queryParameters: {"page": page.toString(), "size": size.toString()},
    );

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
    double? lat,
    double? lon,
  }) async {
    final request = http.MultipartRequest('POST', Uri.parse(storiesUrl));
    request.headers['Authorization'] = 'Bearer $token';
    request.fields['description'] = description;
    if (lat != null) request.fields['lat'] = lat.toString();
    if (lon != null) request.fields['lon'] = lon.toString();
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
