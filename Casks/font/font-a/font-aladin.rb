cask "font-aladin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/aladin/Aladin-Regular.ttf"
  name "Aladin"
  desc "Art Nouveau display typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Aladin"

  font "Aladin-Regular.ttf"

  zap :not_required
end
