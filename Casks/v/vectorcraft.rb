cask "vectorcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.27.0"
  sha256 arm:          "7a6e45b3fe405626eedc7410525520034ab9d38d00c7cbfc7d8f9a8445737f52",
         intel:        "7a6e45b3fe405626eedc7410525520034ab9d38d00c7cbfc7d8f9a8445737f52",
         arm64_linux:  "2c0b291e2a383297cfddca3b6db10f19ba1466b3106a49f825319fd6232eeec9",
         x86_64_linux: "1f99cde635864649b166400591ef5a98af1617a879666b5a85f359b090fc5f25"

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
