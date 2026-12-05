cask "font-hanamin" do
  version "20170904"
  sha256 "571cd4a09ae7da0c642d640fc2442c050aa450ebb0587a95cdd097d41a9c9572"

  url "https://glyphwiki.org/hanazono/hanazono-#{version}.zip",
      user_agent: :browser
  name "HanaMin"
  desc "Mincho typeface with extensive coverage of Han ideographs"
  homepage "https://glyphwiki.org/hanazono/"

  livecheck do
    url :homepage, user_agent: :browser
    regex(/href=.*hanazono[._-]v?(\d+(?:\.\d+)*)\.zip"/i)
  end

  font "HanaMinA.ttf"
  font "HanaMinB.ttf"

  zap :not_required
end
