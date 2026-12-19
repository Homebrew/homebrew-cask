cask "wealthfolio" do
  arch arm: "aarch64", intel: "x64"

  version "3.14.0"
  sha256 arm:   "9858da1ecc8b28199d78aa0075e0ed7489360947b9097b7a5fe7f19f3a9621ba",
         intel: "2b9a9ee291082c1f4b65d581c8baa716aa968d5e2fd48743d01c77fb149d5d3f"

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
