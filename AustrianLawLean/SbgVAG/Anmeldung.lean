import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Veranstaltungsgesetz 2026 (S.VAG 2026): Bewilligung, Anmeldung, Frist, Ausnahmen, Strafrahmen (§§ 3, 4, 6, 13, 14, 23, 30)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20001596, Dokumentnummer LSB40030578 (Kopf); Kurztitel „Salzburger
Veranstaltungsgesetz 2026“, Abkürzung „S.VAG 2026“, Kundmachung „LGBl Nr 32/2026“, Inkrafttreten 1. Mai 2026 (§ 33 Abs 1:
„mit dem auf die Kundmachung folgenden Monat“). Paragraphen gelesen am 23. Dezember 2026 (je Dokumentnummer: § 3
LSB40030547, § 4 LSB40030548, § 6 LSB40030550, § 13 LSB40030557, § 14 LSB40030558, § 23 LSB40030567, § 30 LSB40030574).
Das Salzburger Veranstaltungsgesetz 1997 (LGBl Nr 100/1997) tritt mit demselben Zeitpunkt außer Kraft (§ 33 Abs 2).
CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 3 Abs 2: „Anmeldepflichtige Veranstaltungen, bei denen nicht mehr als 2.000 teilnehmende Personen gleichzeitig erwartet
werden, gelten als Kleinveranstaltungen. Anmeldepflichtige Veranstaltungen, bei denen mehr als 2.000 teilnehmende
Personen gleichzeitig erwartet werden, gelten als Großveranstaltungen.“

§ 4 Abs 1: „Alle Veranstaltungen, die im Umherziehen unter Verwendung betriebstechnischer Einrichtungen abgehalten werden,
und die geeignet sind, Gefahren für das Leben und die Gesundheit von Menschen zu verursachen, bedürfen einer Bewilligung
der Landesregierung.“

§ 13 Abs 1: „Soweit sich aus den Abs 2 und 3 nicht anderes ergibt, sind alle nicht bewilligungspflichtigen Veranstaltungen
anzumelden.“

§ 13 Abs 2 (Satz 1): „Von der Anmeldepflicht sind unter der Voraussetzung, dass bei Abhaltung der jeweiligen Veranstaltung
keine Gefährdung der teilnehmenden Personen zu erwarten ist, ausgenommen:“ lit a: Veranstaltungen im Rahmen von
Gastgewerbebetrieben, „wenn die Zahl der gewerbe- oder veranstaltungsbehördlich genehmigten Besucherplätze 500 nicht
übersteigt“; lit b: Veranstaltungen in genehmigten Veranstaltungsstätten, „wenn die Veranstaltungsstätte nicht mehr als 500
Personen fasst und die Veranstaltung nicht vor 7:00 Uhr beginnt und nicht nach 24:00 Uhr endet“; lit c: Veranstaltungen im
Freien nach § 17 Abs 2 lit d, „wenn die Veranstaltungsstätte nicht mehr als 600 Personen fasst und die Veranstaltung nicht
vor 7:00 Uhr beginnt und nicht nach 22:00 Uhr endet“. Dazu: „Dies gilt jedoch nicht für motorsportliche Veranstaltungen,
Veranstaltungen, bei denen Schusswaffen verwendet werden, und für das Aufstellen und Betreiben von Spielapparaten.“

§ 14 Abs 1: „Die veranstaltende Person hat die Anmeldung spätestens sieben Werktage vor der beabsichtigten Veranstaltung
schriftlich zu erstatten. Sollte diese Frist wegen außergewöhnlicher oder unvorhersehbarer Umstände nicht eingehalten
werden können, kann die Veranstaltung bis zu drei Werktage vor deren geplanter Abhaltung angemeldet werden.“
Nach § 14 Abs 2 darf die Veranstaltung vor Anmeldung und Ausstellung der Bescheinigung nicht abgehalten werden.

§ 23 Abs 1: „Am Karfreitag und am 24. Dezember ist die Abhaltung von Veranstaltungen verboten, die den Charakter dieser
Tage stören oder die religiösen Gefühle der Bevölkerung zu verletzen geeignet sind.“

§ 30 Abs 2 (Satz 1): „Verwaltungsübertretungen nach Abs 1 lit a bis e, g bis i und k bis o sind mit Geldstrafe bis zu
3.700 € zu bestrafen, Übertretungen nach Abs 1 lit f und j mit Geldstrafe von 1.500 € bis 22.000 € zu bestrafen.“
Für lit f und j kann nach Satz 2 eine Freiheitsstrafe bis zu sechs Wochen treten.

§ 6 Abs 4: „Die Behörde hat über den Bewilligungsantrag binnen drei Monaten zu entscheiden.“

