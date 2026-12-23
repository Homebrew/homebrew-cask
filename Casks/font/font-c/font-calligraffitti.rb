cask "font-calligraffitti" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/calligraffitti/Calligraffitti-Regular.ttf"
  name "Calligraffitti"
  desc "Informal script typeface by Open Window"
  homepage "https://fonts.google.com/specimen/Calligraffitti"

  font "Calligraffitti-Regular.ttf"

  zap :not_required
end
