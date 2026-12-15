cask "minizincide" do
  arch arm: "aarch64", intel: "x86_64"

  version "2.11.1"
  sha256 arm:   "ad0c3344fd02ee20f3ecb840b94f7af128376186e63c79abd0d0091fdd5ff44e",
         intel: "a02cbae8e448c2f2e0e0b0c3c1c49a3e75e02a6eabd8a316caf9dcc483952c2e"

  url "https://github.com/MiniZinc/MiniZincIDE/releases/download/#{version}/MiniZincIDE-#{version}-#{arch}-apple-darwin.dmg"
  name "MiniZincIDE"
  desc "Open-source constraint modelling language and IDE"
  homepage "https://www.minizinc.org/index.html"

  depends_on macos: :ventura

  app "MiniZincIDE.app"
  binary "#{appdir}/MiniZincIDE.app/Contents/Resources/minizinc"
  binary "#{appdir}/MiniZincIDE.app/Contents/Resources/mzn2doc"

  uninstall quit: "org.minizinc.MiniZincIDE"

  zap trash: [
    "~/Library/Preferences/org.minizinc.MiniZinc IDE (bundled).plist",
    "~/Library/Saved Application State/org.minizinc.MiniZincIDE.savedState",
  ]
end
