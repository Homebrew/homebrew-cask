cask "font-tenor-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tenorsans/TenorSans-Regular.ttf"
  name "Tenor Sans"
  desc "Humanist sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Tenor+Sans"

  font "TenorSans-Regular.ttf"

  zap :not_required
end
