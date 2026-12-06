cask "font-black-han-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/blackhansans/BlackHanSans-Regular.ttf"
  name "Black Han Sans"
  desc "Sans serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Black+Han+Sans"

  font "BlackHanSans-Regular.ttf"

  zap :not_required
end
