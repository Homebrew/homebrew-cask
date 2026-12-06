cask "font-pt-sans-narrow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ptsansnarrow"
  name "PT Sans Narrow"
  desc "Narrow sans serif typeface for Latin and Cyrillic text"
  homepage "https://fonts.google.com/specimen/PT+Sans+Narrow"

  font "PT_Sans-Narrow-Web-Bold.ttf"
  font "PT_Sans-Narrow-Web-Regular.ttf"

  zap :not_required
end
