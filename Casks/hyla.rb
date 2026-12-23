cask "hyla" do
  version "3.53.0"
  sha256 arm:   "b1a12b469b71ae00b835e9a50c9086c5251eec9dfe770d51ba0440e7f989ef9a",
         intel: "163e5a972a3324fe052027e206c5f97bcaa515999a10b8427f1b5057e6b55f91"

  on_arm do
    url "https://github.com/smallnest/hyla/releases/download/v#{version}/hyla-#{version}-arm64.dmg"
  end

  on_intel do
    url "https://github.com/smallnest/hyla/releases/download/v#{version}/hyla-#{version}-amd64.dmg"
  end

  name "Hyla"
  desc "Terminal for coding agents"
  homepage "https://github.com/smallnest/hyla"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Hyla.app"

  zap trash: [
    "~/.config/hyla",
    "~/Library/Application Support/hyla",
  ]
end
