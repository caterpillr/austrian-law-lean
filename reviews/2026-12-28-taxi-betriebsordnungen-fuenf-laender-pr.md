# Review 2026-12-28: Taxi-Betriebsordnungen OÖ, NÖ, Salzburg, Tirol und `Fragen/Taxi.lean` (Gegenprüfung vor dem PR)

Geprüft gegen die gespeicherten Volltexte (Fassung 27. 12. 2026), ohne Lean-Lauf; Gegenbeispiele von Hand bzw. durch
Nachrechnen der Definitionen. Erst Normtext, Fragenwortlaut und Signaturen, dann das Modell; danach Abgleich mit dem
Review vom 27. 12. 2026. Neu abgefragt: VwGH-Rechtssätze zu „TaxibetriebsO NÖ 1994 §18“ (1 Treffer, wie angegeben),
LVwG zu „PersonenbeförderungsbetriebsO Tir 2020 §5“ und ABGB § 902 (`NOR12018626`). Von den als „kein Einfluss“
geführten Paragraphen nachgelesen: OÖ § 1, Sbg § 36, Tirol § 2 (Fund 14 zu OÖ § 1; die beiden anderen halten).

## Klasse 1: falsches Ergebnis oder falsche Behauptung

1. `TaxiTirol.auffahrenTirol`: § 14 Abs 3 erlaubt bei Großveranstaltungen das Auffahren „auch außerhalb von
   Standplätzen“. Der zweite Zweig prüft `!aufStandplatz` nicht:
   `auffahrenTirol true true true false true 2000 = some true`, also Auffahren auf dem Standplatz ohne
   Fahrpreisanzeiger im Tarifgebiet, obwohl Abs 2 dort „ausschließlich Taxifahrzeuge mit Fahrpreisanzeiger“ zulässt.
   Fix: `(!aufStandplatz && 1500 < erwarteteBesucher && nahDerVeranstaltung)`; Satz für diesen Fall.
2. `TaxiOOe.aufStandplatzAbstellenVerboten`: § 21 Abs 2 „dürfen auf Taxistandplätzen nicht abgestellt werden“. Die
   Funktion heißt „Verboten“ und liefert bei 16 Minuten `some false`, liest sich also als „nicht verboten“ (Gegenteil;
   entstanden beim Beheben von Fund 9 des Vorreviews). Fix: `some true` (oder in `…AbstellenErlaubt` umbenennen);
   `ausser_fahrdienst_grenze` anpassen.
3. `TaxiNOe.tuerenGenuegen`: § 2 Abs 1 „mindestens vier Türen“; die 1 000 mm gelten nur für den Ersatz zweier Türen.
   `tuerenGenuegen 3 (some 900) = false`, obwohl vier Türen da sind (Fund 5 des Vorreviews nur zur Hälfte behoben).
   Fix: eine schmale Schiebetür zählt als eine Tür; Satz `tuerenGenuegen 3 (some 999) = true`.
   Gleiche Lücke in `TaxiSbg.tuerenSbg`: Eine Schiebetür links kann nicht eingegeben werden; im Docstring sagen, dass sie
   in `drehtueren` als eine Tür mitzählt, oder einen Parameter ergänzen.
4. `TaxiTirol.befoerderungspflichtTirol`: § 10 Abs 1 „Innerhalb des Landes Tirol besteht die Verpflichtung“. Eine Fahrt
   von der Standortgemeinde nach München oder Salzburg ergibt `true`. Fix: Eingabe `fahrtInnerhalbTirols`.
5. `TaxiOOe.ersatzfahrzeugZulaessig`, `Fragen.frage_oo_ersatz`, Befund „Die vier Wochen sind 28 Kalendertage“: § 27
   Abs 1 „längstens jedoch für vier Wochen, gerechnet ab dem Datum …“. Die gesetzliche Grundregel (ABGB § 902 Abs 2,
   jetzt im RIS nachgelesen: Ende am gleich benannten Tag der letzten Woche) führt vom 1. März auf den 29. März. Die
   Frage antwortet für genau diesen Tag fest „Nein“. Ob § 902 für diese Gebrauchsdauer gilt, ist offen, aber dann ist
   Tag 29 offen und nicht „unzulässig“. Fix: `Option Bool` mit `none` für Tag 29, Lesart mit Gegenlesart, Befund und
   Frage anpassen (etwa nach Tag 30 fragen).
