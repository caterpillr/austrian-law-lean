# Review: SKAG und StKAG, Patienten, Gebührenrechnung, Betrieb (25. Dezember 2026)

Unabhängiger Review: erst Gesetzestext und Signaturen, eigene Antworten, dann Code. Kein Build. Keine Rechtsauskunft.
Klassen: 1 falsches Ergebnis, 2 falsche oder zu weite Behauptung, 3 Lücke, 4 Wortlaut.

## Funde

1. **Klasse 1, `StKAG.Betrieb.aufnahme` und `SKAG.Betrieb.aufnahme`, Personen ohne Wohnsitz.** `⟨.ja, false, .nein, true⟩`, öffentlich:
   `muss`, auch für eine versicherte Person ohne Wohnsitz in Österreich. § 82 StKAG: „kann die Aufnahme ausgenommen in Fällen der
   Unabweisbarkeit, abgelehnt werden“ (Sicherstellung fehlt oder Versorgungsauftrag gefährdet). § 54 Abs 8 SKAG: ebenso „kann … abgelehnt
   werden“ (Versorgungsauftrag); dazu die Verordnungsbeschränkung des Abs 7. `Person` hat dafür keine Eingabe, die StKAG-Datei nennt
   § 82 nicht, und die Frage `sozialversichert_aufnehmen` antwortet ohne Vorbehalt ‚Ja‘.
2. **Klasse 1, `StKAG.Patient.begleitperson`, Schweigen als Verbot.** `⟨2026,1,7⟩ false false`: `nichtZulaessig`. § 68 Abs 2: „sind …
   aufzunehmen, wenn dies räumlich möglich ist.“ Ohne Platz entfällt nur die Pflicht, ein Verbot steht dort nicht. Eigener Ausgang
   (‚keine Pflicht‘) nötig; `begleitung_faelle` schreibt das Verbot fest.
3. **Klasse 1, `StKAG.Betrieb.erloschenUnterbrechung`, Verlängerung fehlt.** `⟨2020,3,2⟩ ⟨2026,1,7⟩ false`: `ja`. § 16 Abs 2: „Die im
   Abs. 1 gesetzten Fristen können … um maximal fünf Jahre verlängert werden“, also auch die Unterbrechungsfrist. Nach bewilligter
   Verlängerung besteht die Bewilligung noch. `erloschen` hat dafür `jahre`, diese Funktion nicht.
4. **Klasse 1, `StKAG.Gebuehren.vollstreckbar` gegen `bezahltRechtzeitig`.** Vorschreibung Samstag 9. 5. 2026, Tag 25. oder 26. 5.:
   `vollstreckbar (.zahlungsfrist ⟨2026,5,9⟩)` = `ja`, `bezahltRechtzeitig … none` = `offen`. § 85 Abs 4 Z 1: „nach Ablauf der
   zweiwöchigen Zahlungsfrist“. Ist das Fristende offen, ist auch die Vollstreckbarkeit offen; `Ereignis.sperrtag` verschiebt nie und
   hat keinen `rahmen`.
5. **Klasse 1, `SKAG.Patient.obduktionRegel` (auch StKAG), offene Wertung still verneint.** `true false .offen true false`: `darf`.
   Bei `interesse = .ja` wäre es `muss` (§ 57 Abs 1: „sind zu obduzieren“). Mit Zustimmung ist bei offenem Interesse nicht entschieden,
   ob Pflicht oder Befugnis. Richtig wäre `offen` oder eine eigene Sicht ‚darf jedenfalls‘.
6. **Klasse 2, Kopf `SKAG/Betrieb.lean`.** ‚§ 54 Abs 7 und 7a‘: Es gibt Abs 7 und 8, keinen Abs 7a. ‚die Verjährung, Tilgung und die
   Anzeige … (§ 93 Abs 3 und 4)‘: Abs 3 regelt, dass „Geld- und Freiheitsstrafen nebeneinander verhängt werden“ können.
