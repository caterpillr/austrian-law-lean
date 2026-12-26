import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fälligkeit, Säumniszuschlag, Stundung und Raten (§§ 210, 212, 217 BAO)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. BAO § 210 (`NOR40013957`), § 212
(`NOR40254851`), § 217 (`NOR40205353`).

Zitate:
* **§ 210 Abs 1 Satz 1 BAO:** „Abgaben werden unbeschadet der in Abgabenvorschriften getroffenen
  besonderen Regelungen mit Ablauf eines Monates nach Bekanntgabe (§ 97) des Abgabenbescheides fällig.“
* **§ 210 Abs 3 BAO:** „Werden Abgaben, ausgenommen Eingangs- oder Ausgangsabgaben, an einem Samstag,
  Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember fällig, so gilt als Fälligkeitstag der
  nächste Tag, der nicht einer der vorgenannten Tage ist.“
* **§ 217 Abs 1 BAO:** „Wird eine Abgabe, ausgenommen Nebengebühren (§ 3 Abs. 2 lit. d), nicht spätestens
  am Fälligkeitstag entrichtet, so sind nach Maßgabe der folgenden Bestimmungen Säumniszuschläge zu
  entrichten.“
* **§ 217 Abs 2 BAO:** „Der erste Säumniszuschlag beträgt 2% des nicht zeitgerecht entrichteten
  Abgabenbetrages.“
* **§ 217 Abs 3 BAO:** „Ein zweiter Säumniszuschlag ist für eine Abgabe zu entrichten, soweit sie nicht
  spätestens drei Monate nach dem Eintritt ihrer Vollstreckbarkeit (§ 226) entrichtet ist. Ein dritter
  Säumniszuschlag ist für eine Abgabe zu entrichten, soweit sie nicht spätestens drei Monate nach dem
  Eintritt der Verpflichtung zur Entrichtung des zweiten Säumniszuschlages entrichtet ist. Der
  Säumniszuschlag beträgt jeweils 1% des zum maßgebenden Stichtag nicht entrichteten Abgabenbetrages.“
* **§ 217 Abs 4 lit a BAO:** „Säumniszuschläge sind für Abgabenschuldigkeiten insoweit nicht zu
  entrichten, als a) ihre Einhebung gemäß § 212a ausgesetzt ist“.
* **§ 217 Abs 5 BAO:** „Die Verpflichtung zur Entrichtung eines Säumniszuschlages gemäß Abs. 2 entsteht
  nicht, soweit die Säumnis nicht mehr als fünf Tage beträgt und der Abgabepflichtige innerhalb der
  letzten sechs Monate vor dem Eintritt der Säumnis alle Abgabenschuldigkeiten, hinsichtlich derer die
  Gebarung (§ 213) mit jener der nicht zeitgerecht entrichteten Abgabenschuldigkeit zusammengefasst
  verbucht wird, zeitgerecht entrichtet hat. In den Lauf der fünftägigen Frist sind Samstage, Sonntage,
  gesetzliche Feiertage, der Karfreitag und der 24. Dezember nicht einzurechnen“.
* **§ 217 Abs 7 BAO:** „Auf Antrag des Abgabepflichtigen sind Säumniszuschläge insoweit herabzusetzen
  bzw. nicht festzusetzen, als ihn an der Säumnis kein grobes Verschulden trifft“.
* **§ 217 Abs 10 Satz 1 BAO:** „Säumniszuschläge, die den Betrag von 50 Euro nicht erreichen, sind nicht
  festzusetzen.“
* **§ 212 Abs 1 Satz 1 BAO:** „Auf Ansuchen des Abgabepflichtigen kann die Abgabenbehörde für Abgaben,
  hinsichtlich derer ihm gegenüber auf Grund eines Rückstandsausweises (§ 229) Einbringungsmaßnahmen für
  den Fall des bereits erfolgten oder späteren Eintrittes aller Voraussetzungen hiezu in Betracht
  kommen, den Zeitpunkt der Entrichtung der Abgaben hinausschieben (Stundung) oder die Entrichtung in
  Raten bewilligen, wenn die sofortige oder die sofortige volle Entrichtung der Abgaben für den
  Abgabepflichtigen mit erheblichen Härten verbunden wäre und die Einbringlichkeit der Abgaben durch den
  Aufschub nicht gefährdet wird.“
* **§ 212 Abs 1 Satz 2 BAO:** „Eine Gefährdung der Einbringlichkeit ist nicht anzunehmen, wenn der
  Abgabepflichtige glaubhaft macht, dass er durch die Gewährung der Zahlungserleichterung in die Lage
  versetzt wird, die vom Zahlungserleichterungsansuchen umfassten Abgabenschuldigkeiten innerhalb einer
  angemessenen Frist entrichten zu können.“
* **§ 212 Abs 2 BAO:** „Für Abgabenschuldigkeiten sind, a) solange auf Grund eines Ansuchens um
  Zahlungserleichterungen, über das noch nicht entschieden wurde, Einbringungsmaßnahmen weder eingeleitet
  noch fortgesetzt werden dürfen (§ 230 Abs. 3) oder b) soweit infolge einer gemäß Abs. 1 erteilten
  Bewilligung von Zahlungserleichterungen ein Zahlungsaufschub eintritt, Stundungszinsen in Höhe von
  viereinhalb Prozent über dem jeweils geltenden Basiszinssatz pro Jahr zu entrichten.“ Satz 4: „Stundungszinsen,
  die den Betrag von 50 Euro nicht erreichen, sind nicht festzusetzen.“
* **§ 212 Abs 3 Satz 1 BAO:** „Wird die Bewilligung einer Zahlungserleichterung durch Abänderung oder
  Zurücknahme des Bescheides widerrufen (§ 294), so steht dem Abgabepflichtigen für die Entrichtung des
  noch aushaftenden Abgabenbetrages eine Nachfrist von einem Monat ab Bekanntgabe des Widerrufsbescheides
  zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** RAE Rz 224, 232, 240 und 291 (BMF-Findok, Fassung 3 ab 26. 3. 2024, GZ 2024-0.234.994; Abschnitte 3.6, 3.7, 3.8 und 3.15, Kapitelfassung ab 26. 3. 2024; abgerufen am 14. 12. 2026; Register-Ids `bmf-findok/rae/rz-224`, `bmf-findok/rae/rz-232`, `bmf-findok/rae/rz-240` und `bmf-findok/rae/rz-291`; Quelle: Bundesministerium für Finanzen, Findok):
* **RAE Rz 224:** „Das Tatbestandsmerkmal der erheblichen Härte ist schon dann anzunehmen, wenn die sofortige Entrichtung dem Abgabepflichtigen, gemessen an seinen sonstigen Verbindlichkeiten und unter Berücksichtigung seiner anzuerkennenden berechtigten Interessen an der Erhaltung und am Bestand der ihm zur Verfügung stehenden Erwerbsquellen, nicht zugemutet werden kann“. Und: „Eine Verschleuderung des Vermögens darf nicht verlangt werden“. Verhältnis zum modellierten Gesetz (§ 212 Abs 1 Satz 1 BAO): **ergänzt** — der unbestimmte Rechtsbegriff „erhebliche Härte“ (im Modell Eingabe) wird anhand von VwGH-Rechtsprechung konkretisiert.
* **RAE Rz 232:** „Besteht bereits eine Gefährdung der Einbringlichkeit, dann ist für die Bewilligung einer Zahlungserleichterung ebenso kein Raum, wie wenn die Einbringlichkeit erst durch die Zahlungserleichterung selbst gefährdet würde“. Verhältnis zum modellierten Gesetz (§ 212 Abs 1 Satz 1 und 2 BAO): **enger** bzw. **ergänzt** gegenüber dem bloßen Wortlaut („durch den Aufschub nicht gefährdet wird“), da auch eine schon bestehende Gefährdung die Zahlungserleichterung ausschließt (gestützt auf VwGH 2001/15/0056 und 2003/15/0112; § 212 Abs 1 Satz 2 zur Glaubhaftmachung der Entrichtung binnen angemessener Frist wird in Rz 232 nicht erwähnt).
* **RAE Rz 240:** „Bei Ermessensentscheidungen ist unter Berücksichtigung aller in Betracht kommenden Umstände (§ 20 BAO) sowohl auf Erwägungen der Billigkeit (berechtigte Interessen des Abgabepflichtigen) als auch auf solche der Zweckmäßigkeit (öffentliches Interesse insbesondere an der zeitnahen Abstattung der Abgaben) Bedacht zu nehmen“. Verhältnis zum modellierten Gesetz (§ 212 Abs 1 BAO): **ergänzt** — das Modell endet beim Ausgang „Ermessen der Behörde“, die Richtlinie ordnet dessen Maßstab nach § 20 BAO ein.
* **RAE Rz 291:** „Ob eine Verpflichtung zur Entrichtung von Stundungszinsen dem Grunde nach gegeben ist, richtet sich danach, ob nach Einbringung eines zeitgerechten Ansuchens um Zahlungserleichterung bzw. nach einer Zahlungserleichterungsbewilligung Abgabenbeträge, die Gegenstand des Ansuchens bzw. der Zahlungserleichterungsbewilligung sind, 750 Euro übersteigen und nicht bis zum jeweiligen Fälligkeitstag oder dem bisher maßgeblich gewesenen davon abweichenden Zahlungstermin entrichtet wurden. Die Stundungszinsen sind tageweise unter Zugrundelegung des jeweils maßgeblichen Rückstandsbetrages in Höhe von viereinhalb Prozent über dem jeweils geltenden Basiszinssatz pro Jahr zu berechnen. Stundungszinsen, die den Betrag von 50 Euro nicht erreichen, sind nicht festzusetzen.“ Verhältnis zum modellierten Gesetz (§ 212 Abs 2 BAO, `NOR40254851`): **ergänzt** hinsichtlich der tageweisen Berechnung, **deckt** den Zinssatz und die 50-Euro-Bagatellgrenze, **weicht ab** jedoch bei der genannten 750-Euro-Abgabenbetragsgrenze, die im geltenden Wortlaut des § 212 Abs 2 BAO nicht (mehr) enthalten ist.

