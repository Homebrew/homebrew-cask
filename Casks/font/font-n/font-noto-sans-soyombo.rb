cask "font-noto-sans-soyombo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssoyombo/NotoSansSoyombo-Regular.ttf"
  name "Noto Sans Soyombo"
  desc "Sans serif typeface for Soyombo"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Soyombo"

  font "NotoSansSoyombo-Regular.ttf"

  zap :not_required
end
