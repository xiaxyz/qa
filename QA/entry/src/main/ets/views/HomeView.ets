import { homeComponent } from "../component/home/HomeComponent";

@ComponentV2
struct HomeView {

  build() {
    Column() {
      homeComponent()
    }
    .height("100%")
    .width("100%")
  }
}

@Builder
export function homeView() {
  HomeView()
}
