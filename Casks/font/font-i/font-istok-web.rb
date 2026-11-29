cask "font-istok-web" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/istokweb"
  name "Istok Web"
  desc "Rounded sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Istok+Web"

  font "IstokWeb-Bold.ttf"
  font "IstokWeb-BoldItalic.ttf"
  font "IstokWeb-Italic.ttf"
  font "IstokWeb-Regular.ttf"

  zap :not_required
end
