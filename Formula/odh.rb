class Odh < Formula
  desc "Agent-friendly CLI for public Open Data Hub APIs"
  homepage "https://github.com/galjos/odh-cli"
  url "https://github.com/galjos/odh-cli/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "361c86eddcc8897a182f7330a9db4ca737c5029d4fea00007936465b260ec30d"
  license "MPL-2.0"
  head "https://github.com/galjos/odh-cli.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/galjos/odh-cli/internal/version.Version=#{version}
      -X github.com/galjos/odh-cli/internal/version.Commit=086ae23582fb
      -X github.com/galjos/odh-cli/internal/version.Date=2026-11-28T17:32:27Z
    ]

    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/odh"
    generate_completions_from_executable(bin/"odh", "completion")
  end

  test do
    # Derived from the url, so a release that bumps one but not the other fails
    # here instead of shipping a binary that misreports its own version.
    assert_match "odh #{version}", shell_output("#{bin}/odh version --format text")
    assert_match "odh traffic today --area ueberetsch-unterland", shell_output("#{bin}/odh traffic today --help")
    assert_match "#compdef odh", shell_output("#{bin}/odh completion zsh")
    system bin/"odh", "doctor", "--network=false"
  end
end
