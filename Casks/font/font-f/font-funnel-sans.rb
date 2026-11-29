cask "font-funnel-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/funnelsans"
  name "Funnel Sans"
  desc "Grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Funnel+Sans"

  font "FunnelSans-Italic[wght].ttf"
  font "FunnelSans[wght].ttf"

  zap :not_required
end
