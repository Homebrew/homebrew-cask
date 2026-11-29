cask "font-volkhov" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/volkhov"
  name "Volkhov"
  desc "Transitional serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Volkhov"

  font "Volkhov-Bold.ttf"
  font "Volkhov-BoldItalic.ttf"
  font "Volkhov-Italic.ttf"
  font "Volkhov-Regular.ttf"

  zap :not_required
end
