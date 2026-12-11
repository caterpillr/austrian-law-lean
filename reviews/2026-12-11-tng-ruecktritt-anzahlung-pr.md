# Semantisches Review vom 11. Dezember 2026: TNG 2011 (Rücktrittsfrist, Anzahlungsverbot, Ratenzahlung, Kündigung und Strafen), Fragen und Fall

Reviewer: ein anderes KI-Modell als der Autor des Pakets, GPT-5.5. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Abschnitte 2 und 3 (Prüfachsen 1 und 2, Meldekriterien, Berichtsformat).

**RIS nicht abgefragt.** Das RIS war für diesen Lauf gesperrt. Verwendet wurden nur die gespeicherten Texte: der zwischengespeicherte RIS-Text des TNG 2011 (Volltext TNG 2011 §§ 1–21, Stand 11. 12. 2026), die zwischengespeicherten Rechtssätze und Abfrageergebnisse.  EUR-Lex und parlament.gv.at wurden nicht aufgerufen; die Richtlinie 2008/122/EG und die Materialien zu BGBl. I Nr. 8/2011 sind deshalb nicht geprüft.

## Gegenstand

Die fünf neuen Dateien des Pakets:

* `AustrianLawLean/TNG/Begriffe.lean` (305 Zeilen)
* `AustrianLawLean/TNG/Ruecktritt.lean` (590 Zeilen)
* `AustrianLawLean/TNG/Zahlung.lean` (334 Zeilen)
* `AustrianLawLean/Fragen/Teilzeitnutzung.lean` (62 Zeilen)
* `AustrianLawLean/Faelle/Timesharing.lean` (101 Zeilen)

Der Gegenstand ist ausschließlich das Paket. Außerhalb davon ist nichts geändert, und es wurde nichts committet.

## Werkzeuge und Prüfungen

* **Gate, Kernel:** `lake build AustrianLawLean.Faelle.Timesharing AustrianLawLean.Fragen.Teilzeitnutzung --wfail` mit `BEGRENZT_MAX=4G` läuft erfolgreich durch (22 Jobs). Kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug`, `set_option` in den fünf Dateien (Textsuche).
* **Zitate gegen der zwischengespeicherte RIS-Text des TNG 2011 und die gespeicherten Rechtssätze:** Alle Passagen in „…“ wurden maschinell gegen die gespeicherten Texte geprüft (Teilsequenzen, `[…]` als Trenner). Die 10 nicht gefundenen Stellen sind keine Fehlzitate: Suchnorm „TNG 2011 §12“ (Begriffe.lean Z. 42), Schreibvarianten oder Flexionen („Mehr als ein Jahr“, „Binnen 14 Tagen“, „begrenzter Zeitraum“ statt „begrenzten Zeitraum“, „tatsächlichen“ statt „tatsächlich“), Abschnittsbezeichnungen und der fiktive Begriff „Reservierungsgebühr“. Alle Zitate der Rechtssätze RS0110645, RS0110644, RS0107389, RS0115410 und RS0110868 stehen wortgleich in den gespeicherten Texten.
* **Kalender und Fristbeispiele:** Mit der Bibliothek ausgewertet (`#eval`) und unabhängig von Hand nachgerechnet: 10. 7. 2027 Samstag; 24. 7. 2027 Samstag; 25. und 26. 7. 2027 Sonntag und Montag; 27. 7. 2027 Dienstag; 15. 9. 2027 Mittwoch; 10. 10. 2027 Sonntag; 24. 10. 2027 Sonntag; 1. 12. 2027 Mittwoch; 3. 8. 2027 Dienstag; 24. 7. 2028 Montag; Ostersonntag 2027 = 28. 3. 2027, Karfreitag 26. 3., Ostermontag 29. 3. Alle Beispielwerte in den Docstrings und Fragen stimmen.
* **Ungleichungen und Grenzen:** Alle Ungleichungen geprüft, mit Richtung und Zahlenbeispiel (Liste unter „Geprüft ohne Fund“).
* **Ergebnistypen:** Jede Entscheidungsfunktion (`fassung`, `imAnwendungsbereich`, `wichtigerGrund`, `bindungUebermaessig`, `beginnNach`, `fristende`, `stand`, `rechtzeitig`, `erstreckungAngeordnet`, `annahme`, `rueckforderbarNach12`, `ratenplanPasst`, `jahresrate`, `kuendigungRechtzeitig`, `kuendigungsrechtNachTNG`, `aufforderungRechtzeitig`, `rateForderbar`) auf alle Ausgänge in Beispielen geprüft.
* **Zusätzliche Auswertungen** (in einer Testdatei, danach gelöscht): Schaltjahrfall (Finding 8), Verschiebung um einen Tag bei verspäteter Information (Finding 6).

