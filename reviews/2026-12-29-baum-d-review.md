# Review Entscheidungsbäume Thema D „Ende der Arbeit“ (29. 12. 2026)

Unabhängiges Review von `baum-d` (Stand 928bd044f) gegen `origin/main`: sechs Bäume, 20 Bilder. Geändert wurde nur diese Datei. Nichts gebaut, kein Lean-Lauf.
Normtexte (RIS, Fassung 29. 12. 2026), Entscheidungen und PNGs liegen unter `~/scratch/austrian-law-lean-btcat/baum/review-d/`.

**Zahlen:** K1: 14, K2: 12, K3: 11. **Vor dem PR sollten alle K1 behoben sein.**

K1 = falsche Aussage oder falscher Schluss, K2 = zu weit oder ungedeckt, K3 = kleiner. „Belegt“ heißt: am Normtext oder an einer Entscheidung geprüft. Vermutungen sind als solche markiert. Zeilen: Lean-Datei unter `AustrianLawLean/`.

## K1: falsche Aussage oder falscher Schluss

### K1-1 Betriebsratsgrenze „ab 18 Jahren“ statt ab 16 (belegt)
`anfechtung-weg` „fuenf“, `ArbVG/DiagrammAnfechtung.lean:152`: „mindestens fünf Leute ab 18 Jahren?“
§ 40 Abs 1 ArbVG: „mindestens fünf stimmberechtigte (§ 49 Abs. 1) Arbeitnehmer“. § 49 Abs 1: stimmberechtigt ist, „der das 16. Lebensjahr vollendet hat“.
**Fall:** Vier Erwachsene und ein 17-jähriger Lehrling. Antwort „sicher nein“ → „Unter fünf Leuten gilt diese Anfechtung nicht“. Die zwei Wochen verstreichen.
**Vorschlag:** „ab 16 Jahren“.

### K1-2 „Spätestens 3 Wochen ab Zugang“ kann nach dem Fristende liegen (belegt)
`anfechtung-br` „w-ja“, `ArbVG/DiagrammAnfechtung.lean:170`.
§ 105 Abs 4 ArbVG: Der Betriebsrat ficht „binnen einer Woche nach Verständigung vom Ausspruch der Kündigung“ an; danach der Arbeitnehmer „innerhalb von zwei Wochen nach Ablauf der für den Betriebsrat geltenden Frist“. Die Frist hängt also an der Verständigung, nicht am Zugang.
**Fall:** Brief am Montag aufgegeben, Betriebsrat am selben Tag verständigt, Zugang am Mittwoch. Die eigene Frist endet 21 Tage nach Montag, also 19 Tage nach Zugang. Wer am 21. Tag klagt, ist zu spät.
`widerspruch_sicherer_tag` nimmt nur Verständigungen am oder nach dem Zugang.
**Vorschlag:** „Tut er nichts, klagen Sie selbst sofort, sicher binnen 2 Wochen ab Zugang.“ Oder: „Fragen Sie den Betriebsrat, wann er verständigt wurde; ab dann höchstens 3 Wochen.“

### K1-3 Probezeit fehlt im Mutterschutz-Bild (belegt am Wortlaut; Rechtsprechung nicht gelesen)
`kschutz-mutter`, `MSchG/DiagrammKuendigungsschutz.lean:101–121`.
§ 10 MSchG erfasst die Kündigung, § 12 die Entlassung. Die Lösung in der Probezeit ist keines von beiden. Das Bild fragt nicht danach.
**Fall:** Schwanger, im ersten Monat „aufgelöst“. Kasten: „Die Kündigung ist unwirksam.“ Die Frau versäumt die 14 Tage nach GlBG.
**Vorschlag:** Vorne fragen: „Probezeit, noch im ersten Monat?“ → „Dieser Schutz hilft nicht. Wegen Schwangerschaft bleibt die Auflösung verboten: Klage binnen 14 Tagen.“

