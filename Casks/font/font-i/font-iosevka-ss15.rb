cask "font-iosevka-ss15" do
  version "34.10.0"
  sha256 "c3f74d3937213ebb7a98dffa67dfa3a8b7878beba1f9378cc3cea7d71ae00d70"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS15-#{version}.zip"
  name "Iosevka SS15"
  desc "Monospaced coding typeface with IBM Plex Mono letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS15.ttc"

  zap :not_required
end
