cask "multilo" do
  version "2.0.194"
  sha256 "41a39c96bf25bbadcf2952c88ee7fb2814f16202557e60896ad1fbb8529bc699"

  url "https://downloads.multilo.com/installers/macos/#{version}/Multilo-#{version}-mac-universal.dmg"
  name "Multilo"
  desc "AI writing environment for research papers, citations and documents"
  homepage "https://www.multilo.com/"

  livecheck do
    url "https://www.multilo.com/download/mac"
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :ventura

  app "Multilo.app"

  uninstall quit: "com.multilo.app"

  zap trash: [
    "~/Library/Application Support/Multilo",
    "~/Library/Caches/com.multilo.app*",
    "~/Library/Preferences/com.multilo.app.plist",
  ]
end
