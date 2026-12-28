# Review Straßengesetze, Rest (Teil Burgenland und Niederösterreich): `BgldStrG/{Baulast,Gueterweg,Benuetzung}`, `NOeStrG/{Kosten,Sondernutzung}`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweiter Leser. Zuerst Gesetzestext (Fassung 27. 12. 2026) und Signaturen, dann die Module. Nichts gebaut: Grenzbeispiele sind aus den
Definitionen von Hand gerechnet. Salzburg und Steiermark sind nicht Teil dieses Berichts.

Geprüft ohne Befund: die Wortlautzitate „…“ der fünf Module (stehen im Normtext); Wahlfenster (5. 4. und 28. 6. ausgenommen, 4. 4. und 29. 6.
pflichtig); vier Wochen Güterweg (Einlangen 2. 3. 2026: 30. 3. noch nicht, 31. 3. genehmigt); Drittel-Erfordernis des § 20 Abs 6; Grenze
1./2. 10. 2005 bei § 42 Abs 2. Die Vorfassungen Bgld § 7 (`LBG40005844`, Stand 1. 1. 2006, Abs 5 und 6 gleich) und NÖ § 17 (`LNO40007547`,
Stand 1. 12. 2025, Abs 1 und 5 gleich) wurden nachgelesen. Rechtsprechung (VwGH, Rechtssätze) nachgefragt: Norm ‚Bgld StraßenG 2005 §13‘
(im Prüfblatt nicht abgefragt) und ‚NÖ StraßenG 1999 §15‘, je 0 Treffer.

## Befunde

### K1 (falsches Rechtsergebnis)

**1. Grenzstraße: Das auffallende Missverhältnis fehlt.**
Datei: `AustrianLawLean/BgldStrG/Baulast.lean`. Deklaration: `grenzstrasseAnteileCent`, `grenzstrasseAnteileAm`, `grenzstrasse_haelften`.
Text (§ 13 Abs 2 Satz 2): „Bei einem auffallenden Missverhältnis der Benützung dieser Grenzstraßen bzw. Grenzbrücken hat die Landesregierung die
Kosten nach Maßgabe der Benützung und des Verkehrsaufkommens bescheidmäßig aufzuteilen.“
Modell: teilt immer hälftig; keine Eingabe, kein Eintrag unter `## Nicht modelliert`, der Kopf zitiert nur Satz 1, der Tag beansprucht den ganzen
Absatz. Beispiel: Benützt fast nur Gemeinde A die Straße, gibt das Modell trotzdem 50/50.
Vorschlag: Eingabe `missverhaeltnis : Wertung`; `nein` gibt die Hälften, `ja` und `offen` geben `none` (Aufteilung durch Bescheid); Test dazu.

**2. Wiederherstellung einer Unterführung: Gemeinde statt Land.**
Datei: `BgldStrG/Baulast.lean`. Deklaration: `ortsgebietBaukosten` (`.unterfuehrung`), dagegen `landesbeitragHoechstensCent true`.
Text (§ 12 Abs 5 Satz 2): „Soweit bestehende Anlagen durch Baumaßnahmen an Landesstraßen erweitert oder wiederhergestellt werden müssen, obliegt
die Kostentragung für die Baumaßnahmen zur Gänze dem Land (der Landesstraßenverwaltung).“
Modell: `ortsgebietBaukosten ⟨2026,3,1⟩ (.unterfuehrung true) = some .gemeinde`, auch für die durch eine Baumaßnahme des Landes nötige
Wiederherstellung; ohne Einvernehmen `nichtGeregelt`. Die zweite Funktion desselben Moduls sagt für denselben Fall, das Land trage alles.
Vorschlag: `.unterfuehrung` (und, falls ‚bestehende Anlagen‘ weiter gelesen wird, die anderen Anlagen als `offen`) um die Eingabe
‚Wiederherstellung oder Erweiterung durch Baumaßnahmen an der Landesstraße‘ ergänzen; dann `land`, unabhängig vom Einvernehmen.

### K2 (fehlende Voraussetzung, Umkehrschluss, offene Lesart)

