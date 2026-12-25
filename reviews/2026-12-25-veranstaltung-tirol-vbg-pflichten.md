# Review: Veranstalterpflichten in Tirol und Vorarlberg

Gegenstand: `AustrianLawLean/TirVAG/{Veranstalter,Untersagung,Betriebsanlage,Filmalter}.lean`,
`AustrianLawLean/VbgVAG/Pflichten.lean`, die Änderungen an `TirVAG/Anmeldung` und `VbgVAG/Bewilligung` sowie
`AustrianLawLean/Fragen/VeranstaltungenTirolVorarlberg.lean`. Stand 25. 12. 2026. Quellen: die geltenden Texte beider
Gesetze und § 5 TVG in der Fassung bis 23. 5. 2025 (LTI40049901). Zuerst wurden Fragen und Grenztage ohne Modell
beantwortet, dann verglichen. Ohne `lake build`; die Ergebnisse sind aus Code und vorhandenen Beispielen gelesen.
Keine Rechtsauskunft.

Klasse 1 (verdrehte Ungleichung oder Rundung): kein Fund. Die Grenztage (vier Tage, zwei Jahre in §§ 9 und 12, ein
Monat, vier Wochen, Schwellen 1 500 und 3 000, ein Euro, Altersstufen) stimmen mit den eigenen Antworten überein.

## Klasse 2: Widerspruch zum Text

### 1. § 7 Abs 2 lit b: Für 1. 1. 2024 bis 23. 5. 2025 ist die Antwort falsch „offen“
`Untersagung.mussUntersagen`, `offenWegenVerweis`. Die Funktion prüft nur `fassung7` (1. 1. 2024). Bis 23. 5. 2025 war die
Regel für juristische Personen § 5 Abs **3**, und lit b („§ 5 Abs. 1 bis 3“) erfasste sie. Der Befund sagt selbst, die
Lücke bestehe erst seit LGBl. Nr. 39/2025. Trotzdem ergibt
`mussUntersagen ⟨2024, 6, 1⟩ { musterAnmeldung with juristischePerson := .nein } = some .offen`; nach dem damaligen Text
ist zu untersagen (`some .ja`).
Vorschlag: Vor dem 24. 5. 2025 `juristischePerson` in `grundLitB` mitführen, `offenWegenVerweis` nur danach; ein
Beispielpaar 23./24. 5. 2025. Den Docstring des Felds `person` („§ 5 Abs 1 bis 3“) entsprechend fassen.

### 2. Tag des Beginns: Annahme und Docstring sagen „offen“, der Code sagt auch „nein“
`Untersagung`, Annahme 2 („Am Tag des Beginns ist `offen`“) und Docstring von `vier_tage_grenzen`. Der Code rechnet
`Wertung.und .offen nichtVorherMoeglich`; derselbe Satz beweist für `.nein` das Ergebnis `some .nein`. Der Code ist
richtig (ohne Ausnahme gilt die Vier-Tage-Frist).
Vorschlag: „Am Tag des Beginns: `nein`, wenn früher beurteilt werden konnte, sonst `offen`.“

### 3. `abbruchZulaessig` sagt „nicht zulässig“, obwohl § 10 Abs 4 den Abbruch erlaubt
`VbgVAG.Pflichten.abbruchZulaessig`. Alle vier Merkmale `false` ergeben `some false` auf die Frage „Darf verhindert oder
abgebrochen werden?“. § 10 Abs 4 erlaubt bei Mängeln, die Veranstaltung zu unterbrechen oder abzubrechen, „wenn dies
notwendig ist“. „Nicht modelliert“ nennt Abs 4, das Ergebnis verneint ihn aber.
Vorschlag: Abs 4 als Wertung aufnehmen (Mangel, Abbruch notwendig) oder die Funktion auf Abs 5 benennen und ohne
Abs-5-Grund `none` bzw. „nach Abs 5 nicht“ als eigenen Ausgang liefern.

## Klasse 3: Überzogen oder Fall fehlt

### 4. § 8 Abs 3 ändert das Erlöschen
`Untersagung.erloschen`. Nach § 8 Abs 3 kann die Behörde die Berechtigung auf einen kürzeren als den angemeldeten
Zeitraum beschränken oder von Bedingungen abhängig machen (über § 11 Abs 2 auch bei Änderungen). Eine so befristete
ständige Veranstaltung ist nach Fristablauf nicht mehr berechtigt; `erloschen … (.staendig …)` antwortet `some .nein`.
Das Prüfblatt führt § 8 als „keine Wirkung: Ermessen“.
Vorschlag: Die Befristung nach § 8 Abs 3 als Eingabe, oder im Docstring und unter „Nicht modelliert“ sagen, dass `.nein`
nur heißt: nicht nach § 9 Abs 1 erloschen.

### 5. Frage zum Ordnerdienst behauptet mehr als der Satz
`frage_tirol_ordnerdienst`. Die Antwort sagt auch, ab mehr als 1 500 sei ein Konzept anzuschließen. Der Satz beweist nur
den Ordnerdienst, und die Ausnahme der mündlichen Verhandlung (§ 6 Abs 3 lit f, Annahme 4) fehlt.
Vorschlag: Zweiten Teil streichen, oder als Konjunktion mit `konzeptAnzuschliessen` beweisen und die Ausnahme nennen.

