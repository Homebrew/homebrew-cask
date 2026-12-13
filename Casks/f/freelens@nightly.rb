cask "freelens@nightly" do
  arch arm: "arm64", intel: "amd64"

  version "2.2.0-0-nightly-2026-12-13"
  sha256 arm:   "af2423657dd2906bb5d6fa14185c294ff4bd448eba1c2be1dbf32510032c68b6",
         intel: "a19453541729c1a05f63c0a56b7497a020021efa772ba2e003373e4760f37e03"

  url "https://github.com/freelensapp/freelens-nightly-builds/releases/download/v#{version}/Freelens-#{version}-macos-#{arch}.dmg"
  name "Freelens"
  desc "Kubernetes IDE"
  homepage "https://freelens.app/"

  conflicts_with cask: "freelens"
  depends_on macos: :ventura

  app "Freelens.app"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.freelens.freelens.sfl*",
        "~/Library/Application Support/Freelens",
        "~/Library/Logs/Freelens",
        "~/Library/Preferences/app.freelens.Freelens.plist",
        "~/Library/Saved Application State/app.freelens.Freelens.savedState",
      ],
      rmdir: "~/.freelens"
end
