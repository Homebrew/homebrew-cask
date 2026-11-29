cask "font-ancizar-serif" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ancizarserif"
  name "Ancizar Serif"
  desc "Venetian serif typeface for Latin and Greek"
  homepage "https://fonts.google.com/specimen/Ancizar+Serif"

  font "AncizarSerif-Italic[wght].ttf"
  font "AncizarSerif[wght].ttf"

  zap :not_required
end
