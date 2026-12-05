cask "offset-explorer" do
  version "4.0.6"
  sha256 :no_check

  url "https://www.kafkatool.com/download#{version.major}/offsetexplorer.dmg"
  name "Offset Explorer"
  name "Kafka Tool"
  desc "GUI for managing and using Apache Kafka clusters"
  homepage "https://www.kafkatool.com/index.html"

  livecheck do
    url "https://www.kafkatool.com/download.html"
    regex(/Offset\s*Explorer\s*v?(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "Offset Explorer #{version.major}.app"

  uninstall quit: "com.install4j.8590-9381-8680-5625.23"

  zap trash: ["~/.kafkatool#{version.major}",
              "~/Library/Preferences/com.install4j.8590-9381-8680-5625.23.plist"]
end