## Rechtsprechung

Abfrage: `ris.py judikatur "BAO §217" --gericht Vwgh` (265 Treffer, die ersten zehn gelesen) und
`ris.py judikatur "BAO §217 Abs7" --gericht Vwgh --text` (21 Treffer). Zu § 212 und § 210 wurde keine
Rechtsprechung abgefragt.
* **VwGH Ra 2025/13/0022** (ECLI:AT:VWGH:2025:RA2025130022.L01): »Grobes Verschulden fehlt, wenn überhaupt
  kein Verschulden oder nur leichte Fahrlässigkeit vorliegt« (Abs 7; im Modell ist die Beurteilung die
  `Wertung` `keinGrobesVerschulden`, Voreinstellung `offen`).
* **VwGH Ra 2025/13/0016** (ECLI:AT:VWGH:2025:RA2025130016.L05): »Das Vorliegen von Verschulden an der Säumnis ist keine Voraussetzung für die (amtswegige) Festsetzung von Säumniszuschlägen. Verschulden ist lediglich für die Frage der Berechtigung eines Antrages auf Herabsetzung bzw. Nichtfestsetzung von Säumniszuschlägen von Relevanz«. Ebenso: »Die Erhebung einer Berufung (Beschwerde) kann damit aber nicht
  bereits für sich auch als Antrag auf Herabsetzung (bzw. Nichtfestsetzung) eines Säumniszuschlages
  gewertet werden.« Das Modell verlangt deshalb einen `antragHerabsetzung`.

## Befunde

* **Fälligkeit ein Monat nach Bekanntgabe, auf den nächsten freien Tag verschoben
  (`faelligkeit_beispiele`, `faelligkeit_ge_28_tage`, `faelligkeit_mind_28_tage`):** Dieselbe Rechnung wie bei der Beschwerdefrist; wer
  seinen Bescheid am Donnerstag 3. Dezember 2026 erhält, zahlt bis Montag 4. Jänner 2027.
* **Nicht jede Verspätung kostet (`erster_sz_beispiele`):** Zahlung nach fünf Tagen (ohne Samstage,
  Sonntage und Feiertage) bleibt zuschlagsfrei, wenn in den letzten sechs Monaten alles pünktlich war
  (Abs 5); Zuschläge unter 50 Euro werden nicht festgesetzt (Abs 10), das ist bei einem Rückstand unter
  2 500 Euro stets der Fall (`unter_2500_euro_nie_sz`).
* **Der erste Zuschlag ist genau 2 % (`festgesetzt_ist_zwei_prozent`).** Alle drei Zuschläge zusammen
  betragen nominal höchstens 4 % des Abgabenbetrags (`sz_hoechstens_vier_prozent`, wenn der offene
  Betrag nie wächst).
* **Zahlt man rechtzeitig, gibt es nie einen Zuschlag (`rechtzeitig_nie_sz`).**
* **Grobes Verschulden ist eine Wertung (`erster_wie_bisher`, `erster_monoton`, `erster_exakt`, `erster_offen_beispiele`):** Ob den
  Abgabepflichtigen an der Säumnis ein grobes Verschulden trifft (Abs 7), ist ein unbestimmter Rechtsbegriff (VwGH Ra 2025/13/0022);
  das Modell führt es als `Wertung` mit der Voreinstellung `offen`, der Antrag auf Herabsetzung (VwGH Ra 2025/13/0016) bleibt eine
  Tatsache. Was feststeht, schlägt das Offene: Wer rechtzeitig zahlt, bei Aussetzung der Einhebung oder bei fünf Tagen Säumnis mit
  pünktlicher Vorgeschichte, hat nie einen Zuschlag, gleich was zum Verschulden gilt; ohne Antrag auf Herabsetzung ist das
  Verschulden ohne Belang (`erster_ohne_antrag_unabhaengig`). Nur mit Antrag und offenem Verschulden ist der Ausgang offen
  (`Sz.grobesVerschuldenOffen`): Bei `ja` entfällt der Zuschlag auf Antrag, bei `nein` gilt Abs 10 oder der Zuschlag wird
  festgesetzt. Auch bei einem Rückstand unter 2 500 Euro (Bagatelle) bleibt der Ausgang offen, obwohl dort in beiden Fällen kein
  Zuschlag festgesetzt wird: Er unterscheidet sich im Grund der Anzeige (`keinAufAntrag` oder `keinWegenBagatelle`), und die
  Reihenfolge der Gründe bleibt wie bisher.
* **Sicht ohne Grund `zuschlagFestgesetztW` (Paket F2, `zuschlagFestgesetztW_ja_gdw`, `zuschlagFestgesetztW_monoton_exakt`,
  `zuschlagFestgesetztW_beispiele`):** Neben `erster` gibt es die Antwort auf die Frage, ob der erste Zuschlag festgesetzt wird, als
  `Wertung`: `ja` genau bei `Sz.festgesetzt`, `nein` bei jedem anderen entschiedenen Ausgang und auch dort, wo `erster`
  `Sz.grobesVerschuldenOffen` sagt, aber in beiden Verfeinerungen nichts festgesetzt wird (Rückstand unter 2 500 Euro: `keinAufAntrag` gegen
  `keinWegenBagatelle`); `offen` nur, wenn die Antwort am groben Verschulden hängt. Im Gitter des Pakets (Rückstand 1 000, 2 500 und
  6 000 Euro; Entrichtung am Fälligkeitstag, nach drei, nach acht Werktagen; Aussetzung, pünktliche Vorgeschichte und Antrag je zwei Werte,
  Verschulden dreiwertig: 216 Eingaben) ist `erster` in 9 Fällen `Sz.grobesVerschuldenOffen`; in 3 davon (Bagatelle) ist die Sicht `nein`,
  in 6 `offen`. Bestehende Ergebnisse ändern sich nicht. Regel dazu: AGENTS.md 3.2.
* **Stundung ist Ermessen, aber an zwei Voraussetzungen gebunden (`zahlungserleichterung_beispiele`):** Ohne
  erhebliche Härte oder bei gefährdeter Einbringlichkeit (die nicht glaubhaft entkräftet wird) gibt es
  keine Stundung; sonst entscheidet die Behörde.

**Annahmen:** Beträge in Cent, Prozentsätze ganzzahlig (abgerundet; das Gesetz nennt keine Rundung). Der
„Eintritt der Vollstreckbarkeit“ (§ 226, nicht zitiert) ist ein Parameter. Die Stichtage des zweiten und
dritten Säumniszuschlags rechnen drei bzw. sechs Monate ab der Vollstreckbarkeit (der dritte Stichtag ist
genau genommen drei Monate ab dem verschobenen zweiten Stichtag; die Vereinfachung kann um wenige Tage
abweichen). Der Basiszinssatz ist ein Parameter (kein RIS-Wert); die Beispielwerte sind erfunden. Die
Zinsrechnung mit 365 Tagen steht nicht im Wortlaut des § 212 und ist eine Vereinfachung.

## Nicht modelliert

* Die Sonderregeln des § 323c Abs 13 und 15 BAO (keine oder verringerte Stundungszinsen von 2020 bis 30. Juni 2024, keine
  Säumniszuschläge für Fälligkeiten vom 15. März 2020 bis 30. Juni 2021). Die Zins- und Zuschlagsrechnung hier gilt für
  diese Zeiträume nicht; siehe `BAO.Coronarecht323c`.
* Der zweite und dritte Säumniszuschlag unter den Sperren des Abs 4 ist nur für den zweiten Stichtag gerechnet
  (`stichtag2MitUnterbrechung`); die Zahlungsfristen des
  § 211 (Tag der Entrichtung, Gutschrift auf dem Konto), die Nachfristen des § 210 Abs 2, 4 bis 6, die
  Aussetzung der Einhebung selbst (§ 212a), § 212 Abs 1 Satz 3 und 4 (Gesamtsumme der Gebarung, Raten),
  Abs 2 Satz 2 und 3 (Zinsen bei Herabsetzung, Terminverlust), Abs 3 Satz 2 und 3, Abs 4, Nachsicht
  (§ 236) und Verrechnung (§ 214).
* Der Wortlaut „Abgaben, hinsichtlich derer … auf Grund eines Rückstandsausweises Einbringungsmaßnahmen …
  in Betracht kommen“ (das ist der Anwendungsbereich des § 212 Abs 1), ob eine Behörde das Ermessen
  zugunsten der Partei ausübt, und die Höhe der Raten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 210, 212, 217 BAO, VwGH Ra 2025/13/0022, Ra 2025/13/0016 | `rechtzeitig_nie_sz`, `festgesetzt_ist_zwei_prozent`, `unter_2500_euro_nie_sz`, `sz_hoechstens_vier_prozent`, `faelligkeit_ge_28_tage`, `erster_wie_bisher`, `erster_exakt` (kein grobes Verschulden als Wertung, Ausgang `grobesVerschuldenOffen`), `zuschlagFestgesetztW` (Sicht ohne Grund), `zuschlagFestgesetztW_exakt`

namespace AustrianLawLean.BAO.Saeumnis

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

/-! ## Fälligkeit (§ 210) -/

/-- § 210 Abs 1 und 3 BAO: Fälligkeitstag eines Abgabenbescheids, der am `bekanntgabe` bekanntgegeben wurde:
    ein Monat nach der Bekanntgabe, bei einem freien Tag der nächste andere Tag. (Nicht für Eingangs- und
    Ausgangsabgaben, nicht bei besonderen Regelungen in Abgabenvorschriften.) -/
def faelligkeitstag (k : Kalender) (bekanntgabe : Datum) : Tag := fristEnde k (.monate 1) bekanntgabe

