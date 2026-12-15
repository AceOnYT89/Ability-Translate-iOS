import SwiftUI
import WebKit

struct SiteWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(frame: .zero, configuration: config)
        let dark = UIColor(red: 0.039, green: 0.039, blue: 0.043, alpha: 1)
        webView.isOpaque = false
        webView.backgroundColor = dark
        webView.scrollView.backgroundColor = dark
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.scrollView.bounces = false

        if let url = Bundle.main.url(forResource: "index", withExtension: "html"),
           let html = try? String(contentsOf: url, encoding: .utf8) {
            // An https base URL gives the page a normal origin, so its web requests and saved history work.
            webView.loadHTMLString(html, baseURL: URL(string: "https://abilitytranslate.app/"))
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
