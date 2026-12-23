cask "font-ubuntu-sans-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ufl/ubuntusansmono"
  name "Ubuntu Sans Mono"
  desc "Monospaced typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Ubuntu+Sans+Mono"

  font "UbuntuSansMono-Italic[wght].ttf"
  font "UbuntuSansMono[wght].ttf"

  zap :not_required
end
