cask "studio-3t" do
  arch arm: "-aarch64"
  livecheckarch = on_arch_conditional arm: "_aarch64"

  version "2026.17.0"
  sha256 arm:   "da03d052b9b978869636389089d1ccc88af2b4a5fe2364173a865a5ebb9a4596",
         intel: "9a7002c51749fa2691cecf1513e309c7b284b50066b55108a9d991f78bae5143"

  url "https://download.studio3t.com/studio-3t/mac#{arch}/#{version}/Studio-3T.dmg"
  name "Studio 3T"
  desc "IDE, client, and GUI for MongoDB"
  homepage "https://studio3t.com/"

  livecheck do
    url "https://studio3t.com/download-thank-you/?OS=osx#{livecheckarch}",
        cookies: { "3t-can-download-software" => "1" }
    regex(%r{/v?(\d+(?:\.\d+)+)/Studio[._-]?3T\.dmg}i)
  end

  auto_updates true
  depends_on :macos

  app "Studio 3T.app"

  uninstall quit: "com.install4j.0526-4458-1435-8154.837"

  zap trash: [
    "~/.3T/studio-3t",
    "~/Library/Caches/com.install4j.0526-4458-1435-8154.837",
    "~/Library/HTTPStorages/com.install4j.0526-4458-1435-8154.837",
    "~/Library/Preferences/3t.enterprise.mongochef.plist",
    "~/Library/Preferences/3t.mongochef.core.plist",
    "~/Library/Preferences/3t.mongochef.enterprise.plist",
    "~/Library/Preferences/3t.mongochef.pro.plist",
    "~/Library/Preferences/com.install4j.0526-4458-1435-8154.837.plist",
  ]
end
