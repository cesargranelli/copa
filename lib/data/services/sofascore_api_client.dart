import 'dart:convert';

import 'package:http/http.dart' as http;

/// Thin HTTP client for the sofascore endpoint used in the original Ionic
/// project (`https://www.sofascore.com/u-tournament/16/season/<id>/matches/round/<r>`).
class SofaScoreApiClient {
  SofaScoreApiClient({
    http.Client? httpClient,
    this.baseUrl = 'https://www.sofascore.com',
    this.tournamentId = 16,
    this.seasonId = 15586,
  }) : _client = httpClient ?? http.Client();

  final http.Client _client;
  final String baseUrl;
  final int tournamentId;
  final int seasonId;

  Future<Map<String, dynamic>> fetchRoundMatches(int round) async {
    final uri = Uri.parse(
        '$baseUrl/u-tournament/$tournamentId/season/$seasonId/matches/round/$round');
    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw Exception(
          'sofascore request failed: ${response.statusCode} ${response.reasonPhrase}');
    }
    return json.decode(response.body) as Map<String, dynamic>;
  }

  void dispose() => _client.close();
}