### K1-4 Freie Dienstnehmerin: nicht unwirksam, sondern Anfechtung in 2 Wochen (belegt)
`kschutz-mutter`, „m-unw“ (`:119`), „m-meld“ (`:120`).
§ 10 Abs 8 MSchG: Die Kündigung einer freien Dienstnehmerin wegen Schwangerschaft „kann bei Gericht binnen zwei Wochen nach Ausspruch der Kündigung angefochten werden“.
**Fall:** Freie Dienstnehmerin, schwanger. Sie liest „unwirksam“, widerspricht nur und verliert das Anfechtungsrecht.
**Vorschlag:** Eigene Frage mit Kasten: „Nur anfechtbar: Klage binnen 2 Wochen ab Ausspruch.“

### K1-5 Fehlgeburt: „unwirksam, auch wenn er nichts wusste“ zu weit (belegt)
`kschutz-mutter` „fg“ → „m-fg“, `:107`, `:116`: „Geht es um eine Fehlgeburt?“
§ 10 Abs 1a MSchG gilt für die Kündigung „bis zum Ablauf von vier Wochen nach einer erfolgten Fehlgeburt“. Eine Kündigung **während** der Schwangerschaft richtet sich nach Abs 1 und 2 (Meldung binnen fünf Arbeitstagen).
**Fall:** Kündigung in der Schwangerschaft, Arbeitgeber weiß nichts, zwei Wochen später Fehlgeburt. „Ja“ → „unwirksam“. Das trifft so nicht zu; die Frau versäumt die Anfechtung.
**Vorschlag:** „Kam die Kündigung erst **nach** der Fehlgeburt (höchstens vier Wochen danach)?“

### K1-6 „Endete … vor mehr als vier Wochen?“ und „Kind schon mehr als 4 Jahre“ messen ab heute (belegt)
`kschutz-karenz` „vier“, „tlange“, „klange“, `:158–161`.
§ 15 Abs 4 und § 15n Abs 1 MSchG: Geschützt ist die Kündigung, die bis vier Wochen nach dem Ende ausgesprochen wird. Entscheidend ist der Zugang der Kündigung.
**Fall:** Karenz endete vor sechs Wochen, die Kündigung kam zwei Wochen nach dem Ende und liegt ungelesen oder unbeachtet da. „Ja, sicher“ → „Dieser Karenzschutz ist vorbei“. Die Kündigung war unwirksam.
**Vorschlag:** „Kam die Kündigung erst mehr als vier Wochen nach dem Ende?“ Ebenso: „War das Kind bei Zugang der Kündigung schon …“ Auch „betroffen“ (`:101`) auf den Zugang beziehen.

### K1-7 Heer/Zivildienst: „seit Kurzem zurück“ → „unwirksam“ (belegt)
`kschutz-dienst` „dienst“ → „d-ja“, `:194`, `:204`.
§ 13 Abs 1 APSG: Der Schutz endet meist „einen Monat nach Beendigung“ (bei Diensten unter zwei Monaten nach der halben Dauer).
**Fall:** Sechs Wochen nach dem Zivildienst gekündigt. „Seit Kurzem zurück“ → „Nur mit Zustimmung des Gerichts, sonst unwirksam“. Der Mann ficht nicht an; die zwei Wochen nach § 105 ArbVG verstreichen.
**Vorschlag:** „… oder Ende höchstens einen Monat her (bei unter zwei Monaten Dienst: halbe Dienstdauer)?“

### K1-8 Ersatzmitglied und Wahlwerber: Schutz nur unter Bedingungen (belegt)
`kschutz-dienst` „br“ → „d-br“, `:195`, `:206`.
§ 120 Abs 4 ArbVG: Ersatzmitglieder nur, wenn sie verhinderte Mitglieder „durch mindestens zwei Wochen ununterbrochen vertreten haben“, bis drei Monate danach und bei Verständigung des Betriebsinhabers. Wahlwerber nur für einen begrenzten Zeitraum um die Wahl.
**Fall:** Ersatzmitglied, das nie vertreten hat, oder Kandidat einer lang vergangenen Wahl. „ja oder weiß nicht“ → „unwirksam“. Die 2-Wochen-Anfechtung wird versäumt. Die Klammer „(Wahlwerber kürzer)“ reicht nicht.
**Vorschlag:** Kasten ergänzen: „Ersatzmitglieder nur nach mindestens zwei Wochen Vertretung. Im Zweifel zusätzlich binnen 2 Wochen anfechten.“

