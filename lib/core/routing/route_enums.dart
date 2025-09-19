enum Routes {
  mobileSplashScreen('/mobileSplashScreen'),
  mobileOnBoardingScreen('/mobileOnBoardingScreen'),
  vinNumberBarcodeScan('/vinNumberBarcodeScan'),

  home('/home'),
  about('/about'),
  features('/features'),
  faqs('/faqs'),
  helpCenter('/helpCenter'),
  aboutApp('/helpCaboutAppenter'),
  updateNormalUserProfile('/updateNormalUserProfile'),
  homeSearchResults('/homeSearchResults'),
  login('/login'),
  otpVerification('/otpVerification'),
  userRegistration('/userRegistration'),
  userProfile('/userProfile'),
  userProfileMenu('/userProfileMenu'),
  vendorProfileDetails('/vendorProfileDetails'),
  userProfileSelectBussinessType('/userProfileSelectBussinessType'),
  garageProfileDetails('/garageProfileDetails'),
  updateGarageProfileDetails('/updateGarageProfileDetails'),
  resetPassward('/resetPassward'),
  legalAndSupport('/legalAndSupport'),
  resetPasswardVerificationCode('/resetPasswardVerificationCode'),
  setNewPassward('/setNewPassward'),
  resetPasswardBy('/resetPasswardBy'),
  privacyPolicy('/privacyPolicy'),
  termsAndCondition('/termsAndCondition'),

  userGeneralInformation('/userGeneralInformation'),
  garageNotifications('/garageNotifications'),

  //========================  FOR MOBILE WEB VIEW PROFILE SECTION ROUTES

  personalInformationPage('/personalInformationPage'),
  bussinessDetails('/bussinessDetails'),
  updateUser('/updateUser'),
  myProfile('/myProfile'),
  // ----------------------------- VENDOR ---------------------------

  vendorDashboard('/vendorDashboard'),
  vendorDashboardMain('/vendorDashboardMain'),
  allPartsDashboard('/allPartsDashboard'),
  vendorNotification('/vendorNotification'),
  checkProfileVerificationSection('/checkProfileVerificationSection'),
  allVendorProfiles('/allVendorProfiles'),
  vendorProfileStates('/vendorProfileStates'),
  updateVendorProfile('/updateVendorProfile'),
  addPartsMain('/addPartsMain'),
  partsUpdate('/partsUpdate'),
  subscriptionMainPage('/subscriptionMainPage');

  const Routes(this.path);

  final String path;
}
