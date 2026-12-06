cask "font-amatic-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/amaticsc"
  name "Amatic SC"
  desc "Narrow hand-drawn display typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Amatic+SC"

  font "AmaticSC-Bold.ttf"
  font "AmaticSC-Regular.ttf"

  zap :not_required
end
