cask "secure-pipes" do
  version "2.0.17"
  sha256 "ad7c0c8e8ea97a2cf75ab6ef8be5aaacf9a0e9b5bc9bccf66fb6c2c527819653"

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
