# Review NO, Paket 4 (§§ 87e bis 117), Commit ff25074ab

Gelesen: die neun Module, die drei Fragen, der Stellentext, der Paketbericht. Nichts gebaut, keine Mutation, kein Gate, im Arbeitsbaum nichts geändert.

**Urteil: nach kleinem Fix.** Die Befunde 1 bis 3 sind falsches Recht und gehören vor dem Merge behoben.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 95 Abs 2 mit § 96, Einsicht des Machthabers** (`10001677/p95/abs2`), NO/Herausgabe.lean:239 (`einsichtTestament`): `machthaberMitSpezialvollmacht` wird nicht gelesen. Mit Interesse `.nein` bekommt der Machthaber der verfügenden Person Kopien (`besteht`), die Einsicht aber `ausgeschlossen`. Richtig: `besteht`; § 95 Abs 2 gibt den Bevollmächtigten die Einsicht („Das Gleiche gilt in Ansehung dieser Personen …“).
2. **§ 95 Abs 1 und 2, Beschränkung nur der Ausfertigungen** (`p95/abs1`, `p93/t1/satz2`), NO/Herausgabe.lean:219 (`abschrift95`) mit dem Feld `Lage93.abweichungSchliesstAus`: Das Feld ist als Abweichung „über Ausfertigungen“ dokumentiert, sperrt aber auch Abschriften, Einsicht und Zeugnis. Wer nach dem Akt keine Ausfertigung bekommt, erhält im Modell auch keine Abschrift. Richtig: eigenes Feld für die Abrede nach § 95 Abs 1 („wenn bei der Aufnahme nichts Anderes bedungen wurde“).
3. **§ 108 Abs 2 und § 103 Abs 1, Fristende am freien Tag** (`p108/abs2/satz1`, `p103/abs1`), NO/Uebernahme.lean:191 (`fristEnde108`), NO/Ausfertigung.lean:169 (`dreiTage103`), Fragen/Rechtsberufe.lean:223 (`frage_notar_geld`): Das Modell sagt `offen`, die Antwort sagt Laien, das Gesetz sage nicht klar, ob sich die Frist verschiebt. Art 5 EuFrÜb verlängert eine gesetzliche Frist, vor deren Ablauf zu handeln ist, auf den nächsten Werktag; Art 1 gilt für Zivil- und Verwaltungsrecht. Das Projekt rechnet das bereits als sicher (Kopf von `Grundlagen/Fristende`, OGH 1 Ob 55/13i nach der dortigen Wiedergabe). Richtig: Fristende mit `Regel` verschieben (auch Samstag), Spannungstexte, Beispiele (14. 12. 2026 ist `ja`) und Antwort ändern.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

