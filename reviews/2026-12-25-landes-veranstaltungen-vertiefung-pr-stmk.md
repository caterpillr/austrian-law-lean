# Semantische Prüfung vor dem PR: Steiermärkisches Veranstaltungsgesetz 2012

Umfang: `StmkVAG/Geltung.lean`, `StmkVAG/Verfahren.lean`, die Änderung an `StmkVAG/Anzeige.lean` und die vier steirischen Fragen in
`Fragen/LandesVeranstaltungen.lean` (Pfade unter `AustrianLawLean/`). Gegen die RIS-Texte vom 25. 12. 2026 gelesen. Nicht gebaut;
die Funde sind am Code nachgerechnet. Keine Rechtsauskunft.

Die vier Fragen (`frage_stmk_maibaum`, `frage_stmk_verspaetet`, `frage_stmk_fiktion`, `frage_stmk_gluehwein`) halten: gleiche
Antwort wie beim eigenen Lesen des Gesetzes, mit **Frage:**, **Antwort:** und Ja, Nein oder Offen.

## Klasse 1: falsche Antwort

1. **`StmkVAG.Verfahren.bescheidBegehrenRechtzeitig`.** § 11 Abs 5 ist eine vorwärts laufende Frist für ein Begehren der Partei;
   § 33 Abs 2 AVG verschiebt ihr Ende auf den nächsten Werktag. Das Modell gibt dort `offen`. Zustellung am 8. 4. 2027: vier
   Wochen enden am Feiertag 6. 5. (Christi Himmelfahrt); ein Begehren am 7. 5. ist rechtzeitig, das Modell sagt `some .offen`.
   Vorschlag: `Ende.am (Regel.avg33.verschiebe …)` statt `Ende.aus`, dazu dieses Beispiel in `begehren_grenze` (bisher kein Ende an
   einem freien Tag).
2. **`StmkVAG.Verfahren.fristende`, unbegründete Verlängerung.** § 11 Abs 3 sagt „ist zu begründen“, nennt aber keine Folge eines
   Begründungsmangels. Das Modell behandelt die rechtzeitig mitgeteilte, unbegründete Verlängerung als unwirksam und bejaht die
   Fiktion (`verlaengerung_wirkt`, letzter Fall: `some .ja`). Annahme 2 nennt die Lesart, sie entscheidet aber eine offene Frage.
   Vorschlag: rechtzeitig, verlängernd und unbegründet ergibt `Ende.aus g.frueh neuEnde.spaet` (`offen`).

## Klasse 2: Widerspruch zum Text

3. **`StmkVAG.Verfahren.bescheid8Rechtzeitig`.** Der Doc-Kommentar verlangt für § 8 Abs 8 **und 9** die Zustellung. Abs 9 verlangt
   für die Bestätigung nur, sie spätestens vier Tage vor Beginn „auszustellen“. Beginn 11. 6. 2027, ausgestellt am 7. 6.,
   zugegangen am 8. 6.: nach dem Gesetz rechtzeitig, mit dem Zustelltag als Eingabe `nein`. Vorschlag: im Doc-Kommentar sagen, dass
   bei Abs 9 der Tag der Ausstellung einzugeben ist.
4. **Befund „Die Zuverlässigkeit zählt nur für §§ 9 und 10“ (`StmkVAG/Geltung.lean`).** Der Satz „Eine schwere Vorstrafe schadet
   bei gemeldeten und angezeigten Veranstaltungen nicht“ ist falsch: Mobile Veranstaltungen mit Bewilligung nach § 10 sind
   meldepflichtig (§ 7 Abs 1 Z 2) und bleiben Veranstaltungen nach § 10 (§ 6 Abs 2). Wer nach diesem Satz bei `erfuellt`
   `bewilligungspflichtig := false` setzt, bekommt `ja` statt `nein`. Vorschlag: Satz streichen oder auf Veranstaltungen außerhalb
   der §§ 9 und 10 beschränken; beim Parameter und bei `vorstrafe_nur_bewilligung` sagen „fällt unter § 9 oder § 10, auch wenn nur
   zu melden“.
