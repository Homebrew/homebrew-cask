cask "wealthfolio" do
  arch arm: "aarch64", intel: "x64"

  version "3.14.1"
  sha256 arm:   "0f9bfe55178b4f25a58ed71c481d8b87552a50fcb10a614ed3b5069cf61ef4f6",
         intel: "1aa1d5b67bf53c24674e834c8913c942275547f03e04ff66c1716796d03a6005"

  url "https://github.com/afadil/wealthfolio/releases/download/v#{version}/Wealthfolio_#{version}_#{arch}.dmg"
  name "Wealthfolio"
  desc "Investment portfolio tracker"
  homepage "https://wealthfolio.app/"

  livecheck do
    url "https://wealthfolio.app/releases/darwin/#{arch}/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Wealthfolio.app"

  zap trash: [
    "~/Library/Application Support/com.teymz.wealthfolio",
    "~/Library/Caches/com.teymz.wealthfolio",
    "~/Library/Logs/com.teymz.wealthfolio",
    "~/Library/WebKit/com.teymz.wealthfolio",
  ]
end
