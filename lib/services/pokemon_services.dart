import 'package:lab_flutter/data/models/pokemon_detail.dart';
import 'package:lab_flutter/data/models/pokemon_list_item.dart';
import 'package:lab_flutter/data/models/pokemon_list_response.dart';
import 'package:lab_flutter/services/interceptor_htttp.dart';

class PokemonServices {
  final InterceptorHtttp _apiClient = InterceptorHtttp();

  Future<PokemonListResponse?> getAllPokemon({
    required int limit,
    required int offset,
  }) async {
    final response = await _apiClient.request(
      'GET',
      '',
      null,
      queryParameters: {'limit': limit.toString(), 'offset': offset.toString()},
    );

    if (response == null) return null;
    final results = (response['results'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(PokemonListItem.fromJson)
        .toList();
    return PokemonListResponse(
      count: response['count'] as int? ?? 0,
      results: results,
    );
  }

  Future<PokemonDetail?> getPokemonDetail(
    String idOrName, {
    bool silentNotFound = false,
  }) async {
    final response = await _apiClient.request(
      'GET',
      '/${idOrName.toLowerCase()}',
      null,
      silentStatusCodes: silentNotFound ? {404} : const <int>{},
    );
    if (response == null) return null;
    return PokemonDetail.fromJson(response);
  }
}
