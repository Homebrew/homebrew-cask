cask "pinegrow" do
  arch arm: "ARM64", intel: "X64"

  version "10.2"
  sha256 arm:   "2345cb1a27767a9c66f9b08bbef904a37c60eadd06a3803ccf2b57adca75c27e",
         intel: "8531a1778f59c78757a39599110e585c225bce7568908ac832f0aabb23c78483"

  url "https://github.com/Pinegrow/PinegrowReleases/releases/download/pg#{version}/PinegrowMac#{arch}.#{version}.dmg"
  name "Pinegrow"
  desc "Web editor"
  homepage "https://pinegrow.com/"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^pg(\d+(?:\.\d+)+)$/i)
  end

  depends_on :macos

  app "Pinegrow.app"

  zap trash: [
    "~/Library/Application Support/.pinegrow-data-locks",
    "~/Library/Application Support/Pinegrow",
    "~/Library/Caches/Pinegrow",
    "~/Library/Preferences/com.pinegrow.pg.plist",
    "~/Library/Preferences/com.pinegrow.pinegrow.plist",
    "~/Library/Saved Application State/com.pinegrow.pinegrow.savedState",
  ]
end
