# Review: GewO 1994, Paket 4 (§§ 84a bis 99)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft: Zweig `gewo-4` (Commit b2a031810, main eingemischt), neun Module in `GewO/`, vier Fragen in `Fragen/Gewerbe.lean`, Paketbericht. Nichts gebaut, nichts geändert. Pfade unten relativ zu `AustrianLawLean/`.

**Urteil: nach kleinem Fix.** Klasse 1: 5 · Klasse 2: 7 · Klasse 3: 5 · Klasse 4: 8.

## Befunde

1. **Klasse 1** (`10007517/p84d/abs2/z1`, ebenso p84e, p84f, p84h) — `GewO/UnfallPflichten84d.lean:239–250`: `frist` kennt „oder bei Änderungen, die eine Änderung des Verzeichnisses gefährlicher Stoffe zur Folge haben“ nicht; ein bestehender oder sonstiger Betrieb mit späterer solcher Änderung bekommt 1. Juni 2016 oder Eintritt plus ein bzw. zwei Jahre. Richtig wäre ein Eingabefall dafür, der dieselbe Frist wie beim neuen Betrieb liefert, samt Docstring, Befund und `fristtabelle`.
2. **Klasse 1** (`10007517/p88/abs2/satz3`) — `GewO/Entziehung87.lean:351`: ohne Beschwerdedatum (`getD true`) führt jede irgendwann nachgewiesene Zahlung zu `.absehen`, auch Jahre nach dem Bescheid. Richtig wäre: „spätestens zugleich mit der Beschwerde“ verlangt eine Beschwerde; nach einem Bescheid ohne Beschwerde kein Absehen (oder Eingaben für Bescheid und Beschwerdefrist).
3. **Klasse 1** (`10007517/p93/abs4/satz1`) — `Fragen/Gewerbe.lean:199–201`: Die Antwort nennt nur ‚Baumeister‘ und sagt ‚Alle anderen‘ melden binnen drei Wochen der Wirtschaftskammer; wer „ein dem Baumeistergewerbe entstammendes Teilgewerbe“ ausübt, muss aber vorher der Behörde anzeigen. Richtig wäre ‚Baumeister (auch mit Teilgewerbe daraus)‘.
4. **Klasse 1** (Fundstellen) — sieben ECLI mit falschem Jahr, gegen die RIS-Rechtssatzdokumente geprüft (Tabelle unten): `GewO/Endigung85.lean:46`; `GewO/Entziehung87.lean:68–70`; `GewO/Baumeister99.lean:70–72`. Richtig wären die ECLI aus den Dokumenten.
5. **Klasse 1** (Rechtssatz) — `GewO/Entziehung87.lean:68`: VwGH Ra 2021/04/0106, Rechtssatz L02 handelt von der künftigen Nichtwiederholbarkeit der Verstöße, nicht von der Rechtsvermutung. Richtig wäre, die Rechtsvermutung auf Rn 22 des Volltexts (mit VwGH Ra 2019/04/0067) zu stützen oder auf den passenden Rechtssatz.
6. **Klasse 2** (`10007517/p84o/t1/satz1`) — `GewO/UnfallPflichten84d.lean:244–246`: `frist` gibt für `.bestehend .mitteilung` 1. Juni 2016 zurück, die Angaben nach § 84d Abs 1 Z 1, 3 und 4 waren aber „bis spätestens 31. Dezember 2015“ fällig (so auch `bestandMeldung`). Richtig wäre eine Unterscheidung nach Ziffern oder ein Verweis auf `bestandMeldung` statt eines einzigen Datums.
7. **Klasse 2** (`10007517/p93/abs1`) — `GewO/RuhenUndVersicherung93.lean:159–168`: Der Empfänger (Landeskammer nach Abs 1, Behörde nach Abs 2 bis 5) kommt nirgends vor, obwohl die Frage darauf antwortet und `frage_pause_melden` ihn nicht trägt. Richtig wäre ein Ergebnisfeld oder eine eigene Funktion für die Stelle.
8. **Klasse 2** (`10007517/p84k/abs2/satz2`) — `GewO/UnfallInspektion84k.lean:129–134`: `systemVollstaendig` trägt den Schlüssel, rechnet aber weder Befragung der Betriebsangehörigen noch Bestandskontrolle (eine Duldungsfolge für den Betrieb). Richtig wäre, die Befugnis zu modellieren oder mit Grund als nicht modelliert zu führen.
9. **Klasse 2** (`10007517/p99/abs5/satz1`) — `GewO/Baumeister99.lean:296–298`: `bezeichnung` verlangt ‚Baugewerbetreibender‘ unabhängig vom Anmeldedatum, obwohl der Modulkopf selbst VwGH Ro 2017/04/0016 zitiert (nur Anmeldungen nach BGBl. I Nr. 85/2012). Richtig wäre ein Anmeldedatum, davor keine Pflicht aus Satz 1.
10. **Klasse 2** (`10007517/p99/abs7/z1`) — `GewO/Baumeister99.lean:341–347`: `Umsatzlage99` kennt den ersten Stichtag nur bei Neugründung; § 221 Abs 4 UGB behandelt die Umgründung ebenso. Richtig wäre ein gemeinsamer Fall ‚Neugründung oder Umgründung‘.
11. **Klasse 2** (`10007517/p85/z2`) — `GewO/Endigung85.lean:123`: Für Z 2 gibt es keine Funktion mit Datum und Ende („mit Eintritt des Ausschlussgrundes“); `finanzgrundWirkung` hat weder `tag` noch Fassung. Richtig wäre `standNachAusschluss tag eintritt grund`.
12. **Klasse 2** (`10007517/p84l/abs6`) — `GewO/UnfallInspektion84k.lean:88`: Der Grund ‚Behördenpflicht‘ trägt nur zum Teil, denn die Behörde hat den „Betriebsinhaber erforderlichenfalls zur Vervollständigung der Informationen aufzufordern“. Richtig wäre, diese Aufforderung als Folge für den Betrieb zu führen.
13. **Klasse 3** (`10007517/p86/abs1`) — `GewO/Endigung85.lean:193–199`: Mit gesetzter Bedingung wird `spaetererTag` stillschweigend ignoriert. Richtig wäre der spätere der beiden Zeitpunkte oder ein Eingabetyp, der beides zugleich ausschließt.
14. **Klasse 3** (`10007517/p85/z7`) — `GewO/Endigung85.lean:202–203`: Der Schlüssel für § 85 Z 7 läuft unter `fassung86` (2010) statt `fassung85` (2012); zwischen 2010 und 2012 antwortet das Modell aus einer nicht gelesenen Fassung. Richtig wäre das spätere Datum oder die alte Fassung.
15. **Klasse 3** (`10007517/p84b/z7/lita`) — `GewO/Unfallbetrieb84b.lean:233`: `.altesRecht false` ergibt `.nichtBeschrieben`, obwohl lit a auch Betriebe erfasst, die „aus anderen Gründen“ unter den Abschnitt fallen; die Eingabe sagt darüber nichts. Richtig wäre eine offene Antwort oder ein eigener Anlass.
16. **Klasse 3** (Fragen) — `Fragen/Gewerbe.lean:194, 202`: `frage_verurteilung_betrug` belegt nur `grundZ1` (nicht ‚Bescheid‘, eigene Begründung, bedingte Nachsicht), `frage_pause_melden` nicht die zuständige Stelle und nicht die Meldung der Wiederaufnahme. Richtig wäre, die Antwort auf das Belegte zu kürzen oder die Sätze zu ergänzen.
17. **Klasse 3** (Eingabe-Echo) — `kostenAntragsteller`, `unfallinspektion`, `feststellungErloschen` (für jede Eingabe dasselbe), `befristetMoeglich`, `teilentziehung`, `planLuecken`, `bewertungVollstaendig`, `umfangBleibt`, `tiefbohrungen`, `beschwerdeAufschiebend`: Sie spiegeln die Eingabe oder liefern eine Konstante. Richtig wäre, die konstanten als Sätze zu führen und `none` nicht zugleich für ‚vor der Fassung‘ und ‚nicht geregelt‘ zu verwenden.
18. **Klasse 4** — `GewO/Endigung85.lean:49–53`, `GewO/Entziehung87.lean:72–77`, `GewO/Baumeister99.lean:76–80`: Spannungen ohne `### Titel` und `**Art:**`. Der Punkt zu § 91 Abs 1 (Sechsmonatsfrist ‚weggenommen‘) ist eine klare Sonderregel und keine Spannung; § 87 Abs 1 Z 4d gegen § 99 Abs 10 siehe Frage 8. Richtig wäre das Format nach AGENTS.md.
19. **Klasse 4** — `GewO/Entziehung87.lean:65`: VwGH 2004/04/0031, Rechtssatz X01 sagt nichts zur Bindung an die bedingte Nachsicht (‚ebenso‘ trägt nicht), und bei Ra 2025/04/0182 steht die Aussage in L01, nicht in L02. Richtig wäre L01 und statt 2004/04/0031 etwa VwGH 2008/04/0121, X02.
20. **Klasse 4** — `GewO/Baumeister99.lean:70`: ‚§ 99 Abs 2 sagt weiters; § 32 gilt daneben‘ steht so in VwGH 2009/04/0250 (Rechtssatz X03), nicht in 2006/04/0148. Richtig wäre diese Fundstelle.
21. **Klasse 4** — `Fragen/Gewerbe.lean:218–220`: Die Antwort spricht nicht in der ‚Sie‘-Form, und der letzte Satz (‚ist eine eigene Frage‘) redet über das Modell. Richtig wäre etwa: ‚Nein. Ein Baumeister darf diese Arbeiten übernehmen, planen und leiten, verlegen muss sie aber ein befugter Elektrobetrieb. Kleine Ergänzungen zur eigenen Leistung können als Nebenrecht erlaubt sein.‘
22. **Klasse 4** — `GewO/LaermUndBaustelle84q.lean:63, 135–136`: Der Grund bei § 84p Satz 4 (‚Behördenpflicht ohne Folge‘) trägt nicht ganz, weil die Verordnung Messpflichten „auch für bereits genehmigte Betriebsanlagen“ festlegen kann; bei `genehmigtVorStichtag` ist unklar, was bei einer Altanlage mit späterer wesentlicher Änderung einzugeben ist. Richtig wäre beides ausdrücklich zu sagen.
23. **Klasse 4** — `GewO/UnfallInspektion84k.lean:319`: Der Docstring nennt § 84n, es gibt keine Funktion dazu. Richtig wäre § 84n zu streichen.
24. **Klasse 4** — `GewO/UnfallPflichten84d.lean:94–95`: Der Befund zu den Fristen verschweigt den Änderungsfall (Befund 1). Richtig wäre ihn zu nennen.
25. **Klasse 4** — Paketbericht, Zeile 74: `paragraf95` in `Uebergang11` wird nicht aus `Baumeister99` ‚gespeist‘; es ist eine Bool-Eingabe, nur ein Satz (`uebergang_braucht_dieselbe_liste`) setzt die Liste ein. Richtig wäre ‚in einem Satz geprüft‘.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| abschnittGilt, genehmigungsfolge | § 84a | stimmt |
| klasse | § 84b Z 1–3 | stimmt |
| betriebsart | § 84b Z 5–7 | Abweichung (15) |
| schwererUnfall | § 84b Z 12 | stimmt |
| bestandMeldung | § 84o | stimmt |
| allgemeinePflicht, fehlendeAngaben | § 84c, § 84d Abs 1 | stimmt |
| frist | §§ 84d–f, 84h Abs 2 | Abweichung (1, 6) |
| uebermittlung | dieselben | stimmt |
| aenderungsmitteilungNoetig, imVorausMitgeteilt, unfallpflichten | § 84d Abs 3–5 | stimmt |
| konzeptPflichtErfuellt, umsetzungZulaessig, berichtLuecken | §§ 84e, 84f | stimmt |
| ueberpruefungFaellig, aktualisierungAufAufforderung, aktualisierteTeileZuSenden, aenderungsueberpruefung, unterrichtungVorDurchfuehrung | § 84g | stimmt (alte Fassung bis 23.12.2025 nachgelesen) |
| notfallplan…, austauschNoetig, auskunftPflicht | §§ 84h–j | stimmt; die Festlegung der Betriebe durch die Behörde (§ 84l Abs 3) steckt nicht in austauschNoetig |
| systemVollstaendig | § 84k Abs 2 | Abweichung (8) |
| planLuecken, inspektionUeberfaellig, bewertungVollstaendig, nichtRoutinemaessigeNoetig, zusatzinspektionBis, behoerdeBis, massnahmenEingeleitet | § 84k Abs 3–6 | stimmt |
| unfallinspektion, pruefzeitpunkt, zuUntersagen, aufzuheben, informationFuerAustausch | § 84l | stimmt; Abs 6 fehlt (12) |
| datenUebermittlung, vorlageOrdnungsgemaess | § 84p | stimmt |
| stadtstufe, meldefrist, meldungRechtzeitig, wertangabeNoetig, weitereAngaben | § 84q | stimmt |
| baustellenpflichten, koordinatorHinweise, baustelle | § 84r | stimmt (Lesart zu Abs 2 offengelegt) |
| finanzgrundWirkung | § 85 Z 2 | Abweichung (11) |
| standNachTod, standNachEreignisgrund, standUntergang, standAufloesung, standNachAusscheiden, standNachUmgruendung | § 85 Z 1, 3–6, 8–12 | stimmt |
| wirksamAm, standNachZuruecklegung | § 86 Abs 1, § 85 Z 7 | Abweichung (13, 14) |
| widerrufbar, anzeigeHinfaellig, zuruecklegungBeruehrt, feststellungErloschen, umfangBleibt | §§ 86, 90, 96 | stimmt |
| grundZ1–Z6, grundAbsicherung, alsSchutzinteresseGenannt, entziehungFolge, befristetMoeglich, teilentziehung | § 87 | stimmt |
| aufenthaltEntziehung, unbekannterAufenthalt, industrieEntziehung | § 88 Abs 1, 4, 5 | stimmt |
| nichtausuebungEntziehung | § 88 Abs 2 | Abweichung (2) |
| mittelsmannFolge, widerrufGeschaeftsfuehrer, weiterNachWiderruf, einflussFolge | §§ 89, 91 | stimmt |
| antragZulaessig bis standNachAufforderung | § 90a | stimmt; `standNachAufforderung` nennt bei offenem freiem Endtag das unverschobene Datum; die gleichzeitige Verständigung nach Abs 3 wird nicht gerechnet |
| ausuebungOhneVersicherung, anzeigeVersicherer | § 92 | stimmt |
| anzeigeOrdnungsgemaess | § 93 | Frist stimmt, Stelle fehlt (7) |
| ausuebungImRuhen, entfallendes, befaehigungErneut, ruhenZuLoeschen | § 93 Abs 2–5 | stimmt |
| zuverlaessigkeitZuPruefen bis optometrist | §§ 95, 98 | stimmt |
| berechtigtNachAbs1, nurBefaehigungsnachweis18, ausfuehrungsrecht, uebernehmenPlanenLeiten, tiefbohrungen | § 99 Abs 1–3 | stimmt |
| bezeichnung | § 99 Abs 5 | Abweichung (9) |
| gewerblicherArchitektZulaessig, feststellungRechtzeitig | § 99 Abs 6 | stimmt |
| stufe | § 99 Abs 7, § 221 UGB | Abweichung (10) |
| vertragGenuegt, anmeldungOhneNachweis, wirktGegenDritte, entzugInDerFrist, beschwerdeAufschiebend | § 99 Abs 7–10 | stimmt |

