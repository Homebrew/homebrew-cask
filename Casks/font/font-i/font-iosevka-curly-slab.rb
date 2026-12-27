cask "font-iosevka-curly-slab" do
  version "34.10.0"
  sha256 "0e70ee4dc2d860a2834dca926ce09fd31157c4aaef2261d3382b5f27fa9b3ad1"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaCurlySlab-#{version}.zip"
  name "Iosevka Curly Slab"
  desc "Narrow monospaced slab serif with curved letterforms"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaCurlySlab.ttc"

  zap :not_required
end
