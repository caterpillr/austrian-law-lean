# Review ASVG-Restpaket (AP ASVG-28), Branch asvg-rest

Stand 30. Dezember 2026. Nur gelesen, nichts gebaut, keine Mutation, kein Gate. Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 2 · K2: 3 · K3: 3 · K4: 2**

## K1 (falsches Rechtsergebnis)

### K1-1 § 176 Abs 1 Z 5/Z 13: nicht Versicherte bei der Prüfung bekommen „nein“
`ASVG/Gleichgestellt176.lean:181` (`z5`), `:249` (`z13`), `:331` (`leistungen`).

Z 13: „… sofern die Teilnahme an diesen Prüfungen nicht in den Anwendungsbereich der Z 5 oder 8 fällt.“ Abs 3: Leistungen ohne Versicherung für „Z 2, 3, 6 bis 8, 10 und 13“.

Z 13 wiederholt die Prüfungsliste der Z 5. Sinn hat das nur, wenn Z 5 nicht für jeden gilt (Z 5 spricht vom Fortkommen „des Versicherten“), Z 13 also die nicht Versicherten auffängt. Das Modell gibt für `leistungen (.bildung .lehrabschlussOderAusbilder) false false` aber `nein`. Wer die naheliegende Ziffer 5 wählt, erfährt fälschlich, dass es nichts gibt. Auch der Docstring von `z13` erklärt `unterZ5OderZ8` nicht: Wer dort `true` eingibt, weil die Prüfung in der Liste der Z 5 steht, bekommt ebenfalls `nein`.

Vorschlag: Bei Prüfungen (nicht Kursen) und fehlender Versicherung in `leistungen` nach Z 13 rechnen, oder mindestens `offen` mit ausgewiesener Lesart und einem Satz dazu.

### K1-2 § 176 Abs 1 Z 5: Voraussetzung „Mitgliedschaft nach § 1 Abs 2 WKG“ fehlt
`ASVG/Gleichgestellt176.lean:172` (`befaehigung`), `:184`.

„… sonstigen Befähigungs- und Konzessionsprüfungen, deren Ablegung eine Voraussetzung für die selbständige Erwerbstätigkeit ist, **die die Mitgliedschaft nach § 1 Abs. 2 des Wirtschaftskammergesetzes 1998 … begründet**“ (ebenso Z 13).

Eingabe ist nur `voraussetzungSelbstaendigeTaetigkeit`, der Docstring nennt die Kammer nicht. Eine Befähigungsprüfung für einen freien Beruf außerhalb der Wirtschaftskammer ergibt so `ja`.

Vorschlag: eigene Eingabe `begruendetWkMitgliedschaft`; Docstring von Z 13 (`genanntePruefung`) entsprechend.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

### K2-1 Frage Kinderzuschuss: Voraussetzung Kindeseigenschaft fehlt
`Fragen/AsvgUnfall.lean:39-40`. § 207 Abs 1: „für jedes Kind (§ 252)“.

Die Antwort sagt „Ja, … je Kind“ und „Ab dem 18. Geburtstag eines Kindes müssen Sie den Zuschuss beantragen“. Ein Laie liest: Auch für erwachsene Kinder gibt es ihn, man muss nur einen Antrag stellen. Nach § 252 gilt das nur etwa bei Ausbildung (bis 27) oder Erwerbsunfähigkeit. `jeKind` prüft die Kindeseigenschaft nicht, `anspruchFuerKind` schon.

Vorschlag: „Ja, für Kinder unter 18 … Danach nur, solange das Kind noch als Kind zählt, etwa in Ausbildung bis 27, und nur auf Antrag.“ (vorher § 252 im Wortlaut prüfen).

### K2-2 Zwei Funktionen beantworten § 176 Abs 1 Z 2 verschieden
`ASVG/Arbeitsunfall.lean:390` (`gleichgestellt`, unverändert) gegen `Gleichgestellt176.z2`.

