cask "trilium-notes" do
  arch arm: "arm64", intel: "x64"

  version "0.108.0"
  sha256 arm:   "407bdd38589d5c1815878f1ff8e05c60fdfc7e4d8e3567dcc320b4578b7fe011",
         intel: "31ff5e1215049e169eca9eaaab22331cdb28813565ad42d29cf09085eea81c34"

  url "https://github.com/TriliumNext/Trilium/releases/download/v#{version}/TriliumNotes-v#{version}-macos-#{arch}.dmg"
  name "TriliumNext Notes"
  desc "Hierarchical note taking application"
  homepage "https://triliumnext.github.io/Docs/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Trilium Notes.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.electron.trilium-notes.sfl*",
    "~/Library/Application Support/trilium-data",
    "~/Library/Application Support/TriliumNext Notes",
    "~/Library/Preferences/com.electron.trilium-notes.plist",
    "~/Library/Preferences/com.electron.triliumnext-notes.plist",
    "~/Library/Saved Application State/com.electron.triliumnext-notes.savedState",
  ]
end
