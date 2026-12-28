# Review ASVG-Paket 1 (§§ 1 bis 22a), Branch asvg-1

**Befunde: K1 = 3, K2 = 8, K3 = 7, K4 = 5.** Inoffiziell, keine Rechtsauskunft. Nichts gebaut, mutiert oder geändert.

Werkzeuge: `stellen.py --streng` (Module) 0 Fehler, 0 Warnungen; `stellen.py` gesamt 0 Fehler (56 Warnungen); `hinweise.py` 0/0; `kernlogik.py` 0 harte Verstöße; `zitate.py --offline` (geänderte Dateien ohne befunde/module.md): nur 3 Treffer in `Pflichtversicherung.lean` (dort nur Kopftext geändert); `doppelte-saetze.py`: nichts zum Paket.

## K1: falsches Rechtsergebnis

**K1-1 Mitversicherung nach GSVG/BSVG: falsche Zusage.** `AustrianLawLean/Fragen/Pflichtversicherung.lean:77`, `site/fristen.md:259`, `ASVG/FreiwilligeVersicherung16.lean:154`.
§ 16 Abs 3 Z 1: „unmittelbar im Anschluß an die Krankenversicherung oder Anspruchsberechtigung … nach diesem oder einem anderen Bundesgesetz, **mit Ausnahme des GSVG und des BSVG**“.
Die Frage „Mitversicherung bei den Eltern endet“ und die Fristenzeile sagen ohne Einschränkung: binnen sechs Wochen nahtlos. Bei Eltern mit GSVG- oder BSVG-Versicherung stimmt das nicht (Beginn erst nach Antrag). Auch der Typ `Vorversicherung` hat keinen Fall dafür: `.andere` gibt fälschlich den nahtlosen Beginn, `.gsvgOderBsvg` fälschlich 60 Monate Sperre (Z 2 lit a bis c nennt nur Pflicht-/Selbstversicherung).
Vorschlag: eigener Fall „Anspruchsberechtigung nach GSVG/BSVG“ (wie `.keine`), Ausnahme in Frage und Zeile nennen.

**K1-2 Versagung nach § 307b hebt die Inlandsbedingung auf.** `ASVG/Teilversicherung7.lean:167` (`inland || versagung307b`).
§ 8 Abs 1 Z 1 Schlussteil: „die unter lit. a, b und d genannten Personen jedoch nur, wenn und solange sie sich ständig im Inland aufhalten“; § 8 Abs 3: „Eine Pflichtversicherung nach Abs. 1 Z. 1 lit. a bleibt auch für die Dauer einer Versagung nach § 307b aufrecht.“
Abs 3 hält die Versicherung trotz Versagung aufrecht, sagt nichts zum Aufenthalt. Pensionist im Ausland mit Versagung bekommt `true`. Vorschlag: `inland && …`; Versagung ohne Wirkung auf diese Bedingung.

**K1-3 § 7 Z 4 lit f: gesetzliche Ausnahmen fehlen.** `ASVG/Teilversicherung7.lean:133`.
„– ausgenommen die unkündbaren Bediensteten der [BVAEB] sowie die Mitglieder eines Landesverwaltungsgerichtes gemäß § 5 Abs. 1 Z 12 –“.
Ein LVwG-Mitglied nach Z 12 (öffentlich versichert, ohne Anwartschaft) erhält `[.pension]`. Vorschlag: zwei Eingaben oder ein Ausnahme-Bit.
Zur Klammerung: (KV öffentlich Bediensteter ODER gleichwertige Fürsorge) UND keine Anwartschaft ist systematisch gedeckt (Gegenstück § 5 Abs 1 Z 3 lit b/c), grammatisch mehrdeutig. „Anwartschaft“ meint nur eine „im Sinne des § 5 Abs 1 Z 3 lit b und des § 6“ (gleichwertige); das sollte im Doc stehen.

## K2: unehrlicher Typ, ungedeckte Lesart

