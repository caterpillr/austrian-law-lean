# Semantisches Review: GebAG (Zeugen), K-SVFG, VolksAG (Nacharbeit)

Stand: 22. 12. 2026. Geprüft gegen die zwischengespeicherten Gesamtfassungen (`.ris-cache/`, 17. 12. 2026), ohne neue RIS- oder
Judikaturabfragen und ohne Build. Geprüft: `GebAG/{Zeuge,Frist}`, `Faelle/Zeugenladung`, `Fragen/Zeugengebuehr`,
`KSVFG/{Anspruch,Zuschuss}`, `Fragen/Kuenstler`, `VolksAG/{Kollegium,Kommissionen,Beschwerde}`, `Fragen/Volksanwaltschaft`.

Nachgerechnet und ohne Fund: Zuschläge 17 und 45 vH samt Rundung, Stufengrenzen, Verpflegungs-, Nachtzeit- und Kilometergrenzen,
Fristenden 2026/2027 (§ 19 GebAG, § 19 Abs 2 K-SVFG, § 6 VAG), Unter- und Obergrenze 2026 nach § 17 K-SVFG, Aliquotierung und
Verteilung nach § 18, Zahlen des Menschenrechtsbeirats.

## Klasse 1: falsches Rechtsergebnis

### 1. `GebAG/Zeuge.lean`, `auslandBetrag` (Z. 553), `ausland_grenzen_beispiel`: § 15 Abs 2 fällt für den Zeugen aus dem Ausland weg

**Text:** § 16 gilt, wenn höhere als „die in den §§ 14 und 15 vorgesehenen Beträge“ erwachsen sind. § 15 sieht nicht nur den
Pauschbetrag vor: Nach Abs 2 sind bescheinigte höhere Nächtigungskosten bis zum Dreifachen zu ersetzen, ohne Nachweis der
Lebensverhältnisse.

**Gegenbeispiel:** `auslandBetrag .ab2024 .nacht true false 5000 = some 1800` (so auch im Satz bewiesen). Der Zeuge hat 50 Euro
Nächtigungskosten bewiesen, nur die Lebensverhältnisse nicht bescheinigt. Nach § 15 Abs 2 gebühren 50 Euro, nicht 18. Bei
200 Euro gebühren 54 Euro (Dreifaches). Auch `false true 5000 = some 1800` stimmt nur, wenn die Kosten nicht einmal nach § 15
Abs 2 bescheinigt sind; das ist keine Eingabe.

**Vorschlag:** Für `.nacht` als Rückfallbetrag `nachtBetrag s bescheinigteKosten` nehmen (eigene Eingabe
`bescheinigteKosten : Option Nat`); Beispiele `true false 5000 = 5000`, `true false 20000 = 5400`, ohne Bescheinigung 1800.

## Klasse 2: irreführend, stille Voraussetzung, im Code entschiedene Lesart

### 2. `VolksAG/Kollegium.lean`, `wiederwahlZulaessig` (Z. 226), `wiederwahl_grenze`, Befund: erfundene Offenheit

**Text:** Art 148g Abs 1 B-VG: „Eine mehr als einmalige Wiederwahl der Mitglieder der Volksanwaltschaft ist unzulässig.“ Das Wort
‚unmittelbar‘ kommt nicht vor.

**Gegenbeispiel:** `wiederwahlZulaessig 1 0 = .offen`. Wer schon einmal wiedergewählt wurde, würde mit der nächsten Wahl mehr als
einmal wiedergewählt; nach dem Wortlaut ist das unzulässig, auch nach einer Unterbrechung. Die Lesart ‚nur die unmittelbare
Wiederwahl zählt‘ hat im Text keinen Anhalt, und das Modul nennt keine Quelle dafür.

**Vorschlag:** `if gesamt = 0 then .ja else .nein`, Parameter `unmittelbar` streichen; Befund und `wiederwahl_grenze` anpassen. Gibt
es einen Beleg für die andere Lesart, gehört er in den Kopf.

### 3. `VolksAG/Kollegium.lean`, `empfehlungRechtzeitig` (Z. 381): Postlauf still als verspätet

**Text:** § 5 Abs 1 VAG erklärt die §§ 32 und 33 AVG für sinngemäß anwendbar. Das Modul führt deshalb die Verschiebung nach § 33
Abs 2 als offen. § 33 Abs 3 AVG (Tage des Postlaufs werden nicht eingerechnet) steht im selben Paragraphen, kommt aber weder
vor noch unter ‚Nicht modelliert‘.

**Gegenbeispiel:** Zugang 14. 10. 2026, Ende 9. 12. Das Organ gibt die Begründung am 9. 12. zur Post, sie langt am 11. 12. ein. Mit
`tag` = Einlangen sagt das Modell `.nein`. Unter derselben offenen Anwendbarkeit wie bei Abs 2 wäre das Ergebnis `offen`.

