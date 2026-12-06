cask "font-pt-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ptmono"
  name "PT Mono"
  desc "Monospaced typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/PT+Mono"

  font "PTM55FT.ttf"

  zap :not_required
end
