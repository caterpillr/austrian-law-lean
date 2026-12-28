# Review: TKJHG, Einrichtungen (Wohnformen, Untersagung), Pflegearten, Akten (27. 12. 2026)

Gegenstand: `AustrianLawLean/TKJHG/{Untersagung,Pflegearten,Akten}.lean`, `AustrianLawLean/Fragen/KinderJugendhilfeTirolEinrichtungen.lean`.
Vorgehen: zuerst eigene Antworten und Grenztage aus dem Gesetzestext (§§ 12, 12a, 17, 22 bis 30, 45 Abs 8, ergänzend §§ 2, 4, 18,
21, 43), dann Vergleich mit dem Code. `tools/zitate.py` über die drei Module: OK. Build und Gate wurden nicht ausgeführt.

## Funde

### Klasse 1 (Fehler im Ergebnis)

1. **`Akten.archivwuerdig` antwortet „nein“, wo der Text schweigt.** § 45 Abs 8 erklärt die 50-Jahres-Daten für archivwürdig (Satz 2)
   und verlangt bei Unterstützung der Erziehung die Prüfung im Einzelfall (Satz 4). Zu Gefährdungsmeldung, Gefährdungsabklärung,
   psychologischem Dienst und sozialen Diensten sagt er nichts; ob solche Unterlagen nach dem Tiroler Archivgesetz archivwürdig sind,
   ist nicht geprüft. Die Funktion gibt dafür `.nein`, und das Beispiel
   `archivwuerdig ⟨false, false, true, …⟩ = .nein` schreibt das fest (AGENTS.md, „Schweigen des Textes ist nicht nein“).
   Vorschlag: `.offen` oder ein Ausgang „nicht geregelt“.

### Klasse 2 (Widerspruch zum Text oder zum Bewiesenen)

2. **Pflegeerklärung bei sozialpädagogischer und Bereitschaftspflege.** `Pflegearten` sagt im Befund, die Begründung brauche „weder
   Pflegeerklärung noch Ausbildung noch Vermittlung“ (`paragraph24_ohne_erklaerung_und_vermittlung`), und
   `begruendungMoeglich … .bereitschaft ⟨false, .ja, .ja, false, false⟩` ergibt `.ja`. § 25 nimmt § 24 nur aus seiner Liste aus.
   § 26 verlangt die Pflegeerklärung dagegen ohne Ausnahme von jedem, der „als Pflegeperson in einem öffentlichen Pflegeverhältnis
   tätig“ werden will. Öffentliche Pflegeverhältnisse umfassen auch diese beiden Arten (§ 23 Abs 1), und Bereitschaftspflegerinnen sind
   Personen (§ 2 Abs 9). Das Modell entscheidet eine offene Lesart fest und nennt § 26 nicht. Vorschlag: ohne Erklärung `.offen`,
   Lesart nennen, Befund auf § 25 beschränken.

3. **`Akten.jahreDaten_nur_zehn_oder_fuenfzig`: Der Docstring ist falsch.** Er sagt: „Die Daten werden in keinem Fall länger als
   50 Jahre … aufbewahrt“. Der Satz beweist nur, dass `jahreDaten` `none`, 10 oder 50 ausgibt. § 45 Abs 8 Satz 1 erlaubt die
   Aufbewahrung, solange sie erforderlich ist, und Satz 2 erklärt die 50-Jahres-Daten zu archivwürdigen Unterlagen. 50 und 10 Jahre
   sind angeordnete Fristen, keine Höchstfristen.

4. **Verweisbefund zu § 28 Abs 3, Aussage über die Fassung 2020.** `Pflegearten`, `## Befunde`: seit `LTI40042065` stünden „in
   § 45 Abs 4 und 5 Datenarten und die Übermittlung“. In `LTI40042065` ist Abs 4 Datenarten, Abs 5 aber die Verknüpfungsabfrage aus
   dem Melderegister; die Register standen in Abs 6 lit a bis c, die Sonderauskunft in Abs 7. „Übermittlung“ trifft nur auf die
   heutige Fassung zu. Der Kern des Befunds stimmt: Fassung 2016 Abs 4 lit a bis c und Abs 5 passen, heute ist es § 46 Abs 2 und 3.

