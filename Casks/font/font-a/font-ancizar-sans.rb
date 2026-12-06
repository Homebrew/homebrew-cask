cask "font-ancizar-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ancizarsans"
  name "Ancizar Sans"
  desc "Humanist sans serif typeface for Latin and Greek"
  homepage "https://fonts.google.com/specimen/Ancizar+Sans"

  font "AncizarSans-Italic[wght].ttf"
  font "AncizarSans[wght].ttf"

  zap :not_required
end
