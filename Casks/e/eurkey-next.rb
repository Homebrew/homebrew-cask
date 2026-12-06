cask "eurkey-next" do
  version "2026.12.03"
  sha256 "1175dcf8dd499920de8e1e11970d361e10ef3e5919841bc4b625231f768eaf1e"

  url "https://github.com/felixfoertsch/EurKEY-Next/releases/download/#{version}/EurKEY-Next-#{version}.dmg"
  name "EurKEY Next keyboard layout"
  desc "Keyboard layout for Europeans, coders, and translators"
  homepage "https://eurkey-macos.eu/"

  depends_on :macos

  keyboard_layout "EurKEY-Next.bundle"

  zap :not_required

  caveats do
    reboot
  end
end
