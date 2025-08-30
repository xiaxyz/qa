import { homeView } from '../views/HomeView';
import { personalView } from '../views/PersonalView';
import { remindView } from '../views/RemindView';
import { chatView } from '../views/ChatView';
import { searchComponent } from '../component/SearchComponent';
import { loginComponent } from '../component/LoginComponent';
import { AvoidHeight } from '../component/data/AvoidHeight';
import { settingsComponent } from '../component/SettingsComponent';
import { askQuestionsComponent } from '../component/AskQuestionsComponent';
import { answerComponent, AnswerComponentParam } from '../component/AnswerComponent';
import { writeAnswerComponent, WriteAnswerComponentParam } from '../component/WriteAnswerComponent';
import { userHomeComponent, UserHomeComponentParam } from '../component/UserHomeComponent';
import { userInfo } from '../component/data/UserInfo';
import { promptUtils } from '../utils/prompt/PromptUtils';
import { signupComponent } from '../component/SignupComponent';
import { searchResultComponent, SearchResultComponentParam } from '../component/SearchResultComponent';

export interface IndexTabItemInfoParam {
  name: Resource;
  normalImage: Resource;
  selectedImage: Resource;
}

export interface IndexTabItemUseParam {
  selected: boolean;
}

export interface IndexTabItemParam {
  info: IndexTabItemInfoParam;
  use: IndexTabItemUseParam;
}

export enum PathName {
  Search = "SearchComponent",
  SearchResult = "SearchResultComponent",
  Login = "LoginComponent",
  Signup = "SignupComponent",
  Settings = "SettingsComponent",
  AskQuestion = "AskQuestionsComponent",
  Answer = "AnswerComponent",
  WriteAnswer = "WriteAnswerComponent",
  UserHome = "UserHomeComponent"
}

@Builder
export function indexTabItem(param: IndexTabItemParam) {
  Column() {
    if (param.use.selected) {
      Image(param.info.selectedImage)
        .width(36)
        .aspectRatio(1)
        .fillColor($r("app.color.svg_fill"))
    } else {
      Image(param.info.normalImage)
        .width(36)
        .aspectRatio(1)
        .fillColor($r("app.color.svg_fill"))
    }
    Text(param.info.name)
  }
}

@Entry
@ComponentV2
struct Index {
  @Provider("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local currentIndex: number = 0;
  @Local bindSheetAddShow: boolean = false;
  tabsController: TabsController = new TabsController();
  tabsBuilder: ([WrappedBuilder<[]>, WrappedBuilder<[IndexTabItemParam]>, IndexTabItemInfoParam] | undefined)[] = [
    [wrapBuilder(homeView), wrapBuilder(indexTabItem),
      { name: $r("app.string.tabHome"), normalImage: $r("app.media.home"), selectedImage: $r("app.media.home_fill") }],
    [wrapBuilder(chatView), wrapBuilder(indexTabItem),
      { name: $r("app.string.tabChat"), normalImage: $r("app.media.chat"), selectedImage: $r("app.media.chat_fill") }],
    undefined,
    [wrapBuilder(remindView), wrapBuilder(indexTabItem),
      {
        name: $r("app.string.tabRemind"),
        normalImage: $r("app.media.remind"),
        selectedImage: $r("app.media.remind_fill")
      }],
    [wrapBuilder(personalView), wrapBuilder(indexTabItem),
      {
        name: $r("app.string.tabPersonal"),
        normalImage: $r("app.media.personal"),
        selectedImage: $r("app.media.personal_fill")
      }]
  ];

  @Builder
  pathMap(name: string, param: object) {
    if (name == PathName.Search) {
      searchComponent()
    } else if (name == PathName.SearchResult) {
      searchResultComponent(param as SearchResultComponentParam)
    } else if (name == PathName.Login) {
      loginComponent()
    } else if (name == PathName.Signup) {
      signupComponent()
    } else if (name == PathName.Settings) {
      settingsComponent()
    } else if (name == PathName.AskQuestion) {
      askQuestionsComponent()
    } else if (name == PathName.Answer) {
      answerComponent(param as AnswerComponentParam)
    } else if (name == PathName.WriteAnswer) {
      writeAnswerComponent(param as WriteAnswerComponentParam)
    } else if (name == PathName.UserHome) {
      userHomeComponent(param as UserHomeComponentParam)
    }
  }

  @Builder
  tabs() {
    Tabs({ controller: this.tabsController }) {
      Repeat(this.tabsBuilder).each((item0) => {
        TabContent() {
          if (item0.item) {
            item0.item[0].builder()
          }
        }
      })
    }
    .barHeight(0)
    .layoutWeight(1)
    .scrollable(false)
    .onAppear(() => {
      this.tabsController.changeIndex(this.currentIndex);
    })
  }

  @Builder
  tabBar() {
    Row() {
      Repeat(this.tabsBuilder).each((item0) => {
        Column() {
          if (item0.item) {
            item0.item[1].builder({ info: item0.item[2], use: { selected: item0.index == this.currentIndex } })
          } else {
            Stack() {
              Text("+")
                .fontColor(0xffffff)
                .fontSize(36)
                .fontWeight(FontWeight.Bold)
            }
            .backgroundColor($r("app.color.theme"))
            .width(48)
            .aspectRatio(1)
            .borderRadius("50%")
            .bindSheet(this.bindSheetAddShow!!, this.bindSheetAdd(), { height: SheetSize.MEDIUM })
            .onClick(() => {
              this.bindSheetAddShow = !this.bindSheetAddShow;
            })
          }
        }
        .onClick(() => {
          if (item0.item) {
            this.currentIndex = item0.index;
            this.tabsController.changeIndex(this.currentIndex);
          }
        })
      })
    }
    .height(60)
    .width("100%")
    .justifyContent(FlexAlign.SpaceAround)
    .shadow({
      radius: 2
    })
  }

  @Builder
  bindSheetAdd() {
    Column() {
      Row() {
        Row() {
          Text($r("app.string.askQuestion"))
            .fontColor($r("app.color.primary_font"))
          Image($r("app.media.right"))
            .width(24)
            .aspectRatio(1)
        }
        .width("100%")
        .padding(12)
        .backgroundColor($r("app.color.theme"))
        .justifyContent(FlexAlign.SpaceBetween)
        .border({ radius: 10 })
        .onClick(() => {
          if (userInfo.id) {
            this.bindSheetAddShow = false;
            this.pathStack.pushPath({ name: PathName.AskQuestion });
          } else {
            promptUtils.showToast(this.getUIContext(), $r("app.string.pleaseLogin"));
          }
        })
      }
    }
    .padding({ left: 12, right: 12, top: 60 })
  }

  build() {
    RelativeContainer() {
      Navigation(this.pathStack) {
        Column() {
          this.tabs()
          this.tabBar()
        }
      }
      .navDestination(this.pathMap)
      .hideTitleBar(true)
      .hideToolBar(true)
    }
    .padding({
      top: `${AvoidHeight.instance().top}px`,
      bottom: `${AvoidHeight.instance().bottom}px`
    })
    .height('100%')
    .width('100%')
  }
}