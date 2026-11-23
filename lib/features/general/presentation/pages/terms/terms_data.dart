part of 'terms_imports.dart';

class TermsController {
  final GetAboutUsRequester requester = GetAboutUsRequester();
  Future<void> getAboutUs()async {
    requester.setLoadingState();
    await requester.request();
  }
}