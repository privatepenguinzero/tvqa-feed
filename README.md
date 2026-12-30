# tvqa-feed

`tvqa.json` holds the latest stable build number of tvQuickActions (direct version) and its official
download link, so that ObtainX can compare build numbers and update the app by itself. Checked daily.

Unofficial. No APK is hosted here: the link goes to the developer's server, <https://tvqa.app>.

ObtainX settings: source HTML, URL
`https://raw.githubusercontent.com/privatepenguinzero/tvqa-feed/main/tvqa.json`,
link filter `auth[.]tvqa[.]app/download$`, version regex `"versionCode": ?"([0-9]+)"` (group 1, whole page),
version detection by version code.
