cask "font-iosevka-aile" do
  version "34.10.0"
  sha256 "064e6857556ff83843b746b8d46c020120a2f7074a838a943f7a960046f81be3"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaAile-#{version}.zip"
  name "Iosevka Aile"
  desc "Proportional sans serif companion to the Iosevka coding family"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaAile.ttc"

  zap :not_required
end
