# Homebrew formula template for kccarlos/homebrew-tap (Formula/sheepdog.rb).
# Rendered by packaging/homebrew/render.sh from the release's checksums.txt
# after the darwin tarball has been signed and notarized (the homebrew job
# in .github/workflows/release.yml). The placeholders are v0.1.40 and the
# sha256 sums; render.sh drops the Linux on_arm block for a release without
# a linux_arm64 tarball; Homebrew reads the version from the URL (an explicit
# `version` fails `brew audit --strict` as redundant).
class Sheepdog < Formula
  desc "Manage your coding agents by voice, away from the screen (herdr supervisor)"
  homepage "https://github.com/kccarlos/herdr-sheepdog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.1.40/sheepdog_v0.1.40_darwin_arm64.tar.gz"
      sha256 "481b28fd6231a59407620bbe005734d9f4200af5dba97aa45e39954c4d09468a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.1.40/sheepdog_v0.1.40_linux_amd64.tar.gz"
      sha256 "97bcbdd60024fcd6df12a4f570c2fb39b6ea31045ed0f6da26c2f94df25a2580"
    end
    on_arm do
      url "https://github.com/kccarlos/herdr-sheepdog/releases/download/v0.1.40/sheepdog_v0.1.40_linux_arm64.tar.gz"
      sha256 "ed8882b8b4539a70b7f15074d4661bef2e0cf2d294e839a41d349751ffe06e1f"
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
