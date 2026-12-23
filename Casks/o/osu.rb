cask "osu" do
  arch arm: "Apple.Silicon", intel: "Intel"
  os macos: "app.#{arch}.zip", linux: "AppImage"

  version "2026.1215.0-lazer"
  sha256 arm:          "6a83c3f883f844772b4f451f893125aece48f90933ae43fc8a8f5e5c61ea4378",
         intel:        "43ce7e818255b2167a18395e4324c323e9163e4c3b6ff45cae21e26bbb6dd6fb",
         x86_64_linux: "2378bce478b69097fe7c9fdd0c9651a50945528f71fe49f578f31f59f9e6a78d"

  on_macos do
    app "osu!.app"

    uninstall quit: "sh.ppy.osu.lazer"

    zap trash: [
      "~/.local/share/osu",
      "~/Library/Saved Application State/sh.ppy.osu.lazer.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "osu.AppImage"

    zap trash: "~/.local/share/osu"
  end

  url "https://github.com/ppy/osu/releases/download/#{version}/osu.#{os}"
  name "osu!"
  desc "Rhythm game"
  homepage "https://github.com/ppy/osu/"

  livecheck do
    url :url
    regex(/^v?((\d+(?:\.\d+)+)(?:-\w+)?)$/i)
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "osu@tachyon"
end
