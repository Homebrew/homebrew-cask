cask "soundcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.21.0"
  sha256 arm:          "68699f641ca74ff05217257b116444a672d4a9d44759788eb71d68554bbce752",
         intel:        "68699f641ca74ff05217257b116444a672d4a9d44759788eb71d68554bbce752",
         arm64_linux:  "c5e4c85578287d2045c875e07064917cf22bfd87c341d52400317e1eba598aa9",
         x86_64_linux: "26844a28fb90a0491b9d170a9d42c102f75be2d23341309b667a1fd45cef6210"

  on_macos do
    app "SoundCraft.app"

    zap trash: [
      "~/Library/Application Support/SoundCraft",
      "~/Library/Preferences/ai.storyteller.soundcraft.plist",
    ]
  end
  on_linux do
    app_image "soundcraft-#{version}-linux-#{arch}.AppImage", target: "SoundCraft.AppImage"

    zap trash: "~/.config/soundcraft"
  end

  url "https://github.com/storytold/soundcraft/releases/download/v#{version}/soundcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "SoundCraft"
  desc "Digital audio workstation"
  homepage "https://github.com/storytold/soundcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
