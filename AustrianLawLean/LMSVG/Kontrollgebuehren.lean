import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.LMSVG.Valorisierung

/-!
# LMSVG-Kontrollgebührenverordnung: Gebühren für die Schlachttier- und Fleischuntersuchung in Großbetrieben (§§ 1 bis 5)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. LMSVG-Kontrollgebührenverordnung (BGBl. II Nr. 361/2007, Gesetzesnummer `20005579`): § 1 (`NOR40247760`, seit 26. 10. 2022), § 2 (`NOR40247761`,
seit 26. 10. 2022), § 3 (`NOR40193130`, seit 1. 7. 2017), § 4 (`NOR40193131`, seit 1. 7. 2017), § 5 (`NOR40247762`, seit 26. 10. 2022). Zum Vergleich gelesen: § 2 in der Fassung 1. 7. 2010 bis
25. 10. 2022 (`NOR40115673`), § 3 und § 4 in den Fassungen bis 30. 6. 2017 (`NOR40115668`, `NOR40115669`), § 5 in der Fassung bis 25. 10. 2022 (`NOR40115670`).

## Geltungsbeginn

* § 2 (Sätze) und § 5 Abs 4 und 8 (Zeiterfassung): Das Modell rechnet ab dem 1. Juli 2010. Die Beträge des § 2 sind in den Fassungen `NOR40115673` und `NOR40247761` gleich. Vor dem 26. Oktober 2022 fehlt der Satz zu den
  Zerlegungsbetrieben, und weitere Untersucher, die als Fachassistenten bei einer Gebietskörperschaft angestellt sind, bekamen die tatsächlichen Lohnkosten (dann `none`).
* § 3 (Zuschläge): Das Modell rechnet ab dem 1. Juli 2017 (§ 7 Abs 3); davor waren die Beträge für Rinder, Schweine, Geflügel und den Trichinen-Sachaufwand andere, die übrigen gleich.
* § 4 rechnet je Kalenderjahr: 2011 bis 2016 sind die früheren Ausgangsbeträge (0,05 und 0,09 Euro, `NOR40115669`), ab 2018 die Ausgangsbeträge des heutigen Verordnungstexts (`verordnungszuschlaege`, nicht die kundgemachten); 2017 ist für Milch und Eier offen (die Verordnung sagt nicht,
  wie ein Jahr mit zwei Beträgen zählt), Fischereierzeugnisse blieben bei 5 Euro. Vor 2011: `none`.
* § 1 Abs 1 Z 2 (Fassung BGBl. II Nr. 46/2010) und Abs 3 gelten seit dem 1. Juli 2010 (§ 7 Abs 2).
* Für frühere Stichtage geben die Funktionen `none`.

**Die Beträge der Verordnung sind nicht die Beträge, die heute vorgeschrieben werden.** § 64 Abs 6 LMSVG passt die Gebühren nach § 64 Abs 4 jährlich an den Verbraucherpreisindex an und lässt die neuen Beträge auf der
Homepage des Ministeriums kundmachen (`LMSVG.Valorisierung`). Die Sätze des § 2 aus zwei dieser Kundmachungen sind aufgenommen:

* **Kundmachung 2026** der Bundesministerin für Arbeit, Soziales, Gesundheit, Pflege und Konsumentenschutz (`saetze2026`): 22,80, 14,50, 18,60 Euro je Viertelstunde; 32,30 je Schlachttag, 11,60 je Untersuchungsplatz,
  16,60 je Hygienekontrolle. Die Seite des Ministeriums führt sie als gültig bis 31. 12. 2026.
* **Kundmachung 2027** (`saetze2027`): 23,50, 14,90, 19,20; 33,30, 12,00, 17,10 Euro. Die Seite führt sie als gültig ab 1. 1. 2027. Sie stützt sich für diese Verordnung auf §§ 61 Abs 4 und 64 Abs 6 LMSVG.

Quelle: verbrauchergesundheit.gv.at, Lebensmittel, Lebensmittelkontrolle, Gebühren, PDF ‚Valorisierung der in der LMSVG-EU-QuaDG-Abgabenverordnung und der LMSVG-Kontrollgebührenverordnung
festgesetzten Beträge‘ (Abruf 30. 12. 2026). `kundgemachteSaetze` gibt sie für Stichtage in den Jahren 2026 und 2027 aus, sonst `none` (frühere Jahre nicht aufgenommen, spätere noch nicht kundgemacht).
`verordnungssaetze` und `verordnungszuschlaege` sind die Ausgangsbeträge aus dem RIS und nicht die vorgeschriebenen. Die Kundmachungen ändern auch Beträge der §§ 3 und 4 (etwa § 4 Abs 1 Z 2 ab 2027
0,20 statt 0,11 Euro); diese sind nicht aufgenommen, `Zuschlaege` bleibt Eingabe.

Zitate:
* **§ 1 Abs 3:** „Diese Verordnung ist nicht auf Notschlachtungen gemäß Anhang III Abschnitt 1 Kapitel VI der Verordnung (EG) Nr. 853/2004 außerhalb der nach § 7 Abs. 4 der Fleischuntersuchungsverordnung 2006
  (FlUVO), BGBl. II Nr. 109/2006, festgelegten Schlachttage anzuwenden.“
* **§ 2 Abs 1 Z 2:** „für die weiteren amtlichen Untersucher im Sinne von Abs. 4 je 10,50 € und angefangene 1/4 Stunde bei der Tätigkeit gemäß Z 1;“ (Z 1: „16.50 € an Werktagen ausgenommen Samstagen für“, Z 3:
  „13.50 € an Werktagen ausgenommen Samstagen.“)
* **§ 2 Abs 2 Z 1:** „Untersuchungs- bzw. Schlachttag 23,45 € und je Untersuchungsplatz für ein amtliches Fleischuntersuchungsorgan bis zur maximalen Arbeitszeit gemäß § 7 Abs. 3 FlUVO 8,40 €; für darüberhinausgehende
  Arbeitszeiten ist je weiterem Untersuchungsplatz 8,40 € zu berechnen;“ (Z 2: „11,95 €“)
* **§ 2 Abs 3:** „Die Gebühren gemäß Abs. 1 und § 3 Abs. 1 Z 2 lit. b erster Halbsatz erhöhen sich für Tätigkeiten an Samstagen zwischen 05.30 und 22.00 Uhr um 50%, an Werktagen zwischen 22.00 und 05.30 Uhr und
  Sonn- und Feiertagen um 100%.“
* **§ 2 Abs 4 Satz 2:** „Sind gleichzeitig mehrere amtliche Untersucher in Betrieben tätig, so wird zwischen Erstuntersucher, der ein amtlicher Tierarzt sein muss, und weiteren Untersuchern, die auch amtliche
  Fachassistenten sein können, unterschieden.“ Satz 3 beginnt: „Diese Unterscheidung gilt nicht für Zerlegungsbetriebe,“
