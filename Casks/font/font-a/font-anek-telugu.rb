cask "font-anek-telugu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anektelugu/AnekTelugu%5Bwdth%2Cwght%5D.ttf"
  name "Anek Telugu"
  desc "Humanist sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Anek+Telugu"

  font "AnekTelugu[wdth,wght].ttf"

  zap :not_required
end
