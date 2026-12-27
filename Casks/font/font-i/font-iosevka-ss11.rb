cask "font-iosevka-ss11" do
  version "34.10.0"
  sha256 "c6a36a0853406de7a7ebd862e2bd7026ea60779717d9238b1aa733c26b378d84"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS11-#{version}.zip"
  name "Iosevka SS11"
  desc "Monospaced coding typeface with X Window letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS11.ttc"

  zap :not_required
end
