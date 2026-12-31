# Review: Spielapparate Vorarlberg (§§ 1–4, 9) und Oberösterreich (§ 1), zweite Gegenprüfung (31. 12. 2026)

Keine Rechtsauskunft. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, zuerst ohne das erste Review: Module
`VbgSpielG/`, `OoeSpielV/Aggression.lean` und `Fragen/Spielapparate.lean` gegen die Texte zum 31. 12. 2026, die Vorfassungen und
die gespeicherten Entscheidungen. Nur gelesen, nicht gebaut; keine RIS- oder Web-Abfragen.

## Ergebnis

Kein Fund der Klasse 1. Zahlen, und/oder und Grenzen (18 Jahre, drei und fünf Jahre, drei Apparate, zwei Betriebsstätten,
3 000 Euro, Z 1 oder Z 2) entsprechen dem Text. § 2 Abs 2 bis 5 ist in den Fassungen 2007 und 2026 wortgleich. Die Kundmachung
der oberösterreichischen Verordnung am 30. 8. 2002 (LGBl. Nr. 73/2002) und damit die Geltung ab 31. 8. 2002 ist belegt.

## Klasse 2 (falsche oder überzogene Aussage)

1. `VbgSpielG/Geldspielapparat.lean`, Kopf, „Rechtsprechung“, letzter Punkt: „Ob das Landesrecht daraus eine Ausnahme macht, ist
   nicht entschieden“. VwGH 2011/02/0127 entscheidet genau das: Wegen der Einschränkung in § 1 Abs 5 erster Satz liegen keine
   Spielapparate bzw. Geldspielapparate im Sinn des Vorarlberger Gesetzes vor, die Bestrafung erfolgte zu Unrecht. Der Punkt
   widerspricht damit auch dem ersten Punkt. `bauartGeld` öffnet nichts (bei `vermoegenswert = true` ist das Ergebnis `ja`).
   Der Klammersatz „(Keine Spannung: Der Satz zu Satz 1 …)“ verweist auf nichts, was im Kopf steht.
2. Ebenda und `VbgSpielG/Bewilligung.lean`: VwGH 2011/02/0127 und 2008/02/0359 ergingen zum Glücksspielgesetz vor der Novelle
   BGBl. I Nr. 73/2010 (§ 4 Abs 2 in der Fassung BGBl. I Nr. 59/2001, Tatzeit 2009). Die Köpfe sagen das nicht, obwohl die
   Antworten für 2026 gelten.
3. Ebenda, VwGH 2008/02/0359: Wiedergegeben ist nur die Zusatzbegründung zur elektronischen Lotterie. Tragend entschied das
   Erkenntnis, dass die Terminals (mit Multigame-Platine, Server in einem anderen Bundesland) Geldspielapparate nach § 1 Abs 3
   sind, nach § 4 verboten, und die Bewilligung zu Recht versagt wurde. Ohne diesen Satz wirkt 2011 als einzige Linie zu
   Server-Geräten. In `Bewilligung.lean` fehlt außerdem, dass der wiedergegebene Satz den Fall der elektronischen Lotterie
   betrifft.
4. `VbgSpielG/Bewilligung.lean`, Beispiel zu `achtzehnVollendet ⟨2009, 1, 1⟩ ⟨2026, 12, 30⟩`: „auch am Tag vor dem Geburtstag,
   ist das Alter nicht vollendet: ‚nein‘“. Der Tag vor dem Geburtstag ist der 31. 12. 2026, dort ergibt das Modell `offen`
   (Beispiel darüber). Der 30. 12. ist zwei Tage davor.

## Klasse 3 (fehlende Ausnahme oder Lesart)

5. § 3 fehlt bei Bewilligung und Strafe. Musikautomaten, rein sportliche Schießanlagen und Kindergeräte (und die durch
   Verordnung ausgenommenen) sind von § 2 ausgenommen. `erteilbar`, die Obergrenzen, „Nicht modelliert“ von `Bewilligung.lean`
   und die Fragen zur Anzahl („Je Lokal höchstens drei Spielapparate“) und zur Strafe („ohne Bewilligung“) sagen das nicht.
   Gegenbeispiel: ein Musikautomat ohne Bewilligung ist nicht schon deshalb strafbar; vier Musikautomaten sind kein Verstoß
   gegen § 2 Abs 5.
6. `Bewilligung.befristungZulaessig`: Der Grenztag (Beginn 1. 3. 2026, Ende 1. 3. 2029) ist `ja`. Der Kopf nennt selbst die
   Gegenlesart, nach der die Frist einen Tag früher endet. Nach der Regel zu offenen Lesarten wäre dieser Tag `offen` (ebenso bei
   fünf Jahren), sonst legen Satz und Frage ein offenes Ergebnis fest.
7. `Geldspielapparat.verbotenAm` (1986 bis 1996): § 1 Abs 5 verwies damals für Warenausspielungen auf „Art. III der
   Glücksspielgesetznovelle 1976“, nicht auf § 4 Abs 3 GSpG. „Nicht verglichen“ stimmt nicht mehr: Die Fassungen 1986 und 1994
   liegen vor und weichen ab. Die Funktion gibt trotzdem `ja`/`nein`; das Feld `warenausspielung` meint die heutige Fassung.