Rechtsprechung: nicht abgefragt in dieser Sitzung; der Leser hat keine Entscheidung zum Gesetz gefunden (Bericht
offen). Keine Rechtsauskunft. Siehe README.
## Geltungsbeginn

Das Gesetz (Kopf) ist am 1. Mai 2026 in Kraft getreten (LGBl Nr 32/2026, § 33 Abs 1: „mit dem auf die Kundmachung folgenden
Monat“). Es ersetzt das Salzburger Veranstaltungsgesetz 1997 (LGBl Nr 100/1997, § 33 Abs 2). Übergangsregelungen für Verfahren,
die vor dem 1. Mai 2026 begonnen haben, sind im Modell nicht ausgewertet: `gilt` sagt nur, ob der Stichtag nach dem Beginn liegt.
Für frühere Veranstaltungen gibt das Modell keine Antwort.

-/

-- Modultabelle: §§ 3, 4, 6, 13, 14, 23, 30 Salzburger Veranstaltungsgesetz 2026 | `kleinveranstaltung_grenze`, `ausnahme_anmeldung_grenze`, `werktage_anmeldung`, `karfreitag_verbot`

namespace AustrianLawLean.SbgVAG.Anmeldung

open AustrianLawLean.Grundlagen

/-- Ort der Veranstaltung nach § 13 Abs 2: Gastgewerbebetrieb (lit a), genehmigte Veranstaltungsstätte (lit b) oder Freiluft
nach § 17 Abs 2 lit d (lit c). -/
inductive Ort where
  | gastgewerbe
  | staette
  | freiluft
  deriving DecidableEq, Repr

/-- Tatbestand des § 13 Abs 2: Die Tatsachen (Besucherplätze bzw. Fassungsvermögen, Beginn und Ende, Art der Veranstaltung)
sind Eingaben. Zeiten in Minuten nach Mitternacht. -/
structure Ausnahme where
  ort : Ort
  /-- Genehmigte Besucherplätze (lit a) bzw. Zahl, die die Veranstaltungsstätte fasst (lit b, c). -/
  zahl : Nat
  /-- Beginn in Minuten nach Mitternacht (7:00 Uhr = 420). -/
  beginn : Nat
  /-- Ende in Minuten nach Mitternacht (22:00 Uhr = 1320, 24:00 Uhr = 1440). -/
  ende : Nat
  /-- Motorsportliche Veranstaltung, Schusswaffen oder Spielapparate (Tatfrage). -/
  verboteneArt : Bool
  /-- Keine Gefährdung der teilnehmenden Personen zu erwarten (Tatfrage, Voraussetzung des Abs 2). -/
  keineGefaehrdung : Bool
  deriving Repr

/-- § 13 Abs 2: ausgenommen, wenn keine Gefährdung zu erwarten ist, die Art nicht verboten ist und die Bedingungen der
Ausnahme für den Ort erfüllt sind: lit a bis 500 Besucherplätze; lit b bis 500 Personen, Beginn nicht vor 7:00 und Ende
nicht nach 24:00 Uhr; lit c bis 600 Personen im Freien, Beginn nicht vor 7:00 und Ende nicht nach 22:00 Uhr. -/
def ausgenommen (a : Ausnahme) : Bool :=
  a.keineGefaehrdung && !a.verboteneArt &&
    (match a.ort with
     | .gastgewerbe => a.zahl ≤ 500
     | .staette => a.zahl ≤ 500 && 420 ≤ a.beginn && a.ende ≤ 1440
     | .freiluft => a.zahl ≤ 600 && 420 ≤ a.beginn && a.ende ≤ 1320)

/-- § 3 Abs 2: Großveranstaltung, wenn mehr als 2.000 teilnehmende Personen gleichzeitig erwartet werden. -/
def istGrossveranstaltung (teilnehmer : Nat) : Bool :=
  2000 < teilnehmer

/-- § 14 Abs 1: Die Anmeldung ist rechtzeitig, wenn sie mindestens sieben Werktage vor dem Beginn eingeht; mit
außergewöhnlichen Umständen genügen drei Werktage. `werktage` ist die Zahl der Werktage zwischen dem Tag des Einlangens
und dem Beginn (Annahme 1). -/
def rechtzeitig (werktage : Nat) (ausnahmeUmstaende : Bool) : Bool :=
  7 ≤ werktage || (ausnahmeUmstaende && 3 ≤ werktage)

/-- § 6 Abs 4: Die Entscheidungsfrist für den Bewilligungsantrag ist drei Monate; das Modell zählt sie als drei
kalendarische Monate ab dem Tag des Antrags (Annahme 2). -/
def entscheidungsfrist (antrag : Datum) : Datum :=
  Datum.plusMonate antrag 3

