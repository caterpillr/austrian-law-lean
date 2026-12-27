---
titel: Salzburger S.KBBG § 26 Abs 5 Z 4 verweist auf den falschen Satz
bestimmung: § 26 Abs 5 Z 4 Salzburger Kinderbildungs- und -betreuungsgesetz 2019
art: Verweis auf das falsche Ziel (Gliederung geändert, Verweis angepasst, aber auf den falschen Satz)
issue: keines
modul: AustrianLawLean/SbgKBBG/Gruppen.lean
kurz: Für jüngere Kinder in den Ferien verweist § 26 Abs 5 Z 4 auf den letzten Satz des § 19c Abs 6. Dort geht es aber um Volksschulkinder. Zugleich verlangt er einen anderen Betreuungsschlüssel als § 19c Abs 6 Z 1.
---

## Wortlaut

§ 26 Abs 5 Z 4 (`LSB40030214`):

> „werden in Kindergartengruppen während der schulfreien Tage (§ 2 Abs 4 SchulzeitG 2018) oder in den Hauptferien (§ 2 Abs 2 und 3 SchulzeitG 2018) jüngere Kinder gemäß § 19c Abs 6 letzter Satz betreut, ist der Betreuungsschlüssel gemäß Abs 2 anzuwenden“

§ 19c Abs 6 (`LSB40030205`), Z 1: „Abweichend von Abs 2 können auch jüngere und mehr als zwei Kinder unter drei Jahren betreut werden, wenn“ a) „nicht mehr als 16 Kinder gleichzeitig anwesend sind, und“ b) „der Personalschlüssel gemäß § 26 Abs 4 eingehalten wird.“

Z 2: „Es können mehr als sieben volksschulpflichtige Kinder betreut werden, wenn das Organisationskonzept die Aufnahme von Volksschulkindern während des Kinderbetreuungsjahres vorsieht.“

## Was ungereimt ist

Der „letzte Satz“ des § 19c Abs 6 ist die Z 2 über Volksschulkinder. Jüngere Kinder kommen nur in der Z 1 vor. Außerdem verlangt die Z 1 den Schlüssel des § 26 Abs 4, § 26 Abs 5 Z 4 den des Abs 2.

## Fassungsgeschichte

* **Fassung bis 2025:** § 26 Abs 5 verwies auf „§ 19 Abs 7 letzter Satz“. Dort stand die Ferienregel für jüngere Kinder (`LSB40026781`).
* **LGBl. Salzburg Nr. 130/2025** ([authentisch](https://www.ris.bka.gv.at/Dokumente/LgblAuth/LGBLA_SA_20251223_130/LGBLA_SA_20251223_130.html)): Die Regel wandert in § 19c Abs 6 Z 1. Der Verweis nennt nun § 19c Abs 6, aber weiterhin den „letzten Satz“.

## Rechtsprechung

Abfrage am 27. Dezember 2026 (Norm ‚S.KBBG‘): keine Entscheidung.

## Aussage der Materialien

Nicht durchgesehen.

## Was das Modell tut

`SbgKBBG.Gruppen.mindestalterKindergarten` verlangt für jüngere Kinder in den Ferien den Schlüssel des § 26 Abs 4. Ist auch der des Abs 2 eingehalten, ist die Antwort ja, sonst offen.
