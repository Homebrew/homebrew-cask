cask "vectorcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.25.1"
  sha256 arm:          "1f6e1e0a9fb894c7653aceb1e9d84ac9cd31b46fcf4d1c6f7f4e10b203c7d13b",
         intel:        "1f6e1e0a9fb894c7653aceb1e9d84ac9cd31b46fcf4d1c6f7f4e10b203c7d13b",
         arm64_linux:  "646b6e3f15d865ea79c3b2406f88338e1a540cc08ae065e247c9177b4432baec",
         x86_64_linux: "a2cb8594bd7f5bbaeb74b39b4a365561027cacdb86b1275ccc7121cebcf7fef4"

  on_macos do
    app "VectorCraft.app"

    zap trash: [
      "~/Library/Application Support/VectorCraft",
      "~/Library/Preferences/ai.storyteller.vectorcraft.plist",
    ]
  end
  on_linux do
    app_image "vectorcraft-#{version}-linux-#{arch}.AppImage", target: "VectorCraft.AppImage"

    zap trash: "~/.config/vectorcraft"
  end

  url "https://github.com/storytold/vectorcraft/releases/download/v#{version}/vectorcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "VectorCraft"
  desc "Vector editor"
  homepage "https://getartcraft.com/apps/vectorcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
