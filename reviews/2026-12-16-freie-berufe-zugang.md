Gemini nicht verfügbar (Kontingent erschöpft); Gegenprüfung durch einen Subagenten nach .agents/skills/semantische-pruefung/SKILL.md.

# Review: Freie Berufe, Zugang (TÄG, ZTG 2019)

Geprüft: `AustrianLawLean/TAeG/Berufsberechtigung.lean`, `AustrianLawLean/ZTG/Befugnis.lean`, `AustrianLawLean/Fragen/FreieBerufeZugang.lean`.
Quelle: Gesetzestexte `fleet/state/work/freie-berufe-zugang/taeg.txt` (TÄG) und `ztg.txt` (ZTG 2019), Fassung 16. 12. 2026.
Nicht prüfbar aus dem Cache: die Judikatur-Abfragen im Kopf (TÄG: „0 Treffer“; ZTG: „kein Treffer“). Sie sind hier nicht nachvollzogen.

## Geprüft ohne Befund

* Wörtliche Zitate im Dateikopf: TÄG § 5 Abs 1 und 2, § 6 Abs 1 und 2, § 9 Abs 4 und 6, § 10 Abs 2, § 11 Abs 1; ZTG § 4 Abs 1 und 3, § 5 Abs 1, § 6 Abs 1, 4 und 5. Alle stimmen mit dem Text überein, soweit gekürzt mit „[…]“ markiert. Dokumentnummern und Paragraphen stimmen (TÄG und ZTG).
* Mathematik, von Hand nachgerechnet: 36 Monate × 100 = 3 600; 35 × 100 = 3 500; 72 × 50 = 3 600; 71 × 50 = 3 550; 48 × 50 = 2 400; 120 × 49 wird 0 (Gewicht 0); Deckel 12 × 100 = 1 200; 24 Monate Studium → 1 200, 1 200 + 2 300 = 3 500 (falsch), 1 200 + 2 400 = 3 600 (richtig). Kalender: 1. 12. 2026 + 21 Tage = 22. 12. 2026; + 14 Tage = 15. 12. 2026; 15. 1. 2027 + 4 Monate = 15. 5. 2027.
* Ungleichungsrichtungen: `50 ≤ p.anteil` entspricht „bis maximal zur Hälfte unterschreiten“ (50 % zählt mit). `3600 ≤ praxisGewicht` entspricht „mindestens drei Jahre“. `studiumAnrechnung ≤ 1200` entspricht „bis zu einem Ausmaß von 12 Monaten“. Beidseitig belegt: Frist 22. 12. (ja) / 23. 12. (nein); 15. 5. / 16. 5. 2027; 15. 12. / 16. 12.; Praxis 72 / 71 Monate bei 50 %; 36 / 35 Monate Vollzeit; 24+23 / 24+24 im Studiumsfall.
* Ergebnistypen: `nichtBefugt`, `nichtVerleihbar` und `nein` sind in den Docstrings als „nicht befugt im Augenblick“ bzw. „nicht zu verleihen“ beschrieben. Eine Missdeutung als „erlaubt“ ist nicht angelegt; die W-Sichten (`befugtW`, `verliehenW`) sind korrekt.
* Feststehend schlägt offen: `ergebnis` und `verleihung` geben bei einer fehlenden Tatsache unabhängig von `w` das Nein-Ergebnis zurück. Die Beweise `ohne_eintragung_nicht_befugt`, `ausschluss_schliesst_aus`, `ohne_praxis_nicht_verleihbar` stimmen mit dem Code überein.
* Monotonie (`ergebnis_monoton`, `verleihung_monoton`): Der Beweis stimmt mit der Definition `Monoton` in `Grundlagen/WertungSchnittstelle.lean` und der flachen Ordnung `Verfeinerbar.flach` überein.
* Die Beispielzahlen der Fragen (72/48 Monate, 24/23 Monate, 22./23. 12., 1. 12.) sind richtig.

## Klasse 1: falsche Rechtsaussage oder falscher Beweisbefund (7)

