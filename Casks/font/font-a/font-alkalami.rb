cask "font-alkalami" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alkalami/Alkalami-Regular.ttf"
  name "Alkalami"
  desc "Serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Alkalami"

  font "Alkalami-Regular.ttf"

  zap :not_required
end
