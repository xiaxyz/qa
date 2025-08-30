import { chatComponent } from "../component/chat/ChatComponent";

@ComponentV2
struct ChatView {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  build() {
    Column() {
      chatComponent()
    }
    .height("100%")
    .width("100%")
  }
}


@Builder
export function chatView() {
  ChatView()
}
