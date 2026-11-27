# typed: strict
# frozen_string_literal: true

# Vendor-tap formula for the signed Sequence command-line release.
class Sequence < Formula
  desc "Command-line interface for Sequence media workflows"
  homepage "https://sequencetool.com/docs/cli"
  url "https://github.com/rockstarsunlimited/sequencetool/releases/download/cli-v1.3.0/sq-macos-arm64.zip"
  version "1.3.0"
  sha256 "c7de232a42ea19291f16524c4ff69bdc3f78ea5b143e4f21cbe21f513c5c3730"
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
    assert_match "sq 1.3.0", shell_output("#{bin}/sq --version")
    assert_match "project.list", shell_output("#{bin}/sq actions list")
  end
end
