cask "spectra-app" do
  arch arm: "aarch64", intel: "x64"

  version "3.1.1"
  sha256 arm:   "fa4616c5dad756b04c0a7fd20579b85d8586684c863b8baf9a58d376c3b041ff",
         intel: "ac231a7f71447c17132ee90b8fccb979e75f80175d0968f6e779c5672864f400"

  url "https://github.com/kaochenlong/spectra-app/releases/download/v#{version}/Spectra_#{version}_#{arch}.dmg"
  name "Spectra"
  desc "OpenSpec document management desktop app"
  homepage "https://spectra.5xcamp.us/"

  auto_updates true
  depends_on :macos

  app "Spectra.app"

  zap trash: [
    "~/Library/Application Support/app.spectra.dev",
    "~/Library/Caches/app.spectra.dev",
    "~/Library/Preferences/app.spectra.dev.plist",
    "~/Library/Saved Application State/app.spectra.dev.savedState",
    "~/Library/WebKit/app.spectra.dev",
  ]
end
