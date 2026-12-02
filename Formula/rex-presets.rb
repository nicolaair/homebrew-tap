class RexPresets < Formula
  desc "Reusable Lua presets for the Rex terminal multiplexer"
  homepage "https://github.com/nicolaair/rex-presets"
  url "https://github.com/nicolaair/rex-presets/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f6b9b9a921531ad4b9b1ea3af94ec9b6c12c29b60ee1ca0a3da57b57db5cac0e"
  license "MIT"

  def install
    pkgshare.install "rex_presets"
    bin.install "bin/rex-presets-tracker"
  end

  service do
    run [opt_bin/"rex-presets-tracker"]
    keep_alive true
    log_path var/"log/rex-presets-tracker.log"
    error_log_path var/"log/rex-presets-tracker.log"
  end

  def caveats
    text = <<~EOS
      package.path = "#{opt_pkgshare}/?.lua;" .. package.path
      require("rex_presets.tab_after_current").setup()

      For unseen-first `alt+cmd+.`, run: brew services start rex-presets
      Run the tracker on the same machine and as the same user as the Rex server
    EOS
    if OS.linux?
      text += <<~EOS

        On Linux the service is a systemd user unit; to keep it running while you are logged out, run: loginctl enable-linger $USER
      EOS
    end
    text
  end

  test do
    assert_path_exists pkgshare/"rex_presets/lib/client.lua"
    assert_path_exists pkgshare/"rex_presets/scripts/attention_tracker.lua"
    assert_predicate bin/"rex-presets-tracker", :executable?
  end
end