4. **§ 110 Abs 3 Satz 4**, NO/Aktenverwahrung.lean:113: Auftrag der Notariatskammer außerhalb der Aufsicht ist `offen`. § 49 Abs 2 und § 110 Abs 3 sind beide Verbote mit „nur“; dass § 49 die Aufsicht nicht nennt, erlaubt nichts. Richtig: `ausgeschlossen`.
5. **§ 96 Abs 2 lit b nach dem Tod**, NO/Herausgabe.lean:231: Nach der Übernahme ist alles `offen`, auch für Fremde ohne Zustimmung und ohne Interesse. § 96 setzt nur eine zeitliche Schranke; § 95 Abs 3 schließt diese Dritten weiter aus, und § 95 Abs 1 nennt die Rechtsnachfolger für Abschriften. Richtig: mindestens `ausgeschlossen` für Dritte ohne Zustimmung und Interesse; für Rechtsnachfolger bei Abschriften und Einsicht `besteht` (oder begründet `offen`).
6. **§ 88 Abs 1, Zeugenaussage** (`p88/abs1/satz1`), NO/TatsaechlicheVorgaenge.lean:99: `offen`, obwohl der einzige Rechtssatz (RS0040441, Ds1/59) die Protokollierung für unzulässig erklärt und die Wortfolge unverändert ist; das Alter allein macht sie nicht offen. Außerdem greift der Zweig nur, wenn „rechtliche Wirkungen“ bejaht sind. Richtig: `ausgeschlossen`, vor der Prüfung der Wirkungen.
7. **§ 88 Abs 5 Satz 2**, :161: Die Bestätigung verlangt einen „von ihm auf seiner Anlage“ hergestellten Ausdruck bzw. eine Kopie „unter seiner Aufsicht auf seiner Anlage“; die Voraussetzung fehlt.
8. **§ 88 Abs 1 Satz 2 und Abs 3**, :108 und :132: Das „unterfertigen“ durch den Notar fehlt. Die Verweise „(§. 82, Absatz 2.)“ sind als Klammerrest abgetan, tragen aber die Form für Schreibunkundige (Handzeichen, zwei Zeugen); gleich bei § 106 Abs 1.
9. **§ 109a Abs 2 Satz 1**: „nachträgliche Veränderungen der gemeldeten Daten unverzüglich bekanntzugeben“ ist nirgends modelliert, obwohl der Schlüssel als erfasst gilt (NO/NotarTreuhand.lean:111).
10. **§ 95 Abs 3 Satz 2, § 93 Abs 4 Satz 3, § 110a Abs 4**, NO/Herausgabe.lean:78–79 und NO/Aktenverwahrung.lean:57: Die Gründe tragen nicht. Die Beschwerde nach § 95 Abs 3 ist dieselbe Regel wie § 97 Abs 2, die gerechnet wird; der Ausschluss des Rekurses ist eine Rechtsfolge; die Verständigung nach § 110a Abs 4 ist gleich gebaut wie § 93 Abs 4 Satz 2.
11. **§ 112 Abs 4 Satz 2**, NO/Geschaeftsregister.lean:156: „und für die nächstfolgende Revision (§ 154) bereitzuhalten“ fehlt; `true true true true` ist auch ohne Bereithalten `true`.
12. **§ 110a Abs 3**, NO/Aktenverwahrung.lean:148: `ja` auch für eine Urkunde von heute. „abweichend von Abs. 1“ ändert den Empfänger; Stichtag, 30 Jahre und längere Verwahrung aus Abs 1 fehlen (oder die Lesart gehört benannt).

### Klasse 3 (schwacher Satz oder Test)

13. NO/Geschaeftsregister.lean:204, `no_register_ausnahmen_stimmen`: Der Kommentar sagt, die Ausnahmen seien „genau die“ der Vorschriften. Verglichen werden 3 (§§ 77, 89a, 88); §§ 78 Abs 4 und 82 Abs 5 fehlen, Vollständigkeit wird nicht gezeigt.
14. NO/Herausgabe.lean:348, `gesuchRichtig93`: vermengt den Ort des Gesuchs mit der Form der Erledigung; ein richtig eingebrachtes, noch unerledigtes Gesuch ist `false`. Trennen.
15. `empfangsschein105`, `erlagRechtzeitig108`, `verstaendigen93`, `archivgutDesBundes110a`: geben ihre Eingabe zurück. In die Sammelprüfung nehmen (etwa § 105, § 107) oder im Doc als reine Pflichtfeststellung begründen.
16. @key ohne Rechnung: `p92/t1/satz1`, `p92/t1/satz2` (Arten von Akten, Papier oder elektronisch), `p117/abs2/satz2` (Voraussetzungen der Eintragung).

### Klasse 4 (Prosa)

17. `frage_notar_zweite_ausfertigung` (Fragen:210): Die Annahme nennt keinen **Notariatsakt**. Die meisten beim Notar unterschriebenen Verträge sind nur beglaubigt und haben keine Ausfertigungen.
18. `frage_notar_testament_einsicht` (Fragen:194): „Sagen Sie dem Notar, wem Sie Zugang geben wollen“ genügt für eine Kopie nicht (beglaubigte, auf das Geschäft lautende Vollmacht). Es fehlen der Weg nach dem Tod (§§ 151, 152 AußStrG: Übermittlung, unbeglaubigte Abschriften an Parteien und gesetzliche Erben) und dass Kopien auch dann nicht jeder bekommt. „Sagt das Gesetz zur Einsicht nichts Eindeutiges“ sollte ergänzen, dass der Notar bei Bedenken verweigert und eine Einsicht zu Lebzeiten kaum zu erwarten ist.
19. `frage_notar_geld` (Fragen:223): Beim Kaufpreis ist die Treuhandschaft der Regelfall; er steht erst am Ende. Die Antwort soll damit beginnen.
20. Modulkopf NO/Herausgabe: § 189 Abs 22 (Gültigkeit der vor dem 1. 8. 2026 hinterlegten Anordnungen bleibt unberührt) fehlt bei der Fassungsgrenze; ab dann ist auch für die verfügende Person selbst `nichtGeregelt`.
21. NO/Aktenverwahrung.lean:77: „seiner Wohnung oder Kanzlei“ fehlt im Feld und Doc.
22. §§ 113 Z 5, 116 Abs 1: als reine Aufzählung abgetan, enthalten aber eine bedingte Pflichtangabe (Wert) und Führungspflichten; Begründung anpassen oder Pflichtangaben erfassen.

