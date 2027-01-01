---
titel: BMSVG § 7 Abs 1 nennt die Dienstarten des Wehrgesetzes noch mit den Ziffern von vor 2014
bestimmung: § 7 Abs 1 Satz 2 und 3 Betriebliches Mitarbeiter- und Selbständigenvorsorgegesetz (BMSVG)
art: Verweis auf das falsche Ziel (Gliederung des Ziels später geändert, Verweis nicht nachgezogen)
issue: keines
modul: AustrianLawLean/BMSVG/BesondereBeitraege7.lean
kurz: § 19 Abs 1 des Wehrgesetzes wurde 2014 neu nummeriert. § 7 BMSVG verweist weiter auf Z 5, 6, 8 und 9; eine Z 9 gibt es nicht mehr.
---

## Wortlaut

§ 7 Abs 1 Satz 2 BMSVG (geltende Fassung, `NOR40268889`): „Dies gilt nicht für den zwölf Monate übersteigenden Teil eines Wehrdienstes als Zeitsoldat gemäß § 19 Abs. 1 Z 5 WG 2001, eines Auslandseinsatzpräsenzdienstes gemäß § 19 Abs. 1 Z 9 WG 2001 oder eines Ausbildungsdienstes.“

Satz 3 gibt „In den Fällen des § 19 Abs. 1 Z 6, 8 und 9 WG 2001“ nach zwölf Monaten einen Beitrag durch den Bund.

## Was ungereimt ist

| Dienst | § 19 Abs 1 WG bis 2013 (`NOR40065434`) | heute (`NOR40282377`) |
| --- | --- | --- |
| Zeitsoldat | Z 5 | Z 4 |
| Einsatzpräsenzdienst | Z 6 | Z 5 |
| Aufschubpräsenzdienst | Z 8 | Z 6 |
| Außerordentliche Übungen | Z 7 | Z 7 |
| Auslandseinsatzpräsenzdienst | Z 9 | Z 8 |

Mit den heutigen Ziffern gelesen stimmt § 7 mit sich selbst nicht überein: Der Zeitsoldat ist nicht mehr Z 5, und eine Z 9 gibt es nicht.

## Seit wann

Seit 1. Jänner 2014. [BGBl. I Nr. 181/2013](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2013_I_181/BGBLA_2013_I_181.html) hat § 19 WG geändert, § 7 Abs 1 BMSVG blieb bei den alten Ziffern.

## Folge

Beim Zeitsoldaten und beim Auslandseinsatz nennt § 7 den Dienst auch beim Namen, dort schadet die falsche Ziffer nicht. In Satz 3 stehen nur Ziffern. Nach der alten Zählung zahlt der Bund bei Einsatz-, Aufschub- und Auslandseinsatzpräsenzdienst.

Das Landarbeitsgesetz 2021 regelt dasselbe in § 87 Abs 2 (`NOR40268878`) mit Z 5, 7 und 8. Nach heutiger Zählung sind das Einsatzpräsenzdienst, außerordentliche Übungen und Auslandseinsatz. Der Aufschubpräsenzdienst (Z 6) fehlt dort. Der Vorgänger, § 39k Abs 1a des Landarbeitsgesetzes 1984 (`NOR40212568`), nannte noch Z 6, 8 und 9 wie das BMSVG; beim Übertragen wurde jede Ziffer um eins verringert. Das trifft beim Aufschubpräsenzdienst nicht zu. Ob das gewollt ist, ist nicht belegt; die Materialien wurden nicht gelesen.

## Was das Modell tut

`BMSVG.BesondereBeitraege7.wehrdienstSchuldner` fragt nach der Art des Dienstes und liest § 7 mit der alten Zählung. `LAG.Mitarbeitervorsorge.lag_wehrdienstSchuldner` folgt dem Wortlaut des § 87 LAG. Der Satz `lag_wehrdienst_aufschub` zeigt den Unterschied.
