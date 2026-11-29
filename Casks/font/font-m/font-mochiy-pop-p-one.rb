cask "font-mochiy-pop-p-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mochiypoppone/MochiyPopPOne-Regular.ttf"
  name "Mochiy Pop P One"
  desc "Humanist sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Mochiy+Pop+P+One"

  font "MochiyPopPOne-Regular.ttf"

  zap :not_required
end
