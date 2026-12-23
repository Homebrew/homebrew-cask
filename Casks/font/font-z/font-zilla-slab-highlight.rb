cask "font-zilla-slab-highlight" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/zillaslabhighlight"
  name "Zilla Slab Highlight"
  desc "Humanist slab serif typeface by Typotheque"
  homepage "https://fonts.google.com/specimen/Zilla+Slab+Highlight"

  font "ZillaSlabHighlight-Bold.ttf"
  font "ZillaSlabHighlight-Regular.ttf"

  zap :not_required
end