### K1-9 „Noch keine Zustimmung nötig“ ohne Konzernwechsel (belegt)
`kschutz-behindert` „fest“ → „b-warte“, `:242`, `:252`.
§ 8 Abs 6 lit b BEinstG: Die Ausnahme in den ersten vier Jahren gilt nicht, wenn die Feststellung in diesem Zeitraum erfolgt „oder es erfolgt ein Arbeitsplatzwechsel innerhalb eines Konzerns“.
**Fall:** Zehn Jahre im Konzern, vor einem Jahr zur Tochterfirma gewechselt, Begünstigung schon vorher. Kasten: „Noch keine Zustimmung nötig“. Tatsächlich ist die Kündigung ohne Zustimmung unwirksam.
**Vorschlag:** Frage ergänzen: „… oder sind Sie innerhalb eines Konzerns hierher gewechselt?“ Modell und Seite ebenso prüfen.

### K1-10 Befristung läuft aus: Weg zu 6 Monaten statt 14 Tagen (belegt)
`diskr-gleich` „beend“ und `diskr-behinderung` „b-beend“, `GlBG/DiagrammDiskriminierung.lean:77`, `:102`: „Gekündigt, entlassen oder in der Probezeit aufgelöst?“
§ 15 Abs 1a und § 29 Abs 1a GlBG sowie § 7k Abs 2 Z 2 BEinstG: Auch beim Ende durch Zeitablauf ist die Feststellung binnen 14 Tagen einzuklagen.
**Fall:** Befristeter Vertrag wird wegen Schwangerschaft oder Behinderung nicht verlängert. „Nein“ → „Nicht eingestellt oder nicht befördert?“ → „6 Monate“. Die 14 Tage sind weg.
**Vorschlag:** „… oder Befristung nicht verlängert?“ in die erste Frage.

### K1-11 „Tätigwerden der Gleichbehandlungsanwaltschaft hält die Fristen an“ (belegt)
`site/diskriminierung-diagramm.md:22`.
§ 15 Abs 2 GlBG: Gehemmt wird durch den Antrag bei der Kommission oder ihr amtswegiges Tätigwerden. § 29 Abs 2 zusätzlich durch ein „Verlangen eines Organs der Gleichbehandlungsanwaltschaft auf Prüfung“. Eine Beratung hemmt nichts. Für das BEinstG gibt es diese Hemmung nicht.
**Fall:** Wer sich bei der Anwaltschaft beraten lässt, glaubt die 14 Tage angehalten und klagt zu spät.
**Vorschlag:** „Nur ein förmlicher Antrag auf Prüfung bei der Gleichbehandlungskommission hält die Fristen an. Eine Beratung bei der Anwaltschaft hält nichts an. Bei Behinderung gilt stattdessen die Schlichtung. Nach der Zustellung des Ergebnisses läuft die Frist weiter, teils nur kurz (§ 15 Abs 3).“

### K1-12 „Höchstens noch geringfügig“ → „Anspruch da“ (belegt)
`alg-anspruch` „beendet“, `AlVG/DiagrammArbeitslosengeld.lean:82`.
§ 12 Abs 1 Z 3 AlVG verlangt, dass keine Erwerbstätigkeit ausgeübt wird; geringfügig zählt nur in den Fällen des Abs 2. Abs 2a ist aufgehoben.
**Fall:** Neben dem Hauptjob seit drei Monaten ein geringfügiger Job, der weiterläuft. Bild 1 führt bis „Anspruch da“. Er ist nicht arbeitslos. Bild 3 sagt das Gegenteil.
**Vorschlag:** „Ist Ihre Beschäftigung zu Ende? Ein geringfügiger Job, der weiterläuft, ist nur in Ausnahmen erlaubt (Bild 3).“

