cask "loomfy" do
  arch arm: "arm64", intel: "x64"

  version "2.0.4"
  sha256 arm:   "c57ad4ddb4f09de98b586a806ef26390daf4fb3cf90b1123f393c7c3b0905d9e",
         intel: "172b343bff2c697f46d59a630e55c7d8ec916a2e18b284b0b496d04a238ac972"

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