/-- Befund: Die Fälligkeit liegt mindestens 28 Tage nach der Bekanntgabe, sofern der Monat mindestens 28 Tage hat
    (Voraussetzung `h`; die Frist ist wie die Beschwerdefrist gerechnet). Für gültige Daten ab 2000 ist `h` immer
    erfüllt: `faelligkeit_mind_28_tage`. -/
theorem faelligkeit_ge_28_tage (k : Kalender) (d : Datum) (h : d.toTag + 28 ≤ (plusMonate d 1).toTag) :
    d.toTag + 28 ≤ faelligkeitstag k d := by
  have h1 : rohEnde (.monate 1) d = (plusMonate d 1).toTag := rfl
  have := fristEnde_ge_rohEnde k (.monate 1) d
  rw [h1] at this
  unfold faelligkeitstag
  exact Nat.le_trans h this

/-- Befund: Für jeden gültigen Tag der Bekanntgabe ab 2000 liegt die Fälligkeit mindestens 28 Tage danach; die
    Voraussetzung von `faelligkeit_ge_28_tage` gilt immer (`Grundlagen.Datum.monatsfrist_laenge`). -/
theorem faelligkeit_mind_28_tage (k : Kalender) (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    d.toTag + 28 ≤ faelligkeitstag k d :=
  faelligkeit_ge_28_tage k d (Grundlagen.Datum.monatsfrist_laenge d hd h2000).1

/-- Beispiele: Bescheid am Freitag 4. Dezember 2026: fällig am Montag 4. Jänner 2027; am Donnerstag
    3. Dezember 2026: der 3. Jänner ist ein Sonntag, also Montag 4. Jänner 2027; am 25. November 2026: der
    25. Dezember ist ein Feiertag, bis Montag 28. Dezember 2026. -/
theorem faelligkeit_beispiele :
    faelligkeitstag kalender2026 ⟨2026, 12, 4⟩ = tagNr 2027 1 4 ∧
    faelligkeitstag kalender2026 ⟨2026, 12, 3⟩ = tagNr 2027 1 4 ∧
    faelligkeitstag kalender2026 ⟨2026, 11, 25⟩ = tagNr 2026 12 28 := by
  decide

/-! ## Der erste Säumniszuschlag (§ 217 Abs 1, 2, 4, 5, 7, 10) -/

/-- Die Angaben zu einer nicht spätestens am Fälligkeitstag entrichteten Abgabe. -/
structure Zahlung where
  /-- Der nicht zeitgerecht entrichtete Abgabenbetrag in Cent. -/
  betragCent : Nat
  /-- Fälligkeitstag. -/
  faellig : Tag
  /-- Tag der Entrichtung. -/
  entrichtet : Tag
  /-- Abs 5: Alle Abgabenschuldigkeiten der zusammengefassten Gebarung wurden in den letzten sechs Monaten
      vor Eintritt der Säumnis zeitgerecht entrichtet. -/
  puenktlichSechsMonate : Bool := false
  /-- Abs 4 lit a: Die Einhebung ist nach § 212a ausgesetzt. -/
  ausgesetzt : Bool := false
  /-- Abs 7: Ein Antrag auf Herabsetzung bzw. Nichtfestsetzung wurde gestellt (die Beschwerde allein genügt
      nicht, VwGH Ra 2025/13/0016). -/
  antragHerabsetzung : Bool := false
  /-- Abs 7: Den Abgabepflichtigen trifft an der Säumnis kein grobes Verschulden (Rechtsbegriff, VwGH Ra 2025/13/0022: grobes
      Verschulden fehlt bei fehlendem Verschulden oder leichter Fahrlässigkeit; Wertung des Aufrufers). Voreinstellung `offen`:
      nicht entschieden. Seit AP 209c `Wertung`, früher `Bool := false`. -/
  keinGrobesVerschulden : Grundlagen.Wertung.Wertung := .offen
  deriving Repr

/-- Ergebnis für den ersten Säumniszuschlag. „Kein Zuschlag“ hat einen eigenen Grund. -/
inductive Sz where
  /-- Spätestens am Fälligkeitstag entrichtet: keine Säumnis (Abs 1). -/
  | keinWeilRechtzeitig
  /-- Die Einhebung ist ausgesetzt (Abs 4 lit a). -/
  | keinWegenAussetzung
  /-- Säumnis höchstens fünf Tage und zuvor sechs Monate pünktlich (Abs 5). -/
  | keinWegenFuenfTagen
  /-- Auf Antrag nicht festzusetzen, weil kein grobes Verschulden vorliegt (Abs 7). -/
  | keinAufAntrag
  /-- Der Zuschlag erreicht 50 Euro nicht (Abs 10 Satz 1). -/
  | keinWegenBagatelle
  /-- Der erste Säumniszuschlag in Cent (2 Prozent, mindestens 50 Euro). -/
  | festgesetzt (cent : Nat)
  /-- Offen: Es wurde ein Antrag auf Herabsetzung gestellt, und ob den Abgabepflichtigen ein grobes Verschulden trifft, ist nicht
      entschieden (Abs 7). Entfällt der Zuschlag, wenn kein grobes Verschulden vorliegt, ist das Ergebnis `keinAufAntrag`, sonst
      `keinWegenBagatelle` oder `festgesetzt`. Kein anderer Grund ist feststehend (sonst steht er an seiner Stelle). Bei einem Rückstand
      unter 2 500 Euro wird in beiden Fällen nichts festgesetzt; die Sicht `zuschlagFestgesetztW` sagt dort `nein`. -/
  | grobesVerschuldenOffen
  deriving DecidableEq, Repr

/-- Die Säumnis in Tagen nach Abs 5 Satz 2: Tage nach dem Fälligkeitstag bis zur Entrichtung, ohne Samstage,
    Sonntage, gesetzliche Feiertage, Karfreitag und 24. Dezember (`AVG.Fristen.frei`).
    @key 10003940/p217/abs5/satz1, 10003940/p217/abs5/satz2 -/
def saeumnisTage (k : Kalender) (faellig entrichtet : Tag) : Nat :=
  ((List.range (entrichtet - faellig)).filter (fun i => !frei k (faellig + 1 + i))).length

/-- 2 Prozent des Betrags in Cent (Abs 2), ab einem halben Cent aufgerundet (§ 204 Abs 1). Die Grenzen nach § 217 Abs 10 und § 217a
    Z 3 prüft das Modell am ungerundeten Zuschlag (`betragCent * 2 < 500000`; Lesart: 49,995 Euro erreichen 50 Euro nicht). -/
def zweiProzent (betragCent : Nat) : Nat := (betragCent * 2 + 50) / 100

/-- Abs 7: Der Zuschlag entfällt auf Antrag, wenn den Abgabepflichtigen kein grobes Verschulden trifft: Kleene-„und“ aus der
    Tatsache des Antrags und der Wertung. Ohne Antrag ist das `nein`, auch bei offener Wertung (die Tatsache schlägt das
    Offene). -/
def Zahlung.herabsetzungW (z : Zahlung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool z.antragHerabsetzung) z.keinGrobesVerschulden

/-- Die Gründe, aus denen der erste Zuschlag aus den Tatsachen entfällt, in der Reihenfolge der Anzeige: Entrichtung spätestens am
    Fälligkeitstag (Abs 1), Aussetzung der Einhebung (Abs 4 lit a), Säumnis von höchstens fünf Tagen bei pünktlicher Vorgeschichte
    (Abs 5). `none`, wenn keiner vorliegt. Keiner dieser Gründe hängt an einer Wertung. -/
def festerGrund (k : Kalender) (z : Zahlung) : Option Sz :=
  if z.entrichtet ≤ z.faellig then some .keinWeilRechtzeitig
  else if z.ausgesetzt then some .keinWegenAussetzung
  else if saeumnisTage k z.faellig z.entrichtet ≤ 5 && z.puenktlichSechsMonate then some .keinWegenFuenfTagen
  else none

/-- § 217 Abs 1, 2, 4 lit a, 5, 7 und 10 Satz 1 BAO: der erste Säumniszuschlag, ohne die Sperren des § 217 Abs 4 lit b bis d, des
    § 323c Abs 15 und ohne die Grenze des § 217a Z 3 für Landes- und Gemeindeabgaben (dafür `ersterMitSperren`). Die Reihenfolge der
    Gründe, aus denen kein Zuschlag entsteht, dient nur der Anzeige; jeder Grund für sich schließt den
    Zuschlag aus. Die Gründe ohne Wertung (Fälligkeit, Aussetzung, fünf Tage) gehen vor: Was feststeht, schlägt das Offene. Erst
    danach entscheidet die Herabsetzung nach Abs 7 (`Zahlung.herabsetzungW`): `ja` ergibt `keinAufAntrag`, `offen` ergibt
    `grobesVerschuldenOffen`, `nein` führt zur Bagatellgrenze und zur Festsetzung.
    @key 10003940/p217/abs1, 10003940/p217/abs2, 10003940/p217/abs7
    @key 10003940/p217/abs4/satz1, 10003940/p217/abs10/satz1 -/
def erster (k : Kalender) (z : Zahlung) : Sz :=
  match festerGrund k z with
  | some s => s
  | none =>
    match z.herabsetzungW with
    | .ja => .keinAufAntrag
    | .offen => .grobesVerschuldenOffen
    | .nein =>
      if z.betragCent * 2 < 500000 then .keinWegenBagatelle
      else .festgesetzt (zweiProzent z.betragCent)

/-- Befund: Wer spätestens am Fälligkeitstag zahlt, zahlt nie einen Säumniszuschlag. -/
theorem rechtzeitig_nie_sz (k : Kalender) (z : Zahlung) (h : z.entrichtet ≤ z.faellig) :
    erster k z = .keinWeilRechtzeitig := by
  simp [erster, festerGrund, h]

/-- Befund: Ein festgesetzter erster Zuschlag ist genau 2 Prozent und erreicht mindestens 50 Euro. -/
theorem festgesetzt_ist_zwei_prozent (k : Kalender) (z : Zahlung) (c : Nat)
    (h : erster k z = .festgesetzt c) : c = zweiProzent z.betragCent ∧ 5000 ≤ c := by
  unfold erster at h
  rcases hf : festerGrund k z with _ | g
  · rw [hf] at h
    simp only at h
    split at h
    · simp at h
    · simp at h
    · split at h
      · simp at h
      · rename_i hlt
        injection h with h
        subst h
        exact ⟨rfl, by unfold zweiProzent; omega⟩
  · rw [hf] at h
    unfold festerGrund at hf
    split at hf <;> (try split at hf) <;> (try split at hf) <;> simp_all

/-- Befund: Bei einem Rückstand unter 2 500 Euro (250 000 Cent) wird nie ein Säumniszuschlag
    festgesetzt (2 Prozent wären unter 50 Euro). -/
theorem unter_2500_euro_nie_sz (k : Kalender) (z : Zahlung) (h : z.betragCent < 250000) (c : Nat) :
    erster k z ≠ .festgesetzt c := by
  intro hc
  unfold erster at hc
  rcases hf : festerGrund k z with _ | g
  · rw [hf] at hc
    simp only at hc
    split at hc
    · cases hc
    · cases hc
    · split at hc
      · cases hc
      · omega
  · rw [hf] at hc
    unfold festerGrund at hf
    split at hf <;> (try split at hf) <;> (try split at hf) <;> simp_all

/-- Beispiele für jeden Ausgang. Fälligkeitstag Montag 4. Jänner 2027, Rückstand 6 000 Euro. Entrichtet am
    4. Jänner: kein Zuschlag. Am 8. Jänner (Werktage 5., 7., 8. Jänner, der 6. Jänner ist ein Feiertag,
    also drei Tage) und zuvor pünktlich: kein Zuschlag; sonst 120 Euro. Am 15. Jänner (acht Werktage): auch
    bei pünktlicher Vorgeschichte 120 Euro. Bei Aussetzung: keiner. Mit Antrag und entschiedenem „kein grobes Verschulden“
    (`ja`): keiner; ohne Antrag nützt das nicht. Bei 1 000 Euro Rückstand: Zuschlag 20 Euro, nicht festgesetzt. -/
theorem erster_sz_beispiele :
    let f := tagNr 2027 1 4
    let z : Zahlung := { betragCent := 600000, faellig := f, entrichtet := f }
    erster kalender2026 z = .keinWeilRechtzeitig ∧
    saeumnisTage kalender2026 f (tagNr 2027 1 8) = 3 ∧
    saeumnisTage kalender2026 f (tagNr 2027 1 15) = 8 ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 8, puenktlichSechsMonate := true }
      = .keinWegenFuenfTagen ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 8 } = .festgesetzt 12000 ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 15, puenktlichSechsMonate := true }
      = .festgesetzt 12000 ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 15, ausgesetzt := true }
      = .keinWegenAussetzung ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 15, antragHerabsetzung := true,
                                 keinGrobesVerschulden := .ja } = .keinAufAntrag ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 15, antragHerabsetzung := false,
                                 keinGrobesVerschulden := .ja } = .festgesetzt 12000 ∧
    erster kalender2026 { z with betragCent := 100000, entrichtet := tagNr 2027 1 15 }
      = .keinWegenBagatelle := by
  decide

