cask "font-gugi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gugi/Gugi-Regular.ttf"
  name "Gugi"
  desc "Rounded sans serif display typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Gugi"

  font "Gugi-Regular.ttf"

  zap :not_required
end
