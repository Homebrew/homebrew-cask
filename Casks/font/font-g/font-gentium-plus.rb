cask "font-gentium-plus" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gentiumplus"
  name "Gentium Plus"
  desc "Transitional serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Gentium+Plus"

  font "GentiumPlus-Bold.ttf"
  font "GentiumPlus-BoldItalic.ttf"
  font "GentiumPlus-Italic.ttf"
  font "GentiumPlus-Regular.ttf"

  zap :not_required
end
