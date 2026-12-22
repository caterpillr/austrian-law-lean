# Review PR #1243: EO, Übergangsrecht der Pakete 1 bis 22

Stand: Branch `pr-1243` (`ba4bb0b0`), Umfang `git diff origin/main...HEAD`. Nur gelesen; im Worktree wurden nur Module in `.lake` gebaut.

Ergebnis: **K1 0, K2 1, K3 0, K4 8.** Die neuen Stichtage in `Uebergang502` und in den geänderten Funktionen stimmen mit §§ 502 und 506 überein. Vor dem Zusammenführen sollte Befund 1 behoben werden, der Rest ist wahlweise.

## Befunde

1. **K2** · § 502 Abs 7 · `AustrianLawLean/EO/Mietzins382k.lean:214-225` (`faellig382kNach`, `faellig382k`).
   Normtext: „… auf Verfahren anzuwenden, in denen der Antrag nach dem 30. Juni 2021 bei Gericht eingelangt ist“.
   Die Eingabe `antrag` ist genau dieser Tag, wird für das Übergangsrecht aber nicht ausgewertet. Nachgerechnet mit Antrag 1. 6. 2021, fällig 5. 8. 2021: `faellig382k` ergibt `offen` (die Sicht der Rechtsprechung `besteht`), `auftrag382k` mit demselben Antrag `nichtGeregelt`. Das Modul widerspricht sich damit; der Kopfsatz „die übrigen Funktionen setzen es voraus“ passt nicht zu einer Funktion, die den Tag kennt.
   Vorschlag: beide Funktionen durch `verfuegung502 (some antrag)` führen, Grenzsatz 30. 6./1. 7. 2021 ergänzen, `CORRECTIONS.md`-Zeile zu § 382k und den Kopfsatz um die Funktion erweitern.

2. **K4** · § 502 Abs 7 · `EO/Gewaltschutz382b.lean:359` (`verlaengerung382e`; ebenso `gilt382e`, `laeuft382e`).
   Liegt `beginn` oder der Verlängerungsantrag bis 30. 6. 2021, war auch der ursprüngliche Antrag alt; die Funktionen antworten trotzdem nach geltendem Recht. Das ist durch „die übrigen Funktionen setzen es voraus“ gedeckt und bei `laeuft382e_7ob157` am Satz erklärt.
   Vorschlag: im Kopfsatz die Fristfunktionen nennen, oder bei `beginn` bis 30. 6. 2021 ‚nicht geregelt‘.

3. **K4** · § 502 Abs 1 Satz 2 · `EO/Vollstreckbarerklaerung403.lean`, Annahme (Übergangsrecht).
   Normtext: „… in denen der Exekutionsantrag nach dem 30. Juni 2021 bei Gericht eingelangt ist.“
   Die Annahme sagt „nach dem 27. Juli 2021 … (§ 502 Abs 1 Satz 2 EO)“. Den 27. Juli nennt § 502 nicht; er ist der Beginn der Fassung BGBl. I Nr. 147/2021. Außerdem geht es bei § 407 um den Antrag auf Vollstreckbarerklärung.
   Vorschlag: die beiden Daten trennen und den 27. Juli nicht auf § 502 stützen.

4. **K4** · §§ 504, 505 Abs 2 · `EO/Saeumnis55a.lean` (§ 59a), `EO/Verfuegungsantrag389.lean` (§ 389 Abs 3), `EO/Vollstreckungsorgan24.lean` (§ 25a Abs 3).
   Normtext § 504: „§ 59a und § 389 Abs. 3 … treten mit 14. Juli 2023 in Kraft.“ § 505 Abs 2: „§ 25a Abs. 3 und § 459 Abs. 2 Z 2, 3 und 4 … treten mit 1. Jänner 2024 in Kraft.“
   Die Annahme nennt nur den 30. 6. 2021. Sie liest sich, als gälte der Text für jedes spätere Verfahren zu jeder Zeit; diese Absätze gab es vor den genannten Tagen nicht. Die Rückschau führt beides unter „geringe Bedeutung“, der PR erwähnt es nicht.
   Vorschlag: je ein Halbsatz in der Annahme.

