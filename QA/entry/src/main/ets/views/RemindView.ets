

@ComponentV2
struct RemindView {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  build() {
    Column() {
      Text("Remind")
        .fontSize(30)
        .fontColor(0xff0000)
    }
    .height("100%")
    .width("100%")
  }
}

@Builder
export function remindView() {
  RemindView()
}