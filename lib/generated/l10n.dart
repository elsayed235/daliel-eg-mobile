// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `TRY AGAIN`
  String get tryAgain {
    return Intl.message(
      'TRY AGAIN',
      name: 'tryAgain',
      desc: '',
      args: [],
    );
  }

  /// `INTERNAL SERVER ERROR`
  String get error_internal_server {
    return Intl.message(
      'INTERNAL SERVER ERROR',
      name: 'error_internal_server',
      desc: '',
      args: [],
    );
  }

  /// `BAD REQUEST`
  String get error_BadRequest_Error {
    return Intl.message(
      'BAD REQUEST',
      name: 'error_BadRequest_Error',
      desc: '',
      args: [],
    );
  }

  /// `No result found`
  String get error_NotFound_Error {
    return Intl.message(
      'No result found',
      name: 'error_NotFound_Error',
      desc: '',
      args: [],
    );
  }

  /// `TIME OUT`
  String get error_Timeout_Error {
    return Intl.message(
      'TIME OUT',
      name: 'error_Timeout_Error',
      desc: '',
      args: [],
    );
  }

  /// `AN UNEXPECTED ERROR OCCURRED`
  String get error_general {
    return Intl.message(
      'AN UNEXPECTED ERROR OCCURRED',
      name: 'error_general',
      desc: '',
      args: [],
    );
  }

  /// `Successfully Logged in`
  String get successfully_Logged_in {
    return Intl.message(
      'Successfully Logged in',
      name: 'successfully_Logged_in',
      desc: '',
      args: [],
    );
  }

  /// `UNAUTHORIZED`
  String get error_Unauthorized_Error {
    return Intl.message(
      'UNAUTHORIZED',
      name: 'error_Unauthorized_Error',
      desc: '',
      args: [],
    );
  }

  /// `Please verify your login information`
  String get Invalid_login_data {
    return Intl.message(
      'Please verify your login information',
      name: 'Invalid_login_data',
      desc: '',
      args: [],
    );
  }

  /// `YOU DO NOT HAVE PRIVILEGE`
  String get error_forbidden_error {
    return Intl.message(
      'YOU DO NOT HAVE PRIVILEGE',
      name: 'error_forbidden_error',
      desc: '',
      args: [],
    );
  }

  /// `An error occurred during the connection`
  String get error_connection {
    return Intl.message(
      'An error occurred during the connection',
      name: 'error_connection',
      desc: '',
      args: [],
    );
  }

  /// `Connection error`
  String get error_connection_lost {
    return Intl.message(
      'Connection error',
      name: 'error_connection_lost',
      desc: '',
      args: [],
    );
  }

  /// `The connection is interrupted`
  String get error_cancel_token {
    return Intl.message(
      'The connection is interrupted',
      name: 'error_cancel_token',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get error_confirm_password {
    return Intl.message(
      'Passwords do not match',
      name: 'error_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Please enter this field`
  String get fillField {
    return Intl.message(
      'Please enter this field',
      name: 'fillField',
      desc: '',
      args: [],
    );
  }

  /// `Please enter at least 6 letters or numbers`
  String get passValidation {
    return Intl.message(
      'Please enter at least 6 letters or numbers',
      name: 'passValidation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get mailValidation {
    return Intl.message(
      'Please enter a valid email',
      name: 'mailValidation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid mobile phone`
  String get phoneValidation {
    return Intl.message(
      'Please enter a valid mobile phone',
      name: 'phoneValidation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the password identical`
  String get confirmValidation {
    return Intl.message(
      'Please enter the password identical',
      name: 'confirmValidation',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the address`
  String get AddressValidation {
    return Intl.message(
      'Please enter the address',
      name: 'AddressValidation',
      desc: '',
      args: [],
    );
  }

  /// `Should be more than 8 and less than 30`
  String get nameValidation {
    return Intl.message(
      'Should be more than 8 and less than 30',
      name: 'nameValidation',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection`
  String get error_socket {
    return Intl.message(
      'No internet connection',
      name: 'error_socket',
      desc: '',
      args: [],
    );
  }

  /// `Conflict error`
  String get error_conflict {
    return Intl.message(
      'Conflict error',
      name: 'error_conflict',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get app_cancel {
    return Intl.message(
      'Cancel',
      name: 'app_cancel',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get app_confirm {
    return Intl.message(
      'Confirm',
      name: 'app_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get label_logout {
    return Intl.message(
      'Logout',
      name: 'label_logout',
      desc: '',
      args: [],
    );
  }

  /// `Change language`
  String get label_change_language {
    return Intl.message(
      'Change language',
      name: 'label_change_language',
      desc: '',
      args: [],
    );
  }

  /// `Choose language`
  String get label_choose_language {
    return Intl.message(
      'Choose language',
      name: 'label_choose_language',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get label_app_language {
    return Intl.message(
      'Language',
      name: 'label_app_language',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get label_Login {
    return Intl.message(
      'Login',
      name: 'label_Login',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get label_register {
    return Intl.message(
      'Register',
      name: 'label_register',
      desc: '',
      args: [],
    );
  }

  /// `Forget password?`
  String get label_forget_pass {
    return Intl.message(
      'Forget password?',
      name: 'label_forget_pass',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get label_phone {
    return Intl.message(
      'Phone',
      name: 'label_phone',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get label_email {
    return Intl.message(
      'Email',
      name: 'label_email',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get label_password {
    return Intl.message(
      'Password',
      name: 'label_password',
      desc: '',
      args: [],
    );
  }

  /// `Full name`
  String get label_full_name {
    return Intl.message(
      'Full name',
      name: 'label_full_name',
      desc: '',
      args: [],
    );
  }

  /// `Confirm password`
  String get label_confirm_password {
    return Intl.message(
      'Confirm password',
      name: 'label_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get something_went_wrong {
    return Intl.message(
      'Something went wrong',
      name: 'something_went_wrong',
      desc: '',
      args: [],
    );
  }

  /// `Loading…`
  String get loadingText {
    return Intl.message(
      'Loading…',
      name: 'loadingText',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message(
      'Done',
      name: 'done',
      desc: '',
      args: [],
    );
  }

  /// `Add new item`
  String get add_new_item {
    return Intl.message(
      'Add new item',
      name: 'add_new_item',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message(
      'Save',
      name: 'save',
      desc: '',
      args: [],
    );
  }

  /// `Failure Actions`
  String get failureActions {
    return Intl.message(
      'Failure Actions',
      name: 'failureActions',
      desc: '',
      args: [],
    );
  }

  /// `Access denied`
  String get access_denied {
    return Intl.message(
      'Access denied',
      name: 'access_denied',
      desc: '',
      args: [],
    );
  }

  /// `Camera`
  String get camera {
    return Intl.message(
      'Camera',
      name: 'camera',
      desc: '',
      args: [],
    );
  }

  /// `Pick`
  String get pick {
    return Intl.message(
      'Pick',
      name: 'pick',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message(
      'Retry',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message(
      'Description',
      name: 'description',
      desc: '',
      args: [],
    );
  }

  /// `Files size must be less than {MB} MB, {files}`
  String size_more_than_mg_error(Object MB, Object files) {
    return Intl.message(
      'Files size must be less than $MB MB, $files',
      name: 'size_more_than_mg_error',
      desc: '',
      args: [MB, files],
    );
  }

  /// `No internet connection`
  String get no_internet_connection {
    return Intl.message(
      'No internet connection',
      name: 'no_internet_connection',
      desc: '',
      args: [],
    );
  }

  /// `The connection is slow — please try again`
  String get connection_slow {
    return Intl.message(
      'The connection is slow — please try again',
      name: 'connection_slow',
      desc: '',
      args: [],
    );
  }

  /// `We could not load this`
  String get couldnt_load {
    return Intl.message(
      'We could not load this',
      name: 'couldnt_load',
      desc: '',
      args: [],
    );
  }

  /// `Internet connected`
  String get internet_connected {
    return Intl.message(
      'Internet connected',
      name: 'internet_connected',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get popularCats {
    return Intl.message(
      'Categories',
      name: 'popularCats',
      desc: '',
      args: [],
    );
  }

  /// `Hot Deals`
  String get hotDeals {
    return Intl.message(
      'Hot Deals',
      name: 'hotDeals',
      desc: '',
      args: [],
    );
  }

  /// `Recently Added`
  String get recently_added {
    return Intl.message(
      'Recently Added',
      name: 'recently_added',
      desc: '',
      args: [],
    );
  }

  /// `Special Places`
  String get special {
    return Intl.message(
      'Special Places',
      name: 'special',
      desc: '',
      args: [],
    );
  }

  /// `Top 20 Places`
  String get top_rating {
    return Intl.message(
      'Top 20 Places',
      name: 'top_rating',
      desc: '',
      args: [],
    );
  }

  /// `Buy and Sell`
  String get buy_and_sell {
    return Intl.message(
      'Buy and Sell',
      name: 'buy_and_sell',
      desc: '',
      args: [],
    );
  }

  /// `Offers`
  String get offers {
    return Intl.message(
      'Offers',
      name: 'offers',
      desc: '',
      args: [],
    );
  }

  /// `open : `
  String get open {
    return Intl.message(
      'open : ',
      name: 'open',
      desc: '',
      args: [],
    );
  }

  /// `Reviews`
  String get reviews {
    return Intl.message(
      'Reviews',
      name: 'reviews',
      desc: '',
      args: [],
    );
  }

  /// `Images`
  String get images {
    return Intl.message(
      'Images',
      name: 'images',
      desc: '',
      args: [],
    );
  }

  /// `Stars`
  String get stars {
    return Intl.message(
      'Stars',
      name: 'stars',
      desc: '',
      args: [],
    );
  }

  /// `Rates`
  String get rates {
    return Intl.message(
      'Rates',
      name: 'rates',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get details {
    return Intl.message(
      'Details',
      name: 'details',
      desc: '',
      args: [],
    );
  }

  /// `No Offers`
  String get noOffers {
    return Intl.message(
      'No Offers',
      name: 'noOffers',
      desc: '',
      args: [],
    );
  }

  /// `No Reviews`
  String get noReviews {
    return Intl.message(
      'No Reviews',
      name: 'noReviews',
      desc: '',
      args: [],
    );
  }

  /// `No Images`
  String get noImages {
    return Intl.message(
      'No Images',
      name: 'noImages',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `No Data`
  String get no_data {
    return Intl.message(
      'No Data',
      name: 'no_data',
      desc: '',
      args: [],
    );
  }

  /// `Old password`
  String get old_password {
    return Intl.message(
      'Old password',
      name: 'old_password',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get new_password {
    return Intl.message(
      'New password',
      name: 'new_password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm new password`
  String get confirm_new_password {
    return Intl.message(
      'Confirm new password',
      name: 'confirm_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Change password`
  String get change_password {
    return Intl.message(
      'Change password',
      name: 'change_password',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phone {
    return Intl.message(
      'Phone Number',
      name: 'phone',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continue_to {
    return Intl.message(
      'Continue',
      name: 'continue_to',
      desc: '',
      args: [],
    );
  }

  /// `Reset your password`
  String get reset_pass {
    return Intl.message(
      'Reset your password',
      name: 'reset_pass',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to Your city guide `
  String get welcome {
    return Intl.message(
      'Welcome to Your city guide ',
      name: 'welcome',
      desc: '',
      args: [],
    );
  }

  /// `Login with Phone`
  String get login_with_phone {
    return Intl.message(
      'Login with Phone',
      name: 'login_with_phone',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account Yet`
  String get dontHaveAcc {
    return Intl.message(
      'Don\'t have an account Yet',
      name: 'dontHaveAcc',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get en {
    return Intl.message(
      'English',
      name: 'en',
      desc: '',
      args: [],
    );
  }

  /// `Support`
  String get support {
    return Intl.message(
      'Support',
      name: 'support',
      desc: '',
      args: [],
    );
  }

  /// `FAQ`
  String get FAQ {
    return Intl.message(
      'FAQ',
      name: 'FAQ',
      desc: '',
      args: [],
    );
  }

  /// `Forget your password ?`
  String get forgetPass {
    return Intl.message(
      'Forget your password ?',
      name: 'forgetPass',
      desc: '',
      args: [],
    );
  }

  /// `Or use one of the following`
  String get useOneOfTheFollowing {
    return Intl.message(
      'Or use one of the following',
      name: 'useOneOfTheFollowing',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Facebook`
  String get continueWith {
    return Intl.message(
      'Continue with Facebook',
      name: 'continueWith',
      desc: '',
      args: [],
    );
  }

  /// `Login Successful`
  String get loginSuccess {
    return Intl.message(
      'Login Successful',
      name: 'loginSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get createAccount {
    return Intl.message(
      'Create Account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get gender {
    return Intl.message(
      'Gender',
      name: 'gender',
      desc: '',
      args: [],
    );
  }

  /// `Register Successful`
  String get registerSuccessful {
    return Intl.message(
      'Register Successful',
      name: 'registerSuccessful',
      desc: '',
      args: [],
    );
  }

  /// `Set Password`
  String get setPassword {
    return Intl.message(
      'Set Password',
      name: 'setPassword',
      desc: '',
      args: [],
    );
  }

  /// `Repeat new password`
  String get repeatNewPass {
    return Intl.message(
      'Repeat new password',
      name: 'repeatNewPass',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message(
      'Name',
      name: 'name',
      desc: '',
      args: [],
    );
  }

  /// `Mobile Number`
  String get mobile_number {
    return Intl.message(
      'Mobile Number',
      name: 'mobile_number',
      desc: '',
      args: [],
    );
  }

  /// `Email Address`
  String get email {
    return Intl.message(
      'Email Address',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Map`
  String get map {
    return Intl.message(
      'Map',
      name: 'map',
      desc: '',
      args: [],
    );
  }

  /// `List`
  String get appSort {
    return Intl.message(
      'List',
      name: 'appSort',
      desc: '',
      args: [],
    );
  }

  /// `Place Name`
  String get placeName {
    return Intl.message(
      'Place Name',
      name: 'placeName',
      desc: '',
      args: [],
    );
  }

  /// `Visit`
  String get visit {
    return Intl.message(
      'Visit',
      name: 'visit',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message(
      'Search',
      name: 'search',
      desc: '',
      args: [],
    );
  }

  /// `Add New Place`
  String get addNewPlace {
    return Intl.message(
      'Add New Place',
      name: 'addNewPlace',
      desc: '',
      args: [],
    );
  }

  /// `Select location`
  String get selectLocation {
    return Intl.message(
      'Select location',
      name: 'selectLocation',
      desc: '',
      args: [],
    );
  }

  /// `PLace image`
  String get placeImage {
    return Intl.message(
      'PLace image',
      name: 'placeImage',
      desc: '',
      args: [],
    );
  }

  /// `Work time from`
  String get workTimeFrom {
    return Intl.message(
      'Work time from',
      name: 'workTimeFrom',
      desc: '',
      args: [],
    );
  }

  /// `Work time to`
  String get workTimeTo {
    return Intl.message(
      'Work time to',
      name: 'workTimeTo',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message(
      'Address',
      name: 'address',
      desc: '',
      args: [],
    );
  }

  /// `Facebook Link`
  String get facebookLink {
    return Intl.message(
      'Facebook Link',
      name: 'facebookLink',
      desc: '',
      args: [],
    );
  }

  /// `Twitter Link`
  String get twitterLink {
    return Intl.message(
      'Twitter Link',
      name: 'twitterLink',
      desc: '',
      args: [],
    );
  }

  /// `Instagram Link`
  String get instagramLink {
    return Intl.message(
      'Instagram Link',
      name: 'instagramLink',
      desc: '',
      args: [],
    );
  }

  /// `Whatsapp number`
  String get whatsappNumber {
    return Intl.message(
      'Whatsapp number',
      name: 'whatsappNumber',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get add {
    return Intl.message(
      'Add',
      name: 'add',
      desc: '',
      args: [],
    );
  }

  /// `My Favourite Places`
  String get myFavouritePlaces {
    return Intl.message(
      'My Favourite Places',
      name: 'myFavouritePlaces',
      desc: '',
      args: [],
    );
  }

  /// `My Places`
  String get myPlaces {
    return Intl.message(
      'My Places',
      name: 'myPlaces',
      desc: '',
      args: [],
    );
  }

  /// `About Us`
  String get aboutUs {
    return Intl.message(
      'About Us',
      name: 'aboutUs',
      desc: '',
      args: [],
    );
  }

  /// `Business Hours`
  String get businessHours {
    return Intl.message(
      'Business Hours',
      name: 'businessHours',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message(
      'Settings',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `Official Timing`
  String get officialTiming {
    return Intl.message(
      'Official Timing',
      name: 'officialTiming',
      desc: '',
      args: [],
    );
  }

  /// `Edit My Profile`
  String get editMyProfile {
    return Intl.message(
      'Edit My Profile',
      name: 'editMyProfile',
      desc: '',
      args: [],
    );
  }

  /// `Save Changes`
  String get saveChanges {
    return Intl.message(
      'Save Changes',
      name: 'saveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Data Updated Successfully`
  String get dataUpdatedSuccessfully {
    return Intl.message(
      'Data Updated Successfully',
      name: 'dataUpdatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Hi`
  String get hi {
    return Intl.message(
      'Hi',
      name: 'hi',
      desc: '',
      args: [],
    );
  }

  /// `Favourites`
  String get favourites {
    return Intl.message(
      'Favourites',
      name: 'favourites',
      desc: '',
      args: [],
    );
  }

  /// `Contact`
  String get contact {
    return Intl.message(
      'Contact',
      name: 'contact',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `category`
  String get cat {
    return Intl.message(
      'category',
      name: 'cat',
      desc: '',
      args: [],
    );
  }

  /// `Offer image is required`
  String get imageRequired {
    return Intl.message(
      'Offer image is required',
      name: 'imageRequired',
      desc: '',
      args: [],
    );
  }

  /// `Sub Category`
  String get subCat {
    return Intl.message(
      'Sub Category',
      name: 'subCat',
      desc: '',
      args: [],
    );
  }

  /// `No Subscriptions`
  String get noSubscriptions {
    return Intl.message(
      'No Subscriptions',
      name: 'noSubscriptions',
      desc: '',
      args: [],
    );
  }

  /// `Item deleted from favourite`
  String get itemDeletedFromFav {
    return Intl.message(
      'Item deleted from favourite',
      name: 'itemDeletedFromFav',
      desc: '',
      args: [],
    );
  }

  /// `Location on map`
  String get location_on_map {
    return Intl.message(
      'Location on map',
      name: 'location_on_map',
      desc: '',
      args: [],
    );
  }

  /// `No Favourite Places`
  String get noFavouritePlaces {
    return Intl.message(
      'No Favourite Places',
      name: 'noFavouritePlaces',
      desc: '',
      args: [],
    );
  }

  /// `No Places`
  String get noPlaces {
    return Intl.message(
      'No Places',
      name: 'noPlaces',
      desc: '',
      args: [],
    );
  }

  /// `Add Review`
  String get addReview {
    return Intl.message(
      'Add Review',
      name: 'addReview',
      desc: '',
      args: [],
    );
  }

  /// `Comment`
  String get comment {
    return Intl.message(
      'Comment',
      name: 'comment',
      desc: '',
      args: [],
    );
  }

  /// `km`
  String get km {
    return Intl.message(
      'km',
      name: 'km',
      desc: '',
      args: [],
    );
  }

  /// `Add Rate`
  String get rate {
    return Intl.message(
      'Add Rate',
      name: 'rate',
      desc: '',
      args: [],
    );
  }

  /// `Edit Place`
  String get editPlace {
    return Intl.message(
      'Edit Place',
      name: 'editPlace',
      desc: '',
      args: [],
    );
  }

  /// `Edit Data`
  String get editData {
    return Intl.message(
      'Edit Data',
      name: 'editData',
      desc: '',
      args: [],
    );
  }

  /// `Edit Offers`
  String get editOffers {
    return Intl.message(
      'Edit Offers',
      name: 'editOffers',
      desc: '',
      args: [],
    );
  }

  /// `Edit Images`
  String get editImages {
    return Intl.message(
      'Edit Images',
      name: 'editImages',
      desc: '',
      args: [],
    );
  }

  /// `Add Offer`
  String get addOffer {
    return Intl.message(
      'Add Offer',
      name: 'addOffer',
      desc: '',
      args: [],
    );
  }

  /// `Offer Name`
  String get offerName {
    return Intl.message(
      'Offer Name',
      name: 'offerName',
      desc: '',
      args: [],
    );
  }

  /// `Duration`
  String get duration {
    return Intl.message(
      'Duration',
      name: 'duration',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get filter {
    return Intl.message(
      'Filter',
      name: 'filter',
      desc: '',
      args: [],
    );
  }

  /// `No Results`
  String get noResults {
    return Intl.message(
      'No Results',
      name: 'noResults',
      desc: '',
      args: [],
    );
  }

  /// `Login for continue`
  String get loginForContinue {
    return Intl.message(
      'Login for continue',
      name: 'loginForContinue',
      desc: '',
      args: [],
    );
  }

  /// `Back`
  String get back {
    return Intl.message(
      'Back',
      name: 'back',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get visLogin {
    return Intl.message(
      'Sign in',
      name: 'visLogin',
      desc: '',
      args: [],
    );
  }

  /// `Message`
  String get msg {
    return Intl.message(
      'Message',
      name: 'msg',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get send {
    return Intl.message(
      'Send',
      name: 'send',
      desc: '',
      args: [],
    );
  }

  /// `Or via social`
  String get orViaSocial {
    return Intl.message(
      'Or via social',
      name: 'orViaSocial',
      desc: '',
      args: [],
    );
  }

  /// `We would love to hear from you`
  String get contact_intro_title {
    return Intl.message(
      'We would love to hear from you',
      name: 'contact_intro_title',
      desc: '',
      args: [],
    );
  }

  /// `Leave your message and we will get back to you soon.`
  String get contact_intro_desc {
    return Intl.message(
      'Leave your message and we will get back to you soon.',
      name: 'contact_intro_desc',
      desc: '',
      args: [],
    );
  }

  /// `Enter your security code`
  String get enterSecurityCode {
    return Intl.message(
      'Enter your security code',
      name: 'enterSecurityCode',
      desc: '',
      args: [],
    );
  }

  /// `Cannot connect to Instagram`
  String get errorLunchInstagram {
    return Intl.message(
      'Cannot connect to Instagram',
      name: 'errorLunchInstagram',
      desc: '',
      args: [],
    );
  }

  /// `Cannot connect to Twitter`
  String get errorLunchTwitter {
    return Intl.message(
      'Cannot connect to Twitter',
      name: 'errorLunchTwitter',
      desc: '',
      args: [],
    );
  }

  /// `Cannot connect to Facebook`
  String get errorLunchFacebook {
    return Intl.message(
      'Cannot connect to Facebook',
      name: 'errorLunchFacebook',
      desc: '',
      args: [],
    );
  }

  /// `Cannot connect to whatsApp Channel`
  String get errorLunchWhatsapp {
    return Intl.message(
      'Cannot connect to whatsApp Channel',
      name: 'errorLunchWhatsapp',
      desc: '',
      args: [],
    );
  }

  /// `Cannot connect to YouTube Channel`
  String get errorLunchYoutube {
    return Intl.message(
      'Cannot connect to YouTube Channel',
      name: 'errorLunchYoutube',
      desc: '',
      args: [],
    );
  }

  /// `Cannot connect to SnapChat Channel`
  String get errorLunchSnapChat {
    return Intl.message(
      'Cannot connect to SnapChat Channel',
      name: 'errorLunchSnapChat',
      desc: '',
      args: [],
    );
  }

  /// `Cannot connect to phone`
  String get errorLunchPhone {
    return Intl.message(
      'Cannot connect to phone',
      name: 'errorLunchPhone',
      desc: '',
      args: [],
    );
  }

  /// `My Subscriptions`
  String get mySubscriptions {
    return Intl.message(
      'My Subscriptions',
      name: 'mySubscriptions',
      desc: '',
      args: [],
    );
  }

  /// `Turn on your device location to continue`
  String get openLocationToContinue {
    return Intl.message(
      'Turn on your device location to continue',
      name: 'openLocationToContinue',
      desc: '',
      args: [],
    );
  }

  /// `Password changed successfully`
  String get passChanged {
    return Intl.message(
      'Password changed successfully',
      name: 'passChanged',
      desc: '',
      args: [],
    );
  }

  /// `Sent Successfully`
  String get sentSuccessfully {
    return Intl.message(
      'Sent Successfully',
      name: 'sentSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Please Select location on map`
  String get selectLocOnMap {
    return Intl.message(
      'Please Select location on map',
      name: 'selectLocOnMap',
      desc: '',
      args: [],
    );
  }

  /// `Item added to favourites`
  String get itemAddedToFav {
    return Intl.message(
      'Item added to favourites',
      name: 'itemAddedToFav',
      desc: '',
      args: [],
    );
  }

  /// `Place added successfully`
  String get placeAddedSuccessfully {
    return Intl.message(
      'Place added successfully',
      name: 'placeAddedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Item added successfully`
  String get itemAdded {
    return Intl.message(
      'Item added successfully',
      name: 'itemAdded',
      desc: '',
      args: [],
    );
  }

  /// `Place edited successfully`
  String get placeEditedSuccessfully {
    return Intl.message(
      'Place edited successfully',
      name: 'placeEditedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Deleted Successfully`
  String get deletedSuccessfully {
    return Intl.message(
      'Deleted Successfully',
      name: 'deletedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Comment added successfully`
  String get commentAdded {
    return Intl.message(
      'Comment added successfully',
      name: 'commentAdded',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe`
  String get subscribe {
    return Intl.message(
      'Subscribe',
      name: 'subscribe',
      desc: '',
      args: [],
    );
  }

  /// `Un subscribe`
  String get unsubscribe {
    return Intl.message(
      'Un subscribe',
      name: 'unsubscribe',
      desc: '',
      args: [],
    );
  }

  /// `Subscribe done`
  String get subscribeDone {
    return Intl.message(
      'Subscribe done',
      name: 'subscribeDone',
      desc: '',
      args: [],
    );
  }

  /// `Un subscribe done`
  String get unsubscribeDone {
    return Intl.message(
      'Un subscribe done',
      name: 'unsubscribeDone',
      desc: '',
      args: [],
    );
  }

  /// `You have already added Rate previously`
  String get ratePreviously {
    return Intl.message(
      'You have already added Rate previously',
      name: 'ratePreviously',
      desc: '',
      args: [],
    );
  }

  /// `Rate added successfully`
  String get rateAdded {
    return Intl.message(
      'Rate added successfully',
      name: 'rateAdded',
      desc: '',
      args: [],
    );
  }

  /// `forget my password ?`
  String get didUForgetPass {
    return Intl.message(
      'forget my password ?',
      name: 'didUForgetPass',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get yes {
    return Intl.message(
      'Yes',
      name: 'yes',
      desc: '',
      args: [],
    );
  }

  /// `No`
  String get no {
    return Intl.message(
      'No',
      name: 'no',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure ?`
  String get areYouSure {
    return Intl.message(
      'Are you sure ?',
      name: 'areYouSure',
      desc: '',
      args: [],
    );
  }

  /// `Are you want to delete your place ?`
  String get areYouSureDeletePlace {
    return Intl.message(
      'Are you want to delete your place ?',
      name: 'areYouSureDeletePlace',
      desc: '',
      args: [],
    );
  }

  /// `Are you want to delete your Offer ?`
  String get areYouSureDeleteOffer {
    return Intl.message(
      'Are you want to delete your Offer ?',
      name: 'areYouSureDeleteOffer',
      desc: '',
      args: [],
    );
  }

  /// `Are you want to delete your Image ?`
  String get areYouSureDeleteImage {
    return Intl.message(
      'Are you want to delete your Image ?',
      name: 'areYouSureDeleteImage',
      desc: '',
      args: [],
    );
  }

  /// `Please Select Sub Category`
  String get selSubCat {
    return Intl.message(
      'Please Select Sub Category',
      name: 'selSubCat',
      desc: '',
      args: [],
    );
  }

  /// `Find your favorite place around your location`
  String get findFavoritePlaceAroundLocation {
    return Intl.message(
      'Find your favorite place around your location',
      name: 'findFavoritePlaceAroundLocation',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `You will be contacted by the administration to pay the subscription fee`
  String get successAddPlace {
    return Intl.message(
      'You will be contacted by the administration to pay the subscription fee',
      name: 'successAddPlace',
      desc: '',
      args: [],
    );
  }

  /// `No Notifications`
  String get noNotifications {
    return Intl.message(
      'No Notifications',
      name: 'noNotifications',
      desc: '',
      args: [],
    );
  }

  /// `See All`
  String get seeAll {
    return Intl.message(
      'See All',
      name: 'seeAll',
      desc: '',
      args: [],
    );
  }

  /// `All Places`
  String get all_places {
    return Intl.message(
      'All Places',
      name: 'all_places',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to exit ?`
  String get quit_app {
    return Intl.message(
      'Are you sure you want to exit ?',
      name: 'quit_app',
      desc: '',
      args: [],
    );
  }

  /// `Arabic`
  String get ar {
    return Intl.message(
      'Arabic',
      name: 'ar',
      desc: '',
      args: [],
    );
  }

  /// `Who are we`
  String get whoAreWe {
    return Intl.message(
      'Who are we',
      name: 'whoAreWe',
      desc: '',
      args: [],
    );
  }

  /// `Tap again to exit`
  String get tapAgainToExit {
    return Intl.message(
      'Tap again to exit',
      name: 'tapAgainToExit',
      desc: '',
      args: [],
    );
  }

  /// `Update Available`
  String get updateAvailable {
    return Intl.message(
      'Update Available',
      name: 'updateAvailable',
      desc: '',
      args: [],
    );
  }

  /// `A new version is available. Please update to the latest version.`
  String get updateAvailableDesc {
    return Intl.message(
      'A new version is available. Please update to the latest version.',
      name: 'updateAvailableDesc',
      desc: '',
      args: [],
    );
  }

  /// `Update Now`
  String get updateNow {
    return Intl.message(
      'Update Now',
      name: 'updateNow',
      desc: '',
      args: [],
    );
  }

  /// `Delete Account`
  String get deleteAccount {
    return Intl.message(
      'Delete Account',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Add New Real Estate`
  String get addNewRealEState {
    return Intl.message(
      'Add New Real Estate',
      name: 'addNewRealEState',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate image`
  String get realEstateImage {
    return Intl.message(
      'Real Estate image',
      name: 'realEstateImage',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate name`
  String get realEstateName {
    return Intl.message(
      'Real Estate name',
      name: 'realEstateName',
      desc: '',
      args: [],
    );
  }

  /// `Furnished`
  String get furnished {
    return Intl.message(
      'Furnished',
      name: 'furnished',
      desc: '',
      args: [],
    );
  }

  /// `Please add real estate image`
  String get plsAddRealEstateImage {
    return Intl.message(
      'Please add real estate image',
      name: 'plsAddRealEstateImage',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Added successfully`
  String get realEstateAdded {
    return Intl.message(
      'Real Estate Added successfully',
      name: 'realEstateAdded',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate Edited successfully`
  String get realEstateEdited {
    return Intl.message(
      'Real Estate Edited successfully',
      name: 'realEstateEdited',
      desc: '',
      args: [],
    );
  }

  /// `Edit Real Estate`
  String get editRealEstate {
    return Intl.message(
      'Edit Real Estate',
      name: 'editRealEstate',
      desc: '',
      args: [],
    );
  }

  /// `Rent`
  String get rent {
    return Intl.message(
      'Rent',
      name: 'rent',
      desc: '',
      args: [],
    );
  }

  /// `Owner Ship`
  String get ownerShip {
    return Intl.message(
      'Owner Ship',
      name: 'ownerShip',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate`
  String get realEstate {
    return Intl.message(
      'Real Estate',
      name: 'realEstate',
      desc: '',
      args: [],
    );
  }

  /// `My Real Estate`
  String get myRealEstate {
    return Intl.message(
      'My Real Estate',
      name: 'myRealEstate',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete your account ?`
  String get deleteAccountDesc {
    return Intl.message(
      'Are you sure you want to delete your account ?',
      name: 'deleteAccountDesc',
      desc: '',
      args: [],
    );
  }

  /// `Jobs`
  String get jobs {
    return Intl.message(
      'Jobs',
      name: 'jobs',
      desc: '',
      args: [],
    );
  }

  /// `salary`
  String get salary {
    return Intl.message(
      'salary',
      name: 'salary',
      desc: '',
      args: [],
    );
  }

  /// `started`
  String get started_date {
    return Intl.message(
      'started',
      name: 'started_date',
      desc: '',
      args: [],
    );
  }

  /// `end`
  String get end_date {
    return Intl.message(
      'end',
      name: 'end_date',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get see_details {
    return Intl.message(
      'Details',
      name: 'see_details',
      desc: '',
      args: [],
    );
  }

  /// `cancel`
  String get Cancel {
    return Intl.message(
      'cancel',
      name: 'Cancel',
      desc: '',
      args: [],
    );
  }

  /// `Apply Filter`
  String get apply_filter {
    return Intl.message(
      'Apply Filter',
      name: 'apply_filter',
      desc: '',
      args: [],
    );
  }

  /// `to`
  String get to {
    return Intl.message(
      'to',
      name: 'to',
      desc: '',
      args: [],
    );
  }

  /// `from`
  String get from {
    return Intl.message(
      'from',
      name: 'from',
      desc: '',
      args: [],
    );
  }

  /// `salary Range`
  String get salary_values {
    return Intl.message(
      'salary Range',
      name: 'salary_values',
      desc: '',
      args: [],
    );
  }

  /// `Job`
  String get job {
    return Intl.message(
      'Job',
      name: 'job',
      desc: '',
      args: [],
    );
  }

  /// `Your Jobs`
  String get your_jobs {
    return Intl.message(
      'Your Jobs',
      name: 'your_jobs',
      desc: '',
      args: [],
    );
  }

  /// `My Jobs`
  String get my_jobs {
    return Intl.message(
      'My Jobs',
      name: 'my_jobs',
      desc: '',
      args: [],
    );
  }

  /// `No Jobs Found`
  String get no_Jobs {
    return Intl.message(
      'No Jobs Found',
      name: 'no_Jobs',
      desc: '',
      args: [],
    );
  }

  /// `UpDate Job`
  String get update_job {
    return Intl.message(
      'UpDate Job',
      name: 'update_job',
      desc: '',
      args: [],
    );
  }

  /// `Add Job`
  String get add_job {
    return Intl.message(
      'Add Job',
      name: 'add_job',
      desc: '',
      args: [],
    );
  }

  /// `New Job`
  String get new_job {
    return Intl.message(
      'New Job',
      name: 'new_job',
      desc: '',
      args: [],
    );
  }

  /// `job Expire Date`
  String get job_expire_date {
    return Intl.message(
      'job Expire Date',
      name: 'job_expire_date',
      desc: '',
      args: [],
    );
  }

  /// `UpDate`
  String get update {
    return Intl.message(
      'UpDate',
      name: 'update',
      desc: '',
      args: [],
    );
  }

  /// `Added failed`
  String get added_failed {
    return Intl.message(
      'Added failed',
      name: 'added_failed',
      desc: '',
      args: [],
    );
  }

  /// ` Added successfully`
  String get added_successfully {
    return Intl.message(
      ' Added successfully',
      name: 'added_successfully',
      desc: '',
      args: [],
    );
  }

  /// `Job_updated_successfully`
  String get Job_updated_successfully {
    return Intl.message(
      'Job_updated_successfully',
      name: 'Job_updated_successfully',
      desc: '',
      args: [],
    );
  }

  /// `update failed`
  String get update_failed {
    return Intl.message(
      'update failed',
      name: 'update_failed',
      desc: '',
      args: [],
    );
  }

  /// `can not remove job`
  String get can_not_remove_job {
    return Intl.message(
      'can not remove job',
      name: 'can_not_remove_job',
      desc: '',
      args: [],
    );
  }

  /// `Job Removed`
  String get job_removed {
    return Intl.message(
      'Job Removed',
      name: 'job_removed',
      desc: '',
      args: [],
    );
  }

  /// `location`
  String get location {
    return Intl.message(
      'location',
      name: 'location',
      desc: '',
      args: [],
    );
  }

  /// `There are no jobs`
  String get no_Jobs_found {
    return Intl.message(
      'There are no jobs',
      name: 'no_Jobs_found',
      desc: '',
      args: [],
    );
  }

  /// `Very Big Salary`
  String get bigSalary {
    return Intl.message(
      'Very Big Salary',
      name: 'bigSalary',
      desc: '',
      args: [],
    );
  }

  /// `All Offers`
  String get all_offers {
    return Intl.message(
      'All Offers',
      name: 'all_offers',
      desc: '',
      args: [],
    );
  }

  /// `views`
  String get views {
    return Intl.message(
      'views',
      name: 'views',
      desc: '',
      args: [],
    );
  }

  /// `Buy & Sell Easily !`
  String get easy_buy_sell {
    return Intl.message(
      'Buy & Sell Easily !',
      name: 'easy_buy_sell',
      desc: '',
      args: [],
    );
  }

  /// `You can easily buy and sell everything you need.`
  String get easy_buy_sell_desc {
    return Intl.message(
      'You can easily buy and sell everything you need.',
      name: 'easy_buy_sell_desc',
      desc: '',
      args: [],
    );
  }

  /// `Start Now`
  String get start_now {
    return Intl.message(
      'Start Now',
      name: 'start_now',
      desc: '',
      args: [],
    );
  }

  /// `Products`
  String get products {
    return Intl.message(
      'Products',
      name: 'products',
      desc: '',
      args: [],
    );
  }

  /// `Good morning`
  String get greeting_morning {
    return Intl.message(
      'Good morning',
      name: 'greeting_morning',
      desc: '',
      args: [],
    );
  }

  /// `Good evening`
  String get greeting_evening {
    return Intl.message(
      'Good evening',
      name: 'greeting_evening',
      desc: '',
      args: [],
    );
  }

  /// `What are you looking for today?`
  String get home_headline {
    return Intl.message(
      'What are you looking for today?',
      name: 'home_headline',
      desc: '',
      args: [],
    );
  }

  /// `Search restaurants, pharmacies, doctors…`
  String get search_hint_home {
    return Intl.message(
      'Search restaurants, pharmacies, doctors…',
      name: 'search_hint_home',
      desc: '',
      args: [],
    );
  }

  /// `Browse categories`
  String get browse_categories {
    return Intl.message(
      'Browse categories',
      name: 'browse_categories',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all_categories {
    return Intl.message(
      'All',
      name: 'all_categories',
      desc: '',
      args: [],
    );
  }

  /// `Featured places`
  String get featured_places {
    return Intl.message(
      'Featured places',
      name: 'featured_places',
      desc: '',
      args: [],
    );
  }

  /// `New`
  String get new_badge {
    return Intl.message(
      'New',
      name: 'new_badge',
      desc: '',
      args: [],
    );
  }

  /// `Own a business?`
  String get add_business_title {
    return Intl.message(
      'Own a business?',
      name: 'add_business_title',
      desc: '',
      args: [],
    );
  }

  /// `List it for free and get found by everyone in the city`
  String get add_business_desc {
    return Intl.message(
      'List it for free and get found by everyone in the city',
      name: 'add_business_desc',
      desc: '',
      args: [],
    );
  }

  /// `Add your place`
  String get add_business_cta {
    return Intl.message(
      'Add your place',
      name: 'add_business_cta',
      desc: '',
      args: [],
    );
  }

  /// `No properties yet`
  String get no_real_estates {
    return Intl.message(
      'No properties yet',
      name: 'no_real_estates',
      desc: '',
      args: [],
    );
  }

  /// `Add your property`
  String get add_real_estate_cta {
    return Intl.message(
      'Add your property',
      name: 'add_real_estate_cta',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load this section`
  String get section_error {
    return Intl.message(
      'Couldn\'t load this section',
      name: 'section_error',
      desc: '',
      args: [],
    );
  }

  /// `Your city`
  String get your_city {
    return Intl.message(
      'Your city',
      name: 'your_city',
      desc: '',
      args: [],
    );
  }

  /// `m`
  String get meter_short {
    return Intl.message(
      'm',
      name: 'meter_short',
      desc: '',
      args: [],
    );
  }

  /// `Back online`
  String get back_online {
    return Intl.message(
      'Back online',
      name: 'back_online',
      desc: '',
      args: [],
    );
  }

  /// `No offers right now. Pull to refresh or check back later.`
  String get no_offers_now {
    return Intl.message(
      'No offers right now. Pull to refresh or check back later.',
      name: 'no_offers_now',
      desc: '',
      args: [],
    );
  }

  /// `Call`
  String get call {
    return Intl.message(
      'Call',
      name: 'call',
      desc: '',
      args: [],
    );
  }

  /// `Call now`
  String get call_now {
    return Intl.message(
      'Call now',
      name: 'call_now',
      desc: '',
      args: [],
    );
  }

  /// `WhatsApp`
  String get whatsapp {
    return Intl.message(
      'WhatsApp',
      name: 'whatsapp',
      desc: '',
      args: [],
    );
  }

  /// `Directions`
  String get directions {
    return Intl.message(
      'Directions',
      name: 'directions',
      desc: '',
      args: [],
    );
  }

  /// `Share`
  String get share {
    return Intl.message(
      'Share',
      name: 'share',
      desc: '',
      args: [],
    );
  }

  /// `Place details`
  String get place_details_title {
    return Intl.message(
      'Place details',
      name: 'place_details_title',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about_place {
    return Intl.message(
      'About',
      name: 'about_place',
      desc: '',
      args: [],
    );
  }

  /// `Working hours`
  String get working_hours {
    return Intl.message(
      'Working hours',
      name: 'working_hours',
      desc: '',
      args: [],
    );
  }

  /// `Contact numbers`
  String get phone_numbers {
    return Intl.message(
      'Contact numbers',
      name: 'phone_numbers',
      desc: '',
      args: [],
    );
  }

  /// `Follow them on`
  String get social_links {
    return Intl.message(
      'Follow them on',
      name: 'social_links',
      desc: '',
      args: [],
    );
  }

  /// `Order now`
  String get order_now {
    return Intl.message(
      'Order now',
      name: 'order_now',
      desc: '',
      args: [],
    );
  }

  /// `Show more`
  String get show_more {
    return Intl.message(
      'Show more',
      name: 'show_more',
      desc: '',
      args: [],
    );
  }

  /// `Show less`
  String get show_less {
    return Intl.message(
      'Show less',
      name: 'show_less',
      desc: '',
      args: [],
    );
  }

  /// `Copied`
  String get copied {
    return Intl.message(
      'Copied',
      name: 'copied',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load this place`
  String get place_load_error {
    return Intl.message(
      'Couldn\'t load this place',
      name: 'place_load_error',
      desc: '',
      args: [],
    );
  }

  /// `Check out this place on the city guide`
  String get share_place_text {
    return Intl.message(
      'Check out this place on the city guide',
      name: 'share_place_text',
      desc: '',
      args: [],
    );
  }

  /// `Recent searches`
  String get recent_searches {
    return Intl.message(
      'Recent searches',
      name: 'recent_searches',
      desc: '',
      args: [],
    );
  }

  /// `Clear all`
  String get clear_all {
    return Intl.message(
      'Clear all',
      name: 'clear_all',
      desc: '',
      args: [],
    );
  }

  /// `results`
  String get results_label {
    return Intl.message(
      'results',
      name: 'results_label',
      desc: '',
      args: [],
    );
  }

  /// `No results for`
  String get no_results_for {
    return Intl.message(
      'No results for',
      name: 'no_results_for',
      desc: '',
      args: [],
    );
  }

  /// `Try another word or browse categories`
  String get try_other_words {
    return Intl.message(
      'Try another word or browse categories',
      name: 'try_other_words',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message(
      'Clear',
      name: 'clear',
      desc: '',
      args: [],
    );
  }

  /// `Type at least 2 characters to search`
  String get search_type_more {
    return Intl.message(
      'Type at least 2 characters to search',
      name: 'search_type_more',
      desc: '',
      args: [],
    );
  }

  /// `Follow`
  String get follow {
    return Intl.message(
      'Follow',
      name: 'follow',
      desc: '',
      args: [],
    );
  }

  /// `Following`
  String get following {
    return Intl.message(
      'Following',
      name: 'following',
      desc: '',
      args: [],
    );
  }

  /// `Follow to get notified about new places`
  String get follow_hint {
    return Intl.message(
      'Follow to get notified about new places',
      name: 'follow_hint',
      desc: '',
      args: [],
    );
  }

  /// `Sub-categories`
  String get sub_categories {
    return Intl.message(
      'Sub-categories',
      name: 'sub_categories',
      desc: '',
      args: [],
    );
  }

  /// `Search for`
  String get search_prefix {
    return Intl.message(
      'Search for',
      name: 'search_prefix',
      desc: '',
      args: [],
    );
  }

  /// `restaurants،pharmacies،doctors،cafés،supermarkets،repair shops`
  String get search_rotating_hints {
    return Intl.message(
      'restaurants،pharmacies،doctors،cafés،supermarkets،repair shops',
      name: 'search_rotating_hints',
      desc: '',
      args: [],
    );
  }

  /// `My account`
  String get account_section {
    return Intl.message(
      'My account',
      name: 'account_section',
      desc: '',
      args: [],
    );
  }

  /// `Support & security`
  String get support_section {
    return Intl.message(
      'Support & security',
      name: 'support_section',
      desc: '',
      args: [],
    );
  }

  /// `Guest`
  String get guest {
    return Intl.message(
      'Guest',
      name: 'guest',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to get new offers and updates from categories you follow`
  String get notifications_guest_msg {
    return Intl.message(
      'Sign in to get new offers and updates from categories you follow',
      name: 'notifications_guest_msg',
      desc: '',
      args: [],
    );
  }

  /// `Follow the categories you care about and updates will show up here`
  String get notifications_empty_msg {
    return Intl.message(
      'Follow the categories you care about and updates will show up here',
      name: 'notifications_empty_msg',
      desc: '',
      args: [],
    );
  }

  /// `Every place in your city and its number, in one app`
  String get intro_subtitle {
    return Intl.message(
      'Every place in your city and its number, in one app',
      name: 'intro_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Save your favourite places for quick access`
  String get benefit_fav {
    return Intl.message(
      'Save your favourite places for quick access',
      name: 'benefit_fav',
      desc: '',
      args: [],
    );
  }

  /// `List your business for free`
  String get benefit_add {
    return Intl.message(
      'List your business for free',
      name: 'benefit_add',
      desc: '',
      args: [],
    );
  }

  /// `Follow categories and never miss an offer`
  String get benefit_offers {
    return Intl.message(
      'Follow categories and never miss an offer',
      name: 'benefit_offers',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back`
  String get welcome_back {
    return Intl.message(
      'Welcome back',
      name: 'welcome_back',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with your mobile number to continue`
  String get login_subtitle {
    return Intl.message(
      'Sign in with your mobile number to continue',
      name: 'login_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `It only takes a minute`
  String get register_subtitle {
    return Intl.message(
      'It only takes a minute',
      name: 'register_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get have_account {
    return Intl.message(
      'Already have an account?',
      name: 'have_account',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get name_required {
    return Intl.message(
      'Please enter your name',
      name: 'name_required',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwords_not_match {
    return Intl.message(
      'Passwords do not match',
      name: 'passwords_not_match',
      desc: '',
      args: [],
    );
  }

  /// `Recommended for you`
  String get recommended_for_you {
    return Intl.message(
      'Recommended for you',
      name: 'recommended_for_you',
      desc: '',
      args: [],
    );
  }

  /// `Near you`
  String get near_you {
    return Intl.message(
      'Near you',
      name: 'near_you',
      desc: '',
      args: [],
    );
  }

  /// `Distance`
  String get distance {
    return Intl.message(
      'Distance',
      name: 'distance',
      desc: '',
      args: [],
    );
  }

  /// `Rating`
  String get rating {
    return Intl.message(
      'Rating',
      name: 'rating',
      desc: '',
      args: [],
    );
  }

  /// `Open place`
  String get open_place {
    return Intl.message(
      'Open place',
      name: 'open_place',
      desc: '',
      args: [],
    );
  }

  /// `Search places, services or categories`
  String get search_hint_short {
    return Intl.message(
      'Search places, services or categories',
      name: 'search_hint_short',
      desc: '',
      args: [],
    );
  }

  /// `No places in this category near you`
  String get no_places_here {
    return Intl.message(
      'No places in this category near you',
      name: 'no_places_here',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't load places`
  String get places_couldnt_load {
    return Intl.message(
      'Couldn\'t load places',
      name: 'places_couldnt_load',
      desc: '',
      args: [],
    );
  }

  /// `Show all places`
  String get show_all_places {
    return Intl.message(
      'Show all places',
      name: 'show_all_places',
      desc: '',
      args: [],
    );
  }

  /// `View`
  String get show {
    return Intl.message(
      'View',
      name: 'show',
      desc: '',
      args: [],
    );
  }

  /// `Filters`
  String get filters {
    return Intl.message(
      'Filters',
      name: 'filters',
      desc: '',
      args: [],
    );
  }

  /// `Sort by`
  String get sort_by {
    return Intl.message(
      'Sort by',
      name: 'sort_by',
      desc: '',
      args: [],
    );
  }

  /// `Nearest`
  String get sort_nearest {
    return Intl.message(
      'Nearest',
      name: 'sort_nearest',
      desc: '',
      args: [],
    );
  }

  /// `Top rated`
  String get sort_top_rated {
    return Intl.message(
      'Top rated',
      name: 'sort_top_rated',
      desc: '',
      args: [],
    );
  }

  /// `Most viewed`
  String get sort_most_viewed {
    return Intl.message(
      'Most viewed',
      name: 'sort_most_viewed',
      desc: '',
      args: [],
    );
  }

  /// `Any distance`
  String get any_distance {
    return Intl.message(
      'Any distance',
      name: 'any_distance',
      desc: '',
      args: [],
    );
  }

  /// `Within {km} km`
  String within_km(Object km) {
    return Intl.message(
      'Within $km km',
      name: 'within_km',
      desc: '',
      args: [km],
    );
  }

  /// `Category`
  String get category_label {
    return Intl.message(
      'Category',
      name: 'category_label',
      desc: '',
      args: [],
    );
  }

  /// `Featured only`
  String get special_only {
    return Intl.message(
      'Featured only',
      name: 'special_only',
      desc: '',
      args: [],
    );
  }

  /// `Rated 4+`
  String get rating_4_plus {
    return Intl.message(
      'Rated 4+',
      name: 'rating_4_plus',
      desc: '',
      args: [],
    );
  }

  /// `More options`
  String get more_options {
    return Intl.message(
      'More options',
      name: 'more_options',
      desc: '',
      args: [],
    );
  }

  /// `Reset`
  String get reset {
    return Intl.message(
      'Reset',
      name: 'reset',
      desc: '',
      args: [],
    );
  }

  /// `Show results`
  String get show_results {
    return Intl.message(
      'Show results',
      name: 'show_results',
      desc: '',
      args: [],
    );
  }

  /// `24 hours`
  String get open_24h {
    return Intl.message(
      '24 hours',
      name: 'open_24h',
      desc: '',
      args: [],
    );
  }

  /// `Hours`
  String get hours_label {
    return Intl.message(
      'Hours',
      name: 'hours_label',
      desc: '',
      args: [],
    );
  }

  /// `New`
  String get new_place {
    return Intl.message(
      'New',
      name: 'new_place',
      desc: '',
      args: [],
    );
  }

  /// `Discover your city`
  String get onb_title_1 {
    return Intl.message(
      'Discover your city',
      name: 'onb_title_1',
      desc: '',
      args: [],
    );
  }

  /// `Every place and service you need in one app: food, health, banks, shopping and more.`
  String get onb_desc_1 {
    return Intl.message(
      'Every place and service you need in one app: food, health, banks, shopping and more.',
      name: 'onb_desc_1',
      desc: '',
      args: [],
    );
  }

  /// `Everything on the map`
  String get onb_title_2 {
    return Intl.message(
      'Everything on the map',
      name: 'onb_title_2',
      desc: '',
      args: [],
    );
  }

  /// `See what's around you, find the nearest place and get directions in one tap.`
  String get onb_desc_2 {
    return Intl.message(
      'See what\'s around you, find the nearest place and get directions in one tap.',
      name: 'onb_desc_2',
      desc: '',
      args: [],
    );
  }

  /// `Offers near you`
  String get onb_title_3 {
    return Intl.message(
      'Offers near you',
      name: 'onb_title_3',
      desc: '',
      args: [],
    );
  }

  /// `Deals from places in your city, and save your favourites to find them again.`
  String get onb_desc_3 {
    return Intl.message(
      'Deals from places in your city, and save your favourites to find them again.',
      name: 'onb_desc_3',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message(
      'Skip',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Get started`
  String get get_started {
    return Intl.message(
      'Get started',
      name: 'get_started',
      desc: '',
      args: [],
    );
  }

  /// `Appearance`
  String get appearance {
    return Intl.message(
      'Appearance',
      name: 'appearance',
      desc: '',
      args: [],
    );
  }

  /// `Light`
  String get theme_light {
    return Intl.message(
      'Light',
      name: 'theme_light',
      desc: '',
      args: [],
    );
  }

  /// `Dark`
  String get theme_dark {
    return Intl.message(
      'Dark',
      name: 'theme_dark',
      desc: '',
      args: [],
    );
  }

  /// `Automatic`
  String get theme_system {
    return Intl.message(
      'Automatic',
      name: 'theme_system',
      desc: '',
      args: [],
    );
  }

  /// `Follows your phone`
  String get theme_system_hint {
    return Intl.message(
      'Follows your phone',
      name: 'theme_system_hint',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get tab_home {
    return Intl.message(
      'Home',
      name: 'tab_home',
      desc: '',
      args: [],
    );
  }

  /// `Favourites`
  String get tab_favourites {
    return Intl.message(
      'Favourites',
      name: 'tab_favourites',
      desc: '',
      args: [],
    );
  }

  /// `Map`
  String get tab_map {
    return Intl.message(
      'Map',
      name: 'tab_map',
      desc: '',
      args: [],
    );
  }

  /// `Satellite view`
  String get map_view_satellite {
    return Intl.message(
      'Satellite view',
      name: 'map_view_satellite',
      desc: '',
      args: [],
    );
  }

  /// `List view`
  String get view_as_list {
    return Intl.message(
      'List view',
      name: 'view_as_list',
      desc: '',
      args: [],
    );
  }

  /// `Map view`
  String get view_as_map {
    return Intl.message(
      'Map view',
      name: 'view_as_map',
      desc: '',
      args: [],
    );
  }

  /// `Standard map`
  String get map_view_normal {
    return Intl.message(
      'Standard map',
      name: 'map_view_normal',
      desc: '',
      args: [],
    );
  }

  /// `Offers`
  String get tab_offers {
    return Intl.message(
      'Offers',
      name: 'tab_offers',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get tab_profile {
    return Intl.message(
      'Profile',
      name: 'tab_profile',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get tab_login {
    return Intl.message(
      'Sign in',
      name: 'tab_login',
      desc: '',
      args: [],
    );
  }

  /// `Basic info`
  String get step_basic {
    return Intl.message(
      'Basic info',
      name: 'step_basic',
      desc: '',
      args: [],
    );
  }

  /// `Contact & hours`
  String get step_contact {
    return Intl.message(
      'Contact & hours',
      name: 'step_contact',
      desc: '',
      args: [],
    );
  }

  /// `Location`
  String get step_location {
    return Intl.message(
      'Location',
      name: 'step_location',
      desc: '',
      args: [],
    );
  }

  /// `Social accounts (optional)`
  String get step_social {
    return Intl.message(
      'Social accounts (optional)',
      name: 'step_social',
      desc: '',
      args: [],
    );
  }

  /// `Step {current} of {total}`
  String step_of(Object current, Object total) {
    return Intl.message(
      'Step $current of $total',
      name: 'step_of',
      desc: '',
      args: [current, total],
    );
  }

  /// `Back`
  String get previous {
    return Intl.message(
      'Back',
      name: 'previous',
      desc: '',
      args: [],
    );
  }

  /// `Please choose a category`
  String get err_pick_cat {
    return Intl.message(
      'Please choose a category',
      name: 'err_pick_cat',
      desc: '',
      args: [],
    );
  }

  /// `Please choose a sub-category`
  String get err_pick_subcat {
    return Intl.message(
      'Please choose a sub-category',
      name: 'err_pick_subcat',
      desc: '',
      args: [],
    );
  }

  /// `Please choose the opening time`
  String get err_pick_time_from {
    return Intl.message(
      'Please choose the opening time',
      name: 'err_pick_time_from',
      desc: '',
      args: [],
    );
  }

  /// `Please choose the closing time`
  String get err_pick_time_to {
    return Intl.message(
      'Please choose the closing time',
      name: 'err_pick_time_to',
      desc: '',
      args: [],
    );
  }

  /// `User comments`
  String get user_comments {
    return Intl.message(
      'User comments',
      name: 'user_comments',
      desc: '',
      args: [],
    );
  }

  /// `Add a comment`
  String get add_a_comment {
    return Intl.message(
      'Add a comment',
      name: 'add_a_comment',
      desc: '',
      args: [],
    );
  }

  /// `Add a comment`
  String get add_comment_title {
    return Intl.message(
      'Add a comment',
      name: 'add_comment_title',
      desc: '',
      args: [],
    );
  }

  /// `Order now`
  String get order_now_short {
    return Intl.message(
      'Order now',
      name: 'order_now_short',
      desc: '',
      args: [],
    );
  }

  /// `Not specified`
  String get not_specified {
    return Intl.message(
      'Not specified',
      name: 'not_specified',
      desc: '',
      args: [],
    );
  }

  /// `Image deleted`
  String get image_deleted {
    return Intl.message(
      'Image deleted',
      name: 'image_deleted',
      desc: '',
      args: [],
    );
  }

  /// `Can't open the link`
  String get cant_open_link {
    return Intl.message(
      'Can\'t open the link',
      name: 'cant_open_link',
      desc: '',
      args: [],
    );
  }

  /// `Agree with`
  String get agree_with {
    return Intl.message(
      'Agree with',
      name: 'agree_with',
      desc: '',
      args: [],
    );
  }

  /// `Terms & Conditions`
  String get terms_conditions {
    return Intl.message(
      'Terms & Conditions',
      name: 'terms_conditions',
      desc: '',
      args: [],
    );
  }

  /// `Please accept the Terms & Conditions`
  String get accept_terms_first {
    return Intl.message(
      'Please accept the Terms & Conditions',
      name: 'accept_terms_first',
      desc: '',
      args: [],
    );
  }

  /// `Verify code`
  String get verify_code {
    return Intl.message(
      'Verify code',
      name: 'verify_code',
      desc: '',
      args: [],
    );
  }

  /// `Enter the code we just sent you`
  String get verify_code_subtitle {
    return Intl.message(
      'Enter the code we just sent you',
      name: 'verify_code_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Didn't receive the code?`
  String get didnt_get_code {
    return Intl.message(
      'Didn\'t receive the code?',
      name: 'didnt_get_code',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get resend_code {
    return Intl.message(
      'Resend code',
      name: 'resend_code',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get verify {
    return Intl.message(
      'Verify',
      name: 'verify',
      desc: '',
      args: [],
    );
  }

  /// `Or sign in with`
  String get or_sign_in_with {
    return Intl.message(
      'Or sign in with',
      name: 'or_sign_in_with',
      desc: '',
      args: [],
    );
  }

  /// `Or sign up with`
  String get or_sign_up_with {
    return Intl.message(
      'Or sign up with',
      name: 'or_sign_up_with',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't sign you in, please try again`
  String get social_login_failed {
    return Intl.message(
      'Couldn\'t sign you in, please try again',
      name: 'social_login_failed',
      desc: '',
      args: [],
    );
  }

  /// `Resend in {seconds}s`
  String resend_in(Object seconds) {
    return Intl.message(
      'Resend in ${seconds}s',
      name: 'resend_in',
      desc: '',
      args: [seconds],
    );
  }

  /// `Wrong code, please check it and try again`
  String get wrong_code {
    return Intl.message(
      'Wrong code, please check it and try again',
      name: 'wrong_code',
      desc: '',
      args: [],
    );
  }

  /// `One moment…`
  String get one_moment {
    return Intl.message(
      'One moment…',
      name: 'one_moment',
      desc: '',
      args: [],
    );
  }

  /// `Sign in first`
  String get auth_needed_title {
    return Intl.message(
      'Sign in first',
      name: 'auth_needed_title',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to save favourite places, add your business and rate places.`
  String get auth_needed_desc {
    return Intl.message(
      'Sign in to save favourite places, add your business and rate places.',
      name: 'auth_needed_desc',
      desc: '',
      args: [],
    );
  }

  /// `Not now`
  String get not_now {
    return Intl.message(
      'Not now',
      name: 'not_now',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get sec_account {
    return Intl.message(
      'Account',
      name: 'sec_account',
      desc: '',
      args: [],
    );
  }

  /// `My activity`
  String get sec_activity {
    return Intl.message(
      'My activity',
      name: 'sec_activity',
      desc: '',
      args: [],
    );
  }

  /// `Preferences`
  String get sec_preferences {
    return Intl.message(
      'Preferences',
      name: 'sec_preferences',
      desc: '',
      args: [],
    );
  }

  /// `Support`
  String get sec_support {
    return Intl.message(
      'Support',
      name: 'sec_support',
      desc: '',
      args: [],
    );
  }

  /// `Password & security`
  String get password_security {
    return Intl.message(
      'Password & security',
      name: 'password_security',
      desc: '',
      args: [],
    );
  }

  /// `FAQ`
  String get faq_short {
    return Intl.message(
      'FAQ',
      name: 'faq_short',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get lang_name {
    return Intl.message(
      'English',
      name: 'lang_name',
      desc: '',
      args: [],
    );
  }

  /// `About the app`
  String get sec_about {
    return Intl.message(
      'About the app',
      name: 'sec_about',
      desc: '',
      args: [],
    );
  }

  /// `By using Madinatak you agree to the following terms.`
  String get terms_intro {
    return Intl.message(
      'By using Madinatak you agree to the following terms.',
      name: 'terms_intro',
      desc: '',
      args: [],
    );
  }

  /// `Using the app`
  String get terms_h1 {
    return Intl.message(
      'Using the app',
      name: 'terms_h1',
      desc: '',
      args: [],
    );
  }

  /// `Madinatak is a directory of places and services in your city. Use it lawfully and without harming others or the service.`
  String get terms_b1 {
    return Intl.message(
      'Madinatak is a directory of places and services in your city. Use it lawfully and without harming others or the service.',
      name: 'terms_b1',
      desc: '',
      args: [],
    );
  }

  /// `Your account`
  String get terms_h2 {
    return Intl.message(
      'Your account',
      name: 'terms_h2',
      desc: '',
      args: [],
    );
  }

  /// `You are responsible for the accuracy of your details and for keeping your password secret. Do not share your account.`
  String get terms_b2 {
    return Intl.message(
      'You are responsible for the accuracy of your details and for keeping your password secret. Do not share your account.',
      name: 'terms_b2',
      desc: '',
      args: [],
    );
  }

  /// `Places, offers and comments`
  String get terms_h3 {
    return Intl.message(
      'Places, offers and comments',
      name: 'terms_h3',
      desc: '',
      args: [],
    );
  }

  /// `Content you add must be accurate and must not infringe others' rights. We may remove content that breaks these terms.`
  String get terms_b3 {
    return Intl.message(
      'Content you add must be accurate and must not infringe others\' rights. We may remove content that breaks these terms.',
      name: 'terms_b3',
      desc: '',
      args: [],
    );
  }

  /// `Location and privacy`
  String get terms_h4 {
    return Intl.message(
      'Location and privacy',
      name: 'terms_h4',
      desc: '',
      args: [],
    );
  }

  /// `We use your location to show places near you. You can turn off location permission in your phone settings at any time.`
  String get terms_b4 {
    return Intl.message(
      'We use your location to show places near you. You can turn off location permission in your phone settings at any time.',
      name: 'terms_b4',
      desc: '',
      args: [],
    );
  }

  /// `Changes to the terms`
  String get terms_h5 {
    return Intl.message(
      'Changes to the terms',
      name: 'terms_h5',
      desc: '',
      args: [],
    );
  }

  /// `We may update these terms from time to time. Continuing to use the app means you accept the updated version.`
  String get terms_b5 {
    return Intl.message(
      'We may update these terms from time to time. Continuing to use the app means you accept the updated version.',
      name: 'terms_b5',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get something_wrong {
    return Intl.message(
      'Something went wrong',
      name: 'something_wrong',
      desc: '',
      args: [],
    );
  }

  /// `Nothing here right now`
  String get empty_generic_msg {
    return Intl.message(
      'Nothing here right now',
      name: 'empty_generic_msg',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to save your favourite places and find them again quickly.`
  String get fav_guest_msg {
    return Intl.message(
      'Sign in to save your favourite places and find them again quickly.',
      name: 'fav_guest_msg',
      desc: '',
      args: [],
    );
  }

  /// `Change password`
  String get change_password_row {
    return Intl.message(
      'Change password',
      name: 'change_password_row',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get faq_cat_all {
    return Intl.message(
      'All',
      name: 'faq_cat_all',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get faq_cat_account {
    return Intl.message(
      'Account',
      name: 'faq_cat_account',
      desc: '',
      args: [],
    );
  }

  /// `Places`
  String get faq_cat_places {
    return Intl.message(
      'Places',
      name: 'faq_cat_places',
      desc: '',
      args: [],
    );
  }

  /// `Offers`
  String get faq_cat_offers {
    return Intl.message(
      'Offers',
      name: 'faq_cat_offers',
      desc: '',
      args: [],
    );
  }

  /// `How do I create an account?`
  String get faq_q1 {
    return Intl.message(
      'How do I create an account?',
      name: 'faq_q1',
      desc: '',
      args: [],
    );
  }

  /// `From the Profile tab choose Create account, enter your name, phone and password, then confirm the code sent to your phone.`
  String get faq_a1 {
    return Intl.message(
      'From the Profile tab choose Create account, enter your name, phone and password, then confirm the code sent to your phone.',
      name: 'faq_a1',
      desc: '',
      args: [],
    );
  }

  /// `I forgot my password. What now?`
  String get faq_q2 {
    return Intl.message(
      'I forgot my password. What now?',
      name: 'faq_q2',
      desc: '',
      args: [],
    );
  }

  /// `On the sign-in screen tap Forgot password and enter your phone number. We will send you a reset code.`
  String get faq_a2 {
    return Intl.message(
      'On the sign-in screen tap Forgot password and enter your phone number. We will send you a reset code.',
      name: 'faq_a2',
      desc: '',
      args: [],
    );
  }

  /// `How do I change the language or theme?`
  String get faq_q3 {
    return Intl.message(
      'How do I change the language or theme?',
      name: 'faq_q3',
      desc: '',
      args: [],
    );
  }

  /// `From Profile tap the gear icon, then pick the language and appearance (light, dark or automatic).`
  String get faq_a3 {
    return Intl.message(
      'From Profile tap the gear icon, then pick the language and appearance (light, dark or automatic).',
      name: 'faq_a3',
      desc: '',
      args: [],
    );
  }

  /// `How do I add my place?`
  String get faq_q4 {
    return Intl.message(
      'How do I add my place?',
      name: 'faq_q4',
      desc: '',
      args: [],
    );
  }

  /// `From Profile open My places, then Add your place and fill in its details in four simple steps.`
  String get faq_a4 {
    return Intl.message(
      'From Profile open My places, then Add your place and fill in its details in four simple steps.',
      name: 'faq_a4',
      desc: '',
      args: [],
    );
  }

  /// `How do I save a place to favourites?`
  String get faq_q5 {
    return Intl.message(
      'How do I save a place to favourites?',
      name: 'faq_q5',
      desc: '',
      args: [],
    );
  }

  /// `Tap the heart on the place card. You will always find it in the Favourites tab.`
  String get faq_a5 {
    return Intl.message(
      'Tap the heart on the place card. You will always find it in the Favourites tab.',
      name: 'faq_a5',
      desc: '',
      args: [],
    );
  }

  /// `How do I get to a place on the map?`
  String get faq_q6 {
    return Intl.message(
      'How do I get to a place on the map?',
      name: 'faq_q6',
      desc: '',
      args: [],
    );
  }

  /// `Open the Map tab, pick the place and tap Directions to open the route in Google Maps.`
  String get faq_a6 {
    return Intl.message(
      'Open the Map tab, pick the place and tap Directions to open the route in Google Maps.',
      name: 'faq_a6',
      desc: '',
      args: [],
    );
  }

  /// `Where can I find offers?`
  String get faq_q7 {
    return Intl.message(
      'Where can I find offers?',
      name: 'faq_q7',
      desc: '',
      args: [],
    );
  }

  /// `The Offers tab lists the latest offers. Follow categories to get their offers first.`
  String get faq_a7 {
    return Intl.message(
      'The Offers tab lists the latest offers. Follow categories to get their offers first.',
      name: 'faq_a7',
      desc: '',
      args: [],
    );
  }

  /// `How do I contact support?`
  String get faq_q8 {
    return Intl.message(
      'How do I contact support?',
      name: 'faq_q8',
      desc: '',
      args: [],
    );
  }

  /// `From Profile choose Contact us and send your message, or reach us directly on WhatsApp.`
  String get faq_a8 {
    return Intl.message(
      'From Profile choose Contact us and send your message, or reach us directly on WhatsApp.',
      name: 'faq_a8',
      desc: '',
      args: [],
    );
  }

  /// `Buy & Sell`
  String get marketplace {
    return Intl.message(
      'Buy & Sell',
      name: 'marketplace',
      desc: '',
      args: [],
    );
  }

  /// `Buy and sell anything in your city`
  String get marketplace_desc {
    return Intl.message(
      'Buy and sell anything in your city',
      name: 'marketplace_desc',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get market_all {
    return Intl.message(
      'All',
      name: 'market_all',
      desc: '',
      args: [],
    );
  }

  /// `For sale`
  String get market_for_sale {
    return Intl.message(
      'For sale',
      name: 'market_for_sale',
      desc: '',
      args: [],
    );
  }

  /// `Wanted`
  String get market_wanted {
    return Intl.message(
      'Wanted',
      name: 'market_wanted',
      desc: '',
      args: [],
    );
  }

  /// `New`
  String get market_condition_new {
    return Intl.message(
      'New',
      name: 'market_condition_new',
      desc: '',
      args: [],
    );
  }

  /// `Used`
  String get market_condition_used {
    return Intl.message(
      'Used',
      name: 'market_condition_used',
      desc: '',
      args: [],
    );
  }

  /// `Negotiable`
  String get market_negotiable {
    return Intl.message(
      'Negotiable',
      name: 'market_negotiable',
      desc: '',
      args: [],
    );
  }

  /// `Sold`
  String get market_sold {
    return Intl.message(
      'Sold',
      name: 'market_sold',
      desc: '',
      args: [],
    );
  }

  /// `Posted`
  String get market_posted {
    return Intl.message(
      'Posted',
      name: 'market_posted',
      desc: '',
      args: [],
    );
  }

  /// `Search for a product…`
  String get market_search_hint {
    return Intl.message(
      'Search for a product…',
      name: 'market_search_hint',
      desc: '',
      args: [],
    );
  }

  /// `Post a product`
  String get market_add_product {
    return Intl.message(
      'Post a product',
      name: 'market_add_product',
      desc: '',
      args: [],
    );
  }

  /// `Edit product`
  String get market_edit_product {
    return Intl.message(
      'Edit product',
      name: 'market_edit_product',
      desc: '',
      args: [],
    );
  }

  /// `My products`
  String get market_my_products {
    return Intl.message(
      'My products',
      name: 'market_my_products',
      desc: '',
      args: [],
    );
  }

  /// `Listing title`
  String get market_product_title {
    return Intl.message(
      'Listing title',
      name: 'market_product_title',
      desc: '',
      args: [],
    );
  }

  /// `Product description`
  String get market_product_desc {
    return Intl.message(
      'Product description',
      name: 'market_product_desc',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get market_product_price {
    return Intl.message(
      'Price',
      name: 'market_product_price',
      desc: '',
      args: [],
    );
  }

  /// `Product photos`
  String get market_product_images {
    return Intl.message(
      'Product photos',
      name: 'market_product_images',
      desc: '',
      args: [],
    );
  }

  /// `Category`
  String get market_product_cat {
    return Intl.message(
      'Category',
      name: 'market_product_cat',
      desc: '',
      args: [],
    );
  }

  /// `Condition`
  String get market_product_condition {
    return Intl.message(
      'Condition',
      name: 'market_product_condition',
      desc: '',
      args: [],
    );
  }

  /// `Listing type`
  String get market_product_type {
    return Intl.message(
      'Listing type',
      name: 'market_product_type',
      desc: '',
      args: [],
    );
  }

  /// `Add at least one photo of the product`
  String get market_pls_add_image {
    return Intl.message(
      'Add at least one photo of the product',
      name: 'market_pls_add_image',
      desc: '',
      args: [],
    );
  }

  /// `Pick a product category`
  String get market_pls_select_cat {
    return Intl.message(
      'Pick a product category',
      name: 'market_pls_select_cat',
      desc: '',
      args: [],
    );
  }

  /// `Listing posted successfully`
  String get market_product_added {
    return Intl.message(
      'Listing posted successfully',
      name: 'market_product_added',
      desc: '',
      args: [],
    );
  }

  /// `Listing updated successfully`
  String get market_product_updated {
    return Intl.message(
      'Listing updated successfully',
      name: 'market_product_updated',
      desc: '',
      args: [],
    );
  }

  /// `No listings here`
  String get market_no_products {
    return Intl.message(
      'No listings here',
      name: 'market_no_products',
      desc: '',
      args: [],
    );
  }

  /// `Try another category or a different search.`
  String get market_no_products_desc {
    return Intl.message(
      'Try another category or a different search.',
      name: 'market_no_products_desc',
      desc: '',
      args: [],
    );
  }

  /// `You haven't posted anything yet`
  String get market_no_my_products {
    return Intl.message(
      'You haven\'t posted anything yet',
      name: 'market_no_my_products',
      desc: '',
      args: [],
    );
  }

  /// `Tap Post a product and start selling in a minute.`
  String get market_no_my_products_desc {
    return Intl.message(
      'Tap Post a product and start selling in a minute.',
      name: 'market_no_my_products_desc',
      desc: '',
      args: [],
    );
  }

  /// `Seller`
  String get market_seller {
    return Intl.message(
      'Seller',
      name: 'market_seller',
      desc: '',
      args: [],
    );
  }

  /// `views`
  String get market_views {
    return Intl.message(
      'views',
      name: 'market_views',
      desc: '',
      args: [],
    );
  }

  /// `Mark as sold`
  String get market_mark_sold {
    return Intl.message(
      'Mark as sold',
      name: 'market_mark_sold',
      desc: '',
      args: [],
    );
  }

  /// `Confirm this product has been sold?`
  String get market_mark_sold_confirm {
    return Intl.message(
      'Confirm this product has been sold?',
      name: 'market_mark_sold_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Sort`
  String get market_sort {
    return Intl.message(
      'Sort',
      name: 'market_sort',
      desc: '',
      args: [],
    );
  }

  /// `Newest`
  String get market_sort_newest {
    return Intl.message(
      'Newest',
      name: 'market_sort_newest',
      desc: '',
      args: [],
    );
  }

  /// `Lowest price`
  String get market_sort_price_asc {
    return Intl.message(
      'Lowest price',
      name: 'market_sort_price_asc',
      desc: '',
      args: [],
    );
  }

  /// `Highest price`
  String get market_sort_price_desc {
    return Intl.message(
      'Highest price',
      name: 'market_sort_price_desc',
      desc: '',
      args: [],
    );
  }

  /// `Nearest to you`
  String get market_sort_distance {
    return Intl.message(
      'Nearest to you',
      name: 'market_sort_distance',
      desc: '',
      args: [],
    );
  }

  /// `Price range`
  String get market_price_range {
    return Intl.message(
      'Price range',
      name: 'market_price_range',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get market_apply {
    return Intl.message(
      'Apply',
      name: 'market_apply',
      desc: '',
      args: [],
    );
  }

  /// `Reset`
  String get market_reset {
    return Intl.message(
      'Reset',
      name: 'market_reset',
      desc: '',
      args: [],
    );
  }

  /// `Contact seller`
  String get market_contact_seller {
    return Intl.message(
      'Contact seller',
      name: 'market_contact_seller',
      desc: '',
      args: [],
    );
  }

  /// `EGP`
  String get market_egp {
    return Intl.message(
      'EGP',
      name: 'market_egp',
      desc: '',
      args: [],
    );
  }

  /// `Ask for price`
  String get market_ask_price {
    return Intl.message(
      'Ask for price',
      name: 'market_ask_price',
      desc: '',
      args: [],
    );
  }

  /// `Filters`
  String get market_filters {
    return Intl.message(
      'Filters',
      name: 'market_filters',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get market_edit {
    return Intl.message(
      'Edit',
      name: 'market_edit',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get market_delete {
    return Intl.message(
      'Delete',
      name: 'market_delete',
      desc: '',
      args: [],
    );
  }

  /// `Delete this listing? This cannot be undone.`
  String get market_delete_confirm {
    return Intl.message(
      'Delete this listing? This cannot be undone.',
      name: 'market_delete_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Open link`
  String get ad_open_link {
    return Intl.message(
      'Open link',
      name: 'ad_open_link',
      desc: '',
      args: [],
    );
  }

  /// `starting bid`
  String get market_starting_bid {
    return Intl.message(
      'starting bid',
      name: 'market_starting_bid',
      desc: '',
      args: [],
    );
  }

  /// `Auction`
  String get market_auction {
    return Intl.message(
      'Auction',
      name: 'market_auction',
      desc: '',
      args: [],
    );
  }

  /// `Allow comments`
  String get market_allow_comments {
    return Intl.message(
      'Allow comments',
      name: 'market_allow_comments',
      desc: '',
      args: [],
    );
  }

  /// `Allow bidding`
  String get market_allow_bids {
    return Intl.message(
      'Allow bidding',
      name: 'market_allow_bids',
      desc: '',
      args: [],
    );
  }

  /// `List as an auction`
  String get market_is_auction {
    return Intl.message(
      'List as an auction',
      name: 'market_is_auction',
      desc: '',
      args: [],
    );
  }

  /// `Just now`
  String get notify_just_now {
    return Intl.message(
      'Just now',
      name: 'notify_just_now',
      desc: '',
      args: [],
    );
  }

  /// `{count} min ago`
  String notify_minutes_ago(Object count) {
    return Intl.message(
      '$count min ago',
      name: 'notify_minutes_ago',
      desc: '',
      args: [count],
    );
  }

  /// `{count} h ago`
  String notify_hours_ago(Object count) {
    return Intl.message(
      '$count h ago',
      name: 'notify_hours_ago',
      desc: '',
      args: [count],
    );
  }

  /// `{count} d ago`
  String notify_days_ago(Object count) {
    return Intl.message(
      '$count d ago',
      name: 'notify_days_ago',
      desc: '',
      args: [count],
    );
  }

  /// `Mark all as read`
  String get notify_mark_all_read {
    return Intl.message(
      'Mark all as read',
      name: 'notify_mark_all_read',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notify_push_enabled {
    return Intl.message(
      'Notifications',
      name: 'notify_push_enabled',
      desc: '',
      args: [],
    );
  }

  /// `Enter your mobile number and we'll text you a verification code`
  String get reset_pass_subtitle {
    return Intl.message(
      'Enter your mobile number and we\'ll text you a verification code',
      name: 'reset_pass_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Report`
  String get report_content {
    return Intl.message(
      'Report',
      name: 'report_content',
      desc: '',
      args: [],
    );
  }

  /// `Report this content`
  String get report_title {
    return Intl.message(
      'Report this content',
      name: 'report_title',
      desc: '',
      args: [],
    );
  }

  /// `Pick a reason and we'll review it shortly.`
  String get report_subtitle {
    return Intl.message(
      'Pick a reason and we\'ll review it shortly.',
      name: 'report_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Spam or advertising`
  String get report_reason_spam {
    return Intl.message(
      'Spam or advertising',
      name: 'report_reason_spam',
      desc: '',
      args: [],
    );
  }

  /// `Scam or fraud`
  String get report_reason_scam {
    return Intl.message(
      'Scam or fraud',
      name: 'report_reason_scam',
      desc: '',
      args: [],
    );
  }

  /// `Offensive content`
  String get report_reason_offensive {
    return Intl.message(
      'Offensive content',
      name: 'report_reason_offensive',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect information`
  String get report_reason_wrong {
    return Intl.message(
      'Incorrect information',
      name: 'report_reason_wrong',
      desc: '',
      args: [],
    );
  }

  /// `Another reason`
  String get report_reason_other {
    return Intl.message(
      'Another reason',
      name: 'report_reason_other',
      desc: '',
      args: [],
    );
  }

  /// `More details (optional)`
  String get report_note_hint {
    return Intl.message(
      'More details (optional)',
      name: 'report_note_hint',
      desc: '',
      args: [],
    );
  }

  /// `Send report`
  String get report_send {
    return Intl.message(
      'Send report',
      name: 'report_send',
      desc: '',
      args: [],
    );
  }

  /// `Your report has been received and will be reviewed.`
  String get report_done {
    return Intl.message(
      'Your report has been received and will be reviewed.',
      name: 'report_done',
      desc: '',
      args: [],
    );
  }

  /// `Block seller`
  String get block_user {
    return Intl.message(
      'Block seller',
      name: 'block_user',
      desc: '',
      args: [],
    );
  }

  /// `Block this user? You won't see their listings again.`
  String get block_user_confirm {
    return Intl.message(
      'Block this user? You won\'t see their listings again.',
      name: 'block_user_confirm',
      desc: '',
      args: [],
    );
  }

  /// `User blocked.`
  String get block_user_done {
    return Intl.message(
      'User blocked.',
      name: 'block_user_done',
      desc: '',
      args: [],
    );
  }

  /// `We're under maintenance`
  String get maintenance_title {
    return Intl.message(
      'We\'re under maintenance',
      name: 'maintenance_title',
      desc: '',
      args: [],
    );
  }

  /// `We're shipping a few quick updates. Please check back shortly.`
  String get maintenance_message {
    return Intl.message(
      'We\'re shipping a few quick updates. Please check back shortly.',
      name: 'maintenance_message',
      desc: '',
      args: [],
    );
  }

  /// `A new version is available`
  String get force_update_title {
    return Intl.message(
      'A new version is available',
      name: 'force_update_title',
      desc: '',
      args: [],
    );
  }

  /// `Your version is out of date. Please update to continue.`
  String get force_update_message {
    return Intl.message(
      'Your version is out of date. Please update to continue.',
      name: 'force_update_message',
      desc: '',
      args: [],
    );
  }

  /// `{count} m²`
  String re_area(Object count) {
    return Intl.message(
      '$count m²',
      name: 're_area',
      desc: '',
      args: [count],
    );
  }

  /// `{count} rooms`
  String re_rooms(Object count) {
    return Intl.message(
      '$count rooms',
      name: 're_rooms',
      desc: '',
      args: [count],
    );
  }

  /// `{count} bath`
  String re_bathrooms(Object count) {
    return Intl.message(
      '$count bath',
      name: 're_bathrooms',
      desc: '',
      args: [count],
    );
  }

  /// `Floor {count}`
  String re_floor(Object count) {
    return Intl.message(
      'Floor $count',
      name: 're_floor',
      desc: '',
      args: [count],
    );
  }

  /// `Employer`
  String get job_company {
    return Intl.message(
      'Employer',
      name: 'job_company',
      desc: '',
      args: [],
    );
  }

  /// `Apply`
  String get job_apply {
    return Intl.message(
      'Apply',
      name: 'job_apply',
      desc: '',
      args: [],
    );
  }

  /// `Open now`
  String get place_open_now {
    return Intl.message(
      'Open now',
      name: 'place_open_now',
      desc: '',
      args: [],
    );
  }

  /// `Closed now`
  String get place_closed_now {
    return Intl.message(
      'Closed now',
      name: 'place_closed_now',
      desc: '',
      args: [],
    );
  }

  /// `Sunday`
  String get sunday {
    return Intl.message(
      'Sunday',
      name: 'sunday',
      desc: '',
      args: [],
    );
  }

  /// `Monday`
  String get monday {
    return Intl.message(
      'Monday',
      name: 'monday',
      desc: '',
      args: [],
    );
  }

  /// `Tuesday`
  String get tuesday {
    return Intl.message(
      'Tuesday',
      name: 'tuesday',
      desc: '',
      args: [],
    );
  }

  /// `Wednesday`
  String get wednesday {
    return Intl.message(
      'Wednesday',
      name: 'wednesday',
      desc: '',
      args: [],
    );
  }

  /// `Thursday`
  String get thursday {
    return Intl.message(
      'Thursday',
      name: 'thursday',
      desc: '',
      args: [],
    );
  }

  /// `Friday`
  String get friday {
    return Intl.message(
      'Friday',
      name: 'friday',
      desc: '',
      args: [],
    );
  }

  /// `Saturday`
  String get saturday {
    return Intl.message(
      'Saturday',
      name: 'saturday',
      desc: '',
      args: [],
    );
  }

  /// `Closed`
  String get closed {
    return Intl.message(
      'Closed',
      name: 'closed',
      desc: '',
      args: [],
    );
  }

  /// `Property details (optional)`
  String get re_details {
    return Intl.message(
      'Property details (optional)',
      name: 're_details',
      desc: '',
      args: [],
    );
  }

  /// `Area (m²)`
  String get re_area_label {
    return Intl.message(
      'Area (m²)',
      name: 're_area_label',
      desc: '',
      args: [],
    );
  }

  /// `Rooms`
  String get re_rooms_label {
    return Intl.message(
      'Rooms',
      name: 're_rooms_label',
      desc: '',
      args: [],
    );
  }

  /// `Bathrooms`
  String get re_bathrooms_label {
    return Intl.message(
      'Bathrooms',
      name: 're_bathrooms_label',
      desc: '',
      args: [],
    );
  }

  /// `Floor`
  String get re_floor_label {
    return Intl.message(
      'Floor',
      name: 're_floor_label',
      desc: '',
      args: [],
    );
  }

  /// `Owner's reply`
  String get owner_reply {
    return Intl.message(
      'Owner\'s reply',
      name: 'owner_reply',
      desc: '',
      args: [],
    );
  }

  /// `Reply to review`
  String get reply_to_review {
    return Intl.message(
      'Reply to review',
      name: 'reply_to_review',
      desc: '',
      args: [],
    );
  }

  /// `Write your reply…`
  String get reply_hint {
    return Intl.message(
      'Write your reply…',
      name: 'reply_hint',
      desc: '',
      args: [],
    );
  }

  /// `Reply saved`
  String get reply_sent {
    return Intl.message(
      'Reply saved',
      name: 'reply_sent',
      desc: '',
      args: [],
    );
  }

  /// `Comments`
  String get product_comments {
    return Intl.message(
      'Comments',
      name: 'product_comments',
      desc: '',
      args: [],
    );
  }

  /// `Write a comment or ask the seller…`
  String get product_comment_hint {
    return Intl.message(
      'Write a comment or ask the seller…',
      name: 'product_comment_hint',
      desc: '',
      args: [],
    );
  }

  /// `Comments are turned off for this listing`
  String get product_comments_closed {
    return Intl.message(
      'Comments are turned off for this listing',
      name: 'product_comments_closed',
      desc: '',
      args: [],
    );
  }

  /// `No comments yet — be the first to ask`
  String get product_no_comments {
    return Intl.message(
      'No comments yet — be the first to ask',
      name: 'product_no_comments',
      desc: '',
      args: [],
    );
  }

  /// `New job alerts`
  String get alerts_jobs {
    return Intl.message(
      'New job alerts',
      name: 'alerts_jobs',
      desc: '',
      args: [],
    );
  }

  /// `New property alerts`
  String get alerts_real_estate {
    return Intl.message(
      'New property alerts',
      name: 'alerts_real_estate',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
