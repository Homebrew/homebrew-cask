cask "diffcode" do
  arch intel: "-Intel"

  version "0.39.0"
  sha256 arm:   "96e5e635c3e087198136e3b9faa4b07336d3264c593ed185ce10ea6333d6fde8",
         intel: "8a51b7c8f2b622aeb6cfb24a10b64a90b17c5688370346d5825c1b9da908160c"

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
