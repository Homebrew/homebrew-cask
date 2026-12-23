cask "diffcode" do
  arch intel: "-Intel"

  version "0.57.0"
  sha256 arm:   "72be72c600a01eaf1b15532e7b41bc00ae8d80b300d09cddc60f42477a4f56e1",
         intel: "5b8f6321d77426e3a3fbc4733ecd5b25ec01ddb23a52cf84e349aa05c298d0b4"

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
