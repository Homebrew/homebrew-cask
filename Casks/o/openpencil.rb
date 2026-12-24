cask "openpencil" do
  arch arm: "aarch64", intel: "x64"

  version "0.19.0"
  sha256 arm:          "68943332a0d1a0fedb4c9249843b278c2f97f84eeb8e3a4d216bebad06242ce4",
         intel:        "f73340cc1d91edb6f19ad440173a624c99ab7189d5b29eadb341e393f0a37517",
         x86_64_linux: "a952f8f124fafebd55eb3f9b4f723ee5d7d82fde1fc36c738ae4f2ca19c77f7f"

  on_macos do
    url "https://github.com/open-pencil/open-pencil/releases/download/v#{version}/OpenPencil_#{arch}.app.tar.gz"

    depends_on macos: :ventura

    app "OpenPencil.app"

    zap trash: [
      "~/Library/Application Support/net.dannote.open-pencil",
      "~/Library/Caches/net.dannote.open-pencil",
      "~/Library/Preferences/net.dannote.open-pencil.plist",
      "~/Library/Saved Application State/net.dannote.open-pencil.savedState",
      "~/Library/WebKit/net.dannote.open-pencil",
    ]
  end
  on_linux do
    url "https://github.com/open-pencil/open-pencil/releases/download/v#{version}/OpenPencil_#{version}_amd64.AppImage"

    depends_on arch: :x86_64

    app_image "OpenPencil_#{version}_amd64.AppImage", target: "OpenPencil.AppImage"

    zap trash: [
      "~/.local/share/applications/OpenPencil-handler.desktop",
      "~/.local/share/net.dannote.open-pencil",
    ]
  end

  name "OpenPencil"
  desc "Open-source design editor compatible with Figma"
  homepage "https://openpencil.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