* **§ 3 Abs 1 Z 4:** „für Sachaufwand bei Kontrollen gemäß § 2 Abs. 1 Z 1 lit. d je beprobtem Tier 5,16 €.“
* **§ 3 Abs 3:** „Im Hinblick auf Abs. 1 Z 3 ist der Zuschlag“ … „jedoch nur dann zu tragen, wenn das Ergebnis der Untersuchung den Verdacht auf Rückstände oder Fleischmängel oder Keimgehalt bestätigt und der
  Schlachtkörper als nicht genusstauglich beurteilt wird;“
* **§ 4 Abs 2 Satz 2:** „Dabei sind im Nachhinein auch die Zuschläge für jene Kalenderjahre einzuheben, in denen keine Kontrollen gemäß § 2 Abs. 1 Z 3 stattgefunden haben.“
* **§ 5 Abs 4:** „Bei der Zeiterfassung ist eine zehnminütige Rüstzeit pro Untersuchungsplatz bis zur maximalen Arbeitszeit oder pro Kontrollvorgang gemäß § 2 Abs. 1 Z 1 lit. c oder Z 3 hinzuzuzählen. Diese Zeit
  ist auch zu berechnen, wenn weniger als die maximale Arbeitszeit gearbeitet wird oder trotz Anmeldung keine Schlachtung oder Hygienekontrolle stattfindet. Ebenso ist der Zuschlag gemäß § 2 Abs. 2 zu verrechnen.“
* **§ 5 Abs 8 Satz 2 und 3:** „Die ersten fünf Minuten der angefangenen 1/4 Stunde gemäß § 2 Abs. 1 sind nicht in Rechnung zu stellen. Die Summe der berechneten Zeit darf die Gesamtzeit der Anwesenheit der
  Aufsichtsorgane im Betrieb nicht überschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 30. Dezember 2026: Rechtssätze zum Titel der Verordnung (`Vwgh`, `Lvwg`, `Vfgh`: 0 Treffer) und `judikatur "LMSVG-Kontrollgebührenverordnung §2"` sowie `"LMSVG-KoGeV"` (`Justiz`: 0 Treffer);
Volltextsuche in Entscheidungstexten des LVwG: 4 Treffer (LVwG Tirol, etwa LVwG-2020/34/0633-13), die die Verordnung nur im Titel der Valorisierungskundmachung nennen, soweit gesehen.
**Kein Rechtssatz zu den Gebühren ist gefunden**; die Sätze folgen dem Wortlaut.

## Modellannahmen

1. Beträge in Cent. Die Zeit wird je Aufsichtsorgan und Kontrollvorgang in Minuten eingegeben; die Rüstzeit zählt zur Zeit, bevor auf Viertelstunden gerechnet wird (Lesart: § 5 Abs 4 zählt sie „bei der
   Zeiterfassung“ hinzu).
2. „Die ersten fünf Minuten der angefangenen 1/4 Stunde“: Eine angebrochene Viertelstunde zählt erst ab der sechsten Minute (`viertelstunden`). Fünf Minuten einmal von der Gesamtzeit abziehen und dann aufrunden
   ergibt dasselbe (`viertelstunden_formel`).
3. Die Obergrenze der Anwesenheit (§ 5 Abs 8 Satz 3) sagt nicht, ob eine aufgerundete Viertelstunde über die Anwesenheit hinaus berechnet werden darf oder wie dann gekürzt wird: Deckt die Anwesenheit die
   Viertelstunden, gelten sie, sonst `none`.
4. Ein einzelner Untersucher wird mit dem Satz für den Erstuntersucher gerechnet (Lesart; der Wortlaut unterscheidet nur bei mehreren). Ein weiterer Untersucher im Zerlegungsbetrieb: `none` ab dem
   26. Oktober 2022, weil die Unterscheidung dort nicht gilt und die Verordnung nicht sagt, welcher Satz dann gilt.
5. Der Zuschlag der Zeitlage trifft nur die Zeitgebühr, nicht den Verwaltungsaufwand des Abs 2 (Abs 3 nennt nur Abs 1 und § 3 Abs 1 Z 2 lit b). Ob eine Tätigkeit in die Nacht fällt, ist Eingabe; eine Tätigkeit
   über 22.00 oder 05.30 Uhr hinweg wird in Teile zerlegt eingegeben, und die Verordnung sagt nicht, wie dann die angefangene Viertelstunde zählt.
6. Die Zuschläge des § 3 und § 4 je 100 oder 1000 Stück werden nicht gerundet: Ergibt sich kein ganzer Centbetrag, gibt das Modell `none`.
7. `absage` rechnet die Rüstzeit nach § 5 Abs 4 auch dann, wenn das Aufsichtsorgan nicht anwesend war; wie das zur Obergrenze der Anwesenheit (Abs 8) steht, sagt die Verordnung nicht (Lesart: Abs 4 geht vor).
8. In die Minuten einer Untersuchung sind die 15 Minuten vor der angemeldeten Schlachtzeit (§ 5 Abs 1) und die Zeit für Aufzeichnungen nach § 8 FlUVO (§ 5 Abs 6) schon einzurechnen.
   Ob die Mindestzeit nach § 5 Abs 2 (FlUVO Anhang I) eingehalten ist, prüft das Modell nicht.

## Befunde

* **Auch ohne Schlachtung entsteht eine Gebühr (`absage_kostet`):** Findet trotz Anmeldung nichts statt, zählen die zehn Minuten Rüstzeit als angefangene Viertelstunde, dazu kommt der Verwaltungsaufwand. Mit einem
  Untersuchungsplatz sind das nach den Kundmachungen 66,70 Euro im Jahr 2026 und 68,80 Euro im Jahr 2027 (`absage_kundgemacht`). Die Ausgangsbeträge der Verordnung ergäben 48,35 Euro (`absage_beispiel`).
* **Die ersten fünf Minuten sind frei (`viertelstunden_grenzen`, `viertelstunden_formel`):** 5 Minuten kosten nichts, 6 Minuten eine Viertelstunde, 20 Minuten eine, 21 Minuten zwei.
* **Samstag, Nacht und Sonntag (`zuschlag_samstag_nacht`):** Am Samstag tagsüber steigt die Zeitgebühr um die Hälfte, werktags in der Nacht und an Sonn- und Feiertagen verdoppelt sie sich; der
  Verwaltungsaufwand bleibt gleich.
* **Die Probe nach § 55 Abs 1 Z 2 zahlt man meist nur bei bestätigtem Verdacht (`probe_ohne_befund`):** Ohne Bestätigung oder ohne Untauglichkeit entfällt der Zuschlag, außer im Fall des § 11 Abs 2 FlUVO und bei
  Notschlachtung außerhalb des Schlachthofes.
