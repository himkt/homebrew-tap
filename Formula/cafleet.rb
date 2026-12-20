class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.40.1.tar.gz"
  sha256 "94997983d976454d226bc59ce79d54f22ba0505cac8b64e2e0bff0ef60ea5dcf"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.40.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "4da4ff8e7c7f1170ce3cf5f7c77da916f50e6ffc3abe9950941c2dabb8fc1f00"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "955baa592a35819b64d18754d19808a7f5d9dd2d2d992a08f60e1ec62b77b405"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "d49b1b834dcae0b97c89e6575f83b69ef8fbef07b4fdf4d67c1a6c88ca033501"
  end

  # mise.toml pins the whole toolchain (node, pnpm, rust, zig), so it is the only build dep
  depends_on "mise" => :build

  def install
    ENV["MISE_DATA_DIR"] = buildpath/".mise/data"
    ENV["MISE_CACHE_DIR"] = buildpath/".mise/cache"
    ENV["MISE_STATE_DIR"] = buildpath/".mise/state"
    ENV["MISE_CONFIG_DIR"] = buildpath/".mise/config"
    ENV["MISE_YES"] = "1"
    system "mise", "trust", "--all"
    system "mise", "install"
    system "mise", "run", "//admin:install"
    system "mise", "run", "//cafleet:build"
    bin.install "cafleet/target/release/cafleet"
  end
end
