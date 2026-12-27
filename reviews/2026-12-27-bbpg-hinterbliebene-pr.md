# Review: BB-PG, Versorgung der Hinterbliebenen (§§ 13 bis 22, 70)

Stand 27. Dezember 2026. Geprüft gegen die Gesamtfassung der Gesetzesnummer 20001457 (27. 12. 2026) und die Fassungen im
Zwischenspeicher. Zuerst wurden die Fragen und Grenztage aus dem Gesetzestext beantwortet, danach das Modell gelesen. Kein
Bau. Rechtsprechung: Die Abfrage zu § 13 (VwGH, Rechtssätze) wurde wiederholt: 0 Treffer, wie im Prüfblatt.

Kein Fund der Klasse 1: Prozentsätze, Grenzen der §§ 13, 14, 17, 18, 20, 22 und 70 und die Rundungsrichtungen stimmen.

## Klasse 2: zu fest, Bedingung fehlt

1. **`BBPG.Witwen.anspruch` (Witwen.lean:130): Wiederverehelichung fehlt.** § 20 Abs 2: „Der Anspruch des überlebenden
   Ehegatten und des früheren Ehegatten erlischt außerdem durch Verehelichung.“ (Abs 1: Verzicht, Ablösung.) Die Funktion
   beantwortet „besteht am Tag Anspruch“ und sagt für eine wiederverheiratete Witwe `.ja`. Das Modul nennt § 20 nicht unter
   „Nicht modelliert“. Vorschlag: Feld `erloschenAm : Option Datum` (§ 20 Abs 1 und 2) wie `toetungsurteil`, oder im
   Docstring und unter „Nicht modelliert“ ausdrücklich „ohne Erlöschen nach § 20“ (dann auch für `Waisen.anspruch`, Abs 1).
2. **`BBPG.Waisen.zielstrebig` (Waisen.lean:110): zweite Alternative des § 16 Abs 3 fehlt.** „um nicht mehr als ein Semester
   **oder die vorgesehene Ausbildungszeit um nicht mehr als ein Ausbildungsjahr** überschreitet“. Die Funktion zählt nur
   Semester: Ein Ausbildungsjahr Überschreitung als zwei Semester ergibt `.nein`. Vorschlag: eigener Parameter oder eigene
   Funktion für die Ausbildungszeit in Ausbildungsjahren (`≤ 1 + Verlängerung` → `.ja`). Außerdem im Docstring sagen, dass
   `ueberschritten` um die Hemmung nach § 16 Abs 6 bereinigt sein muss (sonst `.nein` für Mutterschutzzeiten).
3. **`Fragen.BundesbahnHinterbliebene.frage_waise_studium`: „Ja“ ohne Leistungsnachweis.** § 16 Abs 4: „Anspruch ab dem
   zweiten Studienjahr besteht nur dann, wenn für das vorhergehende Studienjahr …“. Mit 22 ist „studieren zielstrebig und
   haben den Antrag gestellt“ nicht hinreichend. Vorschlag: in die Frage „und haben den Leistungsnachweis des letzten
   Studienjahrs erbracht“.
4. **`frage_abfindung`: „Ja“ nur ohne Ergänzungszulage.** § 20 Abs 3: „Die Ergänzungszulage bleibt bei der Bemessung der
   Abfindung außer Betracht.“ Vorschlag: in die Frage „1 000 Euro im Monat ohne Ergänzungszulage“.
5. **`BBPG.Waisen.anspruch` (Waisen.lean:88): § 13 Abs 5 fehlt.** § 16 Abs 13 wendet ihn sinngemäß an; die Funktion sagt
   auch nach einer solchen Verurteilung `.ja`. Unter „Nicht modelliert“ steht nur „Verweis auf § 13 Abs 5“. Vorschlag: Feld
   wie `Witwen.Fall.toetungsurteil`, mindestens im Docstring „ohne den Ausschluss nach § 16 Abs 13 mit § 13 Abs 5“.

## Klasse 3: fehlende Prüfung

6. **`BBPG.Witwen.prozentsatzMitVierJahren` (Witwen.lean:156):** Ist die Grundlage aus zwei Jahren 0 und die aus vier Jahren
   positiv bei `grund = true`, kommt `none`. Gerade dann ist die Vier-Jahres-Grundlage nach § 14 Abs 3 Satz 2 die
   günstigere. Vorschlag: `none, some b => if grund then some b else none` und ein Beispiel (der Satz
   `vier_jahre_nie_weniger` bleibt gültig).
