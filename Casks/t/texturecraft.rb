cask "texturecraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.7.3"
  sha256 arm:          "587d4029c4db631112217483949a229b4d348e3707faacdfef1bcaf83cd05db9",
         intel:        "587d4029c4db631112217483949a229b4d348e3707faacdfef1bcaf83cd05db9",
         arm64_linux:  "fcbed302b662bee9a2967162b8d9aad084ae0ec57f7df52089ac769653315dee",
         x86_64_linux: "c1fad7bc18d0af603abc44b1b932d47bd59fbf97ed04ae0b9c311f8b62e34a0c"

  on_macos do
    app "TextureCraft.app"

    zap trash: "~/Library/Application Support/TextureCraft"
  end
  on_linux do
    app_image "texturecraft-#{version}-linux-#{arch}.AppImage", target: "TextureCraft.AppImage"

    zap trash: "~/.local/share/texturecraft"
  end

  url "https://github.com/storytold/texturecraft/releases/download/v#{version}/texturecraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "TextureCraft"
  desc "3D texture painting tool"
  homepage "https://github.com/storytold/texturecraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
