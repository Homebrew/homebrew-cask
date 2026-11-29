cask "font-titillium-web" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/titilliumweb"
  name "Titillium Web"
  desc "Grotesque sans serif typeface by Accademia di Belle Arti di Urbino"
  homepage "https://fonts.google.com/specimen/Titillium+Web"

  font "TitilliumWeb-Black.ttf"
  font "TitilliumWeb-Bold.ttf"
  font "TitilliumWeb-BoldItalic.ttf"
  font "TitilliumWeb-ExtraLight.ttf"
  font "TitilliumWeb-ExtraLightItalic.ttf"
  font "TitilliumWeb-Italic.ttf"
  font "TitilliumWeb-Light.ttf"
  font "TitilliumWeb-LightItalic.ttf"
  font "TitilliumWeb-Regular.ttf"
  font "TitilliumWeb-SemiBold.ttf"
  font "TitilliumWeb-SemiBoldItalic.ttf"

  zap :not_required
end
