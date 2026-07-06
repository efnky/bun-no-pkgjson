# bun-no-pkgjson

Bölüm 1 — Tespit senaryoları. **Dockerfile YOK.**

Nadir senaryo: kökte **`bun.lockb` VAR ama `package.json` YOK**. package.json olmadığından
komuta tespit sırası Node'a düşemez → **gerçekten `Language="Bun"`** tespit edilir. Ama "Bun"
buildpack scorer'da olmadığından → **Low/Unknown → Dockerfile öner**. Bun branch'inin çalıştığı
tek doğal senaryo — komuta ne yapıyor, doğrula.

- Dil/Framework: Bun (Bun.serve) — komuta gerçekten "Bun" tespit etmeli
- Bağımlılık: yok; lockfile: **bun.lockb (package.json YOK)**
- Mimari: Monolit · Build: Dockerfile yok (Low → Dockerfile önerisi beklenir) · Port: 3000