## Werkzeuge

* `stellen --streng`: 108/108 Absätze, 203/203 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise.
* `zitate_gate`: keine Meldung zu den neun Modulen. `kernlogik`: 0 harte Verstöße, die 2 Warnungen betreffen andere Module.
* `doppelte-saetze`, `spannung-namen`: keine Ausgabe.
* Spannungen haben eine gültige Art (Wortlautfragen), jeder Modulkopf hat verständliche Befunde.
* Mutation: nicht gelaufen (Auftrag). Angaben des Paketberichts nicht nachgeprüft.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| feilbietungBaurecht87e | § 87e | stimmt |
| beurkundung88 | § 88 Abs 1, 1a | Abweichung: 6 |
| formGehoerig88 | § 88 Abs 1 S 2 | Abweichung: 8 (Unterfertigung) |
| identitaetGeschuldet88 | § 88 Abs 2 S 3 | stimmt |
| protokollGehoerig88 | § 88 Abs 2, 3 | stimmt bis auf 8 (Handzeichen) |
| haftungIdentitaet88 | § 88 Abs 2 S 4 | stimmt |
| beurkundungUmfasst88 | § 88 Abs 4 | stimmt |
| wiedergabeBeglaubigen88 | § 88 Abs 5 S 1 | stimmt (§ 77 sinngemäß nicht gerechnet) |
| ausdruckBestaetigen88 | § 88 Abs 5 S 2 | Abweichung: 7 |
| telekopieVermerk88, telekopieZeugenNoetig88, telekopieRegisterNoetig88 | § 88 Abs 6 | stimmt |
| protestElektronisch89 | § 89 | stimmt |
| bestaetigung89a | § 89a Abs 1, 5 | stimmt |
| gleichgestellt89a | § 89a Abs 2 | stimmt |
| tagAngegeben89a | § 89a Abs 3 | stimmt |
| registerNoetig89a | § 89a Abs 4 | stimmt |
| beurkundung89b | § 89b Abs 1 | stimmt |
| sonstigeTatsache89c | § 89c | stimmt |
| beurkundungFremdsprache90 | § 90 Abs 1 | stimmt |
| vermerk90, vermerkZusaetzlich90 | § 90 Abs 2 (lit a–e, j, k) | stimmt |
| elektronisch90a | § 90a, § 69b Abs 2, 3 | stimmt |
| erteiltRichtig91, auftragAnfuehren91 | § 91 | stimmt |
| kennzeichnungRichtig92 | § 92 S 3 | stimmt |
| ausfertigung93 | § 93 Abs 1 | stimmt |
| dritte95 | § 95 Abs 3 S 1 | stimmt |
| abschrift95 | § 95 Abs 1, 2 | Abweichung: 2 |
| testament96 | § 96 Abs 2 | Abweichung: 5 |
| einsichtTestament | §§ 95, 96 | Abweichung: 1 |
| herausgabe | §§ 93–97, 102 Abs 4 | Matrix stimmt bis auf 1, 2, 5; § 69a Abs 4 nur bei Ausfertigung, beglaubigter Abschrift, Zeugnis (richtig). Kleinigkeit: die Sperre nach § 69a antwortet bei beglaubigten Abschriften schon ab 1989, `herausgabe69a` erst ab 1. 7. 2007 |
| uebernahmeTagAnmerken96 | § 96 Abs 2 lit b | stimmt |
| beschwerde97 | § 97 Abs 2 | stimmt |
| weitereAusfertigung93 | § 93 Abs 2 | stimmt (Gründe mit „oder“; Fassung bis 2009 richtig) |
| auftragZulaessig93 | § 93 Abs 3 | stimmt (beide Voraussetzungen) |
| gesuchRichtig93 | § 93 Abs 4 S 1 | Zuständigkeit stimmt; 14 |
| verstaendigen93 | § 93 Abs 4 S 2 | stimmt; 15 |
| textGehoerig98 | § 98 Abs 1 | stimmt |
| beilagenGehoerig98 | § 98 Abs 2, 3 | stimmt |
| beglaubigungGehoerig99 | § 99 | stimmt |
| urkundenkraft100 | § 100 | stimmt |
| auszugZulaessig102, auszugGekennzeichnet102, exekutionAusAuszug102 | § 102 Abs 1, 2 | stimmt |
| dreiTage103 | § 103 Abs 1 | Abweichung: 3 |
| rechtzeitigBesorgt103 | § 103 Abs 1 (drei Bogen, drei Tage) | stimmt bis auf 3 |
| beschwerdeKammer103 | § 103 Abs 2 | stimmt |
| uebernahmeKraftAmtes | §§ 104, 107 Abs 1 | stimmt |
| protokollGehoerig105, empfangsschein105 | § 105 | stimmt |
| hinausgabeGehoerig106 | § 106 | stimmt bis auf 8 |
| informationstraeger106a | § 106a | stimmt |
| verwahrungGehoerig107 | § 107 Abs 2–4 | stimmt |
| erlagRechtzeitig108 | § 108 Abs 1 | stimmt |
| fristEnde108, ausfolgungRechtzeitig108 | § 108 Abs 2 S 1 (14 Tage) | Abweichung: 3 |
| ruecksendungOderErlag108 | § 108 Abs 2 S 2 | stimmt bis auf 3 |
| erlagsscheinBeiheften109, uebergeberVerstaendigen109 | § 109 | stimmt |
| auftragGehoerig109a, treugeberInformieren109a | § 109a Abs 1 | stimmt |
| eintragungspflichtig109a, eintragungRechtzeitig109a | § 109a Abs 2 | stimmt; 9 |
| erweiterungVeranlassen109a, kammerErweitert109a, versicherungMitgeteilt109a | § 109a Abs 3 | stimmt |
| gutachter109a | § 109a Abs 4 | stimmt |
| erlagGehoerig109a, anerkennungKundmachen109a | § 109a Abs 5 | stimmt |
| anerkennung109a | § 109a Abs 5 S 2 | stimmt („möglichst taggleich“ wäre eine Wertung, kein Bool) |
| verwahrungGehoerig110 | § 110 Abs 1 | Abweichung: 21 |
| verwahrtUrschrift110, speichernPflicht110, zugangEinraeumen110 | § 110 Abs 2, 3 | stimmt |
| zugriffErlaubt110 | § 110 Abs 3 S 4 | Abweichung: 4 |
| anbietenStaatsarchiv110a | § 110a Abs 1 | stimmt |
| archivgutDesBundes110a, schutzfristLaeuft110a | § 110a Abs 2 (50 Jahre ab Anbietung) | stimmt; das Bundesarchivgesetz selbst nicht geprüft |
| anbietenLandesarchiv110a | § 110a Abs 3 | Abweichung: 12 |
| vernichtbar110a | § 110a Abs 5 | stimmt |
| wiederherstellenPflicht110b, verstaendigen110b, abschriftQuellen110b, protokollUeberVervollstaendigung110b | § 110b | stimmt |
| eintragungNoetig112 | § 112 Abs 1, 2 | stimmt |
| neuesRegisterZulaessig112, elektronischFuehrbar112 | § 112 Abs 3, 4 | stimmt |
| jahresausdruckGehoerig112 | § 112 Abs 4 S 2 | Abweichung: 11 |
| fuehrungGehoerig114, revisionGehoerig115 | §§ 114, 115 | stimmt |
| aufbewahren116 | § 116 Abs 2 (10 Jahre) | stimmt |
| kandidatAb117, anzeigepflichtig117 | § 117 Abs 2–4 | stimmt |
| urlaubGedeckt117 (36 + 24), kurzeVerhinderung117 (3), langeVerhinderungGedeckt117 (12/16 Wochen), schutzzeit117, betreuungsteilzeit117 | § 117 Abs 5 | stimmt |
| zweiterNotar117, kammerVerstaendigen117 | § 117 Abs 6 | stimmt |

