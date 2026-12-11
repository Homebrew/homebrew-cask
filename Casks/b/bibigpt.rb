cask "bibigpt" do
  arch arm: "aarch64", intel: "x86_64"
  livecheck_arch = on_arch_conditional intel: "-intel"

  on_arm do
    version "4.874.0"
    sha256 "acf74000dede392713e28f2f5a2b5620a026b676c696b456a599f6fe53a73612"

    depends_on macos: :sonoma
  end
  on_intel do
    version "4.754.1"
    sha256 "0abc238c847c9591127bf939d32cdf966fa7d7d9de07036fd42ab59f330d6ff6"

    depends_on macos: :any
  end

  url "https://bibigpt-apps.chatvid.ai/desktop-releases/BibiGPT-#{version}-darwin-#{arch}.dmg"
  name "BibiGPT"
  desc "AI video and audio summariser"
  homepage "https://bibigpt.co/"

  livecheck do
    url "https://bibigpt-apps.chatvid.ai/desktop-releases/latest#{livecheck_arch}.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "BibiGPT.app"
  binary "#{appdir}/BibiGPT.app/Contents/MacOS/BibiGPT", target: "bibi"

  zap trash: [
    "~/.local/bin/bibi",
    "~/Library/Application Support/co.bibigpt.desktop",
    "~/Library/Caches/co.bibigpt.desktop",
    "~/Library/Preferences/co.bibigpt.desktop.plist",
    "~/Library/Saved Application State/co.bibigpt.desktop.savedState",
    "~/Library/WebKit/co.bibigpt.desktop",
  ]
end