### 6. „Nach dem angegebenen Beginn ist nie mehr zu untersagen“
Docstring von `Untersagung.nie_nach_beginn`. Belegt ist nur die Frist des § 7 Abs 1 lit b. LVwG Tirol
LVwG-2017/26/2126-2 (27. 9. 2017) hat die Untersagung des **weiteren** Betriebs einer lange laufenden Anlage ohne
Anmeldung nach § 7 Abs 2 lit b bestätigt. Diese Entscheidung ist der dritte Treffer zur Norm § 7 und fehlt unter
„Rechtsprechung“.
Vorschlag: „Ein Bescheid nach dem angegebenen Beginn wahrt die Frist des § 7 Abs 1 lit b nicht“, und die Entscheidung
mit diesem Inhalt nennen (nicht angewandt).

## Klasse 4: Kleinere Unschärfen

7. `Betriebsanlage`, `Filmalter`, `Veranstalter`, „Rechtsprechung“: „LVwG: 50 Treffer, nach Normen gefiltert“. Die Suche
   hat 66 Treffer; 50 war die Seitengröße. Bei der Wiederholung mit allen 66 fand sich nach den Normangaben weiterhin
   keiner zu §§ 6a, 9, 11 bis 15, 18, 19, 21 und 26a. Zahl berichtigen.
8. `VbgVAG.Pflichten.sicherheitHaftet` gibt die Eingabe unverändert zurück (Identität, kein Modell).
9. `VbgVAG.Pflichten`, „Nicht modelliert“: „§ 14 Abs 4 nur für den Verfall nach dem Eigentum“ ist unverständlich.
   `TirVAG.Anmeldung`, „Nicht modelliert“: „§§ 8, 10, 17, 20, 22, 25 bis 31“ schließt § 26a Abs 2 ein, der laut
   der Zeile darüber modelliert ist.
10. `Untersagung.Anmeldung.juristischePerson`: Bei natürlichen Personen muss `.ja` eingegeben werden; das steht nirgends.
11. `Betriebsanlage.wiederInbetriebnahme` antwortet `some true` auch bei aufrechter Untersagung nach § 15 Abs 1 (die
    Aufhebung nach Abs 2 ist nicht modelliert). Im Docstring auf „nach § 14 Abs 2“ einschränken.
12. Der Befund zum veralteten Verweis in § 7 Abs 2 lit b ist ein mutmaßlicher Fehler im geltenden Text; AGENTS.md 8a
    sieht dafür eine Datei unter `site/fehler/` vor.

## Geprüft ohne Fund

* Die Zitate in „…“ in den Köpfen der fünf Module stehen wortgetreu in den Gesetzestexten (die einzige Abweichung,
  ‚grundsätzliche‘, ist Teil eines Zitats aus der Entscheidung).
* Befund zu § 7 Abs 2 lit b und § 5 Abs 5: trifft nach dem Vergleich der beiden Fassungen des § 5 zu.
* LVwG-2022/30/1696-5 (Wortlaut und Aufhebung) und LVwG-2014/26/3293-6 (»„grundsätzliche“ Frist«, Ausnahme) sind
  richtig wiedergegeben. VwGH Ra 2023/02/0164 (keine Parteistellung der Nachbarn) ebenso.
* Rechtssätze VwGH, ‚Tiroler Veranstaltungsgesetz‘: Abfrage wiederholt, 14 Treffer.
* § 10 und § 26 TVG: keine Wirkung auf die gelieferten Ergebnisse. § 8: siehe Fund 4.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `TirVAG.Untersagung.grundJuristisch` rechnet bis 23. Mai 2025 lit b, Beispiele am 23. und 24. Mai 2025. |
| 2 | Behoben: Annahme 2 und Docstring von `vier_tage_grenzen` an den Code angeglichen. |
| 3 | Behoben: `VbgVAG.Pflichten.abbruchZulaessig` nimmt die Notwendigkeit nach § 10 Abs 4 als Wertung. |
| 4 | Behoben: § 8 Abs 3 im Docstring von `erloschen` und unter „Nicht modelliert“ genannt. |
| 5 | Behoben: Satz zum Sicherheitskonzept aus der Antwort gestrichen. |
| 6 | Behoben: Docstring von `nie_nach_beginn` auf die Frist beschränkt, LVwG-2017/26/2126-2 im Kopf. |
| 7 | Geklärt: Die 50 Treffer sind die der Suche mit dem Zusatz „2003“ (auch mit 100 je Seite 50); die Köpfe nennen jetzt diese Suchworte. |
| 8 | Behoben: `sicherheitHaftet` entfernt, § 6 unter „Nicht modelliert“. |
| 9, 10, 11 | Behoben: Texte unter „Nicht modelliert“, Docstrings von `Anmeldung.juristischePerson` und `wiederInbetriebnahme`. |
| 12 | Nicht geändert: Ein Eintrag unter `site/fehler/` braucht eine Issue-Nummer; das Issue legt der Autor des Beitrags an. Der Befund steht im Kopf von `TirVAG.Untersagung`. |