**Vorschlag:** `tag` im Docstring festlegen; Postaufgabe als eigene Eingabe (Aufgabe bis zum Fristende, Einlangen danach: `offen`),
mindestens aber eine ausgewiesene Annahme in Kopf und Docstring.

### 4. `VolksAG/Beschwerde.lean`, `von_amts_wegen_bundesverwaltung` (Z. 225), `vonAmtsWegenPruefbar`: Gerichtssäumnis dem VfGH zugeschrieben

Der Docstring nennt den Satz einen Rechtsprechungssatz nach VfGH KV1/95 ‚und die Säumnis eines Gerichts‘. Die im Kopf zitierten
Passagen von KV1/95 betreffen Art 148a Abs 1 und 2 und sagen nichts zur Gerichtssäumnis. Dieser Teil folgt allein aus Art 148a
Abs 4 Satz 2 („Abs. 2 gilt sinngemäß“).

**Vorschlag:** Satz teilen oder im Docstring sagen: Bundesverwaltung nach Abs 2 (dazu KV1/95), Säumnis nach Abs 4 Satz 2
(Wortlaut).

### 5. `GebAG/Zeuge.lean`, `verpflegung` (Z. 442), `Fragen/Zeugengebuehr.lean`, `frage_verpflegung`, `Faelle/Zeugenladung`: § 13 Z 1 fehlt

**Text:** § 13 Z 1: Mehraufwand, wenn Reise oder Aufenthalt den Zeugen „zwingt, das Frühstück, Mittag- oder Abendessen anderswo als
an seinem gewöhnlichen Aufenthaltsort einzunehmen“. § 14 Abs 2 regelt die Uhrzeiten dazu.

**Gegenbeispiel:** Wer am Gerichtsort wohnt, um 6:30 das Haus verlässt, aber zu Hause gefrühstückt hat oder über Mittag
zu Hause essen kann: Das Modell und die Antwort ‚Ja, 30,40 Euro‘ sprechen ihm den Betrag zu. § 13 steht nur als Nummer unter
‚Nicht modelliert‘; Docstring, Frage und Fall nennen die Voraussetzung nicht.

**Vorschlag:** Eingabe je Mahlzeit (‚auswärts einzunehmen gezwungen‘), mindestens aber die Annahme im Docstring von `verpflegung`,
in der Antwort und im Fall nennen.

### 6. `GebAG/Frist.lean`, Annahme 2, `fristTage`: ‚Im Fall des § 16‘ als Lesart fest verdrahtet

**Text:** § 19 Abs 1: „binnen 14 Tagen, im Fall des § 16 binnen vier Wochen“. Der Kopf liest: aus dem Ausland geladen **und**
Geltendmachung der Beträge des § 16. Ebenso möglich ist: jeder aus dem Ausland geladene Zeuge.

**Gegenbeispiel:** Aus dem Ausland geladen, verlangt nur Fahrtkosten und die Beträge der §§ 14, 15, Antrag am 20. Tag:
`fall16 = false`, Ergebnis `.nein` (Anspruch verloren). Kein Satz zeigt den Unterschied, keine Quelle entscheidet ihn.

**Vorschlag:** Zwei Eingaben (aus dem Ausland geladen; Beträge des § 16 verlangt); im Mischfall vom 15. bis 28. Tag `offen`.

### 7. `Fragen/Kuenstler.lean`, `frage_nebentaetigkeit_halbjahr` (Z. 56), `KSVFG/Anspruch.lean` Annahme 4: ‚Ja‘ hängt an der Deckel-Lesart

§ 17 Abs 5 Z 3 deckelt auf die Hälfte „des Betrages gemäß Abs. 1 Z 2“; Abs 9 sagt, die Untergrenze „reduziert sich [...]
entsprechend“. Liest man den Deckel vom reduzierten Betrag, zählen bei sechs Monaten nur 1 653,30 Euro Nebeneinnahmen, und die
Antwort wäre ‚Nein‘. Die Lesart ist genannt, aber kein Satz zeigt den Unterschied, und das Ergebnis ist nicht offen. Außerdem
hat die Fragende ‚nur Workshops‘ gegeben; ob dann überhaupt eine selbständige Tätigkeit gemäß § 2 ausgeübt wird (Abs 1 Z 2
Halbsatz 1), setzt die Antwort voraus, ohne es zu sagen.

**Vorschlag:** Bis 1 653,30 Euro `ja`, darüber bei Kürzung `offen`; mindestens die Antwort mit ‚nach der anderen Lesart nein‘ und
der Voraussetzung der künstlerischen Tätigkeit ergänzen.

### 8. `KSVFG/Zuschuss.lean`, `rueckzahlungUntergrenze` (Z. 200), `rueckzahlung_untergrenze_beispiel`: Durchrechnung und Entfall fehlen

**Text:** § 23 Abs 1 Satz 3 setzt voraus: „Ist der Anspruch auf Beitragszuschuss erloschen, da [...] die Untergrenze [...] (§ 17
Abs. 1 Z 2 in Verbindung mit Abs. 5, 7 und 9) unterschritten wurde“.

