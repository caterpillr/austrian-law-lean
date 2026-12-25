# Review 25. 12. 2026: Straßengesetze Steiermark, Oberösterreich, Tirol (Pflichten, Enteignungsverfahren)

Geprüft: `AustrianLawLean/StmkStrG/Pflichten.lean`, `OoeStrG/Pflichten.lean`, `TirStrG/Pflichten.lean`, `TirStrG/Enteignungsverfahren.lean`,
`Fragen/StrassenPflichten.lean`, die Änderungen an den Nachbarmodulen. Verfahren: erst eigene Antworten aus Gesetzestext und Signaturen,
dann Vergleich mit dem Modell. Judikatur wiederholt: `LStG Tir §65` (4 Treffer), `LStVwG Stmk 1964 §26` (3), `LStG OÖ 1991 §21` (2).
Aus den als wirkungslos vermerkten Abschnitten nachgelesen: Stmk §§ 57 bis 61, OÖ §§ 39 bis 42 und Art II, Tir §§ 55, 64, 67, 68, 77 bis 84.
Die Trefferzahlen und die Wortlaute der drei wiederholten Abfragen stimmen. Kein Fund der Klasse 1.

## Klasse 2: sachliche Widersprüche

1. **Tirol, Privatstraße** (`Fragen/StrassenPflichten.lean` 46–55, `frage_tir_tagestarif`). Nach § 1 Abs 1 lit b gilt das Gesetz für private
   Straßen nur „nach Maßgabe des 13. und des 15. Abschnittes“. § 57 steht im 10. Abschnitt: Für eine Privatstraße setzt er keine Tarifgrenze,
   die Antwort „Nein“ ist falsch. Vorschlag: „öffentliche Privatstraße“ (oder „öffentliche Straße“) und „Benutzungsgebühr“ (nicht Maut)
   sagen; im Kopf von `TirStrG/Pflichten.lean` den Geltungsbereich nennen.
2. **Tirol, Umsatzverlust** (`frage_tir_umsatz`; `Enteignungsverfahren.lean` 40, Befund). § 65 Abs 1 lit b schließt nicht „Umsatzverlust“ aus,
   sondern nur nicht unmittelbar Verursachtes. VwGH Ra 2021/06/0164 betrifft befürchtete Einbußen durch die Straßenverlegung, die auch ohne
   Entziehung eingetreten wären. Verliert jemand Umsatz, weil gerade die enteignete Fläche (etwa die Kundenparkplätze) fehlt, ist die Frage
   offen. Der Satz `frage_tir_umsatz` beweist nur, dass ein vom Aufrufer als nicht unmittelbar markierter Posten nicht zählt. Vorschlag:
   Antwort „Nur, wenn er unmittelbar durch die Enteignung verursacht ist; Einbußen, die auch ohne Enteignung eingetreten wären, nicht“;
   Befund ebenso; Frage mit beiden Fällen (`unmittelbar := true/false`).
3. **Tirol, Befund zur Vergütung** (`TirStrG/Pflichten.lean` 38): „Nur die Gräben und Sickergruben werden vergütet“. Falsch: § 54 Abs 2
   (Schutzanlagen) und § 58 Abs 4 (Vorarbeiten) geben ebenfalls Vergütung; der genannte Satz sagt `.graeben ∨ .schutzanlage`. Vorschlag:
   „Von den Duldungen der §§ 53 und 54 werden nur Gräben, Sickergruben und Schutzanlagen vergütet“; Satz umbenennen.

## Klasse 3: überzogen, nicht mitbewiesen, fehlende Voraussetzung

4. **`ersatz_nach_sechs_wochen`** (`StmkStrG/Pflichten.lean` 277–288). Die dritte Behauptung verlangt
   `Datum.le ⟨2020,3,22⟩ (e.plusTage 42) = false`, gilt also nur für Fristen, die vor dem 22. 3. 2020 endeten, für keinen heutigen Antrag.
   Docstring und Befund sagen „außerhalb der COVID-19-Zeit“. Vorschlag: Hypothese `e.le ⟨2020,4,30⟩ = false ∨ …plusTage 42 < 22. 3. 2020`
   (so, wie die Funktion verzweigt) und ein Beispiel 2026 über den Satz.
5. **`@key` ohne Modell** (`StmkStrG/Pflichten.lean`): `p26/abs1` deckt Satz 2 (Schneezäune, Vorkehrungen), `p26/abs2` die Sätze 1
   (Duldung der Einwirkungen) und 2 (Kotfänger). Nichts davon ist modelliert, auch nicht im Modul `Anrainer`. Die Duldungspflicht ist die
   wichtigste Anrainerpflicht des Paragraphen. Vorschlag: modellieren oder je Satz mit `@key …/satzN` bzw. `@nicht-modelliert` führen.
   Ebenso `p25/abs5` (Satz 2, Kosten), `TirStrG` `p56/abs5` (Sätze 1 und 2: Freigabe, Vorauszahlung), `p57/abs8` (Satz 3: Höchstsätze Anhang II;
   steht auch nicht unter „Nicht modelliert“), `p71/abs3` (Erwerb schon mit Rechtskraft; `ausuebungMoeglich` verlangt Zahlung).