**3. § 12 Abs 2 lit a fehlt; „§ 12 sagt nichts“ trifft bei der Schutzwegbeleuchtung nicht sicher zu.**
Datei: `BgldStrG/Baulast.lean`. Deklaration: `Anlage`, `ortsgebietBaukosten` (`.beleuchtung true`), `Traeger.nichtGeregelt`.
Text (§ 12 Abs 2 lit a): Die Gemeinden tragen die Kosten „für alle baulichen Maßnahmen, die über die in Abs. 1 angeführten Maßnahmen
hinausgehen“.
Modell: Der Auffangtatbestand hat keinen Konstruktor und steht nicht unter `## Nicht modelliert` (`@key …/p12/abs2` deckt ihn mit). Die von
lit f ausgenommene Beleuchtung von Schutzwegen ist in Abs 1 a bis g nicht genannt; sie kann unter lit a fallen (oder die Ausnahme von lit f
liefe ins Leere). Das ist offen, nicht „nicht geregelt“.
Vorschlag: lit a als Konstruktor `sonstigeMassnahme` (`gemeinde`); die Verkehrsbeleuchtung als offene Lesart (`none`) mit beiden Lesarten im Kopf.

**4. Landesbeitrag: „Höchstens“ deckelt die volle Kostentragung und gilt in NÖ für jede Straße.**
Dateien: `BgldStrG/Baulast.lean`, `NOeStrG/Kosten.lean`. Deklaration: `landesbeitragHoechstensCent`, `landesbeitragAm`.
Text: Die ‚einfache Bauausführung‘ ist nur Bemessungsgrundlage des freiwilligen Beitrags (Bgld § 12 Abs 5 Satz 1; NÖ § 15 Abs 4 Z 5). Bei
Wiederherstellung trägt das Land die Kosten der Baumaßnahmen zur Gänze. NÖ Z 5 gilt nur für die nach BGBl. I Nr. 50/2002 übertragenen Straßen
im Ortsbereich.
Modell: (a) `true` gibt `einfacheBaukostenCent` als Höchstbetrag zurück; die wirklichen Kosten können höher sein. (b) NÖ hat keine Eingabe
‚übertragen 2002‘; `landesbeitragAm` antwortet für jede Unterführung, obwohl der Docstring die Einschränkung nennt.
Vorschlag: für die Wiederherstellung einen eigenen Ausgang (Kostenträger Land) statt eines Betrags; in NÖ Eingabe `uebertragen2002`
(sonst `none`). Nebenbei: Der Text nennt ‚Über- und Unterführungen‘, die Docstrings nur Unterführungen.

**5. Parkplätze in § 42 Abs 2 bleiben unbeachtet.**
Datei: `BgldStrG/Baulast.lean`. Deklaration: `ortsgebietBaukosten` (`.parkplatz`).
Text (§ 42 Abs 2): Die Beitragspflicht nach § 12 Abs 2 lit b gilt nur für nach dem Inkrafttreten fertiggestellte Bestandteile „(Gehsteige,
Gehwege, Parkplätze etc)“; Parkplätze stehen heute aber in lit d.
Modell: Parkplatz mit Einvernehmen ist `gemeinde` ohne Rücksicht auf die Fertigstellung; der Kopf zitiert die Klammer, sagt aber nichts dazu.
Vorschlag: als Lesart nennen und für vor dem 2. 10. 2005 fertige Parkplätze offen lassen (Fertigstellungstag als Feld), oder begründen, warum
die Klammer nicht wirkt (frühere Fassung von § 12 nicht gelesen).

**6. „Nur … wenn“ wird zu `ja`.**
Datei: `NOeStrG/Sondernutzung.lean`. Deklaration: `auflassungZulaessig`, `auflassung_eine_genuegt`; ebenso `BgldStrG/Gueterweg.lean`,
`herstellungImEinvernehmen`.
Text: § 5 Abs 3 „ist nur zulässig, wenn“; § 18 Abs 1 „nur im Einvernehmen mit der Gemeinde“.
Modell: Ist die notwendige Bedingung erfüllt, lautet die Antwort auf „Ist die Auflassung zulässig?“ `ja`. Nach AGENTS.md 3.2 ist eine erfüllte
‚nur wenn‘-Bedingung noch kein `ja`, soweit der Text nicht mehr sagt (die Auflassung selbst ist Sache der Verordnung nach § 5 Abs 1; beim
Güterweg braucht es auch die Gemeinschaft nach § 19).
Vorschlag: Namen und Docstrings auf die Voraussetzung beziehen (`auflassungVoraussetzung`, „`ja` heißt: eine der drei Voraussetzungen liegt
vor“, wie es `herstellungImEinvernehmen` im Docstring schon tut, dort ohne die Frage „Darf … herstellen?“), oder `ja` durch `offen` ersetzen.

