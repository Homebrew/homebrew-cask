cask "font-manjari" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/manjari"
  name "Manjari"
  desc "Rounded sans serif typeface for Malayalam and Latin"
  homepage "https://fonts.google.com/specimen/Manjari"

  font "Manjari-Bold.ttf"
  font "Manjari-Regular.ttf"
  font "Manjari-Thin.ttf"

  zap :not_required
end