/-- Geltungsbeginn nach § 33 Abs 1: ab 1. Mai 2026 (mit dem folgenden Monat nach der Kundmachung). -/
def geltungsbeginn : Datum := { jahr := 2026, monat := 5, tag := 1 }

/-- Gilt das Modell für einen Stichtag? Ab dem Geltungsbeginn ja. -/
def gilt (d : Datum) : Bool :=
  Datum.le geltungsbeginn d

/-- § 23 Abs 1: Karfreitag und 24. Dezember. Die Wertung „stört den Charakter der Tage oder verletzt religiöse Gefühle“ ist eine Eingabe. -/
def karfreitagVerboten (tagIstKarfreitagOderHeiligerAbend charakterStoert : Bool) : Bool :=
  tagIstKarfreitagOderHeiligerAbend && charakterStoert

/-- § 30 Abs 2: Strafrahmen in Cent für die Gruppe lit f und j (1.500 € bis 22.000 €) und für die übrigen Gruppen (bis
3.700 €). -/
def strafeHoechstensCent (fJ : Bool) : Nat :=
  if fJ then 2200000 else 370000

/-- Untergrenze in Cent für lit f und j (§ 30 Abs 2 Satz 1). -/
def strafeMindestensCentFJ : Nat := 150000

/-! ## Annahmen und Lesarten

1. **Werktage:** Das Gesetz nennt keine Definition der Werktage (im gelesenen Text nicht gefunden). Das Modell nimmt die
   Zahl der Werktage als Eingabe, zählt sie also nicht selbst (offen, welche Tage Werktage sind; Sonntag und gesetzliche
   Feiertage sind nach der üblichen Auffassung keine Werktage, das ist aber als Annahme nicht geprüft).
2. **Drei Monate (§ 6 Abs 4):** Kalendermonate ab dem Tag des Antrags; ob § 33 AVG oder eine Verschiebung am Monatsende
   gilt, ist nicht modelliert.
3. **Gleichrang der Ausnahmen:** Die Bedingung „keine Gefährdung“ und der Ausschluss der verbotenen Art gelten für alle
   drei lit a bis c (der Satz „Dies gilt jedoch nicht …“ steht nach lit c und wird auf alle bezogen; das ist eine Lesart).
4. **Zeit:** „nicht vor 7:00 Uhr beginnt“ und „nicht nach 24:00 Uhr endet“ (lit b) bzw. „nicht nach 22:00 Uhr endet“ (lit c) sind Grenzen; 7:00, 22:00 und 24:00 zählen als erlaubt.

## Befunde

* **Die Anmeldefrist zählt Werktage, nicht Kalendertage:** Sieben Werktage sind je nach Feiertagen und Wochenenden
  mehr als sieben Kalendertage; das Modell nimmt die Zahl der Werktage als Eingabe und rechnet deshalb nicht in Tagen
  (`werktage_anmeldung`).
* **Die Schwelle von 2.000 Teilnehmenden trennt Klein- und Großveranstaltungen nur für mehr als 2.000:** Genau 2.000 ist
  noch eine Kleinveranstaltung (`kleinveranstaltung_grenze`).
* **Die Ausnahme von der Anmeldepflicht hat eine Zeitgrenze, die beide Enden betrifft:** Um 6:59 Uhr beginnend ist sie
  nicht gegeben; um 7:00 Uhr gegeben. Im Freien liegt die Grenze bei 600 Personen, in der Stätte bei 500
  (`ausnahme_anmeldung_grenze`).

## Nicht modelliert

* § 4 Abs 1 (Bewilligung der Landesregierung für Veranstaltungen im Umherziehen mit Gefahr) ist nicht als eigener Tatbestand
  modelliert: `ausgenommen` und `istGrossveranstaltung` setzen stillschweigend voraus, dass die Veranstaltung nicht
  bewilligungspflichtig ist. § 4 Abs 2 (Wanderschaustellung) und § 6 Abs 5 (fremde Bewilligung) ebenfalls nicht.
* § 5 (Voraussetzungen der Bewilligung), § 6 Abs 1 bis 3 und Abs 5 (Antrag, Unterlagen), § 7 bis § 12 (Bewilligungsvorschriften,
  Stellungnahme der Gemeinde nach § 11: dort steht eine Frist, die vier Wochen nicht überschreiten darf).
* § 13 Abs 3 (Gemeinde-Verordnung, die Kleinveranstaltungen von der Anmeldung befreit) und § 3 Abs 2 letzter Satz
  (Ordner, Behördenorgane und Sicherheitsorganisationen zählen nicht als teilnehmende Personen): die Zahl `teilnehmer` ist
  als bereinigte Zahl einzugeben.
