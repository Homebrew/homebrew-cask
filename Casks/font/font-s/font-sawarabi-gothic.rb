cask "font-sawarabi-gothic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sawarabigothic/SawarabiGothic-Regular.ttf"
  name "Sawarabi Gothic"
  desc "Sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Sawarabi+Gothic"

  font "SawarabiGothic-Regular.ttf"

  zap :not_required
end
