cask "diffcode" do
  arch intel: "-Intel"

  version "0.78.0"
  sha256 arm:   "c805aecf51e5e3417988222402fb0261496bd235ea6c66e59a5f416263e008a7",
         intel: "b4b346b38cba49dcf4098a5e6413c6d8f381df9bae8d41df9221f6e049f6c4a7"

  url "https://github.com/ihou/DiffCode/releases/download/v#{version}/DiffCode#{arch}.zip"
  name "DiffCode"
  desc "Git diff viewer and commit tool"
  homepage "https://ihou.github.io/DiffCode/"

  auto_updates true
  depends_on macos: :sonoma

  app "DiffCode.app"
  binary "#{appdir}/DiffCode.app/Contents/Resources/dif"
  binary "#{appdir}/DiffCode.app/Contents/Resources/diffcode"

  zap trash: [
    "~/Library/Application Support/DiffCode",
    "~/Library/Caches/com.nanshanbei.DiffCode",
    "~/Library/HTTPStorages/com.nanshanbei.DiffCode",
    "~/Library/Preferences/com.nanshanbei.DiffCode.plist",
    "~/Library/Saved Application State/com.nanshanbei.DiffCode.savedState",
    "~/Library/WebKit/com.nanshanbei.DiffCode",
  ]
end