**K2-1 § 17 Abs 6: `ja` aus 60 Monaten ohne Mindestzeiten.** `FreiwilligeVersicherung16.lean:274`, `Fragen/Pflichtversicherung.lean:117`.
Abs 6: Personen mit 60 Versicherungsmonaten „können das Recht auf Weiterversicherung **jederzeit geltend machen** oder eine beendete Weiterversicherung erneuern.“
Der Satz spiegelt Abs 4 („Das Recht … ist geltend zu machen“) und hebt die Antragsfrist auf. „Das Recht“ ist das des Abs 1; von lit b steht dort nichts. Satz 2 betrifft nur den Zeitraum des Abs 3 (Zweigwahl), nicht die Mindestzeiten; die im Docstring angeführte Begründung trägt daher nicht. Die Frage behauptet „ohne diese Mindestzeiten“ als feststehend, die Lesart steht nicht unter „Annahmen“. Die Verwaltungspraxis mag anders sein (nicht geprüft).
Vorschlag: `offen`, wenn nur `monate60Ohne16a` (ohne 12/24, je Jahr drei, früheren Anspruch), oder Quelle belegen.

**K2-2 § 16 Abs 3 Z 2: Zählung der 60 Kalendermonate.** `FreiwilligeVersicherung16.lean:174`.
„frühestens 60 Kalendermonate nach dem Ausscheiden“. Bei Ausscheiden am Monatsletzten (GSVG-Regelfall) führen beide Lesarten zum selben Tag, außer am 28. Februar vor einem Schaltjahr-Zieljahr. Bei Ausscheiden in der Monatsmitte (Eingabe möglich) ergibt die Lesart „volle Kalendermonate“ (so liest das Modul Abs 6) einen späteren Beginn als das Modell (Ausscheiden 15.3.2026: 1.4.2031 statt 16.3.2031). Vorschlag: für Nicht-Monatsletzte `offen`/`none`.

**K2-3 Entsendung: `tag` wird nicht mit dem Entsendungszeitraum verglichen.** `ASVG/Inland3.lean:249`.
§ 3 Abs 2 lit d gilt für die Zeit der Beschäftigung im Ausland. `imInland 2030-01-01` mit Entsendung 2026 bis 2027 (oder vor Beginn) gibt `ja`. Vorschlag: außerhalb `beginn … ende` → `offen`.

**K2-4 § 8 Abs 1 Z 2 lit j: `none` trotz klarem Text.** `ASVG/Inland3.lean:302`.
§ 14 Abs 1 Z 14: Angestellte, „wenn sie nach § 8 Abs. 1 Z 2 lit. j als BezieherInnen eines aliquoten Pflegekarenzgeldes … versichert sind.“ Außer bei zuletzt knappschaftlich (§ 15 Abs 5) ist der Zweig also Angestellte. Der Docstring von `ZweigMerkmale.sonstigeZiffer` nennt Pflegekarenzgeld selbst.

**K2-5 Urlaubsersatz: Vergleichstage vor der Kündigungsentschädigung.** `ASVG/VersicherungsEnde11.lean:90`.
§ 11 Abs 2 Satz 4 ordnet nur Kündigungsentschädigung vor Ersatzleistung. Die Reihenfolge des Vergleichszeitraums (Satz 1) regelt der Text nicht; das Modell verschiebt den Urlaubszeitraum um `vergleichTage`. Vorschlag: bei `vergleichTage > 0` und Urlaubsersatz `none`. Außerdem fehlt hier der Stichtag (siehe K3-1) und `entgeltEnde` wird ignoriert.

**K2-6 Pensionisten/Übergangsgeld: Bedingungen der lit a fehlen.** `Teilversicherung7.lean` (`KrankenGruppe.pensionist`).
lit a: „… Übergangsgeld gemäß § 306, wenn die Pension gemäß § 86 Abs. 3 Z 2 letzter Satz nicht angefallen ist und sie nicht gemäß § 4 Abs. 1 Z 8 versichert sind“. Kein Eingabefeld, daher `true` auch für nach § 4 Abs 1 Z 8 Versicherte.

**K2-7 `wirktWie` gibt die Eingabe zurück und trägt `@key p21/abs3, p22/abs3`.** `ASVG/Formalversicherung21.lean:76`. Ebenso `nachkauf`: `@key p18/abs2/satz2` und Docstring-Parameter `verfahrenVorStichtag`, den es nicht gibt (`FreiwilligeVersicherung16.lean:330`); der Satz (Beiträge nach dem Stichtag) ist nicht gerechnet.

**K2-8 § 12 Abs 5 Satz 2 „spätestens“.** `VersicherungsEnde11.lean:186`: Die vorläufige Krankenversicherung „endet **spätestens** mit der Zustellung des abweisenden Pensionsbescheides …“; das Modell gibt den Tag als das Ende aus.

