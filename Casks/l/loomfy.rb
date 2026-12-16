cask "loomfy" do
  arch arm: "arm64", intel: "x64"

  version "2.0.3"
  sha256 arm:   "82308be2314626f50867783a7af04740bdaa097b820fcf76b47fb14302398a01",
         intel: "fd5fea6ba8fd65d9894373ba332858f8ef7fdd33610673b222e11887a96a7eed"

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
