# Review: Steiermärkisches Volksrechtegesetz, Gemeindeteil (§§ 116 bis 186)

Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst eigene Antworten und Grenztage aus Gesetzestext und Fragen, dann
Modell und Docstrings. Quellen: gespeicherte Gesamtfassung (29. 12. 2026), gespeicherte frühere Fassungen und Rechtssätze. Keine Abfragen
im RIS, kein Build (nur gelesen).

Stimmig: die neun Antworten im Ergebnis, die Schwellen (30, 15, 10.000, Aufrundung), die Grenztage, die wörtlichen Zitate der zitierten
Rechtssätze, die „…“-Zitate der Normen (nur Großschreibung am Anfang weicht bei dreien ab). Von den als „no effect“ geführten Stellen
§§ 132, 176 und 183 nachgelesen: Sie ordnen Pflichten ohne Zahl oder Bindungsregel an, die Einordnung ist vertretbar (zu § 159 siehe F8).

## Klasse 1: falsches Rechtsergebnis

### F1. Volksabstimmung auf Verlangen der Bürger bis 31. August 2025 fehlt

`AustrianLawLean/StmkVolksrechteG/GemeindeAbstimmung.lean`: `abstimmungFindetStattAb`, Abschnitt `## Geltungsbeginn`.

§ 195 Abs 12: Mit 1. September 2025 traten die Zeile ‚IX. Initiative mit nachfolgender Volksabstimmung (Art. 78 Abs. 2 L-VG) – §§ 124 bis
129‘ und der IX. Abschnitt außer Kraft. Art 78 Abs 2 L-VG ist seither entfallen. Die §§ 124 bis 129 galten also bis 31. August 2025
(§ 124 `LST40009092`, § 127 zuletzt `LST40009095` ab 14. Oktober 2005). Ihr Text ist nicht gespeichert und wurde hier nicht gelesen; schon
die Überschrift nennt einen zweiten Weg zur Volksabstimmung in der Gemeinde.

`abstimmungFindetStattAb ⟨2010, 1, 1⟩ false .ja .nein = some .nein` sagt für diese Zeit sicher „keine Volksabstimmung“. Weder Modulkopf
noch Prüfblatt erwähnen die §§ 124 bis 129.

**Korrektur:** Ohne gleichzeitigen Beschluss und mit `stichtag` vor dem 1. September 2025 `none` (oder `some .offen`) liefern; Grenzbeispiel
31. 8. / 1. 9. 2025. §§ 124 bis 129 unter `## Geltungsbeginn` und `## Nicht modelliert` und im Prüfblatt nennen. In
`frage_stmk_abstimmung_erzwingen` (`Fragen/VolksrechteSteiermarkGemeinde.lean`) „seit 1. September 2025“ ergänzen.

## Klasse 2: zu sicher, fehlende Voraussetzung

### F2. Fehlende Adresse wird wie Anonymität behandelt

`Versammlung.lean`: `eingabeZuBehandeln`, `beschwerdeZuBehandeln`, `stmkvolksrechteg_anonym_nie`.

§ 181 Abs 2 und § 185 Abs 2 verlangen „Name und Adresse“; die Rechtsfolge „nicht zu behandeln“ nennt der Text nur für anonyme Eingaben und
Beschwerden (und Eingaben ohne erkennbares Begehren). Gegenbeispiel: unterschriebene, persönlich abgegebene Beschwerde mit Namen, aber ohne
Adresse. Sie ist nicht anonym; das Modell sagt sicher `.nein`. Für den gleich gebauten Fall ‚allgemeiner Art‘ gibt das Modul richtig
`.offen`.

**Korrektur:** Zwei Eingaben (`anonym`, `nameUndAdresse`): anonym → `.nein`, nicht anonym und unvollständig → `.offen`. Lesart in den Kopf,
Satz und Frage auf `anonym` umstellen.

### F3. Bauprojekt-Rechtssatz ohne die Voraussetzung „Bauprojekt“

`GemeindeBefragung.lean`: `befragungGegenstandZulaessig`, `fertig_genehmigtes_projekt`.