## Satz für Satz

In Ordnung: §§ 87e, 89, 89a, 89b, 89c, 90, 90a, 91, 97, 99, 100, 102, 104, 105, 106a, 107, 109, 110b, 114, 115, 117.
Mit Befund: § 88 (6, 7, 8), § 92 (16), § 93 (10, 14), § 95 (1, 2, 10), § 96 (5, 20), § 98 in Ordnung, § 103 (3), § 106 (8), § 108 (3), § 109a (9), § 110 (4, 21), § 110a (10, 12), § 112 (11, 13), §§ 113 und 116 (22).

## Zusatzfragen

1. **§§ 88, 89:** Wirkungen und Gegenwart beide nötig, Verdacht beim Gewinnspiel richtig; Befunde 6 bis 8. „Außer diesem Fall“ meint Satz 3: Voraussetzungen des § 55 **und** Verlangen der ersuchenden Partei, Angabe im Protokoll. Abs 4 ff und Telekopie stimmen; Protest nie elektronisch, auch für Orderpapiere.
2. **§§ 89a–90a:** Datenbanken ab 1. 9. 2013 richtig; die Vorfassung `NOR40097912` hatte Abs 5 schon (nachgelesen). Gleichstellung, Vermerk nach § 90 Abs 2 und der Verweis nur auf § 69b Abs 2 und 3 stimmen.
3. **§§ 91–97, 102 Abs 4:** Kreise: Ausfertigung nur Errichtungsparteien und von ihnen Berechtigte; Abschrift auch Vertreter und Rechtsnachfolger (beide mit eigener Abrede); Dritte nur mit Zustimmung oder Interesse ohne Bedenken; letztwillig zu Lebzeiten nur Verfügende und Machthaber, nach dem Tod erst ab Übernahme; Beurkundungen an jeden mit Interesse; Zeugnis wie beglaubigte Abschrift. § 93 Abs 2 und 3 stimmen, § 95 Abs 1 gegen Abs 3 stimmt (Befunde 1, 2).
   *Einsicht in das Testament zu Lebzeiten:* Der Wortlaut des § 96 nennt nur Ausfertigungen, Beurkundungen, Abschriften; `offen` für Dritte mit Interesse ist vertretbar. Ein klares Nein folgt nicht aus dem Text, liegt aber nach dem Zweck nahe (die Einsicht gäbe, was die Abschrift verweigert, und dagegen spricht ein Bedenken). Rechtsprechung dazu nicht gefunden, Erläuterungen nicht gelesen.
   *Interessenten:* wer selbst Einsicht oder Abschrift begehren könnte, beim Testament zu Lebzeiten also die verfügende Person (und deren Bevollmächtigte), bei Verträgen von Todes wegen alle Verfügenden. „Zustimmung“ ist damit praktisch die eigene.
   *Nach dem Tod:* §§ 151, 152 AußStrG in Antwort und Spannung nennen (sie sind in `AussStrG/Nachlasssicherung` gelesen); § 152 Abs 2 gibt Abschriften durch den Gerichtskommissär, ändert aber den Anspruch gegen den Notar nicht. Siehe Befund 5.
   *Fassungsgrenze:* § 189 Abs 22 bestätigt: § 96 Abs 1 idF BGBl. I Nr. 62/2026 ab 1. 8. 2026. Siehe Befund 20.