7. **`BBPG.Witwen.anspruch`, `BBPG.Waisen.anspruch`:** Ein Tag vor dem Sterbetag ergibt `.ja` (`Waisen.Kind` hat keinen
   Sterbetag). Vorschlag: bei `Witwen` `lt tag f.sterbetag` → `.nein` mit Beispiel; bei `Waisen` im Docstring „`tag` nach dem
   Tod des Beamten“.
8. **`BBPG.Witwen.uebergangsbeitrag` (Witwen.lean:244) und `Fall.kindAusEhe` (Witwen.lean:96):** § 13 Abs 2 lit c sagt
   „hervorgegangen ist oder hervorgeht“, § 15 Abs 1 und 3 setzen für die Schwangerschaft voraus, dass noch kein Anspruch
   besteht. Wer für das erwartete Kind `kindAusEhe := true` setzt, bekommt über `bedingungen` `.keiner`. Vorschlag: am Feld
   und an der Funktion dokumentieren, dass das erwartete Kind für § 15 nicht zählt (als Lesart). Dazu nennen, dass § 13 Abs 1
   und 5 nicht geprüft werden (Voraussetzung des „Versorgungsbezuges, auf den sie Anspruch hätte“).
9. **`BBPG.Hinterbliebene.abfertigungWaise`:** ohne Sterbetag, also ein Betrag auch für Todesfälle vor 2003, während
   `abfertigungEhegatte` dort `.offen` gibt. Vorschlag: denselben Parameter, oder im Docstring „ab 2003“.
10. **`frage_waise_parallel`:** Die Frage fragt nach dem Prozentsatz, der Satz vergleicht nur zwei Beträge mit angenommener
    Gesamtpension. Vorschlag: `genussParallel ⟨2026,1,1⟩ 10000 false = some 2400 ∧ genuss ⟨2026,1,1⟩ 10000 false = some 996`.

## Klasse 4: Text

11. **`frage_unter_35`:** „haben kein Kind“ schließt die übrigen Ausnahmen nicht aus. Ergänzen: keine Schwangerschaft, im
    Haushalt kein Kind des Verstorbenen mit Waisenanspruch (lit e), nicht schon früher miteinander verheiratet (§ 13 Abs 4).
12. **`frage_gleiches_einkommen`:** „Sie verdienen genau so viel“ meint nach § 14 Abs 3 das Einkommen der letzten zwei
    Kalenderjahre vor dem Tod; die Vier-Jahres-Grundlage (Krankheit, Arbeitslosigkeit) kann den Satz heben. Beides in Frage
    oder Antwort nennen.
13. **`frage_antrag_wochenende`:** „Ihr Ehegatte … Sie sind geschieden“ widerspricht sich; „Ihr früherer Ehegatte“.
14. **Pensionsanpassung:** § 37 passt Versorgungsbezüge an (die erste Anpassung teils nur mit 50 % des Erhöhungsbetrags). Die
    Module `Witwen` und `Waisen` nennen das nicht; unter „Nicht modelliert“: Die Beträge sind Bemessungsbeträge ohne
    Anpassung nach § 37.
15. **Befund in `BBPG.Waisen` (`parallel_doppelt`):** Der Satz gilt für Berechnungsgrundlagen in vollen 100 Euro; sonst
    kann die Rundung um einen Cent abweichen. „bei glatten Beträgen“ ergänzen.

## Prüfblatt

Drei als wirkungslos geführte Zeilen nachgelesen:

* §§ 23 bis 25: bestätigt, sie ändern den Versorgungsgenuss nicht.
* §§ 55 bis 59: bestätigt, § 55 Abs 1 erfasst nur Leistungen, die Beamten gebühren.
* §§ 26 bis 41: „ändern das Ausmaß nicht“ stimmt so nicht: § 37 (Anpassung) ändert die Höhe über die Zeit (Fund 14), § 31
  lässt Leistungen bei Strafhaft ruhen (nicht modelliert). Zeile berichtigen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | behoben: Feld `erloschenAm` |
| 2 | behoben: `ausbildungZielstrebig`; bei der Schlussprüfung um die Verlängerungen nach Abs 5 (offen) und Abs 8b Satz 2 ergänzt |
| 3, 4 | behoben: Fragen ergänzt |
| 5 | behoben: Feld `toetungsurteil` bei der Waise; § 18 Abs 2 bleibt unter „Nicht modelliert“ |
| 6 | behoben |
| 7 | behoben: vor dem Sterbetag nein (Witwen), Voraussetzung im Doc-Kommentar (Waisen) |
| 8 | Lesart im Doc-Kommentar von `uebergangsbeitrag` |
| 9 | behoben: `abfertigungWaise` hat den Sterbetag |
| 10 bis 15 | behoben |
