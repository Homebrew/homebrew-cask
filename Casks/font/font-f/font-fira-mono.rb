cask "font-fira-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/firamono"
  name "Fira Mono"
  desc "Monospaced companion to Fira Sans for source code"
  homepage "https://fonts.google.com/specimen/Fira+Mono"

  font "FiraMono-Bold.ttf"
  font "FiraMono-Medium.ttf"
  font "FiraMono-Regular.ttf"

  zap :not_required
end
