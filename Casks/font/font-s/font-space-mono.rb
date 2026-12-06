cask "font-space-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/spacemono"
  name "Space Mono"
  desc "Monospaced typeface by Colophon Foundry"
  homepage "https://fonts.google.com/specimen/Space+Mono"

  font "SpaceMono-Bold.ttf"
  font "SpaceMono-BoldItalic.ttf"
  font "SpaceMono-Italic.ttf"
  font "SpaceMono-Regular.ttf"

  zap :not_required
end
