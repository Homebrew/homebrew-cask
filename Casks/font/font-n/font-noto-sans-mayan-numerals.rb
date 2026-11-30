cask "font-noto-sans-mayan-numerals" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmayannumerals/NotoSansMayanNumerals-Regular.ttf"
  name "Noto Sans Mayan Numerals"
  desc "Font for the bars, dots and zero sign used in Mayan numerals"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Mayan+Numerals"

  font "NotoSansMayanNumerals-Regular.ttf"

  zap :not_required
end
