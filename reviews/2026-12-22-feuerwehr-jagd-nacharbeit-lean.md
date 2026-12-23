# Zweites Review: Feuerwehr- und Jagdgesetze (Lean-Modell)

Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, ohne Kenntnis des ersten Reviews.
Gelesen: die Module unter `AustrianLawLean/{WrFwG,TirLFG,SbgFwG,BgldFwG,SbgJagdG,KtnJG,WrJagdG}/`,
`AustrianLawLean/Fragen/Feuerwehr.lean`, `AustrianLawLean/Fragen/Jagdgesetze.lean`,
`AustrianLawLean/Faelle/Feuerwehreinsatz.lean` und die Gesetzestexte. Kein RIS-Abruf, kein Lean-Lauf:
Aussagen über Sätze beruhen auf dem Lesen. Klassen: 1 falsches Ergebnis, 2 wesentlich irreführend, 3 Schwäche,
4 kosmetisch. Kein sicherer Fund der Klasse 1.

## Klasse 2

1. `AustrianLawLean/KtnJG/Jagdkarte.lean`, `Bewerber.eignungUndKenntnisse`, `Bewerber.jagdkarte`, „Nicht
   modelliert: Übergangsrecht“. Anlage 1 Art I zum K-JG (Übergang zu § 101 Abs 3): „Vom Erfordernis der Ablegung
   einer Jagdprüfung (§ 37 Abs. 6) ist auch in Hinkunft abzusehen, wenn der Bewerber während der letzten zehn
   Jahre, gerechnet vom Zeitpunkt des Inkrafttretens dieses Gesetzes, eine in Kärnten gültige Jahresjagdkarte
   gemäß § 35 Abs. 1 lit. c … Jagdgesetz 1961 besessen hat.“ Das gilt für neue Anträge; das Modell antwortet
   einem solchen Bewerber ohne Prüfung mit „nein“ (möglicherweise Klasse 1). Der Kopf erwähnt nur, dass alte
   Karten weitergelten. Vorschlag: Eingabefeld für die Befreiung, mindestens ausdrücklich unter „Nicht
   modelliert“ und im Kopf. Ebenso fehlt § 37 Abs 7 (gleichwertige Ausbildungen) in der Liste (Klasse 3).
2. `AustrianLawLean/Fragen/Feuerwehr.lean`, `frage_bgld_brand`. „den Einsatz selbst bei einem Brand nicht“ lässt
   § 64 Abs 3 Bgld. FwG weg (vorsätzlich oder grob fahrlässig verursacht oder ohne hinreichenden Grund: alle
   Kosten und Schäden). Vorschlag: die Bedingung in die Antwort aufnehmen.
3. `AustrianLawLean/WrFwG/Betrieb.lean`, Befund „Kostenlos bleibt die Hilfe bei Brand, Notstand, Zwangslage und
   Leichenbergung“ und `Hilfeleistung.kosten`. § 15 Abs 4 Wiener FwG (Ersatz aller Kosten bei vorsätzlicher oder
   grob fahrlässiger Verursachung, auch eines Brandes) fehlt. Vorschlag: „vorbehaltlich Abs 4“ im Befund und
   Abs 4 als Eingabe oder unter „Nicht modelliert“.
4. `AustrianLawLean/Faelle/Feuerwehreinsatz.lean`, `keller_kosten` und „Was der Fall zeigt“ („in Tirol und in
   Wien niemand“). Nach dem Sachverhalt ist die unmittelbare Gefahr schon beseitigt, gepumpt wird auf Wunsch der
   Eigentümerin. Der Konstruktor `sonstige` im Wiener Modul nennt selbst „Wasser auspumpen ohne Notstand“. Die
   Zuordnung zum „anderen öffentlichen Notstand“ (Wien § 15 Abs 2 und 3) oder zum Einsatz bei
   Elementarereignissen (Tirol § 26 Abs 3) ist eine offene Subsumtion, die still entschieden wird. Vorschlag:
   Ergebnis offen mit beiden Zweigen (in Wien sonst `gebuehrMoeglich`).
