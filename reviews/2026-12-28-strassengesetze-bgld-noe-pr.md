# Review Straßengesetze Burgenland und Niederösterreich: `BgldStrG/{Baulast,Gueterweg,Benuetzung}`, `NOeStrG/{Kosten,Sondernutzung}`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Zweiter Durchgang nach `reviews/2026-12-27-strassengesetze-vier-laender-rest.md`, besonders für die danach geänderten Signaturen. Zuerst
Gesetzestext und Signaturen, dann die Module. Zusätzlich gelesen: Bgld §§ 2, 16, 43 (`LBG40028075`, `LBG40005853`, `LBG40028083`) und
NÖ §§ 4, 26, 27 (`LNO40082840`, `LNO40007556`, `LNO40082868`). Nichts gebaut, Ergebnisse aus den Definitionen abgelesen.

Ohne Befund: die Änderungen an `grenzstrasseAnteileCent`, `obmannGewaehlt`, `landesbeitragHoechstensCent` (Bgld),
`auflassungVoraussetzung`, `gehtAufNachfolgerUeber`, `markierungZuDulden`/`wegeerhaltungZuDulden`; Wahlfenster, Drittel-Erfordernis,
`auflageGenuegt`, `darfGebildetWerden`, `unternehmenTraegtMehrkosten`.

## Klasse 1 (falsches Rechtsergebnis)

**1. `NOeStrG/Kosten.grunderwerb` (und `grunderwerbAm`): Grunderwerb der Gemeindeteile an übertragenen Straßen.**
Text § 15 Abs 4: bei den 2002 übertragenen Straßen „hat die Gemeinde im Ortsbereich die Bau- und Erhaltungskosten zu tragen“ (Z 1 bis 5:
etwa Parkplätze, Abstellstreifen, Gehsteige); § 15 Abs 1: „Die Kosten des Baues (einschließlich des Grunderwerbs)“.
Modell: `grunderwerb true true = .strassenerhalter`, auch für den Grund eines Parkplatzes. `## Nicht modelliert` nennt die Lücke, die Funktion
antwortet trotzdem fest.
Vorschlag: Eingabe `teilNachAbs4 : Bool` (im Ortsbereich eines übertragenen Straßenteils): dann `.gemeinde` (bei Z 1 und 2 mit deren
Ausnahmen offen, also lieber `Option` und `none`).

## Klasse 2 (fehlende Voraussetzung, Schweigen, offene Lesart)

**2. `BgldStrG/Baulast.ortsgebietBaukosten`, `asphaltierungFreiland`: „nicht geregelt“, wo § 11 Abs 1 das Land nennt.**
Text § 11 Abs 1: „Der Bau und die Erhaltung von Landesstraßen B und Landesstraßen L erfolgt aus Landesmitteln, insoweit sich nicht aus den
folgenden Bestimmungen etwas anderes ergibt.“
Modell: Nebenfahrbahn, Parkplatz, Unterführung ohne Einvernehmen, Oberbau vor dem 2. 10. 2005 und Asphaltierung ohne Gemeindewunsch geben
`nichtGeregelt`. `ortsgebietErhaltung .fahrbahn` wendet § 11 Abs 1 dagegen an.
Vorschlag: in diesen Fällen `.land` mit Hinweis auf § 11 Abs 1 im Docstring (Tag `p11/abs1` statt `@nicht-modelliert`); Docstrings, Lesarten und
Beispiele nachziehen. Die offenen `none`-Fälle (1. 10. 2005, alte Parkplätze, Schutzweg) bleiben.

**3. `BgldStrG/Benuetzung.anschlussAenderungKosten`: § 16 Abs 1 fehlt.**
Text § 35 Abs 1 Satz 4: „sowie ihrer allfälligen Änderungen […] die Bestimmungen des § 16 Abs. 1 bleiben unberührt“; § 16 Abs 1: Unterbricht der
Bau einer Straße Zu- und Abfahrten, „so hat der Straßenerhalter auf seine Kosten die erforderlichen Vorkehrungen […] zu treffen“.
Modell: `anschlussBaukosten` hat die Eingabe `vonStrassenbauUnterbrochen`, `anschlussAenderungKosten` nicht; eine wegen des Straßenbaus nötige
Änderung trifft fest den Erhalter des Angeschlossenen.
Vorschlag: dieselbe Eingabe ergänzen (`true`: `none` oder ein eigener Träger „Straßenerhalter“).

**4. `BgldStrG/Gueterweg.aufgeloest`, `aufgeloest_gdw`: `false` aus einer bloß hinreichenden Bedingung.**
Text § 23 Abs 2: „so gilt die Interessentengemeinschaft als aufgelöst, wenn …“ (Fiktion).
Modell: ohne die drei Voraussetzungen fest „nicht aufgelöst“, „genau dann“ im Satz.
Vorschlag: `if … then some true else none`, oder umbenennen in `aufloesungsfiktionGreift` samt Docstrings.

