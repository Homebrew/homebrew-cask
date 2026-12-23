cask "font-hi-melody" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/himelody/HiMelody-Regular.ttf"
  name "Hi Melody"
  desc "Handwritten typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Hi+Melody"

  font "HiMelody-Regular.ttf"

  zap :not_required
end
