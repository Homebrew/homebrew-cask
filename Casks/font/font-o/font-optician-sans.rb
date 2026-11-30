cask "font-optician-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/anewtypeofinterference/Optician-Sans/raw/master/OpenType-PS/Optician-Sans.otf"
  name "Optician Sans"
  desc "Sans serif based on the letters used in eye test charts"
  homepage "https://optician-sans.com/"

  font "Optician-Sans.otf"

  zap :not_required
end
