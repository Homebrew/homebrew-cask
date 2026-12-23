cask "font-audiowide" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/audiowide/Audiowide-Regular.ttf"
  name "Audiowide"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Audiowide"

  font "Audiowide-Regular.ttf"

  zap :not_required
end