## Zusatzfragen

1. **§ 84b und nicht Modelliertes:** Die Begriffsbestimmungen Z 4, 8–10 und 13–17 geben allein keine Frist oder Folge; Z 11 wirkt über die Mengen-Eingabe, Z 12 ist modelliert. Die Gründe tragen.
2. **Seveso:** Klassen, neu/bestehend/sonstig (1. Juni 2015), Sicherheitsbericht und Notfallpläne nur obere Klasse, fünf bzw. drei Jahre, Inspektion ein bzw. drei Jahre, sechs Monate nach bedeutendem Verstoß, Untersagung: stimmen. Fristen: Mitteilung und Konzept ein Jahr, Bericht zwei Jahre (sonstige), bestehende 1. Juni 2016, § 84o 31. Dezember 2015; Ausnahmen Befunde 1 und 6. Stichprobe RL 2012/18/EU (Art 3, 7, 8, 10, 12): Fristen passen; beim internen Notfallplan sonstiger Betriebe gibt die Richtlinie zwei Jahre, § 84h nur eines (strenger, Modell folgt dem Gesetz). Art 3 Z 6 RL knüpft ‚bestehend‘ an die Einstufung als Betrieb, § 84b Z 6 an die Einstufung der Stoffe.
3. **Lärm und Baustelle:** ‚mehr als‘ 250 000 / 100 000, vier Wochen = 28 Tage, Altanlagen 1.12.2006 und 1.3.2011, 55 oder 50 dB, § 84r Abs 2 für alle: stimmen (Befund 22 betrifft nur Doc und Grund).
4. **§§ 85, 86, 90, 96:** Endigungsgründe über `Uebergang11` angeschlossen; Z 2 ohne Datumsfunktion (11); Zurücklegung wirksam mit Einlangen, späterem Tag oder Bedingung, unwiderruflich ab dem Folgetag, am Tag selbst offen. Zu § 90: Eine RIS-Volltextsuche in geltendem Bundesrecht nach ‚Gewerbes verlustig‘ traf nur §§ 13 und 90 GewO, nach ‚Verlust der Gewerbeberechtigung‘ nur eine Verordnung. Ein Gesetz mit Verlust durch Urteil wurde so nicht gefunden; andere Formulierungen sind nicht abgesucht.
5. **§§ 87–89, 91:** Entziehungsgründe samt Prognose, Z 3 (schwerwiegend, Schutzinteressen), Z 4–6, Befristung, Teilentziehung, Aufforderung mit Frist, Insolvenz (Abs 2 nur Versicherungsvermittlung) stimmen. Abs 4 und 5 führen nur bei Z 1 zu `.kannAbsehen`, sonst offen. Nachsicht wirkt über die Wertung `ausschluss` in Z 1; kein Widerspruch zu `Ausschluss`/§ 13 gefunden (dort ist Abs 5 nicht in Satz 1 und 2 geteilt, anders als in `Finanzgrund`). Fehler nur in § 88 Abs 2 (2).
6. **§ 90a:** Antragsberechtigte, Sperre bei Gerichtsverfahren, Zustellung am dritten Werktag (Samstag offen), acht Wochen, Inkrafttreten 30.10.2026: stimmen.
7. **§§ 92, 93:** ‚im Vorhinein‘ gegen drei Wochen und die vier Gruppen stimmen; Versicherungspflicht entfällt im eingetragenen Ruhen. Empfänger fehlt (7), Teilgewerbe in der Frage (3). Versicherungsvermittler, die nach § 137 Abs 6 oder § 137a ausgenommen sind, stehen nur im Docstring der Gruppe. § 4 GSVG kommt weder in § 93 GewO noch im Modul vor; nichts nachzutragen.
8. **Baumeister:** Summen 1 bzw. 5 Mio. Euro je Fall, 3 bzw. 15 Mio. im Jahr, Selbstbehalt 5 vH, Umsatzstufe nach § 221 UGB (40 Mio., seit 2024 50 Mio.): stimmen; Umgründung fehlt (10). Kein echter Widerspruch zwischen § 87 Abs 1 Z 4d und § 99 Abs 10: Z 4d verweist auf die Versicherung „im Sinne des § 99 Abs. 7“, Abs 10 ist die speziellere Regel mit der Ausnahme, und ohne Versicherung darf inzwischen nicht gearbeitet werden. ‚Offen‘ ist als vorsichtige Lesart vertretbar, aber die Gegenlesart (Abs 10 geht vor) sollte im Modul stehen. Vor § 117 in Paket 5 einheitlich entscheiden.
9. **Vier Fragen:** Alle beginnen mit einer klaren Antwort und haben höchstens fünf Sätze. Verurteilung und alter Mieter sind verständlich (Eigentümer ist dinglich verfügungsberechtigt). Ruhen: Befunde 3, 7, 16. Elektro: Befund 21. Schnittstelle zu Paket 3 (nur gelesen): `§ 82a` Abstände und Sechsmonatsfrist sind gleich gebaut wie § 84k; § 90a und § 80 beide ab 30.10.2026; § 71a verwendet denselben Begriff; kein Widerspruch gefunden. §§ 82a/83a sind IPPC und ein eigenes Regime.
   **Rechtsprechung nachgeholt** (VwGH-Rechtssätze, Treffer): § 84a 0, 84b 0, 84d 0, 84e 1, 84f 0, 84h 0, 84k 0, 84l 0, 84q 0, 84r 0, 89 1, 90 1, 90a 0, 92 0, 96 1. Einschlägig: VwGH Ra 2017/04/0130 (Sicherheitskonzept ist Umweltinformation; für Betriebe wissenswert, steht nicht im Modul). VwGH Ra 2023/03/0150 (§§ 87–91 vom Güterbeförderungsrecht unberührt) ändert nichts. VwGH 97/04/0120 betrifft den früheren § 96 (heute Thema des § 98: Verkauf von Korrektionsbrillen nicht zwingend vorbehalten); im Modul `Baumeister99` zu § 98 nachtragenswert.
