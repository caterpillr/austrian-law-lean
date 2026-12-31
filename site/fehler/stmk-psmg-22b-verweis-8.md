---
titel: Stmk. Pflanzenschutzmittelgesetz: § 22b nennt für das elektronische Format den falschen Paragraphen
bestimmung: § 22b Abs 1 und 2 Steiermärkisches Pflanzenschutzmittelgesetz 2012, Übergang für Aufzeichnungen auf Papier
art: Verweis auf das falsche Ziel (Fehler im Landesgesetzblatt)
issue: keines
modul: AustrianLawLean/StmkPSMG/Aufzeichnungen.lean
kurz: § 22b verweist für das „vorgeschriebene elektronische Format“ auf § 8, das Format steht aber in § 3 Abs 8.
---

## Wortlaut

Geltende Fassung (`LST40036117`), Abs 1:

> „Aufzeichnungen über die Verwendung von Pflanzenschutzmitteln im Zeitraum 1. Jänner 2026 bis 31. Dezember 2026 müssen nicht in das vorgeschriebene elektronische Format nach § 8 umgewandelt werden.“

Abs 2 Satz 1 nennt ebenfalls „§ 8“.

## Fassungsgeschichte

* **LGBl. Steiermark Nr. 48/2026** ([authentisch](https://www.ris.bka.gv.at/Dokumente/LgblAuth/LGBLA_ST_20260609_48/LGBLA_ST_20260609_48.pdf)) führt § 22b ein. Schon das Gesetzblatt sagt an beiden Stellen „§ 8“.

## Was ungereimt ist

§ 8 (`LST40000815`) regelt „Sensibilisierung und Informationspflicht“ und schreibt kein Format vor. Das elektronische Format der Aufzeichnungen nennt § 3 Abs 8. Gemeint ist offenbar § 3 Abs 8.

## Aussage der Materialien

Nicht durchgesehen.

## Was das Modell tut

`StmkPSMG.Aufzeichnungen` liest § 22b als Regel zu den Aufzeichnungen nach § 3 Abs 8 und nennt den Befund im Kopf des Moduls.
