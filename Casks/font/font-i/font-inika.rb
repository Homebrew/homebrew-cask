cask "font-inika" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/inika"
  name "Inika"
  desc "Serif typeface by Constanza Artigas"
  homepage "https://fonts.google.com/specimen/Inika"

  font "Inika-Bold.ttf"
  font "Inika-Regular.ttf"

  zap :not_required
end
