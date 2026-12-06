cask "font-gudea" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gudea"
  name "Gudea"
  desc "Humanist sans serif typeface by Agustina Mingote"
  homepage "https://fonts.google.com/specimen/Gudea"

  font "Gudea-Bold.ttf"
  font "Gudea-Italic.ttf"
  font "Gudea-Regular.ttf"

  zap :not_required
end
