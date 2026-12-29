import SwiftUI
import WebKit
struct ContentView: View { var body: some View { WebView().ignoresSafeArea() } }
struct WebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let w = WKWebView()
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            w.loadFileURL(url, allowingReadAccessTo: url.deletingLastPathComponent())
        }
        return w
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
