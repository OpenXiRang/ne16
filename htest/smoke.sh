#!/usr/bin/env bash
set -euo pipefail
out="${1:-/tmp/ne16_smoke}"
mkdir -p "$out"
root="$(cd "$(dirname "$0")/.." && pwd)"

YOSYS_BIN=""
for cand in "${YOSYS:-}" "$HOME/tools/oss-cad-suite/bin/yosys" "$(command -v yosys 2>/dev/null || true)"; do
  if [ -n "$cand" ] && [ -x "$cand" ] && "$cand" -m slang -p "help read_slang" >/dev/null 2>&1; then
    YOSYS_BIN="$cand"
    break
  fi
done
if [ -z "$YOSYS_BIN" ]; then
  mkdir -p "$HOME/tools"
  if [ ! -x "$HOME/tools/oss-cad-suite/bin/yosys" ]; then
    curl -fsSL -o /tmp/oss-cad-suite.tgz "https://github.com/YosysHQ/oss-cad-suite-build/releases/download/2026-12-08/oss-cad-suite-linux-x64-20261208.tgz"
    tar -xzf /tmp/oss-cad-suite.tgz -C "$HOME/tools"
    rm -f /tmp/oss-cad-suite.tgz
  fi
  YOSYS_BIN="$HOME/tools/oss-cad-suite/bin/yosys"
fi

mapfile -t sargs < <(python3 - "$root" <<'PY'
import pathlib, sys, yaml
ne = pathlib.Path(sys.argv[1])
d = yaml.safe_load((ne / "ip.yaml").read_text())
em = d["emit"][0]
for inc in (em.get("includes") or []):
    print(f"-I{ne / inc}")
seen = set()
for r in (em.get("rtl") or []):
    if isinstance(r, str) and "pad_functional" not in r and r not in seen:
        seen.add(r)
        print(str(ne / r))
PY
)

"$YOSYS_BIN" -m slang -q -p "read_slang --top ne16_top_wrap -DSYNTHESIS ${sargs[*]}; proc; bwmuxmap; bmuxmap; demuxmap; opt_clean; write_verilog -noattr $out/ne16_ys.v"
verilator --binary --timing -j 0 \
  -Wno-lint -Wno-UNOPTFLAT -Wno-BLKANDNBLK -Wno-BLKSEQ -Wno-fatal \
  --Mdir "$out/obj" -o "$out/sim" --top-module tb_smoke \
  "$out/ne16_ys.v" "$root/htest/tb_smoke.sv"
"$out/sim" | tee "$out/sim.log"
grep -q "^NE16_SMOKE_PASS " "$out/sim.log"