5. `AustrianLawLean/WrFwG/Betrieb.lean`, `Uebertretung` und Kopfzitat zu § 16 Abs 2. Der dritte Satz fehlt: „Bei
   besonders erschwerenden Umständen kann an Stelle der Geldstrafe eine Freiheitsstrafe bis zum obigen Ausmaß
   verhängt werden.“ Der Befund nennt nur Geldstrafe (420 €) und Ersatzfreiheitsstrafe. Vorschlag: Satz
   modellieren oder unter „Nicht modelliert“ nennen und den Befund ergänzen.
6. `AustrianLawLean/WrJagdG/Jagdkarte.lean`, Befund „Keine Gewähr ist eine Wertung: Bleibt die Gewähr offen,
   bleibt die Karte offen“. Allgemein falsch (`beitrag_fehlt_nein` liefert „nein“); `keine_gewaehr_offen` ist ein
   Beispiel. Gleiches Muster in `AustrianLawLean/SbgJagdG/Jagdkarte.lean`, „Offene Gefahrenprognose bleibt offen“
   (`offen_bei_offener_gefahr`): falsch, wenn eine Tatsache fehlt oder `keineGewaehr` „ja“ ist. Vorschlag: „wenn
   sonst nichts fehlt“ ergänzen oder den Allsatz beweisen.

## Klasse 3

1. `AustrianLawLean/SbgFwG/Kosten.lean`, `tarifErsatz`: unter dem Tarif „offen“, obwohl § 37 Abs 5 Satz 3
   „zumindest“ den Tarif verlangt. `frage_salzburg_tarif` sagt „ohne Beschluss genau der Tarif“; Frage und Modell
   sollten dieselbe Lesart nennen (möglicherweise Klasse 2). § 37 Abs 5 betrifft nur die Kosten nach § 37 Abs 3,
   § 39 und § 19 Abs 2 FPO, die Frage sagt allgemein „Aufwand“.
2. `AustrianLawLean/SbgFwG/Kosten.lean`, `kostentraeger`, `pflichtUnentgeltlich`: Der Befund zu den 30 km
   berücksichtigt § 34 Abs 4 und § 39 Abs 2 (Hilfe außerhalb Salzburgs, Kosten über die Landesregierung) nicht;
   die Funktion kennt weder Anforderung noch Feuerwehrart (Betriebsfeuerwehr).
3. `AustrianLawLean/TirLFG/Kosten.lean`, `unentgeltlichePflicht`: ohne Feuerwehrart, § 23 Abs 1 Satz 2
   (Betriebsfeuerwehr nur als Hilfsorgan und ohne Gefährdung des Betriebs) fehlt. `reichweite_zwischen` beweist
   die Klammerung des Modells selbst und steht als Befund („sinkt nie“) da.
4. `AustrianLawLean/BgldFwG/Mitglieder.lean`: `Ebene.imFenster` legt eine offene Lesart als `Bool` fest (das
   Fensterende 28. 2. 2027 ist ein Sonntag, keine Verschiebung), ohne Satz zum Unterschied;
   `frage_bgld_wahltermin` antwortet „Nein“. `nachholungSpaetestens` (§ 69 Abs 1 Z 5, „binnen zwei Jahren“) gibt
   einen einzelnen Tag ohne offene Verschiebung. `Verurteilung` sagt nichts zur Tilgung.
5. Fristen in `AustrianLawLean/WrFwG/Betrieb.lean`: `naechsteEvaluierungSpaetestens` (§ 14 Abs 9) sagt nichts zur
   Verschiebung an freien Tagen; zur Beschwerdefrist nach § 14 Abs 12 (`vierWochenEnde`) fehlt die Aussage zu § 33
   Abs 2 AVG.
6. Ausgewiesene Entfaltungen stehen als Befund: `kostenfolge_keine_gdw`, `brand_nur_sondereinsatzmittel`,
   `kostenfolge_alle_nur_sonstiges` (`BgldFwG/Kosten`), `zug_22_personen` (`SbgFwG/Mitglieder`), `austritt_28_tage`
   (`WrFwG/Mitglieder`), `geltung_tage` (`SbgJagdG`), `geltung_tage_ktn` (`KtnJG`), `gast_zwei_wochen`
   (`WrJagdG`). AGENTS.md Abschnitt 3 untersagt das.
