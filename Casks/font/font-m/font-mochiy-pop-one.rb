cask "font-mochiy-pop-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mochiypopone/MochiyPopOne-Regular.ttf"
  name "Mochiy Pop One"
  desc "Humanist sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Mochiy+Pop+One"

  font "MochiyPopOne-Regular.ttf"

  zap :not_required
end