**1.1 TAeG, `Berufsberechtigung.lean`, Z. 89–90 (Feld `berufssitzInland`), Z. 231–233 (Beispiel „Fehlt der Berufssitz im Inland“), Z. 47–49 (Befund).**
Der Dateikopf und das Feld sagen „Berufssitz oder Dienstort im Inland“. § 5 Abs 1 Z 1 TÄG ist aber eine Alternative: „ein Berufssitz oder Dienstort im Inland vorliegt **oder** eine grenzüberschreitende Tätigkeit im Rahmen der Dienstleistungsfreiheit (§ 7) erbracht wird“. Das Beispiel behauptet „bleibt die Befugnis aus“. Das stimmt nur ohne § 7. Die Dienstleistung nach § 7 Abs 1 ist im Modell kein Eingabefeld; das Modell gibt dann `nichtBefugt` aus.
Fix: Das Feld umbenennen (etwa `inlandOderDienstleistung`) oder die Alternative im Docstring nennen. Das Beispiel auf „ohne Berufssitz und ohne Dienstleistung nach § 7“ einschränken. In „Nicht modelliert“ ausdrücklich sagen: Für eine Person nach § 7 Abs 1 liefert das Modell `nichtBefugt`, obwohl die Tätigkeit zulässig sein kann.

**1.2 TAeG, `Berufsberechtigung.lean`, Z. 74–75 („Erlöschen … außer dem Wegfall eines Erfordernisses (§ 10 Abs 2, hier durch die Tatsachen abgedeckt)“), Z. 125–133 (`ergebnis`).**
§ 10 Abs 2 TÄG: Ist ein Erfordernis nicht mehr gegeben, „ist die Befugnis … von der Kammer nach Anhören des Betroffenen durch Bescheid für erloschen zu erklären“. § 10 Abs 1 Z 1 verlangt dafür einen „rechtskräftigen Bescheid“. Bis dahin besteht die Befugnis. `ergebnis` gibt dagegen bei einer eingetragenen Person mit verlorenem Erfordernis sofort `nichtBefugt` aus (Gegenbeispiel: `{ tierarztin with nachweisVertrauenswuerdigkeit := false, eingetragen := true }`).
Fix: Die Aussage „durch die Tatsachen abgedeckt“ streichen. Die Befugnis auf den Zeitpunkt der Eintragung beschränken (Eintragungsprüfung), oder ein eigenes Erlöschen-Feld mit Bescheid modellieren. Im Befund ausdrücklich sagen, dass das Modell nur die Eintragung prüft.

**1.3 TAeG, `Fragen/FreieBerufeZugang.lean`, Z. 24–31 (`frage_deutsch_offen`).**
Die Frage lautet „Kann die Kammer mich eintragen?“, die Antwort „Offen“. Der Satz beweist aber `ergebnis { tierarztin with deutsch := .offen } .offen = .offen`. `tierarztin` hat `eingetragen := true` (Z. 216). Der Satz beantwortet also die Frage nach der Befugnis bei schon erfolgter Eintragung, nicht die Frage nach der Eintragung. § 9 Abs 2 TÄG: Die Eintragung erfolgt, wenn die Erfordernisse des § 5 Abs 2 erfüllt sind; die Sprachkenntnis (§ 6 Abs 1 Z 3) ist dort Teil davon.
Fix: Frage umformulieren („Darf ich nach der Eintragung den Beruf ausüben?“) oder einen Satz über die Eintragung hinzufügen. Dabei § 6 Abs 5 (Verordnung der Kammer zum Sprachnachweis) nennen.

**1.4 ZTG, `ZTG/Befugnis.lean`, Z. 85–87 (`Praxisblock.imStudium`), Z. 96 (Docstring `studiumAnrechnung`), Z. 50–51 (Befund `studium_deckel`), Fragen Z. 53–56.**
Der Docstring sagt: „Praxiszeiten während des Studiums zählen höchstens 12 Monate.“ § 6 Abs 4 ZTG erfasst aber nur Praxis „während des Masterstudiums oder des letzten Abschnittes des Diplomstudiums [...]“. Praxis während anderer Studienabschnitte fällt unter keinen Satz der Anrechnung; nach § 6 Abs 1 muss die Praxis „nach Abschluss des Studiums“ liegen. Das Modell rechnet solche Praxis mit höchstens 12 Monaten an.
Gegenbeispiel (Lesart Umkehrschluss): `[⟨24, 100, true, true⟩, ⟨24, 100, false, true⟩]` ergibt `true`. Nach Wortlaut zählen nur 24 Monate, also zu wenig.
Fix: Feld umbenennen (etwa `masterOderLetzterAbschnitt`) und im Docstring die Einschränkung nennen. Den Umkehrschluss als Lesart kennzeichnen und einen Satz mit dem Gegenbeispiel hinzufügen. Auch die Frage (Z. 55) entsprechend anpassen („während des Masterstudiums“).

