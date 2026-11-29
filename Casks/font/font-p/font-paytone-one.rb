cask "font-paytone-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/paytoneone/PaytoneOne-Regular.ttf"
  name "Paytone One"
  desc "Geometric sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Paytone+One"

  font "PaytoneOne-Regular.ttf"

  zap :not_required
end
