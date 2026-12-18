cask "texturecraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.7.4"
  sha256 arm:          "309d3b10693441b1326622ec7f601cc07033f6289f37d53e859be1930bbf53ea",
         intel:        "309d3b10693441b1326622ec7f601cc07033f6289f37d53e859be1930bbf53ea",
         arm64_linux:  "afaccaa85e1a04620bcf379141f823d19064c2961a0dc58ddfee446c10f582c2",
         x86_64_linux: "260330595dbf3204d17035d1efd7781b2bd4e6eb23ab5e2383205cc974fdf128"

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
