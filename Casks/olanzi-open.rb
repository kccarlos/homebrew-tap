cask "olanzi-open" do
  version "0.1.3"
  sha256 "0bba1071d8a94432ca2562d94e429a9f247155024a19228543490d953b5a04cc"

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
    "~/Library/Logs/Olanzi Open",
    "~/Library/Preferences/com.github.kccarlos.olanzi-open.plist",
  ]
end
