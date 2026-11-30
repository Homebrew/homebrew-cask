cask "font-new-tegomin" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/newtegomin/NewTegomin-Regular.ttf"
  name "New Tegomin"
  desc "Humanist slab serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/New+Tegomin"

  font "NewTegomin-Regular.ttf"

  zap :not_required
end
