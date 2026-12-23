cask "font-stoke" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/stoke"
  name "Stoke"
  desc "Old-style serif typeface by Nicole Fally"
  homepage "https://fonts.google.com/specimen/Stoke"

  font "Stoke-Light.ttf"
  font "Stoke-Regular.ttf"

  zap :not_required
end
