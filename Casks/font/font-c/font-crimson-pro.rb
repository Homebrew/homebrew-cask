cask "font-crimson-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/crimsonpro"
  name "Crimson Pro"
  desc "Old-style serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Crimson+Pro"

  font "CrimsonPro-Italic[wght].ttf"
  font "CrimsonPro[wght].ttf"

  zap :not_required
end
