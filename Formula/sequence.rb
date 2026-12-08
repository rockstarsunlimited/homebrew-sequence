# typed: strict
# frozen_string_literal: true

# Vendor-tap formula for the signed Sequence command-line release.
class Sequence < Formula
  desc "Command-line interface for Sequence media workflows"
  homepage "https://sequencetool.com/docs/cli"
  url "https://github.com/rockstarsunlimited/sequencetool/releases/download/cli-v1.4.1/sq-macos-arm64.zip"
  version "1.4.1"
  sha256 "676fb11eba2fd60f9b42f171b77e9e42b6c63a9fdc8869f9b7841fce5dd2654e"
  license "LicenseRef-Sequence-Proprietary"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "sq"
    libexec.install "libexec/ffmpeg"
    libexec.install "libexec/ffprobe"
    pkgshare.install "share/sequence/licenses"
  end

  def caveats
    <<~EOS
      Run `sq changelog` to see what's new.
    EOS
  end

  test do
    assert_match "sq 1.4.1", shell_output("#{bin}/sq --version")
    assert_match "project.list", shell_output("#{bin}/sq actions list")
  end
end