7. **Klasse 3, `SKAG.Patient.zuEntlassen`, behördlich Eingewiesene.** § 54 Abs 5: Sie sind Unabweisbaren „gleichzuhalten“. § 56 Abs 1
   nennt nur „Unabweisbarkeit im Sinn des § 54 Abs 4“. Ob die Gleichstellung hier wirkt, ist eine offene Lesart; `Lage.unabweisbar`
   (‚nach § 54 Abs 4‘) entscheidet sie still (eingewiesen, Verstoß `ja`: `ja`). `SKAG/Betrieb.lean` verlangt für die Aufnahme das Gegenteil.
8. **Klasse 3, § 84 StKAG.** Kopf und Modultabelle von `StKAG/Gebuehren.lean` führen §§ 83 bis 85 samt § 84; § 84 ist weder modelliert
   noch unter ‚Nicht modelliert‘ genannt, obwohl `SKAG/Gebuehren.lean` das Gegenstück (§ 65) als `zahler` abbildet.
9. **Klasse 4.** `StKAG/Gebuehren.lean`: ‚§ 83 Abs 1 und 3 bis 4‘, § 83 hat nur drei Absätze. `SKAG/Betrieb.lean`: ‚Die Aufnahme über
   den Aufnahmevorgang‘ ist unverständlich.

## Prüfblatt

* Drei ‚no effect‘ nachgelesen: § 68 SKAG (nur Verordnung über Behandlungskosten), §§ 69 und 72 StKAG (Erste Hilfe, ambulant):
  Einordnung hält.
* In der Paragraphentabelle fehlen StKAG §§ 73 bis 82 (und § 66) sowie SKAG §§ 59 bis 62. Darunter § 82 StKAG (Fund 1).
* ‚modelled‘ ist zu weit: § 35 Abs 9 SKAG, § 54 Abs 4 bis 7 und § 57 Abs 3 sind laut Modulköpfen nicht modelliert.
* Abfrage wiederholt (VwGH, ‚Krankenanstalt UND Gebührenrechnung UND Einspruch‘): vier Treffer wie angegeben; Ra 2017/11/0151 und
  2006/11/0157 stimmen mit den Zitaten überein. 97/11/0198 betrifft das Stmk KAG 1957 (Sonderklasse) und trägt nichts bei.

## Ohne Befund

Aufbewahrungsfristen (10 und 30 Jahre, Grenztage), Stichtag des § 35 Abs 5, Verzugszinsen (ab dem 43. Tag, ‚können‘ gegen ‚sind‘),
Zwischenrechnung, Vorauszahlungsgrenzen, § 67 Abs 3 SKAG, Strafbeträge und Subsidiarität nur in § 93 Abs 2, § 16 Abs 2 (Fassungswechsel).

## Erledigung

| Fund | Geändert |
|---|---|
| 1 | Eingabe `ablehnbarOhneWohnsitz` in `SKAG.Betrieb.Person` (§ 54 Abs 8 SKAG, § 82 Abs 1 StKAG); Frage nennt den Wohnsitz. Die Verordnung nach § 54 Abs 7 bleibt nicht modelliert. |
| 2 | Ausgang `keinePflicht` für `StKAG.Patient.begleitperson` ohne Platz. |
| 3 | `erloschenUnterbrechung` nimmt `jahre` (5 bis 10). |
| 4 | `vollstreckbar` nimmt `rahmen` und Kalender; bei offenem Fristende `offen`. |
| 5 | `obduktionRegel`: offenes Interesse ohne Anordnung ergibt `offen`. |
| 6, 9 | Modulköpfe berichtigt. |
| 7 | Eingabe `Lage.eingewiesen`; beim Verstoß `offen`. |
| 8 | § 84 StKAG unter ‚Nicht modelliert‘, Titel und Tabellenzeile nennen §§ 83 und 85. |
| Prüfblatt | Fehlende Paragraphen gelesen und ergänzt, ‚modelled‘ enger gefasst. |