6. `TaxiTirol`, Befund „Die Euro-6-Pflicht gilt nur für neue Fahrzeuge“ und `frage_tir_euro6` „Ein neu zugelassenes
   Fahrzeug ohne Euro 6 darf dagegen nicht eingesetzt werden“: § 3 Abs 5 erlaubt die Befreiung durch die
   Bezirksverwaltungsbehörde (`euro6Verwendbar false false true = true`); Abs 3 gilt für jedes neu in den Dienst
   gestellte, auch gebrauchte Fahrzeug. Der zweite Satz des Befunds verlangt zudem, das Fahrzeug müsse „schon im
   Taxigewerbe“ gewesen sein, auch für die Ausnahme. Fix: „Ohne Bestandsschutz (Abs 4) oder Befreiung (Abs 5) braucht
   ein Taxi Euro 6“; Frage: „… ohne Befreiung nach Abs 5 darf es nicht eingesetzt werden“.
7. `TaxiTirol`, Abschnitt „Rechtsprechung“: „LVwG-2021/25/0314-3 … (Entscheidungstext, kein Rechtssatz)“. Zu dieser
   Entscheidung gibt es einen Rechtssatz (besetzt ist ein Taxi auch auf der Hinfahrt zur bestellten Fahrt und beim Warten
   auf den Fahrgast). Fix: als Rechtssatz des LVwG Tirol führen; die Einordnung „Auslegung zu § 5 Abs 1 und § 17 Abs 1“
   auf § 5 Abs 1 (Beleuchtung) beschränken, § 17 wird dort nicht ausgelegt. Die Lesart für `besetzt` in
   `parkenAufStandplatzTirol` und `haltenTirol` nennen.

## Klasse 2: zu sicher oder Bedingung fehlt

8. `TaxiSbg.aufnahmeAusserhalbStandortZulaessig`: § 26 Abs 2 „nur … wenn“ ist notwendig; die Identität liefert
   „zulässig“. Fix: `if auftrag then none else some false`.
9. `aufStandplatzZulaessig` (NÖ § 18 Abs 2), `abstellenAufStandplatzSbg` (§ 35 Abs 2), `parkenAufStandplatzTirol`
   (§ 16 Abs 3), `bereithaltenZulaessig` (Tirol § 15 Abs 1: auch öffentlicher Ort, Standortgemeinde, zugelassenes
   Fahrzeug), `standplatzBezugSbg` (§ 37 Abs 1 „nach Maßgabe des § 26 nur mit“; auch § 33 Abs 1):
   `true` aus dem Fehlen eines Verbots. Fix: `none` statt `true`, oder Namen `…nichtAusgeschlossen…`.
   Ebenso `auftragUebernehmbarSbg/Tirol`.
10. `auffahrenNOe/Sbg/Tirol`: `some false` trotz „sofern besondere straßenpolizeiliche Anordnungen nicht …“ (NÖ § 15
    Abs 1, Sbg § 34 Abs 1, Tirol § 14 Abs 1). Sbg § 34 Abs 3 (nicht öffentliche Vorfahrten an Flughäfen und
    Bahnhöfen, Auffahren mit Erlaubnis gestattet) fehlt: dort ist `some false` falsch. Fix: Eingaben ergänzen.
11. `TaxiSbg.masseSbg`/`frage_sbg_laenge` „Darf ich es in Salzburg einsetzen? Nein“: § 15 Abs 4 (früherer Mietwagen
    beim bisherigen Zulassungsinhaber muss § 15 nicht erfüllen) und § 42 (Ausnahme des Landeshauptmanns von § 15 Abs 2)
    werden nicht genannt; § 44 Abs 3 und Abs 10 Satz 2 (Altfahrzeuge) fehlen ganz. Fix: Frage auf „ohne Ausnahme und
    Bestandsschutz“ einschränken und beides nennen.
12. `TaxiTirol.preisbildungTirol`: § 7 Abs 1 „Sofern im § 14 Abs. 1a, 1b und 1c … nichts anderes bestimmt ist“: Solche
    Fahrten ergeben `.verordneterTarif`; auch das Kopfzitat lässt den Vorbehalt weg. Fix: Eingabe mit Ausgang
    „nicht geregelt“, Zitat vollständig.
