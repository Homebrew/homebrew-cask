cask "font-iosevka-ss17" do
  version "34.10.0"
  sha256 "a559f7273a35dfe12838eaca658890064c86d73f5c36ac64325f5dc89ea44f00"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS17-#{version}.zip"
  name "Iosevka SS17"
  desc "Monospaced coding typeface with Recursive Mono letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS17.ttc"

  zap :not_required
end