7. Einzelbeispiele als Allaussagen: `KtnJG` „Fehlt die Prognose, bleibt die Karte offen“
   (`verurteilung_allein_offen`); `WrJagdG` „Eine nicht getilgte Verurteilung verweigert die Karte“
   (`verurteilung_nein`; lit d erfasst nur die aufgezählten Delikte); `SbgJagdG` `verurteilung_oder_und`,
   Docstring „genau dann“, bewiesen nur fünf der acht Fälle.
8. `WrJagdG`, Befund „Gastkarte ohne Mindestalter in § 51 (`gast_ohne_berechtigung`)“: Der Satz sagt nichts
   zum Alter.
9. `KtnJG`: § 36 Abs 3 (Karte Minderjähriger nur mit Begleitung, keine Treib- und Riegeljagd) ist weder
   modelliert noch unter „Nicht modelliert“; `frage_ktn_17_zustimmung` sagt „Ja“ ohne diese Schranke. § 40 Abs 5
   („die im § 38 bezeichneten Personen“) erfasst auch lit a; die Annahme hinter `ausgeschlossenNach38` ist nicht
   genannt. § 37 Abs 4 lit b ist fest entschieden (benannt, mit Satz; Salzburg gibt im Vergleichsfall „offen“).
10. `TirLFG/Mitglieder`, `pflichtalterErfuellt`: Lesart „überschritten“ ohne Satz zum Unterschied.
11. `SbgFwG/Mitglieder`, `ueberstellungGeboten`: „einwandfrei“ steckt in den Dienstjahren.
    `frage_salzburg_aktivalter` fragt „wann endet das“, beantwortet ist das Ende der Altersvoraussetzung; die
    Zugehörigkeit endet erst mit der Überstellung (§ 5 Abs 5 und 6).

## Klasse 4

- `TirLFG/Mitglieder`: „Nicht modelliert“ nennt § 4 Abs 2, 3 und 5 bis 7, obwohl Teile modelliert sind; der
  Docstring von `amtsende` nennt Abs 6 und 8 nicht modelliert, `einberufungRechtzeitig` und `neuwahlRechtzeitig`
  bilden sie ab.
- `WrFwG`, Befund „bleibt das Ergebnis offen“: nur Monotonie und ein Beispiel.
- `Faelle/Feuerwehreinsatz`: Die Frage nach dem Beitritt beantwortet nur das Alter; für Tirol fehlt die Antwort
  zu Person A.
- `KtnJG`: getilgte Verwaltungsstrafen nicht erwähnt. `SbgJagdG`, `jagdUebertretungSperre`: Hinweis auf andere
  Länder (§ 44 Abs 2) fehlt.
- `SbgJagdG`, Rechtsprechung: „Abgefragt wurde nichts“ neben „ohne Treffer“. `KtnJG` und `WrJagdG`: keine Abfrage
  zu LVwG und VwGH.

## Je Gesetz: Übergang, Fristende, Reichweite

- Wien, Feuerwehrgesetz: §§ 1 bis 19, keine Übergangsbestimmung in der Gesamtfassung. Fristende: Verschiebung
  bei Anzeige und Untersagung offen, Evaluierung ohne Aussage. Reichweite: § 15 Abs 4 fehlt.
- Tirol, Landes-Feuerwehrgesetz: keine Übergangsbestimmung in der Gesamtfassung (Fünfjahreszyklus § 4a Abs 2 nicht
  modelliert). Fristende: Neuwahl und Einberufung offen. Reichweite: Betriebsfeuerwehr § 23.
- Salzburg, Feuerwehrgesetz: §§ 9a und 42 bis 45 gelesen, § 44 Abs 3 und 4 richtig erwähnt. Fristende:
  Rückrechnung und Monatsfristen offen. Reichweite: § 34 Abs 4, § 39 Abs 2.
- Burgenland, Feuerwehrgesetz: §§ 87 bis 89 gelesen, § 89 Abs 4 modelliert, Rest genannt. Fristende: § 65 offen,
  Wahlfenster § 68 und Nachholung § 69 nicht. Reichweite: § 64 Abs 3 in `frage_bgld_brand`.
- Salzburg, Jagdgesetz: §§ 161 bis 164 gelesen; § 161 Abs 7 und § 164 Abs 5 richtig, anhängige Verfahren § 161
  Abs 3 ohne eigenes Ergebnis. Fristende: keine Handlungsfrist modelliert. Reichweite: Begleitpflicht § 42 Abs 4
  modelliert.