5. **K4** · § 502 Abs 4 Satz 1 · `EO/Zustaendigkeit3.lean:68` (Spannung) und `:250` (`ueberweisungAlt502`).
   Normtext: „… an das nach den §§ 4 ff in der Fassung der GREx zuständige Bezirksgericht zu überweisen …“.
   `offen` bei mehreren zuständigen Gerichten ist vertretbar. Die Begründung nennt aber nur ‚das‘ Gericht. „§§ 4 ff“ schließt § 5 Abs 2 ein („an das Gericht …, das die Exekution zuerst bewilligt hat“); das ist eine mögliche Lesart, die fehlt. Gerechnet wird nur § 4.
   Vorschlag: die Lesart in der Spannung nennen.

6. **K4** · § 5 Abs 3 · `EO/Zustaendigkeit3.lean` (`ueberweisung5`, letzte Zeile).
   Ohne Gerichtsstand, `geeignet := .nein`, ein neues und ein altes Verfahren: die eine Rechnung sagt ‚nicht geregelt‘, die andere ‚ausgeschlossen‘, Ergebnis `offen` (nachgerechnet). Überwiesen wird nach keiner Lesart; `offen` legt nahe, es könnte sein.
   Vorschlag: `offen` nur, wenn eine der beiden Rechnungen `besteht` oder `offen` ergibt.

7. **K4** · `Faelle/Lohnpfaendung.lean`, `Fragen/Schulden.lean`.
   Beide rechnen eine Gehaltsexekution über `EO.Existenzminimum`, das jetzt „Exekutionsantrag nach dem 30. Juni 2021“ annimmt (§ 291a durch die GREx neu gefasst). Anders als bei den beiden Gewaltschutz-Aufrufern steht die Annahme dort nicht.
   Vorschlag: je ein Satz bei den Angenommen-Angaben.

8. **K4** · `EO/Gewaltschutz382b.lean:191` (`anordnung382b`).
   Die Funktion verlangt `eingelangt : KalenderTag` auch ohne Antrag (`l.antrag = false`), dort ist der Tag wirkungslos. Die Geschwister (`anordnung382c`, `anordnung382dNach`) nehmen `Option KalenderTag`. Zwei Quellen für dieselbe Tatsache.
   Vorschlag: so lassen und im Docstring steht es bereits, oder bei Gelegenheit vereinheitlichen.

9. **K4** · `CORRECTIONS.md`, Sammelzeile.
   „eigene Sätze, wo § 502 Abs 2, 3, 5 oder 6 oder § 498 anderes sagt“: § 503 (`Gewaltschutzverfahren382f`) fehlt.
   Vorschlag: ergänzen.

## Antworten

### 1. §§ 502 und 506 Satz für Satz

| Stelle | Modell | Ergebnis |
|---|---|---|
| 502 Abs 1 S 1 | `.inkraft`, nach dem 30. 6. | in Ordnung („mit 1. Juli“ = ab 1. 7.) |
| Abs 1 S 2 | `.exekutionsantrag`, eingelangt, „nach dem 30. Juni“ | in Ordnung, beidseitig geprüft |
| Abs 2 | `verbindung502`: alt nur beim selben Gericht | in Ordnung |
| Abs 3 | `drittschuldner502`: anhängig am 1. 7.; Ende am 1. 7. `offen` | in Ordnung |
| Abs 4 S 1 | `ueberweisung502`, `ueberweisungAlt502`: alle vier Voraussetzungen (`ueberweisung502_gdw`) | in Ordnung, Befund 5 |
| Abs 4 S 2 | über `beimSelbenGericht` | in Ordnung |
| Abs 5 | `.beitritt`, nur der führende Gläubiger; `beitritt139` | in Ordnung |
| Abs 6 S 1, 2 | `.inkraft`, `uebernahme502` | in Ordnung |
| Abs 7 | `.verfuegungsantrag`, `verfuegung502`; ohne Antrag geltendes Recht (Annahme, § 378a unverändert seit 2005) | in Ordnung; Aufhebung des Hofdekrets als nicht modelliert genannt |
| Abs 8 | `.rechtshandlung` | in Ordnung |
| Abs 9 | Antrag oder Neuvollzug; Amtshandlung | in Ordnung (nur Baustein, Module folgen mit Paket 24) |
| 506 Z 1 | „nach dem 30. September 2026 gestellt“; Absendung/Einlangen, dazwischen `offen` | in Ordnung, beidseitig geprüft |
| 506 Z 2 | nicht modelliert, begründet | in Ordnung |

