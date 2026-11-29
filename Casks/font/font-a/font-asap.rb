cask "font-asap" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/asap"
  name "Asap"
  desc "Rounded sans serif typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Asap"

  font "Asap-Italic[wdth,wght].ttf"
  font "Asap[wdth,wght].ttf"

  zap :not_required
end
