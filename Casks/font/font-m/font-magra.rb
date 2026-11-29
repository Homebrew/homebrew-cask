cask "font-magra" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/magra"
  name "Magra"
  desc "Humanist sans serif typeface by FontFuror"
  homepage "https://fonts.google.com/specimen/Magra"

  font "Magra-Bold.ttf"
  font "Magra-Regular.ttf"

  zap :not_required
end
