cask "texturecraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.7.2"
  sha256 arm:          "a37d9944bf464b28beabdef7d7c6652d3214632b659df93df5d219d007da0813",
         intel:        "a37d9944bf464b28beabdef7d7c6652d3214632b659df93df5d219d007da0813",
         arm64_linux:  "e06e3eda94f15d8c76f3e15a55d9918b4557d2429dbe18d0659b6d502e034b21",
         x86_64_linux: "3ec65e905c545461d1c84c677d5e6e75c373b1e6918e71c852e97ccdb8bf43e6"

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
