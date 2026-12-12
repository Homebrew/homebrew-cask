cask "apache-couchdb" do
  arch arm: "arm64", intel: "x86_64"

  sha256 arm:   "fcb9aae677c3754f48aa9b1cab0f5a8e7e5df9550a000d666c9c09a2d59f1efb",
         intel: "46120009291e6cee4bfdcf147297d9d18e1cba6d38d1f60b949d000637f477a4"

  on_arm do
    version "3.5.4-1"
  end
  on_intel do
    version "3.5.3"
  end

  url "https://couchdbneighbourhoodie.fra1.digitaloceanspaces.com/downloads/#{version}/mac/#{arch}/Apache-CouchDB.zip"
  name "Apache CouchDB"
  desc "Multi-master syncing database"
  homepage "https://couchdb.apache.org/"

  livecheck do
    url "https://neighbourhood.ie/download-apache-couchdb-mac/"
    regex(%r{href=.*?/(\d+(?:[.-]\d+)*)/mac/#{arch}/Apache-CouchDB\.zip}i)
  end

  # see https://neighbourhood.ie/download-apache-couchdb-mac/
  depends_on :macos

  app "Apache CouchDB.app"

  uninstall quit: "org.apache.couchdb"

  zap trash: [
    "~/Library/Application Support/CouchDB",
    "~/Library/Caches/org.apache.couchdb",
    "~/Library/Logs/couchdb.log",
    "~/Library/Logs/couchdb.log.old",
    "~/Library/Preferences/org.apache.couchdb.plist",
  ]
end
