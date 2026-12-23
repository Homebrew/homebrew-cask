cask "egovframedev" do
  arch arm: "AArch64", intel: "x86_64"

  version "5.0.3"
  sha256 arm:   "1f75b0e9a0e2e502658e53e25843eb031b039dc4af6b3ab82a3f862912b2aa37",
         intel: "51f49145c3143abd8a8f81e6769dfb1d5bfec0807d99c6650742bb64d177ebed"

  url "https://maven.egovframe.go.kr/publist/HDD1/public/egovframework_v#{version.major_minor}/2_DevelopmentEnvironment/eGovFrame-Dev/#{version}/eGovFrameDev-#{version}-macOS-#{arch}.dmg",
      user_agent: :browser
  name "eGovFrameDev"
  desc "Open-source framework by South Korea for web-based public service development"
  homepage "https://www.egovframe.go.kr/"

  livecheck do
    url "https://www.egovframe.go.kr/home/sub.do?menuNo=39",
        user_agent: :browser
    regex(/개발자용\s+개발환경\s+v?(\d+(?:\.\d+)+)\s+(?!Beta)/i)
  end

  depends_on :macos

  app "eGovFrameDev-#{version}-macOS-#{arch}.app"

  uninstall quit: "epp.package.jee"

  zap trash: [
    "~/Library/Preferences/epp.package.jee.plist",
    "~/Library/Preferences/org.eclipse.platform.ide.plist",
    "~/Library/Saved Application State/org.eclipse.platform.ide.savedState",
  ]
end
