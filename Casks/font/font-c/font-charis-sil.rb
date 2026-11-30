cask "font-charis-sil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/charissil"
  name "Charis SIL"
  desc "Transitional serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Charis+SIL"

  font "CharisSIL-Bold.ttf"
  font "CharisSIL-BoldItalic.ttf"
  font "CharisSIL-Italic.ttf"
  font "CharisSIL-Regular.ttf"

  zap :not_required
end
