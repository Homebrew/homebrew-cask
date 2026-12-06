cask "greycard" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.13.1"
  sha256 arm:   "c5daba09740f0c72ee0b549ad34c682296ce65596081eb20f2222a1e58df49d6",
         intel: "6cac6a30c214d1f28852a0b49d5d4c7b878daa49d46734cd6cf6513f90f22395"

  url "https://github.com/jessolmstead/greycard/releases/download/v#{version}/greycard-#{version}-#{arch}-macos.dmg"
  name "greycard"
  desc "Raw photo editor"
  homepage "https://greycard.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "greycard.app"
  binary "#{appdir}/greycard.app/Contents/MacOS/greycard"

  # Only what the app manages is trashed. The presets, camera profiles and
  # looks beside these files are the user's own, and are left where they are.
  zap trash: [
    "~/Library/Application Support/greycard/export-queue.json",
    "~/Library/Application Support/greycard/install-id",
    "~/Library/Application Support/greycard/library.sqlite",
    "~/Library/Application Support/greycard/library.sqlite-shm",
    "~/Library/Application Support/greycard/library.sqlite-wal",
    "~/Library/Application Support/greycard/settings.json",
    "~/Library/Application Support/greycard/settings.json.bad",
    "~/Library/Caches/greycard",
    "~/Library/Logs/greycard",
    "~/Library/Preferences/org.greycard.greycard.plist",
    "~/Library/Saved Application State/org.greycard.greycard.savedState",
  ]
end
