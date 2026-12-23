cask "font-kadwa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kadwa"
  name "Kadwa"
  desc "Serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Kadwa"

  font "Kadwa-Bold.ttf"
  font "Kadwa-Regular.ttf"

  zap :not_required
end
