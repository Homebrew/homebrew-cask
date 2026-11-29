cask "font-material-design-icons-webfont" do
  version :latest
  sha256 :no_check

  url "https://github.com/templarian/materialdesign-webfont.git",
      branch:    "master",
      only_path: "fonts"
  name "Material Design Icons Webfont"
  desc "Webfont of interface icons from the Material Design Icons project"
  homepage "https://materialdesignicons.com/"

  font "materialdesignicons-webfont.ttf"

  zap :not_required
end
