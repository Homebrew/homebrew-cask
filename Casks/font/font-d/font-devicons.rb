cask "font-devicons" do
  version "2.5.0"
  sha256 "9c471c1c0e3be4de10ea2785e46b32b184ca28075dd1d483c0eccc22fd026a08"

  url "https://registry.npmjs.org/devicons/-/devicons-#{version}.tgz"
  name "Devicons"
  desc "Icon font for programming languages, tools and technology logos"
  homepage "https://devicons.io/"

  font "package/dist/devicons.ttf"

  zap :not_required
end
