cask "olanzi-open" do
  version "0.1.2"
  sha256 "850680d8647e808df1c6a842fd80e4f947981e27333ec0a9cac4e3fae89ad12d"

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
