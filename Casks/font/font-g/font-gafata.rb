cask "font-gafata" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gafata/Gafata-Regular.ttf"
  name "Gafata"
  desc "Humanist sans serif typeface by Lautaro Hourcade"
  homepage "https://fonts.google.com/specimen/Gafata"

  font "Gafata-Regular.ttf"

  zap :not_required
end
