# Bericht: Übergangsrecht der EO (§§ 502 und 506) in den Paketen 1 bis 23, 22. 12. 2026

Branch `eo-uebergangsrecht`, abgezweigt von `eo-paket-23` (`b6fb5540`, PR #1241). Anlass: Keines der Module aus Paket 1 bis 22 sagte, für welche Verfahren das geltende Recht gilt.

## Neuer Baustein `EO.Uebergang502`

§ 502 (`NOR40237142`) und § 506 (`NOR40279797`) mit vollem Zitat, Schlüsseln und Stand.

* `Anknuepfung502`, `anwendbar502`: je Absatz der Tag, auf den es ankommt (Abs 1, 5 bis 9). `nach502` ergibt vor dem Stichtag ‚nicht geregelt‘ (altes Recht, nicht gerechnet).
* `verfuegung502`: Abs 7 für einstweilige Verfügungen. Ohne Antrag (von Amts wegen) fehlt der Anknüpfungspunkt; es bleibt beim geltenden Recht (Annahme).
* Ausnahmen für ältere Verfahren: `verbindung502` (Abs 2, 4 Satz 2), `drittschuldner502` (Abs 3), `ueberweisung502` (Abs 4 Satz 1), `uebernahme502` (Abs 6 Satz 2).
* `anwendbar506`, `nach506`: § 74b nur für Exekutionsanträge nach dem 30. September 2026.
* Grenztage 30. Juni und 1. Juli 2021 je Absatz, 30. September und 1. Oktober 2026 (`stichtag502_je_absatz`, `anwendbar506_beispiele`).

Der Stichtag aus `Rechtshandlung438` ist dorthin gezogen; dort bleibt nur `uebergang438` (welcher Tag bei Unterlassungen zählt).

**Paket 25** (nicht 26) der Paketliste enthält §§ 502 und 506. Beide sind hier erledigt und dort wegzulassen. Offen bleibt dort nur, was hier als nicht modelliert steht: § 506 Z 2 (§ 474, gehört zu Paket 24) und die Aufhebung des Hofdekrets in § 502 Abs 7.

## Geänderte Ergebnisse

| Modul | Funktionen | neue Eingabe |
|---|---|---|
| `Kosten74` | `pauschal74b` | Tag der Absendung und des Einlangens |
| `Versteigerung133` | `beitrittNach139`, `beitritt139` | Tag des Antrags des führenden Gläubigers |
| `Zustaendigkeit3` | `ueberweisung5` (Verfahren als `Verfahren5`), `ueberweisung5a`; neu `ueberweisungAlt502` | Tag des Exekutionsantrags je Verfahren |
| `Verfuegung378` | `erlassen378`, `verfuegung378Nach` | Tag des Antrags statt ja/nein |
| `Geldsicherung379` | `geld379Nach`, `beschreibung379a` | ebenso |
| `Sicherungsmittel382` | `anordnung382` | ebenso |
| `VorlaeufigerUnterhalt382a` | `bewilligung382aNach` | ebenso |
| `Gewaltschutz382b` | `anordnung382c`, `anordnung382dNach`; `anordnung382b` | ebenso; bei § 382b zusätzlicher Tag |
| `Mietzins382k` | `auftrag382kNach`, `auftrag382k` | Tag des Antrags statt ja/nein |
| `Verfuegungsantrag389` | `bewilligung390abs1` | zusätzlicher Tag |

Jedes Modul hat einen Satz mit den Grenztagen (`…_stichtag`). Allgemeine Sätze, die für alte Anträge nicht mehr gelten, haben jetzt die Voraussetzung ‚Antrag nach dem 30. Juni 2021‘. Mitgezogen: `Verkauf264` (Vergleich mit § 139), `Begleitregelungen432` (Vergleich mit § 5a), `Unterhaltsaufhebung399a` (setzt den ersten Tag des neuen Rechts ein).

Die übrigen Module zu §§ 378 bis 402 nennen § 502 Abs 7 als Annahme im Kopf.

## Annahme-Sätze

In allen übrigen Modulen der Pakete 1 bis 22 steht in den Annahmen ein Satz. Regelfall: Exekutionsantrag nach dem 30. Juni 2021 eingelangt (§ 502 Abs 1 Satz 2). Abweichend:

* Zwangsversteigerung (§§ 140 bis 247): dazu der führende Gläubiger beim Beitritt (Abs 5).
* `Verbindung33` (Abs 2, 4 Satz 2), `Drittschuldner292f` (Abs 3), `Begleitregelungen432` (Abs 6).
* `Gewaltschutzverfahren382f`: Beratungsauftrag auch in Verfahren vor dem 1. Juli 2022 (§ 503).
* §§ 404, 405, 409 bis 415, 418, 420 bis 424: von der Gesamtreform im Wortlaut nicht geändert, eigene ältere Grenze in § 498. §§ 403 ff und § 419: nur einzelne Stellen geändert (`Vollstreckbarerklaerung403`, `Bestaetigung419`).
* § 502 Abs 9 betrifft erst Paket 24.

`Gewaltschutz382b.laeuft382e_7ob157`: Der Text sagt jetzt, dass der Fall unter die frühere Fassung fiel und nur die Fristrechnung übertragen ist.

Fragen und Fälle: Keine Frage und kein Fall ruft eine geänderte Funktion auf. `Fragen/Gewaltschutz` und `Faelle/StreitInDerWohnung` rechnen über `EO.Gewaltschutz`; ihr Antrag ist von heute bzw. vom 7. 12. 2026, die Ergebnisse bleiben. Die Annahme steht jetzt dabei.

`CORRECTIONS.md`: zehn Zeilen zu geänderten Ergebnissen, eine zu 7 Ob 157/07z, eine Sammelzeile.

## Prüfungen

* `lake build --wfail` aller 140 Module der EO und der zwei geänderten Fragen/Fälle: erfolgreich (712 Jobs). Kein Vollbau, kein Gate.
* `stellen.py --streng` über die zwölf Module mit geänderten oder neuen Definitionen: 114/114 Absätze, 162/162 Sätze, 0 Fehler. `hinweise.py` über alle geänderten Dateien: 0 Fehler, 0 Hinweise (3268 Rechtssatz-Zitate geprüft, 56 nicht prüfbar).
* `zitate.py`: zwei Zitate nicht gefunden, beide in `Gewaltschutz` (Zeilen 91 und 111). Sie standen dort schon vorher, der alte Stand ergibt dieselben zwei; nicht angefasst.
* Nach dem Merge von `origin/main` (`4127ac3b`, mit PR #1241): alle Module der EO und die zwölf anderen, die EO-Module importieren, mit `--wfail` erfolgreich; `check_sources.sh --ohne-tests` OK.
* Linkprüfung ohne Aussage: Sie braucht die API eines Vollbaus, hier liegt nur eine ältere.
* `check_sources.sh --ohne-tests`: OK. `module_erzeugen.py` gelaufen.
* Mutation, `-j 2`: `Uebergang502` ganz 68/61/60/1/7 (Mutanten/gültig/getötet/überlebt/ungültig), `Zustaendigkeit3` ganz 61/43/42/1/18; sonst nur die geänderten Definitionen, Zahlen im jeweiligen Kopf. Alle Überlebenden sind gleichwertig. 21 Handmutanten (Stichtag entfernt oder vertauscht): 20 getötet; der eine Überlebende (`auftrag382k`, Zinsbildung in der Wortlautsicht) ist gleichwertig.

## Bitte im Review ansehen

* **§ 5 Abs 2 und 3 bei alten und neuen Verfahren nebeneinander:** Ob alte bei ‚mehrere Gerichte‘ und ‚zuerst bewilligt‘ mitzählen, sagt der Text nicht; `offen`, wenn es darauf ankommt.
* **§ 502 Abs 4 mit mehreren zuständigen Gerichten** oder wenn auch das bisherige zuständig ist: `offen`.
* **§ 502 Abs 3:** Verfahren, das am 1. Juli 2021 endet: `offen`.
* **§ 506 Z 1 ‚gestellt‘** gegen ‚eingelangt‘ in § 502: Fällt der Stichtag zwischen Absendung und Einlangen, `offen`.
* **Alter Antrag und Ausschluss:** Bei einem alten Antrag geht ‚nicht geregelt‘ jedem anderen Ergebnis vor, auch einem Ausschluss nach geltendem Recht. Fehlt der Antrag, bleibt es beim Ausschluss.

Nicht geprüft: Rechtsprechung zu §§ 502 und 506; ob alte Fälle nach altem Recht anders ausgingen; die Grenzen der §§ 494 bis 501, 504 und 505 in den einzelnen Modulen, außer § 498 wie oben. Dass die Bestimmungen im Wortlaut gleich blieben, stützt sich auf einen maschinellen Vergleich mit der Fassung vom 30. 6. 2021. Kein Mensch hat die rechtliche Richtigkeit geprüft.
