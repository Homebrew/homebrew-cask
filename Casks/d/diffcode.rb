cask "diffcode" do
  arch intel: "-Intel"

  version "0.49.0"
  sha256 arm:   "a8358e93916aa8837d19171345db8ab7d1b5fe7338a1f385a2a1d73849466779",
         intel: "fc0c8f7342c65edb5df59b8e49afdc0c7b76fde478783b9de2b016bdf92487fe"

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