6. **`entschaedigungFuerDuldung`, `einackernVerboten`** (`OoeStrG/Pflichten.lean` 130, 141) und **`pflanzenBeseitigen`, `zwangsweiseEinstellen`**
   (`TirStrG/Pflichten.lean` 242, 91) sind Konstante bzw. Identität (AGENTS.md: kein Modell). `schneezaun_schaden_wird_verguetet` und
   `frage_ooe_schneezaun` stützen sich auf die Konstante. Vorschlag: Funktion über Art der Duldung und Schadensfolge
   (`.nein` für Abfluss/Schnee/Zaun an sich, `.ja` für Schaden durch Vorkehrung); die Identitäten streichen oder mit den Voraussetzungen
   (Vorarbeiten; Arbeiten ohne Bewilligung/Anzeige nach § 51 Abs 3 Satz 1) versehen.
7. **Fehlende Voraussetzungen:**
   * `beseitigungsBehoerde`: § 24 Abs 3 verlangt einen „durch vorschriftswidriges Verhalten herbeigeführten Zustand“; keine Eingabe.
   * `sprengungGestattbar`: „in der Nähe von Straßen“ fehlt; abseits der Straße kommt `nein` heraus.
   * `zwangsweiseEinstellen`: nur Gefahr im Verzug; bei bewilligten oder angezeigten Arbeiten muss `nein` herauskommen.
   * `restEinloesen` (OÖ § 36 Abs 3) und `restEnteignen` (Tir § 63 Abs 5): „Enteignung eines Teiles“ fehlt (Abs 6 hat diese
     Voraussetzung nicht; getrennt führen).
   * `uebereinkommenZulaessig`: § 69 Abs 2 lit a gilt nur bei Einräumung des Eigentums; die Enteignung einer Dienstbarkeit am ganzen
     belasteten Grundstück verlangt im Modell fälschlich die Zustimmung.
   * `verlaengerungZulaessig`: Antrag des Straßenverwalters fehlt; wiederholte Aufrufe mit verlängertem `fristEnde` erlauben zusammen mehr als
     drei Jahre („um höchstens drei Jahre“). Eingabe: ursprüngliches Fristende.
   * `streifenBenuetzen`: „zeitweilig“ und der Zweck (Schotter, Aushub, Material) fehlen.
8. **`ja`, wo der Text nur eine notwendige Bedingung nennt:** `eigentumEnteignungZulaessig .nein = .ja` (§ 63 Abs 3 „nur zulässig, wenn
   der Zweck nicht …“; die übrigen Schranken sind nicht geprüft), `tarifZulaessig … = .ja` (§ 57 Abs 5, 8 und Genehmigung nicht geprüft),
   `zulaessigFuerPrivatstrasse false _ = true`, `diskriminierungsfrei` (Abs 2 ausgelassen). Vorschlag: `.offen` bzw. Namen wie
   `tarifGrenzeEingehalten`, `anderesRechtSchliesstEigentumAus`, `privatstrasseSperre`. Ebenso `beseitigungDurchEnteignung` (§ 35 Abs 3 ist
   eine Kann-Enteignung nach Abs 1 sinngemäß). `antragFormgerecht` (OÖ) prüft nur den Einigungsversuch, nicht Unterlagen und Alter der
   Auszüge: umbenennen (`einigungsversuchGlaubhaft`).
9. **`wirktGegen`** (§ 72): `false` ohne Anmerkung heißt dem Namen nach „Enteignung wirkt nicht gegen ihn“. Der Text sagt nur, was die
   Anmerkung bewirkt; der Erwerb selbst tritt nach § 71 Abs 3 mit Rechtskraft ein. Ergebnis `Option`/`.offen` außerhalb des Falls.
10. **§ 66 Abs 5 mit dem Stichtag des § 71:** `zahlungRechtzeitig` trägt `@key p66/abs5`, liefert aber vor dem 6. 5. 2025 `none`, obwohl
    § 66 seit 1. 4. 1989 gilt. Eigene Funktion oder Stichtag als Eingabe der Vorschrift.
11. **Höchst- und Rückwärtsfristen still ohne Verschiebung:** `verhandlungFristgerecht` (Tag 29 nach Ende der vier Wochen am Sonntag: `false`)
    und `bekanntmachungRechtzeitig` (§ 58 Abs 2); im selben Gesetz führt `anzeigeRechtzeitig` (§ 51 Abs 1) die Rückwärtsfrist an freien
    Tagen als `offen`. Angleichen oder die Lesart mit Gegenlesart nennen.
12. **§ 57 Abs 9** (`Fahrzeugeinsatz`): Die erste Art nennt Bergwacht, Wasserwacht, Forst- und Jagdschutz nicht (lit a umfasst sie bei
    Dienstfahrten); ein Aufrufer wählt `sonstige` und erhält „nicht befreit“. Dass „auf Einsatzfahrten“ für die ganze lit b gilt, ist eine
    Lesart und nicht genannt.
