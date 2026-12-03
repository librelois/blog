#!/usr/bin/env bash
set -euo pipefail

target="${1:-1111}"
output="${2:-static/files/resume.pdf}"

if [[ "${target}" =~ ^[0-9]+$ ]]; then
  resume_url="http://127.0.0.1:${target}/resume/"
else
  resume_url="${target}"
fi

if [[ "${output}" = /* ]]; then
  output_path="${output}"
else
  output_path="${PWD}/${output}"
fi

mkdir -p "$(dirname "${output_path}")"

if [[ -n "${CHROME_BIN:-}" ]]; then
  chrome="${CHROME_BIN}"
else
  chrome=""
  for candidate in \
    "google-chrome" \
    "google-chrome-stable" \
    "chromium" \
    "chromium-browser" \
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
  do
    if command -v "${candidate}" >/dev/null 2>&1 || [[ -x "${candidate}" ]]; then
      chrome="${candidate}"
      break
    fi
  done
fi

if [[ -z "${chrome}" ]]; then
  echo "Could not find Chrome/Chromium. Set CHROME_BIN to the browser executable." >&2
  exit 1
fi

if ! curl --fail --silent --show-error "${resume_url}" >/dev/null; then
  echo "Resume page is not reachable at ${resume_url}. Start 'zola serve' first." >&2
  exit 1
fi

chrome_stderr="$(mktemp)"
trap 'rm -f "${chrome_stderr}"' EXIT

"${chrome}" \
  --headless \
  --disable-gpu \
  --disable-dev-shm-usage \
  --no-sandbox \
  --no-pdf-header-footer \
  --print-to-pdf="${output_path}" \
  "${resume_url}" \
  2>"${chrome_stderr}" || {
    cat "${chrome_stderr}" >&2
    exit 1
  }

grep -vE 'process_mac\.cc:[0-9]+\] task_policy_set TASK_(CATEGORY|SUPPRESSION)_POLICY: \(os/kern\) invalid argument \(4\)' "${chrome_stderr}" >&2 || true

if [[ ! -s "${output_path}" ]]; then
  echo "Failed to generate non-empty PDF at ${output_path}." >&2
  exit 1
fi
