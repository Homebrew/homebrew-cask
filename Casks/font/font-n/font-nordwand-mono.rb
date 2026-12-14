cask "font-nordwand-mono" do
  version "2.0.0"
  sha256 "e30484bfdebb34e284fba0fb5b77c03df8e0b5240141c7b2c61f9dbdfa62c035"

  url "https://github.com/tywr/Nordwand-Mono/releases/download/#{version}/NordwandMono-TTF.zip"
  name "Nordwand Mono"
  desc "Compact monospaced neo-grotesque for source code"
  homepage "https://github.com/tywr/Nordwand-Mono/"

  font "NordwandMono-Bold.ttf"
  font "NordwandMono-BoldItalic.ttf"
  font "NordwandMono-Book.ttf"
  font "NordwandMono-BookItalic.ttf"
  font "NordwandMono-ExtraLight.ttf"
  font "NordwandMono-ExtraLightItalic.ttf"
  font "NordwandMono-Italic.ttf"
  font "NordwandMono-Light.ttf"
  font "NordwandMono-LightItalic.ttf"
  font "NordwandMono-Medium.ttf"
  font "NordwandMono-MediumItalic.ttf"
  font "NordwandMono-Regular.ttf"
  font "NordwandMono-Retina.ttf"
  font "NordwandMono-RetinaItalic.ttf"
  font "NordwandMono-SemiBold.ttf"
  font "NordwandMono-SemiBoldItalic.ttf"
  font "NordwandMono-Thin.ttf"
  font "NordwandMono-ThinItalic.ttf"

  zap :not_required
end