**1.5 ZTG, `ZTG/Befugnis.lean`, Z. 164–165 (Feld `oeffentlichDienstverhaeltnis`), Z. 72 (Nicht modelliert), Z. 53–54 (Befund `ausschluss_schliesst_aus`), Z. 184–187 (`ausschlussFrei`).**
Der Befund sagt: „Steht einer der Gründe des § 4 Abs 3 Z 1 bis 6 fest, ist das Ergebnis `nichtVerleihbar`.“ § 4 Abs 3 Z 5 ZTG hat einen zweiten Teil: „oder die aus dem öffentlichen Dienst aufgrund eines Disziplinarerkenntnisses entlassen wurden“. Dieser Teil fehlt im Modell und in „Nicht modelliert“.
Gegenbeispiel: Eine Person, die nach einem Disziplinarerkenntnis aus dem öffentlichen Dienst entlassen wurde, mit `oeffentlichDienstverhaeltnis := false`, alle anderen Tatsachen erfüllt, `zuverlaessig = .ja`: Das Modell gibt `verleihbar` aus. Nach § 4 Abs 3 Z 5 ist sie ausgeschlossen.
Fix: Ein Feld `disziplinarEntlassen` ergänzen und in `ausschlussFrei` verknüpfen (mit Befund und Beispiel), oder den Befund auf Z 1 bis 4 und 6 beschränken und Z 5 Zweiter Teil unter „Nicht modelliert“ nennen. Das Feld-Docstring soll auch sagen, wie der Lehrer-Ausnahme zu verwenden ist.

**1.6 ZTG, `ZTG/Befugnis.lean`, Z. 69–70 („Die Bauplatz- und Vermessungspraxis … und die Gleichstellung nach § 6 Abs 3 (Mutterschutz, Karenz)“).**
§ 6 Abs 3 ZTG nennt Beschäftigungsverbote nach dem Mutterschutzgesetz und Leistungen aus dem Versicherungsfall Mutterschaft. Von „Karenz“ steht dort nichts. Die Angabe ist im Text falsch.
Fix: „(Mutterschutz)“ schreiben.

**1.7 ZTG, `ZTG/Befugnis.lean`, Z. 7 (Dateikopf, Fassung).**
Der Kopf nennt „zuletzt geändert durch BGBl. I Nr. 141/2020“. Die RIS-Fassung (`ztg.txt`, Kopfzeile) sagt „zuletzt geändert durch BGBl. I Nr. 50/2025“; 141/2020 steht nur in der Änderungsliste.
Fix: auf 50/2025 korrigieren.

## Klasse 2: missverständliche Formulierung oder fehlende Lesart (7)

**2.1 TAeG, `Berufsberechtigung.lean`, Z. 96 (Feld `deutsch`), Z. 125–133 (`ergebnis`), Z. 220–223, Z. 29–31 (Fragen).** Das Feld `Bewerber.deutsch` wird von `ergebnis` nicht gelesen; die Sprachkenntnis kommt nur über das Argument `w`. `{ tierarztin with deutsch := .nein } .ja` ergibt `befugt`, obwohl das Feld `nein` sagt. Die Fragen-Beweise sind nur deshalb richtig, weil das Argument dasselbe sagt. Gleiches gilt für `Verleihung.zuverlaessig` (ZTG, siehe 2.6).
Fix: Feld streichen und nur `w` verwenden, oder `ergebnis` den Feldwert lesen lassen und die Argumentform aufgeben.

