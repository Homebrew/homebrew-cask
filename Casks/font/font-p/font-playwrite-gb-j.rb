cask "font-playwrite-gb-j" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/playwritegbj"
  name "Playwrite GB J"
  desc "School handwriting model for England (joined)"
  homepage "https://fonts.google.com/specimen/Playwrite+GB+J"

  font "PlaywriteGBJ-Italic[wght].ttf"
  font "PlaywriteGBJ[wght].ttf"

  zap :not_required
end