5. **`Untersagung.leistungsvertragZulaessig … true = .ja`.** § 12 Abs 8 Satz 2 und § 22 Abs 13 Satz 3 sagen „nur … mit Trägern, die
   sich … verpflichten“. Das ist eine notwendige Bedingung: ohne Zusage `.nein`, mit Zusage nicht schon `.ja` (es bleiben etwa der
   Pflichtinhalt nach § 22 Abs 13 Satz 2 und die Bewilligung). Vorschlag: `.offen`, wie bei `vermittlungZulaessig`.

### Klasse 3 (überzogen oder nicht mitbewiesen)

6. **„Vor der erstmaligen Begründung“ fehlt.** § 24 Abs 2 verlangt Eignungsprüfung und Platzerhebung vor der erstmaligen Begründung.
   `begruendungMoeglich` hat dafür keine Eingabe und gibt auch für ein späteres Verhältnis ohne neue Prüfung `.nein`. Ob
   §§ 27 und 28 „sinngemäß“ mehr verlangen, ist eine eigene Lesart und steht nicht da.

7. **`frage_auflassung_innen_aussen`:** Die Antwort sagt, anzeigen müsse man „bevor es so weit ist“. Das Modell gibt für die Anzeige
   am geplanten Tag selbst `.offen` (Beispiel 30. 3./30. 3.), und der Fragesatz beweist kein `.nein` (nur den 29. 3. als `.offen`).
   Vorschlag: „spätestens bis zum geplanten Tag; ob früher, ist offen“ und das Konjunkt für den 31. 3. ergänzen.

8. **`frage_betreutes_wohnen_personal`:** Die Frage, ob Tirol Personal und Räume prüft, wird mit „Nein“ beantwortet. Richtig ist
   nur, dass § 22a Abs 1 sie nicht als Bewilligungsvoraussetzung nennt. Nach § 22a Abs 5 gelten § 22 Abs 6 (Verordnung auch zum
   Personal) und Abs 10 lit a (Entzug) sinngemäß. Vorschlag: „Nicht bei der Bewilligung selbst; Anforderungen der Verordnung gelten
   trotzdem.“ Dasselbe gilt für den ersten Punkt unter `## Befunde` in `Untersagung`. Die im Text erwähnte Anzeigepflicht je Wohnung
   beweist der Fragesatz nicht.

9. **`frage_kenntnisnahme_ende`:** Die Antwort nennt auch die Untersagung als Erlöschensgrund. Der Fragesatz prüft nur Bewilligung,
   Versagung und „nichts“; `untersagt = true` fehlt als Konjunkt.

### Klasse 4 (Unschärfen)

10. `Akten`, `## Geltungsbeginn`: „für Entscheidungstage vor dem 1. 2. 2021 geben die Funktionen `none`“ gilt nicht für
    `uebergabePflicht` (Werte ab 20. 12. 2013). `Pflegearten` sagt „vor den genannten Daten `offen` oder `none`“ und nennt für § 30 den
    1. 2. 2021; die Funktionen zu § 30 rechnen aber ab 20. 12. 2013, und die zu § 25 (seit 2013) geben vor 2021 `offen`.
11. Die Modulköpfe im Bestand sind jetzt veraltet: `TKJHG/Einrichtungen` führt § 12a Abs 3 bis 5, § 22a Abs 2 bis 4, § 22b und
    § 22c Abs 3 bis 5 als nicht modelliert und „frühere Fassungen wurden nicht gelesen“; `TKJHG/Pflege` führt § 29 Abs 1 Satz 4 und
    Abs 3 als nicht modelliert.
12. `betreutesWohnen_ohne_personal_und_raeume` und `paragraph24_ohne_erklaerung_und_vermittlung` sind `rfl`, im Docstring nicht als
    ausgewiesen gekennzeichnet und stehen in Modultabelle und Befund. `innenAussenWohnen_ohne_wirtschaft` hat keinen Parameter für
    die Wirtschaft und beweist deren Unerheblichkeit nicht (nur eine Auswertung).
13. `Untersagung`, `## Nicht modelliert`: Es fehlen § 12 Abs 8 Satz 1 (Vertragspflicht und Inhalt bei privaten Einrichtungen; auch
    `leistungsvertragNoetig` deckt nur § 22 Abs 13 ab) sowie § 22 Abs 13 Satz 2 und 4. Die Lesart „Behebungsaufträge“ ist schwer
    verständlich („Das Modell zieht daraus nur die Folge für die Untersagung“).
