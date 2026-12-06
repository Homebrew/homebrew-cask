cask "font-yantramanav" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/yantramanav"
  name "Yantramanav"
  desc "Neo-grotesque sans serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Yantramanav"

  font "Yantramanav-Black.ttf"
  font "Yantramanav-Bold.ttf"
  font "Yantramanav-Light.ttf"
  font "Yantramanav-Medium.ttf"
  font "Yantramanav-Regular.ttf"
  font "Yantramanav-Thin.ttf"

  zap :not_required
end