10. **Rechenprobe:**
    - Unfallbetrieb84b: Schwellen 100/500: 99 keine, 100 untere, 499 untere, 500 obere.
    - UnfallPflichten84d: sonstig, Bericht, Eintritt 1.1.2024 → 1.1.2026.
    - UnfallInspektion84k: obere Klasse, letzte Prüfung 17.12.2025, Stichtag 25.12.2026 → überfällig.
    - LaermUndBaustelle84q: Rechtskraft 24.3.2026 → 21.4.2026.
    - Endigung85: Einlangen 4.5.2026 ohne Zusatz → 4.5.; mit 1.7.2026 → 1.7.
    - Entziehung87: Rückstand seit 1.1.2023, drei Jahre nicht ausgeübt, hingewiesen, keine Zahlung → Entziehung.
    - Nichtausuebung90a: Aufforderung 1.12.2026 + 56 Tage = 26.1.2027.
    - RuhenUndVersicherung93: sonstiges Gewerbe, Ruhen ab 3.3.2026 → Anzeige bis 24.3.2026.
    - Baumeister99: Pflichtsumme 1 Mio.: Selbstbehalt 50 000 zulässig, 50 001 nicht.
11. **Nicht modelliert:** Gründe geprüft; nicht tragend oder zu knapp nur § 84l Abs 6 (12) und § 84p Satz 4 (22). Der Ausschluss des § 361 Abs 2 (§ 99 Abs 10 Satz 2) und des § 37 ZustG (§ 90a Abs 4 Satz 2) sind kleine Verfahrensfolgen, als Verweis vertretbar.
12. **Ergebnistypen:** siehe 15 und 17. Kein neuer Umkehrschluss ohne ‚nur‘ gefunden.
13. **@key:** wird nicht gerechnet bei § 84k Abs 2 Satz 2 (8) und § 90a Abs 3 (Verständigung); § 93 Abs 1 nur die Frist (7).
14. **Schnittstellen/Rechtsprechung:** siehe 9 und Tabelle unten. Weitere VwGH-Treffer, nicht zitiert, ändern kein Ergebnis: Ra 2018/04/0135 und Ra 2018/03/0040 (Erstreckungsersuchen hemmt die Frist nach § 91 Abs 2 nicht; nachtragenswert), Ra 2017/04/0059, Ro 2014/04/0045 (J03), Ro 2014/04/0038 (J03), Ra 2022/08/0174, 2009/08/0002.
15. **Übergang:** Vor den Fassungsdaten antworten die Funktionen mit `none`; Ausnahmen ohne Datumsschranke: `finanzgrundWirkung`, `stadtstufe`, `meldungRechtzeitig`, `uebermittlung`. `fassung90` = 1.1.2000 ist gesetzt, die Norm gilt seit 19.3.1994. Eine Übergangsbestimmung der §§ 376 ff, die ein Ergebnis ändert, wurde nicht gesucht.
16. **Werkzeuge:** siehe unten. Grenztests: es fehlen die Fälle zu den Befunden 1, 2, 9, 10 und 13. Jedes Modul hat Befunde. Spannungen ohne ‚Art‘ (18). RIS-Schreibfehler (nur genannt): § 90a Abs 1 Satz 3 ‚dinglich Verfügungsberechtigungen‘; § 84l Abs 1 überzähliges Komma.

