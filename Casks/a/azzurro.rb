cask "azzurro" do
  version "0.4.0"
  sha256 "cccb81c11af1f9ec45e2384cf63d57875cbcbea43aef113be40e4986e7fc5463"

  url "https://github.com/jzbz/azzurro/releases/download/v#{version}/azzurro-v#{version}-macos-universal.zip"
  name "Azzurro"
  desc "Control BluOS players"
  homepage "https://azzurro.blue/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Azzurro.app"

  zap trash: [
    "~/Library/Application Support/azzurro",
    "~/Library/Caches/azzurro",
    "~/Library/Saved Application State/blue.azzurro.Azzurro.savedState",
  ]
end
