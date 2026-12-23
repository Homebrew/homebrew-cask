cask "font-playwrite-gb-j-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/playwritegbjguides"
  name "Playwrite GB J Guides"
  desc "School handwriting font with guides for England (joined)"
  homepage "https://fonts.google.com/specimen/Playwrite+GB+J+Guides"

  font "PlaywriteGBJGuides-Italic.ttf"
  font "PlaywriteGBJGuides-Regular.ttf"

  zap :not_required
end
