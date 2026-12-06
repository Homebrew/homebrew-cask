cask "font-arapey" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/arapey"
  name "Arapey"
  desc "Transitional serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Arapey"

  font "Arapey-Italic.ttf"
  font "Arapey-Regular.ttf"

  zap :not_required
end
