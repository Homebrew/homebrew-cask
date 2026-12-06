cask "texturecraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.6.1"
  sha256 arm:          "581b51964b812b517f82fadc1876cbfa2aeb9a399137366fa7401b92bd6bdd2d",
         intel:        "581b51964b812b517f82fadc1876cbfa2aeb9a399137366fa7401b92bd6bdd2d",
         arm64_linux:  "303ccc4cc47db8c4f72a1c1578d9c2f7d5738a2b2433e7d46e47a5827f951d7f",
         x86_64_linux: "904760016fd374bf09fd1b4a3c8401cbc7e6bc3cbc0d4427e374b9bf81316ca6"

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
