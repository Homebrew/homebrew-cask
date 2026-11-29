cask "font-chocolate-classical-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/chocolateclassicalsans/ChocolateClassicalSans-Regular.ttf"
  name "Chocolate Classical Sans"
  desc "Humanist sans serif typeface for Traditional Chinese and Latin"
  homepage "https://fonts.google.com/specimen/Chocolate+Classical+Sans"

  font "ChocolateClassicalSans-Regular.ttf"

  zap :not_required
end
