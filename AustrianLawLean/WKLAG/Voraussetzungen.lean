import AustrianLawLean.Grundlagen.Datum

/-!
# Wärme- und Kälteleitungsausbaugesetz: Beginn, Kälteprojekte, Kumulierung, Antragsstichtag (§ 2 Abs 1, § 4 Abs 3 und 4, § 15 Abs 4)

Fassung: RIS, Gesetzesnummer 20005917, geltende Fassung am 30. Dezember 2026. § 2 `NOR40164164` (seit 12. 8. 2014),
§ 4 `NOR40236545` (seit 28. 7. 2021), § 13 `NOR40236552` (seit 28. 7. 2021), § 15 `NOR40236554` (seit 28. 7. 2021). Die Fassungen davor sind nicht gelesen.

Zitate:
* **§ 2 Abs 1:** „Förderungen dürfen nur für Investitionen gewährt werden, mit deren Verwirklichung nach dem 1. Jänner 2008
  begonnen wurde.“
* **§ 4 Abs 3:** „Kälteprojekte, bei denen die Kältearbeit zu mehr als 50 vH durch Kompressoren erzeugt wird, sind nach diesem
  Bundesgesetz nicht förderfähig.“
* **§ 4 Abs 4 (Auszug):** „... dürfen die in diesem Bundesgesetz vorgesehenen Fördergrenzen durch die gewährten Förderungen
  insgesamt nicht überschritten werden. Dies gilt nicht für Infrastrukturanlagen und Infrastrukturprojekte.“
* **§ 2 Abs 2 (Auszug):** „Vom Anwendungsbereich dieses Bundesgesetzes ausgenommen sind: 1. innerbetriebliche
  Abwärmenutzungen; 2. Projekte die im Rahmen des Umweltförderungsgesetzes gefördert werden.“
* **§ 13 Abs 2 Z 5 (Auszug):** „für ein Fernwärmeausbauprojekt eine andere Förderung durch den Bund gewährt wurde“, ausgenommen
  Förderungen für Heizwerke, Heizkraftwerke oder Leitungsinvestitionen auf Basis Biomasse.
