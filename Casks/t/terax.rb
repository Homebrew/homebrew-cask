cask "terax" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "1.0.2"
  sha256 arm:          "878e1142edeeafce333c8ab3541537da8ed6d376205d34b9cb82bb17a283bc89",
         intel:        "8bf19fbc901ced8133d50b288ce9499029e39a425916fcae9698979ddcbe65c9",
         x86_64_linux: "caa13f74f2fea52d8cfcd7b5998a7b2b4da1eb22a16c9896c3cba17c7a73c739"

  on_macos do
    depends_on macos: :ventura

    app "Terax.app"

    zap trash: [
      "~/Library/Application Support/app.crynta.terax",
      "~/Library/Application Support/Terax",
      "~/Library/Caches/app.crynta.terax",
      "~/Library/Caches/terax",
      "~/Library/Logs/app.crynta.terax",
      "~/Library/Preferences/app.crynta.terax.plist",
      "~/Library/WebKit/app.crynta.terax",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Terax_#{version}_#{arch}.AppImage", target: "Terax.AppImage"

    zap trash: [
      "~/.cache/terax",
      "~/.local/share/app.crynta.terax",
    ]
  end

  url "https://github.com/crynta/terax-ai/releases/download/v#{version}/Terax_#{version}_#{arch}.#{os}"
  name "Terax"
  desc "Terminal-first AI-native developer workspace"
  homepage "https://terax.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
end