4. **§§ 98–103:** § 100 nennt nur § 99; richtig. Auszug und drei Tage/drei Bogen/Beschwerde stimmen. Freies Fristende: Norm vorhanden (Art 5 EuFrÜb; § 903 Satz 3 ABGB für Sonn- und Feiertage), Befund 3.
5. **§§ 104–109:** Kraft Amtes nur bei Anlass, Partei und Zweck. „ohne allen Aufschub“ gilt für den Erlag (Abs 1) und für Rücksendung oder Erlag nach Fristablauf; die 14 Tage nur für die Ausfolgung an eine andere Person, gerechnet ab Übergabe, oder die Frist des Übergebers. Frage 3: Befunde 3 und 19.
6. **§ 109a:** Auftrag, Geringfügigkeit, Eintragung vor der ersten Verfügung, Befreiung nur von der Erweiterung stimmen; Befund 9. `RAO` § 10a ist nicht modelliert; `BTVG/Treuhaender` (§ 12 Abs 3 Z 4) verweist auf § 109a Abs 5, kein Widerspruch. **THR 1999 ist öffentlich** (Seite des Notariats, Fassung DT 18. 10. 2024, im Volltext geladen): Punkt 1.7 definiert die geringfügige Treuhandschaft über einen „vom Delegiertentag … jeweils festgesetzten Mindestbetrag“; **der Betrag steht nicht in der Richtlinie** und wurde nicht gefunden. Eine Fassung vom 23. 4. 2026 wird in der Websuche genannt, die versuchte Adresse gab 404. Die Spannung sollte das so sagen (die Richtlinie ist nicht nur „aus zweiter Hand“ verfügbar). Haftungsrechtsprechung trägt nichts im Modell.
7. **§§ 110–110b:** Zugang, 30. 6./1. 7. 2007 und 31. 12. 1999/1. 1. 2000 beidseitig mit Beispielen (Vernichtung) bzw. richtig, 30 Jahre und zehn Jahre rechnen am Folgetag. Letztwillige Anordnungen sind von der Vernichtung nicht ausdrücklich ausgenommen; das fängt nur die Wertung „besonderer Inhalt“. Schutzfrist 50 Jahre ab Anbietung.
8. **§§ 112–117:** Ausnahmen vollständig (§§ 77, 78, 82 Abs 5, 88 Abs 6, 89a Abs 4/89b Abs 2, Proteste); Befunde 11, 13. § 116 Abs 2 ohne Beginn richtig behandelt. § 117 Beginn und Unterbrechungen stimmen. Reine Echo-Funktionen: Befund 15.
9. **`urkundenkraft100`:** nach dem Entfernen richtig: vor dem 1. 7. 2007 `none` (über § 99), ab dann beide Ausgänge; 30. 6./1. 7. 2007 durch Beispiele mit `ohneSiegel` und `ordentlich` gedeckt.
10. **Rechenprobe** (von Hand, alle wie im Code; fachliche Abweichungen oben): Protokoll mit verlangter, fehlender Identitätsangabe → `false`; Videoverfahren sicher → `besteht`; Fremder mit Interesse, ohne Bedenken, Einsicht → `besteht`; Verlangen Mi 9. 12. 2026, fertig 14. 12. → `offen` (richtig wäre `ja`); Übergabe 28. 11., Ausfolgung 14. 12. → `offen` (richtig `ja`); Rahmen 400 001 über Deckung mit Befreiung → `ausgeschlossen`; Ende 10. 3. 2015 + 10 Jahre: 10. 3. 2025 noch nicht, 11. 3. ja; Vermerkblatt 24. 12. 2016 am 24. 12. 2026 → `besteht`; Urlaub 40 + 30 → 60. Die drei Fragentheoreme stimmen mit den Funktionen überein. Die Antworten sind kurz und in Alltagssprache; Korrekturen: Befunde 3, 17 bis 19.
11. **Nicht modellierte Stellen:** Es tragen: Satzfragmente, § 89 Abs 1 S 1, § 91 Abs 2 S 2, § 98 Abs 3 S 2, § 102 Abs 3, § 104 Abs 2 S 2, § 109 Abs 1 S 1, § 109a Abs 6 und 7, § 112 Abs 3 S 4, Abs 4 S 3, Abs 5, § 113 Z 1–4, 6–9, § 115 S 2, § 116 Abs 2 S 2, § 117 Abs 1. Nicht tragen: §§ 88 Abs 3 S 2/3, 106 Abs 1 S 2 (8); §§ 93 Abs 4 S 3, 95 Abs 3 S 2, 110a Abs 4 (10); § 113 Z 5, § 116 Abs 1 (22); § 112 Abs 3 S 1 und 2 sind Pflichten der Kammer, „ohne Rechenregel“ ist dort vertretbar.
12. **Ergebnisarten:** `offen` statt Nein: Befunde 3 bis 6. Die `nichtGeregelt`-Ausgänge ohne „nur“ sind vertretbar. Tote Parameter: nur `machthaberMitSpezialvollmacht` im Einsichtszweig (1). Echo: 15.
13. **@key:** Befunde 9 und 16; sonst wird gerechnet.

