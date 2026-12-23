cask "secure-pipes" do
  version "2.0.20"
  sha256 "12998e9c23de0533d51bb23b0b045b7be8165c6a2f9938b713533e23f5c35913"

  url "https://secure-pipes.app/api/v1/releases/versions/#{version}/download"
  name "Secure Pipes"
  desc "Manage SSH connections and port forwarding"
  homepage "https://secure-pipes.app/"

  livecheck do
    url "https://secure-pipes.app/api/v1/releases/latest"
    strategy :json do |json|
      json.dig("release", "version")
    end
  end

  depends_on macos: :monterey

  app "Secure Pipes.app"

  uninstall quit: "net.edgeservices.secure-pipes"

  zap launchctl: "net.edgeservices.secure-pipes.gateway-helper",
      delete:    [
        "/Library/LaunchDaemons/net.edgeservices.secure-pipes.gateway-helper.plist",
        "/Library/PrivilegedHelperTools/net.edgeservices.secure-pipes.gateway-helper",
      ],
      trash:     [
        "~/Library/Application Scripts/group.net.edgeservices.secure-pipes",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/net.edgeservices.secure-pipes.sfl*",
        "~/Library/Application Support/Secure Pipes",
        "~/Library/Caches/net.edgeservices.secure-pipes",
        "~/Library/Caches/Secure Pipes",
        "~/Library/Group Containers/group.net.edgeservices.secure-pipes",
        "~/Library/HTTPStorages/net.edgeservices.secure-pipes",
        "~/Library/Preferences/net.edgeservices-config.plist",
        "~/Library/Preferences/net.edgeservices.connections.plist",
        "~/Library/Preferences/net.edgeservices.Secure-Pipes.plist",
        "~/Library/Preferences/net.edgeservices.secure-pipes.plist",
        "~/Library/WebKit/net.edgeservices.secure-pipes",
      ]
end
