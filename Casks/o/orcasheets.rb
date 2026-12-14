cask "orcasheets" do
  arch arm: "arm64", intel: "x86_64"

  version "27.1.1"
  sha256 arm:   "b4e640d94ccc23a53fea77af5910efca4eaa2b0513f2d87351c5b9768cdf946a",
         intel: "6fb928e33d1ca7bd24e74bbd8d5f7c1b7130cfa95ae28c54b918736f63b0372c"

  url "https://github.com/dataorchestration/homebrew-orcasheets/releases/download/#{version}/orcasheets_#{version}_#{arch}.dmg"
  name "OrcaSheets"
  desc "Local-first data analytics"
  homepage "https://orcasheets.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "OrcaSheets.app"

  zap trash: [
    "~/Library/Application Support/OrcaSheets",
    "~/Library/Caches/ai.orcasheets.OrcaSheets",
    "~/Library/WebKit/ai.orcasheets.OrcaSheets",
  ]
end
