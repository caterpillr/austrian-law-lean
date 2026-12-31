# Review: Heizung, Register und Lärm (Burgenland, Oberösterreich)

Geprüft: `BgldHKG/{Laerm,Registrierung,Pruefberechtigte,Pruefbedingungen}.lean`, `OoeLuftEG/{Register,Gasanlagen,Datenbank}.lean`,
`Fragen/HeizungRegisterLaerm.lean`, dazu das Prüfblatt des Pakets. Maßstab: Gesamtfassungen vom 29. 12. 2026 und die
abgerufenen früheren Fassungen; kein neuer RIS- oder Netzzugriff. `lake build AustrianLawLean.Fragen.HeizungRegisterLaerm`
läuft durch. Die Gegenbeispiele sind von Hand aus den Definitionen gerechnet. Keine Rechtsauskunft.

Klassen: 1 falsches Ergebnis, 2 irreführende Aussage, 3 Lücke, 4 Prosa.

## Klasse 1: falsche Ergebnisse

**1. Höchststrafe: § 47 Abs 3 Z 4 Oö. ist falsch beschrieben und nicht gerechnet.**
`Register.hoechststrafeCent`, `Datenbank.hoechststrafeCent`. Z 4: „eine Verwaltungsübertretung nach Abs. 2 begeht, die im
Zusammenhang mit einer Feuerungsanlage oder einer sonstigen Gasanlage mit einer Brennstoffwärmeleistung von mindestens
1 MW steht“ (bis 10.000 Euro). Der Vermerk in `Register` sagt dagegen: ‚Erschwerte Fälle anderer Übertretungen hängen an
einer Gefährdung, die nicht abgebildet ist.‘ Eine Gefährdung kommt in Z 4 nicht vor.
Eingabe: erstmals verspätete Registrierung einer 2-MW-Anlage, `Register.hoechststrafeCent ⟨2027,1,4⟩ false = some 300000`.
Jede Pflicht nach § 18a trifft Anlagen ab 1 MW, also greift Z 4 nach dem Wortlaut immer. Ebenso ergibt eine verspätete
Datenbankeintragung zu einem 2-MW-Kessel `some 300000`.
Vorschlag: Leistung (bzw. ‚Zusammenhang mit einer Anlage ab 1 MW‘) als Eingabe; bei der Datenbank dann 1.000.000. Beim
Register die Spannung zu Abs 3 Z 1 (Wiederholungsfall, der neben Z 4 keinen eigenen Anwendungsbereich hätte) benennen und
den Erstfall als `none`/offen oder mit 10.000 Euro und Gegenlesart führen. Den Vermerk berichtigen; Kandidat für
`## Spannungen` bzw. eine Fehlerseite.

**2. § 8 Bgld. gilt nur bis 400 kW.** `Pruefbedingungen.erfasst`, `teillastNoetig`, `teillastPunktZulaessig`.
§ 2 Abs 2: „Der 2. Abschnitt dieses Gesetzes gilt nur für Feuerungsanlagen im Sinne des § 3 Z 20 mit einer Nennleistung
bis 400 kW.“ § 8 steht im 2. Abschnitt (er beginnt mit § 7).
Eingabe: `teillastNoetig ⟨2027,1,15⟩ ⟨true,true,false,.sonstige,false,false,false,500000⟩ = some true`; richtig: `none`.
Vorschlag: `erfasst` um `a.nennW ≤ 400000` ergänzen, Grenzsätze 400.000/400.001 W; Geltungsbereich der Fassung vor dem
29. 9. 2021 ebenso prüfen.

**3. Änderungen bestehender Anlagen vor dem 29. 9. 2022.** `Registrierung.aenderungRechtzeitig`.
Die alte Fassung (`LBG40020934`) verpflichtet die Betreiberin „einer neuen mittelgroßen Feuerungsanlage“, „diese sowie
jede geplante Änderung der Anlage“ zu registrieren. Bestehende Anlagen nennt sie bei Änderungen nicht. Das Modell wendet
die Frist über `|| bestehend inbetriebnahme` auch auf sie an; der Doc-Kommentar (‚davor galt die Frist für jede Änderung‘)
ist falsch.
Eingabe: `aenderungRechtzeitig false ⟨2015,1,1⟩ ⟨2022,1,3⟩ ⟨2022,3,1⟩ = some .nein`; richtig: `none`.
Vorschlag: vor `neuFassungAb` nur `!bestehend inbetriebnahme`, ab dann nur `bestehend inbetriebnahme`; Docstring ändern.

