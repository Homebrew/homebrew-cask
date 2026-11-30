cask "font-biorhyme-expanded" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/biorhymeexpanded"
  name "BioRhyme Expanded"
  desc "Expanded humanist slab serif typeface by Aoife Mooney"
  homepage "https://fonts.google.com/specimen/BioRhyme+Expanded"

  font "BioRhymeExpanded-Bold.ttf"
  font "BioRhymeExpanded-ExtraBold.ttf"
  font "BioRhymeExpanded-ExtraLight.ttf"
  font "BioRhymeExpanded-Light.ttf"
  font "BioRhymeExpanded-Regular.ttf"

  zap :not_required
end
