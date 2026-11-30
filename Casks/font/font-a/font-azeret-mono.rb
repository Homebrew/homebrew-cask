cask "font-azeret-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/azeretmono"
  name "Azeret Mono"
  desc "Monospaced typeface by Displaay"
  homepage "https://fonts.google.com/specimen/Azeret+Mono"

  font "AzeretMono-Italic[wght].ttf"
  font "AzeretMono[wght].ttf"

  zap :not_required
end
