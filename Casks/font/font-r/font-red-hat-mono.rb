cask "font-red-hat-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/redhatmono"
  name "Red Hat Mono"
  desc "Monospaced typeface by MCKL"
  homepage "https://fonts.google.com/specimen/Red+Hat+Mono"

  font "RedHatMono-Italic[wght].ttf"
  font "RedHatMono[wght].ttf"

  zap :not_required
end
