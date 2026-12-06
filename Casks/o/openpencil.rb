cask "openpencil" do
  arch arm: "aarch64", intel: "x64"

  version "0.18.0"
  sha256 arm:          "431e8d528c3f3df4247c8da1e440d1b876c90c8a5aa1b3003556d00c88f6d710",
         intel:        "522c5f14fd114301586f82881f4800ab3b43530e0701a04a05bacfe7105816b4",
         x86_64_linux: "0c75d77dbb55d023aa82e77bc8b1bb091b4ffce4ae1c30503d817463457d1392"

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
