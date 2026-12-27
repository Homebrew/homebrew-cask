cask "font-iosevka-ss02" do
  version "34.10.0"
  sha256 "1ee82e4e01e47d94c07fa0788dcb0ee7af0209c88a4b1ffc2a8e5939e0fb2440"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSS02-#{version}.zip"
  name "Iosevka SS02"
  desc "Monospaced coding typeface with Anonymous Pro letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSS02.ttc"

  zap :not_required
end
