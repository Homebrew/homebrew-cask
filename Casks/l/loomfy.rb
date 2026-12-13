cask "loomfy" do
  arch arm: "arm64", intel: "x64"

  version "2.0.2"
  sha256 arm:   "126d27e2153e353c5601e6b2a74632e097b6bdf7467786bb919bd58691d88a2b",
         intel: "838f61242d1472713d10d515ac55c5c94c09b2d296dd0f21e1e89c6613b573f3"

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

  depends_on macos: :sequoia

  app "Loomfy.app"

  zap trash: "~/Library/Application Support/Loomfy"
end
