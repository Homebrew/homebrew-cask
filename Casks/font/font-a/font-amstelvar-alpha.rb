cask "font-amstelvar-alpha" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/amstelvaralpha/AmstelvarAlpha-VF.ttf"
  name "Amstelvar Alpha"
  desc "Experimental variable serif typeface for text"
  homepage "https://fonts.google.com/earlyaccess"

  font "AmstelvarAlpha-VF.ttf"

  zap :not_required
end
