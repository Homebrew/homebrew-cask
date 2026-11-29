cask "font-cormorant-unicase" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cormorantunicase"
  name "Cormorant Unicase"
  desc "Old-style serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Cormorant+Unicase"

  font "CormorantUnicase-Bold.ttf"
  font "CormorantUnicase-Light.ttf"
  font "CormorantUnicase-Medium.ttf"
  font "CormorantUnicase-Regular.ttf"
  font "CormorantUnicase-SemiBold.ttf"

  zap :not_required
end