14. § 22b Abs 2 gegen § 22a Abs 2 (Frist für die Auflassung) ist eine Wortlautfrage ohne Rechtssatz und gehört nach AGENTS.md auch
    unter `## Spannungen` als Wortlautfrage. Für den Verweisfehler fehlt ein Eintrag unter `site/fehler/` (AGENTS.md 8a).
15. `frage_register_haushalt` sagt „ab 14 Jahren“; das Modell (richtig nach RS0103987) verlangt die Bescheinigung erst ab dem Tag
    nach dem 14. Geburtstag. Die Fragen verwenden „Auflassung“ und „Kenntnisnahme“ ohne Erklärung; alle nennen Tirol.
16. Im Diff stehen nur die vier Lean-Dateien: `stand/`, `AustrianLawLean.lean`, `site/module.md` und gegebenenfalls
    `site/fristen.md` (Vier-Wochen-Anzeige, Aufbewahrung) sind noch nachzuziehen.

## Geprüft ohne Fund

* Vier Wochen vor dem 30. 3. 2026 (2. 3. ja, 3. 3. nein), zwei Jahre (1. 3. 2025 besteht, 2. 3. erloschen), 10 und 50 Jahre ab dem
  18. Geburtstag samt 29. 2., Strafmündigkeit, erstes Jahr, Stichtag 1. 2. 2021.
* RS0103987 nachgelesen: Der Wortlaut trägt die Lesart.
* Frühere Fassungen: § 17 (2016, 2020) ohne Aufbewahrungsfristen; §§ 12a, 22a, 22b, 22c zum 1. 1. 2020 laut Abfrage nicht vorhanden;
  §§ 24 und 30: die genannten Unterschiede stimmen.
* `PRUEFBLATT.md`, drei Zeilen „ohne Wirkung“ nachgelesen: §§ 0 bis 11 (§ 2, § 4), §§ 18 bis 21 (§§ 18 bis 21), §§ 33 bis 44
  (Stichprobe § 43). Keine Wirkung auf die neuen Ergebnisse; § 2 Abs 9 stützt Fund 2.
* Abfrage `TKJHG §28` (Lvwg) wiederholt: 0 Treffer.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Akten.archivwuerdig` gibt `Option Wertung`; wo der Text schweigt, `none`. |
| 2 | Ohne Pflegeerklärung geben die Arten des § 24 in `Pflegearten.begruendungMoeglich` `offen`; Lesart nennt § 26, Befund angepasst, neuer Satz `paragraph24_ohne_erklaerung_nie_ja`. |
| 3 | Docstring von `jahreDaten_nur_zehn_oder_fuenfzig` berichtigt. |
| 4 | Verweisbefund in `Pflegearten` trennt die Fassung 2020 von der heutigen. |
| 5 | `Untersagung.leistungsvertragZulaessig` gibt mit Zusage `offen`. |
| 6 | Feld `Schritte.erstmalig`; eine spätere Begründung nach § 24 ist `offen`. |
| 7 | Antwort und Satz von `frage_auflassung_innen_aussen` angepasst. |
| 8 | Frage, Antwort und Befund auf die Voraussetzungen der Bewilligung beschränkt; § 22a Abs 5 genannt. |
| 9 | Untersagung in `frage_kenntnisnahme_ende` mitbewiesen. |
| 10 | Geltungsbeginn in `Akten` und `Pflegearten` nennt die Stichtage je Funktion. |
| 11 | Köpfe von `TKJHG/Einrichtungen` und `TKJHG/Pflege` verweisen auf die neuen Module. |
| 12 | `rfl`-Sätze als ausgewiesen gekennzeichnet und aus Modultabelle genommen; neuer Satz `innenAussen_auflassung_nie_ja`, der nicht beweisende Satz zur Wirtschaft entfernt. |
| 13 | „Nicht modelliert“ ergänzt, Lesart zu den Behebungsaufträgen neu gefasst. |
| 14 | Wortlautfrage unter „Spannungen“ eingetragen. Keine Seite unter `site/fehler/`: Sie verlangt ein Issue; der Verweisfehler steht im Befund von `Pflegearten`. |
| 15 | Fragen ohne „Auflassung“ und „Kenntnisnahme“; Altersgrenze genau gesagt. |
| 16 | Mit dem Integrationsschritt nachgezogen. Keine Zeile in `site/fristen.md`: Die Fristen treffen Träger von Einrichtungen, nicht den Alltag. |