**2.2 TAeG, `Berufsberechtigung.lean`, Z. 61–65 (Annahme 3) und Z. 56–59 (Befund Fristen), Z. 178 (Docstring `eintragungRechtzeitig`).** Annahme 3 sagt „Die Fristen laufen ab dem Tag des Eingangs“. Der Code rechnet `antrag + 21` (Eingangstag nicht mitgezählt, Ende = Eingang + 21). Wer „ab dem Tag des Eingangs“ wörtlich liest, zählt den Eingangstag mit (Ende = Eingang + 20). Außerdem steht im Befund „Die Wochen zählen als Tage“ ohne Lesart-Kennzeichnung, und der Docstring „(21 Tage)“ wirkt wie der Gesetzestext.
Fix: Annahme 3 präzisieren („der Eingangstag wird nicht mitgezählt; Wochen als 21 Tage; das TÄG regelt den Fristbeginn nicht“). Im Befund „(Lesart)“ ergänzen.

**2.3 TAeG, `Berufsberechtigung.lean`, Z. 69–76 („Nicht modelliert“).** Drei Punkte fehlen oder sind falsch beschrieben.
(a) Z. 76: „Die Dauer der Vertrauenswürdigkeit“ ist kein Begriff des Gesetzes. § 6 Abs 4 TÄG verlangt, dass die Bescheinigungen bei Antragstellung „nicht älter als drei Monate“ sind und keine Verurteilung enthalten, die eine verlässliche Berufsausübung nicht erwarten lässt. Diese Regel fehlt.
(b) § 6 Abs 5 TÄG (Verordnung der Kammer über den Sprachnachweis) fehlt; die Sprachwertung ist also in der Praxis durch Verordnung ausfüllbar.
(c) § 9 Abs 5 TÄG (Tätigkeit erst nach Erhalt des Ausweises) fehlt in der Liste; er ist für die Frage „Darf ich schon Tiere behandeln?“ einschlägig.
Fix: Die drei Punkte nennen und das Feld `nachweisVertrauenswuerdigkeit` im Docstring auf die drei-Monats-Regel beziehen.

**2.4 TAeG, `Fragen/FreieBerufeZugang.lean`, Z. 16–18 (Frage Eintragung).** Die Antwort „Nein“ ist richtig, zitiert aber nur § 5 Abs 1 Z 2. Der Tätigkeitsbeginn ist in § 9 Abs 5 geregelt; die Ausnahme des § 5 Abs 3 (universitäres Personal und Austausch) bleibt unerwähnt.
Fix: § 9 Abs 5 zitieren und auf § 5 Abs 3 als Ausnahme hinweisen.

**2.5 TAeG, `Fragen/FreieBerufeZugang.lean`, Z. 34–36 (Frage Drei-Wochen-Frist).** „Am 23. Dezember 2026 ist die Frist versäumt“ nennt eine Rechtsfolge, die das Gesetz nicht vorsieht. § 9 Abs 4 TÄG setzt nur die Frist. Ob eine Säumnis eine Beschwerde auslöst, ist nicht modelliert.
Fix: „… ist die Frist überschritten. Das Gesetz nennt dafür keine Folge; Rechtsbehelfe sind nicht modelliert.“

**2.6 ZTG, `ZTG/Befugnis.lean`, Z. 169 (Feld `zuverlaessig`), Z. 193–201 (`verleihung`), Z. 242–245, Z. 250 (Beispiele).** Wie 2.1: `verleihung` liest nur das Argument `w`, das Feld `zuverlaessig` ist wirkungslos.
Fix: wie 2.1.

**2.7 ZTG, `ZTG/Befugnis.lean`, Z. 50–51 (Befund `studium_deckel`), Z. 60–61 (Annahme 3), Fragen Z. 53–56.** Der Deckel wird im Befund und in der Frage als gesetzlich festgelegt dargestellt. Die Annahme 3 sagt aber, dass der Deckel auf das gewichtete Ergebnis angewendet wird; das ist eine Lesart (Ausmaß „in Monaten“ kann auch Kalendermonate heißen). Im Befund fehlt die Kennzeichnung.
Fix: Im Befund „(Lesart, Annahme 3)“ ergänzen. In der Frage den Deckel ausdrücklich als Auslegung kennzeichnen.

## Klasse 3: Beweis oder Name stützt die Prosa nicht ganz (3)