Rettung ohne unmittelbare Gefahr oder eine Hilfe nur für Tiere: alt `gleichgestellt .rettungOderBlutspende false false = true`, neu `nein`. Die alte Funktion gibt `ja` aus den bloßen Ausschlüssen. `asvg_gleichstellung_wie_bisher` prüft nur den Fall `giltMenschen = true`, Gefahr `ja`. Das Entscheidungsbaum-Blatt „Freizeit“ verlinkt noch die alte Funktion.

Vorschlag: alte Funktion aus der neuen definieren (mit Gefahr und Menschenbezug als Eingaben) oder entfernen, Link im Baum umstellen.

### K2-3 `einschraenkungFuerHinterbliebene` gibt nur die Eingabe zurück und trägt `@key`
`ASVG/Dienstgeberhaftung.lean:167`. `.ja → .ja`, sonst `.offen`; gerechnet wird nichts, `ergebnis` benutzt sie nicht. Ebenso knapp: `angerechneteSonderzahlung` (`BemessungUnfall.lean:508`, wählt zwischen zwei Eingaben, nicht in `grundlage179` eingebaut) und `grundlageMit180` (`:502`, bei HIL die Eingabe `normal`).

Vorschlag: Satz 2 in `Fall` aufnehmen (Anspruchsteller Hinterbliebene, Tod infolge) und in `ergebnis` rechnen, sonst `@nicht-modelliert`.

## K3 (fehlende Prüfung)

### K3-1 Entscheidungsbaum Arbeitsunfall führt bei Alkohol und Unterbrechung zu „Meist Arbeitsunfall“
`ASVG/DiagrammArbeitsunfall.lean:161`. Heimweg nach längerem Gasthausbesuch oder schwer betrunken: Die Antwort „Weg zur oder von der Arbeit“ endet im Blatt „Meist Arbeitsunfall“. Die neuen Funktionen geben dafür `nein` oder `offen`. Der Bericht nennt das „kein Widerspruch“; „Meist“ mildert, warnt aber nicht.

Vorschlag: eine Zeile im Blatt („Nicht, wenn Alkohol der wesentliche Grund war; nach längerer privater Pause prüfen lassen.“) oder eine Frage im Baum.

### K3-2 Z 4: „statutarisch“ ergibt ohne Einschränkung `ja`
`ASVG/Gleichgestellt176.lean:152`, `:159`. RS0114484 verlangt eine „öffentlich-rechtliche Arbeitsverpflichtung; die Erfüllung einer bloß privatrechtlichen … Verpflichtung begründet keinen“ Schutz. Wer eine Pflicht aus Vereinsstatuten als „statutarisch“ eingibt, bekommt `ja`. Vorschlag: Docstring „öffentlich-rechtliche Satzung“ oder eigene Eingabe.

### K3-3 Gründe zu § 644 Abs 4 und § 653 Abs 3 tragen nicht ganz
`ASVG/Fortwirkend617.lean:161`, `:177`.
- § 644 Abs 4: „auch für die Zeit nach dem 31. März 1959 … höchstens 180 Versicherungsmonate“. Zahl und Zeitgrenze sind ohne § 502 Abs 4 rechenbar (Grenze für die nachentrichtbaren Monate); „nicht gelesen“ ist kein Grund.
- § 653 Abs 3: Ob die alte Fassung gilt (geboren vor dem 1. Jänner 1955), ist rechenbar, auch wenn die Bemessung selbst offen bleibt. Heute Erstantragende sind über 70, der Fall ist selten, aber möglich (auch Hinterbliebene: am Wortlaut nicht geprüft).
- § 9 (Verordnungsermächtigung, „kann“): Grund trägt.

## K4 (Text)

### K4-1 „Unmittelbare Gefahr“ als Gesetzesinhalt dargestellt
`Fragen/AsvgUnfall.lean:18`, `site/beitraege/befunde/ASVG-28.md:2`. Das Merkmal steht nicht in § 176, es stammt aus RS0084073. Beide Texte zitieren nur das Gesetz. Vorschlag: „nach der Rechtsprechung muss die Gefahr unmittelbar sein“. Im Modul ist es als Rechtsprechung ausgewiesen.

### K4-2 Fragen ohne nächsten Schritt
Retten, Alkohol und Gasthaus nennen keine Meldung. Vorschlag je ein kurzer Satz: „Melden Sie den Unfall der Unfallversicherung (AUVA).“

