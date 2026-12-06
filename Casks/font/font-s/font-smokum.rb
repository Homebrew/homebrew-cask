cask "font-smokum" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/smokum/Smokum-Regular.ttf"
  name "Smokum"
  desc "Tuscan display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Smokum"

  font "Smokum-Regular.ttf"

  zap :not_required
end
