cask "font-powerline-symbols" do
  version :latest
  sha256 :no_check

  url "https://github.com/powerline/powerline/raw/master/font/PowerlineSymbols.otf"
  name "Powerline Symbols"
  desc "Font of status line separators and symbols for Powerline"
  homepage "https://github.com/powerline/powerline"

  font "PowerlineSymbols.otf"

  zap :not_required
end
