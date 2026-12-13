cask "font-sistype" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sistype"
  name "Sistype"
  desc "Sans serif typeface by Florencia Sisti"
  homepage "https://github.com/googlefonts/sistype"

  font "Sistype-Bold.ttf"
  font "Sistype-Italic.ttf"
  font "Sistype-Regular.ttf"

  zap :not_required
end