* **Zuschläge für Milch, Eier und Fisch werden auch nachträglich eingehoben (`nachverrechnung_alle_jahre`):** Jahre ohne Hygienekontrolle zählen mit.
* **Rechenbeispiel zur Anpassung (`valorisierung_aendert`):** Bei einem angenommenen Index mit 3 % Steigerung würden aus 16,50 Euro 17,00 Euro (Beispiel, keine Kundmachung).

## Nicht modelliert

* Die valorisierten Beträge der §§ 3 und 4, die Kundmachungen vor 2026, die Tarife der Länder für kleinere Betriebe, die Kosten der Versendung und Laboruntersuchung (nur als Eingabe), die tatsächlichen Lohnkosten.
* § 3 Abs 4 und § 4 Abs 3 (Überweisung an die Agentur), § 5 Abs 1 und 2 (Beginn und Ende der Untersuchungen), Abs 5 und 7 (Dokumentation, Einsprüche), Abs 6 (Aufzeichnungszeit; in den Eingaben, Annahme 8), §§ 6 und 7.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p2/abs2/satz1: Einleitung zum Verwaltungsaufwand; die Beträge stehen in Z 1 und 2.
* @nicht-modelliert p3/abs1/satz1: Einleitung der Aufzählung der Zuschläge.
* @nicht-modelliert p1/abs1/satz1: Einleitung des Gegenstands der Verordnung.
* @nicht-modelliert p1/abs1/z1/lita: Liste der gebührenpflichtigen Tätigkeiten: die Tätigkeit ist Eingabe durch die Wahl der Funktion.
* @nicht-modelliert p1/abs1/z1/litb: Liste der gebührenpflichtigen Tätigkeiten: die Tätigkeit ist Eingabe durch die Wahl der Funktion.
* @nicht-modelliert p1/abs1/z1/litc: Liste der gebührenpflichtigen Tätigkeiten: die Tätigkeit ist Eingabe durch die Wahl der Funktion.
* @nicht-modelliert p1/abs1/z1/litd: Liste der gebührenpflichtigen Tätigkeiten: die Tätigkeit ist Eingabe durch die Wahl der Funktion.
* @nicht-modelliert p1/abs1/z1/lite: Liste der gebührenpflichtigen Tätigkeiten: die Tätigkeit ist Eingabe durch die Wahl der Funktion.
* @nicht-modelliert p1/abs1/z3: Weitere gebührenpflichtige Tätigkeiten: die Tätigkeit ist Eingabe durch die Wahl der Funktion.
* @nicht-modelliert p1/abs1/z4: Weitere gebührenpflichtige Tätigkeiten: die Tätigkeit ist Eingabe durch die Wahl der Funktion.
* @nicht-modelliert p1/abs2: Wer die Gebühr schuldet: in diesem Paket nicht aufgenommen.
* @nicht-modelliert p3/abs4: Überweisung der eingehobenen Zuschläge an die Agentur.
* @nicht-modelliert p4/abs3: Überweisung der eingehobenen Zuschläge an die Agentur.
* @nicht-modelliert p5/abs1: Beginn und Ende der Untersuchungen: die erfasste Zeit ist Eingabe von `erfassteMinuten`; der Höchstwert je Tierart nach der FlUVO ist nicht aufgenommen.
* @nicht-modelliert p5/abs2: Beginn und Ende der Untersuchungen: die erfasste Zeit ist Eingabe von `erfassteMinuten`; der Höchstwert je Tierart nach der FlUVO ist nicht aufgenommen.
* @nicht-modelliert p5/abs5: Dokumentation und Einsprüche: Verfahren ohne Frist.
* @nicht-modelliert p5/abs7: Dokumentation und Einsprüche: Verfahren ohne Frist.
* @nicht-modelliert p5/abs6: Aufzeichnungszeit nach § 8 FlUVO: in der Eingabe `untersuchung` enthalten (Annahme 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5 LMSVG-Kontrollgebührenverordnung (Gebühren der Fleischuntersuchung, Zuschläge, Zeiterfassung) | `viertelstunden_formel`, `absage_kostet`, `absage_kundgemacht`, `zuschlag_samstag_nacht`, `probe_ohne_befund`, `nachverrechnung_alle_jahre`

namespace AustrianLawLean.LMSVG.Kontrollgebuehren

open AustrianLawLean.Grundlagen

/-- Die Sätze des § 2 Abs 1 und 2 in Cent. Sie sind Eingabe, weil § 64 Abs 6 LMSVG sie jährlich anpassen kann. -/
structure Saetze where
  /-- § 2 Abs 1 Z 1: Erstuntersucher je Viertelstunde. -/
  erst : Nat
  /-- § 2 Abs 1 Z 2: jeder weitere Untersucher je Viertelstunde. -/
  weiterer : Nat
  /-- § 2 Abs 1 Z 3: Aufsichtsorgan bei Hygienekontrollen nach § 31 Abs 1 LMSVG je Viertelstunde. -/
  hygiene : Nat
  /-- § 2 Abs 2 Z 1: je Untersuchungs- oder Schlachttag. -/
  schlachttag : Nat
  /-- § 2 Abs 2 Z 1: je Untersuchungsplatz. -/
  platz : Nat
  /-- § 2 Abs 2 Z 2: je Hygienekontrolle. -/
  hygienekontrolle : Nat
  deriving DecidableEq, Repr

/-- Die Ausgangsbeträge der Verordnung laut RIS (vor jeder Valorisierung). -/
def verordnungssaetze : Saetze := ⟨1650, 1050, 1350, 2345, 840, 1195⟩

/-- § 2 Abs 1 und 2 in den Beträgen der Kundmachung 2026 (§ 64 Abs 6 LMSVG), in Cent. -/
def saetze2026 : Saetze := ⟨2280, 1450, 1860, 3230, 1160, 1660⟩

/-- § 2 Abs 1 und 2 in den Beträgen der Kundmachung 2027 (§ 64 Abs 6 LMSVG), in Cent. -/
def saetze2027 : Saetze := ⟨2350, 1490, 1920, 3330, 1200, 1710⟩

/-- Die kundgemachten Sätze am Tag `stichtag`: 2026 und 2027; sonst `none` (nicht aufgenommen oder noch nicht kundgemacht). -/
def kundgemachteSaetze (stichtag : Datum) : Option Saetze :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2027, 1, 1⟩ then some saetze2026
  else if Datum.lt stichtag ⟨2028, 1, 1⟩ then some saetze2027
  else none

/-! ## Geltung -/

/-- § 1 Abs 3: Die Verordnung gilt nicht für eine Notschlachtung außerhalb der festgelegten Schlachttage (ab dem 1. Juli 2010; davor `none`).

@key p1/abs3 -/
def anwendbar (stichtag : Datum) (notschlachtung anSchlachttag : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2010, 7, 1⟩ then none else some (!(notschlachtung && !anSchlachttag))

/-- § 1 Abs 1 Z 1 mit § 64 Abs 4 LMSVG: Die Untersuchungsgebühren der Z 1 gelten nur für die großen Betriebe. `bundestarif` steht in `LMSVG.Valorisierung`.

@key p1/abs1/z1/satz1 -/
def grossbetriebErfasst (grossvieheinheiten gefluegelStueck wildfleischTonnen : Nat) (zerlegungsbetrieb : Bool) (zerlegtTonnen : Nat) : Bool :=
  Valorisierung.bundestarif grossvieheinheiten gefluegelStueck wildfleischTonnen zerlegungsbetrieb zerlegtTonnen

/-- § 1 Abs 1 Z 2: Fällt die Hygienekontrolle nach § 31 Abs 1 LMSVG unter die Verordnung? Zugelassene Betriebe (§ 10 Abs 1 oder 8) und Betriebe, die wöchentlich mehr als fünf Tonnen entbeintes Fleisch be- oder
    verarbeiten und direkt an den Endverbraucher abgeben. `none` vor dem 1. Juli 2010. Gerechnet ist mit dem heutigen Wortlaut; die Fassung des § 1 vor dem 26. Oktober 2022 ist nicht verglichen.

@key p1/abs1/z2 -/
def hygiene31Erfasst (stichtag : Datum) (zugelassen : Bool) (entbeintKgJeWoche : Nat) (direktAnEndverbraucher : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2010, 7, 1⟩ then none
  else some (zugelassen || (decide (5000 < entbeintKgJeWoche) && direktAnEndverbraucher))

/-! ## Zeiterfassung (§ 5 Abs 3, 4 und 8) -/

/-- § 5 Abs 8 Satz 2: Die Zahl der verrechneten Viertelstunden zu `minuten` erfasster Zeit: volle Viertelstunden, eine angebrochene nur, wenn mehr als fünf Minuten angebrochen sind.

@key p5/abs8 -/
def viertelstunden (minuten : Nat) : Nat :=
  minuten / 15 + (if 5 < minuten % 15 then 1 else 0)

/-- § 5 Abs 3 und 4: die erfasste Zeit eines Aufsichtsorgans in Minuten: Untersuchung oder Kontrolle (samt § 5 Abs 1 und 6, Annahme 8), vom Betrieb verursachte Wartezeit (ohne die vorher festgelegten Arbeitspausen) und je Rüstzeit zehn Minuten. Die Mindestzeit nach § 5 Abs 2 wird nicht geprüft.

@key p5/abs3
@key p5/abs4 -/
def erfassteMinuten (untersuchung wartezeitBetrieb ruestzeiten : Nat) : Nat :=
  untersuchung + wartezeitBetrieb + 10 * ruestzeiten

/-- § 5 Abs 8 Satz 3: Die verrechneten Viertelstunden, wenn die Anwesenheit sie deckt; sonst `none` (die Verordnung sagt nicht, wie dann gekürzt wird). -/
def viertelMitAnwesenheit (minuten anwesenheit : Nat) : Option Nat :=
  if 15 * viertelstunden minuten ≤ anwesenheit then some (viertelstunden minuten) else none

/-- Die Formel: fünf Minuten einmal abziehen und auf Viertelstunden aufrunden ergibt dieselbe Zahl. -/
theorem viertelstunden_formel (m : Nat) : viertelstunden m = (m + 9) / 15 := by
  unfold viertelstunden
  split <;> omega

/-- Die verrechnete Zeit liegt höchstens neun Minuten über und höchstens fünf Minuten unter der erfassten. -/
theorem viertelstunden_schranken (m : Nat) : 15 * viertelstunden m ≤ m + 9 ∧ m ≤ 15 * viertelstunden m + 5 := by
  rw [viertelstunden_formel]
  omega

/-- Mehr erfasste Zeit ergibt nie weniger Viertelstunden. -/
theorem viertelstunden_mono (a b : Nat) (h : a ≤ b) : viertelstunden a ≤ viertelstunden b := by
  rw [viertelstunden_formel, viertelstunden_formel]
  omega

/-- Die Grenzen: 5 Minuten zählen nicht, 6 schon; 20 sind eine Viertelstunde, 21 zwei. -/
theorem viertelstunden_grenzen :
    viertelstunden 0 = 0 ∧ viertelstunden 5 = 0 ∧ viertelstunden 6 = 1 ∧ viertelstunden 15 = 1 ∧
    viertelstunden 20 = 1 ∧ viertelstunden 21 = 2 := by decide

/-- Die Anwesenheit deckt: bei 30 Minuten Anwesenheit sind zwei Viertelstunden aus 21 Minuten verrechenbar, bei 29 ist nichts gesagt. -/
theorem lmsvg_anwesenheit_grenzen :
    viertelMitAnwesenheit 21 30 = some 2 ∧ viertelMitAnwesenheit 21 29 = none := by decide

/-! ## Zeitgebühr (§ 2 Abs 1, 3 und 4) -/

/-- Die Zeitlage der Tätigkeit nach § 2 Abs 1 und 3. -/
inductive Zeitlage where
  /-- Montag bis Freitag (kein Feiertag), 05.30 bis 22.00 Uhr. -/
  | werktagTag
  /-- Samstag (kein Feiertag), 05.30 bis 22.00 Uhr. -/
  | samstagTag
  /-- Werktag, 22.00 bis 05.30 Uhr. -/
  | werktagNacht
  /-- Sonn- oder Feiertag. -/
  | sonnOderFeiertag
  deriving DecidableEq, Repr

/-- § 2 Abs 3: der Prozentsatz der Zeitgebühr (100 ohne Zuschlag).

@key p2/abs3 -/
def prozent : Zeitlage → Nat
  | .werktagTag => 100
  | .samstagTag => 150
  | .werktagNacht => 200
  | .sonnOderFeiertag => 200

/-- Wer die Zeit leistet (§ 2 Abs 1). -/
inductive Rolle where
  /-- Der Erstuntersucher oder der einzige Untersucher. -/
  | erstuntersucher
  /-- Ein weiterer amtlicher Untersucher; `fachassistentGebietskoerperschaft`: amtlicher Fachassistent, bei einer Gebietskörperschaft angestellt (vor dem 26. 10. 2022 von Bedeutung). -/
  | weiterer (fachassistentGebietskoerperschaft : Bool)
  /-- Aufsichtsorgan bei Hygienekontrollen nach § 31 Abs 1 LMSVG. -/
  | hygiene31
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und 4: der Satz je angefangener Viertelstunde an Werktagen tagsüber, am Tag `stichtag`. `none`: vor dem 1. Juli 2010; weiterer Untersucher im Zerlegungsbetrieb ab dem 26. Oktober 2022 (Annahme 4);
    bei einer Gebietskörperschaft angestellter Fachassistent vor dem 26. Oktober 2022 (tatsächliche Lohnkosten).

@key p2/abs1
@key p2/abs4 -/
def satz (s : Saetze) (stichtag : Datum) (rolle : Rolle) (zerlegungsbetrieb : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2010, 7, 1⟩ then none else
  match rolle with
  | .erstuntersucher => some s.erst
  | .hygiene31 => some s.hygiene
  | .weiterer gk =>
    if Datum.lt stichtag ⟨2022, 10, 26⟩ then (if gk then none else some s.weiterer)
    else (if zerlegungsbetrieb then none else some s.weiterer)

/-- § 2 Abs 1 und 3: die Zeitgebühr eines Aufsichtsorgans in Cent für `viertel` Viertelstunden in der Zeitlage. `none` auch, wenn sich kein ganzer Centbetrag ergibt. -/
def zeitgebuehr (s : Saetze) (stichtag : Datum) (rolle : Rolle) (zerlegungsbetrieb : Bool) (lage : Zeitlage) (viertel : Nat) : Option Nat :=
  (satz s stichtag rolle zerlegungsbetrieb).bind fun c =>
    if c * prozent lage * viertel % 100 = 0 then some (c * prozent lage * viertel / 100) else none

/-- Werktags tagsüber ist die Zeitgebühr genau Satz mal Viertelstunden. -/
theorem zeitgebuehr_werktag (s : Saetze) (d : Datum) (r : Rolle) (z : Bool) (v c : Nat) (h : satz s d r z = some c) :
    zeitgebuehr s d r z .werktagTag v = some (c * v) := by
  have e : c * 100 * v = c * v * 100 := by rw [Nat.mul_right_comm]
  simp [zeitgebuehr, h, prozent, e]

/-- Nachts und an Sonn- und Feiertagen ist sie genau doppelt so hoch wie werktags tagsüber. -/
theorem zeitgebuehr_doppelt (s : Saetze) (d : Datum) (r : Rolle) (z : Bool) (v c : Nat) (h : satz s d r z = some c) :
    zeitgebuehr s d r z .sonnOderFeiertag v = some (2 * (c * v)) ∧ zeitgebuehr s d r z .werktagNacht v = some (2 * (c * v)) := by
  have e : c * 200 * v = 2 * (c * v) * 100 := by
    rw [Nat.mul_right_comm, Nat.mul_comm 2 (c * v), Nat.mul_assoc (c * v)]
  simp [zeitgebuehr, h, prozent, e]

/-- Die Zuschläge mit den Ausgangsbeträgen für eine Viertelstunde am 30. 12. 2026: Erstuntersucher 16,50, Samstag 24,75, Nacht und Sonntag 33,00 Euro; weiterer 10,50, 15,75 und 21,00; Hygiene § 31: 13,50, 20,25, 27,00. -/
theorem zuschlag_samstag_nacht :
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ .erstuntersucher false .werktagTag 1 = some 1650 ∧
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ .erstuntersucher false .samstagTag 1 = some 2475 ∧
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ .erstuntersucher false .werktagNacht 1 = some 3300 ∧
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ (.weiterer false) false .samstagTag 1 = some 1575 ∧
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ (.weiterer false) false .sonnOderFeiertag 1 = some 2100 ∧
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ .hygiene31 false .samstagTag 1 = some 2025 ∧
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ .hygiene31 false .werktagNacht 1 = some 2700 ∧
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ .erstuntersucher false .sonnOderFeiertag 1 = some 3300 ∧
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ (.weiterer false) false .werktagTag 1 = some 1050 ∧
    zeitgebuehr verordnungssaetze ⟨2026, 12, 30⟩ .hygiene31 false .werktagTag 1 = some 1350 := by decide

/-- Die Fassungen: Der weitere Untersucher im Zerlegungsbetrieb hat am 25. 10. 2022 den Satz von 10,50 Euro, am 26. 10. 2022 ist er offen; der Fachassistent einer Gebietskörperschaft ist davor offen und
    danach wie jeder weitere; vor dem 1. 7. 2010 rechnet das Modell nichts. -/
theorem satz_stichtage :
    satz verordnungssaetze ⟨2022, 10, 25⟩ (.weiterer false) true = some 1050 ∧
    satz verordnungssaetze ⟨2022, 10, 26⟩ (.weiterer false) true = none ∧
    satz verordnungssaetze ⟨2022, 10, 26⟩ (.weiterer false) false = some 1050 ∧
    satz verordnungssaetze ⟨2022, 10, 25⟩ (.weiterer true) false = none ∧
    satz verordnungssaetze ⟨2022, 10, 26⟩ (.weiterer true) false = some 1050 ∧
    satz verordnungssaetze ⟨2026, 12, 30⟩ .erstuntersucher true = some 1650 ∧
    satz verordnungssaetze ⟨2010, 7, 1⟩ .erstuntersucher false = some 1650 ∧
    satz verordnungssaetze ⟨2010, 6, 30⟩ .erstuntersucher false = none := by decide

/-! ## Verwaltungsaufwand (§ 2 Abs 2) und Absage (§ 5 Abs 4) -/

/-- § 2 Abs 2 Z 1: der Verwaltungsaufwand je Betrieb und Schlachttag mit `plaetze` Untersuchungsplätzen.

@key p2/abs2/z1 -/
def verwaltungSchlachttag (s : Saetze) (plaetze : Nat) : Nat :=
  s.schlachttag + s.platz * plaetze

/-- § 2 Abs 2 Z 2: der Verwaltungsaufwand je Hygienekontrolle.

@key p2/abs2/z2 -/
def verwaltungHygiene (s : Saetze) (kontrollen : Nat) : Nat :=
  s.hygienekontrolle * kontrollen

/-- § 5 Abs 4: die Rechnung für einen angemeldeten Schlachttag, an dem trotz Anmeldung nichts stattfindet, mit einem Erstuntersucher an einem Untersuchungsplatz an einem Werktag tagsüber. -/
def absage (s : Saetze) (stichtag : Datum) : Option Nat :=
  (zeitgebuehr s stichtag .erstuntersucher false .werktagTag (viertelstunden (erfassteMinuten 0 0 1))).map
    (· + verwaltungSchlachttag s 1)

/-- Die Absage kostet ab dem 1. Juli 2010 eine Viertelstunde und den Verwaltungsaufwand, bei jedem Satz. -/
theorem absage_kostet (s : Saetze) (d : Datum) (h : Datum.lt d ⟨2010, 7, 1⟩ = false) :
    absage s d = some (s.erst + (s.schlachttag + s.platz)) := by
  have hs : satz s d .erstuntersucher false = some s.erst := by simp [satz, h]
  have hv : viertelstunden (erfassteMinuten 0 0 1) = 1 := by decide
  simp [absage, hv, zeitgebuehr_werktag s d _ _ 1 s.erst hs, verwaltungSchlachttag]

/-- Mit den Ausgangsbeträgen: 16,50 + 23,45 + 8,40 = 48,35 Euro. -/
theorem absage_beispiel :
    absage verordnungssaetze ⟨2026, 12, 30⟩ = some 4835 ∧ absage verordnungssaetze ⟨2010, 6, 30⟩ = none := by decide

/-- § 5 Abs 4: die Rechnung für den abgesagten Schlachttag (ein Erstuntersucher, ein Platz, Werktag tagsüber) mit den
kundgemachten Sätzen des Stichtags. -/
def absageMitKundmachung (stichtag : Datum) : Option Nat :=
  (kundgemachteSaetze stichtag).bind fun s => absage s stichtag

/-- Die Absage kostet 2026 66,70 Euro und 2027 68,80 Euro; vor 2026 und ab 2028 rechnet das Modell nichts. -/
theorem absage_kundgemacht :
    absageMitKundmachung ⟨2025, 12, 31⟩ = none ∧ absageMitKundmachung ⟨2026, 1, 1⟩ = some 6670 ∧
    absageMitKundmachung ⟨2026, 12, 31⟩ = some 6670 ∧ absageMitKundmachung ⟨2027, 1, 1⟩ = some 6880 ∧
    absageMitKundmachung ⟨2027, 12, 31⟩ = some 6880 ∧ absageMitKundmachung ⟨2028, 1, 1⟩ = none := by decide

/-- Die kundgemachten Sätze je Jahr, Werktag, Samstag und Hygienekontrolle eines Erstuntersuchers. -/
theorem kundgemachte_saetze_zeit :
    zeitgebuehr saetze2026 ⟨2026, 12, 30⟩ .erstuntersucher false .werktagTag 1 = some 2280 ∧
    zeitgebuehr saetze2026 ⟨2026, 12, 30⟩ .erstuntersucher false .samstagTag 1 = some 3420 ∧
    zeitgebuehr saetze2027 ⟨2027, 1, 4⟩ .erstuntersucher false .werktagTag 1 = some 2350 ∧
    zeitgebuehr saetze2027 ⟨2027, 1, 4⟩ .erstuntersucher false .samstagTag 1 = some 3525 ∧
    zeitgebuehr saetze2026 ⟨2026, 12, 30⟩ (.weiterer false) false .werktagTag 1 = some 1450 ∧
    zeitgebuehr saetze2027 ⟨2027, 1, 4⟩ (.weiterer false) false .werktagTag 1 = some 1490 ∧
    zeitgebuehr saetze2026 ⟨2026, 12, 30⟩ .hygiene31 false .werktagTag 1 = some 1860 ∧
    zeitgebuehr saetze2027 ⟨2027, 1, 4⟩ .hygiene31 false .werktagTag 1 = some 1920 ∧
    verwaltungHygiene saetze2026 1 = 1660 ∧ verwaltungHygiene saetze2027 1 = 1710 ∧
    verwaltungSchlachttag saetze2026 2 = 5550 ∧ verwaltungSchlachttag saetze2027 2 = 5730 := by decide

/-- Verwaltungsaufwand mit zwei Plätzen 40,25 Euro; drei Hygienekontrollen 35,85 Euro. -/
theorem lmsvg_verwaltung_beispiele :
    verwaltungSchlachttag verordnungssaetze 2 = 4025 ∧ verwaltungHygiene verordnungssaetze 3 = 3585 := by decide

/-! ## Zuschläge für Proben (§ 3) -/

/-- § 3 Abs 1 Z 1: die Tiere der Rückstandskontrollen. -/
inductive Tierart where
  | rindOderEinhufer
  | schwein
  /-- Schafe, Ziegen, Farmwild und Klauenwild aus freier Wildbahn. -/
  | schafZiegeWild
  | huhnOderWildgefluegel
  | pute
  | kaninchenOderHase
  deriving DecidableEq, Repr

/-- Die Beträge der §§ 3 und 4 in Cent. Sie sind Eingabe wie die `Saetze`. -/
structure Zuschlaege where
  /-- § 3 Abs 1 Z 1 lit a: je Rind oder Einhufer. -/
  rind : Nat
  /-- lit b: je Schwein. -/
  schwein : Nat
  /-- lit c: je Schaf, Ziege, Stück Farmwild oder Klauenwild. -/
  schafZiegeWild : Nat
  /-- lit d: je 1000 Hühner und Wildgeflügel. -/
  huhnJe1000 : Nat
  /-- lit d: je 100 Puten. -/
  puteJe100 : Nat
  /-- lit e: je 100 Kaninchen und Hasenartige. -/
  kaninchenJe100 : Nat
  /-- § 3 Abs 1 Z 2 lit a: Sachaufwand je Ansatz. -/
  trichinenSach : Nat
  /-- lit b: Personalaufwand erster Ansatz. -/
  trichinenErster : Nat
  /-- lit b: jeder weitere Ansatz. -/
  trichinenWeiterer : Nat
  /-- § 3 Abs 1 Z 3 und 4: je beprobtem Tier. -/
  probe : Nat
  /-- § 4 Abs 1 Z 1: je Tonne Rohmilch. -/
  milchJeTonne : Nat
  /-- § 4 Abs 1 Z 2: je 1000 Eier. -/
  eierJe1000 : Nat
  /-- § 4 Abs 1 Z 3: je Tonne Fischereierzeugnisse. -/
  fischJeTonne : Nat
  deriving DecidableEq, Repr

/-- Die Ausgangsbeträge laut RIS für das Kalenderjahr: vor 2017 mit den früheren Beträgen des § 4 (§ 3 gilt im Modell erst ab 1. Juli 2017). Nicht die valorisierten Beträge. -/
def verordnungszuschlaege (jahr : Nat) : Zuschlaege :=
  ⟨69, 18, 25, 159, 159, 79, 1410, 4500, 1500, 516, if jahr < 2017 then 5 else 9, if jahr < 2017 then 9 else 11, 500⟩

/-- § 3 Abs 1 Z 1: Betrag in Cent und die Stückzahl, für die er gilt. -/
def rueckstandsSatz (z : Zuschlaege) : Tierart → Nat × Nat
  | .rindOderEinhufer => (z.rind, 1)
  | .schwein => (z.schwein, 1)
  | .schafZiegeWild => (z.schafZiegeWild, 1)
  | .huhnOderWildgefluegel => (z.huhnJe1000, 1000)
  | .pute => (z.puteJe100, 100)
  | .kaninchenOderHase => (z.kaninchenJe100, 100)

/-- § 3 Abs 1 Z 1: der Zuschlag für `stueck` geschlachtete Tiere; `none` vor dem 1. Juli 2017 oder wenn sich kein ganzer Centbetrag ergibt (Annahme 6).

@key p3/abs1/z1 -/
def rueckstandsZuschlag (z : Zuschlaege) (stichtag : Datum) (art : Tierart) (stueck : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2017, 7, 1⟩ then none
  else if (rueckstandsSatz z art).1 * stueck % (rueckstandsSatz z art).2 = 0 then
    some ((rueckstandsSatz z art).1 * stueck / (rueckstandsSatz z art).2)
  else none

/-- § 3 Abs 1 Z 2 lit a und b mit § 2 Abs 3: Trichinenuntersuchung per Verdauungsmethode an einem Schlachttag mit `ansaetze` Ansätzen. Der Sachaufwand entfällt, wenn der Betrieb ihn direkt trägt; der
    Zuschlag der Zeitlage trifft nur den Personalaufwand. `none`: vor dem 1. Juli 2017, bei Untersuchung in einem zugelassenen Labor (lit c: die anfallenden Kosten), bei Verrechnung nach Zeit, wenn ein
    Fachassistent einer Gebietskörperschaft untersucht (tatsächliche Lohnkosten) oder wenn kein ganzer Cent herauskommt.

@key p3/abs1/z2 -/
def trichinenZuschlag (z : Zuschlaege) (stichtag : Datum) (ansaetze : Nat)
    (zugelassenesLabor sachaufwandTraegtBetrieb nachZeit fachassistentGebietskoerperschaft : Bool) (lage : Zeitlage) : Option Nat :=
  if Datum.lt stichtag ⟨2017, 7, 1⟩ then none
  else if zugelassenesLabor || nachZeit || fachassistentGebietskoerperschaft then none
  else if ansaetze = 0 then some 0
  else if (z.trichinenErster + z.trichinenWeiterer * (ansaetze - 1)) * prozent lage % 100 = 0 then
    some ((if sachaufwandTraegtBetrieb then 0 else z.trichinenSach * ansaetze) +
      (z.trichinenErster + z.trichinenWeiterer * (ansaetze - 1)) * prozent lage / 100)
  else none

/-- § 3 Abs 3: Ist der Zuschlag für die Probe nach § 55 Abs 1 Z 2 LMSVG zu tragen?

@key p3/abs3 -/
def probeZuTragen (verdachtBestaetigt untauglich fallParagraph11Abs2 notschlachtungAusserhalb : Bool) : Bool :=
  (verdachtBestaetigt && untauglich) || fallParagraph11Abs2 || notschlachtungAusserhalb

/-- § 3 Abs 1 Z 3 mit Abs 2 und 3: der Zuschlag je beprobtem Tier samt den Kosten der Versendung und Untersuchung (Eingabe), soweit er zu tragen ist.

@key p3/abs1/z3
@key p3/abs2 -/
def probenZuschlag (z : Zuschlaege) (stichtag : Datum) (tiere kostenCent : Nat) (zuTragen : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2017, 7, 1⟩ then none else some (if zuTragen then z.probe * tiere + kostenCent else 0)

/-- § 3 Abs 1 Z 4 mit Abs 2: der Zuschlag je beprobtem Tier bei Kontrollen nach § 2 Abs 1 Z 1 lit d (Verstoß nach der Rückstandskontrollverordnung), samt Versendung und Untersuchung; die Einschränkung des
    Abs 3 gilt hier nicht.

@key p3/abs1/z4 -/
def verstossProbenZuschlag (z : Zuschlaege) (stichtag : Datum) (tiere kostenCent : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2017, 7, 1⟩ then none else some (z.probe * tiere + kostenCent)

/-- Ohne Bestätigung oder ohne Untauglichkeit ist die Probe nicht zu bezahlen, sofern keiner der beiden anderen Fälle vorliegt. -/
theorem probe_ohne_befund (v u : Bool) (h : v = false ∨ u = false) : probeZuTragen v u false false = false := by
  cases v <;> cases u <;> simp_all [probeZuTragen]

/-- Mit den Ausgangsbeträgen der Verordnung. Die anderen beiden Fälle genügen ohne jeden Befund; mit Befund und Untauglichkeit ebenso. -/
theorem probe_beispiele :
    probeZuTragen true true false false = true ∧ probeZuTragen true false false false = false ∧
    probeZuTragen false false true false = true ∧ probeZuTragen false false false true = true ∧
    probenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 2 0 true = some 1032 ∧ probenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 2 500 true = some 1532 ∧
    probenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 2 500 false = some 0 ∧ probenZuschlag (verordnungszuschlaege 2017) ⟨2017, 6, 30⟩ 2 0 true = none ∧
    verstossProbenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 2 0 = some 1032 ∧
    verstossProbenZuschlag (verordnungszuschlaege 2017) ⟨2017, 6, 30⟩ 2 0 = none := by decide

/-- Mit den Ausgangsbeträgen der Verordnung. Rückstandszuschlag: 10 Rinder 6,90 Euro, 1000 Hühner 1,59 Euro, 500 Hühner ergeben keinen ganzen Cent (offen), 100 Puten 1,59 Euro, 100 Kaninchen 0,79 Euro, Schweine 0,18 und Schafe 0,25 Euro je Stück. -/
theorem rueckstand_beispiele :
    rueckstandsZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ .rindOderEinhufer 10 = some 690 ∧
    rueckstandsZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ .huhnOderWildgefluegel 1000 = some 159 ∧
    rueckstandsZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ .huhnOderWildgefluegel 500 = none ∧
    rueckstandsZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ .pute 100 = some 159 ∧
    rueckstandsZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ .kaninchenOderHase 100 = some 79 ∧
    rueckstandsZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ .schwein 3 = some 54 ∧
    rueckstandsZuschlag (verordnungszuschlaege 2026) ⟨2017, 7, 1⟩ .schafZiegeWild 2 = some 50 ∧
    rueckstandsZuschlag (verordnungszuschlaege 2026) ⟨2017, 6, 30⟩ .schwein 3 = none := by decide

/-- Mit den Ausgangsbeträgen der Verordnung. Trichinen: ein Ansatz 14,10 + 45 Euro, zwei Ansätze 28,20 + 60 Euro, ohne Sachaufwand 60 Euro, am Sonntag der Personalaufwand doppelt. -/
theorem trichinen_beispiele :
    trichinenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 1 false false false false .werktagTag = some 5910 ∧
    trichinenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 2 false false false false .werktagTag = some 8820 ∧
    trichinenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 2 false true false false .werktagTag = some 6000 ∧
    trichinenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 1 false false false false .sonnOderFeiertag = some 10410 ∧
    trichinenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 0 false false false false .werktagTag = some 0 ∧
    trichinenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 1 false false true false .werktagTag = none ∧
    trichinenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 1 false false false true .werktagTag = none ∧
    trichinenZuschlag (verordnungszuschlaege 2026) ⟨2026, 12, 30⟩ 1 true false false false .werktagTag = none ∧
    trichinenZuschlag (verordnungszuschlaege 2017) ⟨2017, 6, 30⟩ 1 false false false false .werktagTag = none := by decide

/-! ## Milch, Eier, Fisch (§ 4) -/

/-- § 4 Abs 1: was je Kalenderjahr zählt. -/
inductive Erzeugnis where
  /-- Erstverarbeitungsbetrieb: verarbeitete Tonnen Rohmilch. -/
  | rohmilchTonnen
  /-- Eipackstellen: erstmalig sortierte Eier in Stück. -/
  | eierStueck
  /-- Betrieb für Fischereierzeugnisse: Tonnen Primärerzeugnisse. -/
  | fischTonnen
  deriving DecidableEq, Repr

/-- § 4 Abs 1: der Zuschlag eines Kalenderjahres in Cent mit den Beträgen `z` dieses Jahres. `none`: vor 2011; Milch und Eier 2017 (Betrag am 1. Juli 2017 geändert); Eier, wenn sich kein ganzer Cent ergibt.

@key p4/abs1 -/
def jahresZuschlag (z : Nat → Zuschlaege) (e : Erzeugnis) (jahr menge : Nat) : Option Nat :=
  if jahr < 2011 then none else
  match e with
  | .rohmilchTonnen => if jahr = 2017 then none else some ((z jahr).milchJeTonne * menge)
  | .eierStueck =>
    if jahr = 2017 then none else
    if (z jahr).eierJe1000 * menge % 1000 = 0 then some ((z jahr).eierJe1000 * menge / 1000) else none
  | .fischTonnen => some ((z jahr).fischJeTonne * menge)

/-- Ein noch nicht eingehobenes Kalenderjahr: Jahr, Menge und ob in ihm eine Hygienekontrolle stattfand. -/
structure Betriebsjahr where
  jahr : Nat
  menge : Nat
  kontrolliert : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 2 Satz 2: Eingehoben wird die Summe aller noch offenen Kalenderjahre, gleich ob in ihnen eine Hygienekontrolle stattfand; `none`, wenn ein Jahr offen ist.

@key p4/abs2 -/
def nachverrechnung (z : Nat → Zuschlaege) (e : Erzeugnis) : List Betriebsjahr → Option Nat
  | [] => some 0
  | j :: rest => do
    let a ← jahresZuschlag z e j.jahr j.menge
    let b ← nachverrechnung z e rest
    some (a + b)

/-- Ob in einem Jahr kontrolliert wurde, ändert die Summe nicht. -/
theorem nachverrechnung_alle_jahre (z : Nat → Zuschlaege) (e : Erzeugnis) (l : List Betriebsjahr) :
    nachverrechnung z e l = nachverrechnung z e (l.map fun j => { j with kontrolliert := true }) := by
  induction l with
  | nil => rfl
  | cons j l ih => simp [nachverrechnung, ih]

/-- Mit den Ausgangsbeträgen der Verordnung. Milch 2025 (100 Tonnen, nicht kontrolliert) und 2026 (200 Tonnen): 27 Euro; 2016 gilt noch der frühere Betrag von 5 Cent je Tonne; 2017 ist offen. -/
theorem paragraph4_beispiele :
    nachverrechnung verordnungszuschlaege .rohmilchTonnen [⟨2025, 100, false⟩, ⟨2026, 200, true⟩] = some 2700 ∧
    nachverrechnung verordnungszuschlaege .rohmilchTonnen [⟨2016, 100, false⟩, ⟨2018, 100, false⟩] = some 1400 ∧
    nachverrechnung verordnungszuschlaege .rohmilchTonnen [⟨2017, 100, false⟩] = none ∧ jahresZuschlag verordnungszuschlaege .rohmilchTonnen 2010 100 = none ∧
    jahresZuschlag verordnungszuschlaege .eierStueck 2026 10000 = some 110 ∧ jahresZuschlag verordnungszuschlaege .eierStueck 2016 10000 = some 90 ∧
    jahresZuschlag verordnungszuschlaege .eierStueck 2026 100 = none ∧ jahresZuschlag verordnungszuschlaege .eierStueck 2017 10000 = none ∧
    jahresZuschlag verordnungszuschlaege .fischTonnen 2017 3 = some 1500 := by decide

/-! ## Geltung und Valorisierung -/

/-- § 1 Abs 3 und § 1 Abs 1 Z 1: die Ausnahme der Notschlachtung und die Schwelle der Großbetriebe. -/
theorem lmsvg_geltung_beispiele :
    anwendbar ⟨2026, 12, 30⟩ true false = some false ∧ anwendbar ⟨2026, 12, 30⟩ true true = some true ∧
    anwendbar ⟨2010, 7, 1⟩ false false = some true ∧ anwendbar ⟨2010, 6, 30⟩ false false = none ∧
    hygiene31Erfasst ⟨2026, 12, 30⟩ true 0 false = some true ∧ hygiene31Erfasst ⟨2026, 12, 30⟩ false 5001 true = some true ∧
    hygiene31Erfasst ⟨2026, 12, 30⟩ false 5000 true = some false ∧ hygiene31Erfasst ⟨2026, 12, 30⟩ false 5001 false = some false ∧
    hygiene31Erfasst ⟨2010, 6, 30⟩ true 0 false = none ∧
    grossbetriebErfasst 1000 0 0 false 0 = false ∧ grossbetriebErfasst 1001 0 0 false 0 = true := by decide

/-- Eine Anpassung nach § 64 Abs 6 LMSVG mit dem Beispielindex 1000 auf 1030 macht aus 16,50 Euro bis 2026 17,00 Euro (auf 10 Cent) und ab 2027 17,00 Euro (16,995 kaufmännisch). -/
theorem valorisierung_aendert :
    (Valorisierung.valorisiere .bis2026 ⟨verordnungssaetze.erst, 1000⟩ 1030).map (·.betragCent) = some 1700 ∧
    (Valorisierung.valorisiere .ab2027 ⟨verordnungssaetze.erst, 1000⟩ 1030).map (·.betragCent) = some 1700 := by decide

end AustrianLawLean.LMSVG.Kontrollgebuehren
