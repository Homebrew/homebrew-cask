cask "loomfy" do
  arch arm: "arm64", intel: "x64"

  version "2.0.1"
  sha256 arm:   "dec84a1b42ca208ef7dadc3709b3b3e65bdd961a4a2533e9e0a8142724bdf2bb",
         intel: "7f53944d495a27d3b0161b1b5287c5470038e3a4c475d98b8de14b666dd84803"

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
