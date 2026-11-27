class SentryCliAT382 < Formula
  desc "Command-line utility to interact with Sentry"
  homepage "https://docs.sentry.io/cli/"
  url "https://github.com/getsentry/sentry-cli/releases/download/3.8.2/sentry-cli-Darwin-universal"
  sha256 "2d1b118fa46960ba5e8e0cca9a6e197366905776a0ddc5a89c7d05a3908b77db"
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
