cask "greycard" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "#{arch}-macos.dmg", linux: "linux-x86_64.AppImage"

  version "0.14.1"
  sha256 arm:          "be30db3289ea588f53fee34cf954b981be2248ba081b21e7b6f4306fc0dbe6cc",
         intel:        "5d9ace784b4381b077e63e4ca346f7a381fde863eb60135195667ef7f6414c0e",
         x86_64_linux: "4eb924ff2da61e5695d15b50b5c77c41ecf4327839086b86651d65aaed961a7a"

  on_macos do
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
  on_linux do
    depends_on arch: :x86_64

    app_image "greycard-#{version}-linux-x86_64.AppImage", target: "greycard.AppImage"
    binary "greycard-#{version}-linux-x86_64.AppImage", target: "greycard"

    # Only what the app manages is trashed. User presets, collections,
    # looks and camera profiles are left where they are.
    zap trash: [
      "~/.cache/greycard",
      "~/.config/greycard/export-queue.json",
      "~/.config/greycard/install-id",
      "~/.config/greycard/opening.lock",
      "~/.config/greycard/settings.json",
      "~/.config/greycard/settings.json.bad",
      "~/.local/share/greycard/library.sqlite",
      "~/.local/share/greycard/library.sqlite-shm",
      "~/.local/share/greycard/library.sqlite-wal",
      "~/.local/state/greycard",
    ]
  end

  url "https://github.com/jessolmstead/greycard/releases/download/v#{version}/greycard-#{version}-#{os}"
  name "greycard"
  desc "Raw photo editor"
  homepage "https://greycard.org/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