8. Befund in `Geldspielapparat.lean`: „Ein Geldspielapparat ist nach § 4 verboten, unabhängig davon …“ ohne „im
   Geltungsbereich (§ 1 Abs 5)“. Der Satz `geld_verboten` setzt `geltung g = ja` voraus.
9. `Strafen.lean`, Befund zur Höhe: `strafeZulaessig` lässt auch 0 Cent zu. Die allgemeine Mindeststrafe des § 13 VStG
   (7 Euro; aus Kenntnis des Prüfers, Text nicht in den Unterlagen) fehlt unter „Nicht modelliert“.
10. `Strafen.Tatumstand.versucht`: wirkt nur auf lit c. Der Versuch nach lit a (etwa versuchtes Aufstellen) ist ebenfalls
    strafbar (§ 9 Abs 4) und nur über `verstoss` ausdrückbar; das Feld sagt das nicht.

## Klasse 4

11. Die vier Modulköpfe verweisen auf `state/ris-web/spielapparate-vbg-ooe/` und auf einen „Reader“. Beides gibt es im
    Repository nicht.
12. `Bewilligung.lean`, „Nicht modelliert“, § 2 Abs 8: „die Plakette-Gesetze der Familie (`Aussehen` und `Beschaffenheit`)“ ist
    unverständlich; es sind Verordnungen, und die Namen in Code-Schrift sind keine Deklarationen (der Bau der Webseite löst
    solche Namen auf).
13. `Aggression.lean`, „Rechtsprechung“: Die 85 Treffer gehören zur Suche „Spielprogramm“, nicht „Spielapparate“; VfGH: 22
    Treffer, nur einer gelesen. Der letzte Punkt unter „Nicht modelliert“ ist kein Satz. Dass das Oö. Spielapparategesetz 1999,
    auf das § 1 verweist, im RIS unter diesem Titel nicht gefunden wurde, steht nicht da.
14. `frage_kein_gewinn_hinweis` setzt `vermoegenswert := true`. Damit trägt schon Satz 1, und der Satz prüft die Antwort zum
    Hinweis (letzter Satz des § 1 Abs 3) nicht.

## Grenzen

VwGH 95/08/0240 und 84/03/0354 (Altersrechnung, aus `Grundlagen/Vollendung.lean`) wurden nicht im Volltext gelesen, gespeichert
sind nur die Trefferlisten. Übergangsbestimmungen der Novellen 1994, 1996 und 2007 stehen nicht in den Gesamtfassungen und sind
nicht geprüft.

## Verhältnis zum ersten Review

Dessen Funde Nr 1 bis 4 sind behoben. Offen bleiben in der Sache Nr 21 (§ 3, hier Fund 5) und Nr 19 (nur im Kopf erklärt, hier
Fund 6). Bei Nr 6 und Nr 25 sind Reste geblieben (hier Funde 1 und 4).

## Weitere Funde (Prüfung nur der Lean-Sätze und blinde Nachrechnung)

Eine zweite, getrennte Prüfung las nur die Sätze. Ihre Funde der Klasse 1: `befristungZulaessig` sagte bei einem Ende vor dem Beginn `ja`; das
Feld zum Versuch wirkte nur auf lit c; § 1 Abs 5 wurde nur bei lit c geprüft. Die blinde Nachrechnung nur aus dem Gesetzestext stimmte mit dem
Modell überein, außer beim Alter am Tag vor dem 18. Geburtstag (Nachrechnung `nein`, Modell `offen` wegen zweier VwGH-Lesarten).

## Erledigung

| Fund | Was geschah |
|---|---|
| Ende vor Beginn | `offen`, mit Beispiel. |
| Versuch | Feld `versuchtUeberlassen`; bei lit a und b fragen die Wertungen auch nach dem Versuch. |
| § 1 Abs 5 und § 3 bei lit a und b | Als Voraussetzung der Wertungen ausgewiesen. |
| Befristung am Jahrestag | `offen` (ob der Beginntag mitzählt, sagt der Text nicht). |
| Rechtsprechung in `Geldspielapparat.lean` | Beide VwGH-Erkenntnisse neu gefasst (Hauptaussage 2008/02/0359, Entscheidung 2011/02/0127, Fassung des GSpG vor BGBl. I Nr. 73/2010). |
| Vorfassungen § 1 Abs 5 | Unterschied im Verweis für Warenausspielungen im Kopf genannt. |
| „Nicht erfasst“ heißt `offen` (Oö) | Neuer Satz `nicht_erfasst_offen`. |
| Fragen | Alle beginnen mit Ja oder Nein, Alltagssprache, ohne Aussagen zum Modell. |
| Beispiele, Köpfe, Kommentar zum Alter, Betrag 0 | Ergänzt bzw. berichtigt. |

Die Änderungen wurden gebaut, aber nicht noch einmal unabhängig geprüft.

## Endkontrolle

Beim Lesen aller neuen Definitionen und Sätze gegen die Gesetzestexte kein Fund in der Rechnung, zwei in den Texten: Der Befund zur Höchstdauer
nannte die Grenze ‚scharf‘, obwohl der Jahrestag `offen` ist; die beiden Fragen zu Oberösterreich verneinten die Jugendgefährdung überhaupt statt
nur die Erfassung durch die Verordnung („jedenfalls“). Beide sind berichtigt, die erste Frage hat dazu zwei weitere Aussagen im Satz.
