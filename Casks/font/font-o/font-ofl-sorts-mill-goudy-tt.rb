cask "font-ofl-sorts-mill-goudy-tt" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/oflsortsmillgoudytt"
  name "OFL Sorts Mill Goudy TT"
  desc "Old-style serif typeface by Barry Schwartz"
  homepage "https://fonts.google.com/specimen/Sorts+Mill+Goudy"

  font "OFLGoudyStMTT-Italic.ttf"
  font "OFLGoudyStMTT.ttf"

  zap :not_required
end