* **§ 15 Abs 4 (Auszug):** „Für Förderansuchen, die nach diesem Zeitpunkt eingereicht wurden, werden keine Fördermittel nach
  diesem Bundesgesetz zur Verfügung gestellt.“ (Zeitpunkt: 31. Dezember 2020.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 2 gilt seit 12. 8. 2014; `beginnFoerderfaehig` antwortet davor mit `none`. § 4 Abs 3 und § 15 Abs 4 gelten seit
28. 7. 2021; `kompressorAnteilOk` und `mittelFuerAnsuchen` antworten davor mit `none`. Das Datum 28. 7. 2021 ist der Beginn
der Fassung nach der Fassungsliste des RIS; das Bundesgesetzblatt BGBl. I Nr. 150/2021 ist nicht im Wortlaut gelesen.

## Rechtsprechung

Keine. Siehe `Foerderhoehe.lean`: Suche im RIS nach dem Gesetzestitel, ohne Treffer.

## Befunde

* **Nach dem 1. 1. 2008 begonnen ist eine Eingabe, keine Rechnung (`beginnFoerderfaehig`).** Die Grenze ist „nach“ dem
  1. Jänner 2008: der Tag selbst zählt nicht. Der Beginn der Verwirklichung ist ein Tatbestand, den das Modell nicht
  beurteilt, sondern übernimmt.
* **Kälte mit mehr als der Hälfte Kompressorarbeit ist nicht förderfähig (`kompressorAnteilOk`).** Genau 50 vH sind noch
  förderfähig. Die Grenze ist ganzzahlig (100 · Kompressorarbeit ≤ 50 · Gesamtkältearbeit).
* **Für Infrastruktur entfällt nur die Zusammenrechnung (`kumulierungOk`).** § 4 Abs 4 nimmt Infrastrukturanlagen und
  -projekte von der Grenze „insgesamt“ aus. Die Höchstgrenzen der einzelnen Förderung (§ 5, § 6) gelten weiter, sie stehen in
  `Foerderhoehe.hoechstgrenzenW`.
* **Ansuchen nach dem 31. 12. 2020 bekommen keine Mittel (`mittelFuerAnsuchen`).** Das ist ein eindeutiger Satz des Gesetzes.
  `some true` heißt nur, dass diese Regel nicht entgegensteht; es sagt nichts über die übrigen Voraussetzungen.

* **Eine andere Förderung durch den Bund führt zur Rückzahlung (`wklagRueckzahlungBundesfoerderung`).** Vor Gewährung ist
  auszubedingen, dass die Förderung samt Zinsen zurückzuzahlen ist, wenn für ein Fernwärmeausbauprojekt eine andere
  Bundesförderung gewährt wurde (§ 13 Abs 2 Z 5, Ausnahme Biomasse). Das gilt unabhängig davon, ob die Summe unter der
  Grenze bleibt: `kumulierungOk = some true` sagt dazu nichts.

**Annahmen:** (1) Der Beginn der Verwirklichung ist das Datum, das der Förderungswerber angibt (Eingabe, nicht geprüft).
(2) Kältearbeit in Kilowattstunden (ganze Zahl), Kumulierungsgrenze in Cent. (3) Das Beurteilungsdatum ist der Tag, an dem über
das Ansuchen entschieden wird (Eingabe `stichtag`).

## Nicht modelliert

* § 2 Abs 2: Ob eine innerbetriebliche Abwärmenutzung oder eine Förderung nach dem Umweltförderungsgesetz vorliegt, ist
  Eingabe von `anwendbar`.
* § 13 Abs 1 (Fördervertrag; „Ein Anspruch auf die Förderung entsteht erst mit Abschluss eines Fördervertrages“) und § 13 Abs 2
  Z 1 bis 4 (Täuschung oder unvollständige Unterrichtung; nicht oder nicht rechtzeitige Durchführung aus Verschulden;
  unterlassene Anzeige nach § 12 Abs 3; widmungswidrige Verwendung, verletzte Auflagen oder Berichtspflichten) samt Zinsen.
* § 3 (Begriffe: Abwärme, Fernwärme, Netzanschlusspunkt): Verweise und Begriffsbestimmungen ohne eigene Rechtsfolge.
* § 4 Abs 1 und 1a (finanzielle Sicherung; Umstellungsplan mit Dekarbonisierungspfad, 1,5 vH jährlich, 60 vH bis 2030,
  80 vH bis 2035): Ziele und Plan sind Wertungen und Inhalte des Antrags; keine Rechnung im Modell.
* § 4 Abs 2 (Gemeinschaftsrahmen, energieeffiziente Fernwärme, Endverbraucher): Die Kriterien verweisen auf den Gemeinschaftsrahmen
  und die Entscheidung 2007/74/EG und bleiben außerhalb des Moduls.
* § 4 Abs 5 (Verordnung über Fernwärmeanschlussgebiete): Eine Verordnung, die das Modell nicht kennt.
* § 15 Abs 1 (Umweltförderungsgesetz 2007 bis 2008: Übergang): Fristen von zwei Monaten nach einem Inkrafttreten, dessen Datum
  im Gesetz nicht steht (§ 15 Abs 2: Entscheidung der Kommission).
* § 15 Abs 3 (Umstellungsplan innerhalb von zwölf Monaten): Siehe `Fristen.lean`.
* § 4 Abs 2 Schlussteil (Förderung nur in dem Ausmaß, das dem Anteil der Jahreserzeugung der konformen Anlagen entspricht):
  eine Rechenregel, die das Modell nicht durchführt; § 4 Abs 6 (Nachweis der Primärenergie- und CO2-Einsparung) ist ein
  Verfahrensnachweis; § 1 Abs 2 (Ausbau „nur dann zu fördern, wenn“ die Erzeugung nachweislich zu wenig ...) ist eine
  notwendige Bedingung, die als Eingabe zu führen wäre und hier fehlt.
* § 15 Abs 5 (Dotierung für Ansuchen bis 31. 12. 2020): Verwaltungspflicht des Ministeriums, keine Rechtsfolge für einen Antragsteller.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Abs 1, 4 Abs 3 und 4, 15 Abs 4 Wärme- und Kälteleitungsausbaugesetz | `beginnFoerderfaehig`, `kompressorAnteilOk`, `kumulierungOk`, `mittelFuerAnsuchen`

namespace AustrianLawLean.WKLAG.Voraussetzungen

open AustrianLawLean.Grundlagen

/-- § 2 Abs 1: der Beginn der Verwirklichung liegt nach dem 1. Jänner 2008 (der Tag selbst zählt nicht). Fassung seit
    12. 8. 2014: davor `none`. -/
def beginnFoerderfaehig (stichtag beginn : Datum) : Option Bool :=
  if Datum.le ⟨2014, 8, 12⟩ stichtag then some (Datum.lt ⟨2008, 1, 1⟩ beginn) else none

/-- § 2 Abs 1 und 2: anwendbar ist das Gesetz auf Investitionen, mit deren Verwirklichung nach dem 1. Jänner 2008 begonnen
    wurde, außer bei innerbetrieblicher Abwärmenutzung und bei Projekten, die im Rahmen des Umweltförderungsgesetzes
    gefördert werden. Beide Umstände sind Eingaben. Davor (Fassung) `none`. -/
def anwendbar (stichtag beginn : Datum) (innerbetrieblicheAbwaerme umweltfoerderung : Bool) : Option Bool :=
  (beginnFoerderfaehig stichtag beginn).map (fun b => b && !innerbetrieblicheAbwaerme && !umweltfoerderung)

/-- § 13 Abs 2 Z 5: Ist für ein Fernwärmeausbauprojekt eine andere Förderung durch den Bund gewährt worden (`andereBundesfoerderung`),
    ist die Rückzahlung samt Zinsen auszubedingen, außer die andere Förderung betrifft Heizwerke, Heizkraftwerke oder
    Leitungsinvestitionen auf Basis Biomasse (`biomasse`). `some false` sagt nur, dass Z 5 nicht greift (nicht Z 1 bis 4).
    Fassung seit 28. 7. 2021: davor `none`. -/
def wklagRueckzahlungBundesfoerderung (stichtag : Datum) (andereBundesfoerderung biomasse : Bool) : Option Bool :=
  if Datum.le ⟨2021, 7, 28⟩ stichtag then some (andereBundesfoerderung && !biomasse) else none

/-- § 4 Abs 3: Kälteprojekte sind nicht förderfähig, wenn mehr als 50 vH der Kältearbeit durch Kompressoren erzeugt werden
    (100 · Kompressorarbeit ≤ 50 · Gesamtkältearbeit ist zulässig). Fassung seit 28. 7. 2021: davor `none`. -/
def kompressorAnteilOk (stichtag : Datum) (kompressorKWh gesamtKWh : Nat) : Option Bool :=
  if Datum.le ⟨2021, 7, 28⟩ stichtag then some (100 * kompressorKWh ≤ 50 * gesamtKWh) else none

/-- § 4 Abs 4: die Fördergrenzen werden durch alle Förderungen zusammen nicht überschritten. Für Infrastrukturanlagen und
    -projekte gilt das nicht (`infrastruktur`). Fassung seit 28. 7. 2021: davor `none`.
    `some true` sagt nichts über die Rückzahlung nach § 13 Abs 2 Z 5 (`wklagRueckzahlungBundesfoerderung`). -/
def kumulierungOk (stichtag : Datum) (infrastruktur : Bool) (andereCent bundCent grenzeCent : Nat) : Option Bool :=
  if Datum.le ⟨2021, 7, 28⟩ stichtag then some (infrastruktur || andereCent + bundCent ≤ grenzeCent) else none

/-- § 15 Abs 4: Ansuchen, die nach dem 31. 12. 2020 eingereicht wurden, bekommen keine Fördermittel. `some false` heißt
    „keine Mittel“; für Ansuchen bis 31. 12. 2020 steht die Regel nicht entgegen (`some true`). Fassung seit 28. 7. 2021. -/
def mittelFuerAnsuchen (stichtag eingereicht : Datum) : Option Bool :=
  if Datum.le ⟨2021, 7, 28⟩ stichtag then some (Datum.le eingereicht ⟨2020, 12, 31⟩) else none

/-- § 4 Abs 4 Satz 2: Für Infrastrukturanlagen und -projekte gibt es keine Zusammenrechnung, bei keinem Betrag. -/
theorem wklag_infrastruktur_keine_zusammenrechnung (andere bund grenze : Nat) :
    kumulierungOk ⟨2026, 12, 30⟩ true andere bund grenze = some true := by
  simp [kumulierungOk, show Datum.le ⟨2021, 7, 28⟩ ⟨2026, 12, 30⟩ = true by decide]

/-! ## Beispiele (Grenzen auf beiden Seiten) -/

-- § 2 Abs 2: jeder der beiden Ausschlüsse schließt aus.
example : anwendbar ⟨2026, 12, 30⟩ ⟨2010, 1, 1⟩ false false = some true := by decide
example : anwendbar ⟨2026, 12, 30⟩ ⟨2010, 1, 1⟩ true false = some false := by decide
example : anwendbar ⟨2026, 12, 30⟩ ⟨2010, 1, 1⟩ false true = some false := by decide

-- § 13 Abs 2 Z 5: andere Bundesförderung ja, außer Biomasse.
example : wklagRueckzahlungBundesfoerderung ⟨2026, 12, 30⟩ true false = some true := by decide
example : wklagRueckzahlungBundesfoerderung ⟨2026, 12, 30⟩ true true = some false := by decide
example : wklagRueckzahlungBundesfoerderung ⟨2026, 12, 30⟩ false false = some false := by decide
example : wklagRueckzahlungBundesfoerderung ⟨2021, 7, 27⟩ true false = none := by decide

-- Der 1. Jänner 2008 selbst zählt nicht, der 2. Jänner schon.
example : beginnFoerderfaehig ⟨2014, 8, 12⟩ ⟨2008, 1, 1⟩ = some false := by decide
example : beginnFoerderfaehig ⟨2014, 8, 12⟩ ⟨2008, 1, 2⟩ = some true := by decide
example : beginnFoerderfaehig ⟨2014, 8, 11⟩ ⟨2010, 1, 1⟩ = none := by decide

-- Genau die Hälfte ist noch zulässig, ein Kilowattstunde mehr nicht.
example : kompressorAnteilOk ⟨2026, 12, 30⟩ 500 1000 = some true := by decide
example : kompressorAnteilOk ⟨2026, 12, 30⟩ 501 1000 = some false := by decide
example : kompressorAnteilOk ⟨2021, 7, 27⟩ 900 1000 = none := by decide

-- Kumulierung: genau die Grenze ist erlaubt, ein Cent mehr nicht; für Infrastruktur nie eine Grenze.
example : kumulierungOk ⟨2026, 12, 30⟩ false 100 200 300 = some true := by decide
example : kumulierungOk ⟨2026, 12, 30⟩ false 100 201 300 = some false := by decide
example : kumulierungOk ⟨2026, 12, 30⟩ true 100 201 300 = some true := by decide

-- Ansuchen am 31. 12. 2020: noch im Rahmen; am 1. 1. 2021: keine Mittel.
example : mittelFuerAnsuchen ⟨2026, 12, 30⟩ ⟨2020, 12, 31⟩ = some true := by decide
example : mittelFuerAnsuchen ⟨2026, 12, 30⟩ ⟨2021, 1, 1⟩ = some false := by decide

end AustrianLawLean.WKLAG.Voraussetzungen
