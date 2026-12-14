cask "geekbench" do
  version "7.1.1"
  sha256 "045184789aa5850b271b184bf429b8ad413b3c98c2e43f28adea3c95c737d759"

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
