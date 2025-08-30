
@ObservedV2
export class PageInfo {
  @Trace size?: number;
  @Trace index?: number;

  constructor() {
  }
}

export interface IPageInfo {
  pageSize: number;
  pageIndex: number;
}