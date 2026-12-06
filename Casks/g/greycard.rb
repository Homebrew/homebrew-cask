cask "greycard" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.14.0"
  sha256 arm:   "e8a3229b15c8ebcd84d5c445ef1616f8dfef704d6ba4e1ca6b0920edba27c762",
         intel: "cb005bd6352636d69e46f8f3c3d4f49c16ed1f21f91c1573e2b8981ab7b8bba1"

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