13. **`entschaedigungCent`** (OÖ § 37 Abs 2): `max` ist als Lesart genannt, aber ohne Satz zum Unterschied; die Gegenlesart (Wohnungswert
    ersetzt nur den Wohnungsposten, Umzugs- und sonstige Nachteile kommen dazu) kann höher sein.

## Klasse 4: Unschärfen

* VwGH 1320/78 verlangt zwei Dinge: Maßnahme „nach der Einrichtung des Weges“ und ab dem 26. 8. 1963. `ableitungZulaessig` führt nur das
  zweite; er erging zum Zustimmungsgebot, die Übertragung auf das Jauche-Verbot ist auch eine Analogie.
* `behoerde27 false = .landesregierung` erfasst Zufahrtstraßen (§ 7 Abs 1 Z 2a), die § 27 Abs 1 nicht nennt (Wortlautfrage); der Docstring
  zu § 24 Abs 3 nennt unter Z 1 bis 3 die Zufahrtstraßen nicht.
* `verhandlungFristgerecht`: § 47 Abs 1 gilt nur für Neuanlage, Verlegung, Umbau der Straßen nach § 7 Abs 1 Z 1 bis 4; nicht genannt.
* `anschlussKosten` (OÖ § 20 Abs 5): Vorbehalt „§ 15 Abs. 1 bleibt unberührt“ fehlt im Docstring.
* `faelligkeitErhaltung`: Ende am Jahrestag zählt als „nicht länger als ein Jahr“ (bei Zählung beider Tage ein Jahr und ein Tag); als
  Lesart nennen.
* `auszugAktuell`: Auszug nach dem Antrag ergibt `ja` (unmögliche Eingabe).
* `beideGebuehren = true` heißt „zulässig“, der Name sagt das Gegenteil.
* `@nicht-modelliert 10000313/p35/abs1` begründet mit „Aufzählung“; Satz 3 (Enteignung nur nach Maßgabe der Bewilligung nach § 32) ist eine Regel.
* Tir §§ 59 und 60 stehen weder im Prüfblatt noch unter „Nicht modelliert“ (§ 59: Duldung des Betretens).

## Bestätigt

Fristbeispiele (2. 3. + sechs Wochen, Auszug drei Monate, § 69 Abs 4, § 71 Abs 1), 14/28 Tage § 47, 4 m und 50 m, Tarifgrenzen des § 57
Abs 6 und 7, § 38a Abs 2, § 62, § 65 Abs 3, 5, 6, § 66 Abs 3 und 4, § 69 Abs 2 bei Eigentum, § 71 Abs 2 und 4, die Stichtage nach dem
Prüfblatt. In den gelesenen Schluss- und Übergangsbestimmungen keine übersehene Altfallregel für die modellierten Paragraphen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Tirol, Privatstraße | Frage auf „öffentliche Privatstraße“ und „Benützungsgebühr“ gestellt, Geltungsbereich im Kopf von `TirStrG/Pflichten.lean`. |
| 2 Tirol, Umsatzverlust | Frage, Befund im Modulkopf und auf der Befundseite auf unmittelbar Verursachtes beschränkt; Frage rechnet beide Fälle. |
| 3 Befund zur Vergütung | Befund berichtigt, Satz in `graeben_und_schutzanlagen_verguetet` umbenannt. |
| 4 `ersatz_nach_sechs_wochen` | Hypothese so gefasst, wie die Funktion verzweigt. |
| 5 `@key` ohne Modell | `@key` je Satz, die übrigen Sätze unter „Nicht modelliert“. |
| 6 Konstante und Identitäten | Ersetzt durch `vergueteterSchadenCent` bzw. um die Voraussetzungen ergänzt; das Einackern-Verbot steht jetzt in `pfluegenZulaessig`. |
| 7 Fehlende Voraussetzungen | Alle genannten Funktionen haben die Voraussetzung als Eingabe; § 63 Abs 6 läuft über dieselbe Eingabe „Teil oder Belastung“. |
| 8 `ja` aus notwendiger Bedingung | `.offen` bzw. umbenannt (`tarifGrenzeEingehalten`, `tatbestandAbs3`, `einigungsversuchGenuegt`, `ohneMerkmalNachAbs4`, `uebereinkommenNichtAusgeschlossen`). |
| 9 `wirktGegen` | Außerhalb des Falls `offen`. |
| 10 § 66 Abs 5 | Eigene Funktion `ausgleichRechtzeitig` mit dem Stichtag von 1989. |
| 11 Fristen am freien Tag | `verhandlungFristgerecht` und `bekanntmachungRechtzeitig` geben dort `offen`. |
| 12 § 57 Abs 9 | Wachen in lit a ergänzt; Fahrzeuge der lit b ohne Einsatz `offen`. |
| 13 `entschaedigungCent` | Gegenlesart als Satz `additive_lesart_nie_niedriger`. |
| Klasse 4 | Alle Punkte in Docstrings, Namen und „Nicht modelliert“ nachgezogen; §§ 59, 60 Tirol unter „Nicht modelliert“. |
