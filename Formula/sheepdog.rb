# Homebrew formula template for kccarlos/homebrew-tap (Formula/sheepdog.rb).
# Rendered by packaging/homebrew/render.sh from the release's checksums.txt
# after the darwin tarball has been signed and notarized (the homebrew job
# in .github/workflows/release.yml). The placeholders are v0.2.28 and the
# sha256 sums; render.sh drops the Linux on_arm block for a release without
# a linux_arm64 tarball; Homebrew reads the version from the URL (an explicit
# `version` fails `brew audit --strict` as redundant).
class Sheepdog < Formula
  desc "Manage your coding agents by voice, away from the screen (herdr supervisor)"
  homepage "https://github.com/kccarlos/herdr-sheepdog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.2.28/sheepdog_v0.2.28_darwin_arm64.tar.gz"
      sha256 "89f7a1cfa9d07a70e7c409fbad0948d7b3ecedb884f8bcd2d7b97f424e49128a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.2.28/sheepdog_v0.2.28_linux_amd64.tar.gz"
      sha256 "c9106c1a30733bff06e7d4753db4a990b257d926e1c4ed6aae9c2918abfd1187"
    end
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.2.28/sheepdog_v0.2.28_linux_arm64.tar.gz"
      sha256 "1a58d6c115b0e6bb4815b46e8c3c7b99658fbc6ff17442b55ac3ae6c4ea662fb"
    end
  end

  def install
    bin.install "sheepdog"
  end

  def caveats
    <<~EOS
      sheepdog supervises agents running in herdr (https://github.com/herdrdev/herdr).
      Next steps:
        sheepdog demo              # try it without herdr (needs GEMINI_API_KEY)
        sheepdog setup             # set up keys, checks and start at login
        sheepdog doctor            # check the setup
        sheepdog service install   # run it at login
      `sheepdog update` upgrades it and restarts the running daemon in one step.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sheepdog version")
  end
end
