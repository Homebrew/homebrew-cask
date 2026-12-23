cask "font-playwrite-at-guides" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/playwriteatguides"
  name "Playwrite AT Guides"
  desc "School handwriting font with guides for Austria"
  homepage "https://fonts.google.com/specimen/Playwrite+AT+Guides"

  font "PlaywriteATGuides-Italic.ttf"
  font "PlaywriteATGuides-Regular.ttf"

  zap :not_required
end
