# typed: strict
# frozen_string_literal: true

# Vendor-tap formula for the signed Sequence command-line release.
class Sequence < Formula
  desc "Command-line interface for Sequence media workflows"
  homepage "https://sequencetool.com/docs/cli"
  url "https://github.com/rockstarsunlimited/sequencetool/releases/download/cli-v1.4.2/sq-macos-arm64.zip"
  version "1.4.2"
  sha256 "dce94d493e1b9cad4abfae36a6da4bf703a02f0b329e91ee9bde217cfd3c19ef"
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
    assert_match "sq 1.4.2", shell_output("#{bin}/sq --version")
    assert_match "project.list", shell_output("#{bin}/sq actions list")
  end
end
