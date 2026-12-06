cask "readyapi" do
  arch arm: "arm64", intel: "x64"

  version "4.4.0"
  sha256 arm:   "8b8a5a3fd16bb3a935548c75747d2a9045fe883f267fbf10f4f66f67d14dff0e",
         intel: "a15eb2485534f5a75032141550a635c83dc24994247f85975e77e50f67b56715"

  url "https://dl.eviware.com/ready-api/#{version}/ReadyAPI-#{arch}-#{version}.dmg"
  name "ReadyAPI Desktop"
  desc "Automated API testing platform"
  homepage "https://smartbear.com/product/ready-api/"

  livecheck do
    url "https://support.smartbear.com/readyapi/docs/en/what-s-new/version-history.html"
    regex(/>\s*Ready(?:!\s+)?API\s+v?(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "ReadyAPI-#{version}.app"

  # The app identifier has unique numeric parts like 3080-8797-1984-6034.102895.
  uninstall quit: [
    "com.install4j.3080-8797-1984-6034.102827",
    "com.install4j.3080-8797-1984-6034.102895",
  ]

  zap trash: [
    "~/.readyapi",
    "~/Library/Application Support/ReadyAPI-#{version}",
    "~/Library/Preferences/com.install4j.3080-8797-1984-6034.102895.plist",
    "~/Library/Preferences/com.smartbear.ready.plist",
  ]
end