**4. § 45 Abs 5 fehlt bei Änderungen.** `Registrierung.aenderungRechtzeitig` hat kein `bundRegistriert`. Abs 5: „Eine
Registrierung nach Abs. 1 ist nicht erforderlich, wenn die Anlage bereits aufgrund einer bundesrechtlichen Verpflichtung
registriert worden ist.“ Abs 1 enthält auch Satz 2.
Eingabe: bundesrechtlich registrierte Anlage von 2015, Änderung 1. 3. 2023, Eintrag 30. 3. 2023: `some .nein`.
Vorschlag: Parameter wie bei `neueRechtzeitig` (Ergebnis `.ja` oder eigener Ausgang ‚nicht erforderlich‘).

**5. Registrierung ohne Leistungsgrenze.** `neueRechtzeitig`, `aenderungRechtzeitig`, `bestehendeRechtzeitig` prüfen
`mittelgross` nicht (die ersten beiden haben gar keine Leistung als Eingabe).
Eingabe: `bestehendeRechtzeitig false 500 ⟨2029,6,1⟩ = some .nein`, obwohl eine 500-kW-Anlage nicht registrierungspflichtig
ist; ebenso ab 50 MW.
Vorschlag: `kw` als Eingabe aller drei Funktionen, außerhalb von § 3 Z 35 `none`.

**6. § 35a Abs 4 Satz 3 und § 32 Abs 6 (Heizsaison) fehlen.** `Laerm.benuetzungsverbot`.
§ 35a Abs 4: „§ 32 Abs. 6 gilt sinngemäß.“ § 32 Abs 6 Satz 2: „Ein Benützungsverbot ist hingegen - abgesehen von Fällen
von Gefahr in Verzug - solange nicht auszusprechen, als die Heizsaison andauert.“
Eingabe: Wärmepumpe zur Raumheizung, Frist im Jänner versäumt, keine Gefahr in Verzug:
`benuetzungsverbot true false false .nein = .ja`. Nach der sinngemäßen Geltung kommt ‚nein, solange die Heizsaison
dauert‘ in Betracht; wie sich das zu „unverzüglich“ in Abs 5 verhält, sagt das Gesetz nicht.
Vorschlag: Eingaben `heizsaison`, `gefahrInVerzug`; in der Heizsaison ohne Gefahr mindestens `.offen`. Prüfblatt: § 32 ist
nicht ‚ohne Wirkung‘.

**7. Frage zum Messgerät: ‚vor 14 Monaten‘ ist nicht immer offen.** `Fragen/HeizungRegisterLaerm.lean`, sechste Frage.
Die Antwort hängt vom Kalendermonat ab. Liegt die Prüfung im Jänner 2028, war die Kalibrierung im November 2026; das Jahr
2027 ist ausgelassen: `kalibrierungAktuell ⟨2026,11,1⟩ ⟨2028,1,1⟩ = .nein`.
Vorschlag: konkrete Daten in die Frage (kalibriert im März 2027, Prüfung im Mai 2028).

## Klasse 2: irreführende Aussagen

**8. Teillast-Frage und Modul stellen § 8 als Prüfung der Heizung zu Hause dar.** § 8 regelt die Prüfbedingungen im
Abschnitt ‚Inverkehrbringen von Feuerungsanlagen bis 400 kW‘. Die fünfte Frage (‚Sie haben im Burgenland eine … Holzfeuerung
mit 7 kW. Muss bei der Prüfung auch die Teillast nachgewiesen werden?‘) liest sich als wiederkehrende Überprüfung
(§§ 25 ff), die § 8 nicht regelt. Vorschlag: ‚Prüfung des Gerätetyps vor dem Inverkehrbringen‘ in Frage und Modulkopf.