/-! ## Offenes grobes Verschulden: Verhaltenserhalt, Monotonie, Exaktheit, Vollständigkeit (AP 209c) -/

/-- **Satz (Verhalten wie bisher):** Ist die Wertung `keinGrobesVerschulden` entschieden (`ja` oder `nein`), rechnet `erster` wie die
    frühere Bool-Fassung (`keinGrobesVerschulden : Bool`, `ja` als `true`): Fälligkeit, Aussetzung, fünf Tage, dann Antrag ohne
    grobes Verschulden, dann Bagatelle, sonst festgesetzt. -/
theorem erster_wie_bisher (k : Kalender) (z : Zahlung) (h : z.keinGrobesVerschulden ≠ .offen) :
    erster k z =
      if z.entrichtet ≤ z.faellig then .keinWeilRechtzeitig
      else if z.ausgesetzt then .keinWegenAussetzung
      else if saeumnisTage k z.faellig z.entrichtet ≤ 5 && z.puenktlichSechsMonate then .keinWegenFuenfTagen
      else if z.antragHerabsetzung && decide (z.keinGrobesVerschulden = .ja) then .keinAufAntrag
      else if z.betragCent * 2 < 500000 then .keinWegenBagatelle
      else .festgesetzt (zweiProzent z.betragCent) := by
  unfold erster festerGrund Zahlung.herabsetzungW
  by_cases h1 : z.entrichtet ≤ z.faellig
  · simp [h1]
  by_cases h2 : z.ausgesetzt = true
  · simp [h1, h2]
  by_cases h3 : (decide (saeumnisTage k z.faellig z.entrichtet ≤ 5) && z.puenktlichSechsMonate) = true
  · simp only [h1, h2, h3, ite_true, ite_false, Bool.false_eq_true]
  · simp only [h1, h2, h3, ite_false, Bool.false_eq_true]
    cases ha : z.antragHerabsetzung <;> cases hk : z.keinGrobesVerschulden <;>
      simp_all [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- Die Zahlung als Eingabe: `z'` verfeinert `z`, wenn es sich nur in der Wertung `keinGrobesVerschulden` unterscheidet und diese
    verfeinert; entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Zahlung :=
  ⟨fun z z' => ∃ w, z' = { z with keinGrobesVerschulden := w } ∧
      Grundlagen.Wertung.Wertung.Verfeinert z.keinGrobesVerschulden w,
   fun z => z.keinGrobesVerschulden ≠ .offen⟩

/-- Der erste Säumniszuschlag als flacher Ergebnistyp mit dem Offen-Ausgang `Sz.grobesVerschuldenOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Sz :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Sz.grobesVerschuldenOffen

/-- Hilfssatz: Die Gründe aus den Tatsachen lesen das grobe Verschulden nicht. -/
private theorem festerGrund_mit (k : Kalender) (z : Zahlung) (w : Grundlagen.Wertung.Wertung) :
    festerGrund k { z with keinGrobesVerschulden := w } = festerGrund k z := rfl

/-- Hilfssatz: Ohne Antrag auf Herabsetzung steht die Herabsetzung fest nicht an. -/
private theorem herab_ohne_antrag (z : Zahlung) (h : z.antragHerabsetzung = false) : z.herabsetzungW = .nein := by
  simp [Zahlung.herabsetzungW, h, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- Hilfssatz: Mit Antrag hängt die Herabsetzung allein am groben Verschulden. -/
private theorem herab_mit_antrag (z : Zahlung) (h : z.antragHerabsetzung = true) :
    z.herabsetzungW = z.keinGrobesVerschulden := by
  unfold Zahlung.herabsetzungW
  rw [h]
  cases z.keinGrobesVerschulden <;> rfl

/-- Hilfssatz: Liegt ein fester Grund vor, ist er das Ergebnis. -/
private theorem erster_some (k : Kalender) (z : Zahlung) (g : Sz) (h : festerGrund k z = some g) : erster k z = g := by
  simp [erster, h]

/-- Hilfssatz: Liegt kein fester Grund vor, entscheidet die Herabsetzung. -/
private theorem erster_none (k : Kalender) (z : Zahlung) (h : festerGrund k z = none) :
    erster k z =
      match z.herabsetzungW with
      | .ja => Sz.keinAufAntrag
      | .offen => Sz.grobesVerschuldenOffen
      | .nein =>
        if z.betragCent * 2 < 500000 then Sz.keinWegenBagatelle
        else Sz.festgesetzt (zweiProzent z.betragCent) := by
  simp only [erster, h]

/-- **Satz (Monotonie, `erster`, Schnittstelle):** Entscheidet man das grobe Verschulden, verfeinert sich das Ergebnis: Ein offenes
    Ergebnis darf sich entscheiden, ein entschiedenes bleibt gleich (`Monoton.bestimmt_bleibt`). -/
theorem erster_monoton (k : Kalender) : Grundlagen.WertungSchnittstelle.Monoton (erster k) := by
  rintro z _ ⟨w, rfl, hw⟩
  show erster k z = .grobesVerschuldenOffen ∨ erster k z = erster k { z with keinGrobesVerschulden := w }
  rcases hfz : festerGrund k z with _ | g
  · rw [erster_none k z hfz, erster_none k _ ((festerGrund_mit k z w).trans hfz)]
    by_cases ha : z.antragHerabsetzung = true
    · rw [herab_mit_antrag z ha, herab_mit_antrag { z with keinGrobesVerschulden := w } ha]
      rcases hw with h | h
      · left; simp [h]
      · right; simp [h]
    · have ha' : z.antragHerabsetzung = false := by simpa using ha
      rw [herab_ohne_antrag z ha', herab_ohne_antrag { z with keinGrobesVerschulden := w } ha']
      right; rfl
  · rw [erster_some k z g hfz, erster_some k _ g ((festerGrund_mit k z w).trans hfz)]
    right; rfl

/-- Hilfssatz: Ein Grund aus den Tatsachen ist nie der Offen-Ausgang. -/
private theorem festerGrund_ne_offen (k : Kalender) (z : Zahlung) (g : Sz) (h : festerGrund k z = some g) :
    g ≠ .grobesVerschuldenOffen := by
  unfold festerGrund at h
  split at h
  · injection h with h; subst h; simp
  split at h
  · injection h with h; subst h; simp
  split at h
  · injection h with h; subst h; simp
  · simp at h

/-- **Satz (Exaktheit, `erster`, Schnittstelle):** Ist das Ergebnis `grobesVerschuldenOffen`, gibt es zwei Verfeinerungen des groben
    Verschuldens mit entschiedenen, verschiedenen Ergebnissen: `ja` ergibt `keinAufAntrag`, `nein` die Bagatelle oder die
    Festsetzung. Die Wertung kommt im Ausdruck genau einmal vor (read-once). -/
theorem erster_exakt (k : Kalender) : Grundlagen.WertungSchnittstelle.Exakt (erster k) := by
  intro z ho
  have ho' : erster k z = .grobesVerschuldenOffen := Decidable.of_not_not ho
  have hf : festerGrund k z = none := by
    rcases hfz : festerGrund k z with _ | g
    · rfl
    · exfalso
      unfold erster at ho'
      rw [hfz] at ho'
      exact festerGrund_ne_offen k z g hfz ho'
  have hz : z.keinGrobesVerschulden = .offen ∧ z.antragHerabsetzung = true := by
    unfold erster at ho'
    rw [hf] at ho'
    simp only [] at ho'
    cases ha : z.antragHerabsetzung <;> cases hk : z.keinGrobesVerschulden <;>
      simp only [Zahlung.herabsetzungW, ha, hk, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool] at ho' <;>
      first
        | exact ⟨rfl, rfl⟩
        | (split at ho' <;> cases ho')
        | cases ho'
  obtain ⟨hk, ha⟩ := hz
  have hf1 : festerGrund k { z with keinGrobesVerschulden := .ja } = none := (festerGrund_mit k z _).trans hf
  have hf2 : festerGrund k { z with keinGrobesVerschulden := .nein } = none := (festerGrund_mit k z _).trans hf
  have e1 : erster k { z with keinGrobesVerschulden := .ja } = .keinAufAntrag := by
    rw [erster_none k _ hf1, herab_mit_antrag { z with keinGrobesVerschulden := .ja } ha]
  have e2 : erster k { z with keinGrobesVerschulden := .nein } = .keinWegenBagatelle ∨
      ∃ c, erster k { z with keinGrobesVerschulden := .nein } = .festgesetzt c := by
    rw [erster_none k _ hf2, herab_mit_antrag { z with keinGrobesVerschulden := .nein } ha]
    by_cases hb : z.betragCent * 2 < 500000
    · left
      simp [hb]
    · right
      exact ⟨zweiProzent z.betragCent, by simp [hb]⟩
  refine ⟨{ z with keinGrobesVerschulden := .ja }, { z with keinGrobesVerschulden := .nein },
    ⟨.ja, rfl, hk ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _⟩,
    ⟨.nein, rfl, hk ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _⟩, ?_, ?_, ?_⟩
  · show erster k { z with keinGrobesVerschulden := .ja } ≠ .grobesVerschuldenOffen
    rw [e1]; simp
  · show erster k { z with keinGrobesVerschulden := .nein } ≠ .grobesVerschuldenOffen
    rcases e2 with h | ⟨c, h⟩ <;> rw [h] <;> simp
  · show ¬ (erster k { z with keinGrobesVerschulden := .ja } = .grobesVerschuldenOffen ∨
      erster k { z with keinGrobesVerschulden := .ja } = erster k { z with keinGrobesVerschulden := .nein })
    rw [e1]
    rcases e2 with h | ⟨c, h⟩ <;> rw [h] <;> simp

/-- **Satz (Vollständigkeit, `erster`, Schnittstelle):** Ist das grobe Verschulden entschieden, ist das Ergebnis nie
    `grobesVerschuldenOffen`. -/
theorem erster_vollstaendig (k : Kalender) : Grundlagen.WertungSchnittstelle.Vollstaendig (erster k) :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro z _ hz ⟨w, rfl, hw⟩
        have := Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hw hz
        rw [← this])
    (erster_exakt k)

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Zahlung` (`erster_vollstaendig`). -/
example (k : Kalender) :
    let z : Zahlung := { betragCent := 1000000, faellig := 100, entrichtet := 120,
                         antragHerabsetzung := true, keinGrobesVerschulden := .ja }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden z ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (erster k z) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ betragCent := 1000000, faellig := 100, entrichtet := 120,
         antragHerabsetzung := true, keinGrobesVerschulden := .ja } : Zahlung) := by
    intro h; cases h
  exact ⟨h, erster_vollstaendig k _ h⟩

