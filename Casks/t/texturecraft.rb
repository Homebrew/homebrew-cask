cask "texturecraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.7.0"
  sha256 arm:          "f8092dc7d5fa59594c577a3a9e76d5e05dc201b5468f1458f86e71fc4f2faa41",
         intel:        "f8092dc7d5fa59594c577a3a9e76d5e05dc201b5468f1458f86e71fc4f2faa41",
         arm64_linux:  "62dd746346cf6ae484807470f142915fb7a7a8d46c0697a25fca2d59d85d2ac5",
         x86_64_linux: "fdddc2180aa7a14202e9a4a8c175578aebae119dba2defcd8a1ff3def12f16dd"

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