Der Rechtssatz (LVwG 41.18-3300/2016) spricht von „einer Volksbefragung über ein Bauprojekt“. Die Funktion hat dafür keine Eingabe: Jeder
Gegenstand mit `alleBeschluesseGefasst = .ja` und `bescheideRechtskraeftig = .ja` ist sicher unzulässig, etwa eine künftige Frage der
Vollziehung (§ 155 Abs 1), zu der schon Beschlüsse und Bescheide vorliegen.

**Korrektur:** Eingabe `bauprojekt : Wertung` in die Konjunktion unter `nicht` aufnehmen.

## Klasse 3: Prosa geht weiter als der Beweis

### F4. Befund ‚Bauprojekt‘

`GemeindeBefragung.lean`, `## Befunde`: „hilft auch die nötige Zahl an Unterschriften nicht“. `fertig_genehmigtes_projekt` enthält keine
Unterschriften, und `befragungVerlangt` liest die Zulässigkeit nicht. **Korrektur:** „ist der Gegenstand unzulässig, unabhängig von den
Unterschriften (diese prüft `befragungVerlangt` getrennt)“.

## Klasse 4: kleinere Unschärfen

* **F5.** `ergebnisRichtigzustellen w := w` (`GemeindeAbstimmung.lean`) ist eine Identität und trägt `@key p153/abs2`. Entweder als
  `@nicht-modelliert` führen oder die Rechtsfolge in einem eigenen Ergebnistyp ausdrücken.
* **F6.** `Initiative.lean`, `## Rechtsprechung`: „dieser beiden Erkenntnisse“; LVwG 41.9-4709/2024 ist ein Beschluss. „Entscheidungen“.
* **F7.** `ergaenzungZulaessig` trägt `@key p158/abs3` und verweist auf LVwG 41.8-4015/2014, das zu §§ 119 Abs 3 und 121 Abs 2 erging. Für
  § 158 Abs 3 als **Analogie** kennzeichnen (bisher steht das nur für den Fristbeginn als Lesart da).
* **F8.** Prüfblatt: § 159 (mit Abs 2, Inhalt der Verordnung) gilt als ohne Wirkung, der gleich gebaute § 137 Abs 2 ist als
  `verordnungVollstaendig` modelliert. Ergänzen oder begründen.
* **F9.** `befragungsantragVollstaendig`: ein `begruendung` steht für zwei Erfordernisse (Antrag § 156 Abs 1, Listen § 157 Abs 3 lit c).
  Zwei Eingaben.
* **F10.** `initiativeEinspruchZulaessig`: Ein Einspruch des Zustellungsbevollmächtigten nach der Zustellung, aber vor der Verlautbarung,
  ergibt `.nein`; `ergaenzungNachEinspruchZulaessig` gibt für das verfrühte Einbringen `.offen`. Angleichen oder als Lesart nennen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| F1 | `abstimmungFindetStattAb` gibt ohne Beschluss vor dem 1. September 2025 `none`; §§ 124 bis 129 im Kopf und unter „Nicht modelliert“; Frage nennt den Stichtag. |
| F2, S3 | Eingabe `anonym` getrennt von Name und Adresse; nicht anonym und unvollständig ist `offen`. |
| F3, S8 | Eingabe `bauprojekt`. |
| F4, F6, F7, S5, S6 | Texte berichtigt; § 158 Abs 3 als Analogie gekennzeichnet. |
| F5, S2 | `ergebnisRichtigzustellen` entfernt; `@nicht-modelliert` für § 153 Abs 2. |
| F8 | § 159 Abs 2 unter „Nicht modelliert“. |
| F9 | Begründung im Antrag und in den Listen sind zwei Eingaben. |
| F10 | Einspruch vor der Verlautbarung ist `offen`. |
| S1 | `eingangsmitteilung` setzt `eingabeZuBehandeln` voraus. |
| S4 | Ergänzung vor Zustellung und Verlautbarung ist `offen`. |
| S7 | Sätze, die nur entfalten, sind so bezeichnet; Modultabellen angepasst. |
