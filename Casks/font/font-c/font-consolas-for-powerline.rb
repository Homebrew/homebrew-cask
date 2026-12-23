cask "font-consolas-for-powerline" do
  version :latest
  sha256 :no_check

  url "https://github.com/eugeii/consolas-powerline-vim/archive/refs/heads/master.tar.gz"
  name "Consolas for Powerline"
  desc "Consolas with Powerline status line symbols"
  homepage "https://github.com/eugeii/consolas-powerline-vim"

  font "consolas-powerline-vim-master/CONSOLA-Powerline.ttf"
  font "consolas-powerline-vim-master/CONSOLAB-Powerline.ttf"
  font "consolas-powerline-vim-master/CONSOLAI-Powerline.ttf"
  font "consolas-powerline-vim-master/CONSOLAZ-Powerline.ttf"

  zap :not_required
end