/-- **Satz (Monotonie und Exaktheit, `erster`, Schnittstelle):** `erster_monoton` und `erster_exakt`; damit ist das Ergebnis
    offen genau dann, wenn zwei Verfeinerungen des groben Verschuldens verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem erster_monoton_exakt (k : Kalender) :
    Grundlagen.WertungSchnittstelle.Monoton (erster k) ∧ Grundlagen.WertungSchnittstelle.Exakt (erster k) :=
  ⟨erster_monoton k, erster_exakt k⟩

/-- **Satz (feststehend schlägt offen, § 217 Abs 7):** Ohne Antrag auf Herabsetzung ist das grobe Verschulden ohne Belang: Jede
    Wertung ergibt dasselbe Ergebnis, auch `offen`. -/
theorem erster_ohne_antrag_unabhaengig (k : Kalender) (z : Zahlung) (h : z.antragHerabsetzung = false)
    (w : Grundlagen.Wertung.Wertung) :
    erster k { z with keinGrobesVerschulden := w } = erster k z := by
  rcases hfz : festerGrund k z with _ | g
  · rw [erster_none k _ ((festerGrund_mit k z w).trans hfz), erster_none k z hfz,
      herab_ohne_antrag { z with keinGrobesVerschulden := w } h, herab_ohne_antrag z h]
  · rw [erster_some k z g hfz, erster_some k _ g ((festerGrund_mit k z w).trans hfz)]

/-- **Beispiel (offenes grobes Verschulden, AP 209c):** Fälligkeitstag Montag 4. Jänner 2027, Rückstand 6 000 Euro, entrichtet am
    15. Jänner (acht Werktage). Mit Antrag auf Herabsetzung und offenem Verschulden (die Voreinstellung) ist das Ergebnis offen;
    mit `ja` entfällt der Zuschlag auf Antrag, mit `nein` werden 120 Euro festgesetzt. Ohne Antrag bleibt es bei 120 Euro, was
    immer zum Verschulden gilt (die Tatsache schlägt das Offene). Bei 1 000 Euro Rückstand und `nein` greift die Bagatellgrenze,
    bei offenem Verschulden bleibt der Ausgang offen. Was feststeht, schlägt das Offene: Rechtzeitige Zahlung, Aussetzung und
    fünf Tage mit pünktlicher Vorgeschichte ergeben ihren Grund, auch mit Antrag und offenem Verschulden. -/
theorem erster_offen_beispiele :
    let f := tagNr 2027 1 4
    let z : Zahlung := { betragCent := 600000, faellig := f, entrichtet := tagNr 2027 1 15, antragHerabsetzung := true }
    z.keinGrobesVerschulden = .offen ∧
    erster kalender2026 z = .grobesVerschuldenOffen ∧
    erster kalender2026 { z with keinGrobesVerschulden := .ja } = .keinAufAntrag ∧
    erster kalender2026 { z with keinGrobesVerschulden := .nein } = .festgesetzt 12000 ∧
    erster kalender2026 { z with antragHerabsetzung := false } = .festgesetzt 12000 ∧
    erster kalender2026 { z with betragCent := 100000 } = .grobesVerschuldenOffen ∧
    erster kalender2026 { z with betragCent := 100000, keinGrobesVerschulden := .nein } = .keinWegenBagatelle ∧
    erster kalender2026 { z with entrichtet := f } = .keinWeilRechtzeitig ∧
    erster kalender2026 { z with ausgesetzt := true } = .keinWegenAussetzung ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 8, puenktlichSechsMonate := true } = .keinWegenFuenfTagen ∧
    erster kalender2026 { z with entrichtet := tagNr 2027 1 8 } = .grobesVerschuldenOffen := by
  decide

/-! ## Sicht ohne Grund: Wird der erste Zuschlag festgesetzt? (Paket F2, Bericht A1) -/

/-- Hilfsdefinition: Kein fester Grund entfällt, und 2 Prozent des Betrags erreichen 50 Euro (Abs 10 Satz 1). Eine Tatsache der
    Zahlung, unabhängig von der Wertung. -/
def festsetzbar (k : Kalender) (z : Zahlung) : Bool :=
  (festerGrund k z).isNone && !decide (z.betragCent * 2 < 500000)

/-- **Sicht `…W` neben `erster` (Paket F2):** Wird der erste Säumniszuschlag festgesetzt (§ 217 Abs 1, 2, 7, 10)? `ja` genau bei
    `Sz.festgesetzt`, `nein` bei jedem anderen Ausgang außer `Sz.grobesVerschuldenOffen` und auch dort, wo kein Zuschlag festgesetzt
    werden kann, gleich wie das Verschulden ausgeht (Bagatelle: `keinAufAntrag` gegen `keinWegenBagatelle`); `offen` nur, wenn die
    Antwort am groben Verschulden hängt. Ändert kein bestehendes Ergebnis; Kleene-`und` aus der festen Tatsache `festsetzbar` und der
    Verneinung der Herabsetzung (`Zahlung.herabsetzungW`). -/
def zuschlagFestgesetztW (k : Kalender) (z : Zahlung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool (festsetzbar k z))
    (Grundlagen.Wertung.Wertung.nicht z.herabsetzungW)

/-- Hilfssatz: Ein Grund aus den Tatsachen ist nie eine Festsetzung. -/
private theorem festerGrund_ne_festgesetzt (k : Kalender) (z : Zahlung) (g : Sz) (h : festerGrund k z = some g) (c : Nat) :
    g ≠ .festgesetzt c := by
  unfold festerGrund at h
  split at h
  · injection h with h; subst h; simp
  split at h
  · injection h with h; subst h; simp
  split at h
  · injection h with h; subst h; simp
  · simp at h

