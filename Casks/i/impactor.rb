cask "impactor" do
  version "2.7.3"
  sha256 "d87b4051ef12fe3c79a5c21fc117502b7d99d6fef785f9934cd689c60d971557"

  url "https://github.com/khcrysalis/Impactor/releases/download/v#{version}/Impactor-macos-universal.dmg"
  name "Impactor"
  desc "Sideloading application for iOS/tvOS"
  homepage "https://github.com/khcrysalis/Impactor/"

  deprecate! date: "2026-12-07", because: :discontinued

  depends_on :macos

  app "Impactor.app"

  zap trash: "~/.config/PlumeImpactor"
end
