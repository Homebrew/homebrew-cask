cask "greycard" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.14.1"
  sha256 arm:   "be30db3289ea588f53fee34cf954b981be2248ba081b21e7b6f4306fc0dbe6cc",
         intel: "5d9ace784b4381b077e63e4ca346f7a381fde863eb60135195667ef7f6414c0e"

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
