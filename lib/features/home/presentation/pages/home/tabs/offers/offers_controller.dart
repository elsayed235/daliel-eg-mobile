part of 'offers_imports.dart';
class OffersController {
  final GetOffersRequester _offersRequester = GetOffersRequester();

  OffersController(){
    getOffers();
  }

  Future<void> getOffers() async {
    _offersRequester.setLoadingState();
    _offersRequester.request(fromRemote: false);
    _offersRequester.request();
  }
}