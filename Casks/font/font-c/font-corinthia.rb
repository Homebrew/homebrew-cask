cask "font-corinthia" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/corinthia"
  name "Corinthia"
  desc "Connected script with rounded letterforms in three weights"
  homepage "https://fonts.google.com/specimen/Corinthia"

  font "Corinthia-Bold.ttf"
  font "Corinthia-Regular.ttf"

  zap :not_required
end
