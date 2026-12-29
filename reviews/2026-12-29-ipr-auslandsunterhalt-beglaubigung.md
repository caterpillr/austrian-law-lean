# Review: Auslandsunterhalt, Apostille, Konsularbeglaubigung (29. 12. 2026)

Geprüft: `AUG/Verfahren.lean`, `ApostilleG/Ausstellung.lean`, `KonsBeglG/Vermerke.lean`, `Fragen/AuslandBeglaubigung.lean` gegen die Gesetzestexte (Fassung 29. 12. 2026) und die alte Fassung des ApostilleG. Erwartungen wurden vor dem Lesen von Rümpfen und Kommentaren festgehalten. Nicht gebaut (nur gelesen).

## Funde

1. **Klasse 1**, `ApostilleG.Ausstellung.zustaendig` (`.handelsgerichtWien`), `handelsgericht_nicht_praesident`, `frage_handelsgericht_apostille`, Befund 1: § 3 Z 3 „die Präsidenten der mit Zivilrechtssachen befaßten Gerichtshöfe erster Instanz … mit Ausnahme des Handelsgerichtes Wien, hinsichtlich aller Urkunden, die von einem anderen Gericht …“. Der Code schickt Urkunden des HG Wien an den Landeshauptmann. Die Ausnahme steht beim Zuständigen (Präsident des HG), nicht bei den Urkunden. Eine Urkunde des HG Wien stammt von einem „anderen Gericht“ und fällt nicht unter „alle anderen Urkunden“ der Z 4. Richtig: Präsident eines anderen Gerichtshofs, in dessen Sprengel sie ausgestellt ist (nach allgemeinem Gerichtsorganisationswissen, hier nicht geprüft: LGZ Wien); sonst offen.
2. **Klasse 1**, `zustaendig` (`nachStichtag`), `vor_2017_kein_ergebnis`, Befund 2: § 6 Abs 2 regelt nur, dass die §§ 3 und 4 neu „mit 1. Juli 2017 in Kraft“ treten. Der Code knüpft an das Ausstellungsdatum der **Urkunde** an und gibt für ältere Urkunden `none`; der Befund nennt die Anwendung heutigen Rechts auf sie „falsch“. Keine Übergangsregel sagt das: Eine heute beantragte Apostille für eine Urkunde von 2010 richtet sich nach dem geltenden § 3. Der Stichtag kann nur die Ausstellung der Apostille meinen.
3. **Klasse 1**, `weitereBeglaubigungNoetig` und das Beispiel „Ohne Apostille bleibt die Beglaubigung nötig“: § 5 sagt nur „Die mit der Unterzeichnungsbestätigung (Apostille) versehenen Urkunden bedürfen keiner weiteren Beglaubigung.“ Für `false` sagt der Code „nötig“; dazu schweigt das Gesetz (andere Verträge, Urkunden außerhalb des Übereinkommens). Richtig: `none`.
4. **Klasse 1**, `KonsBeglG.Vermerke.Vermerkfall`/`vermerkNichtAusgeschlossen` (`.vidimierung`): § 4 Abs 1 Z 1 „die Abschrift (Kopie) einer in Österreich errichteten Urkunde mit dem ihnen vorgelegten Original übereinstimmt“. Weder „in Österreich errichtet“ noch das vorgelegte Original ist Eingabe oder Annahme: Die Kopie einer ausländischen Urkunde gilt als nicht ausgeschlossen.
5. **Klasse 1**, ebenda (`.elektronischeKopie`): § 4 Abs 2 „einer von der Vertretungsbehörde angefertigten elektronischen Kopie“. Die Eingabe fehlt; eine selbst angefertigte Kopie liefert `true`.
6. **Klasse 1**, `Zweifel.missbrauchsverdacht`, `beglaubigungVerweigern`, Frage 6: § 3 Abs 4 „Bestehen begründete Zweifel an …, oder besteht der Verdacht der Verletzung oder Umgehung von Rechtsvorschriften oder einer sonstigen missbräuchlichen Verwendung“. „begründet“ steht nur bei den Zweifeln. Der Code verlangt einen begründeten Verdacht; ein bestehender, aber (noch) nicht begründeter Verdacht ergibt `nichtAusDiesemGrund` oder `offen` statt `muss`.
7. **Klasse 1**, `AUG.Verfahren.Verfahrenshilfe`/`ohneEinkommenspruefungGeboten`: § 10 Abs 2 gilt für den „Antragsteller nach § 6 Abs. 1“. Das Feld fehlt (der Doc-Kommentar des Feldmodells nennt es nicht). Eine 20-jährige verpflichtete Person mit Änderungsantrag nach § 6 Abs 2 bekommt `true`. Unter „Nicht modelliert“ steht es nicht.
8. **Klasse 1**, `frage_vidimierung_ausland`: Die Antwort sagt, für die Verwendung in Frankreich sei die Vidimierung nicht möglich. Eine österreichische Botschaft in Frankreich hat Frankreich im Amtsbereich; dann steht § 4 Abs 1 Z 1 nicht entgegen. Die Annahme „nicht für den Amtsbereich bestimmt“ widerspricht der Frage („in Frankreich vorlegen“; bei Wohnsitz Wien bleibt offen, welche Botschaft). Zudem bestätigt die Behörde die Übereinstimmung, nicht, „dass die Kopie zur Verwendung im eigenen Amtsbereich dient“.
9. **Klasse 1**, `frage_einbehalt_300_von_1000`, `einbehaltZulaessig`: § 9 steht unter „Behandlung von Anträgen aus dem Ausland“. Die Frage („Ein Rechtsanwalt hat für mich …“) nennt weder Antrag aus dem Ausland noch den nach Abs 2 oder 3 beigegebenen Anwalt. Wer im Inland einen eigenen Anwalt hat, erhält ein „Nein“, zu dem die Norm schweigt. Annahme in Frage und Doc-Kommentar nennen.
10. **Klasse 2**, `ohneEinkommenspruefungGeboten`/`grenze_21_jahre`: § 10 Abs 1 gewährt in Gegenseitigkeitsverfahren „ohne Rücksicht auf die Voraussetzungen des § 63 Abs. 1 ZPO“ ohne Altersgrenze. Der Name klingt allgemein; `false` für 21-Jährige heißt nur „nicht nach Abs 2“.
11. **Klasse 2**, `verfahrensweg`/`uebereinkommen_vorrang`: § 4 Abs 1 Z 1 „oder“ Z 2 ordnet keinen Vorrang an. Die Behauptung, der Vorzug verändere den Ausgang nicht, trifft nicht zu: § 8 Abs 2, § 10 Abs 1 und § 13 Abs 3 hängen am Gegenseitigkeitsverfahren, das bei `.uebereinkommen` verschwindet. Besser beide Wege getrennt ausgeben; der Satzname behauptet eine Regel, die es nicht gibt.
12. **Klasse 2**, `Urkunde.gerichtsurkundeImSprengel`: Die Bedingung bei Kammern „insoweit diese Kammern dabei in Vollziehung behördlicher Aufgaben des Bundes tätig werden“ fehlt im Doc-Kommentar und als Eingabe.
13. **Klasse 2**, `vermerkNichtAusgeschlossen`: § 4 Abs 3 „§ 3 Abs. 2 und Abs. 4 sinngemäß anzuwenden“. Trotz begründeter Zweifel oder Verdachts kommt `true` (nur als „Nicht modelliert“ genannt; das Prüfblatt führt Abs 3 als modelliert).
14. **Klasse 2**, `zustaendig`: § 1 beschränkt das Gesetz auf Urkunden des Art 1 des Übereinkommens. Weder Eingabe noch im Doc-Kommentar genannte Annahme.
15. **Klasse 3**, alle drei Modulköpfe, „Rechtsprechung“: Die behaupteten Titelabfragen über Justiz, Vwgh, Vfgh, Lvwg stehen nicht im Prüfblatt (Abschnitt 3). AUG: nur Justiz. ApostilleG: keine Titelabfrage; „Apostille“ Justiz 24 Treffer, 14 ungelesen. KonsBeglG: nur Vwgh, Justiz nicht abgefragt. „Keine“ so weit nicht belegt.
16. **Klasse 3**, `ApostilleG`-Kopf „unterscheidet sich in drei Punkten“: Es sind mehr. Lit e nannte kein Verwaltungsgericht („vom Verfassungsgerichtshof oder vom Verwaltungsgerichtshof“), lit d lautete „von einem Bundesministerium“ statt „von einem Bundesminister“.
17. **Klasse 3**, `KonsBeglG`-Kopf zu § 3 Abs 4: „der inhaltlichen Richtigkeit einer Urkunde“ lässt „ausländischen öffentlichen oder einer privaten“ weg (das Feld `inhaltlichRichtig` hat es richtig).
18. **Klasse 3**, `ApostilleG` „Nicht modelliert“, Urkunden „außerhalb des Sprengels“ als ‚Bundesaufgabe im Land‘: Z 3 beschreibt, welcher Präsident zuständig ist (der des Sprengels der Ausstellung), keine Restgruppe für Z 4.
19. **Klasse 3**, `frage_verfahrenshilfe_20_jaehrig`: Der Satz setzt auch „nicht offenbar mutwillig“ und eine Eltern-Kind-Beziehung voraus; die Antwort nennt beides nicht.
20. **Klasse 4**, `einbehalt_hoechstens_viertel`: „bleibt unter einem Viertel“, bewiesen ist `≤`. `AUG`-Befunde: „aus einem fehlenden Angabe“.

