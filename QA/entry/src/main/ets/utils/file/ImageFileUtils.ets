import { photoAccessHelper } from '@kit.MediaLibraryKit'
import { fileIo } from '@kit.CoreFileKit';
import { util } from '@kit.ArkTS';

class ImageFileUtils {
  photoSelectOptions?: photoAccessHelper.PhotoSelectOptions;
  photoViewPicker?: photoAccessHelper.PhotoViewPicker;

  constructor() {
    if (canIUse("SystemCapability.FileManagement.PhotoAccessHelper.Core")) {
      this.photoSelectOptions = new photoAccessHelper.PhotoSelectOptions();
      this.photoSelectOptions.MIMEType = photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE;
      this.photoViewPicker = new photoAccessHelper.PhotoViewPicker();
    }
  }

  select(count: number) {
    if (canIUse("SystemCapability.FileManagement.PhotoAccessHelper.Core")) {
      this.photoSelectOptions!.maxSelectNumber = count;
      return this.photoViewPicker?.select(this.photoSelectOptions).then(async (result) => {
        const uris = result.photoUris;
        const imageString:string[] = [];
        const base64Helper = new util.Base64Helper();
        if (canIUse("SystemCapability.FileManagement.File.FileIO")) {
          for (let i = 0; i < uris.length; ++i) {
            const file = fileIo.openSync(uris[i], fileIo.OpenMode.READ_ONLY);
            const stat = fileIo.statSync(file.fd);
            const arrBuffer = new ArrayBuffer(stat.size);
            fileIo.readSync(file.fd, arrBuffer);
            fileIo.closeSync(file);
            imageString.push(`data:image/png;base64,${base64Helper.encodeToStringSync(new Uint8Array(arrBuffer))}`);
          }
        }
        console.log(`image: ${imageString}`);
        return imageString;
      });
    }
    return;
  }
}

export const imageFileUtils = new ImageFileUtils();