## Rechtsprechung (Einordnungen der Module)

Texte der Rechtssätze im RIS gelesen, soweit nicht anders vermerkt.

| Nummer (Gericht, Geschäftszahl) | Einordnung |
|---|---|
| RS0122781 (OGH 5Ob229/07y) | passt |
| RS0040441 (OGH Ds1/59) | Wiedergabe passt; Folgerung `offen` nicht (6) |
| RS0070830 (OGH 5Ob72/95) | passt |
| RS0130184 (OGH 5Ob96/15a) | passt |
| RS0113604, RS0113605 (OGH 5Ob116/00w) | passt |
| RS0125695 (OGH 5Ob206/09v), RS0130032 (OGH 5Ob62/15a) | passt |
| RS0112023 (OGH 5Ob119/99g) | passt nicht ganz: kein bloßer Einzelfall ohne Bezug, er trägt Datum der Einsicht (§ 89b Abs 2 mit § 89a Abs 3, gerechnet) und Gleichstellung |
| RS0060652 (OGH 5Ob72/95), RS0112024 (OGH 5Ob119/99g), RS0128960 (OGH 5Ob120/13b) | passt |
| RS0045070 (OGH 1Ob282/70) | passt |
| RS0071153 (OGH Ds32/94) | passt |
| RS0028318 (OGH 9ObA43/94), RS0070841 (OGH Ds3/66) | passt |
| RS0038736 (OGH 10Ob514/87), RS0104573 (OGH 4Ob595/95) | passt |
| OLG Wien 11R105/25d | passt (nur die Stellen zu § 109a gelesen) |
| 1Ob876/47, 5Ob116/00w (zum GBG), 6Ob129/05x als „nicht einschlägig“ | nicht geprüft |

