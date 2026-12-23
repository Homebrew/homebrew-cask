cask "geekbench" do
  version "7.1.2"
  sha256 "7d667fad2c30cf762daa93d933f34881f6f171e77f40a8deb14ba9c5a692d52f"

  url "https://cdn.geekbench.com/Geekbench-#{version}-Mac.zip"
  name "Geekbench"
  desc "Tool to measure the computer system's performance"
  homepage "https://www.geekbench.com/"

  livecheck do
    url "https://www.primatelabs.com/appcast/geekbench#{version.major}.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Geekbench #{version.major}.app"

  uninstall quit: "com.primatelabs.parkdale"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.primatelabs.parkdale.sfl*",
    "~/Library/HTTPStorages/com.primatelabs.parkdale",
    "~/Library/Preferences/com.primatelabs.parkdale.plist",
  ]
end
