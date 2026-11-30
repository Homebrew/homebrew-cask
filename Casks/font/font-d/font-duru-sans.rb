cask "font-duru-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/durusans/DuruSans-Regular.ttf"
  name "Duru Sans"
  desc "Humanist sans serif typeface by Onur Yazıcıgil"
  homepage "https://fonts.google.com/specimen/Duru+Sans"

  font "DuruSans-Regular.ttf"

  zap :not_required
end
