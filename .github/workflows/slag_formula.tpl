class Slag < Formula
  desc "Command-line clipboard utility with OSC52 support"
  homepage "https://github.com/Akinus21/slag"
  version "{{VERSION}}"
  url "{{URL}}"
  sha256 "{{SHA256}}"
  license "MIT"

  def install
    bin.install "slag"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slag --version")
  end
end