## K3: fehlende Prüfung

1. **Kein Stichtag trotz „davor offen“:** `weiterBeiUnterbrechung` lit b bis e (`VersicherungsEnde11.lean:128`, `ja` auch für 1990, als es etwa die Frühkarenz so nicht gab), `bleibtNachDienstantritt` (§ 12 Abs 6, vor dem WG 2001), `urlaubsersatzZeitraum`, sowie `vollversichert4`, `istDienstnehmer`, `freierDienstnehmer`, `geringfuegigMitHausbesorger`, `gleichwertig` (`Vollversicherung4.lean:119` ff.). Ja, ältere Zeiten können damit falsch beantwortet werden. `ASVG/VersicherungsBeginn10` und § 12 sonst sind sauber.
2. **Unfallversicherung § 8 Abs 1 Z 3:** lit c „soweit die Schulung nicht im Rahmen eines Dienst- oder Lehrverhältnisses durchgeführt wird“ fehlt (`Teilversicherung7.lean:273`); lit e ohne Ausnahme BVAEB-Verwaltungskörper; lit l ohne „im letzten Jahr vor Schulpflicht“.
3. **§ 7 Z 4 lit a/c:** `vertragsbedienstetBund`/`landesGemeindeBedienstet` (`Teilversicherung7.lean:89`) ohne Eingabe oder Doc zur Begründung nach 1998 bzw. 2000; wer früher begründet hat, erhält „nur Pension“.
4. **Ende „mit dem Wegfall der Voraussetzungen“** (§ 16 Abs 6 Satz 1, § 16a Abs 5, § 17 Abs 8 Satz 1) hat keinen Fall, `@key` deckt den Satz trotzdem. `wiederantragKv` (`:210`) gibt auch nach Studienende oder Austritt wegen Angehörigeneigenschaft eine Sperre aus.
5. **`@nicht-modelliert p22a/abs4/satz3`** (`FreiwilligeVersicherung16.lean:98`) mit Grund „Verweis auf Abs 2“: Der Satz enthält die Regel, dass die Beendigung erst ab dem nächsten Kalenderjahr wirkt. Grund trägt nicht.
6. **§ 21 Abs 1:** Beginn („ab dem Zeitpunkt, für den erstmals die Beiträge entrichtet worden sind“) fehlt; für § 22 passt die Eingabe `nichtPflichtversichert` nicht (dort „vermeintlich Versicherungsberechtigte“).
7. **Entsendung:** Der im Modul zitierte VwGH-Satz L02 verlangt gewöhnlichen Aufenthalt im Inland bei Vertragsabschluss (Inlandsbezug); nicht abgefragt.

## K4: Text

