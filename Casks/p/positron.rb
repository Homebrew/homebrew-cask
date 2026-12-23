cask "positron" do
  arch arm: "arm64", intel: "x64"

  version "2026.12.0-353"
  sha256 arm:   "d94568d8e7cb2d62df56866d2bab3ecd517b802c779ec37fd551700ed87c8ab7",
         intel: "3ab5d16eac5086e93ff36b80ccd4d1167741d443974f0eea62421d04db7c687b"

  url "https://cdn.posit.co/positron/releases/mac/#{arch}/Positron-darwin-#{version}-#{arch}.zip"
  name "Positron"
  desc "Data science IDE"
  homepage "https://positron.posit.co/"

  livecheck do
    url "https://cdn.posit.co/positron/releases/mac/#{arch}/releases.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :monterey

  app "Positron.app"

  zap trash: [
    "~/.positron",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/co.posit.positron.sfl*",
    "~/Library/Application Support/Positron",
    "~/Library/Preferences/co.posit.positron.plist",
    "~/Library/Preferences/com.rstudio.positron.plist",
    "~/Library/Saved Application State/com.rstudio.positron.savedState",
  ]
end
