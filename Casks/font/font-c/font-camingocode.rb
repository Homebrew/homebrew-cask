cask "font-camingocode" do
  version "1.0"
  sha256 :no_check

  url "https://janfromm.de/typefaces/camingocode/camingocode.zip"
  name "CamingoCode"
  desc "Monospaced programming typeface by Jan Fromm"
  homepage "https://www.janfromm.de/typefaces/camingomono/camingocode/"

  livecheck do
    url :url
    strategy :header_match
  end

  font "TTF/CamingoCode-Bold.ttf"
  font "TTF/CamingoCode-BoldItalic.ttf"
  font "TTF/CamingoCode-Italic.ttf"
  font "TTF/CamingoCode-Regular.ttf"

  zap :not_required
end
