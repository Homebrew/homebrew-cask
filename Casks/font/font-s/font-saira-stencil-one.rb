cask "font-saira-stencil-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sairastencilone/SairaStencilOne-Regular.ttf"
  name "Saira Stencil One"
  desc "Stencil display face from the Saira sans serif family"
  homepage "https://fonts.google.com/specimen/Saira+Stencil+One"

  font "SairaStencilOne-Regular.ttf"

  zap :not_required
end