**3.1 TAeG, `Berufsberechtigung.lean`, Z. 50–52 (Befund „Die Sprachkenntnis ist eine Wertung“), Z. 151–155 (`offen_nur_bei_offener_wertung`).** Der Befund sagt: „Nur wenn alle Tatsachen feststehen, die Eintragung erfolgt ist und die Sprachkenntnis offen bleibt, ist das Ergebnis offen.“ Der Satz beweist nur `w = .offen`. Die Aussage über Tatsachen und Eintragung ist nicht bewiesen.
Fix: Einen Satz ergänzen: `ergebnis b w = .offen → tatsachenErfuellt b = true ∧ b.eingetragen = true ∧ w = .offen` (beweisbar mit `unfold ergebnis at h; split at h <;> simp_all`).

**3.2 ZTG, `ZTG/Befugnis.lean`, Z. 55–56 (Befund „Zuverlässigkeit ist eine Wertung“), Z. 219–223 (`offen_nur_bei_offener_wertung`).** Dasselbe wie 3.1: Der Beweis zeigt nur `w = .offen`, nicht „alle Tatsachen feststehen“.
Fix: wie 3.1.

**3.3 TAeG, `Berufsberechtigung.lean`, Z. 170–174 (Satz `ergebnis_exakt_ja_nein`), Z. 53–55 (Befund).** Der Name und das Wort „exakt“ suggerieren den Satz `Exakt` aus `WertungSchnittstelle`. Bewiesen ist nur `ja ≠ nein` bei erfüllten Tatsachen. `Exakt` ist nicht gezeigt, und die Schnittstelle (Dateikopf, „wo der Offen-Ausgang exakt ist, dazu … : Exakt“) verlangt dafür einen eigenen Satz.
Fix: Entweder den Satz `Exakt` beweisen (dazu eine Verfeinerbar-Instanz für `Bewerber` oder die Belegung) oder den Namen in `ergebnis_verschieden_ja_nein` ändern. Der Befund sollte dann nicht „exakt“ sagen. Dasselbe gilt für ZTG, dort ist der Offen-Ausgang ebenfalls read-once (`w` steht einmal).

## Klasse 4: Prosa oder Zusatz (3)

**4.1 TAeG, `Berufsberechtigung.lean`, Z. 58–59 (Befund Fristen).** „beide Grenzen sind je mit einem Tag davor und danach belegt“. Belegt sind der letzte Tag (22. 12., 15. 5., 15. 12.) und der erste Tag danach. Einen Satz „einen Tag davor“ gibt es nicht; die Grenze genügt aber so (Abschnitt 2 des Skills).
Fix: „am letzten Tag und am ersten Tag danach“.

**4.2 ZTG, `Fragen/FreieBerufeZugang.lean`, Z. 46–48 (Frage Teilzeit).** „mit 71 Monaten noch nicht“ wird im Satz `frage_teilzeit_sechs_jahre` nicht geprüft (dort nur 72 und 48). Die 71 steht im Modul (Z. 121–125), das reicht, ist aber nicht der Satz der Frage.
Fix: 71 als dritten Wert in den Frage-Satz aufnehmen oder auf das Modul verweisen.

**4.3 ZTG, `ZTG/Befugnis.lean`, Z. 40–41 (Rechtsprechung).** „Abgefragt … (siehe Abschnitt Annahmen; kein Treffer …)“ verweist auf die Annahmen, die nichts zur Judikatur sagen.
Fix: den Verweis streichen; nur das Abfragedatum und „kein Treffer“ nennen.

## Zusammenfassung

Klasse 1: 7 Befunde (davon 1.1, 1.2, 1.4, 1.5 gewichtig; 1.6 und 1.7 Kleinigkeiten).
Klasse 2: 7 Befunde (2.1 und 2.6 wirkungslose Felder; 2.2 Fristbeginn).
Klasse 3: 3 Befunde (3.1 und 3.2 zu weiter Befund; 3.3 Name „exakt“).
Klasse 4: 3 Befunde.

Vorrang: 1.4 (Praxis außerhalb Master), 1.5 (Disziplinarentlassung), 1.2 (Erlöschen nur per Bescheid), 1.1 (Berufssitz oder Dienstleistung) und 1.3 (Antwort passt nicht zur Frage). Die Monotonie-Beweise und die Ungleichungen sind richtig.

Keine Rechtsauskunft. Siehe README.