/-- **Satz (Sicht und Ergebnis):** `zuschlagFestgesetztW` ist `ja` genau dann, wenn `erster` einen Zuschlag festsetzt. -/
theorem zuschlagFestgesetztW_ja_gdw (k : Kalender) (z : Zahlung) :
    zuschlagFestgesetztW k z = .ja ↔ ∃ c, erster k z = .festgesetzt c := by
  unfold zuschlagFestgesetztW festsetzbar
  rcases hfz : festerGrund k z with _ | g
  · rw [erster_none k z hfz]
    cases hw : z.herabsetzungW <;> by_cases hb : z.betragCent * 2 < 500000 <;>
      simp [hb, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.nicht]
  · rw [erster_some k z g hfz]
    simp only [Option.isNone_some, Bool.false_and, Grundlagen.Wertung.Wertung.ofBool]
    constructor
    · intro h; simp [Grundlagen.Wertung.Wertung.und] at h
    · rintro ⟨c, hc⟩; exact absurd hc (festerGrund_ne_festgesetzt k z g hfz c)

/-- **Satz (die Sicht ist nie gröber als das Ergebnis):** Ist `zuschlagFestgesetztW` offen, ist `erster` `grobesVerschuldenOffen`. Wo
    das Ergebnis entschieden ist, ist also auch die Sicht entschieden (`ja` genau bei `festgesetzt`, nach
    `zuschlagFestgesetztW_ja_gdw`). -/
theorem zuschlagFestgesetztW_offen_dann_grobesVerschuldenOffen (k : Kalender) (z : Zahlung)
    (h : zuschlagFestgesetztW k z = .offen) : erster k z = .grobesVerschuldenOffen := by
  revert h
  unfold zuschlagFestgesetztW festsetzbar
  rcases hfz : festerGrund k z with _ | g
  · rw [erster_none k z hfz]
    cases hw : z.herabsetzungW <;> by_cases hb : z.betragCent * 2 < 500000 <;>
      simp [hb, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.nicht]
  · simp [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- **Satz (Monotonie und Exaktheit, `zuschlagFestgesetztW`, Schnittstelle):** Entscheidet man das grobe Verschulden, verfeinert sich die
    Sicht, und sie ist genau dann offen, wenn zwei Verfeinerungen verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). Aus `Monoton.ofBool_und_fest`, `Exakt.ofBool_und_fest`, `Exakt.nicht` und der
    Herabsetzung (das Verschulden geht höchstens einmal ein). -/
theorem zuschlagFestgesetztW_monoton_exakt (k : Kalender) :
    Grundlagen.WertungSchnittstelle.Monoton (zuschlagFestgesetztW k) ∧
      Grundlagen.WertungSchnittstelle.Exakt (zuschlagFestgesetztW k) := by
  have hb : ∀ z z' : Zahlung, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert z z' →
      festsetzbar k z' = festsetzbar k z := by
    rintro z _ ⟨w, rfl, _⟩; rfl
  have hm : Grundlagen.WertungSchnittstelle.Monoton (fun z : Zahlung => Grundlagen.Wertung.Wertung.nicht z.herabsetzungW) := by
    rintro z _ ⟨w, rfl, hw⟩
    exact Grundlagen.Wertung.Wertung.nicht_mono
      (Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hw)
  have he : Grundlagen.WertungSchnittstelle.Exakt (fun z : Zahlung => Grundlagen.Wertung.Wertung.nicht z.herabsetzungW) :=
    Grundlagen.WertungSchnittstelle.Exakt.nicht
      (Grundlagen.WertungSchnittstelle.Exakt.zerlegt
        (g := fun (z : Zahlung) (c : Grundlagen.Wertung.Wertung) =>
          Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.ofBool z.antragHerabsetzung) c)
        (r := fun (z : Zahlung) => z.keinGrobesVerschulden)
        (fun z => Grundlagen.WertungSchnittstelle.Exakt.ofBool_und z.antragHerabsetzung
          Grundlagen.WertungSchnittstelle.exakt_wertung)
        (by rintro z _ ⟨w, rfl, _⟩; rfl)
        (fun z c h => ⟨{ z with keinGrobesVerschulden := c }, ⟨c, rfl, h⟩, rfl⟩))
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.ofBool_und_fest (festsetzbar k) hb hm,
    Grundlagen.WertungSchnittstelle.Exakt.ofBool_und_fest (festsetzbar k) hb he⟩

/-- **Satz (Monotonie, `zuschlagFestgesetztW`):** Aus `zuschlagFestgesetztW_monoton_exakt`. -/
theorem zuschlagFestgesetztW_monoton (k : Kalender) :
    Grundlagen.WertungSchnittstelle.Monoton (zuschlagFestgesetztW k) := (zuschlagFestgesetztW_monoton_exakt k).1

/-- **Satz (Exaktheit, `zuschlagFestgesetztW`):** Aus `zuschlagFestgesetztW_monoton_exakt`. -/
theorem zuschlagFestgesetztW_exakt (k : Kalender) :
    Grundlagen.WertungSchnittstelle.Exakt (zuschlagFestgesetztW k) := (zuschlagFestgesetztW_monoton_exakt k).2

/-- **Beispiel (Sicht `zuschlagFestgesetztW`, jeder Ausgang):** Fälligkeitstag Montag 4. Jänner 2027, Rückstand 6 000 Euro, entrichtet am
    15. Jänner (acht Werktage), Antrag auf Herabsetzung. Mit `nein` beim Verschulden ist die Sicht `ja` (120 Euro), mit `ja` `nein`
    (`keinAufAntrag`), mit der Voreinstellung `offen`, wie `erster`. Ohne Antrag `ja`. Bei 1 000 Euro Rückstand ist `erster`
    `grobesVerschuldenOffen`, die Sicht aber `nein` (in beiden Verfeinerungen wird nichts festgesetzt). Rechtzeitige Zahlung,
    Aussetzung und fünf Tage mit pünktlicher Vorgeschichte: `nein`. -/
theorem zuschlagFestgesetztW_beispiele :
    let f := tagNr 2027 1 4
    let z : Zahlung := { betragCent := 600000, faellig := f, entrichtet := tagNr 2027 1 15, antragHerabsetzung := true }
    zuschlagFestgesetztW kalender2026 { z with keinGrobesVerschulden := .nein } = .ja ∧
    zuschlagFestgesetztW kalender2026 { z with keinGrobesVerschulden := .ja } = .nein ∧
    zuschlagFestgesetztW kalender2026 z = .offen ∧
    zuschlagFestgesetztW kalender2026 { z with antragHerabsetzung := false } = .ja ∧
    erster kalender2026 { z with betragCent := 100000 } = .grobesVerschuldenOffen ∧
    zuschlagFestgesetztW kalender2026 { z with betragCent := 100000 } = .nein ∧
    zuschlagFestgesetztW kalender2026 { z with betragCent := 250000 } = .offen ∧
    zuschlagFestgesetztW kalender2026 { z with entrichtet := f } = .nein ∧
    zuschlagFestgesetztW kalender2026 { z with ausgesetzt := true } = .nein ∧
    zuschlagFestgesetztW kalender2026 { z with entrichtet := tagNr 2027 1 8, puenktlichSechsMonate := true } = .nein := by
  decide

/-! ## Zweiter und dritter Säumniszuschlag (§ 217 Abs 3) -/

/-- § 217 Abs 3 Satz 1 BAO: Stichtag des zweiten Säumniszuschlags, drei Monate nach dem Eintritt der
    Vollstreckbarkeit (§ 226, ein Datum, das der Aufrufer liefert).
    @key 10003940/p217/abs3/satz1, 10003940/p217/abs3/satz3 -/
def stichtag2 (k : Kalender) (vollstreckbar : Datum) : Tag := fristEnde k (.monate 3) vollstreckbar

/-- § 217 Abs 3 Satz 2 BAO, vereinfacht: Stichtag des dritten Säumniszuschlags, sechs Monate nach dem
    Eintritt der Vollstreckbarkeit (siehe Annahmen).
    @key 10003940/p217/abs3/satz2 -/
def stichtag3 (k : Kalender) (vollstreckbar : Datum) : Tag := fristEnde k (.monate 6) vollstreckbar

/-- § 217 Abs 3 Satz 3 BAO: 1 Prozent des zum Stichtag nicht entrichteten Betrags (Cent, abgerundet). -/
def einProzent (offenCent : Nat) : Nat := offenCent / 100

/-- Die nominale Summe der drei Säumniszuschläge ohne Bagatellgrenze: 2 Prozent des Rückstands, 1 Prozent
    des zum zweiten Stichtag und 1 Prozent des zum dritten Stichtag offenen Betrags. -/
def szSumme (betragCent offen2 offen3 : Nat) : Nat := zweiProzent betragCent + einProzent offen2 + einProzent offen3

/-- Befund: Alle drei Säumniszuschläge zusammen betragen nominal höchstens 4 Prozent des Rückstands, wenn der
    offene Betrag nie wächst (zum zweiten Stichtag höchstens der Rückstand, zum dritten höchstens der
    zum zweiten offene). -/
theorem sz_hoechstens_vier_prozent (betrag offen2 offen3 : Nat) (h2 : offen2 ≤ betrag) (h3 : offen3 ≤ offen2) :
    szSumme betrag offen2 offen3 ≤ betrag * 4 / 100 := by
  unfold szSumme zweiProzent einProzent
  omega

/-- Beispiele: Rückstand 6 000 Euro (600 000 Cent), vollstreckbar am 4. Jänner 2027: Stichtag 4. April 2027
    (ein Sonntag, also Montag 5. April 2027); Summe 120 + 60 + 60 Euro bei unverändertem Rückstand,
    120 + 60 + 30 Euro, wenn zum dritten Stichtag nur noch 3 000 Euro offen sind. -/