**9. `Registrierung.bestehende_fristen`.** Docstring: ‚ist jede Anlage bis 5 MW rechtzeitig, auch die kleinste‘. Bewiesen sind
nur die Werte 5000 und 5001 am 31. 12. 2028; ‚die kleinste‘ (etwa 1 kW) ist gar nicht registrierungspflichtig.
Vorschlag: ‚5000 kW ja, 5001 kW nein‘ oder ein Allsatz mit `1000 ≤ kw ≤ 5000`.

**10. § 52 Abs 11 als modelliert ausgewiesen.** Überschrift von `Register`, Zeile `-- Modultabelle` und Prüfblatt nennen
‚Abs 11 und 12‘; zu Abs 11 gibt es keine Definition. Vorschlag: nur Abs 12 nennen, Abs 11 unter ‚Nicht modelliert‘.

**11. ‚Geltungsbeginn‘ verspricht `none`, wo nichts geprüft wird.** `Pruefberechtigte` (‚die Funktionen zu § 37 mit Stichtag‘:
nur `grundkenntnisseRechtzeitig` hat eine Sperre, `kalibrierungAktuell` rechnet auch 2015), `Laerm` (`benuetzungsverbot`,
`abzusehen` ohne Stichtag, Kopf sagt ‚die Funktionen … `none` bzw. `offen`‘), `Pruefbedingungen` (`noxGrenzwert`,
`pruefgas`), `Datenbank` (`ausgenommen`). Eingabe: `noxGrenzwert 80 150 = some 8060` ohne jeden Tag.
Vorschlag: die Funktionen mit Stichtag einzeln nennen.

## Klasse 3: Lücken

**12. § 52 Abs 12 Satz 2 fehlt.** „Darüber hinaus hat die Betreiberin bzw. der Betreiber einer solchen Anlage bis zu den
genannten Zeitpunkten die Eintragung in das Register nach § 18a Abs. 1 vorzunehmen.“ `altanlageWeiterbetrieb` trägt
`@key …/abs12` für den ganzen Absatz; die Registrierungsfrist steht auch nicht unter ‚Nicht modelliert‘. Wer für eine
Altanlage mit 2 MW `vorInbetriebnahme` (Inbetriebnahme 2010, Eintrag 2027) benützt, erhält `.nein`.
Vorschlag: eigene Funktion für die Registrierungsfrist der Altanlage (Stichtag wie `altanlageStichtag`).

**13. § 42 Abs 2: Gleichstellung fehlt.** Der Nachweis gilt nur „für nach Abs. 1 gleichgestellte Personen“.
Eingabe: nicht gleichgestellte Person, `erfahrungGenuegt 12 false true true true = true`. Vorschlag: Eingabe
`gleichgestellt`.

**14. Gasflaschen: Kapazität statt Inhalt.** § 38 Abs 2 Z 2 nennt „Lager- oder Speicherkapazität oder einer bloßen
Lagerung“. `Gasanlagen.Mengen` spricht nur von ‚Lagermengen‘, die zweite Oö.-Frage nur von ‚zwei Flaschen mit zusammen
22 kg‘. Eingabe: zwei 33-kg-Flaschen, teilweise gefüllt, Inhalt 22 kg: Kapazität über 35 kg, die Antwort ‚Nein‘ ist falsch.
Vorschlag: Docstring und Frage auf ‚Fassungsvermögen und Inhalt zusammen höchstens 22 kg‘.

**15. Lärm: Überschreitung nur in ganzen Prozent.** `Laerm.Befund.ueberschreitungProzent : Option Nat`. 10,4 % lässt sich
nur als 10 eingeben und ergibt `abzusehen = .ja`; „um nicht mehr als 10%“ ist aber überschritten. Vorschlag: Zehntel- oder
Hundertstelprozent.

**16. Kleinigkeiten an Eingaben.** `Register.kombinationLeistung`: `koennen` ist eine Wertung (‚nach technischen und
wirtschaftlichen Faktoren‘) und steht als `Bool`; im Burgenland ist dieselbe Frage eine `Wertung`.
`Gasanlagen.anzeigepflichtig`: die Voraussetzung ‚für gasförmige Brennstoffe‘ steht im Docstring, ist aber keine Eingabe.

