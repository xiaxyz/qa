import { webview } from '@kit.ArkWeb';

@ComponentV2
struct ChatComponent {
  webController: webview.WebviewController = new webview.WebviewController();
  build() {
    Web({
      src: "https://www.deepseek.com/",
      controller: this.webController,
      renderMode: RenderMode.SYNC_RENDER
    })
      .domStorageAccess(true)
      .fileAccess(true)
      .imageAccess(true)
      .javaScriptAccess(true)
      .onlineImageAccess(true)
      .databaseAccess(true)
      .geolocationAccess(true)
      .darkMode(WebDarkMode.Auto)
  }
}

@Builder
export function chatComponent() {
  ChatComponent()
}