Nicht ausgeführt: `verify/check_links.sh`, `verify/check_sources.sh`, `verify/Axioms.lean`.

## Gesamturteil

Das Paket ist sorgfältig gebaut. Die Ungleichungen laufen in die richtige Richtung, es gibt keine Nat-Subtraktion und keine Rundung, die einen Betrag verfälscht. Die Ergebnistypen sind ehrlich: „nicht geregelt“ oder „offen“ ergeben `none`, `offen` oder `Stand.offen`, nie „erlaubt“ oder „abgelaufen“. Die Lesarten zur Fristberechnung sind weitgehend gekennzeichnet. Die Fragen und der Fall stimmen mit dem Modell überein.

Die Funde betreffen überwiegend Formulierungen, die über das Bewiesene oder über den Wortlaut hinausgehen (ungekennzeichnete Lesarten, Negativaussagen zur Rechtsprechung ohne Beleg, Befunde, die ein Theorem nur teilweise abdeckt). Es gibt keinen verdrehten Satz und keinen Widerspruch zwischen Gesetzestext und Lean-Definition.

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 7, Klasse 4: 9.** Ein Hinweis außerhalb der Zählung steht am Ende.

## Geprüft ohne Fund

* **Anwendungsbereich (`Begriffe.lean`):** `dauerUeberEinJahr` rechnet „mehr als ein Jahr“ mit `plusJahre`: Beginn 1. 1. 2027, letzter Tag 31. 12. 2027 ist genau ein Jahr (nicht erfasst), 1. 1. 2028 ein Jahr und ein Tag (erfasst). Verlängerung zählt mit (`verlaengerung_zaehlt`). `fassung`: 22. 2. 2011 TNG 1997, 23. 2. 2011 TNG 2011, für Nutzungsvergünstigung 22. 2. `none` (`fassung_grenze`).
* **Vereinsbindung (RS0110644):** `bindungUebermaessig` 120 Monate `nein`, 121 `offen`, 180 `offen`, 181 `ja`; Monotonie korrekt in beide Richtungen (`vereinsbindung_monoton`).
* **Wichtiger Grund (RS0110645):** `wichtigerGrund` ist die Verknüpfung „übertragbar → und sonst (nicht zumutbar)“. Alle drei Ausgänge und der Fall „übertragbar ohne Verkaufsmöglichkeit“ sind bewiesen; `ja` ist bei offener Verkaufsmöglichkeit ausgeschlossen (`wichtiger_grund_hoechstens_offen`).
* **Fristrechnung (`Ruecktritt.lean`):** `beginnNach` = `max b (min e grenze)` entspricht § 9 Abs 1 und 2 für alle drei Fälle (`beginnNach_faelle`). Die Fristenden `ohne_maengel_14_tage`, `info_nachgeholt`, `formblatt_nachgeholt_oder_nie`, `nie_nachgeholt_hoechstgrenze` sind richtig. Monotonie: `getrennt` nie früher bei späterem Erhalt; `kumulativ` nur solange schon ein Informationsmangel bestand (`spaeteres_nachholen_nie_frueher`).
* **Verschiebung am freien Tag:** `moeglichFrei` (Samstag und Sonntag über `wtNr`, Feiertage über `ARG.Feiertage.feiertage`, Karfreitag als `osterTag - 2`) stimmt. `stand` gibt für Tage zwischen Ende und spätestem Ende `offen` aus, nicht `abgelaufen`. Die Liste der Feiertage ist vollständig (13 Einträge nach § 7 Abs 2 ARG).
* **Anzahlung (§ 12):** `ruecktritt_oder_zahlung` ist eine korrekte Fallunterscheidung über `stand`. `annahme`, `rechtzeitig` und `stand` hängen am selben Fristende, wie § 12 Abs 1 es verlangt. Grenze 24./25./26./27. Juli 2027 korrekt.
* **Rückforderung und Zins:** `rueckzahlungszinssatzBp` = Basiszinssatz + 600 Basispunkte, Beispiele −0,50 % → 5,50 %, 2,00 % → 8,00 %, 1,50 % → 7,50 %.
* **Ratenplan (§ 15):** `gleiche_raten_gdw_teilbar` gilt auch für `n = 0`. `tausend_euro_drei_jahre`: 100 000 Cent durch 3 ist nicht ganz, durch 4 ist 25 000 Cent.
* **Aufforderung und Kündigung (§§ 15 Abs 2, 16):** `aufforderungRechtzeitig erhalt faellig` ist `erhalt + 14 ≤ faellig` (Tag 86 ok, Tag 87 nicht). `kuendigungRechtzeitig`: `2 ≤ bezahlteRaten` und `erklaerung ≤ erhalt + 14` (Grenzen beidseitig getestet).
* **Strafrahmen (§ 18):** 5 · 1 450 = 7 250 < 7 260 < 6 · 1 450 = 8 700 (`strafrahmen_vergleich`); Beträge stimmen mit dem Wortlaut überein.
* **Beispiele und Nicht-Leerheit:** Alle Ausgänge der Entscheidungsfunktionen kommen in Beispielen vor. Grenzen beidseitig: § 2 Abs 1 Z 1 (Jahresvertrag), § 8 Abs 1 (24. und 25. 7.), § 9 Abs 1 (24. 10. und 26. 10.), § 9 Abs 2 (24. 7. 2028 und 25. 7. 2028), § 15 Abs 2 (86/87), § 16 (100/101), RS0110644 (120/121, 180/181).
* **Fragen und Fall:** Alle Fragen beginnen mit Ja oder Nein und sind durch Theoreme gedeckt. Der Fall ist konsistent: Anwendbarkeit, Fristende 15. 9. 2027 und 24. 7. 2028, Tauschbörse mit Teilzeitfrist, Kredit ohne Zinsen, Anzahlung gesperrt. Keine privaten Namen im Paket.
* **Rechtssätze:** Die Zuordnung „Rechtssatz / Quelle / Anwendung“ ist in den Dateiköpfen durchweg getroffen. RS0107389 wird als Quelle, nicht als Rechtsprechungssatz geführt; RS0110645 und RS0110644 gelten für Verträge vor 2011 und sind als Anwendung markiert.

