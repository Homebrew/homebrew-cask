cask "font-trochut" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/trochut"
  name "Trochut"
  desc "Display typeface by Andreu Balius"
  homepage "https://fonts.google.com/specimen/Trochut"

  font "Trochut-Bold.ttf"
  font "Trochut-Italic.ttf"
  font "Trochut-Regular.ttf"

  zap :not_required
end