## Rechtssätze (alle VwGH)

| Zitiert | Richtige ECLI, falls falsch | Passt zum Satz? |
|---|---|---|
| Ro 2014/04/0045, J02 (2015) | ECLI:AT:VWGH:2016:RO2014040045.J02 | ja |
| 2011/04/0186, X03 und X02 | – | ja |
| Ra 2024/04/0308, L01 | – | ja (laut Volltext) |
| Ra 2025/04/0182, L02 | – | nein, Aussage in L01 (19) |
| 2004/04/0031, X01 | – | nein für ‚Nachsicht bindet nicht‘ (19) |
| Ra 2020/04/0100, L01 | – | ja |
| Ra 2021/04/0106, L02 (2023) | ECLI:AT:VWGH:2021:RA2021040106.L02 | nein (5) |
| 2011/04/0200, X03 (2012) | ECLI:AT:VWGH:2011:2011040200.X03 | ja (laut Volltext) |
| 2006/04/0149, X01 (2007) | ECLI:AT:VWGH:2010:2006040149.X01 | ja |
| Ra 2017/04/0151, L01 | – | ja |
| 2006/04/0148, X01 (2006) | ECLI:AT:VWGH:2010:2006040148.X01 | nein (20) |
| Ro 2017/04/0016, J07 (2017) | ECLI:AT:VWGH:2018:RO2017040016.J07 | ja, aber nicht gerechnet (9) |
| Ro 2015/04/0007, J01 (2015) | ECLI:AT:VWGH:2017:RO2015040007.J01 | ja |

