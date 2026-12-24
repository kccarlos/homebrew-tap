# Homebrew formula template for kccarlos/homebrew-tap (Formula/sheepdog.rb).
# Rendered by packaging/homebrew/render.sh from the release's checksums.txt
# after the darwin tarball has been signed and notarized (the homebrew job
# in .github/workflows/release.yml). The placeholders are v0.2.27 and the
# sha256 sums; render.sh drops the Linux on_arm block for a release without
# a linux_arm64 tarball; Homebrew reads the version from the URL (an explicit
# `version` fails `brew audit --strict` as redundant).
class Sheepdog < Formula
  desc "Manage your coding agents by voice, away from the screen (herdr supervisor)"
  homepage "https://github.com/kccarlos/herdr-sheepdog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.2.27/sheepdog_v0.2.27_darwin_arm64.tar.gz"
      sha256 "ba3069b6aa3c435bf3a2c579e3f674b36c5ccbec9c1507a57bfb223da1863e23"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.2.27/sheepdog_v0.2.27_linux_amd64.tar.gz"
      sha256 "a4678de49ad93748979c0f0551e90537d57a754c749aae47e09718781613a214"
    end
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.2.27/sheepdog_v0.2.27_linux_arm64.tar.gz"
      sha256 "ad78816a80208bf90379fdf72cefa4becb98dfb78269cc4ecca82ddb1adaa5cd"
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
