cask "font-amarante" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/amarante/Amarante-Regular.ttf"
  name "Amarante"
  desc "Art Nouveau display typeface by Karolina Lach"
  homepage "https://fonts.google.com/specimen/Amarante"

  font "Amarante-Regular.ttf"

  zap :not_required
end