1. **Fehlerseite § 14 Abs 1 Z 7:** Verweisfehler am Normtext **belegt** (§ 4 Z 12 = Militärberufsförderung, Z 13 = Amtsträger; auch in den Fassungen zum 1.8.1997, 1.7.1998, 1.1.1999). Die **verursachende Novelle ist nicht belegt und nicht genannt**. Vermutung, ungeprüft: Einfügung der Z 12 (Militärberufsförderungsgesetz, BGBl 524/1994) ohne Anpassung des § 14. Entweder BGBl nachweisen oder offen als „nicht ermittelt“ schreiben.
2. `FreiwilligeVersicherung16.lean:38` Wartezeit: § 124 Abs 1 Satz 2 nimmt die Personen des § 16 Abs 2 (mit Beitragsgrundlage § 76 Abs 1 Z 2), 2a und 2b aus; der Befund warnt auch sie.
3. `Vollversicherung4.lean:154`: „nach GSVG, BSVG oder FSVG versichert“ ist weiter als lit a (nur § 2 Abs 1 Z 1 bis 3 GSVG, § 2 Abs 1 BSVG, § 2 Abs 1 und 2 FSVG). Wer als Neuer Selbständiger (Z 4) das Feld setzt, bekommt `false`.
4. `site/befunde.md:206`: „dauert die Unterbrechung länger, endet sie“ folgt aus der Lesart, nicht aus dem Wortlaut; „wenn das Beschäftigungsverhältnis nicht früher beendet wird“ fehlt. Die drei neuen Punkte nennen Österreich nicht.
5. Fehlende Zeilen auf den Übersichtsseiten (höchstens fünf): Schul-/Studienzeiten nachkaufen nur bis zum Stichtag (§ 18 Abs 2); Dienstleistungsscheck: Selbstversicherung bis Ende des nächsten Kalendermonats (§ 19a Abs 2 Z 1 lit b); § 19a Beitrag binnen zwei Monaten, sonst Ende (Abs 3 Z 3); § 16 Ende bei zwei offenen Monatsbeiträgen, danach sechs Monate Sperre (Abs 6); § 17 Ende bei mehr als sechs offenen Monaten (Abs 8 Z 2).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| selbstversicherungKv | § 16 Abs 1 bis 2b | stimmt |
| beginnKv | § 16 Abs 3 | K1-1, K2-2 |
| endeKv, mindestEnde | § 16 Abs 6 | stimmt; K3-4 |
| selbstversicherungPv, beginnPv, endePv16a | § 16a | stimmt |
| weiterversicherung | § 17 Abs 1, 2, 6 | K2-1 |
| weiterAntragsende/-Rechtzeitig, endeWeiter | § 17 Abs 4, 8 | stimmt |
| nachkauf, hoechstMonate | § 18, § 227 Abs 1 Z 1 | Zahlen stimmen; K2-7 |
| § 18a, § 18b (Beginn, Ende, Fristen) | §§ 18a, 18b | stimmt |
| § 19, § 19a, § 20, § 22a | | stimmt; K3-5 |
| formalversicherung, formalEnde | §§ 21, 22 | stimmt; K3-6, K2-7 |
| beginnRoh, beginn | § 10 | stimmt |
| endeBeschaeftigung, buakBeginn | § 11 Abs 1, 2 | stimmt; K2-5 |
| weiterBeiUnterbrechung, endeBeiAusnahme | § 11 Abs 3 bis 6 | lit a als Lesart offengelegt; K3-1 |
| scheinunternehmen | § 11 Abs 7 | stimmt (Z 1 oder Z 2) |
| ende12, bleibtNachDienstantritt | § 12 | K2-8, K3-1 |
| inlandsregel, imInland | § 3 | stimmt bis auf K2-3, K3-7; Unionsrecht/Abkommen → `offen`, keine falsche Entwarnung dort |
| zweigBeschaeftigung, zweigOhneBeschaeftigung, apgVorrang | §§ 2a, 13 bis 15 | K2-4, sonst stimmt |
| Gruppen, Dienstnehmer, § 5-Ausnahmen, Hausbesorger, § 6 | §§ 4 bis 6 | stimmt; K3-1, K4-3. Zusteller ab 1.4.2027 an NOR40281281 belegt |
| Teilversicherung | §§ 7, 8 | K1-2, K1-3, K2-6, K3-2, K3-3; § 8 Abs 1a/1b stimmt |

## Neue Seitenzeilen

Fristen: Zeile § 16 siehe K1-1; §§ 17 und 19a stimmen. Altersgrenzen (§ 16a ab 15) und Meldepflichten (§ 18a Abs 6, § 18b Abs 4) stimmen.

## Weitere Prüfungen

Rechtssätze RS0083701, RS0028264, RS0083747, RS0114614, RS0085424 und VwGH Ra 2016/08/0067 (L01, L02) nachgelesen: Gericht, Zahl und Inhalt passen. Zu § 17 Abs 6 keine Treffer (Justiz, zwei Suchen). Stichprobe von sechs als behoben gemeldeten Punkten (60 Monate, `bleibtNachDienstantritt`, § 16 Abs 2 Aufenthalt, Urlaubsersatz sieben Tage, Wartezeit mit Mitversicherung, § 7 Z 1 lit e Doc): im Code vorhanden. `stand/ASVG-10008147.json` nur Ergänzungen.

## Nicht geprüft

Bau, Mutation, Gate, `zitate.py` online; die übrigen Rechtssätze (RS0083748, RS0083750, RS0083686, RS0083752, RS0109912, RS0116469, VwGH 98/08/0164, Ro 2019/08/0016, Ra 2019/08/0080); `site/module.md`, `verify/test_*`; BGBl zur Fehlerseite und zu § 11 Abs 7; ob mit Brasilien ein Abkommen gilt.
