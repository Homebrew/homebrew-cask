cask "font-amiri-quran" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/amiriquran/AmiriQuran-Regular.ttf"
  name "Amiri Quran"
  desc "Old-style serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Amiri+Quran"

  font "AmiriQuran-Regular.ttf"

  zap :not_required
end
