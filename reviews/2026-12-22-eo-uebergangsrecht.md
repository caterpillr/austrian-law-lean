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

## Behebung nach dem Review zu PR #1243 (22. Dezember 2026)

| Nr | Befund | Behebung |
|---|---|---|
| 1 | `faellig382k` ohne § 502 Abs 7 | `faellig382kNach` rechnet über `verfuegung502`, `faellig382k` folgt; `faellig382k_stichtag`; Kopf und `CORRECTIONS.md` erweitert. |
| 2 | § 382e ohne Stichtag | `gilt382eNach`, `gilt382e`: Beginn vor dem 1. Juli 2021 ‚nicht geregelt‘. `verlaengerung382e`: ebenso ohne oder mit altem Verlängerungsantrag. Neuer Verlängerungsantrag zu einer alten Verfügung: `offen`, weil § 502 Abs 7 nicht sagt, ob er selbst der maßgebliche Antrag ist. `laeuft382eNach` und `letzterTag382eNach` sind reine Fristrechnung und bleiben. `gilt382e_nach_ende` und `Verfuegungsbewilligung391.verbotGilt391_gewalt` setzen den Beginn ab 1. Juli 2021 voraus; die Beispiele zur Verlängerung stehen jetzt im Jahr 2026. |
| 3 | 27. Juli 2021 auf § 502 gestützt | § 417 (§ 502 Abs 1) und § 407 (eigener Tag, in § 502 nicht genannt) getrennt. |
| 4 | Spätere Novellen | § 59a, § 389 Abs 3 seit 14. Juli 2023 (§ 504); § 25a Abs 3 seit 1. Jänner 2024 (§ 505 Abs 2). |
| 5 | § 502 Abs 4, „§§ 4 ff“ | Lesart mit § 5 Abs 2 genannt; bleibt `offen`. |
| 6 | `ueberweisung5` zu oft `offen` | `offen` nur, wenn eine der beiden Rechnungen ‚besteht‘ oder `offen` ergibt; sonst ‚nicht geregelt‘ (`ueberweisung5_abs3_stichtag`). |
| 7 | Fall und Fragen | Je ein Satz Annahme in `Faelle/Lohnpfaendung` und `Fragen/Schulden`. |
| 8 | `anordnung382b` | Steht im Docstring; unverändert. |
| 9 | Sammelzeile | §§ 503 bis 505 ergänzt. |

§ 419: Beleg ist der Textvergleich der Fassung bis 30. Juni 2021 (`NOR40187885`) mit der geltenden (`NOR40233942`). Einziger Unterschied: in Abs 3 Satz 1 „§§ 119, 146, 149 NO“ gegen „§§ 119 und 146 NO“. Die alte Fassung steht jetzt im Kopf und in `stand/`.

Prüfungen: alle Module der EO, `Faelle/Lohnpfaendung`, `Fragen/Schulden` und `Faelle/Unterhaltsvorschuss` mit `--wfail` gebaut (720 Jobs); `stellen.py --streng` über die geänderten EO-Module 0 Fehler, 0 Warnungen; `hinweise.py` 0/0; Zitate, `stand/` und `check_sources.sh --ohne-tests` OK. Mutation der geänderten Funktionen: Zahlen in den Köpfen, Überlebende gleichwertig oder durch ein ergänztes Beispiel getötet. Kein Gate, kein Vollbau.

## Bitte im Review ansehen

* **§ 5 Abs 2 und 3 bei alten und neuen Verfahren nebeneinander:** Ob alte bei ‚mehrere Gerichte‘ und ‚zuerst bewilligt‘ mitzählen, sagt der Text nicht; `offen`, wenn es darauf ankommt.
* **§ 502 Abs 4 mit mehreren zuständigen Gerichten** oder wenn auch das bisherige zuständig ist: `offen`.
* **§ 502 Abs 3:** Verfahren, das am 1. Juli 2021 endet: `offen`.
* **§ 506 Z 1 ‚gestellt‘** gegen ‚eingelangt‘ in § 502: Fällt der Stichtag zwischen Absendung und Einlangen, `offen`.
* **Alter Antrag und Ausschluss:** Bei einem alten Antrag geht ‚nicht geregelt‘ jedem anderen Ergebnis vor, auch einem Ausschluss nach geltendem Recht. Fehlt der Antrag, bleibt es beim Ausschluss.

Nicht geprüft: Rechtsprechung zu §§ 502 und 506; ob alte Fälle nach altem Recht anders ausgingen; die Grenzen der §§ 494 bis 501, 504 und 505 in den einzelnen Modulen, außer § 498 wie oben. Dass die Bestimmungen im Wortlaut gleich blieben, stützt sich auf einen maschinellen Vergleich mit der Fassung vom 30. 6. 2021. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Gate

Volles Gate am 22. 12. 2026 auf 7ce3a4df (main bis 5624f591): 17 Prüfungen grün, Negativkontrollen übersprungen (kein Prüfcode geändert); 456 s.
