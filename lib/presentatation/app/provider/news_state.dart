// domain/news_state.dart

import 'package:newasapp/model/news_model.dart';

enum NewsStatus { initial, loading, loaded, error }

class NewsState {
  final NewsStatus status;
  final List<NewsModel> newsList;
  final String? errorMessage;

  const NewsState({
    this.status = NewsStatus.initial,
    this.newsList = const [],        // empty list by default
    this.errorMessage,
  });

  NewsState copyWith({
    NewsStatus? status,
    List<NewsModel>? newsList,
    String? errorMessage,
  }) {
    return NewsState(
      status:       status       ?? this.status,
      newsList:     newsList     ?? this.newsList,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  bool get isLoading => status == NewsStatus.loading;
  bool get isLoaded  => status == NewsStatus.loaded;
  bool get hasError  => status == NewsStatus.error;
}