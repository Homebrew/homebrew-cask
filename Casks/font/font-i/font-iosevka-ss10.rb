cask "font-iosevka-ss10" do
  version "34.10.0"
  sha256 "27c09a3c6acb80120379f95ba8bd696dd08052583ad745979712f4a7471bc3e2"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS10-#{version}.zip"
  name "Iosevka SS10"
  desc "Monospaced coding typeface with Envy Code R letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS10.ttc"

  zap :not_required
end