**7. Fristen mit Handlung als fester Tag ohne Verschiebung.**
Datei: `BgldStrG/Gueterweg.lean`. Deklaration: `ersteVersammlungBis`, `endabrechnungBis`, `auflageGenuegt`.
Text: § 20 Abs 2 (Einberufung binnen zwei Monaten), § 22 Abs 2 (Endabrechnung binnen einem Jahr, Auflage mindestens drei Monate).
Modell: ein einzelner rechnerischer Tag; bei Ende am Samstag oder Feiertag ist die Verschiebung weder gerechnet noch offen. AGENTS.md 3.2: Hängt
am Ende eine Handlung, bleibt es `offen`; kein Fristende ohne Kalender. Bei `auflageGenuegt` ist außerdem nicht gesagt, ob `ende` der letzte
Auflagetag ist (Auflage 2. 3. bis einschließlich 1. 6. gilt als zu kurz).
Vorschlag: `Ende` über `Grundlagen/Fristende.lean` wie bei `fristEnde`; Bedeutung von `ende` und Zählweise im Kopf.

**8. Obmannwahl: offene Lesart fest verdrahtet.**
Datei: `NOeStrG/Kosten.lean`. Deklaration: `obmannGewaehlt`.
Text (§ 17 Abs 5): „mit einfacher Mehrheit der abgegebenen gültigen Stimmen“.
Modell: Der Kopf sagt, das Gesetz lasse offen, ob mehr als die Hälfte oder mehr als jeder andere genügt; trotzdem gibt `obmannGewaehlt 5 11`
`some false`. Kein Satz zeigt den Unterschied an einem Beispiel.
Vorschlag: bei `2 · stimmen ≤ gültig` und möglicher relativer Mehrheit `none` (Eingabe: höchste Stimmenzahl eines anderen), oder die Lesart
belegen und einen Unterschiedssatz ergänzen.

### K3 (kleinere Unschärfe)

**9. Fehlende Eingaben in Randfällen.**
(a) `NOeStrG/Kosten.allgemeineBaulast`: § 15 Abs 1 nennt drei Vorbehalte; ‚in diesem Gesetz nichts anderes bestimmt‘ fehlt (Bgld hat
`sonderbestimmung`), ebenso Abs 4 bei `grunderwerb _ true` (Bau samt Grunderwerb von Parkplätzen usw. bei der Gemeinde).
(b) `BgldStrG/Gueterweg.genehmigt`: nur die Fiktion; eine ausdrückliche Genehmigung nach § 19 Abs 3 vor Fristablauf ergibt `nein`.
(c) `BgldStrG/Benuetzung.anschlussAenderungKosten`: ‚wegen geänderter Benützung‘ ist keine Eingabe; andere Änderungen zahlt nach § 35 Abs 1
Satz 4 der Erhalter des Angeschlossenen.
(d) `Benuetzung.wegeerhaltungZuDulden`: ‚im bisherigen Umfang‘ steht bei ‚erhalten‘, nicht bei den Wegweisern; `false` schließt auch die
Markierung aus.
(e) `NOeStrG/Sondernutzung.gehtAufNachfolgerUeber true = false`: Was bei anderer Vereinbarung gilt, sagt die Vereinbarung (`none`).
(f) `Baulast.mehrkostenZuVerguetenCent`: `ja ja` mit üblichen Kosten über den aufwändigen gibt `some 0` statt die unmögliche Eingabe abzuweisen;
§ 14 Abs 2 (anteilige Aufteilung auf mehrere) fehlt unter `## Nicht modelliert`.
(g) `Traeger.nichtGeregelt` dient auch für § 10 (Dritter mit Rechtstitel) und trägt dort die Erklärung ‚§ 12 sagt für diesen Fall nichts‘.

