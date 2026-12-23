cask "font-playwrite-at" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/playwriteat"
  name "Playwrite AT"
  desc "School handwriting model for Austria"
  homepage "https://fonts.google.com/specimen/Playwrite+AT"

  font "PlaywriteAT-Italic[wght].ttf"
  font "PlaywriteAT[wght].ttf"

  zap :not_required
end
