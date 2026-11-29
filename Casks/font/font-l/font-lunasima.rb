cask "font-lunasima" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/lunasima"
  name "Lunasima"
  desc "Humanist sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Lunasima"

  font "Lunasima-Bold.ttf"
  font "Lunasima-Regular.ttf"

  zap :not_required
end