**Nachgeholt:** VwGH nach Norm zu §§ 88, 89a, 93, 95, 96, 104, 108, 109a, 110: je 0 Rechtssätze. VfGH ‚Notariatsordnung Treuhand‘: 0. BVwG: Treuhandsuche 3 Treffer (BVwG W107 2002899-1 u. a., nach den Normen Bankaufsicht, nicht geöffnet), Ausfertigung/Testament 1 (BVwG W108 2109090-1, zu § 111, nicht geöffnet). Zusammen 12 Abrufe bei diesen Gerichten, dazu Justiz-Abfragen. **Kein Treffer ändert ein Ergebnis.** Nicht abgefragt blieben die Entscheidungstexte des VwGH und der LVwG.

## Widersprüche zu anderen Modulen

Keine zu §§ 69a, 69b, 77, 88 Abs 6, 89a, Verlassenschaftsmodulen und BTVG. Intern: `einsichtTestament` gegen `testament96` (1); offene Fristenden gegen die zentrale Regel in `Grundlagen/Fristende` (3).

## RIS-Schreibfehler (nur genannt)

§ 82 Abs 2: „undManipulationssicherheit“; § 112 Abs 5: „die in § 113 genannten personenbezogene Daten“.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Bau, kein Gate, keine Mutation; die Befunde sind am Code von Hand nachvollzogen. Bundesarchivgesetz, Art 11 EuFrÜb im Original und die Erläuterungen zu § 96 nicht gelesen. §§ 91 bis 103 und 117: keine Volltextrecherche über die oben genannte hinaus.

## Zahl je Klasse

Klasse 1: 3. Klasse 2: 9. Klasse 3: 4. Klasse 4: 6.

## Erledigung

Alle 22 Befunde wurden am Normtext nachgeprüft; alle tragen und sind behoben.