theorem sz_summe_beispiele :
    szSumme 600000 600000 600000 = 24000 ∧ szSumme 600000 600000 300000 = 21000 ∧
    stichtag2 kalender2026 ⟨2027, 1, 4⟩ = tagNr 2027 4 5 := by
  decide

/-! ## Stundung und Raten (§ 212) -/

/-- Ergebnis der Prüfung der Voraussetzungen des § 212 Abs 1. -/
inductive Zahlungserleichterung where
  /-- Die Voraussetzungen liegen vor; die Behörde entscheidet nach Ermessen („kann“). -/
  | ermessen
  /-- Keine erhebliche Härte: Stundung und Raten sind nicht möglich. -/
  | keineErheblicheHaerte
  /-- Die Einbringlichkeit ist gefährdet und nicht glaubhaft entkräftet: nicht möglich. -/
  | einbringlichkeitGefaehrdet
  deriving DecidableEq, Repr

/-- § 212 Abs 1 Satz 1 und 2 BAO: Die Voraussetzungen der Stundung bzw. Ratenbewilligung. Die Gefährdung
    der Einbringlichkeit ist nach Satz 2 nicht anzunehmen, wenn der Abgabepflichtige glaubhaft macht,
    die Abgaben binnen angemessener Frist entrichten zu können.
    @key 10003940/p212/abs1 -/
def zahlungserleichterung (erheblicheHaerte gefaehrdet glaubhaftInAngemessenerFrist : Bool) :
    Zahlungserleichterung :=
  if !erheblicheHaerte then .keineErheblicheHaerte
  else if gefaehrdet && !glaubhaftInAngemessenerFrist then .einbringlichkeitGefaehrdet
  else .ermessen

/-- Befund: Ohne erhebliche Härte nie eine Zahlungserleichterung, gleich was sonst vorliegt. -/
theorem ohne_haerte_nie_erleichterung (g h : Bool) :
    zahlungserleichterung false g h = .keineErheblicheHaerte := by
  simp [zahlungserleichterung]

/-- Befund: Glaubhaft gemachte Zahlungsfähigkeit beseitigt den Gefährdungsgrund. -/
theorem glaubhaft_beseitigt_gefaehrdung (g : Bool) : zahlungserleichterung true g true = .ermessen := by
  simp [zahlungserleichterung]

/-- Beispiele (alle Ausgänge). -/
theorem zahlungserleichterung_beispiele :
    zahlungserleichterung true false false = .ermessen ∧
    zahlungserleichterung false false false = .keineErheblicheHaerte ∧
    zahlungserleichterung true true false = .einbringlichkeitGefaehrdet ∧
    zahlungserleichterung true true true = .ermessen := by
  decide

/-- § 212 Abs 2 lit b BAO: Der Stundungszinssatz in Basispunkten pro Jahr: Basiszinssatz plus 4,5 Prozent
    (450 Basispunkte). Der Basiszinssatz ist ein Parameter und kann negativ sein. -/
def stundungszinssatzBp (basiszinssatzBp : Int) : Int := basiszinssatzBp + 450

/-- Stundungszinsen in Cent für `tage` Tage (Vereinfachung: Jahr zu 365 Tagen, abgerundet). -/
def stundungszinsenCent (betragCent : Nat) (tage : Nat) (basiszinssatzBp : Int) : Int :=
  (betragCent : Int) * stundungszinssatzBp basiszinssatzBp * tage / (10000 * 365)

/-- § 212 Abs 2 Satz 4 BAO: Stundungszinsen unter 50 Euro werden nicht festgesetzt (`none`). -/
def stundungszinsenFestgesetzt (betragCent tage : Nat) (basiszinssatzBp : Int) : Option Int :=
  let z := stundungszinsenCent betragCent tage basiszinssatzBp
  if z < 5000 then none else some z

/-- § 212 Abs 3 Satz 1 BAO: Ende der Nachfrist nach dem Widerruf einer Zahlungserleichterung, ein Monat ab
    der Bekanntgabe des Widerrufsbescheids.
    @key 10003940/p212/abs3/satz1 -/
def nachfristEnde (k : Kalender) (bekanntgabe : Datum) : Tag := fristEnde k (.monate 1) bekanntgabe

/-- Befund: Je länger die Stundung, desto höher die Zinsen (bei gleichem Betrag und Satz, wenn der
    Satz nicht negativ ist). -/
theorem zinsen_monoton_in_tagen (b : Nat) (s : Int) (hs : 0 ≤ stundungszinssatzBp s) (t1 t2 : Nat)
    (h : t1 ≤ t2) : stundungszinsenCent b t1 s ≤ stundungszinsenCent b t2 s := by
  unfold stundungszinsenCent
  apply Int.ediv_le_ediv (by decide)
  have h' : (t1 : Int) ≤ t2 := by omega
  have h1 : stundungszinssatzBp s * t1 ≤ stundungszinssatzBp s * t2 :=
    Int.mul_le_mul_of_nonneg_left h' hs
  rw [Int.mul_assoc, Int.mul_assoc]
  exact Int.mul_le_mul_of_nonneg_left h1 (Int.natCast_nonneg b)

/-- Beispiele (Basiszinssatz 2 Prozent = 200 Basispunkte als erfundener Beispielwert, also 6,5 Prozent):
    Stundung von 50 000 Euro über 365 Tage: 3 250 Euro Zinsen; über 10 Tage von 10 000 Euro: 17,80 Euro,
    nicht festgesetzt (unter 50 Euro). Nachfrist nach Widerruf am 4. Dezember 2026: 4. Jänner 2027. -/
theorem stundung_beispiele :
    stundungszinsenFestgesetzt 5000000 365 200 = some 325000 ∧
    stundungszinsenFestgesetzt 1000000 10 200 = none ∧
    nachfristEnde kalender2026 ⟨2026, 12, 4⟩ = tagNr 2027 1 4 := by
  decide

/-! ## Sperren und Neuberechnung (§ 217 Abs 3, 4, 6, 8, 9 und 10 Satz 2) -/

/-- Die vier Umstände des § 217 Abs 4, soweit sie den Betrag erfassen. -/
structure Sperren4 where
  /-- lit a: Einhebung nach § 212a ausgesetzt. -/
  aussetzungEinhebung : Bool
  /-- lit b: Einbringung nach § 230 Abs 2, 3, 5 oder 6 gehemmt. -/
  hemmung230 : Bool
  /-- lit c: Zahlungsaufschub nach § 212 Abs 2 Satz 2, nicht durch Rückstandsausweis als beendet. -/
  aufschub212 : Bool
  /-- lit d: Einbringung nach § 231 ausgesetzt. -/
  aussetzungEinbringung : Bool
  deriving Repr

/-- § 217 Abs 4 lit a bis d: Ob Säumniszuschläge insoweit nicht zu entrichten sind.
    @key 10003940/p217/abs4/lita, 10003940/p217/abs4/litb, 10003940/p217/abs4/litc, 10003940/p217/abs4/litd -/
def sperreAbs4 (h : Sperren4) : Bool :=
  h.aussetzungEinhebung || h.hemmung230 || h.aufschub212 || h.aussetzungEinbringung

/-- § 323c Abs 15 und 16: Für Bundesabgaben mit Fälligkeit zwischen 15. März 2020 und 30. Juni 2021 keine Säumniszuschläge.
    @key 10003940/p323c/abs15, 10003940/p323c/abs16 -/
def ohneZuschlagCovid (bundesabgabe : Bool) (faellig : Tag) : Bool :=
  bundesabgabe && decide (tagNr 2020 3 15 ≤ faellig ∧ faellig ≤ tagNr 2021 6 30)

/-- § 217 Abs 4 samt Abs 1, 5, 7 und 10 und § 323c Abs 15: der erste Säumniszuschlag, wenn auch lit b bis d geprüft sind. `none` heißt: kein
    Zuschlag nach Abs 4 lit b bis d oder § 323c Abs 15. Bei Landes- und Gemeindeabgaben gilt statt der 50 Euro die Grenze von 5 Euro
    (§ 217a Z 3); sonst das Ergebnis von `erster`, wobei lit a als dessen Grund erscheint. -/
def ersterMitSperren (k : Kalender) (bundesabgabe : Bool) (z : Zahlung) (h : Sperren4) : Option Sz :=
  if h.hemmung230 || h.aufschub212 || h.aussetzungEinbringung || ohneZuschlagCovid bundesabgabe z.faellig then none
  else
    let r := erster k { z with ausgesetzt := z.ausgesetzt || h.aussetzungEinhebung }
    if !bundesabgabe ∧ r = .keinWegenBagatelle ∧ 50000 ≤ z.betragCent * 2 then some (.festgesetzt (zweiProzent z.betragCent))
    else some r

/-- Liegt ein Umstand des Abs 4 vor, wird nie ein erster Zuschlag festgesetzt. -/
theorem bao_abs4_nie_zuschlag (k : Kalender) (b : Bool) (z : Zahlung) (h : Sperren4) (hs : sperreAbs4 h = true) (c : Nat) :
    ersterMitSperren k b z h ≠ some (.festgesetzt c) := by
  unfold ersterMitSperren
  split
  · simp
  · rename_i hn
    have ha : h.aussetzungEinhebung = true := by
      simp [sperreAbs4] at hs hn
      rcases hs with ((hs | hs) | hs) | hs
      · exact hs
      · rw [hn.1.1.1] at hs; cases hs
      · rw [hn.1.1.2] at hs; cases hs
      · rw [hn.1.2] at hs; cases hs
    simp only [ha, Bool.or_true]
    have hr : erster k { z with ausgesetzt := true } = .keinWeilRechtzeitig ∨
        erster k { z with ausgesetzt := true } = .keinWegenAussetzung := by
      unfold erster festerGrund
      by_cases h1 : z.entrichtet ≤ z.faellig <;> simp [h1]
    rcases hr with hr | hr <;> simp [hr]

