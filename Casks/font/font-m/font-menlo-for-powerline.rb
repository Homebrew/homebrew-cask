cask "font-menlo-for-powerline" do
  version :latest
  sha256 :no_check

  url "https://github.com/abertsch/Menlo-for-Powerline/archive/refs/heads/master.tar.gz"
  name "Menlo for Powerline"
  desc "Menlo with Powerline status line symbols"
  homepage "https://github.com/abertsch/Menlo-for-Powerline"

  font "Menlo-for-Powerline-master/Menlo Bold Italic for Powerline.ttf"
  font "Menlo-for-Powerline-master/Menlo Bold for Powerline.ttf"
  font "Menlo-for-Powerline-master/Menlo Italic for Powerline.ttf"
  font "Menlo-for-Powerline-master/Menlo for Powerline.ttf"

  zap :not_required
end
