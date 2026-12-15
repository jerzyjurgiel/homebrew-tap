cask "zeronit" do
  version "1.1.0"
  sha256 "a95605721225e111c72c90ce1e5add53bec1077b4cdd114822bf677d2ddde655"

  url "https://github.com/jerzyjurgiel/zeronit/releases/download/v#{version}/ZeroNit-#{version}.dmg"
  name "ZeroNit"
  desc "Menu bar app that prevents OLED burn-in on external monitors"
  homepage "https://github.com/jerzyjurgiel/zeronit"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "ZeroNit.app"

  zap trash: [
    "~/Library/Application Support/ZeroNit",
  ]
end