13. `parkenGestattetAbs1`: § 21 Abs 1 gilt nur für „im Fahrdienst befindliche“ Fahrzeuge; ohne diese Eingabe `some true`
    auch außer Fahrdienst. `ersatzfahrzeugZulaessig`/`ersatzTirol`: „nur unter Einhaltung“ der folgenden Absätze, das
    Ergebnis heißt dennoch zulässig. `TaxiTirol.haltenTirol`: § 17 Abs 2 verlangt „offensichtlich“; `umgehungszweck`
    lässt das Wort weg. Fix: Eingaben bzw. Namen und Docstrings einschränken.
14. OÖ § 1 Abs 2 (Repräsentationsfahrzeuge für besondere Ereignisse, über eine Stunde, sind von der ganzen Verordnung
    ausgenommen) ändert die Ergebnisse von `tuerenGenuegen`, `laengeGenuegt`, `dachschildErfuellt` und steht weder als
    Annahme noch unter „Nicht modelliert“. OÖ § 7 und § 31 Abs 2 (Ausnahmen von § 6) gehören an dieselbe Stelle.
15. NÖ § 4 Z 5: Bestandsfahrzeuge „dürfen … weiterhin zur Ausübung“ verwendet werden. Ob das auch Türen, Länge und
    Kofferraum (§§ 2, 3) deckt, ist offen; der Kopf führt Z 5 nur als Ausnahme zu Euro 6. Fix: als offene Lesart nennen.
16. `Fragen/Taxi.lean`: `frage_sbg_fahrpreisanzeiger` und `frage_sbg_hund` nennen Salzburg weder in Frage noch Antwort
    (in OÖ, NÖ, Tirol gilt das nicht so); die Tirol-Antworten nennen nur „TPBBO 2020“. Fix: Land nennen.

## Klasse 3: Text und Genauigkeit

17. `TaxiNOe`, Befund: `standplatz_nicht_geregelt` gibt es nicht; gemeint ist `auffahren_schweigt`.
18. `TaxiSbg`: „Nicht modelliert“ nennt „Wechselgeld … nach § 32“, `wechselgeldSbg` modelliert es. § 32 fehlt in Titel,
    Dokumentnummern, Zitaten, Modultabelle und in `stand/SbgTaxiBO-10000848.json`. § 13 fehlt in der OÖ-Modultabelle.
19. `TaxiTirol`: „Nicht modelliert“ nennt „§ 14 Abs 2 bis 5 (Großveranstaltungen …)“ und „§ 5 Abs 2 bis 4“; § 14 Abs 2,
    3 und § 5 Abs 4 sind modelliert.
20. `frage_oo_tueren`: Drei Drehtüren plus eine Schiebetür sind schon gezählt vier Türen, die Lesart „zählt als zwei“
    spielt keine Rolle. Fix: mit zwei Drehtüren fragen.
21. OÖ Lesart 4 und „Nicht modelliert“ (§ 31 ist nicht Euro 6, sondern Klimaanlage und alte Ausnahmen), Docstring
    `fahrpreisanzeigerSbg` („schweigt die Vorschrift nicht …“), NÖ „über die Verschiebbarkeit“ und `frage_noe_halten`
    („Ort ohne Standplatz außerhalb einer Taxistandplatzfläche“) sind unverständlich oder ungenau.

Zählung: Klasse 1: 7, Klasse 2: 9, Klasse 3: 5, Klasse 4: 0.

## Erledigung