| Befund | Erledigung |
|---|---|
| 1 | `einsichtTestament`: Der Machthaber mit Spezialvollmacht hat zu Lebzeiten Einsicht (§ 95 Abs 2). |
| 2 | Die Abreden zu Ausfertigungen (§ 93 Abs 1) und zu Abschriften (§ 95 Abs 1) sind getrennte Eingaben (`no_abreden_getrennt`). Die Tabelle Urkundenart × Form × Person steht in zwei Sätzen (zu Lebzeiten, nach der Übernahme). |
| 3 | `dreiTage103` und `fristEnde108` rechnen nach Art 5 EuFrÜb (`Regel.zivilrecht`), Karfreitag offen; bei einer Frist des Übergebers § 903 ABGB samt abweichender Vereinbarung. Grenztests für Samstag, Sonntag, Feiertag, Karfreitag; Antwort zum Geld geändert. |
| 4 | Zugriff der Notariatskammer außerhalb der Aufsicht: `ausgeschlossen`. |
| 5 | Nach dem Tod: Dritte ohne Zustimmung und Interesse ausgeschlossen, Rechtsnachfolger bei Abschriften und Einsicht in den Notariatsakt nach der Übernahme berechtigt; Rechtsnachfolge ist dreiwertige Eingabe; § 152 Abs 2 AußStrG angeschlossen. Ausfertigungen, Protokolle und übergebene Anordnungen bleiben offen. |
| 6 | Zeugenaussage `ausgeschlossen` (RS0040441), vor der Prüfung der Wirkungen. |
| 7 | Die Bestätigung nach § 88 Abs 5 Satz 2 verlangt die Herstellung durch den Notar oder unter seiner Aufsicht auf seiner Anlage. |
| 8 | Unterfertigung durch den Notar und Unterzeichnung nach § 82 Abs 2 (über `NO.Beglaubigungen.unterfertigung82`) bei §§ 88 und 106. |
| 9 | `aenderungBekanntgegeben109a`. |
| 10 | Beschwerde nach § 95 Abs 3, Rekursausschluss nach § 93 Abs 4 und die Verständigung sowie Übergabe nach § 110a Abs 4 werden gerechnet. |
| 11 | Bereithalten für die nächste Revision ist Voraussetzung. |
| 12 | `anbietenLandesarchiv110a` rechnet gemeinsam mit Abs 1; ‚abweichend‘ ändert nur den Empfänger. |
| 13 | `no_register_ausnahmen_stimmen` erfasst auch § 82 Abs 5; der Kommentar ist auf das Verglichene eingeschränkt. |
| 14 | `ortRichtig93` und `erledigungRichtig93` getrennt. |
| 15 | Die reinen Weitergaben sind in gerechnete Regeln aufgenommen (`uebernahmeGehoerig105`, `erlagOrdentlich108`, `folgenDerBewilligung93`, `folgenDerVerfuegungsmacht110a`). |
| 16 | Die drei @key ohne Rechnung sind `@nicht-modelliert`. |
| 17 bis 19 | Die drei Antworten neu: nur Notariatsakt; Kopie, Vollmacht und Verlassenschaftsverfahren beim Testament; Treuhandschaft zuerst beim Geld. |
| 20 | § 189 Abs 22 im Modulkopf und im Bestand unter `stand/`. |
| 21 | ‚Wohnung oder Kanzlei‘ ist Eingabe. |
| 22 | `wertAngabeGehoerig113` (ab 1. 1. 2025); § 116 Abs 1 als Führungspflichten begründet. |

Treuhandrichtlinie: Punkt 1.7 der THR 1999 (Fassungen vom 23. April 2026 und 18. Oktober 2024) gelesen; der Mindestbetrag steht dort nicht.

**Offen:** nach dem Tod der Empfänger von Ausfertigungen sowie von Beurkundungen und Abschriften aus Protokollen und übergebenen Anordnungen; zu Lebzeiten die Einsicht für den übrigen Kreis des § 95 Abs 2 und für Dritte mit Interesse; der Mindestbetrag der geringfügigen Treuhandschaft.

**Mutation** (`tools/mutiere.py -j 1`, die geänderten Module; `Notariatskandidaten` nur in Kommentaren geändert):

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| `Herausgabe` | 307 | 275 | 263 | 12 |
| `Ausfertigung` | 90 | 88 | 85 | 3 |
| `TatsaechlicheVorgaenge` | 123 | 119 | 112 | 7 |
| `Uebernahme` | 103 | 95 | 93 | 2 |
| `Aktenverwahrung` | 149 | 145 | 141 | 4 |
| `NotarTreuhand` | 103 | 101 | 101 | 0 |
| `Geschaeftsregister` | 72 | 71 | 71 | 0 |
| Summe | 947 | 894 | 866 | 28 |

Die 28 Überlebenden: 4 vertauschte Argumente von `Wertung.und` oder `&&` (gleichwertig); 6 Abschrift-Schalter in `herausgabe` bei Protokollen und übergebenen Anordnungen (gleichwertig, weil er ohne Notariatsakt nichts bewirkt); 2 Karfreitag-Werte in `fristEnde108` (gleichwertig); 16 an Testdaten (`niemand`, `personen`, `zeile`, `selbstUnterschrieben`, `ordentlich`, `klein`, `gespeichert2015`), keine Rechtsregel. Kein gültiger Mutant für `urkundenkraft100`.
