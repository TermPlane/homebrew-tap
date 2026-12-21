# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.58.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.58.0/term-0.58.0-darwin-aarch64.tar.gz"
    sha256 "e3e9d0cdd84205fde90839f56bd70075c8bede626fad274b73c30fc8d5cc0ffc"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.58.0/term-0.58.0-darwin-x86_64.tar.gz"
    sha256 "27d56f176ff37b7d1dc369032e7fc2690554a42d2f222ffb50b23867c1bea524"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.58.0/term-0.58.0-linux-aarch64.tar.gz"
    sha256 "40d6185f59e42400b931064551204a7f0c8aac91184d7a8f01620d298e938706"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.58.0/term-0.58.0-linux-x86_64.tar.gz"
    sha256 "d4d3865cb3bba944e5ce77d3114de0429abe4aad37e7987153085fcd7d04154f"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
