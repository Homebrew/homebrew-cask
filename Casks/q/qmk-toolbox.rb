cask "qmk-toolbox" do
  version "0.5.0"
  sha256 "41df050d29e1eba3191afaf00abbbd6cd8ccdc517111eed80860c8ea72af8246"

  url "https://github.com/qmk/qmk_toolbox/releases/download/#{version}/qmk_toolbox-macOS.app.zip"
  name "QMK Toolbox"
  desc "Toolbox companion for QMK Firmware"
  homepage "https://qmk.fm/"

  depends_on macos: :ventura

  app "QMK Toolbox.app"

  uninstall quit: "fm.qmk.toolbox"

  zap trash: [
    "~/Library/Caches/fm.qmk.toolbox",
    "~/Library/Saved Application State/fm.qmk.toolbox.savedState",
  ]
end
