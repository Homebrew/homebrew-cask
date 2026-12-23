cask "font-yrsa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/yrsa"
  name "Yrsa"
  desc "Transitional serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Yrsa"

  font "Yrsa-Italic[wght].ttf"
  font "Yrsa[wght].ttf"

  zap :not_required
end
