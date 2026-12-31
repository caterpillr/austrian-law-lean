# Review: ASVG Paket 3 (§§ 137 bis 168), Diff 9f30f1cd1..ad381824d, 28. Dezember 2026

**Zahl je Klasse: K1 2 · K2 6 · K3 4 · K4 5.** Inoffiziell, keine Rechtsauskunft.

## K1: falsches Rechtsergebnis

**K1-1 · 2027 ist kundgemacht; das Paket sagt „noch nicht kundgemacht“.** `site/betraege.md:24`, `ASVG/RehaKur154a.lean:112`, `zeileRehaZuzahlung` in `Betraege/Uebersicht.lean`.
BGBl. II Nr. 386/2026 (23. 12. 2026; im Repo schon für Höchstbeitragsgrundlage und Richtsatz benutzt), wörtlich u. a.: „im § 154a Abs. 7 Z 1 statt 11,06 € mit 11,57 €“, „Z 2 statt 18,96 € mit 19,83 €“, „Z 3 statt 26,87 € mit 28,11 €“, „im § 141 Abs. 3 statt 708,74 € mit 741,34 €“, „im § 141 Abs. 5 statt 212,38 € mit jeweils 222,15 €“.
Folge: Die Seite sagt Falsches, ein Satz belegt `[]` für 2027; `zuzahlungTag 2027`, `selbstversichertMonat 2027` (`KrankengeldLuecken138.lean:285`) und `angehoerigenGrenze 2027` (`:265`) liefern nichts.
Vorschlag: die fünf Werte eintragen, Zeile „11,57 € bis 28,11 €“, Sätze und Tests nachziehen (`asvg_zuzahlung_reihen`, `asvg_jahresreihen_141`, `asvg_familienerhoehung_grenze`, `asvg_selbstversichert_tagesbetrag`).

**K1-2 · Falsches `nein` bei Notaufnahme außerhalb der Fondsanstalten.** `ASVG/Anstaltspflege144.lean:233` `aufnahmeGleichgestellt false nein ja = nein` (auch im Satz `asvg_notaufnahme_gleichgestellt` behauptet).
§ 149 Abs 1 Satz 2: „In diesem Fall ist die Pflege in einer solchen Krankenanstalt der Pflege in einer Krankenanstalt im Sinne des § 148 bei der Anwendung der Bestimmungen des § 145 Abs. 2 gleichzuhalten.“ Der Fall ist die eigene oder Vertragsanstalt, wenn im Wohnsitzland keine Fondsanstalt besteht oder die Person zustimmt. Das `@nicht-modelliert` dazu („die Regel steht dort“) trifft nicht zu.
Wer „nein“ liest, hält nach einer Notaufnahme in ein Vertragsspital den Anspruch für verloren.
Vorschlag: Eingabe „Vertrags- oder eigene Anstalt unter den Bedingungen des § 149 Abs 1“ ergänzen, `@key p149/abs1/satz2`.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1 · „Kinder unter 15 zahlen nichts“.** `site/betraege.md:23`.
§ 137 Abs 5: „darf einen durch die Satzung festzusetzenden Höchstbetrag nicht übersteigen“; Abs 4 übernimmt nur die Anteile nach Abs 2 und 2a (Satz 1 und 2) und Abs 3 Satz 2. Über dem Höchstbetrag und bei Gleitsichtgläsern zahlen auch Kinder; `befunde.md` sagt das zum Teil selbst. „Erwachsene“ ist ebenfalls zu weit: erwachsene Angehörige nach § 123 Abs 2 Z 2 bis 6 haben bei Brillen die 46,20 €.
Vorschlag: „(ohne Befreiung; bei Kindern unter 15 entfällt dieser Selbstbehalt, Höchstbetrag und Gleitsicht bleiben)“.

