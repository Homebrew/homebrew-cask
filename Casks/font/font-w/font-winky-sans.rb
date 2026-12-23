cask "font-winky-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/winkysans"
  name "Winky Sans"
  desc "Rounded sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Winky+Sans"

  font "WinkySans-Italic[wght].ttf"
  font "WinkySans[wght].ttf"

  zap :not_required
end
