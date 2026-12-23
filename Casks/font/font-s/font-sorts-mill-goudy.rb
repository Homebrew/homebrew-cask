cask "font-sorts-mill-goudy" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sortsmillgoudy"
  name "Sorts Mill Goudy"
  desc "Old-style serif typeface by Barry Schwartz"
  homepage "https://fonts.google.com/specimen/Sorts+Mill+Goudy"

  font "SortsMillGoudy-Italic.ttf"
  font "SortsMillGoudy-Regular.ttf"

  zap :not_required
end