**K2-2 · Zwei Antworten zur rechtzeitigen Krankmeldung.** `KrankengeldLuecken138.lean:137` `meldungRechtzeitig` verschiebt das Wochenende: Beginn Sa 30. 5. 2026, Meldung Mo 8. 6. ergibt `ja` (Satz `asvg_meldung_woche_und_arzt`). `Krankengeld.ruhtWegenMeldungAm` sagt für denselben Fall (Tag 10) „ruht“, und `zurueckliegendGewaehrt 10 …` gibt darum nur die Ermessenseingabe zurück. Die Fristen-Seite sagt „nicht sicher“ zur Verschiebung.
Vorschlag: eine Lesart, oder an freien Endtagen `offen`.

**K2-3 · `ja`/`true` aus Schweigen zur Kostenerstattung.** `Zahn153.lean:207` `anzuwenden`: `.p131 _ = true` und `.p131a false = true`. § 153a Abs 5 Satz 3 sagt nur „Fällt ein Gesamtvertrag nach § 343e weg, so ist § 131a nicht anzuwenden.“ § 131 gilt nach Abs 4 nur unter Voraussetzungen (Widerspruch zu `erstattung`), und dass § 131a sonst gilt, steht nirgends.
Vorschlag: `Wertung`; nur die zwei `nein` rechnen, sonst `offen`.

**K2-4 · `nein` aus Schweigen bei Teilversicherten.** `Mutterschaft157.lean:123` `leistungenTrotzFruehemEintritt false true true = nein`. § 158 Abs 5 gewährt nur lit h etwas („sind … auch zu gewähren“); über andere sagt er nichts (etwa Ansprüche nach § 122). Vorschlag: `offen`.

**K2-5 · Angehörigeneinkommen zu weit.** `KrankengeldLuecken138.lean:273` `familienerhoehung`. § 141 Abs 3 zählt nur Einkommen „aus selbständiger oder unselbständiger Erwerbstätigkeit, aus einem Lehr- oder Ausbildungsverhältnis oder auf Grund des Bezuges von Geldleistungen aus der Sozialversicherung“. Die Eingabe ist jedes Einkommen (ohne Leistungen wegen des körperlichen Zustands): wer etwa nur Mieteinnahmen über der Grenze hat, liest `nein`.
Vorschlag: Eingabe und Docstring auf die genannten Quellen beschränken.

**K2-6 · „0 angerechnete Tage“ bei abgelaufener Höchstdauer.** `KrankengeldLuecken138.lean:200` `angerechneteTage … true = 0` liest sich wie ein voller neuer Anspruch, obwohl dann die Sperre des § 139 Abs 4 gilt. Abs 3 regelt nur den Wegfall „vor Ablauf der Höchstdauer“. Vorschlag: `none`.

## K3: fehlende Prüfung

**K3-1 · `tools/stellen.py` meldet 5 Fehler** (muss 0 sein): `ASVG/Wochengeld.lean`, § 120 t1, Z 1, Z 2, Z 2a, Z 3 „ohne Zuordnung“. Die Datei hatte vorher kein `@key`; die 19 neuen (ab `:246`) haben sie in die Zuordnungspflicht gebracht. Der Bericht nennt nur `--streng` über die acht neuen Module. Vorschlag: § 120 zuordnen oder mit `@nicht-modelliert` begründen.

**K3-2 · `ja` für Zeiten, in denen es die Leistung nicht gab.**
- `Zahn153.lean:156` `spange`: RIS-Fassung vom 1. 1. 2015: „Abs. 1 tritt mit 1.7.2015 in Kraft“. Der Kopf sagt „Ohne Stichtag“.
- `Wiedereingliederung143d.lean:116` `anspruch`: kein Zeitguard; § 143d findet sich in der Fassung vom 1. 1. 2017 nicht (Geltung ab 1. 7. 2017 aus meiner Kenntnis, Kundmachung nicht geprüft).
Vorschlag: davor `nein`, wie beim Rehabilitationsgeld.

**K3-3 · Sonderwochengeld ohne Geltungsbeginn.** `Mutterschaft157.lean:221`. In der Fassung vom 1. 1. 2022 gibt es § 163 im RIS-Abruf nicht; das Modell antwortet für jede Zeit und sagt nur „frühere Fassungen sind nicht gelesen“. Inkrafttreten samt Rückwirkung nachsehen und `offen`/`nein` davor.

