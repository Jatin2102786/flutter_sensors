import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
// import 'package:webview_flutter/webview_flutter.dart';

class WebView extends StatefulWidget {
  const WebView({super.key});

  @override
  State<WebView> createState() => _WebViewState();
}

class _WebViewState extends State<WebView> with WidgetsBindingObserver {
  // late final WebViewController _controller;

  // @override
  // void initState() {
  //   super.initState();
  //
  //   WidgetsBinding.instance.addObserver(this);
  //   _controller = WebViewController();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     _controller
  //       ..setJavaScriptMode(JavaScriptMode.unrestricted)
  //       ..enableZoom(true)
  //       ..loadRequest(Uri.parse('https://www.bugatti.com/'));
  //   });
  // }

  // @override
  // void dispose() {
  //   WidgetsBinding.instance.removeObserver(this);
  //   _controller.loadRequest(Uri.parse('about:blank'));
  //   _controller.clearCache();
  //   super.dispose();
  // }

  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) {
  //   if (state == AppLifecycleState.resumed) {
  //     // Rebuild or reload webview
  //     _controller.reload(); // or re-load the page URL again
  //   }
  // }

  // Optional: Stop loading if app is backgrounded
  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) {
  //   if (state == AppLifecycleState.paused) {
  //     _controller.loadRequest(Uri.parse('about:blank')); // Optional safety
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return InAppWebView(
      initialUrlRequest: URLRequest(
        url: WebUri("https://www.bugatti.com/"),
      ),

      initialOptions: InAppWebViewGroupOptions(
        crossPlatform: InAppWebViewOptions(
          javaScriptEnabled: true,
          supportZoom: true,


        ),
      ),
    );
  }
}