**10. Köpfe widersprechen dem Code.**
`NOeStrG/Sondernutzung.lean`: „Die Funktionen nehmen keinen Stichtag“, danach werden die `…Am`-Funktionen beschrieben; Tippfehler „; Die“.
`NOeStrG/Kosten.lean`: §§ 15, 16 „ohne Stichtagseingabe“, es gibt aber `grunderwerbAm`, `unternehmenTraegtMehrkostenAm`. `inkraftAb` 9. 6. 2015
gilt auch für §§ 16 und 18 (laut Kopf seit 1. 1. 2015) und für § 17 (laut Kopf „in dieser Fassung seit 1. 1. 2026“); dass Abs 1 und 5 früher gleich
lauteten, sollte dort mit der Dokumentnummer `LNO40007547` stehen. `BgldStrG/Baulast.lean` und `Benuetzung.lean`: ebenso „ohne Stichtag“ neben
`…Am`.

**11. Prüfblatt.**
(a) Bgld § 42: „Abs 1 in `Benuetzung.altesRechtBleibt`“ trifft nicht zu. Die Funktion setzt § 37 Abs 2 Satz 5 um (Rechte aus der Zeit vor der
Erklärung zur öffentlichen Straße); § 42 Abs 1 (alte Bescheide und Zustimmungen) kommt in keinem der Module vor.
(b) NÖ § 10 („Programmsätze und Abwägung“) enthält eine Rechtsfolge für Eigentümer: „Wird die Zustimmung verweigert, ist der betroffene
Grundstückseigentümer so zu behandeln, als wäre die Baumaßnahme gesetzt worden.“ (Abs 1).
(c) NÖ §§ 12 und 13a („Verfahren“) enthalten Fristen mit Rechtsverlust bzw. Anspruch: zwei Wochen für Einwendungen, sonst erlischt die
Parteistellung (§ 12 Abs 3); Einlösungsanspruch nach drei Jahren (§ 13a Abs 2). Das ist Regelungsgehalt und gehört als offen (Kandidat für ein
späteres Paket) geführt, nicht als bloßes Verfahren.
Nachgelesen und in Ordnung bzw. vertretbar: Bgld §§ 8, 15, 16, 33 (§ 8 Abs 3 und § 16 Abs 1 haben allerdings Rechtsfolgen und wären
Kandidaten).

## Erledigung

| Nr. | Was geschah |
|---|---|
| 1 | `grenzstrasseAnteileCent` nimmt `missverhaeltnis : Wertung`; nur `nein` gibt Hälften. Satz 2 zitiert. |
| 2 | `ortsgebietBaukosten` nimmt `durchLandMassnahme`: Fahrbahn, Unterbau und Unterführung `land`, übrige Anlagen `none` (Lesart im Kopf). |
| 3 | Konstruktor `sonstigeMassnahme` (lit a); Schutzwegbeleuchtung `none` mit beiden Lesarten. |
| 4 | `landesbeitragHoechstensCent` ist nur der freiwillige Beitrag; NÖ mit Eingabe `uebertragen2002`, Wiederherstellung als `wiederherstellungTraeger`. |
| 5 | Parkplatz mit Fertigstellungstag; bis 1. 10. 2005 `none`, Lesart im Kopf. |
| 6 | Umbenannt in `auflassungVoraussetzung` und `einvernehmenErfuellt`; `ja` heißt nur, dass die notwendige Bedingung erfüllt ist. |
| 7 | `ersteVersammlungRechtzeitig` und `endabrechnungRechtzeitig` mit Fristende als Spanne; `auflageGenuegt` als Wertung, Bedeutung von `ende` im Kopf. |
| 8 | `obmannGewaehlt` nimmt die höchste andere Stimmenzahl und ist bei bloß relativer Mehrheit `offen`. |
| 9 | (a) `sonderbestimmung` ergänzt, Abs 4 unter „Nicht modelliert“; (b) `genehmigtAm`; (c) `wegenGeaenderterBenuetzung`; (d) `markierungZuDulden` getrennt; (e) bei anderer Vereinbarung `none`; (f) unmögliche Zahlen `none`, § 14 Abs 2 genannt; (g) Docstring. |
| 10 | Köpfe berichtigt. |
| 11 | Prüfblatt berichtigt (Bgld § 42 Abs 1, NÖ §§ 10, 12, 13a als offen). |