Nebenbei: § 178 Abs 2 trägt jetzt zweimal `@key` und wird zweimal gerechnet (`Versehrtenrente.bemessungsgrundlageMitSonderzahlung`, `BemessungUnfall.bemessung`); die Doppelung bestand schon.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `z1` | § 176 Abs 1 Z 1 | stimmt; Personalvertretung `offen` (vorsichtig) |
| `z2`, `fallgruppe` | Z 2 | Wortlaut und Ausschlüsse stimmen; Unmittelbarkeit und Menschenbezug aus RS0084073, RS0107976, RS0107977; Organspende „nach dem OTPG“ nicht Eingabe |
| `z3` | Z 3 | stimmt |
| `z4` | Z 4 | K3-2 |
| `z5` | Z 5 | K1-2; sonst stimmt (RS0110220) |
| `z6` | Z 6 | stimmt (RS0084172, RS0084264) |
| `z7a`, `z7b` | Z 7 lit a, b | stimmt |
| `z8` bis `z12` | Z 8 bis 12 | stimmt |
| `z13` | Z 13 | K1-1 |
| `krankheitGleichgestellt` | Abs 2 | stimmt |
| `leistungen` | Abs 3 | Ziffern und Karenzkurs stimmen; K1-1 |
| `wegGleichgestellt` | Abs 5 | stimmt; Kinderweg `offen` |
| `rettungImNachbarstaat` | Abs 4 | unverändert, nur Schlüssel |
| `istHomeoffice`, `naheAngehoerige`, `istCoworking` | § 175 Abs 1a Z 1 | stimmt |
| `wegZumStaendigenAufenthaltsort` | § 175 Abs 2 Z 1 | stimmt |
| `alkoholStehtNichtEntgegen` | RS0084617 | am Rechtssatz belegt |
| `unterbrechungStehtNichtEntgegen` | RS0083967, RS0084717 | am Rechtssatz belegt (verspäteter Antritt nicht erwähnt) |
| `ergebnis`, `einschraenkung…` | § 333 | Vorsatz, Abs 3, Aufseher stimmen; K2-3. „Teilnahme am allgemeinen Verkehr“ steht in der geltenden Fassung nicht |
| `jeKind`, `gesamt`, `anspruchFuerKind` | § 207 | 10 %, 76,31 €, Deckel mit BMGL, Abs 2 stimmen. Basis samt Zusatzrente folgt schon aus Satz 2; „je Kind“ ist durch Zusprüche gestützt (Praxisfall 34). Abrunden ist Annahme |
| `festJahr`, `schuelerJahr`, Konstanten 2027 | §§ 181, 181b | alle sechs Beträge an BGBl. II Nr. 386/2026 bestätigt, Rundung stimmt, Altersgrenzen stimmen |
| `mitHoeherversicherung`, `grundlageLitK`, `grundlage360fach` | § 181 | stimmt |
| `angerechneteSonderzahlung` | § 179 Abs 1 Satz 3 | inhaltlich richtig, K2-3 |
| `ermessen182`, `massstabErwerbstaetigkeit` | § 182 | stimmt |

Werkzeuge: `stellen.py --streng` über die sechs Module 143/143, 306/306, 0 Warnungen; `stellen.py` 0 Fehler (217 Warnungen im Bestand); `hinweise.py` 0/0; `kernlogik.py` 0 harte Verstöße; Vorprüfung 3 Hinweise zu bestehenden Namen; `zitate.py --offline` meldet nur Stellen in `Arbeitsunfall.lean` (Materialien) laut Bericht Bestand.

## Übersichtsseiten

Keine dringende Ergänzung.

## Nicht geprüft

Kein Bau, keine Mutation, keine Link-Prüfung. §§ 205, 205a, 178, 180, 203 (nur neue Schlüssel an alten Funktionen) nicht am Wortlaut verglichen. RS0083720, RS0111442 nicht nachgelesen. § 252 nicht im Wortlaut gelesen. VwGH, VfGH nicht abgefragt. Mitgelieferte frühere Reviews mit „behobenen“ Funden gibt es nicht, daher keine Stichprobe.
