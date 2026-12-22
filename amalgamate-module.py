# Copyright 2026, Wissem Chiha.
#
# SPDX-License-Identifier: MIT
#
# Distributed under the MIT Software License.
# (See accompanying file LICENSE.txt or copy at
# https://opensource.org/license/MIT)
#
# Original Author:
# 2026 Wissem Chiha <chihawissem08@gmail.com>

def main():
    if len(sys.argv) not in (2, 3):
        sys.exit(__doc__)
    name = Path(sys.argv[1]).stem
    output = Path(sys.argv[2] if len(sys.argv) == 3 else f"dist/{name}.cmake")
    deps = json.loads(DEPS_FILE.read_text(encoding="utf-8"))

  
if __name__ == "__main__":
    main()