## Die Funde

### Klasse 3: Überzogene Behauptungen und nicht mitbewiesene Teile

**1. Negativaussagen zur Rechtsprechung ohne Beleg** (`Ruecktritt.lean` Z. 82–84 `## Rechtsprechung`; `Zahlung.lean` Z. 54–56 `## Rechtsprechung`; `Begriffe.lean` Z. 41–44 Kopf)

* *Problem:* „Zu §§ 8 bis 14 TNG 2011 keine Entscheidung im RIS“ und „Keine Entscheidung zu §§ 12, 15, 16 und 18 TNG 2011 im RIS“ sind Negativbefunde, die nicht durch gespeicherte Abfragen gedeckt sind. Gespeichert sind nur Normabfragen zu §§ 8, 10 und 11 (Justiz) und zu TNG §8 , VwGH zu § 18 sowie Suchworte. Für §§ 9 und 12 nennt der Kopf eine Nachfrage („im Review nachgefragt“), es gibt dazu aber keine gespeicherte Antwort. §§ 13 und 14 und §§ 15 und 16 wurden als Norm nie abgefragt; das Suchwort „Nutzungsvergünstigungsvertrag“ (0 Treffer) deckt §§ 15 und 16 nur teilweise. „Nicht gefunden“ darf nicht als „gibt es nicht“ erscheinen.
* *Evidenz:* Die zwischengespeicherten Abfrageergebnisse enthalten keine Normabfrage zu § 9, § 12, § 13, § 14, § 15 und § 16.
* *Vorschlag:* Die Aussage auf das Abgefragte einschränken, etwa: „Abgefragt: §§ 8, 10, 11 (Justiz); §§ 9, 12–16 nicht gespeichert.“ Die fehlenden Abfragen nach Wiederöffnung des RIS nachholen und speichern, dann den Satz neu fassen.

**2. Aussage über den Anwendungsbereich des TNG 1997, nicht im gespeicherten Text** (`Begriffe.lean` Z. 75–77 Befund „Zwei Gesetze nach dem Abschlusstag“; Z. 135–137 Docstring `fassung`; `Zahlung.lean` Z. 78–80 Befund `kuendigungsrecht_novelle`, Z. 303–305 Docstring desselben Satzes)

