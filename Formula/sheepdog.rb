# Homebrew formula template for kccarlos/homebrew-tap (Formula/sheepdog.rb).
# Rendered by packaging/homebrew/render.sh from the release's checksums.txt
# after the darwin tarball has been signed and notarized (the homebrew job
# in .github/workflows/release.yml). The placeholders are v0.1.42 and the
# sha256 sums; render.sh drops the Linux on_arm block for a release without
# a linux_arm64 tarball; Homebrew reads the version from the URL (an explicit
# `version` fails `brew audit --strict` as redundant).
class Sheepdog < Formula
  desc "Manage your coding agents by voice, away from the screen (herdr supervisor)"
  homepage "https://github.com/kccarlos/herdr-sheepdog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.1.42/sheepdog_v0.1.42_darwin_arm64.tar.gz"
      sha256 "3e1269e8b889242c5612c11e11808bb1a36c718a31b670c2ce09126f6af40a3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.1.42/sheepdog_v0.1.42_linux_amd64.tar.gz"
      sha256 "fb61b6cbba52c7c20bfaea5b4cdb124e9fcbc749da6877edac2e6dabca6d14a2"
    end
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.1.42/sheepdog_v0.1.42_linux_arm64.tar.gz"
      sha256 "ad1aff3ce8b0964955c366d8b25333b0c02d9fe91e54d480cb791d327778f03c"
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
