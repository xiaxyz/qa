class EventHubUtils {

  subscribe(context: Context, name: string, callback: Function) {
    context.eventHub.on(name, callback);
  }

  emit(context: Context, name: string, ...args: object[]) {
    context.eventHub.emit(name, ...args);
  }
}

export const eventHubUtils = new EventHubUtils();