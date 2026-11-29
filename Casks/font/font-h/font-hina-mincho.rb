cask "font-hina-mincho" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hinamincho/HinaMincho-Regular.ttf"
  name "Hina Mincho"
  desc "Transitional serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Hina+Mincho"

  font "HinaMincho-Regular.ttf"

  zap :not_required
end
