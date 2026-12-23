cask "font-suse-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/susemono"
  name "SUSE Mono"
  desc "Monospaced typeface from the SUSE family with variable weight"
  homepage "https://fonts.google.com/specimen/SUSE+Mono"

  font "SUSEMono-Italic[wght].ttf"
  font "SUSEMono[wght].ttf"

  zap :not_required
end
