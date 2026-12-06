cask "font-comic-relief" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/comicrelief"
  name "Comic Relief"
  desc "Rounded sans serif display typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Comic+Relief"

  font "ComicRelief-Bold.ttf"
  font "ComicRelief-Regular.ttf"

  zap :not_required
end
