cask "openworker" do
  version "0.3.1"
  sha256 "3fb2f1731e4cdb87c8b9c30ee1158841f93e1a71c551c2c16395e6b92b1982dc"

  url "https://github.com/andrewyng/openworker/releases/download/v#{version}/OpenWorker_#{version}_aarch64.dmg"
  name "OpenWorker"
  desc "AI assistant for research, writing and code review"
  homepage "https://openworker.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "OpenWorker.app"

  uninstall quit: "com.openworker.desktop"

  zap trash: [
    "~/Library/Caches/com.openworker.desktop",
    "~/Library/WebKit/com.openworker.desktop",
  ]
end
