cask "font-kosugi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/kosugi/Kosugi-Regular.ttf"
  name "Kosugi"
  desc "Grotesque sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Kosugi"

  font "Kosugi-Regular.ttf"

  zap :not_required
end
