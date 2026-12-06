cask "font-pavanam" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pavanam/Pavanam-Regular.ttf"
  name "Pavanam"
  desc "Neo-grotesque sans serif typeface for Tamil and Latin"
  homepage "https://fonts.google.com/specimen/Pavanam"

  font "Pavanam-Regular.ttf"

  zap :not_required
end