/-- § 217 Abs 3 Satz 4 und 5: Steht vor Ablauf der Dreimonatsfrist ein Umstand des Abs 4 entgegen, wird sie unterbrochen und läuft mit
    dessen Ende neu. `hindernis` ist Beginn und Ende des Umstands. Der Stichtag liegt nie vor dem ohne Hindernis; ein Ende vor dem
    Beginn ergibt `none`.
    @key 10003940/p217/abs3/satz4, 10003940/p217/abs3/satz5 -/
def stichtag2MitUnterbrechung (k : Kalender) (vollstreckbar : Datum) : Option (Datum × Datum) → Option Tag
  | none => some (stichtag2 k vollstreckbar)
  | some (beginn, ende) =>
    if ende.lt beginn then none
    else if beginn.toTag ≤ stichtag2 k vollstreckbar then some (max (stichtag2 k ende) (stichtag2 k vollstreckbar))
    else some (stichtag2 k vollstreckbar)

/-- § 217 Abs 6: Ergeht der Vollstreckungsbescheid vor Ende der Zahlungsfrist, entsteht der erste Zuschlag erst mit deren ungenütztem
    Ablauf, spätestens einen Monat nach dem Bescheid. Ergebnis: der letzte Tag, an dem noch ohne Zuschlag entrichtet werden kann.
    @key 10003940/p217/abs6 -/
def letzterTagAbs6 (k : Kalender) (fristende : Tag) (vollstreckungsbescheid : Datum) : Tag :=
  if vollstreckungsbescheid.toTag < fristende then min fristende (fristEnde k (.monate 1) vollstreckungsbescheid) else fristende

/-- § 217 Abs 8: Bei nachträglicher Herabsetzung (auch durch Gutschrift aus der Anrechnung von Vorauszahlungen oder Gutschriftszinsen) wird
    rückwirkend vom herabgesetzten Betrag gerechnet; Abs 10 gilt für das Ergebnis, bei Landes- und Gemeindeabgaben mit 5 Euro
    (§ 217a Z 3). `none`: nicht festzusetzen.
    @key 10003940/p217/abs8/satz1, 10003940/p217/abs8/lita, 10003940/p217/abs8/litb -/
def ersterNachHerabsetzung (bundesabgabe : Bool) (betragCent herabsetzungCent : Nat) : Option Nat :=
  let rest := betragCent - herabsetzungCent
  if (if bundesabgabe then 500000 else 50000) ≤ rest * 2 then some (zweiProzent rest) else none

/-- Die Herabsetzung macht den Zuschlag nie höher. -/
theorem bao_herabsetzung_nie_hoeher (bund : Bool) (b h c : Nat) (he : ersterNachHerabsetzung bund b h = some c) :
    c ≤ zweiProzent b := by
  simp only [ersterNachHerabsetzung] at he
  split at he
  all_goals split at he
  all_goals first
    | (cases he; unfold zweiProzent; omega)
    | cases he

/-- § 217 Abs 9: Wird eine Zahlungsfrist rückwirkend zuerkannt oder verlängert, ist auf Antrag von ihr aus zu rechnen.
    @key 10003940/p217/abs9 -/
def faelligNachAbs9 (antrag : Bool) (faellig neueFrist : Tag) : Tag := if antrag then max faellig neueFrist else faellig

/-- § 217 Abs 10 Satz 2: Bei selbst zu berechnenden Abgaben zählt für die Grenze (50 Euro, bei Landes- und Gemeindeabgaben 5 Euro,
    § 217a Z 3) die Summe der Zuschläge für die mit einem Bescheid geltend gemachten gleichartigen Nachforderungen.
    @key 10003940/p217/abs10/satz2 -/
def selbstberechnetFestzusetzen (bundesabgabe : Bool) (zuschlaegeCent : List Nat) : Bool :=
  decide ((if bundesabgabe then 5000 else 500) ≤ zuschlaegeCent.sum)

/-- Sperren, Herabsetzung (2 500 Euro ergeben genau 50 Euro, darunter nichts), rückwirkende Frist und Summe. -/
example : sperreAbs4 ⟨false, false, false, false⟩ = false ∧ sperreAbs4 ⟨true, false, false, false⟩ = true ∧
    sperreAbs4 ⟨false, true, false, false⟩ = true ∧ sperreAbs4 ⟨false, false, true, false⟩ = true ∧
    sperreAbs4 ⟨false, false, false, true⟩ = true ∧ ersterNachHerabsetzung true 600000 350000 = some 5000 ∧
    ersterNachHerabsetzung true 600000 350001 = none ∧ ersterNachHerabsetzung false 600000 575000 = some 500 ∧
    ersterNachHerabsetzung false 600000 575001 = none ∧ faelligNachAbs9 true 10 20 = 20 ∧ faelligNachAbs9 false 10 20 = 10 ∧
    faelligNachAbs9 true 20 10 = 20 ∧ selbstberechnetFestzusetzen true [2500, 2500] = true ∧
    selbstberechnetFestzusetzen true [2500, 2499] = false ∧ selbstberechnetFestzusetzen false [250, 250] = true ∧
    selbstberechnetFestzusetzen false [250, 249] = false := by
  decide

/-- § 323c Abs 15: beidseitig an den Randtagen; Landes- und Gemeindeabgaben nicht. -/
example : ohneZuschlagCovid true (tagNr 2020 3 14) = false ∧ ohneZuschlagCovid true (tagNr 2020 3 15) = true ∧
    ohneZuschlagCovid true (tagNr 2021 6 30) = true ∧ ohneZuschlagCovid true (tagNr 2021 7 1) = false ∧
    ohneZuschlagCovid false (tagNr 2020 6 1) = false := by
  decide +kernel

/-- § 217a Z 3: 1 000 Euro Rückstand ergeben 20 Euro: beim Bund nicht festzusetzen, bei Landes- und Gemeindeabgaben schon; 249,99 Euro
    ergeben 4,99 Euro und damit auch dort nichts. -/
example :
    let z : Zahlung := { betragCent := 100000, faellig := tagNr 2027 1 4, entrichtet := tagNr 2027 1 25 }
    ersterMitSperren kalender2026 true z ⟨false, false, false, false⟩ = some .keinWegenBagatelle ∧
    ersterMitSperren kalender2026 false z ⟨false, false, false, false⟩ = some (.festgesetzt 2000) ∧
    ersterMitSperren kalender2026 false { z with betragCent := 25000 } ⟨false, false, false, false⟩ = some (.festgesetzt 500) ∧
    ersterMitSperren kalender2026 false { z with betragCent := 24999 } ⟨false, false, false, false⟩ = some .keinWegenBagatelle ∧
    ersterMitSperren kalender2026 true z ⟨false, true, false, false⟩ = none := by
  decide +kernel

/-- Vollstreckbar am 1. Februar 2026: Stichtag 4. Mai (der 1. Mai ist ein Feiertag). Ein Hindernis von 1. März bis 1. Juni schiebt ihn auf
    den 1. September; eines erst nach dem Stichtag nicht. Abs 6: Frist bis 30. Juni, Vollstreckungsbescheid 10. März: 10. April. -/
example : stichtag2MitUnterbrechung kalender2026 ⟨2026, 2, 1⟩ none = some (tagNr 2026 5 4) ∧
    stichtag2MitUnterbrechung kalender2026 ⟨2026, 2, 1⟩ (some (⟨2026, 3, 1⟩, ⟨2026, 6, 1⟩)) = some (tagNr 2026 9 1) ∧
    stichtag2MitUnterbrechung kalender2026 ⟨2026, 2, 1⟩ (some (⟨2026, 6, 1⟩, ⟨2026, 7, 1⟩)) = some (tagNr 2026 5 4) ∧
    stichtag2MitUnterbrechung kalender2026 ⟨2026, 2, 1⟩ (some (⟨2026, 1, 1⟩, ⟨2026, 1, 15⟩)) = some (tagNr 2026 5 4) ∧
    stichtag2MitUnterbrechung kalender2026 ⟨2026, 2, 1⟩ (some (⟨2026, 3, 1⟩, ⟨2026, 3, 1⟩)) = some (tagNr 2026 6 1) ∧
    stichtag2MitUnterbrechung kalender2026 ⟨2026, 2, 1⟩ (some (⟨2026, 3, 2⟩, ⟨2026, 3, 1⟩)) = none ∧
    letzterTagAbs6 kalender2026 (tagNr 2026 6 30) ⟨2026, 3, 10⟩ = tagNr 2026 4 10 ∧
    letzterTagAbs6 kalender2026 (tagNr 2026 3 20) ⟨2026, 3, 10⟩ = tagNr 2026 3 20 ∧
    letzterTagAbs6 kalender2026 (tagNr 2026 3 1) ⟨2026, 3, 10⟩ = tagNr 2026 3 1 := by
  decide +kernel

/-- Die COVID-Ausnahme gilt nur für Bundesabgaben; ein Hindernis, das am letzten Tag der Dreimonatsfrist beginnt, unterbricht sie
    noch; ein Zuschlag von 49,99 Euro nach Herabsetzung wird nicht festgesetzt. -/
example :
    let z : Zahlung := { betragCent := 1000000, faellig := tagNr 2020 6 1, entrichtet := tagNr 2020 7 1 }
    ersterMitSperren kalender2026 true z ⟨false, false, false, false⟩ = none ∧
    ersterMitSperren kalender2026 false z ⟨false, false, false, false⟩ ≠ none ∧
    stichtag2MitUnterbrechung kalender2026 ⟨2026, 2, 1⟩ (some (⟨2026, 5, 4⟩, ⟨2026, 6, 1⟩)) = some (tagNr 2026 9 1) ∧
    ersterNachHerabsetzung true 249999 0 = none ∧ ersterNachHerabsetzung true 250025 0 = some 5001 ∧
    zweiProzent 24 = 0 ∧ zweiProzent 25 = 1 := by
  decide +kernel

end AustrianLawLean.BAO.Saeumnis