* *Problem:* Der Docstring von `fassung` sagt „davor das TNG 1997 nur für Teilzeitnutzungsverträge“. Der Befund und der Zahlungs-Befund sagen, ein Nutzungsvergünstigungsvertrag vor dem 23. 2. 2011 „fällt unter keines der beiden Gesetze“. Gespeichert ist nur § 19 Abs 2: Das TNG 1997 tritt außer Kraft und bleibt „weiterhin auf Teilzeitnutzungsverträge anzuwenden“. Der Anwendungsbereich des TNG 1997 selbst steht nicht im gespeicherten Text (das sagt `Nicht modelliert`, Z. 97, richtig). Aus § 19 folgt nur, dass § 19 für solche Verträge kein Gesetz anordnet.
* *Evidenz:* der zwischengespeicherte RIS-Text des TNG 2011, § 19 Abs 2; das Modell gibt `none` für diesen Fall, und die Befunde gehen darüber hinaus.
* *Vorschlag:* „§ 19 ordnet für diesen Vertrag keines der beiden Gesetze an; ob das TNG 1997 ihn erfasste, ist nicht geprüft (Wortlaut des TNG 1997 nicht gespeichert).“ Im Docstring von `fassung` dasselbe. Im Zahlungs-Befund „fällt unter keines der beiden Gesetze“ durch „§ 19 ordnet keines an“ ersetzen.

**3. `offen_nur_bei_beiden_maengeln` beweist weniger als der Kopf und der Befund sagen** (`Ruecktritt.lean` Z. 77–80 Kopf; Z. 104–105 Befund; Z. 393–415 Theorem)

* *Problem:* Der Kopf sagt: Die Lesarten gehen nur auseinander, wenn beide Mängel vorliegen **und** das Formblatt erst nach den drei Monaten kommt. Der Befund sagt: „nur dann kein festes Fristende, wenn Informationen und Formblatt beide fehlten“. Das Theorem beweist nur „`infoMangel l = true ∧ formMangel l = true`“. Die Zusatzbedingung „nach den drei Monaten“ wird nicht bewiesen; sie gilt aber tatsächlich (Gegenprobe unten).
* *Gegenprobe:* Informationen fehlen, Formblatt am 20. 9. 2027 (beide Mängel, Formblatt innerhalb der drei Monate): `fristende` = `am` (24. 10. 2027), kein `offen`. Der Kopf ist also richtig, aber das Theorem zeigt es nicht.
* *Vorschlag:* Das Theorem um die Zusatzbedingung ergänzen (Formblatt-Erhalt nach `grenzeInfo`, also `grenzeInfo < beginnNach … formblatt`), oder den Kopf und den Befund auf das Bewiesene kürzen; „beide fehlten“ durch „beide Mängel“ ersetzen, damit nicht das Fehlen gemeint ist.

**4. Unbegründete Bedingung „Wer nicht zurücktritt“** (`Zahlung.lean` Z. 76–77 Befund `kuendigung_ab_zweiter_rate`)

* *Problem:* „Wer nicht zurücktritt, kann frühestens nach der zweiten Rate kündigen.“ Der Satz hat eine Bedingung, die weder im Wortlaut des § 16 steht noch im Modell vorkommt (`kuendigungRechtzeitig` hat keinen Rücktritt-Parameter). Er legt nahe, Rücktritt und Kündigung seien Alternativen. Der Theorem-Docstring (Z. 273) ist korrekt: „Nach einer Rate keine Kündigung, nach zwei Raten schon.“
* *Vorschlag:* Den Zusatz „Wer nicht zurücktritt,“ streichen.

**5. Zuordnung des Kündigungsrechts zum Nutzungsvergünstigungsvertrag nicht als Lesart markiert** (`Zahlung.lean` Z. 296–301 `kuendigungsrechtNachTNG` und dessen Docstring; Z. 78–80 Befund; Z. 303–305 Theorem-Docstring; `Begriffe.lean` Z. 55–56 Rechtsprechung)

* *Problem:* Die Aussage „das TNG 2011 gibt ein Kündigungsrecht nur beim Nutzungsvergünstigungsvertrag“ folgt aus der Abschnittsüberschrift „5. Abschnitt Besondere Bestimmungen für Nutzungsvergünstigungsverträge“ (der zwischengespeicherte RIS-Text des TNG 2011, § 15/§ 16). § 16 selbst nennt keine Vertragsart. Das ist eine Lesart und muss als solche gekennzeichnet sein (AGENTS 3.2, CONTRIBUTING: Lesarten kennzeichnen).
* *Vorschlag:* Im Docstring und im Befund: „Lesart: § 16 steht im 5. Abschnitt (Nutzungsvergünstigungsverträge); der Wortlaut nennt keine Vertragsart.“

**6. Verspätete Information als Mangel nach § 9 Abs 1 ist eine Lesart, nicht markiert** (`Ruecktritt.lean` Z. 169–171 Feld `info`; Z. 179–183 `infoMangel`; Kopf Z. 56–80 „Rechnung der Fristen (Lesarten)“)