**K3-4 · `leistungspflichtig` gibt nur die Eingabe zurück** (`Mutterschaft157.lean:116`, `List.head?`) und trägt zwei `@key`. Der Autor vermerkt selbst, dass es keinen brechenden Mutanten gibt. Vorschlag: `@nicht-modelliert`.

## K4: Text

1. `KrankengeldLuecken138.lean` (Docstring `meldungRechtzeitig`): „Tierärzte und Dentisten melden …“ lässt die Hauptgruppe weg. § 138 Abs 3: „Nach Abs. 1 Anspruchsberechtigte, die Pflichtmitglieder der Tierärztekammern und … Dentisten/Dentistinnen“.
2. `site/befunde.md:43`: „Die vier Wochen Pflege zu Hause sind … nur medizinische Pflege“ klingt nach Höchstdauer. Besser: „Hauskrankenpflege der Kasse ist in Österreich nur medizinische Pflege.“
3. `site/altersgrenzen.md:148`: „Was bei Behandlungsbeginn davor gilt, ist nicht sicher.“ Besser: „Ob eine vor dem 18. Geburtstag begonnene Behandlung danach weiter Sachleistung ist, sagt das Gesetz nicht.“
4. `Fragen/KrankengeldUndSpital.lean:54`: „Ja, wenn … vereinbart und bewilligt“ nennt den Ausschluss nach § 143d Abs 2 (Rehabilitationsgeld, Eigenpension) und die 18-Monate-Sperre nicht.
5. `sonderTage` (`Mutterschaft157.lean:233`) rechnet § 162 Abs 2 nicht, den § 163 Abs 2 Satz 4 anordnet; der Docstring sagt es, die 113 Tage können nach früher Geburt zu wenig sein.

## Schwerpunkte, sonst

- **Rehabilitationsgeld ab Stichtag:** trägt. Fassung vor 2015 ohne Stichtagsprinzip (RS0130706), 2014 `offen`, davor `nein`; Jahrgang über § 669 Abs 5 (nennt die alten Invaliditätsbestimmungen, nicht § 255b selbst; der Schluss ist vertretbar).
- **Krankengeld, Wiederaufleben:** 13 Wochen, 52 Wochen, Viertel-Anrechnung stimmen; Frage und Befund sind gedeckt. Wochenfrist: siehe K2-2.
- **Beträge 2026:** 46,20 und 138,60 € (20 und 60 % von 231), 11,06 / 18,96 / 26,87 € (RIS-Anmerkungen) stimmen. 2027: K1-1.
- **Gleitsichtgläser, Zahnspange:** die Sätze gehen nicht über den Gesetzeswortlaut hinaus (Satzung und Rechtsprechung dazu nicht geprüft).
- **Spital zehn Tage, Wochengeld acht Wochen:** stimmen mit Text und vorhandenen Modulen; `verlaengerung` rechnet richtig nur bei „nur solche Zeiten“ (überlappende Zeiten würden doppelt gezählt).
- **§ 150 Abs 3 „Pauschalbeitrag nach Abs. 3“:** echter Verweisfehler im RIS-Text: § 150 Abs 3 wäre sich selbst, einen Pauschalbeitrag kennt nur § 149 Abs 3 (§ 149 Abs 5 verwendet dieselbe Wendung richtig). Gegen das BGBl nicht geprüft.
- **§ 155 Abs 3 / 28 Tage:** Die Grenze steht im letzten Satz des § 154a Abs 7, der Verweis nennt „zweiter bis vierter Satz“. Zwei Lesarten sind angemessen.
- **Sieben nicht gefundene Zitate in `Wochengeld`:** älter als das Paket. Es sind Zitate aus Kundmachung, ÖGK-Satzung und Entscheidungstexten; offline fehlen 6 Dokumente im Zwischenspeicher. Kein Befund am Wortlaut belegt.
- **Fassungen ab 2027** (§§ 137, 138, 139, 143, 143a, 143d, 144, 151, 153a, 154a, 155, 162, 163): am 2. 1. 2027 dieselben NOR-Nummern.
- **Übersichtsseiten, fehlende Zeile:** Wiedereingliederungsteilzeit „spätestens einen Monat nach dem Ende der Arbeitsunfähigkeit“ antreten (§ 13a Abs 1 AVRAG, Fristen).