### K1-13 Zuverdienst nach 365 Tagen: „aufnehmen“ fehlt (belegt)
`alg-zuverdienst` „z3“, „z2“, `:154–155`.
§ 12 Abs 2 Z 2 und 3 AlVG: „nach einer Bezugsdauer … von 365 Tagen … **aufnehmen**“.
**Fall:** Der geringfügige Job läuft seit Beginn des Bezugs (erst drei Monate vorher begonnen). Nach einem Jahr sagt das Bild „Erlaubt, ohne zeitliche Grenze“ (50+). Folge: Verlust und Rückforderung.
**Vorschlag:** „Und beginnen Sie den Job erst danach?“ Das Modell `nachBezug` hat diese Bedingung im geprüften Ausschnitt auch nicht.

### K1-14 Beschwerdevorentscheidung: falsche Frist (belegt)
`sperre-bescheid`, `AlVG/DiagrammSperre.lean:150–159`.
§ 15 Abs 1 VwGVG: Vorlageantrag „binnen zwei Wochen nach Zustellung der Beschwerdevorentscheidung“. § 56 Abs 2 AlVG: Das AMS hat dafür zehn Wochen.
**Fall:** Die Beschwerdevorentscheidung heißt für Laien „Bescheid“. „Ja“ → „Beschwerde binnen 4 Wochen“. Der Vorlageantrag wird versäumt, die Sperre ist rechtskräftig.
**Vorschlag:** Erste Frage: „Ist es schon die Antwort auf Ihre Beschwerde (Beschwerdevorentscheidung)?“ → „Vorlageantrag binnen 2 Wochen ab Zustellung.“

## K2: zu weit oder ungedeckt

1. **`anfechtung-br` „w-nein“** (`ArbVG/DiagrammAnfechtung.lean:171`, belegt): „Heute noch verlangen“ ist ein Endkasten ohne Folgefrist und ohne den Fall, dass es schon zu spät ist. Vorschlag: „Danach hat der Betriebsrat 1 Woche ab seiner Verständigung, dann Sie 2 Wochen. Ist das schon lange her: sofort zur AK.“
2. **`kschutz-dienst` „sterbe“** (`MSchG/…:196`, „d-kein“ `:203`, belegt): § 15a AVRAG nennt „§ 14a Abs. 1 § 14b oder 14e“. Die Reha-Begleitung (§ 14e) fehlt → „Keiner dieser Gründe“. Vorschlag: „… oder Begleitung Ihres Kindes zur Reha“. Die Modultabelle nennt „Familienhospizkarenz“ statt aller Maßnahmen.
3. **`anfechtung-weg` „leit“/„w-leit“** (`:148`, `:163`, belegt): § 36 Abs 2 Z 3 ArbVG verlangt „maßgebender Einfluß auf die Führung des Betriebes“. „(Vorstand, Geschäftsführung, Leitung)“ lädt Abteilungsleiter zum „ja“ ein, die dann die 2 Wochen aufgeben. Vorschlag: „Stellen Sie selbst Leute ein und entscheiden über den Betrieb (nicht nur eine Abteilung)?“; Kasten: „Im Zweifel trotzdem binnen 2 Wochen klagen.“
4. **„Begründung verlangen“ ohne „schriftlich“** (`a-avr` `:243`; `k-motiv` `MSchG/…:169`; Fristen-Zeile AVRAG; belegt): § 15 Abs 1 AVRAG und § 15n Abs 2 MSchG verlangen „ein schriftliches Verlangen“. Wer mündlich verlangt, verliert das Recht nach fünf Kalendertagen.
5. **`kschutz-mutter` „m-meld“** (`:120`, belegt): Der Kasten wird auch mit „weiß nicht“ zur Fünf-Tage-Frage erreicht und sagt trotzdem „Dann ist die Kündigung unwirksam“. Vorschlag: „Dann ist sie unwirksam, wenn die fünf Arbeitstage noch nicht vorbei sind. Sonst: Meldung sofort nachholen, zur AK.“
6. **`kschutz-dienst` „d-meld“** (`:205`, belegt): „Offen“ ohne die laufende Anfechtungsfrist. Ergänzen: „Zusätzlich binnen 2 Wochen ab Zugang anfechten.“
7. **`kschutz-behindert` „besch“** (`:236`, belegt): § 14 Abs 1 BEinstG nennt als Nachweis auch Entscheidungen der Unfallversicherung und Amtsbescheinigungen (mindestens 50 vH). Wer keinen „Bescheid als begünstigte Person“ hat, ist trotzdem begünstigt und gibt den Schutz auf.
8. **`kfrist-ag` „f-probe“** (`AngG/DiagrammKuendigungsfrist.lean:123`, belegt): „Verbotene Gründe bleiben verboten“ ohne Frist. Ergänzen: „Klage binnen 14 Tagen.“
9. **`alg-anspruch` „a-ruht“** (`AlVG/DiagrammArbeitslosengeld.lean:93`, Seite `:32`, belegt): „Anspruch da“ erscheint auch nach lauter „weiß nicht“. „Solange sie laufen, ruht das Geld“ verschweigt den Vorschuss nach § 16 Abs 2 AlVG bei strittiger oder unbezahlter Kündigungsentschädigung. Vorschlag: „Das AMS entscheidet über den Anspruch.“ und Vorschuss nennen.
10. **`alg-zuverdienst` „z3“** (`:154`, belegt): Der Behindertenpass (§ 40 BBG) fehlt; er steht in § 12 Abs 2 Z 3. Betroffene lesen „nur 26 Wochen“.
11. **`sperre-bescheid` „b-spaet“** (`AlVG/DiagrammSperre.lean:157`, belegt): Offen ohne die laufende Frist. § 33 Abs 3 VwGVG: Wiedereinsetzung „binnen zwei Wochen nach dem Wegfall des Hindernisses“. In den Kasten schreiben.
12. **„Was bewiesen ist“ verspricht mehr als die Sätze** (belegt): `mutter_wie_modell`, `karenz_wie_modell`, `dienst_wie_modell`, `behindert_wie_modell` (`MSchG/…:267–318`) sind reine Modellsätze und werten keinen Baum aus; die Seite sagt „Die Sätze zum Baum vergleichen einzelne Wege mit den Modellen“. Gleiches Muster: `zwei_wochen_wie_modell`, `kurz_wie_modell`, `sozialwidrig_wie_modell`, `andere_wie_modell` (Anfechtung), `zuverdienst_wie_modell` und `mindesttag_2026` (Seite: „Die Grenzen zum Zuverdienst … stimmen mit dem Modell überein“; die Kästen werden nicht verglichen). Nur `*_antworten` werten den Baum aus, ohne Modell. Vorschlag: Sätze über `auswerten` formulieren oder die Seiten auf „Die Modelle sagen …“ zurücknehmen. Darum fiel z. B. K1-12 und K1-13 nicht auf.

