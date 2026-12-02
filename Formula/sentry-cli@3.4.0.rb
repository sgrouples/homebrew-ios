class SentryCliAT340 < Formula
  desc "Command-line utility to interact with Sentry"
  homepage "https://docs.sentry.io/cli/"
  url "https://github.com/getsentry/sentry-cli/releases/download/3.4.0/sentry-cli-Darwin-universal"
  sha256 "2c36031e19157e33a29661b241c4abf2c59a0d4e60bfe059ab48f88d93c881e9"
  license "BSD-3-Clause"

  depends_on :macos

  link_overwrite "bin", "etc", "share"

  def install
    bin.install "sentry-cli-Darwin-universal" => "sentry-cli"
    chmod 0755, bin/"sentry-cli"
    generate_completions_from_executable(bin/"sentry-cli", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sentry-cli --version")
  end
end
