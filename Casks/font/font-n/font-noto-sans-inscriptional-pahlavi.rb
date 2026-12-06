cask "font-noto-sans-inscriptional-pahlavi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansinscriptionalpahlavi/NotoSansInscriptionalPahlavi-Regular.ttf"
  name "Noto Sans Inscriptional Pahlavi"
  desc "Sans serif typeface for Inscriptional Pahlavi"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Inscriptional+Pahlavi"

  font "NotoSansInscriptionalPahlavi-Regular.ttf"

  zap :not_required
end