## Prüfung der Fragen
- F1 (20 Jahre): ich Ja (mit den Voraussetzungen aus Fund 19), Modell Ja: gleich.
- F2 (300 von 1 000): ich Nein bei Antrag aus dem Ausland, Modell Nein ohne diese Annahme: gleich mit Vorbehalt (Fund 9).
- F3 (Notar Graz): ich Nein (Präsident), Modell Nein: gleich.
- F4 (HG Wien): ich Nein für die HG-Präsidentin, zuständig ein anderer Gerichtshofpräsident; Modell Nein, Landeshauptmann: **verschieden** (Fund 1).
- F5 (Botschaft): ich bedingt (österreichische Vertretungsbehörde, österreichische Urkunde, Verwendung im Amtsbereich); Modell Nein: **verschieden** (Fund 8).
- F6 (Missbrauchsverdacht): ich Ja, Modell Ja: gleich (Zusatz „begründet“ siehe Fund 6).

## Grenzfälle
- AUG § 19: erwartet Ersuchen eingelangt 31. 7. 2014 alt, 1. 8. 2014 neu; Modell nur `Bool`, passt.
- ApostilleG § 6 Abs 2: erwartet nach Ausstellung der Apostille 30. 6. / 1. 7. 2017; Modell nach Datum der Urkunde: **abweichend** (Fund 2).
- KonsBeglG § 10: 31. 12. 2012 / 1. 1. 2013 am Vermerk; passt.
- § 9 Abs 2: 2 500 / 2 501 und 250 / 251 Cent, gleich. § 10 Abs 2: 20 ja / 21 nein, gleich. § 15 Abs 2: 90 / 91 Tage, gleich. § 8 Abs 1: Frist läuft offen, ungenützt verstrichen zurückgenommen, gleich.

