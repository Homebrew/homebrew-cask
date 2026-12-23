cask "numi" do
  version "3.37.750"
  sha256 "7171ae8a82bd180c0e6f8913d7ceb4f14ffc5e0aa3ff51f2cfbc2719f72ad597"

  url "https://cdn.numi.app/updates/#{version}/Numi.dmg"
  name "Numi"
  desc "Calculator and converter application"
  homepage "https://numi.app/"

  livecheck do
    url "https://cdn.numi.app/appcast/updates-prod.xml"
    strategy :sparkle do |item|
      "#{item.short_version}.#{item.version}"
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Numi.app"

  uninstall launchctl: "com.dmitrynikolaev.numi#{version.major}helper",
            quit:      "com.dmitrynikolaev.numi"

  zap trash: [
    "/Users/Shared/Numi",
    "~/Library/Application Support/com.dmitrynikolaev.numi",
    "~/Library/Application Support/CrashReporter/Numi_*.plist",
    "~/Library/Application Support/Numi",
    "~/Library/Caches/com.crashlytics.data/com.dmitrynikolaev.numi",
    "~/Library/Caches/com.dmitrynikolaev.numi",
    "~/Library/Caches/io.fabric.sdk.mac.data/com.dmitrynikolaev.numi",
    "~/Library/Caches/Numi",
    "~/Library/Containers/com.dmitrynikolaev.numi.NumiExtension",
    "~/Library/HTTPStorages/com.dmitrynikolaev.numi*",
    "~/Library/Preferences/com.dmitrynikolaev.numi.plist",
  ]
end