## Wortvergleich

| Funktionen | Ergebnis |
|---|---|
| Heilbehelfe137: gewaehrung, heilbehelf, brille, glaeser, dauerbedarf, befreit, kassenanteil, gebrauchsdauerZulaessig, instandsetzung, leihersatzHoechstens, zuschussMoeglich, istHilfsmittel, hoechstfaktor | stimmen |
| KrankengeldLuecken138: anspruchAusVersicherungen, bisPensionsentscheidung, bisStationaer, ersterTagBeiFortsetzung, sperreEntfaellt, informationFaellig, anzurechnen, selbstversichertTag, versagt, angehoerigenHaelfte, auszahlung (nur Z 5 bis 8, so bezeichnet), zurueckliegendGewaehrt, z3Anwendbar, ruhenNachAbs5, ruhenVerfuegbar | stimmen (zurueckliegendGewaehrt: K2-2) |
| meldungRechtzeitig / angerechneteTage / familienerhoehung | K2-2 / K2-6 / K2-5 |
| Rehabilitationsgeld143a: neuesRecht, anspruch, ueberpruefungSpaetestens, grundbetrag, monatsbetrag, zusammen, zaehltZurHoechstdauer, istTeilleistung, ruhenVerfuegbar | stimmen |
| Wiedereingliederung143d: vereinbarungWirksam, ausgeschlossen, tagesbetrag, beiErkrankung, zaehltAufHoechstdauer, sperreVorbei | stimmen; anspruch: K3-2 |
| Anstaltspflege144: aerztlichBedingt, spitalspflege, form, pflicht…, giltAls…, befoerderung, wunsch…, einweisung…, pflegekostenzuschuss, zuschussBetrag, registrierungsErsatz, gehoertDazu, hauskrankenpflege, kostenersatz | stimmen; aufnahmeGleichgestellt: K1-2 |
| Zahn153: inBetracht, zahnersatz, zuschussStattSachleistung, ambulatoriumDarf, abs3SatzGiltBeiSpange, erstattung, erstattungBleibt | stimmen; spange: K3-2; anzuwenden: K2-3 |
| RehaKur154a: reha, stufe (Grenzen ≤), zuzahlung, zuzahlungspflichtigeTage, ueberJahreswechsel, kurTage, kur | stimmen; zuzahlungTag: K1-1 |
| Mutterschaft157: folge…, nachAufloesung, hebamme…, kostenersatzBeistand, entbindungsTage, befoerderung…, angerechnet…, verlaengerung, abs3aZ2, ausgeschlossenZ2Z3, sonderwochengeld, beginnBeiGefaehrdung, aufgewertet, sonderTagessatz, fortbezug…, wochengeldDauerGezaehlt, nachTod | stimmen (Einschränkungen: K3-3, K4-5); leistungenTrotz…: K2-4; leistungspflichtig: K3-4 |
| Krankengeld.lean, Wochengeld.lean | nur `@key` und Kopftext; keine Rechenänderung (K3-1) |

## Werkzeuge
`stellen.py --streng` (8 Module): 157/157, 394/394, 0 Fehler. `stellen.py`: **5 Fehler**. `hinweise.py --nur-fehler`: 0, 32 Rechtssatz-Zitate geprüft. `zitate.py --offline`: 7 nicht gefunden (siehe oben). `kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: nichts aus diesem Paket. `stand/`: im Diff nur Zusätze.

## Nicht geprüft
Kein Lean-Bau, keine Mutation, kein Gate. Rechtsprechung nicht selbst gesucht; Gericht und Geschäftszahl nur über `hinweise.py` (EuGH C-135/19 inhaltlich nicht gelesen). Satzung und Richtlinien. Schlussbestimmungen zu §§ 143a, 143d, 153a, 163 im BGBl. Jeder `@nicht-modelliert`-Grund einzeln (nur durchgesehen; unzutreffend: § 149 Abs 1 Satz 2). `Altersgrenzen`/`Alltagsfristen`-Lean nur im Diff.
