cask "font-scheherazade-new" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/scheherazadenew"
  name "Scheherazade New"
  desc "Transitional serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Scheherazade+New"

  font "ScheherazadeNew-Bold.ttf"
  font "ScheherazadeNew-Medium.ttf"
  font "ScheherazadeNew-Regular.ttf"
  font "ScheherazadeNew-SemiBold.ttf"

  zap :not_required
end
