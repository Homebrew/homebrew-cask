cask "font-iosevka-ss01" do
  version "34.10.0"
  sha256 "cc128f54e63f19939b9a454633173c1f3289fbab850ccbef23b3bbe768e464a8"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS01-#{version}.zip"
  name "Iosevka SS01"
  desc "Monospaced coding typeface with Andale Mono letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS01.ttc"

  zap :not_required
end
