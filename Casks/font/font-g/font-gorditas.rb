cask "font-gorditas" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/gorditas"
  name "Gorditas"
  desc "Display typeface by Gustavo Dipre"
  homepage "https://fonts.google.com/specimen/Gorditas"

  font "Gorditas-Bold.ttf"
  font "Gorditas-Regular.ttf"

  zap :not_required
end