## Werkzeuge

- `stellen.py --streng` (neun Module): 137/137 Absätze, 310/310 Sätze, 0 Fehler, 0 Warnungen.
- `hinweise.py` (Module): 0 Fehler, 0 Hinweise; `--nur-fehler` (ganzes Repo): 0 Fehler, 0 Hinweise.
- `zitate_gate.py`: 1501 Fehlzitate bei Bestand 1581, keiner in den neuen Modulen oder `Fragen/Gewerbe.lean` (244 Dateien ohne Offline-Text übersprungen).
- `kernlogik.py`: 0 harte Verstöße, 7 Warnungen, Ratschen gleich dem Bestand, nichts zu den neuen Modulen.
- Doppelte Sätze und Spannungsnamen: keine Treffer.
- Mutation: nicht gefahren (Auftrag); die Zahlen des Paketberichts sind nicht nachgeprüft.

## Satz für Satz

- §§ 84a, 84b, 84o: in Ordnung außer Befunde 6, 15.
- §§ 84c–84j, 84m: in Ordnung außer 1, 6.
- §§ 84k, 84l, 84n: in Ordnung außer 8, 12, 23.
- §§ 84p–84r: in Ordnung außer 22.
- §§ 85, 86, 90, 96: Befunde 11, 13, 14.
- §§ 87–89, 91: Befund 2; Rechtsprechung 4, 5, 19.
- § 90a: in Ordnung.
- §§ 92, 93: Befunde 3, 7.
- §§ 95, 98: in Ordnung.
- § 99: Befunde 9, 10; Rechtsprechung 4, 20.

