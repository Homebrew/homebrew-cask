cask "figcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.21.0"
  sha256 arm:          "54dc8c49ae2e1231790d39db819ff59cfec293ee71fae25098b61b2ff1ee4fd4",
         intel:        "54dc8c49ae2e1231790d39db819ff59cfec293ee71fae25098b61b2ff1ee4fd4",
         arm64_linux:  "e8bac0bab653cc81373a27d200c069a3577abee1a5b68d05b86f3e9f5dfe5d84",
         x86_64_linux: "cbba42e6f9173c68e76dbbfbc1ea08e0be9736191b876353ae39e96e0e441e27"

  on_macos do
    app "FigCraft.app"

    zap trash: "~/Library/Application Support/FigCraft"
  end
  on_linux do
    app_image "figcraft-#{version}-linux-#{arch}.AppImage", target: "FigCraft.AppImage"

    zap trash: "~/.config/FigCraft"
  end

  url "https://github.com/storytold/figcraft/releases/download/v#{version}/figcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "FigCraft"
  desc "Interface design and prototyping tool"
  homepage "https://getartcraft.com/apps/figcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
