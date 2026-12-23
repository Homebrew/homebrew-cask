cask "font-elice-digital-baeum" do
  version :latest
  sha256 :no_check

  url "https://font.elice.io/static/downloads/EliceDigitalBaeum_OTF.zip"
  name "Elice Digital Baeum"
  desc "Korean typeface designed for Elice’s education platform"
  homepage "https://font.elice.io/"

  font "EliceDigitalBaeumOTF_Bold.otf"
  font "EliceDigitalBaeumOTF_Regular.otf"

  zap :not_required
end
