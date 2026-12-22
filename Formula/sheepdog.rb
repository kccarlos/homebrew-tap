# Homebrew formula template for kccarlos/homebrew-tap (Formula/sheepdog.rb).
# Rendered by packaging/homebrew/render.sh from the release's checksums.txt
# after the darwin tarball has been signed and notarized (the homebrew job
# in .github/workflows/release.yml). The placeholders are v0.1.41 and the
# sha256 sums; render.sh drops the Linux on_arm block for a release without
# a linux_arm64 tarball; Homebrew reads the version from the URL (an explicit
# `version` fails `brew audit --strict` as redundant).
class Sheepdog < Formula
  desc "Manage your coding agents by voice, away from the screen (herdr supervisor)"
  homepage "https://github.com/kccarlos/herdr-sheepdog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.1.41/sheepdog_v0.1.41_darwin_arm64.tar.gz"
      sha256 "5faa53ce47ffa9e6e5c63fd947b78983024981406b8a5b6d4f43e9604b7bb30e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.1.41/sheepdog_v0.1.41_linux_amd64.tar.gz"
      sha256 "0d4a9b7f01e6f3cba41364bef456ffd553ada0819f5b0001af18c52a3984db22"
    end
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.1.41/sheepdog_v0.1.41_linux_arm64.tar.gz"
      sha256 "1e0b28438016acfcc75e9fc91b5ed341da174106bbe26e558ef99a8d939275a3"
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
