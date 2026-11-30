cask "font-playwrite-gb-s" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/playwritegbs"
  name "Playwrite GB S"
  desc "School handwriting model for England (semi-joined)"
  homepage "https://fonts.google.com/specimen/Playwrite+GB+S"

  font "PlaywriteGBS-Italic[wght].ttf"
  font "PlaywriteGBS[wght].ttf"

  zap :not_required
end
