cask "font-esteban" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/esteban/Esteban-Regular.ttf"
  name "Esteban"
  desc "Transitional serif typeface by Angélica Díaz"
  homepage "https://fonts.google.com/specimen/Esteban"

  font "Esteban-Regular.ttf"

  zap :not_required
end
