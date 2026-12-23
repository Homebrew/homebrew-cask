cask "font-nerdwand-mono" do
  version "2.0.0"
  sha256 "3c794720c0d498485c07bf58ca63c1d08a3cd4f3591cf8fd1221205fcff4d864"

  url "https://github.com/tywr/Nordwand-Mono/releases/download/#{version}/NerdwandMono-TTF.zip"
  name "Nerdwand Mono"
  desc "Nordwand Mono patched with Nerd Fonts developer icons"
  homepage "https://github.com/tywr/Nordwand-Mono/"

  font "NerdwandMono-Bold.ttf"
  font "NerdwandMono-BoldItalic.ttf"
  font "NerdwandMono-Book.ttf"
  font "NerdwandMono-BookItalic.ttf"
  font "NerdwandMono-ExtraLight.ttf"
  font "NerdwandMono-ExtraLightItalic.ttf"
  font "NerdwandMono-Italic.ttf"
  font "NerdwandMono-Light.ttf"
  font "NerdwandMono-LightItalic.ttf"
  font "NerdwandMono-Medium.ttf"
  font "NerdwandMono-MediumItalic.ttf"
  font "NerdwandMono-Regular.ttf"
  font "NerdwandMono-Retina.ttf"
  font "NerdwandMono-RetinaItalic.ttf"
  font "NerdwandMono-SemiBold.ttf"
  font "NerdwandMono-SemiBoldItalic.ttf"
  font "NerdwandMono-Thin.ttf"
  font "NerdwandMono-ThinItalic.ttf"

  zap :not_required
end