**Gegenbeispiel:** ‚fehlen 100 Euro, sind 100 Euro zurückzuzahlen‘. Erreicht der Dreijahresdurchschnitt die Untergrenze (Abs 7)
oder ist es eines der ersten fünf Jahre (Abs 8), ist nichts erloschen und nichts zurückzuzahlen. Weder Definition noch Docstring
nennen die Bedingung.

**Vorschlag:** `mindestErfuellt g j = false` als Voraussetzung in die Funktion (sonst 0) oder wenigstens in beide Docstrings.

## Klasse 3: Benennung, Dokumentation

9. `VolksAG/Beschwerde.lean`, `hoheitlich_wie_privatrecht`: als Rechtsprechungssatz (KV1/95) geführt, steht aber schon im Wortlaut
   des Art 148a Abs 1 („einschließlich dessen Tätigkeit als Träger von Privatrechten“) und entfaltet nur die Definition (`rfl`).
   Als Wortlautsatz ausweisen. Ebenso `von_amts_wegen_bundesverwaltung` (`rfl`).

## Klasse 4: Kleinigkeiten

10. `VolksAG/Kommissionen.lean`, `abberufungNachRechtssatz` (Z. 177): Docstring verstümmelt (‚ist auch (ECLI ...J22) an‘, ECLI doppelt).
11. `Fragen/Zeugengebuehr.lean`, `frage_frist`: Antwort beginnt mit ‚Ja‘ auf die Frage ‚Bis wann‘.
12. `KSVFG/Anspruch.lean`, `antrag_freier_tag`: Docstring nennt die Feststellung am 4. April 2027, der Satz prüft nur den 3. April.
13. `VolksAG/Kollegium.lean`, `wiederwahlZulaessig`: die unmögliche Eingabe `gesamt = 0, unmittelbar = 1` ergibt `.ja` (erledigt
    sich mit Fund 2).
14. `GebAG/Zeuge.lean`, `zeit`: verglichen wird der gerundete Schaden; 41,16 Euro gegen 41,20 Euro Pauschale ergibt `.konkret 4120`
    statt `offen`. Vor dem Runden vergleichen.
15. `VolksAG/Kollegium.lean`, `vorsitz`: „in der Reihenfolge der Mandatsstärke“ spricht eher dafür, dass die stärkste Partei beginnt;
    die freie Wahl von `start` ist als Lesart genannt, ‚sagt der Wortlaut nicht‘ etwas vorsichtiger fassen.
16. `VolksAG/Fragen`, `frage_konzessionaer`: ‚Die Einordnung Ihres Falls trifft der Aufrufer‘ ist Programmierersprache in einer
    Antwort an Fragende.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `auslandBetrag`: ohne Beweis gilt für die bescheinigte Nächtigung § 15 Abs 2; Beispiele ergänzt. |
| 2 | `wiederwahlZulaessig` folgt dem Wortlaut (nach einer Wiederwahl nein); `wiederwahl_hoechstens_zwoelf`. |
| 3 | `empfehlungRechtzeitig` hat Aufgabe und Einlangen als Eingaben; nur rechtzeitig aufgegeben: offen. |
| 4 | Zuschreibung berichtigt: Gerichtssäumnis folgt aus Art 148a Abs 4 Satz 2. |
| 5 | § 13 Z 1 als Annahme 8 im Kopf von `GebAG/Zeuge.lean`, in Frage und Fall. |
| 6 | `GebAG.Frist.rechtzeitigNach`: aus dem Ausland ohne § 16-Beträge zwischen Tag 14 und vier Wochen offen. |
| 7 | Frage antwortet „Offen“; `deckel_andere_lesart` zeigt den Unterschied; Tätigkeit ist in der Frage genannt. |
| 8 | `rueckzahlungUntergrenze` hat die Eingabe `entfaellt` (§ 17 Abs 7, 8). |
| 9 | Die Sätze, die nur eine Definition entfalten, sind als ausgewiesen bezeichnet. |
| 10 | Docstring repariert. |
| 11 | Antwort nennt den Tag („Ja: Die Frist läuft bis Montag, 21. Dezember 2026“). |
| 12 | Docstring berichtigt. |
| 14 | `zeit` vergleicht vor dem Runden. |
| 13 | mit Fund 2 erledigt. |
| 15 | nicht geändert: die freie Wahl des Beginns ist im Docstring als Lesart genannt. |
| 16 | Wortlaut der Antwort berichtigt. |


Nachtrag: Nach dieser Durchsicht fiel auf, dass Art 148a bis 148j B-VG schon in `BVG.Volksanwaltschaft` und
`BVG.VolksanwaltschaftOrganisation` modelliert sind. Das Doppel wurde entfernt (`VolksAG/Beschwerde.lean` ganz, in
`VolksAG/Kollegium.lean` alle Teile zu Art 148g); die Funde 2, 4, 9, 13 und 15 betreffen damit entfernte Stellen.
