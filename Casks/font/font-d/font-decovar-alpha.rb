cask "font-decovar-alpha" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/decovaralpha/DecovarAlpha-VF.ttf"
  name "Decovar Alpha"
  desc "Variable decorative typeface with independently adjustable stroke details"
  homepage "https://fonts.google.com/earlyaccess"

  font "DecovarAlpha-VF.ttf"

  zap :not_required
end
