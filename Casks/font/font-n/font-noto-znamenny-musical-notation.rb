cask "font-noto-znamenny-musical-notation" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notoznamennymusicalnotation/NotoZnamennyMusicalNotation-Regular.ttf"
  name "Noto Znamenny Musical Notation"
  desc "Font for the Znamenny notation used in Eastern Orthodox chant"
  homepage "https://fonts.google.com/specimen/Noto+Znamenny+Musical+Notation"

  font "NotoZnamennyMusicalNotation-Regular.ttf"

  zap :not_required
end
