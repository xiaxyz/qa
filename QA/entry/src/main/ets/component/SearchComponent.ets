import { PathName } from "../pages/Index";
import { SearchResultComponentParam } from "./SearchResultComponent";

@ComponentV2
struct SearchComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local title: string = "";

  build() {
    NavDestination() {
      Column() {
        Row({ space: 12 }) {
          Image($r("app.media.left"))
            .width(32)
            .aspectRatio(1)
            .fillColor($r("app.color.svg_fill"))
            .onClick(() => {
              this.pathStack.pop();
            })
          Row() {
            Stack() {
              Image($r("app.media.search"))
                .width(24)
                .aspectRatio(1)
                .fillColor($r("app.color.svg_fill"))
            }
            .height("100%")
            .aspectRatio(1)
            .border({ radius: { topLeft: "50%", bottomLeft: "50%" } })
            .backgroundColor($r("app.color.input_background"))

            TextInput({ text: this.title!! })
              .height("100%")
              .border({ radius: { topRight: "50%", bottomRight: "50%" } })
              .backgroundColor($r("app.color.input_background"))
              .layoutWeight(1)
          }
          .layoutWeight(1)

          Text($r("app.string.search"))
            .fontSize(16)
            .fontColor($r("app.color.theme"))
            .onClick(() => {
              this.pathStack.pushPath({
                name: PathName.SearchResult,
                param: { title: this.title } as SearchResultComponentParam
              })
            })
        }
        .width("100%")
        .height(36)
      }
      .height("100%")
      .width("100%")
      .padding({ left: 12, right: 12 })
    }
    .hideTitleBar(true)
    .hideToolBar(true)
  }
}

@Builder
export function searchComponent() {
  SearchComponent()
}