cask "font-dm-serif-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/dmseriftext"
  name "DM Serif Text"
  desc "Transitional serif typeface by Colophon Foundry"
  homepage "https://fonts.google.com/specimen/DM+Serif+Text"

  font "DMSerifText-Italic.ttf"
  font "DMSerifText-Regular.ttf"

  zap :not_required
end
