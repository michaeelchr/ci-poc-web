const { marked } = require("marked");
const dayjs = require("dayjs");
const fs = require("fs");
fs.mkdirSync("dist", { recursive: true });
fs.writeFileSync("dist/index.html", marked.parse(`# ci-poc-web\n\nbuilt ${dayjs().format()}`));
