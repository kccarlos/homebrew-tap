cask "olanzi-open" do
  version "0.1.0"
  sha256 "511448ebd3cfd8d46205468242ea1060f1d1b11dc130640bc473dfc5cafae5c8"

  url "https://github.com/kccarlos/olanzi/releases/download/v#{version}/Olanzi-Open-#{version}-arm64.dmg"
  name "Olanzi Open"
  desc "Open-source driver and keymap editor for the Ulanzi Vibe Key (AU05)"
  homepage "https://github.com/kccarlos/olanzi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Olanzi Open.app"

  uninstall quit: "com.github.kccarlos.olanzi-open"

  zap trash: [
    "~/Library/Application Support/Olanzi",
    "~/Library/Preferences/com.github.kccarlos.olanzi-open.plist",
  ]
end
