cask "font-fragment-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/fragmentmono"
  name "Fragment Mono"
  desc "Monospaced typeface by Wei Huang"
  homepage "https://fonts.google.com/specimen/Fragment+Mono"

  font "FragmentMono-Italic.ttf"
  font "FragmentMono-Regular.ttf"

  zap :not_required
end
