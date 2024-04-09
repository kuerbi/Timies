//
//  LicensesViewController.swift
//  MindfulMaker
//
//  Created by Michael Golenia on 06.04.24.
//

import UIKit
import WebKit

class LicensesViewController: UIViewController {
    @IBOutlet weak var webView: WKWebView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        webView.navigationDelegate = self
                
        if let htmlPath = Bundle.main.path(forResource: "licenses", ofType: "html") {
           do {
               let htmlString = try String(contentsOfFile: htmlPath, encoding: .utf8)
               print(htmlString)
               webView.loadHTMLString(htmlString, baseURL: nil)
           } catch {
               print("Error loading HTML file:", error)
           }
        }
    }
}


extension LicensesViewController: WKNavigationDelegate {
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
          guard let url = navigationAction.request.url else {
              decisionHandler(.allow)
              return
          }

        // Überprüfe, ob es sich um eine externe URL handelt
        if let host = url.host, !host.contains("localhost") {
            // Öffne externe Links im Browser
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
            decisionHandler(.cancel)
        } else {
            // Interne Links im Webview öffnen
            decisionHandler(.allow)
        }
      }
}