## Prüfblatt
- „ApostilleG § 1 ohne Wirkung im Modell … als Eingabe vorausgesetzt“: **falsch**. § 1 entscheidet, ob § 3 überhaupt gilt, und eine solche Eingabe gibt es nicht (Fund 14).
- „AUG § 5 ohne Wirkung: Weg, kein Ergebnis“: richtig (Übermittlungsweg ohne genannte Rechtsfolge).
- „KonsBeglG § 1 ohne Wirkung“: vertretbar (Gegenstand des Gesetzes; die Funktionen setzen Konsularbehörden voraus).
- Abschnitt 4, Zeilen zu `zustaendig` („Urkunde am 30. 6. 2017“): falsch angeknüpft (Fund 2).
- Wiederholte Abfrage (`--suchworte "Apostille" --gericht Vwgh --entscheidungstexte`): **7 Treffer**, 7 gezeigt, keiner nennt das Apostillegesetz in den Normen; deckt sich mit dem Prüfblatt.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1, 2, 3, 4, 5, 6, 8, 12, 13, 14, 16, 17, 18 | ApostilleG und KonsBeglG sind aus dem Paket genommen (Entwürfe außerhalb des Branches); das Paket enthält nur das Auslandsunterhaltsgesetz. |
| 7 | Feld `antragstellerNach6Abs1` eingeführt; `ohneEinkommenspruefungNachAbs2` (umbenannt) verlangt es; Beispiele gesetzt. |
| 9 | Doc-Kommentar von `einbehaltZulaessig` nennt den nach § 9 Abs 2 beigegebenen Rechtsanwalt im Verfahren über einen Antrag aus dem Ausland; die Frage nennt das ebenso. |
| 10 | Name gegen „allgemein“ ersetzt (`…NachAbs2`); der Doc-Kommentar nennt Abs 1 als nicht modelliert. |
| 11 | `verfahrensweg` gibt `beide`, wenn Übereinkommen und Gegenseitigkeit zugleich gelten; der Satz `uebereinkommen_immer_weg` behauptet keinen Vorrang mehr. |
| 15 | Abschnitt „Rechtsprechung“ nennt nur die tatsächlich abgefragten Stellen (Justiz); Vwgh, Vfgh, Lvwg nicht abgefragt. |
| 19 | Frage nennt Eltern-Kind-Beziehung und „nicht offenbar mutwillig oder aussichtslos“; die Antwort nennt die Annahmen. |
| 20 | „ein Viertel“ statt „unter einem Viertel“ (der Satz beweist `≤`); „aus einer fehlenden Angabe“. |
| 19 (Prüfblatt) | Zeile `§ 1 ApostilleG` betrifft den Entwurf, nicht das Paket. |
