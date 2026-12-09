cask "dangerzone" do
  arch arm: "arm64", intel: "i686"

  version "0.11.2"
  sha256 arm:   "acc8336c119f6437040979af6ac4efafc6dd9592c138c7cdb84e317d2df69f1a",
         intel: "f74b45379d14a2289d23abd4508282f4a375295bab7b9466489fb4017bc3c454"

  url "https://github.com/freedomofpress/dangerzone/releases/download/v#{version}/Dangerzone-#{version}-#{arch}.dmg"
  name "Dangerzone"
  desc "Convert potentially dangerous PDFs or Office documents into safe PDFs"
  homepage "https://dangerzone.rocks/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Dangerzone.app"

  zap trash: [
    "~/Library/Application Support/dangerzone",
    "~/Library/Caches/dangerzone",
    "~/Library/Saved Application State/press.freedom.dangerzone.savedState",
  ]
end
