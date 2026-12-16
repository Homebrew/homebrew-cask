cask "cursor-origin" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2026.12.10-14-21-52-3332ebe"
  sha256 arm:          "08b72d4f99973295457efc5a71709ca9cd1fb316d631dde08cacdc4ee3d1a2c8",
         intel:        "9e0646f5a7294634ea0b3f9dfb938247c315541c1eb4462a2634fca64a782a94",
         arm64_linux:  "1e78e59eaf638a9c74c95efa741aac9f6c93ed54cfce7bff876f046936dca2bf",
         x86_64_linux: "4604002295ec045df5e879703c9330ab9f8cbfa6a6b3c1a0506334fb30e551d2"

  url "https://downloads.cursor.com/co/#{version}/#{os}-#{arch}/co.tar.gz"
  name "Cursor Origin"
  desc "Command-line interface for Cursor's Git forge"
  homepage "https://cursor.com/origin"

  livecheck do
    url "https://downloads.cursor.com/co/channels/stable/manifest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  binary "origin"

  zap trash: "~/.config/origin-cli"
end