- Kärnten, Jagdgesetz: Anlage 1 gelesen bzw. durchsucht; Prüfungsbefreiung Art I fehlt (Klasse 2, Nr. 1).
  Fristende: keine Handlungsfrist modelliert. Reichweite: § 36 Abs 3 fehlt.
- Wien, Jagdgesetz: § 134 ohne Bezug zu §§ 50 bis 53, Kopf richtig. Fristende: keine Handlungsfrist modelliert.
  Reichweite: Gastkarte § 51 ohne weiteren Fund.

## Ohne Befund

Alle Fragen beginnen mit Ja, Nein oder Offen. Zu den Hauptsätzen gibt es erfüllende Beispiele; die allgemeinen
Sätze (etwa `unter_sechzehn_nein`, `feststehend_verurteilt_nein`, `hoechste_einstufung_median`,
`minderjaehrige_brauchen_zustimmung`) passen zu ihren Docstrings.

## Erledigung

Alle Funde wurden gegen Code und Gesetzestext geprüft.

| Fund | Erledigung |
|---|---|
| 2.1 K-JG Anlage 1 Art I (Jagdprüfung) | Behoben: Pflichtfeld `pruefungAbzusehen`, Satz `pruefung_abzusehen` (beide Seiten), „Nicht modelliert“ nennt die ungeprüften Voraussetzungen. |
| 2.2 `frage_bgld_brand` | Behoben: § 64 Abs 3 in der Antwort. |
| 2.3 Wien § 15 Abs 4 | Behoben: Befund und Docstring von `Hilfeleistung.kosten` mit dem Vorbehalt. |
| 2.4 `keller_kosten` | Behoben: Antwort „Offen“ für Tirol und Wien, beide Zweige im Satz. |
| 2.5 § 16 Abs 2 Satz 2 | Behoben: Zitat ergänzt, Freiheitsstrafe im Befund und unter „Nicht modelliert“. |
| 2.6 Gewähr, Gefahrenprognose | Behoben: nur „wenn sonst nichts fehlt“, als Beispiel bezeichnet. |
| 3 Salzburger Tarif | Die Frage sagt „nicht mehr als der Tarif“ und nennt § 37 Abs 3; unter dem Tarif bleibt `offen` (teilweiser Verzicht nicht geregelt). |
| 3 Salzburger und Tiroler Kosten | § 39 Abs 2 unter „Nicht modelliert“; § 34 Abs 4, die Feuerwehrart und § 23 Abs 1 Satz 2 standen dort schon. |
| 3 Burgenland | Die Lesart zum Wahlfenster ist in Frage und Docstring ausgewiesen; Tilgung und Verschiebung der Nachholfrist unter „Nicht modelliert“. |
| 3 Wien, freie Tage | § 14 Abs 9 und 12 unter „Nicht modelliert“. |
| 3 Entfaltungen als Befund | Satznamen aus den Befunden genommen. |
| 3 Beispiele als Allaussagen | Als Beispiel bezeichnet; der Docstring von `verurteilung_oder_und` nennt nur noch Beispiele. |
| 3 Gastkarte Wien | Der Befund sagt, dass der Satz das Mindestalter nicht betrifft. |
| 3 K-JG § 36 Abs 3 | In Frage und „Nicht modelliert“ genannt, ebenso die Annahme hinter `ausgeschlossenNach38`. |
| 3 Lesarten Tirol, Salzburg | Unter „Nicht modelliert“ genannt; `frage_salzburg_aktivalter` nennt die Überstellung. |
| 4 | Tirol „Nicht modelliert“, Tilgung in Kärnten und § 44 Abs 2 in Salzburg ergänzt. Die übrigen (nur Alter im Fall, keine Abfrage bei LVwG und VwGH) sind im Kopf ausgewiesen bzw. ohne Folge für eine Aussage. |

## Nachrechnung ohne Modell

Ein weiterer Agent hat die 17 Fragen allein aus den Gesetzestexten beantwortet. 15 Antworten stimmten überein. Zwei wichen dort ab, wo das
Modell eine Lesart wählt (Wiener Höchstalter, Beginn der Anzeigefrist nach § 14 Abs 2 W-FWG); beide Antworten beginnen jetzt mit „Offen nach dem Wortlaut“.
