cask "expose" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "4.7.0"
  sha256 arm:          "f0a0a4b89c1f83517645687eaa415dc23a3bef2a474f15b0eb4a688d79429bbc",
         intel:        "0c9a57da74fb9b3c617b616af94d735af6aada6d94a0c72c4030b969bc0a5dbc",
         arm64_linux:  "e7a448bbaa98dbbe5df189aa8dff8b1e0c3b5f9679db319c85968e54b6fa4d24",
         x86_64_linux: "2622ae4deb0d53ff3271e718b3f828061f9c7d6ef1dfe68978a463eec2c99bd9"

  url "https://assets.beyondco.de/expose/client/#{version}/expose_#{os}_#{arch}.tar.gz"
  name "Expose"
  desc "Tunnel for sharing local web services"
  homepage "https://expose.dev/"

  livecheck do
    url "https://assets.beyondco.de/expose/client/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true

  binary "expose"

  zap trash: "~/.expose"
end