Weitere Übergangsbestimmungen: §§ 494 bis 501 knüpfen an Ereignisse oder Tage, die bei einem Antrag nach dem 30. 6. 2021 in aller Regel später liegen. § 503 ist in `Gewaltschutzverfahren382f` genannt. Offen bleiben die reinen Inkrafttretensdaten nach der GREx (§ 504, § 505 Abs 2), Befund 4. §§ 484 bis 496 habe ich nur stichprobenweise gelesen.

### 2. ‚nicht geregelt‘ vor dem Stichtag

Trägt. `nach502`, `verfuegung502` und `nach506` ergeben nie ‚ausgeschlossen‘ oder ‚nein‘; das `nein` von `drittschuldner502` beantwortet die Frage nach der Anwendbarkeit und ist richtig. Innerhalb der EO macht kein Aufrufer aus ‚nicht geregelt‘ eine sachliche Verneinung; `voraussetzungFehlt399a` setzt fest den 1. 7. 2021 ein und steht unter der Annahme.

Unbedingte Antworten ohne Tag: Sie bestehen in fast allen Modulen und sind als Annahme ausgewiesen. Durchgesehen: alle 20 Module zu §§ 378 bis 402 (Kopfsatz vorhanden in allen) sowie `Kosten74`, `Versteigerung133`, `Zustaendigkeit3`, `Verbindung33`, `Drittschuldner292f`, `Rechtshandlung438`, `Verkauf264`, `Begleitregelungen432`, `Gewaltschutz`, `Versagung418`, `Anpassung404`. Ausreißer: Befund 1 (Tag vorhanden, nicht ausgewertet) und Befund 2.

`verbindung502`, `drittschuldner502` und `uebernahme502` ruft keine Modulfunktion auf (nur im Kopftext genannt). Das ist vertretbar, weil sie die Ausnahmen selbst abbilden.

### 3. Annahmesätze (Stichprobe)

Maßstab: §-Nummern des Moduls und Inkrafttretensdatum der NOR-Dokumente im Zwischenspeicher.

| Modul | Fassung | Ergebnis |
|---|---|---|
| `Abbruch277b`, `Antraege50`, `Bewilligung7`, `Rekurs65`, `Exekutionstitel1`, `Einstellung39`, `Verwahrung258`, `Zusammenrechnung292`, `Drittschuldnererklaerung300a`, `Datenabfrage427`, `Zuschlag182`, `Haft386`, `Sicherungsexekution374` | Regelfall (Abs 1 bzw. 7) | passt |
| `Versteigerung133`, `Ansprueche219`, `Bergwerk241` | Abs 5 | passt |
| `Verbindung33` | Abs 2, 4 S 2 | passt |
| `Drittschuldner292f` | Abs 3 | passt |
| `Begleitregelungen432` | Abs 6; § 432 Fassung vom 1. 8. 2017 | passt |
| `Gewaltschutzverfahren382f` | Abs 7, § 503 | passt |
| `Saeumnis55a`, `Vollstreckungsorgan24` | Regelfall | Befund 4 |
| `Anpassung404`, `Versagung418`, `Schutzmassnahmen420`, `Kontenpfaendung422`, `Vollstreckbarerklaerungsrekurs411` | § 498, „nicht geändert“ | passt; Fassungen von 2017 (§ 405: 2020) |
| `Vollstreckbarerklaerungsverfahren409` | § 498, „nicht geändert“ | passt; §§ 410 und 414 sind mit BGBl. I Nr. 86/2021 neu kundgemacht, der Text ist bis auf die Rechtschreibung gleich den früheren §§ 83 und 84c |
| `Vollstreckbarerklaerung403` | § 498, § 502 | Befund 3 |
| `Bestaetigung419` | nur Verweis geändert | **nicht belegt von mir**: keine frühere Fassung zugeordnet |

„Nicht geändert“ ist damit für die genannten Module der §§ 404 bis 424 belegt (außer § 419). Der Regelfallsatz behauptet nichts dergleichen („soweit die Gesamtreform … geändert hat“).

### 4. Offene Punkte des Autors