## Eigene Mutanten

Keine (Vorgabe des Auftrags).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

- Kein Build, keine Mutation, kein Gate.
- Anlage 5 (Mengen, Additionsregel) und Anlage 3 GewO.
- Übergangsbestimmungen §§ 376 ff.
- Justiz- und VfGH-Rechtsprechung; nur die tragenden VwGH-Entscheidungen wurden im Volltext gelesen, sonst die Rechtssätze.
- Richtlinie 2012/18/EU nur stichprobenweise.

## Erledigung

Bearbeitet am 25. Dezember 2026 von Claude Sonnet 5.6. Pfade relativ zu `AustrianLawLean/GewO/`.

1. Erledigt. Neuer Eingabetyp `Anlass84d` mit dem Fall `verzeichnisAenderung`; Frist vor der Inbetriebnahme (`verzeichnisaenderung_vor_inbetriebnahme`).
2. Erledigt. Neues Feld `bescheid`; nach dem Bescheid zählt nur eine Zahlung spätestens zugleich mit einer rechtzeitigen Beschwerde (`zahlung_nur_mit_beschwerde`, Grenztage geprüft).
3. Erledigt. ‚Baumeister (auch mit Teilgewerbe daraus)‘.
4. Erledigt. Die sieben ECLI berichtigt; alle zitierten ECLI mit den RIS-Metadaten verglichen.
5. Erledigt. Die Rechtsvermutung stützt sich auf L03 derselben Entscheidung.
6. Erledigt. Ergebnis `nachZiffern` mit Verweis auf `Unfallbetrieb84b.bestandMeldung`; kein zweiter Rechenweg (`mitteilung_bestand_nach_ziffern`).
7. Erledigt. `zustaendigeStelle93` (`stelle_je_gruppe`).
8. Erledigt. `befugnis84k` rechnet Befragung und Bestandskontrolle.
9. Erledigt. `bezeichnung` verlangt das Anmeldedatum; Stichtag 14. September 2012, an den Fassungen des § 99 im RIS geprüft.
10. Erledigt. `neugruendungOderUmgruendung`.
11. Erledigt. `standNachAusschluss`; `finanzgrundWirkung` hat Datum und Fassung.
12. Erledigt. `aufforderungZurVervollstaendigung`.
13. Erledigt. Der spätere der beiden Zeitpunkte (`spaeterer_zeitpunkt_zaehlt`).
14. Erledigt. `standNachZuruecklegung` läuft ab der Fassung des § 85.
15. Erledigt. `Betriebsart.offen`.
16. Erledigt. Beide Antworten auf das Belegte gebracht und die Sätze ergänzt. Der Satz zur bedingten Nachsicht ist aus der Antwort gestrichen (er stützt sich nur auf Rechtsprechung).
17. Erledigt. Die genannten Funktionen gestrichen und, wo nötig, als `@nicht-modelliert` mit Grund geführt; ‚nicht geregelt‘ ist in den neuen Modulen `Aussage.nichtGeregelt`. Offen: die aus `Uebergang11` übernommenen Funktionen.
18. Erledigt. Eine Spannung im Format nach AGENTS.md in `Entziehung87`, beide Lesarten, Ergebnis offen; die Punkte zu § 85 Z 2, § 91 Abs 1 und der doppelte Eintrag in `Baumeister99` sind entfernt.
19. Erledigt. Ra 2025/04/0182 L01 und 2008/04/0121 X02.
20. Nicht umgesetzt. Der Rechtssatz 2006/04/0148 X01 trägt die Aussage (‚weiters‘, § 32 gilt daneben); er bleibt zitiert.
21. Erledigt. Antwort in der ‚Sie‘-Form, jede Aussage belegt.
22. Erledigt. Grund zu § 84p Satz 4 neu gefasst, Annahme zur Altanlage mit späterer Änderung ergänzt.
23. Erledigt.
24. Erledigt. Befund zum Änderungsfall ergänzt.
25. Erledigt. Paketbericht berichtigt.

Nachgetragen: VwGH 97/04/0120 (§ 98), Ra 2018/04/0135 und Ra 2018/03/0040 (§§ 87, 91). Ra 2017/04/0130 ist nicht zitiert.

Prüfungen nach der Erledigung: die geänderten Module und ihre Aufrufer mit `--wfail` gebaut; `check_sources.sh --ohne-tests`, `zitate_gate.py`, `hinweise.py`, `stellen.py --streng`, `kernlogik.py`, `hash_gate.py`, `test_ris.py`, `test_gesetze.py` ohne Fehler; doppelte Satznamen und Spannungsnamen ohne Treffer. Mutation siehe Paketbericht. Kein Gate, kein Vollbau.

