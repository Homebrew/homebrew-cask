cask "ego-lite" do
  arch arm: "arm64", intel: "x64"

  version "0.6.5.30"
  sha256 :no_check

  url "https://cdn.ego.app/setup/macos/#{arch}/egolite.dmg"
  name "ego lite"
  desc "Browser for AI agents to run web automation"
  homepage "https://lite.ego.app/"

  livecheck do
    url :url
    strategy :header_match do |headers|
      headers["x-amz-meta-omaha-version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "ego lite.app"

  uninstall launchctl: [
              "com.citrolabs.EgoUpdater.wake",
              "com.citrolabs.keystone.agent",
              "com.citrolabs.keystone.xpcservice",
            ],
            quit:      "com.citrolabs.ego.lite"

  zap trash: [
    "~/Library/Application Support/Citro Labs/ego lite",
    "~/Library/Caches/Citro Labs/ego lite",
    "~/Library/Preferences/com.citrolabs.ego.lite.plist",
  ]
end