**5. `BgldStrG/Gueterweg.genehmigt`: Tag der Untersagung als offene Lesart fest verdrahtet.**
Text § 19 Abs 4: „wenn seitens der Gemeinde nicht binnen vier Wochen ab Einlangen die Bildung … untersagt wird“.
Modell: maßgeblich ist der Tag, an dem die Untersagung „erging“. Ein am letzten Tag datierter, aber erst danach zugestellter Bescheid hindert
so die Fiktion, obwohl ein Bescheid erst mit der Zustellung wirkt.
Vorschlag: `untersagtAm` als Tag der Zustellung definieren (Docstring, Lesart).

## Klasse 3 (Unschärfe)

**6.** `NOeStrG/Sondernutzung.vereinbarungsbedarf`: § 26 Abs 1 („Sämtliche Bescheide bleiben bestehen. Nach § 5 Abs. 2 und 3 NÖ
Landesstraßengesetz … erteilte Bewilligungen sind nach der bisherigen Rechtslage zu behandeln.“): Der zweite Satz fehlt im Kopf; für eine so
bewilligte Benützung ist `vereinbarungNoetig` nicht gesichert (Inhalt des alten § 5 nicht gelesen). Vorschlag: Satz unter Geltungsbeginn nennen.

**7.** `NOeStrG/Kosten.landesbeitragHoechstensCent`/`wiederherstellungTraeger`: § 15 Abs 4 Z 5 ist getaggt, die Grundregel (die Gemeinde trägt im
Ortsbereich Bau- und Erhaltungskosten der Über- und Unterführungen) rechnet keine Funktion. Vorschlag: unter `## Nicht modelliert` nennen.

**8.** `BgldStrG/Benuetzung.markierungZuDulden`, `wegeerhaltungZuDulden`: `true` ohne Vorbehalt der Verordnung nach § 26 Abs 3 („kann die
Behörde durch Verordnung Beschränkungen der Wegefreiheit … verfügen“). Vorschlag: im Docstring nennen.

**9.** `BgldStrG/Gueterweg`: Enthaltungen (§ 20 Abs 6, „abgegebenen Stimmen“) sind eine benannte Lesart ohne Beispiel, das den Unterschied zeigt.

## Klasse 4 (Prosa)

**10.** `ortsbereich_grunderwerb_gdw`, `aufgeloest_gdw`, `beitrag_hoechstens_haelfte` entfalten nur die Definition und stehen als Schlüsselsätze
in der Modultabelle (AGENTS.md 3.2).

**11.** `BgldStrG/Baulast.lean`, Kopf: LGBl. Nr. 34/2025 änderte nach § 43 Abs 5 auch § 12 Abs 2, nicht nur den Entfall von Abs 3.

## Prüfblatt, Stichproben „ohne Wirkung“

- Bgld § 2 (Bestandteile): vertretbar (Begriff; die Funktionen nehmen den Anlagenteil als Eingabe).
- Bgld § 43: nicht ganz. Abs 1 setzt § 12 Abs 6 rückwirkend mit 1. 4. 2002 in Kraft; das berührt `ortsgebietErhaltung`, das vor dem 23. 5. 2025
  `none` sagt (vorsichtig, nicht falsch). Vorschlag: im Kopf erwähnen.
- NÖ § 27: richtig für die modellierten Funktionen (Abs 3 betrifft von §§ 15 bis 18 nur § 17 Abs 2). Der in derselben Gruppe geführte § 26 hat
  in Abs 1 eine Übergangsregel (Befund 6).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `grunderwerb` und `grunderwerbAm` haben die Eingabe `teilNachAbs4`; bei übertragenen Straßen und einem Teil nach Abs 4 `none`. |
| 2 | `ortsgebietBaukosten` und `asphaltierungFreiland` geben in diesen Fällen `.land` (§ 11 Abs 1, jetzt zugeordnet). |
| 3 | `anschlussAenderungKosten` hat die Eingabe `vonStrassenbauUnterbrochen`, dann `none`. |
| 4 | `aufgeloest` gibt `some true` oder `none`. |
| 5 | `genehmigt`: `untersagtAm` ist der Tag der Zustellung. |
| 6 | Im Kopf von `NOeStrG/Sondernutzung` genannt. |
| 7 | Unter „Nicht modelliert“ genannt. |
| 8 | Vorbehalt der Verordnung im Docstring. |
| 9 | Beispiel zu den Enthaltungen ergänzt. |
| 10 | Modultabellen nennen andere Sätze; `aufgeloest_gdw` als Entfaltung gekennzeichnet. |
| 11 | Kopf berichtigt. § 43 Abs 1 nicht ergänzt: Das Modell sagt vor dem 23. 5. 2025 ohnehin nichts. |
