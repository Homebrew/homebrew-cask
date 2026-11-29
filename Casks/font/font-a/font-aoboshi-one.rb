cask "font-aoboshi-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/aoboshione/AoboshiOne-Regular.ttf"
  name "Aoboshi One"
  desc "Serif typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Aoboshi+One"

  font "AoboshiOne-Regular.ttf"

  zap :not_required
end
