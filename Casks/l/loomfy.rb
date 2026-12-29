cask "loomfy" do
  arch arm: "arm64", intel: "x64"

  version "2.0.5"
  sha256 arm:   "954cd68abee7753732637eac9d473cfc60920e5ef0a3130e34a0ee8e3c3f6665",
         intel: "e66bfcb9ff78d4a743ba04a17129bedee2522d7a92144b7028b81371ccbaf41d"

  url "https://dl.loomfy.ai/releases/v#{version}/Loomfy-#{version}-#{arch}.dmg"
  name "Loomfy"
  desc "On-device meeting transcription and AI summaries"
  homepage "https://loomfy.ai/"

  livecheck do
    url "https://api.loomfy.ai/updates/check?os=mac&arch=#{arch}&installer=dmg&current=0.0.0"
    strategy :json do |json|
      json.dig("latest", "version")
    end
  end

  depends_on macos: :ventura

  app "Loomfy.app"

  zap trash: "~/Library/Application Support/Loomfy"
end
