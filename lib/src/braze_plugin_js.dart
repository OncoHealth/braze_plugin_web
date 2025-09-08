import 'dart:js_interop';

/// Helper function to convert List<String> to JSArray<JSString>
JSArray<JSString> convertStringListToJS(List<String> list) {
  return list.map((e) => e.toJS).toList().toJS;
}

/// JSON.parse function from JavaScript
@JS('JSON.parse')
external JSAny? jsonParse(String obj);

/// Braze SDK JS interface
@JS('braze')
external BrazeJS get braze;

@JS()
@staticInterop
class BrazeJS {}

extension BrazePluginJS on BrazeJS {
  external void initialize(String apiKey, InitializationOptions? options);

  external void automaticallyShowInAppMessages();

  external void changeUser(String userId, String? signature);

  external User getUser();

  external void logCustomEvent(
    String eventName,
    JSAny? eventProperties,
  );

  external void openSession();

  external void requestImmediateDataFlush();
}

/// Provides further customization for initializing the [BrazeClient]
@JS()
extension type InitializationOptions._(JSObject _) implements JSObject {
  external factory InitializationOptions({
    bool? allowCrawlerActivity,
    bool? allowUserSuppliedJavascript,
    String? appVersion,
    String baseUrl,
    String? contentSecurityNonce,
    bool? disablePushTokenMaintenance,
    bool? doNotLoadFontAwesome,
    bool? enableLogging,
    JSArray<JSString>? devicePropertyAllowlist,
    bool? enableSdkAuthentication,
    int? inAppMessageZIndex,
    String? localization,
    bool? manageServiceWorkerExternally,
    int? minimumIntervalBetweenTriggerActionsInSeconds,
    bool? noCookies,
    bool? openCardsInNewTab,
    bool? openInAppMessagesInNewTab,
    bool? requireExplicitInAppMessageDismissal,
    String? safariWebsitePushId,
    String? serviceWorkerLocation,
    int? sessionTimeoutInSeconds,
  });

  external bool? get allowCrawlerActivity;
  external set allowCrawlerActivity(bool? v);

  external bool? get allowUserSuppliedJavascript;
  external set allowUserSuppliedJavascript(bool? v);

  external String? get appVersion;
  external set appVersion(String? v);

  external String get baseUrl;
  external set baseUrl(String v);

  external String? get contentSecurityNonce;
  external set contentSecurityNonce(String? v);

  external bool? get disablePushTokenMaintenance;
  external set disablePushTokenMaintenance(bool? v);

  external bool? get doNotLoadFontAwesome;
  external set doNotLoadFontAwesome(bool? v);

  external bool? get enableLogging;
  external set enableLogging(bool? v);

  external JSArray<JSString>? get devicePropertyAllowlist;
  external set devicePropertyAllowlist(JSArray<JSString>? v);

  external bool? get enableSdkAuthentication;
  external set enableSdkAuthentication(bool? v);

  external int? get inAppMessageZIndex;
  external set inAppMessageZIndex(int? v);

  external String? get localization;
  external set localization(String? v);

  external bool? get manageServiceWorkerExternally;
  external set manageServiceWorkerExternally(bool? v);

  external int? get minimumIntervalBetweenTriggerActionsInSeconds;
  external set minimumIntervalBetweenTriggerActionsInSeconds(int? v);

  external bool? get noCookies;
  external set noCookies(bool? v);

  external bool? get openCardsInNewTab;
  external set openCardsInNewTab(bool? v);

  external bool? get openInAppMessagesInNewTab;
  external set openInAppMessagesInNewTab(bool? v);

  external bool? get requireExplicitInAppMessageDismissal;
  external set requireExplicitInAppMessageDismissal(bool? v);

  external String? get safariWebsitePushId;
  external set safariWebsitePushId(String? v);

  external String? get serviceWorkerLocation;
  external set serviceWorkerLocation(String? v);

  external int? get sessionTimeoutInSeconds;
  external set sessionTimeoutInSeconds(int? v);
}

/// User interface for Braze SDK
@JS()
extension type User._(JSObject _) implements JSObject {
  external void setCountry(String? country);

  external void setCustomUserAttribute(String key, JSAny? value, bool? merge);
}