* *Problem:* `infoMangel` setzt jede Übergabe nach dem Fristbeginn gleich einem Mangel nach § 9 Abs 1. Der Wortlaut von § 9 Abs 1 sagt „nicht oder nicht vollständig … zur Verfügung gestellt“; die Rechtzeitigkeit folgt aus § 5 Abs 1 („Rechtzeitig bevor …“). Die Zuordnung ist vertretbar, hat aber Folgen und steht nicht in der Lesarten-Liste des Kopfs.
* *Gegenbeispiel (#eval):* Wie `sofort`, aber Informationen am 11. 7. 2027 statt am 10. 7. 2027: Fristende 25. 7. 2027 (Tageszahl 10067), `sofort` 24. 7. 2027 (10066). Die Verschiebung um einen Tag ist eine Folge der Lesart.
* *Vorschlag:* In die Lesarten-Liste im Kopf aufnehmen und das Beispiel als Verschiebung um einen Tag ausweisen.

**7. Rechtsprechungssatz-Label für eine Anwendung** (`Begriffe.lean` Z. 277–281 Docstring und Theorem `vereinsbindung_grenzen`; Befund Z. 86–88 nennt es richtig „Anwendung“)

* *Problem:* Das Theorem trägt den Docstring „Rechtsprechungssatz (RS0110644), Grenzen beidseitig“ und behauptet „120 Monate: nicht übermäßig; 121 Monate: offen; 180 Monate: offen; 181 Monate: übermäßig“. Der Rechtssatz sagt nur, die zulässige Bindungsfrist betrage „je nach den konkreten Bestimmungen des jeweiligen Vertrags - zehn bis fünfzehn Jahre“. Die Grenzen sind die Lesart des Modells, nicht der Wortlaut.
* *Vorschlag:* Den Docstring als „Anwendung von RS0110644 (Lesart: Grenzen bei 10 und 15 Jahren)“ kennzeichnen.

### Klasse 4: Kleinere Unschärfen

**8. Schaltjahr bei „mehr als ein Jahr“ ungetestet** (`Begriffe.lean` Z. 177–178 `dauerUeberEinJahr`; Befund Z. 78–81)

* *Problem:* Die Lesart rechnet mit `plusJahre` (Klemmregel). Beginn 29. 2. 2028, letzter Tag 28. 2. 2029 ergibt `true` („mehr als ein Jahr“), obwohl das Datum für den Jahrestag des Beginns gilt und der Befund „genau ein Jahr“ anders lesen lässt.
* *Evidenz (#eval):* `dauerUeberEinJahr ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = true`.
* *Vorschlag:* Im Docstring ausweisen, dass der Jahrestag mit Klemmregel gilt, und ein Schaltjahr-Beispiel (und ein Fall mit 1. 3. 2029) als Satz aufnehmen.

**9. Überschrift zu weit gefasst** (`Begriffe.lean` Z. 82 Befund „Veräußerbar heißt nicht auflösbar“)

* *Problem:* Die Überschrift sagt, veräußerbar heiße nicht auflösbar. RS0110645 verlangt übertragbares Recht **und** eine zumutbare Möglichkeit zur Veräußerung zu marktgerechten Bedingungen (Befund Z. 83–85 sagt das richtig).
* *Vorschlag:* Überschrift „Übertragbar und zumutbar verkäuflich heißt: kein wichtiger Grund“.

**10. Randfälle und Intervall-Aussagen nicht vollständig bewiesen**

* (a) `Zahlung.lean` Z. 152–153 (`anzahlung_lange_gesperrt`): „Treffen beide Mängel zusammen, ist die Annahme dazwischen offen.“ Bewiesen ist nur der Tag 1. 12. 2027 (Z. 157–158). Der Bereich zwischen 25. 10. 2027 und 15. 3. 2028 ist nicht geprüft. Vorschlag: Randtage (25. 10. 2027, 15. 3. 2028, 16. 3. 2028) als Sätze ergänzen oder das Wort „dazwischen“ streichen.
* (b) `Begriffe.lean` Z. 146–150 (`fassung_grenze`) und Befund Z. 77: „Für die anderen drei Vertragsarten vor dem 23. Februar 2011 ordnet § 19 keines der beiden Gesetze an (`none`)“. Bewiesen ist nur der Nutzungsvergünstigungsvertrag. Vorschlag: Tausch- und Vermittlungsvertrag (22. 2. 2011) in den Satz aufnehmen.
* (c) `Begriffe.lean` Z. 80–81 (Befund „Für jeden Vertrag gilt: Ein späterer letzter Tag führt nie aus dem Gesetz heraus“): `spaeteres_ende_bleibt_erfasst` setzt `imAnwendungsbereich v = true` voraus. Vorschlag: „Für jeden Vertrag im Anwendungsbereich“.
* (d) `Zahlung.lean` Z. 281–288 (`kuendigung_vor_faelligkeit`, Befund Z. 72–75): „Er kann kündigen, bevor er zahlen muss“ und „für alle Tage“. Der Satz quantifiziert über Erhalt und Fälligkeitstag (nicht über Tage), und „bevor er zahlen muss“ ist am Fälligkeitstag selbst nicht eindeutig. Vorschlag: „spätestens am Fälligkeitstermin (einschließlich)“; „für alle Tage“ durch „für alle Erhalts- und Fälligkeitstage“ ersetzen.

**11. Ergebnistypen und Definitionen mit Unschärfen**

* (a) `Zahlung.lean` Z. 166 (`rueckforderbarNach12`, Zweig `.freigegeben => some 0`): `some 0` liest sich wie ein Ergebnis („0 € zurück“). Der Docstring sagt, es heiße nur „nach § 12 Abs 3 nichts“. Vorschlag: eigenen Ausgang oder Namen, der nur den § 12 Abs 3 benennt, oder einen Satz mit dieser Lesart.
* (b) `Zahlung.lean` Z. 261–268 (`kuendigungRechtzeitig`): Die Funktion heißt „rechtzeitig“, kennt aber keinen Fälligkeitstermin (§ 16 Satz 1: „zum nächsten Fälligkeitstermin“). Ohne Aufforderung (`none`) und nach zwei Raten ist sie immer `true`, auch nach einem Termin. Vorschlag: Fälligkeitsparameter aufnehmen oder den Namen auf das beschränken, was geprüft wird (Mindestzahl Raten und Frist des Satzes 2).
* (c) `Ruecktritt.lean` Z. 580–588 (`ersatzKreditgeber`): Der Docstring sagt „nur Zahlungen an öffentliche Stellen, die er nicht zurückfordern kann“. Die Funktion prüft nichts, der erste Parameter wird unverändert zurückgegeben. Vorschlag: Parameter so benennen und dokumentieren, dass der Aufrufer den nicht rückforderbaren Betrag übergibt.
* (d) `Ruecktritt.lean` Z. 545–550 (`entgeltNachRuecktritt`): Die Definition ist konstant `0`, der Parameter ist unbenutzt, der Satz ist `rfl`. Das ist ausgewiesen, aber § 11 Satz 1 (Kosten) fehlt im Modell und in `## Nicht modelliert`. Vorschlag: dort nennen.

**12. Anwendungsbereich der Lage-Prädikate nicht im Docstring** (`Zahlung.lean` Z. 114–117 `annahme`; `Ruecktritt.lean` Z. 133–140 `beginn`, Z. 254–258 `stand`, Z. 209–211 `fristende`, Z. 264–269 `rechtzeitig`)

* *Problem:* Die Prädikate werten die Fristen des TNG 2011 aus, prüfen aber weder Verträge vor dem 23. 2. 2011 (`fassung`) noch die Vertragsart. Für einen Teilzeitnutzungsvertrag vom 22. 2. 2011 (TNG 1997) würde `annahme` § 12 des TNG 2011 anwenden. Die Docstrings sagen es nicht.
* *Vorschlag:* In den Docstrings „für Verträge nach dem TNG 2011 (`Begriffe.fassung = some .tng2011`)“ festhalten oder `fassung` als Argument übernehmen.

**13. Fragen: fünf statt zwei bis vier** (`Fragen/Teilzeitnutzung.lean` Z. 14–60)

* *Problem:* AGENTS 2.2 verlangt 2 bis 4 prägnante Alltagsfragen. Die Datei enthält fünf (Rücktrittsfrist, Formblatt, Anzahlung, Kündigung, Ferienwohnung).
* *Vorschlag:* Eine Frage streichen (etwa die Frage zur Kündigung, die Nutzungsvergünstigung voraussetzt, oder die zur Ferienwohnung, die in `Begriffe.lean` bereits steht).

**14. Fall: Vorbehalte nicht im Sachverhalt-Teil** (`Faelle/Timesharing.lean` Z. 15 Sachverhalt; Z. 34–36 „Was der Fall zeigt“; Z. 84–85 und Z. 91; Z. 49 „Nicht modelliert“)

* *Problem:* (a) „Das Paar kann die 2 000 € zurückfordern“ setzt voraus, dass die Reservierungsgebühr eine vereinbarte Gegenleistung nach § 12 Abs 1 ist. Der Vorbehalt „im Fall angenommen“ steht erst unter „Nicht modelliert“. (b) „Die Annahme ist eine Verwaltungsübertretung mit Geldstrafe bis 7 260 € (§ 18 Abs 2 Z 2)“ fehlt der Vorbehalt „sofern die Tat nicht … gerichtlich strafbar ist“ (§ 18 Abs 2). (c) Die Beträge „etwa 150 € Gebühren“ und 1 200 € Zinsen im Docstring von `nebenvertraege` stehen nicht im Sachverhalt.
* *Vorschlag:* (a) und (b) im Fließtext ergänzen; (c) die Beträge im Sachverhalt nennen oder als frei gewählte Zahlen kennzeichnen.

**15. Fassungs- und Nummernangaben nicht im gespeicherten Text belegt** (`Begriffe.lean` Z. 7–9 Kopf; `Ruecktritt.lean` Z. 7–9 Kopf; `Zahlung.lean` Z. 6–7 Kopf)

* *Problem:* (a) „Die zitierten Bestimmungen gelten unverändert seit 23. Februar 2011“ (Zahlung) und „§ 19 in der Fassung seit 9. Juli 2016“ (Begriffe): Gespeichert ist nur, dass § 19 Abs 3 eine Fassung von § 6 Abs 1 „mit 1. Juli 2016“ in Kraft setzt. Das Datum 9. Juli 2016 steht nirgends in den gespeicherten Texten. (b) „Die Novelle betraf nur Abs 1“ (Ruecktritt) folgt aus § 19 Abs 3, ist aber keine geprüfte Fassungsgeschichte. (c) Die Gesetzesnummer „20007145“ steht in keinem gespeicherten RIS-Text, nur in Arbeitsnotizen.
* *Vorschlag:* Fundstelle mit Datum nachtragen (nach Wiederöffnung des RIS), oder die Angaben streichen bzw. als „nicht geprüft“ kennzeichnen.

**16. Befund ohne Qualifier** (`Ruecktritt.lean` Z. 88–89 Befund `ohne_maengel_14_tage`)

* *Problem:* „Mit Informationen und Formblatt endet die Frist 14 Tage nach dem späteren von Abschluss und Erhalt des Vertragsdokuments.“ Das Theorem verlangt, dass Informationen und Formblatt **spätestens bei Fristbeginn** eingingen (`hib`, `hfb`, Z. 275–277). Der Befund sollte das sagen.
* *Vorschlag:* „Mit Informationen und Formblatt, spätestens bei Fristbeginn erhalten, …“.

## Hinweise (keine Funde, nicht gezählt)

* **Integration fehlt.** Die fünf Dateien sind nicht in `AustrianLawLean.lean` importiert; `stand.json`, `site/module.md`, `site/befunde.md` und `PLAN.md` sind nicht geändert. AGENTS 2.2 und 3.3 verlangen das für ein fertiges Paket. Wenn das Paket nur als Entwurf gedacht ist, kann das bis zum Review warten.
* **Gate teilweise nicht gelaufen.** Build der beiden Zielmodule und Wortlaut- und Textsuchen sind erfolgt. `verify/check_links.sh`, `verify/check_sources.sh` und `verify/Axioms.lean` wurden nicht ausgeführt.
* **Testdatei.** Die Testdatei wurde nach der Prüfung gelöscht. Es wurde nichts an anderen Dateien geändert.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Die Abschnitte „Rechtsprechung“ in `TNG/Ruecktritt.lean` und `TNG/Zahlung.lean` sagen jetzt „nicht gefunden“ und nennen, was als Norm abgefragt ist (§§ 8 bis 12 beim OGH, § 18 beim VwGH) und was nicht (§§ 13 bis 16); der Kopf von `TNG/Begriffe.lean` ebenso (nicht als Norm abgefragt: §§ 1, 2, 13 bis 16, 19). Die Abfragen werden nachgeholt, sobald das RIS wieder offen ist (§ 9 und § 12 hat das erste Review abgefragt, je ohne Treffer). |
| 2 | `fassung`, Befund in `TNG/Begriffe.lean`, `kuendigungsrecht_novelle` und Kopf von `TNG/Zahlung.lean`: „§ 19 ordnet keines der beiden Gesetze an; ob das TNG 1997 ihn erfasste, ist nicht geprüft“. |
| 3 | `offen_nur_bei_beiden_maengeln` beweist jetzt auch die Zusatzbedingung: Der Beginn nach § 9 Abs 2 liegt nach der Grenze der drei Monate (`l.grenzeInfo < beginnNach …`). Befund nennt sie und verweist auf `zusammentreffen_innerhalb_gleich` als Gegenprobe; „fehlten“ ersetzt durch „fehlten oder kamen verspätet“. |
| 4 | „Wer nicht zurücktritt“ gestrichen; der Befund nennt den Nutzungsvergünstigungsvertrag. |
| 5 | Neue Lesart im Kopf von `TNG/Zahlung.lean` („Kündigung nur beim Nutzungsvergünstigungsvertrag“, mit der Abschnittsüberschrift als Grund); Docstrings von `kuendigungsrechtNachTNG` und `kuendigungRechtzeitig` verweisen darauf. |
| 6 | Neue Lesart im Kopf von `TNG/Ruecktritt.lean` („Verspätet ist ein Mangel“, mit dem Beispiel: Informationen einen Tag nach Abschluss, Ende einen Tag später). |
| 7 | `vereinsbindung_grenzen` heißt jetzt „Anwendung von RS0110644“, die Grenzen als Lesart; im Dateikopf ebenso. |
| 8 | Docstring von `dauerUeberEinJahr` nennt die Rechnung am 29. Februar als Lesart; neuer Satz `schaltjahr_beginn` (27. 2. 2029 nein, 28. 2. 2029 ja). |
| 9 | Überschrift „Übertragbar und zumutbar verkäuflich: kein wichtiger Grund“. |
| 10 (a) | Docstring von `anzahlung_lange_gesperrt` auf die gezeigten Stichtage beschränkt. |
| 10 (b) | `fassung_grenze` zeigt auch Tausch- und Vermittlungsvertrag am 22. 2. 2011 (`none`). |
| 10 (c) | „Für jeden Vertrag im Anwendungsbereich“. |
| 10 (d) | „spätestens am Fälligkeitstermin (einschließlich)“, „für alle Tage des Erhalts und der Fälligkeit“. |
| 11 (a) | Nicht geändert: Der Name `rueckforderbarNach12` und der Docstring sagen, dass `some 0` nur „nichts nach § 12 Abs 3“ heißt und andere Gründe nicht modelliert sind. |
| 11 (b) | Docstring von `kuendigungRechtzeitig`: geprüft werden nur die Mindestzahl der Raten und die Frist des Satzes 2, nicht der Fälligkeitstermin. |
| 11 (c) | Docstring von `ersatzKreditgeber`: Der erste Parameter ist schon der nicht rückforderbare Betrag, die Feststellung trifft der Aufrufer. |
| 11 (d) | § 11 Satz 1 steht jetzt unter „Nicht modelliert“. |
| 12 | Neue Zeile im Kopf von `TNG/Ruecktritt.lean`: Die Fristen sind die des TNG 2011, ob es anzuwenden ist, sagt `TNG.Begriffe.fassung`. |
| 13 | Nicht geändert: Upstream hat Fragen-Dateien mit mehr als vier Fragen (etwa `Fragen/Meinung.lean` mit sieben); jede der fünf Fragen deckt eine eigene Bestimmung (§§ 8, 9, 12, 16, 2). |
| 14 | (a) und (b) im Fließtext des Falls ergänzt (Annahme zur Reservierungsgebühr, Vorbehalt des § 18 Abs 2); (c) die Zahlen im Docstring von `nebenvertraege` als frei gewählt gekennzeichnet. |
| 15 | (a) Das Datum 9. Juli 2016 steht im Kopf des RIS-Dokuments zu § 19 (Inkrafttretensdatum, zwischengespeichert), jetzt mit „BGBl. I Nr. 50/2016“ und Hinweis auf den Kopf; § 6 trägt dort 1. Juli 2016. (b) „Die Novelle betraf nur Abs 1“ folgt aus § 19 Abs 3, die Fassungsgeschichte wird mit dem RIS nachgeprüft. (c) Die Gesetzesnummer wird mit `ris.py gesetz` bestätigt, sobald das RIS offen ist. |
| 16 | Befund nennt jetzt „spätestens bei Fristbeginn“. |
| Hinweis Integration | Beim Einpflegen erledigt (letzter Commit). |
| Hinweis Gate | Das ganze Gate läuft vor dem Commit. |

Nachtrag des Bearbeiters: Vor diesem Review wurde ein weiterer Fund behoben. Die Beispiele `sofort_grenze` und `info_beispiele` endeten an einem Samstag bzw. Sonntag, das Modell nannte den Folgetag „zu spät“, obwohl § 903 Satz 3 ABGB mit dem Fristenablauf-Hemmungsgesetz das Ende verschieben kann. `stand` gibt jetzt bis `spaetestesEnde` offen aus. Dieses Review hat die Änderung schon gesehen („Verschiebung am freien Tag“ unter „Geprüft ohne Fund“).

