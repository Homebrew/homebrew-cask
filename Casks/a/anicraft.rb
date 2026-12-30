cask "anicraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.4.0"
  sha256 arm:          "f45a1dced9a2c54ba49b7b395d1a7a731a2da292688826b2a0faf355d17bea0d",
         intel:        "f45a1dced9a2c54ba49b7b395d1a7a731a2da292688826b2a0faf355d17bea0d",
         arm64_linux:  "c709c5e89e22fbaeb0a915cd7f98dc21286f79251ab253dab31595c16d556f34",
         x86_64_linux: "5e0699ae4c7a91ecea39c05091e8d77cb02d5640f7cd7b5c817b916354f9cb88"

  on_macos do
    app "AniCraft.app"

    zap trash: "~/Library/Application Support/AniCraft"
  end
  on_linux do
    app_image "anicraft-#{version}-linux-#{arch}.AppImage", target: "AniCraft.AppImage"

    zap trash: "~/.config/anicraft"
  end

  url "https://github.com/storytold/anicraft/releases/download/v#{version}/anicraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "AniCraft"
  desc "2D animation editor"
  homepage "https://github.com/storytold/anicraft"

  livecheck do
    url :url
    strategy :github_latest
  end
end
