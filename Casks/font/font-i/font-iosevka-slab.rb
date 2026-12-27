cask "font-iosevka-slab" do
  version "34.10.0"
  sha256 "e9a64f67b913433390088b2aa3a72128e0a637aa1193ce1c41e22ed780bd6d7c"

  url "https://github.com/be5invis/Iosevka/releases/download/v#{version}/SuperTTC-IosevkaSlab-#{version}.zip"
  name "Iosevka Slab"
  desc "Narrow monospaced slab serif typeface for code"
  homepage "https://github.com/be5invis/Iosevka/"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "IosevkaSlab.ttc"

  zap :not_required
end