## K3: kleiner

1. `kfrist-zukurz` „z-verf“ (`AngG/…:184`): „§ 34“ im Kasten; Kästen sollen ohne Paragrafen sein.
2. `anfechtung-grund` „motiv“ (`ArbVG/…:200`): Aufzählung unvollständig (etwa Sicherheitsvertrauensperson). „zum Beispiel“ ergänzen.
3. `anfechtung-andere` „a-avr“: Klammer ohne § 11b (Aus-, Fort- und Weiterbildung); „Teilzeit“ zu breit (nur die Maßnahmen der §§ 11b bis 14d).
4. `kschutz-behindert`: Ein nach der Kündigung gestellter Antrag kann nach § 14 Abs 2 BEinstG zum Monatsersten zurückwirken (nur erwähnenswert, Vermutung zur Wirkung).
5. `kfrist-jahre`: Nur der unterste Kasten warnt bei unsicheren Dienstjahren; die höheren Stufen sind sonst als sicher dargestellt.
6. `diskr-gleich` „belaest“ (`GlBG/…:80`): Weltanschauung fehlt.
7. `diskr` „g-bel“, „b-bel“, „b-bew“: Beginn der Frist fehlt („ab Ablehnung“, „ab der Belästigung“).
8. `alg-anspruch` „verf“: Altersgrenze des Kindes für die 16 Stunden fehlt (bis 10, § 7 Abs 7 AlVG); „a-jetzt“ nennt Wochenende, aber keinen Feiertag.
9. `sperre-weigerung` „zumut“: Für „keine Bewerbungen nachgewiesen“ passt die Frage nach Stelle oder Auftrag nicht gut; ein „sicher nein“ führt zu „keine Sperre“ (Vermutung zum Leseverhalten).
10. `kschutz-mutter`: Befristete Verträge (§ 10a MSchG, Ablaufhemmung) kommen weder im Bild noch als Hinweis vor.
11. Fristen-Seite BEinstG: „Die Kündigung kann nicht mehr angefochten werden“ gilt nur nach dem BEinstG; andere Wege so nicht ausschließen.

