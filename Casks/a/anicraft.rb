cask "anicraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.3.0"
  sha256 arm:          "4f49f9a2a19d7ef870c6d18f3043fee90801322207e199094deb91d74825824e",
         intel:        "4f49f9a2a19d7ef870c6d18f3043fee90801322207e199094deb91d74825824e",
         arm64_linux:  "d682ef5eb46651c2d9aa6c3416e4b6f78a23090d6732c5e26a1a1c38e6de46c3",
         x86_64_linux: "2f6ed01e0e4ffa17c5d771227836113e0323a806ee0a7d8be3530a000322c911"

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
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
