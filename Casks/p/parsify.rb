cask "parsify" do
  arch arm: "arm64", intel: "x64"

  version "2.1.0"
  sha256 arm:   "a3423d99c97dba8df8368a39db91813f77e92ebd16f7d054b174820178313051",
         intel: "68dca5d2464a072a3a6657d424b26c270be115c27f5acd050a4181ef6554bda6"

  url "https://github.com/parsify-dev/desktop/releases/download/v#{version}/Parsify-#{version}-mac-#{arch}.zip"
  name "Parsify"
  desc "Extensible calculator with unit and currency conversions"
  homepage "https://parsify.app/"

  deprecate! date: "2026-12-28", because: :discontinued

  depends_on :macos

  app "Parsify.app"

  zap trash: [
    "~/Library/Application Support/Parsify Desktop",
    "~/Library/Preferences/app.parsifydesktop.plist",
    "~/Library/Saved Application State/app.parsify.parsifydesktop.savedState",
  ]
end
