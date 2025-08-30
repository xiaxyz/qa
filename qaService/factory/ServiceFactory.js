import { default as fs } from "fs"
import { default as path } from "path"
import { default as url } from "url";

const fileName = url.fileURLToPath(import.meta.url);
const dirName = path.dirname(fileName)

const serviceFactory = await (async () => {
    let obj = {};
    const servicesDir = path.join(dirName, "../services");
    const files = fs.readdirSync(servicesDir);

    for (const file of files) {
        try {
            const filePath = path.join(servicesDir, file);
            const fileUrl = url.pathToFileURL(filePath).href;
            const module = await import(fileUrl);
            const ServiceClass = module.default;
            const propertyName = path.parse(file).name.replace(/^[A-Z]/, p => p.toLowerCase());
            if (typeof ServiceClass === "function") {
                obj[propertyName] = new ServiceClass();
            }
        } catch (error) {
            console.error(`Error loading service ${file}:`, error);
        }
    }

    return obj;
})();

export default serviceFactory;