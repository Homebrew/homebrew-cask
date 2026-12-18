cask "touchstone" do
  version "1.0.8"
  sha256 "8901331d6a9f5b54e57220344eb828762598f1327bc4785d6b38eca184217369"

  url "https://dl.tychobrown.dev/touchstone/Touchstone-#{version}.dmg"
  name "Touchstone"
  desc "Archive the macOS unified log and report findings with evidence"
  homepage "https://tychobrown.dev/products/touchstone/"

  livecheck do
    url "https://tychobrown.dev/touchstone/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Touchstone.app"

  uninstall launchctl: [
              "com.tychobrown.touchstone.agent",
              "com.tychobrown.touchstone.daemon",
            ],
            quit:      [
              "com.tychobrown.touchstone",
              "com.tychobrown.touchstoneagent",
            ]

  zap delete: "/var/db/touchstone",
      trash:  [
        "~/Library/Caches/com.tychobrown.touchstone",
        "~/Library/Caches/com.tychobrown.touchstone.agent",
        "~/Library/Caches/com.tychobrown.touchstoneagent",
        "~/Library/HTTPStorages/com.tychobrown.touchstone",
        "~/Library/HTTPStorages/com.tychobrown.touchstone.agent",
        "~/Library/HTTPStorages/com.tychobrown.touchstoneagent",
        "~/Library/Preferences/com.tychobrown.touchstone.agent.plist",
        "~/Library/Preferences/com.tychobrown.touchstone.plist",
        "~/Library/Preferences/com.tychobrown.touchstoneagent.plist",
        "~/Library/Saved Application State/com.tychobrown.touchstone.savedState",
      ]

  caveats <<~EOS
    Touchstone installs a root background service. After first launch, approve
    the background item and grant Full Disk Access to the daemon in System
    Settings > Privacy & Security.
  EOS
end
