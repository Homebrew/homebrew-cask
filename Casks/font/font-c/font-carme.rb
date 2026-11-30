cask "font-carme" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/carme/Carme-Regular.ttf"
  name "Carme"
  desc "Neo-grotesque sans serif typeface by Rubén Prol"
  homepage "https://fonts.google.com/specimen/Carme"

  font "Carme-Regular.ttf"

  zap :not_required
end
