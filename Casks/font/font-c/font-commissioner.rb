cask "font-commissioner" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/commissioner/Commissioner%5BFLAR%2CVOLM%2Cslnt%2Cwght%5D.ttf"
  name "Commissioner"
  desc "Humanist sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Commissioner"

  font "Commissioner[FLAR,VOLM,slnt,wght].ttf"

  zap :not_required
end
