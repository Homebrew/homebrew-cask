cask "font-stardos-stencil" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/stardosstencil"
  name "Stardos Stencil"
  desc "Stencil typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Stardos+Stencil"

  font "StardosStencil-Bold.ttf"
  font "StardosStencil-Regular.ttf"

  zap :not_required
end