* **Alte Verfahren bei § 5 Abs 2 und 3:** `offen` ist richtig. § 5 Abs 2: „… bei mehreren Gerichten … Exekution … geführt wird, so sind die Verfahren an das Gericht zu überweisen, das die Exekution zuerst bewilligt hat.“ § 502 Abs 1 S 2 wendet das neue Recht auf Verfahren mit neuem Antrag an; § 502 Abs 4 überweist alte nur unter eigenen Voraussetzungen. Ob alte als Anknüpfung mitzählen, folgt aus keinem der beiden. Randfall: Befund 6.
* **§ 502 Abs 4 mit mehreren zuständigen Gerichten:** `offen` ist vertretbar, Begründung ergänzen (Befund 5).
* **‚gestellt‘ (§ 506 Z 1) gegen ‚eingelangt‘ (§ 502):** `offen` ist richtig. § 506 Z 1: „… in denen der Exekutionsantrag nach dem 30. September 2026 gestellt wird“. Der Gesetzgeber verwendet in derselben Ordnung beide Wörter; Rechtsprechung dazu ist nicht abgefragt.
* **Abs 3, Ende am 1. 7. 2021, und alter Antrag vor Ausschluss:** beides richtig (bei altem Antrag sagt das Modell nichts, auch keinen Ausschluss).

### 5. Aufrufer außerhalb der EO, `CORRECTIONS.md`

`Fragen/Gewaltschutz` und `Faelle/StreitInDerWohnung`: Antworten unverändert richtig, Annahme steht da (Antrag nach dem 30. 6. 2021, § 502 Abs 7). Kein Aufrufer außerhalb der EO verwendet eine der geänderten Funktionen. Befund 7 zu den Gehaltsexekutionen. Die übrigen Aufrufer habe ich nur nach verwendeten Namen durchsucht.

`CORRECTIONS.md`: zehn Ergebniszeilen vorhanden und sachlich richtig; die Zeile zu § 382k sollte nach Befund 1 `faellig382k` nennen. 7 Ob 157/07z: richtig und verständlich. Sammelzeile: Befund 9.

### 6. `Rechtshandlung438`

Ohne Verhaltensänderung: `uebergang438` = `anwendbar502 (.rechtshandlung d)` = `Datum.lt ⟨2021,6,30⟩ d.val`, wie bisher `nachStichtag502` mit `stichtag502`. Die Sätze sind entsprechend umbenannt, die Beispiele unverändert in den Werten. Die alten Namen stehen nur noch im Bericht `reviews/2026-12-22-eo-paket-23.md` (historisch). Die entfallenen `@nicht-modelliert`-Zeilen zu Abs 1 bis 7 und 9 sind durch `Uebergang502` gedeckt.

## Werkzeuge

* `stellen.py --streng` (14 geänderte bzw. neue Module): 132/132 Absätze, 192/192 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (dieselben): 0 Fehler, 0 Hinweise; 284 Rechtssatz-Zitate geprüft, 28 nicht prüfbar.
* `verify/kernlogik.py` (ganzes Repo): 0 harte Verstöße, 2 Warnungen (`Ertraege113.steuer121`, `KMG.Prospektverfahren`), nicht aus diesem PR.
* `lake build --wfail` von `Zustaendigkeit3`, `Mietzins382k`, `Gewaltschutz382b` mit Abhängigkeiten: erfolgreich.
* `mutiere.py -j 2`:
  * `Uebergang502`: 68/61/60/1/7; der Überlebende (`alterAntrag502`, Anknüpfung getauscht) ist gleichwertig. Wie im Kopf.
  * `Zustaendigkeit3`: 61/43/42/1/18; der Überlebende in `ueberweisungAlt502` ist gleichwertig. Wie im Kopf. Fünf Sätze ohne brechenden Mutanten (§§ 3, 4), `belegenheit4`/`gerichteNach4` ohne gültigen Mutanten: Bestand, durch Handmutanten im Kopf behandelt.

## Weiteres zu Punkt 7

Außer Befund 8 keine toten Parameter gefunden, kein doppelter Baustein (der Stichtag steht jetzt einmal). Alle zehn Module mit geänderten Ergebnissen haben einen Satz mit beiden Grenztagen.

## Nicht geprüft

Die Rechenregeln von Befund 2 nicht nachgerechnet (nur Code gelesen). Die 21 Handmutanten des Autors. Mutation der übrigen geänderten Module. Die Annahmesätze außerhalb der Stichprobe (vorhanden in jedem EO-Modul mit dem Wort § 502, Wortlaut nach Gruppen gelesen). Der Wortlautvergleich mit der Fassung vom 30. 6. 2021 (nicht im Zwischenspeicher, außer §§ 83 ff). Rechtsprechung zu §§ 502 und 506. Kein Gate, kein Vollbau, keine RIS-Abrufe.
