import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

import 'package:netflix_clone/common/utils.dart';

import 'package:netflix_clone/models/movie_detail_model.dart';
import 'package:netflix_clone/models/movie_model.dart';
import 'package:netflix_clone/models/movie_recommendation_mode.dart';
import 'package:netflix_clone/models/search_model.dart';
import 'package:netflix_clone/models/tv_series_model.dart';

const baseUrl = 'https://api.themoviedb.org/3/';
var key = '?api_key=$apiKey';

class ApiServices {

  static const Duration _timeout =
      Duration(seconds: 30);

  static const Map<String, String> _headers = {

    'Content-Type': 'application/json',

    'Authorization':
        'Bearer  eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI3NTAyYjhjMDMxYzc5NzkwZmU1YzBiNGY5NGZkNzcwZCIsInN1YiI6IjYzMmMxYjAyYmE0ODAyMDA4MTcyNjM5NSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.N1SoB26LWgsA33c-5X0DT5haVOD4CfWfRhwpDu9eGkc',
  };

  Future<Map<String, dynamic>> _getRequest(
    String endPoint, {

    Map<String, dynamic>? queryParams,
  }) async {

    try {

      final uri = Uri.parse(
        '$baseUrl$endPoint',
      ).replace(
        queryParameters: {
          'api_key': apiKey,
          ...?queryParams,
        },
      );

      log('REQUEST => $uri');

      final response = await http

          .get(
            uri,
            headers: _headers,
          )

          .timeout(_timeout);

      log(
        'STATUS CODE => ${response.statusCode}',
      );

      if (response.statusCode == 200) {

        return jsonDecode(response.body);

      } else {

        throw Exception(
          'Failed Request => '
          '${response.statusCode}\n'
          '${response.body}',
        );
      }

    } on TimeoutException {

      throw Exception(
        'Request Timeout',
      );

    } catch (e) {

      throw Exception(
        'API ERROR => $e',
      );
    }
  }

  Future<MovieModel> getUpcomingMovies() async {

    const endPoint = 'movie/upcoming';

    final data = await _getRequest(
      endPoint,
    );

    return MovieModel.fromJson(data);
  }

  Future<MovieModel> getNowPlayingMovies() async {

    const endPoint = 'movie/now_playing';

    final data = await _getRequest(
      endPoint,
    );

    return MovieModel.fromJson(data);
  }

  Future<MovieRecommendationsModel>
      getPopularMovies() async {

    const endPoint = 'movie/popular';

    final data = await _getRequest(
      endPoint,
    );

    return MovieRecommendationsModel
        .fromJson(data);
  }

  Future<TvSeriesModel>
      getTopRatedSeries() async {

    const endPoint =
        'tv/1396/recommendations';

    final data = await _getRequest(
      endPoint,
    );

    return TvSeriesModel.fromJson(data);
  }

  Future<MovieDetailModel>
      getMovieDetail(
    int movieId,
  ) async {

    final endPoint =
        'movie/$movieId';

    final data = await _getRequest(
      endPoint,
    );

    return MovieDetailModel.fromJson(data);
  }

  Future<MovieRecommendationsModel>
      getMovieRecommendations(
    int movieId,
  ) async {

    final endPoint =
        'movie/$movieId/recommendations';

    final data = await _getRequest(
      endPoint,
    );

    return MovieRecommendationsModel
        .fromJson(data);
  }

  Future<SearchModel>
      getSearchedMovie(
    String searchText,
  ) async {

    const endPoint =
        'search/movie';

    final data = await _getRequest(

      endPoint,

      queryParams: {
        'query': searchText,
      },
    );

    return SearchModel.fromJson(data);
  }
}