* § 14 Abs 2 bis 5 (Bescheinigung, Auflagen; Ordnerdienst und Durchsuchung), § 15 bis § 22 (Untersagung, Verbot von
  Spielapparaten nach § 22 und Spielapparatekontrolle).
* § 23 Abs 2 (Verordnung, weitere Verbote), § 24 bis § 29 (Überwachung, Aufträge, Behördenzuständigkeit).
* § 30 Abs 1 (Verwaltungsübertretungen im Einzelnen; nur die Strafrahmen sind festgehalten) und Abs 3.
* § 33 Abs 2 (Außerkrafttreten des S.VAG 1997) und Abs 5 (anhängige Verfahren und altes Recht): die Übergangsregel ist im
  Modell nicht ausgewertet. Die Geltungsfunktion `gilt` ist nur ein Datumsvergleich.

Keine Rechtsauskunft. Siehe README.
-/

/-- Kleinveranstaltung bis 2.000 Teilnehmende, Großveranstaltung ab 2.001. -/
theorem kleinveranstaltung_grenze :
    istGrossveranstaltung 2000 = false ∧ istGrossveranstaltung 2001 = true := by
  decide

/-- Ausnahme nach § 13 Abs 2 lit b: 500 Personen in der Stätte genau sind noch ausgenommen, 501 nicht mehr; Beginn um
6:59 Uhr nicht, 7:00 Uhr schon. -/
theorem ausnahme_anmeldung_grenze :
    ausgenommen { ort := .staette, zahl := 500, beginn := 420, ende := 1320, verboteneArt := false, keineGefaehrdung := true } = true ∧
    ausgenommen { ort := .staette, zahl := 501, beginn := 420, ende := 1320, verboteneArt := false, keineGefaehrdung := true } = false ∧
    ausgenommen { ort := .staette, zahl := 500, beginn := 419, ende := 1320, verboteneArt := false, keineGefaehrdung := true } = false ∧
    ausgenommen { ort := .staette, zahl := 500, beginn := 420, ende := 1440, verboteneArt := false, keineGefaehrdung := true } = true ∧
    ausgenommen { ort := .freiluft, zahl := 600, beginn := 420, ende := 1440, verboteneArt := false, keineGefaehrdung := true } = false ∧
    ausgenommen { ort := .freiluft, zahl := 600, beginn := 420, ende := 1320, verboteneArt := false, keineGefaehrdung := true } = true ∧
    ausgenommen { ort := .staette, zahl := 600, beginn := 420, ende := 1320, verboteneArt := false, keineGefaehrdung := true } = false := by
  decide

/-- § 13 Abs 2 lit a: 500 Besucherplätze im Gastgewerbe sind noch ausgenommen, 501 nicht mehr; Zeiten spielen hier keine
Rolle. -/
theorem ausnahme_gastgewerbe_grenze :
    ausgenommen { ort := .gastgewerbe, zahl := 500, beginn := 0, ende := 1440, verboteneArt := false, keineGefaehrdung := true } = true ∧
    ausgenommen { ort := .gastgewerbe, zahl := 501, beginn := 0, ende := 1440, verboteneArt := false, keineGefaehrdung := true } = false := by
  decide

/-- § 14 Abs 1: Mit sieben Werktagen ist die Anmeldung rechtzeitig, mit sechs nicht; bei außergewöhnlichen Umständen
genügen drei Werktage, zwei nicht. -/
theorem werktage_anmeldung :
    rechtzeitig 7 false = true ∧ rechtzeitig 6 false = false ∧
    rechtzeitig 3 true = true ∧ rechtzeitig 2 true = false := by
  decide

/-- Geltung ab 1. Mai 2026: am 30. April 2026 noch nicht, am 1. Mai 2026 schon. -/
theorem gilt_ab_2026_05_01 :
    gilt { jahr := 2026, monat := 4, tag := 30 } = false ∧ gilt { jahr := 2026, monat := 5, tag := 1 } = true := by
  decide

/-- Karfreitagsverbot nach § 23 Abs 1 nur für Veranstaltungen, die den Charakter des Tages stören oder die religiösen
Gefühle der Bevölkerung zu verletzen geeignet sind; an einem anderen Tag nicht. -/
theorem karfreitag_verbot :
    karfreitagVerboten true true = true ∧ karfreitagVerboten true false = false ∧ karfreitagVerboten false true = false := by
  decide

/-- Der Strafrahmen für lit f und j ist höher als für die übrigen Übertretungen, und die Untergrenze liegt darunter. -/
theorem strafe_fj_hoeher : strafeHoechstensCent false < strafeHoechstensCent true ∧
    strafeMindestensCentFJ ≤ strafeHoechstensCent true := by
  decide

end AustrianLawLean.SbgVAG.Anmeldung
