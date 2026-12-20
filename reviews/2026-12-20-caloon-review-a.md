# Review caloon A: UStG-PRs #1182, #1183, #1199, #1203, #1208, #1210

Geprüft anhand der Diffs `main...pr-<N>`, der PR-Texte und der Gesetzestexte aus dem Zwischenspeicher (`GF_10004873_2026-12-17.html` über `RIS_CACHE_DIRS` des Haupt-Checkouts). Nicht gebaut. Der gemeinsame Worktree wurde zwischendurch von anderen Sitzungen auf andere Zweige umgestellt; ich habe deshalb nur mit `git show/diff` auf `main`, `pr-<N>` und `caloon-int` gearbeitet. Zeilenangaben beziehen sich auf den jeweiligen `pr-<N>`-Stand.

Gesamtbild: Kein PR hat einen klar falschen Zahlenwert (Klasse 1). Die Stichtage (§ 28 Abs 69: 1. 7. 2026), die 400-Euro- und 10 000-Euro-Grenzen und die 2-Mio.-Grenze stimmen. Die Schwächen liegen bei ehrlichen Ergebnistypen (Klasse 2) und bei schwachen Sätzen und stillen Wahlen (Klasse 3). Rundung (Aufrunden ab halbem Cent) gibt es dreifach (#1183, #1203, #1208). Das UStG enthält keine Rundungsvorschrift (Volltextsuche in der Gesamtfassung: keine Treffer). Das ist überall als Modellannahme gekennzeichnet, aber nicht einheitlich geführt.

## #1182 Vorsteuer bei Ratenzahlung (Vorsteuer.lean)

Recht: Das Gesetz (§ 12 Abs 1 Z 1 lit a Satz 2 bis 4) kennt keine Teilzahlungsregel. Der Anteil beruht allein auf UStR Rz 1819 und ist als Richtlinie gekennzeichnet (Kopf, Zeile 57 des Diffs). Die Schwelle (Vorjahresumsatz über 2 Mio. Euro, Satz 3), die Überrechnung und der Reverse-Charge-Pfad bleiben über `abzug` erhalten. Das passt zum Gesetz. Die Beispiele (Zeilen 388 bis 408) stimmen.

- Klasse 1: keine.
- Klasse 2: keine.
- Klasse 3:
  - `Vorsteuer.lean:308` (`ratenAnteil`): Die kumulative Abrundung ist fest verdrahtet. Sie ist im Doc-Kommentar als Lesart genannt, aber keine Eingabe. #1183 liefert `steuerKaufmaennisch`, und #1208 und #1203 rechnen mit einem Bool-Schalter. Bei der Zusammenführung sollte eine einzige Rundungsregel (Typ oder Parameter) für alle vier PRs gelten.
  - `Vorsteuer.lean:326` (`ratenAnteil_letzte_rate`): Der Satz sagt nur `a' + (v - a') = v` bei `a' ≤ v` und ist reine Nat-Arithmetik, keine Rechtsaussage. Er ist als Schlüsselsatz zu schwach. Die Sätze `ratenAnteil_monoton`, `_voll` und `ratenabzug_voll` (Zeile 358) tragen mehr.
  - `Vorsteuer.lean` (Modultabelle, Zeile 110): Die neuen Sätze (`ratenabzug_voll`, `ratenAnteil_monoton`) stehen nicht in der Modultabelle. Im Abschnitt „Nicht modelliert“ (Zeile 98 bis 104) steht weiter „Anzahlungen (Abs 1 Z 1 lit b)“, was nach #1203 auf der Integrationsstufe nicht mehr stimmt. Das ist Prosa und gehört in Klasse 4.
- Klasse 4: `Vorsteuer.lean:57`: „im Modell nur als Ganzes modelliert“ wurde korrekt aktualisiert.
- Gemeinsame Dateien: keine Einträge in `Fragen.lean`, `befunde.md` oder `PLAN.md`. Das ist für den Umfang vertretbar. Die Teilaussage zu den ausgeklammerten Stellen steht nur im PR-Text.
- Überschneidung: #1203 zitiert #1182 richtig („Ratenfall nach Leistung“). #1182 (nach Leistung) und #1203 (Anzahlung vor Leistung) sind sauber getrennt, aber nicht verbunden: Der Abzug einer Anzahlung läuft in #1203 nicht über `Vorsteuer.abzug`.

Urteil: **mergen nach kleinem Fix** (Rundungsregel vereinheitlichen, Modultabelle ergänzen).

## #1183 Rundung je Position oder für die Summe (Steuersatz.lean)

Recht: Die bestehende Funktion `steuer` bleibt unverändert. Die Aussagen sind mathematisch richtig (`steuer_zwei_positionen`: Summe der Einzelsteuern höchstens gleich, und höchstens 1 Cent weniger als die Steuer auf die Summe). Die Beispiele (Zeilen 252 bis 256) habe ich nachgerechnet: `steuerKaufmaennisch .normal 2/4/3/6 = 0/1/1/1` ist richtig. Es gibt keine gesetzliche Vorgabe zur Rundung im UStG. Das Modul behauptet auch keine.

- Klasse 1 und 2: keine.
- Klasse 3:
  - `Steuersatz.lean:220` (`steuerKaufmaennisch`): Die Lesart ist als „Rechenannahme“ gekennzeichnet. Das ist ehrlich. `steuer_kaufmaennisch_rest` (Zeile 225) ist exakt, aber nur eine Entfaltung der Definition. Das ist im Docstring nicht als solche ausgewiesen.
  - Das Beispiel nach Zeile 250 nennt die „beide Richtungen“, schreibt aber die Summen nicht aus (2+2 gegen 4 und 3+3 gegen 6). Ein Leser erkennt die Richtung nicht ohne Nachrechnen.
- Klasse 4: `Steuersatz.lean:59`: „§ 11 Abs 5 und § 20 UStG nicht modelliert“. Mit #1208 sind § 11 Abs 5 und § 20 Abs 6 teilweise modelliert. Der Hinweis wird in der Integration unwahr.
- Gemeinsame Dateien: keine Einträge nötig. Die Modultabelle von `Steuersatz.lean` nennt die neuen Sätze nicht.
- Überschneidung: `steuerKaufmaennisch` wird in #1208 (`gerundet`) und #1203 (`steuerbetrag`) ein zweites und drittes Mal geschrieben. #1208 sagt selbst „Kompatibilität mit #1183“. Nach der Integration müssen beide die Funktion aus #1183 benutzen.

Urteil: **mergen**. Die Prosa in Zeile 59 passt später an.

## #1199 Rechnungsmerkmale und Steuersatzwechsel (RechnungUndTarif.lean, Anlagen.lean)

Recht, geprüft gegen § 10 Abs 1a, § 11 Abs 1 Z 2a, Abs 1a, Abs 6, § 19 Abs 1 und Abs 1c, § 28 Abs 69:
- Der Stichtag stimmt (`vorrang`, Zeile 246 ff.: ab 1. 7. 2026, Ereignisdatum; `tag.lt ⟨2026,7,1⟩`).
- Die Änderung in `Anlagen.lean` (`.drei, .nein` und `.drei, .offen` geben `none`) folgt § 10 Abs 1a Satz 2 („nur, wenn … ausschließlich“). Das ist eine notwendige Bedingung. Die alte Fassung, die für Anlage 3 immer 4,9 % lieferte, war ohne Ausschließlichkeitsprüfung zu weit. Die Änderung ist richtig und konsistent mit dem Doc-Kommentar und den Sätzen. `.ja` führt weiter zu 4,9 %. Das hängt an Satz 1 und ist zulässig.
- § 11 Abs 6 Satz 3 (vereinfachte Rechnung auch in den Fällen § 19 Abs 1 Satz 2 und 1c ausgeschlossen) ist über `voll` richtig umgesetzt.

- Klasse 1: keine.
- Klasse 2:
  - `RechnungUndTarif.lean:143` und `:126` (`Fall.einfuhrVersand`): Das Modell setzt `voll` für den ganzen Fall Z 2a (lit a § 25b und lit b). Der Satz „In diesen Fällen kommt Abs. 6 nicht zur Anwendung“ steht im RIS-Gerüst als Schlussteil von lit b (`z2a/litb/s1`). Ob er auch lit a erfasst, ist eine offene Lesart. Das Modell entscheidet sie still. Der Fall gehört entweder in zwei Fälle getrennt, oder die Lesart ist als Eingabe oder Spannung auszuweisen.
  - `RechnungUndTarif.lean:246 f.` (`vorrang`): `tag.jahr < 2026` gibt `none`. Dort vermischt der Ergebnistyp „vor dem Modell“ und „nicht geregelt“. Ein Fall wie `vorrang ⟨1990,1,1⟩ .keine (some .normal)` ist aus den Eingaben bestimmbar (Satz `sonst`), liefert aber `none`.
  - `RechnungUndTarif.lean:172 ff.` (`schuldnerAusland`): `sonstigeOderWerk := true` und `leistenderAusland := true` sind fest eingebaut. Die Ausnahmen des § 19 Abs 1 Satz 2 (Bundesstraßen, § 3a Abs 11a, Grundstücksvermietung) und die Betriebsstätten-Bedingung (Strich 1) sind weder Eingabe noch im Doc-Kommentar der Funktion ausgewiesen. Sie stehen nur im Kopfkommentar „vorgelagert zu prüfen“.
  - `RechnungUndTarif.lean:104 ff.` (`Kontext`, `pruefung`): Unmögliche Eingaben werden nur für die Fälle § 19 mit inländischem Leistenden und für `uebrigeEu` mit inländischem Leistenden abgefangen. `Fall.inland` mit `leistenderInland = false` oder `einfuhrVersand` mit beliebigem Wert läuft ohne Warnung durch und liefert Ergebnisse. Das widerspricht „unmögliche Eingaben → `none`“.
  - Befund (`site/befunde.md` im Zweig): Nur `steuerfrage_vorrang1` steht dort, `steuerfrage_vorrang2` (zweite Frage in `Fragen.lean`) fehlt. Der PR ist selbst unvollständig, und die Union in `caloon-int` hat den Eintrag nicht ergänzt (`grep` in `caloon-int:site/befunde.md`).
- Klasse 3:
  - `RechnungUndTarif.lean:89` (Modultabelle): Genannt werden `Fall.auslandErforderlich` und `pruefung`. Das sind Definitionen und keine Sätze. Der einzige echte Satz ist `widerspruchOhneErgebnis`. Das ist eine Entfaltung (`simp [pruefung …]`). Dasselbe gilt für `keinAbzugAusland` (Zeile 164: nur die Konstante `.nichtImInland` aus `pruefung`) und `keineVereinfachung` (Zeile 177: der Satz gleicht `mangelVoll` mit seiner Definition ab). Die Sätze `vorher` und `beideVorgaenge` sind brauchbar, stehen aber nicht in der Modultabelle. Der Gate-Test der Modultabelle könnte an den Namen von Definitionen scheitern.
  - Der Abs-1c-Teil: Die inländische USt-Erfassung des Empfängers (§ 19 Abs 1c Satz 1) ist eine Voraussetzung. Sie steht nur im Kommentar `/- … -/` ohne Eingabefeld. Der Satzname `paragraph19Abs1c` setzt sie still voraus.
  - Die SonstigerSatz-Liste (`normal | zehn | dreizehn`) kennt Jungholz/Mittelberg nicht. Nach § 10 Abs 4 Satz 3 greift Abs 4 nicht, wenn Abs 1a gilt. Bei `.nein` oder `.keine` kann aber Abs 4 gelten. Das ist nur als „Sondergebiet außerhalb des Modells“ vermerkt.
  - Die Kopfzeile sagt „außerhalb § 26a Abs. 4“, `vorrang` hat dafür keine Eingabe.
  - `Anlagen.lean` Mutationstest-Absatz: Er wurde auf „Vor Änderung …“ umgestellt. Nach der Änderung von `satzEinfuhr` und `satzLieferung` ist kein neuer Lauf nachgewiesen. Der Hauptagent muss prüfen, ob die Mutations-Ratchet hier greift.
- Klasse 4: `PLAN.md` hat eine eigene Überschrift „offene Prüfungen der Modellgrenzen“, die anderen PRs „weitere Modellgrenzen“. Die Union hat vermutlich zwei Abschnitte erzeugt. Der Doc-Kommentar zu `vorrang` sagt „Modellabweichung“, aber nicht, wovon.
- @key / @nicht-modelliert: Nur `vorrang` hat `@key p10/abs1a/satz1, satz2`. Die gesamte § 11- und § 19-Logik von `pruefung` ist ohne `@key`. Das ist hier ein „reiner Normverweis“-Fall, aber § 11 Abs 1 Z 2, 2a, Abs 1a, Abs 6 und § 19 Abs 1, 1c sind der eigentliche Inhalt des Moduls. Der Modulkopf behauptet mit „Rechnungsmerkmale“ mehr, als zugeordnet ist.
- Überschneidung: `Anlagen.satzEinfuhr` und `vorrang` rechnen dieselbe Satzentscheidung zweimal (`beideVorgaenge` beweist die Gleichheit für `.ja`). Das ist gewollt. Die PR-Beschreibung nennt die Aufrufer von `kleinbetrag` und `mangel` offen („Issue 1045“). Die Zeile ist richtig, aber das Ergebnis `none` bei `kleinunternehmer` trennt `pruefung` von den bestehenden Pfaden in `Rechnung.lean`.

Urteil: **größerer Fix nötig** (Fall Z 2a trennen, Eingaben für § 19-Abs-1-Satz-2-Ausnahmen und Abs-1c-Voraussetzung, Modultabelle und `befunde.md` korrigieren, `@key` für § 11 und § 19 setzen).

## #1203 Anzahlungen und Endrechnungen (Anzahlungsabgleich.lean)

Recht, geprüft gegen § 11 Abs 1 Z 4 Satz 1 und 2, § 12 Abs 1 Z 1 lit b, § 19 Abs 2 Z 1 lit a Satz 2:
- `rest` setzt nur Tranchen mit Zahlung vor Leistung ab (Teilentgelt „vor Ausführung vereinnahmt“) und verlangt eine ausgestellte Teilrechnung. Das passt zu Z 4 Satz 2. Unbezahlte Teilrechnungen bleiben stehen (im Doc-Kommentar so gesagt).
- `abzugsbeginn` verlangt Rechnung und Zahlung vor Leistung und nimmt den späteren der beiden Tage. Das entspricht lit b („wenn die Rechnung vorliegt und die Zahlung geleistet worden ist“). Eine Rechnung, die erst nach der Leistung eingeht, liefert `none`. Das ist im Doc-Kommentar als „allgemeine Prüfung nach Leistung“ ausgewiesen.
- `steuerschuld` (Voranmeldungszeitraum, Quartal gleich `(monat+2)/3*3`) stimmt mit Satz 2 überein („mit Ablauf des Voranmeldungszeitraumes“). Das Quartalsende nach dem Leistungsmonat ergibt `none` und im PR-Text „Verhältnis zu Satz 1 offen“. Das ist ehrlich.

- Klasse 1: keine.
- Klasse 2: keine eindeutige. Tageszwang: Eine Zahlung am Leistungstag gibt in `rest` und `abzugsbeginn` `none` (in `abzugsbeginn` über `p.lt leistung`). Das ist offen ausgewiesen („taggleiche Abfolge ohne Uhrzeit“, Fragen-Satz `praxis_Anzahlungsabgleich_grenze`).
- Klasse 3:
  - `Anzahlungsabgleich.lean:69` (`anzahlung_steuer_erhalten`): einziger Satz in der Modultabelle (Zeile 32). Er sagt `y + Σ Steuer = s`. Das folgt direkt aus `rest`. Ein Satz über `abzugsbeginn` oder `steuerschuld` fehlt. Beide sind nur durch `example` belegt.
  - `steuerbetrag` und `gepruefterRest`: Die Voreinstellung `(kaufmaennisch : Bool := false)` wählt still die Abrundung. Die Rundung ist doppelt zu #1183. `gepruefterRest` und `gepruefterBeginn` lehnen Belege ab (`none`), deren Steuer von der gewählten Rundungsmethode abweicht. Das Gesetz schreibt aber keine vor.
  - `rest` gibt nur `none`, wenn Netto vollständig abgesetzt ist, aber die Steuer nicht (`n = netto → s = steuer`). Das ist in der Beschreibung als „Centreste bleiben offen“ ausgewiesen. Es fehlt ein Beispiel dafür.
  - Die Anzahlungs-Tranchen laufen nicht über `Vorsteuer.abzug` (Pkw, Reverse Charge, Anteil). Das Modul sagt „alle sonstigen Voraussetzungen geprüft“ und stützt sich auf die Eingabe.
- Klasse 4: Die Zitatzeile (Z 4 Satz 2 „Auszug“) bricht mitten im Satz ab („… vor Ausführung der Lieferung oder sonstigen Leistung“). Der Gate-Vergleich genügt wohl, lesbar ist es nicht.
- Gemeinsame Dateien: `Fragen.lean` (zwei Sätze) und `befunde.md` (zwei Einträge) stimmen überein. Die Antwort „Ja … Ende des zweiten Quartals“ passt zu `steuerschuld .quartal ⟨2026,7,1⟩ ⟨2026,4,1⟩ = some ⟨2026,6,30⟩`. In `site/module.md` steht ein Eintrag. `stand`-Einträge fehlen für `p12` nicht (Diff geprüft: § 11 und § 12 und § 19 ergänzt).
- Überschneidung: Der Bezug auf #1182 stimmt. `Vorsteuer.lean` und `Rechnung.lean` führen Anzahlungen weiter als „nicht modelliert“. Bei der Integration sollte die Prosa dort nachgezogen werden.

Urteil: **mergen nach kleinem Fix** (Rundung aus #1183 verwenden, `kaufmaennisch` ohne Voreinstellung, mindestens ein weiterer Satz zu `abzugsbeginn`).

## #1208 Gemischte Steuersätze und Fremdwährung (Rechnungsbetraege.lean)

Recht, geprüft gegen § 11 Abs 1 Z 3 lit f Satz 2 bis 4, Abs 5, § 20 Abs 6:
- Die Umrechnungsarithmetik (`euro`, `euroCent`, `waehrungsausweis`) ist richtig (nachgerechnet: 101 Cent bei Kurs 2 je Euro ergibt Abrundung 50, kaufmännisch 51; Yen-Fall 16 000 Yen bei 160 Yen je Euro ergibt 100 Euro).
- § 20 Abs 6 Satz 3 (Tageskurs nur bei Beleg) ist mit `.tag false → none` umgesetzt.
- § 11 Abs 5 Satz 2 (Summenausweis bei Maschinen mit Satzangabe je Posten) ist in `passend` als Bedingung umgesetzt. Die zusätzliche Forderung getrennter Entgelte kommt aus Satz 1 und ist im Doc-Kommentar so benannt.

- Klasse 1: keine.
- Klasse 2:
  - `Rechnungsbetraege.lean:106 ff., :115` (`waehrungsausweis`, `guard (a = erwartet)`): § 11 Abs 1 Z 3 lit f Satz 4 sagt, dass sich der Vorsteuerabzug „nach dem in Euro angegebenen oder jenem Betrag in Euro“ bemisst, der sich nach der ausgewiesenen Methode ergibt. Das Modell liefert bei abweichendem Eurobetrag `none`, nicht den angegebenen Betrag. Der Satz steht aber im `@nicht-modelliert` (Zeilen 18 bis 22, `litf/satz4`). Dort wird ausgeklammert, was die Funktion im Kern entscheidet. `none` vermischt „Mangel“, „unplausibel“ und „nicht geregelt“.
  - `Rechnungsbetraege.lean:77` (`bezug`): Die Funktion bestimmt das Referenzdatum nach § 20 Abs 6 Satz 1 und trägt dafür `@key p20/abs6/satz1`. Sie wird aber nirgends verwendet. `Kurs.bmfMonat` und `.letzterEZB` tragen kein Datum und werden nicht gegen den Zeitraum geprüft. Der Satz 1 („Durchschnittskurs für den Zeitraum“) ist damit nur zitiert. Der Parameter `rcNachLitB` bezieht sich auf § 19 Abs 2 Z 1 lit b Satz 2 (Reverse Charge) und hat dafür keinen `@key`. Der Satz ist weder im Doc-Kommentar noch im Befund erklärt.
  - `Rechnungsbetraege.lean:54` (`passend`): Das Ergebnis `false` wirkt wie „nicht zulässig“. Es heißt aber nur „weicht von der gewählten Rundungsannahme ab“. Die Methode ist laut Kopf eine Modellannahme. Für ein Ergebnis ohne Rechtsfolge ist ein Bool irreführend. Ein Typ mit „passt zur Annahme / passt nicht / offen“ wäre ehrlich.
  - `Rechnungsbetraege.lean:107`: `einheitenJeHaupt : Nat := 100` ist eine stille Voreinstellung für Fremdwährungen. Der Doc-Kommentar der Funktion nennt sie nicht. Die Befunde („Bei Yen eine Untereinheit je Haupteinheit angeben“) verlagern das in die Prosa.
- Klasse 3:
  - `Rechnungsbetraege.lean:40` (`gerundet`) ist eine Kopie von `Steuersatz.steuerKaufmaennisch` (#1183). Die Begründung („Kompatibilität ohne Abhängigkeit vom offenen PR“) entfällt nach der Integration. `Centregel` (Zeile 101) und der Bool-Schalter `kaufmaennisch` (Zeilen 42 und 54) sind zwei Darstellungen derselben Wahl im selben Modul.
  - `Rechnungsbetraege.lean:134` (`tageskurs_ohne_nachweis`): reine Entfaltung (`simp [euro]`). Das ist die Konstante `none` für `.tag false`. Der Fragen-Satz `praxis_Rechnungsbetraege` ist derselbe Satz mit festen Zahlen. Die Frage („Reicht beim Tageskurs die bloße Angabe …?“) ist damit nicht aus dem Gesetz abgeleitet, sondern aus der Definition. `maschine_braucht_positionen` (Zeile 66) ist ebenfalls eine Entfaltung. Die Modultabelle (Zeile 32) enthält nur diese beiden. Es gibt keinen Satz zur Rundung oder zur Umrechnung (nur `example`).
  - `Fragen.lean`: `praxis_Rechnungsbetraege_grenze` („Ja, für diese einzelne Position“) beweist `passend … = true` für eine Eingabe, die per Parameter `kaufmaennisch := true` gewählt ist. „Ja“ klingt nach einer rechtlichen Zulässigkeit. Gemeint ist: im kaufmännischen Modell.
  - Kein Docstring bei `Posten`, `gruppe`, `Ausweis`, `Kurs`, `Centregel`, `vorKurs` (außer `vorKurs`).
- Klasse 4: Die Zitatzeile in Zeile 13 bricht nach „Anwendung einer“ ab. Die Modulköpfe haben keine Leerzeilen vor `## Rechtsprechung` und `## Befunde`. Der Befundtext ist 1:1 der PLAN-Eintrag.
- Überschneidung: `gerundet` ist doppelt zu #1183. Das PR nennt #1183 richtig („Bei Übernahme von #1183 bietet sich …“). `Rechnung.lean` kennt `kleinbetrag` und den Satz 400 Euro, der nicht verknüpft wird.

Urteil: **größerer Fix nötig** (Satz 4 und Abweichung als eigener Ausgang statt `none`, `bezug` entweder anbinden oder aus `@key` nehmen, `gerundet` auf #1183 umstellen, Sätze über Rundung und Umrechnung statt Entfaltungen).

## #1210 Belegformen: Berichtigung, E-Rechnung, Gutschrift, Fahrausweis (Belegformen.lean)

Recht, geprüft gegen § 11 Abs 2, 7, 8, 9, 10:
- `gutschrift` (Abs 7 Satz 3, Abs 8 Z 1 bis 4): Wirkung nur im unbestrittenen Umfang. `steuer < bestritten` gibt `unplausibel` und wird nicht still gekürzt. Das ist richtig.
- `abzugstage`: Die beiden Lesarten (Rückwirkung nach Senatex und Verwaltungslesart nach Rz 1828) stehen als Paar `vergleich ursprung korrektur` nebeneinander. Das entspricht der Hausregel „Spannung mit beiden Sichten“. Die UID-Grenze 10 000 Euro brutto (`uidGrenze`) und das Datumspaar im Fragen-Satz `praxis_Belegformen_grenze` stimmen mit dem Beispiel überein.
- `ticket`: Abs 9 (Ausstellungsdatum, Name und Anschrift des Beförderers, Entgelt und Steuer in einer Summe, Steuersatz) und Abs 10 (Bescheinigung über den Inlandsanteil mit Steuersatz) sind sinngemäß umgesetzt.

- Klasse 1: keine.
- Klasse 2:
  - `Belegformen.lean:47 bis 50` (`elektronisch`): `some false` heißt hier „keine Rechnung“. Es wird zurückgegeben, wenn `zustimmung`, `lesbar`, `digitalAusgestellt`, `digitalEmpfangen` oder `aufbewahrungSiebenJahre` fehlt. Das ist ein Umkehrschluss auf mehreren Ebenen. Satz 3 („gilt auch … sofern der Empfänger zustimmt“) und Satz 4 (Begriff der elektronischen Rechnung) sagen nicht, dass eine Urkunde ohne Zustimmung oder in Papierform keine Rechnung ist. Sie ist dann nur keine *elektronische* Rechnung im Sinne von Abs 2 Satz 3 und möglicherweise eine Rechnung nach Satz 1. Außerdem ist die siebenjährige Gewährleistung (Satz 11) eine Pflicht in die Zukunft und nicht Voraussetzung der Rechnungseigenschaft nach Satz 5. Richtig wäre `none` oder ein eigener Ausgang „keine elektronische Rechnung / nicht geregelt“.
  - `Belegformen.lean:69` (`ticket`): `false` heißt „kein Fahrausweis-Beleg nach Abs 9/10“, wird aber als Bool ohne Hinweis geliefert. Abs 9 sagt „gelten als Rechnungen, wenn“, eine hinreichende Bedingung. Ein Fahrausweis, der Abs 9 nicht erfüllt, kann nach Abs 1 oder 6 trotzdem eine Rechnung sein (bis 400 Euro). Der Docstring lautet nur „Gesetzesbezug.“.
  - `Belegformen.lean:74 bis 79` (`selbstabrechnung`): `{u with anUnternehmer := true, vorsteuerabzugsrecht := true}` setzt zwei Tatsachen still fest. Das erzwingt die UID des Leistenden (`uidLeistender`, siehe Beispiel `… = some .unwirksam`). Das ist eine stille Wahl im Doc-Kommentar „Die Angaben … sind vorgeprüft“. Das erste `guard` gibt `none`, wenn der Aussteller Kleinunternehmer ist. Das Modell hat aber `berechtigt` als eigenen Parameter für Abs 8 Z 1. Beide Prüfungen sollten sich nicht überlappen.
  - `E-Rechnung-UStV` (§ 1, NOR40188444): Die neue Stand-Datei und der `@key 20003090/p1` (Zeile 45) sind nicht gegen den Verordnungstext geprüft (siehe „Nicht geprüft“). Die Pfadliste (`verlaesslicheKontrolle`, `usp`, `peppol`, `qualifizierteSignatur`, `qualifiziertesSiegel`, `edi`) bildet nach Auskunft des PR-Textes die Verordnung ab. Das ist offline nicht belegt.
- Klasse 3:
  - `Belegformen.lean:122` (`widerspruch_gutschrift_teil`): einziger Satz der Modultabelle, nur eine Entfaltung von `gutschrift` (`simp [gutschrift …]`). Zu `abzugstage`, `elektronisch` und `ticket` gibt es keine Sätze, nur `example`. Die wichtigste Aussage des Moduls (die zwei Lesarten stehen nebeneinander und widersprechen sich genau im Berichtigungszeitpunkt) hat keinen Satz.
  - `.erstmalsSteuer → vergleich b b`: Hier fehlt die Spannung. Wer erstmals Steuer ausweist, hat nach beiden Lesarten den Berichtigungszeitpunkt, aber der Fall ist ohne Quelle (weder Rz 1828 noch Senatex nennen ihn ausdrücklich) und im Modul als sicher behandelt. Dasselbe gilt für `.uidEmpfaenger` unter 10 000 Euro: `vergleich a a` (keine Berichtigung nötig) ist richtig, aber ein `vergleich` mit gleichen Seiten ist eine Behauptung, keine Spannung.
  - `abzugstage`: Der Parameter `spezifischVollstaendig` ist eine unerklärte Bool-Eingabe (nur im Kopf angedeutet).
  - Die Rechtsprechungsabschnitte (VwGH Ro 2015/15/0039 und Ro 2015/15/0016 „Rn 11–12“) enthalten Aussagen („zeigt den Rückbezug“, „den Berichtigungszeitpunkt“) ohne Kennzeichnung als Anwendung und ohne Rechtssatz-Nummer. Der Wortlaut ist offline nicht belegt.
- Klasse 4: Der Abschnitt „Weitere Bezugspunkte“ hat eine Leerzeile mitten in der Liste. Die Zitatzeile bricht nach „dem in ihr enthaltenen“ ab. Der Docstring „Gesetzesbezug.“ bei `ticket` sagt nichts.
- @key / @nicht-modelliert: 22 `@key` laut PR. Abs 2 Satz 6 bis 10 und Abs 7 Satz 1 und 2 stehen als `@nicht-modelliert`. Satz 9 und 10 (Aufbewahrung von Durchschriften) sind damit ausgeklammert, aber der Parameter `aufbewahrungSiebenJahre` in `elektronisch` führt Satz 11 als Bedingung und nennt Satz 9 nicht. Die Zuordnung ist stimmig, aber der Parameter vermischt beide Pflichten.
- Gemeinsame Dateien: `Fragen.lean` (zwei Sätze), `befunde.md` (zwei Einträge), `PLAN.md`, `module.md`, `stand/E-Rechnung-UStV-20003090.json` und `quellen/richtlinien/bmf-findok.json` (Eintrag für Rz 1828 mit `Belegformen.lean`) sind vorhanden. Der Findok-Eintrag ist als Verwaltungsebene gekennzeichnet.
- Überschneidung: `Rechnung.kleinbetrag`, `Rechnung.uidGrenze` und `Rechnung.ordnungsgemaess` werden wiederverwendet. Gut. Die Verwaltungslesart (Rz 1828) liegt im Modul `Vorsteuer.lean` als Prosa. `abzugstage` rechnet sie nicht mit dem `Vorsteuer.abzug` zusammen. Eine Berichtigung führt dort weiter zu `rechnungMangelhaft`.

Urteil: **mergen nach kleinem Fix** (`elektronisch` und `ticket` auf `Option` oder eigenen Ausgang umstellen, Satz zu `abzugstage` ergänzen, stille Tatsachen in `selbstabrechnung` als Eingabe führen).

## Querbefunde über die Gruppe

1. **Rundung dreifach:** `Steuersatz.steuerKaufmaennisch` (#1183), `Anzahlungsabgleich.steuerbetrag` (#1203), `Rechnungsbetraege.gerundet` und `Centregel` (#1208), dazu `ratenAnteil` mit Abrundung (#1182). Eine Schnittstelle für alle (etwa eine `Rundung`-Eingabe mit `abschneiden` und `kaufmaennisch`, Voreinstellung offen) ist nötig. Bool-Voreinstellungen `kaufmaennisch := false` (#1203, #1208) wählen still die Abrundung.
2. **Modultabellen:** In mehreren PRs stehen Entfaltungen oder Definitionen als Schlüsselsätze (#1199: `Fall.auslandErforderlich`, `pruefung`; #1203, #1208, #1210: je ein Satz, der nur die Definition abwickelt).
3. **Gemeinsame Dateien:** In `caloon-int` fehlt der Eintrag `steuerfrage_vorrang2` in `site/befunde.md` (#1199). Die PLAN-Abschnitte „weitere Modellgrenzen“ und „offene Prüfungen der Modellgrenzen“ sollten zu einem Abschnitt werden.
4. **Prosa, die mit der Integration falsch wird:** `Vorsteuer.lean` (Anzahlungen „nicht modelliert“), `Rechnung.lean` (Anzahlungen und Endrechnungen), `Steuersatz.lean:59` („§ 11 Abs 5 und § 20 nicht modelliert“).

## Nicht geprüft

- Wortlaut von E-Rechnung-UStV § 1 (NOR40188444): fehlt im Zwischenspeicher (`saetze.py`: „Bezeichnung unbekannt“). Weder die Pfadliste noch der Stand-Hash `sha256:94734d2e…` (Datei `stand/E-Rechnung-UStV-20003090.json`, Stand 2026-12-20) sind geprüft.
- Wortlaut und Randnummern der Rechtsprechung: EuGH Senatex C-518/14 (Rn 35–43), Barlis C-516/14 (Rn 43–46), Terra Baubedarf C-152/02, BUPA C-419/02, Koninklijke Ahold C-484/06, Wetherspoon C-302/07; VwGH Ro 2015/15/0039, Ro 2015/15/0016 (Rn 11–12), Ro 2019/13/0030. Keine eigenen Abfragen (Vorgabe).
- UStR-Texte (Rz 1819, 1828 und Verweise auf Findok-Links in den PR-Texten): nur soweit im Repo-Register `quellen/richtlinien/bmf-findok.json` vorhanden; nicht gegen Findok geprüft.
- Aufbau und Wortlaut der Anlage 3 und Anlagen-Ziffern (`Zuordnung.gueltig`, `Anlage.drei.hatZiffer 13`).
- Ob die neuen `@key`/`@nicht-modelliert`-Zuordnungen die Stellenprüfung (`tools/stellen.py`) bestehen. Das ist Sache des Gates.
- Alle Beweise (kein Build). Insbesondere `ratenabzug_voll`, `keineVereinfachung`, `anzahlung_steuer_erhalten` (mehrfaches `split … <;> simp_all <;> try contradiction`, anfällig gegen Änderungen) und die `decide`-Beispiele wurden nur gelesen, nicht gebaut.
- Ob Satznamen projektweit eindeutig sind: per `git grep` auf `caloon-int` für `vorher`, `beideVorgaenge`, `keineVereinfachung`, `widerspruchOhneErgebnis`, `keinAbzugAusland`, `anzahlung_steuer_erhalten`, `widerspruch_gutschrift_teil`, `maschine_braucht_positionen`, `tageskurs_ohne_nachweis` je genau ein Treffer. Die Namen `vorher` und `beideVorgaenge` sind sehr allgemein und stehen im Namensraum `UStG.Anlagen`.
