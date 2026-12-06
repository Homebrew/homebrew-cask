cask "vectorcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.25.2"
  sha256 arm:          "b19f14d4a61b930f235dee7f519e73d0efd476a261183691e58afdff9e1f2221",
         intel:        "b19f14d4a61b930f235dee7f519e73d0efd476a261183691e58afdff9e1f2221",
         arm64_linux:  "92bdb02021787a9d75798feb818900d355e21a98afa08d36d32a9d5c519034c7",
         x86_64_linux: "2a20e8d87f79cce96b26d1edef3e5eef44aafa5a687b5db42975dd4465dce539"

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
