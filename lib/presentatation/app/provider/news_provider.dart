// presentation/providers/news_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:newasapp/presentatation/app/provider/news_state.dart';
import 'package:newasapp/services/news_services.dart';


// service provider
final newsServiceProvider = Provider<NewsServices>((ref) => NewsServices());

// state notifier provider
final newsProvider = StateNotifierProvider<NewsNotifier, NewsState>((ref) {
  return NewsNotifier(ref.watch(newsServiceProvider));
});

class NewsNotifier extends StateNotifier<NewsState> {
  final NewsServices _newsServices;

  NewsNotifier(this._newsServices) : super(const NewsState());

  Future<void> fetchNews() async {
    // set loading
    state = state.copyWith(status: NewsStatus.loading, errorMessage: null);

    try {
      final newsList = await _newsServices.fetchNews();
      state = state.copyWith(
        status:   NewsStatus.loaded,
        newsList: newsList,
      );
    } catch (e) {
      state = state.copyWith(
        status:       NewsStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  void clearNews() {
    state = const NewsState(); // reset to initial
  }
}