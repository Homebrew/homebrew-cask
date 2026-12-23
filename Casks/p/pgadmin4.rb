cask "pgadmin4" do
  arch arm: "arm64", intel: "x64"

  version "9.20"
  sha256 arm:   "746d4a3b216769baf435b83b8bdc7986a22aa61a7c014aceecd8194f07aef1aa",
         intel: "5ad1bbfa180b7217c679d13991fb0747504cc79d5439d4136f4c2bd20a78917e"

  url "https://ftp.postgresql.org/pub/pgadmin/pgadmin4/v#{version}/macos/pgadmin4-#{version}-#{arch}.dmg"
  name "pgAdmin4"
  desc "Administration and development platform for PostgreSQL"
  homepage "https://www.pgadmin.org/"

  livecheck do
    url "https://www.pgadmin.org/download/pgadmin-4-macos/"
    regex(%r{href=.*?/pgadmin4/v?(\d+(?:\.\d+)+)/macos/?["' >]}i)
  end

  depends_on :macos

  app "pgAdmin 4.app"

  uninstall quit: "org.pgadmin.pgadmin4"

  zap trash: [
    "~/.pgadmin",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.pgadmin.pgadmin4.sfl*",
    "~/Library/Application Support/pgAdmin 4",
    "~/Library/Caches/pgAdmin 4",
    "~/Library/Preferences/org.pgadmin.pgadmin4.plist",
    "~/Library/Saved Application State/org.pgadmin.pgAdmin4.savedState",
  ]
end
