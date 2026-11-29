cask "font-libre-franklin" do
  version :latest
  sha256 :no_check

  url "https://github.com/impallari/Libre-Franklin/archive/refs/heads/master.tar.gz"
  name "Libre Franklin"
  desc "Grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://github.com/impallari/Libre-Franklin"

  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-Black.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-BlackItalic.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-Bold.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-BoldItalic.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-ExtraBold.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-ExtraBoldItalic.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-ExtraLight.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-ExtraLightItalic.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-Italic.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-Light.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-LightItalic.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-Medium.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-MediumItalic.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-Regular.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-SemiBold.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-SemiBoldItalic.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-Thin.otf"
  font "Libre-Franklin-master/fonts/OTF/LibreFranklin-ThinItalic.otf"

  zap :not_required
end
