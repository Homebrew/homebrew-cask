cask "font-playwrite-gb-s-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/playwritegbsguides"
  name "Playwrite GB S Guides"
  desc "School handwriting font with guides for England (semi-joined)"
  homepage "https://fonts.google.com/specimen/Playwrite+GB+S+Guides"

  font "PlaywriteGBSGuides-Italic.ttf"
  font "PlaywriteGBSGuides-Regular.ttf"

  zap :not_required
end
