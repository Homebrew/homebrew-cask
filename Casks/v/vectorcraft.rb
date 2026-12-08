cask "vectorcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.25.3"
  sha256 arm:          "140024ce2f21ad467207f4d87aa7e815024cfc1e49c3e4ab26d19a942135c6f1",
         intel:        "140024ce2f21ad467207f4d87aa7e815024cfc1e49c3e4ab26d19a942135c6f1",
         arm64_linux:  "2a4804d1ecc8787fb7db39aa232037b07c193e5db0b43a5219bb7b0599602a45",
         x86_64_linux: "de07b088d5645b5c79b7473f15841377c81ade4ae0186dc6c364a47cd9271744"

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
