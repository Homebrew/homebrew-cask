cask "font-sawarabi-mincho" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sawarabimincho/SawarabiMincho-Regular.ttf"
  name "Sawarabi Mincho"
  desc "Old-style serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Sawarabi+Mincho"

  font "SawarabiMincho-Regular.ttf"

  zap :not_required
end
