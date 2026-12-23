cask "osu" do
  arch arm: "Apple.Silicon", intel: "Intel"
  os macos: "app.#{arch}.zip", linux: "AppImage"

  version "2026.1223.1-lazer"
  sha256 arm:          "fa5b4b6d2cab6003e9dac05f396aff9eda0418bb42d7b291cb19f92e9becfe9d",
         intel:        "92b30c6f06312f84817f9793fc04daebfb9b352242b10fdc185cf5224f9fea2d",
         x86_64_linux: "b839857532eece00f74c80863b87fc927bb818312c6e0c89d975de0f83e8993d"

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
