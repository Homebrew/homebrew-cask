cask "font-cousine-nerd-font" do
  version "3.5.1"
  sha256 "4fdef49cf4f77b5ba96be58f6304239573b8f679bc64af4a4ea423d5d09c5c33"

  url "https://github.com/ryanoasis/nerd-fonts/releases/download/v#{version}/Cousine.tar.xz"
  name "Cousine Nerd Font (Cousine)"
  desc "Cousine patched with Nerd Fonts developer icons"
  homepage "https://github.com/ryanoasis/nerd-fonts"

  livecheck do
    url :url
    strategy :github_latest
  end

  no_autobump! because: :bumped_by_upstream

  font "CousineNerdFont-Bold.ttf"
  font "CousineNerdFont-BoldItalic.ttf"
  font "CousineNerdFont-Italic.ttf"
  font "CousineNerdFont-Regular.ttf"
  font "CousineNerdFontMono-Bold.ttf"
  font "CousineNerdFontMono-BoldItalic.ttf"
  font "CousineNerdFontMono-Italic.ttf"
  font "CousineNerdFontMono-Regular.ttf"
  font "CousineNerdFontPropo-Bold.ttf"
  font "CousineNerdFontPropo-BoldItalic.ttf"
  font "CousineNerdFontPropo-Italic.ttf"
  font "CousineNerdFontPropo-Regular.ttf"

  zap :not_required
end
