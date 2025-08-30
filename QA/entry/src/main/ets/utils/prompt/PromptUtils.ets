
class PromptUtils {
  showToast(uiContext: UIContext, message: string | Resource) {
    const promptAction = uiContext.getPromptAction();
    promptAction.showToast({ message: message })
  }
}

export const promptUtils = new PromptUtils();