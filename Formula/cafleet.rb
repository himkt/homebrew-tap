class Cafleet < Formula
  desc "Coding agent orchestrator for multi-agents collaboration across coding agent providers"
  homepage "https://github.com/himkt/cafleet"
  url "https://github.com/himkt/cafleet/archive/refs/tags/0.37.0.tar.gz"
  sha256 "fb98c4612e2e4c40aeed5e85fa0072852b59f901989c9c9678dfbb42e650a174"
  license "MIT"

  bottle do
    root_url "https://github.com/himkt/cafleet/releases/download/0.37.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "8b24b6ccc832d2264fc713f38059b71ab47342e709f608368784d7eede482a17"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e507bf70bfcf465e120172347e62de9aac79b0172a454e412242fd6539b84397"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "649e208a966cc851689e02b1b00a6a747104d471949f8032f6ee4918635eb3eb"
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
