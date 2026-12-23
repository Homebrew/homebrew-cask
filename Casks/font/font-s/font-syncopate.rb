cask "font-syncopate" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "apache/syncopate"
  name "Syncopate"
  desc "Geometric sans serif typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Syncopate"

  font "Syncopate-Bold.ttf"
  font "Syncopate-Regular.ttf"

  zap :not_required
end
