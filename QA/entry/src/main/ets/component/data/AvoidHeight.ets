
@ObservedV2
export class AvoidHeight {
  @Trace keyboard?: number;
  @Trace navigation?: number;
  @Trace system?: number;
  @Trace private static avoidArea = new AvoidHeight();

  @Computed
  get top() {
    return this.system!;
  }

  @Computed
  get bottom() {
    return this.keyboard! + this.navigation!;
  }

  private constructor() {
  }

  static instance() {
    return AvoidHeight.avoidArea;
  }
}
