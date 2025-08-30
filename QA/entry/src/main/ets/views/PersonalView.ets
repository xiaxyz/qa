import { personalComponent } from "../component/personal/PersonalComponent";

@ComponentV2
struct PersonalView {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  build() {
    Column() {
      personalComponent()
    }
    .height("100%")
    .width("100%")
  }
}

@Builder
export function personalView() {
  PersonalView()
}