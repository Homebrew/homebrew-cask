cask "font-dm-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/dmmono"
  name "DM Mono"
  desc "Monospaced typeface by Colophon Foundry"
  homepage "https://fonts.google.com/specimen/DM+Mono"

  font "DMMono-Italic.ttf"
  font "DMMono-Light.ttf"
  font "DMMono-LightItalic.ttf"
  font "DMMono-Medium.ttf"
  font "DMMono-MediumItalic.ttf"
  font "DMMono-Regular.ttf"

  zap :not_required
end
