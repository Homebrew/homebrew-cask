cask "diffcode" do
  arch intel: "-Intel"

  version "0.48.0"
  sha256 arm:   "5cffa68ee0b5bb7edf5e85736cf5ae19dc328d69f2051dfd3e0ebcdc91267383",
         intel: "c4cdf243e2c5220242803acead8196e0d3ee6cee1d41953a6a0f5ac05b0e9536"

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