Alle Funde am Normtext geprüft. Pfade unter `AustrianLawLean/`.

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `auffahrenTirol` lässt die Großveranstaltung nur außerhalb von Standplätzen wirken; Satz `auffahren_tirol_standplatz`. |
| 2 | Behoben: `aufStandplatzAbstellenVerboten` gibt `some true`. |
| 3 | Behoben: schmale Schiebetür zählt in `TaxiNOe.tuerenGenuegen` als eine Tür; Docstring von `tuerenSbg` erklärt die Tür links. |
| 4 | Behoben: Eingabe `fahrtInTirol`, außerhalb `none`. |
| 5 | Behoben: `ersatzfahrzeugInFrist` (Tag 29 `none`), Lesart mit Gegenlesart (§ 902 Abs 2 ABGB), Befund und Frage angepasst. |
| 6 | Behoben: Befund und Frage nennen Abs 4 und Abs 5. |
| 7 | Behoben: Rechtssatz genannt, Einordnung auf § 5 Abs 1 beschränkt, Lesart zu `besetzt` ausgewiesen. |
| 8 | Behoben: `aufnahmeAusserhalbStandortZulaessig` ist `some false` oder `none`. |
| 9 | Behoben: alle genannten Funktionen geben `some false` oder `none`, nie „zulässig“ aus dem Fehlen eines Verbots. |
| 10 | Behoben: Eingabe `besondereAnordnung` in allen drei Ländern, Salzburg § 34 Abs 3 als Eingabe; auf dem Standplatz `none`. |
| 11 | Behoben: Frage eingeschränkt, § 15 Abs 4, § 42 und § 44 unter „Nicht modelliert“ genannt. |
| 12 | Behoben: Eingabe `andersBestimmt`, Zitat vollständig. |
| 13 | Behoben: Eingabe `imFahrdienst`; `…InFrist` nennt, dass nur die Frist geprüft ist; `offensichtlicheUmgehung`. |
| 14 | Behoben: Annahme und „Nicht modelliert“ nennen § 1 Abs 1 und 2 sowie § 31 (§ 7 war genannt). |
| 15 | Behoben: als offene Lesart in `TaxiNOe` ausgewiesen. |
| 16 | Behoben: Fragen und Antworten nennen das Land. |
| 17, 18, 19 | Behoben (Satzname; § 32 mit Dokumentnummer und Zitat; „Nicht modelliert“). |
| 20 | Behoben: Frage mit zwei Drehtüren. |
| 21 | Teilweise behoben (OÖ Lesart 4 und § 31, Docstring Salzburg, NÖ „Nicht modelliert“, `frage_noe_halten`). |

## Zweite Durchsicht: Aussagen

Eine weitere Gegenprüfung nur der Lean-Aussagen, und eine blinde Nachrechnung der 11 Fragen allein aus den
Verordnungstexten (sie stimmte in allen Fällen mit dem Modell überein).

| Fund (Klasse) | Erledigung |
|---|---|
| `TaxiSbg.auffahrenSbg`: Doc-Kommentar und Reihenfolge widersprachen sich (1) | Flughafen und Bahnhof gelten als eigener Fall (Lesart, benannt); bei Anordnung sonst `none`, auch bei Großveranstaltung |
| `TaxiSbg.masseSbg`: Sitzbedingung nur beim erweiterbaren Kofferraum (1) | als Lesart im Doc-Kommentar |
| Sbg Befund zum Fahrpreisanzeiger zu weit (1) | „ohne verbindlichen Tarif“, „bei verbindlichem Tarif“ |
| `TaxiTirol.tierAufSitzplatzZulaessig` erlaubte aus einem bloßen Verbot (1) | `Option Bool`: `some false` oder `none` |
| `TaxiOOe.fassungGiltAm` und Kopf (1, 2) | Inkrafttretensdatum laut RIS benannt; als eigenständiger Hinweis beschrieben, ebenso in Sbg und Tirol |
| NÖ Beförderungspflicht ohne Satz für das Tarifgebiet (2) | `befoerderungspflicht_tarifgebiet` |
| Befunde, die nur Definitionen entfalten (2) | in allen vier Köpfen als Wortlaut und Lesart mit Beispiel gekennzeichnet |
| `frage_tir_euro6`: bisheriger Zulassungsbesitzer (2) | Frage und Doc-Kommentar ergänzt |
| Tirol Standplatz ohne Fahrpreisanzeiger und § 8 Ausnahme (2) | als Lesart nach dem Wortlaut benannt |
| Sbg § 27 „rechtswidrig“ ohne Zitat und Beispiel (2) | zitiert und mit Beispiel |
| Texte (3): OÖ Befund, NÖ Fahrpreisanzeiger, § 18 Abs 3, Tirol Lesart 2, Tiere in NÖ, Frage ohne Land | berichtigt |
| Doppelte Satznamen, fehlende Grenzseiten, `strafbarSbg`, § 13 Abs 4 in Titel und Tabelle (4) | Namen je Land, Beispiele ergänzt, Doc-Kommentar und Tabelle berichtigt; weitere Grenzbeispiele zu `Auftrag` und `haltenTirol` nicht ergänzt |
