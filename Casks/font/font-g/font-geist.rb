cask "font-geist" do
  version "1.9.2"
  sha256 "15f066d58dcb99fb10014a49913009fdaf41e464cfb8851a44b44e593c95d3d8"

  url "https://github.com/vercel/geist-font/releases/download/v#{version}/geist-font-v#{version}.zip"
  name "Geist Sans"
  desc "Neo-grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://vercel.com/font"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "geist-font/Geist/otf/Geist-Black.otf"
  font "geist-font/Geist/otf/Geist-BlackItalic.otf"
  font "geist-font/Geist/otf/Geist-Bold.otf"
  font "geist-font/Geist/otf/Geist-BoldItalic.otf"
  font "geist-font/Geist/otf/Geist-ExtraBold.otf"
  font "geist-font/Geist/otf/Geist-ExtraBoldItalic.otf"
  font "geist-font/Geist/otf/Geist-ExtraLight.otf"
  font "geist-font/Geist/otf/Geist-ExtraLightItalic.otf"
  font "geist-font/Geist/otf/Geist-Italic.otf"
  font "geist-font/Geist/otf/Geist-Light.otf"
  font "geist-font/Geist/otf/Geist-LightItalic.otf"
  font "geist-font/Geist/otf/Geist-Medium.otf"
  font "geist-font/Geist/otf/Geist-MediumItalic.otf"
  font "geist-font/Geist/otf/Geist-Regular.otf"
  font "geist-font/Geist/otf/Geist-SemiBold.otf"
  font "geist-font/Geist/otf/Geist-SemiBoldItalic.otf"
  font "geist-font/Geist/otf/Geist-Thin.otf"
  font "geist-font/Geist/otf/Geist-ThinItalic.otf"
  font "geist-font/Geist/variable/Geist-Italic[wght].ttf"
  font "geist-font/Geist/variable/Geist[wght].ttf"

  zap :not_required
end
