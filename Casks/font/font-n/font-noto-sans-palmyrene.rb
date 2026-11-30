cask "font-noto-sans-palmyrene" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanspalmyrene/NotoSansPalmyrene-Regular.ttf"
  name "Noto Sans Palmyrene"
  desc "Sans serif typeface for Palmyrene"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Palmyrene"

  font "NotoSansPalmyrene-Regular.ttf"

  zap :not_required
end
