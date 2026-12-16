cask "vectorcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.26.0"
  sha256 arm:          "45f16c11365922be0c412cbf7203aec4b8730dd5a0d0d83664ed3ad3bd7e44fb",
         intel:        "45f16c11365922be0c412cbf7203aec4b8730dd5a0d0d83664ed3ad3bd7e44fb",
         arm64_linux:  "9829352f1dec617d99e179c55bb21d657f7b0cebead2c5f8c5aaeb0d4c0e711e",
         x86_64_linux: "91aafaa78d57a5bf69d249981e6bb2ab3c0e4796fe278945694ab2cdf649c558"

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
