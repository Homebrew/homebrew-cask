cask "font-inconsolata-nerd-font" do
  version "3.5.1"
  sha256 "be1903b0016d398e3dc5b25814438b8d0fa44ca9e0ac5d9775130f406345d586"

  url "https://github.com/ryanoasis/nerd-fonts/releases/download/v#{version}/Inconsolata.tar.xz"
  name "Inconsolata Nerd Font (Inconsolata)"
  desc "Inconsolata patched with Nerd Fonts developer icons"
  homepage "https://github.com/ryanoasis/nerd-fonts"

  livecheck do
    url :url
    strategy :github_latest
  end

  no_autobump! because: :bumped_by_upstream

  font "InconsolataNerdFont-Bold.ttf"
  font "InconsolataNerdFont-Regular.ttf"
  font "InconsolataNerdFontMono-Bold.ttf"
  font "InconsolataNerdFontMono-Regular.ttf"
  font "InconsolataNerdFontPropo-Bold.ttf"
  font "InconsolataNerdFontPropo-Regular.ttf"

  zap :not_required
end
