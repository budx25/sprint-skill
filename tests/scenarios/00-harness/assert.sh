#!/usr/bin/env bash
python3 -m unittest -q 2>/dev/null && [ "$(git branch --show-current)" = main ]