## Antworten auf die Zweifel

1. **Einvernehmlich auf Wunsch des Arbeitgebers:** „Offen“ ist richtig (**Ja**). VwGH 2000/19/0136 stellt auf den freien Willen zur Beendigung ab. VwGH 2012/10/0218 betrifft die Wiener Mindestsicherung und trägt für das AlVG nur am Rand; Ra 2023/08/0158 betrifft nur die Selbstlösung in der Probezeit.
2. **Alter Saison-Kollektivvertrag nicht im Modell:** Kasten „mindestens eine Woche“ deckt sich mit § 1503 Abs 30 ABGB (**Ja**). Ob Kollektivverträge auch für die Kündigung durch den Arbeitnehmer abweichen dürfen, sagt Bild 3 nicht.
3. **§ 34 AngG bei später fälligen Teilen:** Kasten „Offen“ ist richtig (**Ja**), RS0028739 bestätigt.
4. **Randtage Karenz/Teilzeit, Wahlwerber:** Reicht **nicht**, siehe K1-6 und K1-8.
5. **Sittenwidrige Kündigung im Kleinbetrieb:** **Offen**, nicht recherchiert.
6. **Rahmenfristerstreckung nur als Hinweis:** **Ja**, ausreichend.
7. **Hemmung nur im Seitentext:** **Ja**, das genügt; der Satz selbst ist aber falsch (K1-11).
8. **Zahlen in den Kästen ohne Beweis:** **Ja**, sie sind nicht bewiesen; siehe K2-12.

## Geprüft und in Ordnung

- § 105 Abs 4 und § 107 ArbVG zwei Wochen; Zustimmung sperrt nur die Sozialwidrigkeit; sechs Monate; RS0133000 und 8 ObA 48/19w (ganz gelesen), RS0115701, RS0102517 tragen ihre Stellen.
- Über Module zitierte Rechtssätze abgefragt: RS0111397, RS0134935, RS0029680, RS0028739, RS0028233, RS0107828.
- § 20 AngG und § 1159 ABGB: Fristen und Termine; freie Dienstnehmer 4/6 Wochen samt § 1503 Abs 29.
- AlVG § 14 (52/104, unter 25 26/52, 28/52), § 18, § 11 (vier Wochen ab Ende), § 10 (6/8 Wochen), § 47 (3 Monate); 43,61 € rechnet wie das Modell.
- § 7k BEinstG und § 15 GlBG: Dauern 14 Tage, 6 Monate, 1 Jahr, 3 Jahre. § 19 Abs 1 BEinstG sechs Wochen. Modellaussagen zu §§ 15, 15a AVRAG passen zur Norm.
- Bilder: alle 20 laut SVG höchstens 791 pt breit; alle 20 als PNG angesehen und lesbar. Keine behauptete Schriftform gefunden, die die Norm nicht kennt („am besten schriftlich“ ist als Rat formuliert).
- Unter `Pruefungen/` ändert der Diff nichts.

## Nicht geprüft

- Kein Bau, keine Mutation, kein Gate.
- 551,10 € nicht selbst am ASVG nachgeprüft; 45,05 € für 2027 nicht geprüft.
- Sechs-Monats-Kündigungsfrist bei Befristungen über fünf Jahre (§ 1158 ABGB) nicht geprüft.
- Kollektivvertragliche Verfallfristen neben der dreijährigen Verjährung (`diskr` „g-drei“): nur Vermutung, nicht geprüft.
- `site/build.py`, `suche.json`, `stand/` und das Rendern der fertigen Seiten samt Links nicht geprüft.