## Klasse 4: Prosa

**17.** Vierte Oö.-Frage: Sie spielt im Februar 2029 und rät ‚Bringen Sie die Anzeige vor diesem Tag ein‘ (31. 12. 2028,
schon vorbei; ‚vor‘ schlösse außerdem den Tag selbst aus). Vorschlag: ‚Die Anzeige hätte bis 31. 12. 2028 eingebracht
werden müssen.‘

**18.** Vermerke in `Register` erklären § 47 Abs 2 Z 28 und 32 als von ‚diesen Modulen‘ nicht abgebildet; `Datenbank`
rechnet beide (Z 32 mit `@key`).

**19.** Prüfblatt: Bgld. § 23 steht unter ‚Inverkehrbringen‘, regelt aber Errichtung, Einbau und Meldung an die
Überwachungsstelle; Oö. § 18 steht unter ‚Verordnungsermächtigung bzw. Behörde‘, enthält aber Sicherheits- und
Umweltschutzbestimmungen.

## Stichprobe ‚ohne Wirkung‘

* **Bgld. § 32:** nicht bestätigt. Über § 35a Abs 3 (§ 32 Abs 5) und Abs 4 (§ 32 Abs 6) wirkt er auf `Laerm` (Fund 6).
* **Bgld. § 23:** im Ergebnis bestätigt (Meldung nach Abs 2 an die Überwachungsstelle ist eine eigene Pflicht neben § 45),
  Begründung falsch (Fund 19).
* **Bgld. § 54:** bestätigt; Abs 1 bis 4 und 8 ändern keine der modellierten Antworten.
* Nebenbei: Oö. § 47 ist ‚teils modelliert‘; die Auslassung von Abs 3 Z 4 ändert Ergebnisse (Fund 1).

## Grenztage

Alle Zeilen der Tabelle im Prüfblatt stimmen mit den Definitionen und Kalendertagen überein (1. 7. 2020, 29. 3. 2023,
2./3. 1. 2024, 4. 1. 2030, 4. 2. und 4. 5. 2027, Kalibrierung 2028/2029, 4. 2. 2027, 1. 2. 2027, 4. 1. 2033 und 2032,
31. 12. 2028 bis 3. 1. 2029). Die Zeile zur Änderung ab 1. 3. 2023 gilt für bestehende Anlagen; für Änderungen vor dem
29. 9. 2022 siehe Fund 3.

## Erledigung

Die Funde wurden am Gesetzestext nachgeprüft (Stichproben, keine eigene zweite Durchsicht der Korrekturen).

1. `Register.hoechststrafeCent` gibt beim ersten Mal `none`, im Wiederholungsfall 10.000 Euro; Wortlautfrage unter
   `## Spannungen`. `Datenbank.hoechststrafeCent` hat die Eingabe `anlageAb1MW`.
2. `Pruefbedingungen.erfasst` verlangt höchstens 400 kW (§ 2 Abs 2).
3. und 4. `Registrierung.aenderungRechtzeitig` unterscheidet die Fassungen nach neuen und bestehenden Anlagen und hat
   `bundRegistriert`. 5. Die Fristfunktionen prüfen die Leistung.
6. `Laerm.benuetzungsverbot` hat `heizsaison` und `gefahrInVerzug`; in der Heizsaison ohne Gefahr `offen`.
7., 8., 17. Die Fragen sind umgeschrieben. 9. Docstring berichtigt.
10. § 52 Abs 11 steht unter ‚Nicht modelliert‘. 11. Die Funktionen ohne Stichtag sind genannt.
12. Neu: `altanlageRegistrierungRechtzeitig`. 13. Eingabe `gleichgestellt`. 14. Kapazität oder Lagerung.
15. Überschreitung in Hundertstelprozent. 16. `koennen` als Wertung, `gasfoermig` als Eingabe.
18. und 19. Vermerke und Prüfblatt berichtigt; § 32 wirkt auf `Laerm`.
