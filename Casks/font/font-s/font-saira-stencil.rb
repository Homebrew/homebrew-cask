cask "font-saira-stencil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sairastencil"
  name "Saira Stencil"
  desc "Display typeface with variable weight and width"
  homepage "https://fonts.google.com/specimen/Saira+Stencil"

  font "SairaStencil-Italic[wdth,wght].ttf"
  font "SairaStencil[wdth,wght].ttf"

  zap :not_required
end
