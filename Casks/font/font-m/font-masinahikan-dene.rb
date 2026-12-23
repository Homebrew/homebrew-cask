cask "font-masinahikan-dene" do
  version :latest
  sha256 :no_check

  url "https://www.languagegeek.com/font/MasinahikanDene.zip"
  name "Masinahikan Dene"
  desc "Typeface for writing Dene languages in Canadian syllabics"
  homepage "https://www.languagegeek.com/font/fontdownload.html"

  font "MasinahikanDene_h.ttf"
  font "MasinahikanDene_h_Bold.ttf"
  font "MasinahikanDene_h_Semi.ttf"

  zap :not_required
end