5. **Annahme 1 (`StmkVAG/Verfahren.lean`)** nennt die offene Verschiebung nur für rückwärts gerechnete Fristen. `grundEnde`,
   `bescheid9Rechtzeitig` und `bescheidBegehrenRechtzeitig` lassen auch vorwärts laufende Enden offen; der Doc-Kommentar von
   `grundEnde` sagt nur „mit § 33 Abs 2 AVG“. Vorschlag: für die Entscheidungsfristen der Behörde (§ 9 Abs 8, § 11 Abs 1) die
   offene Lesart in der Annahme nennen; § 11 Abs 5 siehe Fund 1.

## Klasse 3: fehlende Prüfung

6. **`StmkVAG.Verfahren.berichtBis`.** Keine Verschiebung nach § 33 Abs 2 AVG, auch nicht offen. Betriebsjahr bis 30. 6. 2027: die
   Funktion nennt Samstag, 30. 10. 2027; mit Verschiebung wäre es Dienstag, 2. 11. Die frühere Prüfung hat das als
   „rechnerisches Ende“ belassen; der Name liest sich dennoch als letzter Tag. Vorschlag: `Ende` mit offener Verschiebung oder
   mindestens im Doc-Kommentar „ein Ende an einem freien Tag ist nicht verschoben, ein späterer Bericht kann rechtzeitig sein“.
7. **`StmkVAG.Verfahren.jedenfallsUnzumutbar`.** § 16 gilt nur für Motorsportanlagen (§ 2 Z 11: mehr als 20 000 Personen u. a.);
   weder Eingabe noch Doc-Kommentar der Funktion nennen das. Für ein Zeltfest mit 116 dB käme `some true`. Vorschlag: im
   Doc-Kommentar die Motorsportanlage als Voraussetzung nennen.

## Klasse 4: Text

8. **Rundung fehlt.** `Ausnahme.aktivitaetsbetrieb`: 22.30 Uhr im Freien, als 22 eingegeben, ergibt `ja` statt `nein`.
   `Person.freiheitsstrafeMonate`: drei Monate und zwei Wochen, als 3 eingegeben, ergeben „zuverlässig“. Vorschlag: „angebrochene
   Stunde bzw. angebrochener Monat aufgerundet (Beginnstunde abgerundet)“, wie bei `Anzeige.Veranstaltung`.
9. **Rechtsprechung (`StmkVAG/Geltung.lean`)** „Zu §§ 1, 2, 3, 6 und 13 fand sich nur LVwG 30.19-3518/2023“: LVwG Stmk
   5. 2. 2024, LVwG 30.15-3633/2023 äußert sich nebenbei zu § 1 Abs 2 Z 11 (bei einem gemeinnützigen Verein ohne
   Erwerbsausübung sei die Ausnahme eher nicht erfüllt) und verneint eine Kleinveranstaltung. Vorschlag: ergänzen.
10. **Kleinigkeiten.** `StmkVAG/Anzeige.lean`, „Nicht modelliert“, führt § 29 Abs 1 an, obwohl Z 5 in `ohneAnzeige` steht („im
    Übrigen“ ergänzen). `StmkVAG/Verfahren.lean`: § 9 Abs 6 fehlt in „Nicht modelliert“; Annahme 1 „höchstens am vierten Tag
    davor“ besser „spätestens“.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | `bescheidBegehrenRechtzeitig` verschiebt das freie Ende; Beispiel 7. Mai 2027. |
| 2 | Unbegründete, rechtzeitig mitgeteilte Verlängerung ergibt ein offenes Ende. |
| 3 bis 5 | Doc-Kommentar zu § 8 Abs 9, Befund zur Zuverlässigkeit und Lesart zu den Fristen berichtigt. |
| 6 | `berichtBis` gibt ein `Ende`: an einem freien Tag offen. |
| 7, 8 | Voraussetzung Motorsportanlage und Rundung angebrochener Einheiten in den Doc-Kommentaren. |
| 9, 10 | LVwG 30.15-3633/2023 ergänzt; Listen ‚Nicht modelliert‘ und Wortlaut der Lesart berichtigt. |
