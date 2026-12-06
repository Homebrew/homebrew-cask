cask "font-chonburi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/chonburi/Chonburi-Regular.ttf"
  name "Chonburi"
  desc "Modern-face serif display typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Chonburi"

  font "Chonburi-Regular.ttf"

  zap :not_required
end
