cask "font-yinmar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yinmar/Yinmar-Regular.ttf"
  name "Yinmar"
  desc "Display typeface for the Myanmar script"
  homepage "https://fonts.google.com/specimen/Yinmar"

  font "Yinmar-Regular.ttf"

  zap :not_required
end
