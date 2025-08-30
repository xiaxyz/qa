class DateUtils {
  toString(date: Date) {
    return `${date.getFullYear()}/${date.getMonth() + 1}/${date.getDay()} ${date.getHours()}:${date.getMinutes()}`;
  }
}

export const dateUtils = new DateUtils();