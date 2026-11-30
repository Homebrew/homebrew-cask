cask "font-chivo-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/chivomono"
  name "Chivo Mono"
  desc "Monospaced typeface by Omnibus-Type"
  homepage "https://fonts.google.com/specimen/Chivo+Mono"

  font "ChivoMono-Italic[wght].ttf"
  font "ChivoMono[wght].ttf"

  zap :not_required
end
