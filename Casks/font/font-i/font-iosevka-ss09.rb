cask "font-iosevka-ss09" do
  version "34.10.0"
  sha256 "d7d9bbdce8afb29bc0a79a585b0b46e2544549a9d2ec9b20eca687beac730bdf"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS09-#{version}.zip"
  name "Iosevka SS09"
  desc "Monospaced coding typeface with Source Code Pro letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS09.ttc"

  zap :not_required
end
