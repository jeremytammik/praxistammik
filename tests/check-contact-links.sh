#!/bin/sh
set -eu

site=${1:?Usage: sh tests/check-contact-links.sh SITE_DIRECTORY}

if ! grep -Eq 'href="?kontakt\.html"?>Kontakt (&|&amp;) Anfrage' "$site/adhs-diagnostik.html"; then
  echo "ADHS contact link does not lead to the contact page" >&2
  exit 1
fi

if ! grep -Eq 'href="?kontakt\.html"?>Kontakt (&|&amp;) Sprechzeit' "$site/gruppenpsychotherapie.html"; then
  echo "Group therapy contact link does not lead to the contact page" >&2
  exit 1
fi

if ! grep -Eq '<strong>Telefon:</strong>[[:space:]]*<a href="?tel:(\+|&#43;)492289085705"?>0228 9085705' "$site/kontakt.html"; then
  echo "Contact page phone link is not callable" >&2
  exit 1
fi

if grep -q '#ZgotmplZ' "$site"/*.html; then
  echo "A generated page contains a rejected link" >&2
  exit 1
fi
