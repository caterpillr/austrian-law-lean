import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Steiermärkisches Wohnbauförderungsgesetz 1993: Grenzen der Förderungsarten (§§ 10, 11, 15, 16, 27 bis 30, 38 bis 39a, 42 bis 44)

Fassung: RIS, Landesrecht Steiermark, Wohnbauförderungsgesetz 1993 (Gesetzesnummer `20000948`), abgefragt am 28. Dezember 2026:
§ 10 (`LST40014110`), § 11 (`LST40014112`), § 15 (`LST40014116`), § 16 (`LST40014117`), § 27 (`LST40014129`), § 28 (`LST40014130`),
§ 29 (`LST40014131`), § 30 (`LST40014132`), § 38 (`LST40014140`), § 39 (`LST40014141`), § 39a (`LST40032913`), § 42 (`LST40014144`),
§ 43 (`LST40014145`), § 44 (`LST40014146`).

Zitate (wörtlich, RIS, CC BY 4.0):

* **§ 10 Abs 1** (`LST40014110`): „Die Annuitätenzuschüsse werden für Kapitalmarktdarlehen und sonstige Fremdmittel mit einer Laufzeit von
  mindestens 20 Jahren sowie für Eigenmittel gemeinnütziger Bauvereinigungen gewährt.“
* **§ 11 Abs 1** (`LST40014112`): „Die Förderungsdarlehen können eine Laufzeit bis zu 50 Jahren und eine jährliche dekursive Verzinsung bis zur
  Höhe des Basiszinssatzes zuzüglich 3 % aufweisen.“
* **§ 15 Abs 1** (`LST40014116`): „Förderungsbeiträge können als nicht rückzahlbare Zuschüsse bis zum Ausmaß von 50 % der Gesamtbaukosten
  gewährt werden.“
* **§ 16 Abs 2** (`LST40014117`): „jedoch nur auf nicht länger als drei Jahre vom Zeitpunkt der Geltendmachung des Anspruches aus der
  Bürgschaft zurückliegende Rückstände“
* **§ 28 Abs 1** (`LST40014130`): „können auf die Dauer von mindestens 5 und höchstens 20 Jahren Annuitäten- oder Zinsenzuschüsse geleistet
  werden“
* **§ 38 Abs 1** (`LST40014140`): „auf die Dauer der Laufzeit, höchstens jedoch 10 Jahre lang, Zinsenzuschüsse geleistet werden.“
* **§ 39 Abs 2** (`LST40014141`): „jedoch nur auf nicht länger als ein Jahr vom Zeitpunkt der Geltendmachung des Anspruches aus der Bürgschaft
  zurückliegende Rückstände“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Nach § 56: § 10 Abs 1 ab dem 10. September 2009 (Abs 23), § 11 Abs 1 ab dem 1. Jänner 1999 (LGBl. Nr. 96/1998, Abs 11; das RIS nennt für
§ 11 die Novellen LGBl. Nr. 75/1998 und 96/1998), § 27 und § 42 ab dem 11. September 2001 (Abs 13), § 28 und § 38 ab dem 1. Jänner 1999
(Abs 11), § 29 ab dem 1. Jänner 2000 (Abs 12), § 39a ab dem 25. Juli 2024 (Abs 41). §§ 15, 16, 30, 39, 43 und 44 tragen im RIS keinen
Novellenvermerk; das Modell antwortet ab dem 1. Jänner 1993 (**Lesart**, § 55 Abs 8 bis 14 stellt auf diesen Tag ab). Vorher `none`.

## Rechtsprechung

Keine Rechtssätze gefunden. Abgefragt (28. 12. 2026): `ris.py judikatur "Stmk WFG 1993 §N"` bei `Justiz` und `Vwgh` für §§ 10, 11, 15, 16
27 bis 30, 38 bis 39a und 42 bis 44 (je 0 Treffer).

## Befunde

* **Die Bürgschaft deckt Rückstände verschieden weit zurück** (`fuenfter_abschnitt_nur_ein_jahr`): drei Jahre bei Errichtung und Sanierung,
  ein Jahr beim Wohnungserwerb von Jungfamilien.
* **Nie mehr als der verbürgte Betrag** (`buergschaft_hoechstens_verbuergt`), auch wenn Rückstände und Kosten höher sind.
* **Ein Zinsenzuschuss nach § 38 läuft nie länger als zehn Jahre** (`zinsenzuschuss_hoechstens_zehn_jahre`).

## Nicht modelliert

* Die Verordnungen über Art und Ausmaß der Förderungen, die Höhe der Zuschüsse und die besonderen Härtefälle als Begriff (Eingabe).
* § 10 Abs 3 bis 5 und § 10a (Erhöhungen und Pauschalbeträge ohne Zahl im Gesetz), § 12 (Sicherstellung) und §§ 41, 43 Satz 2.
* § 16 Abs 1 Sätze 2 und 3 (Löschungsverpflichtung und Sicherstellung).
* @nicht-modelliert 20000948/p10/abs2: Definition der Nutzfläche.
* @nicht-modelliert 20000948/p10/abs3: Erhöhung ohne Zahl im Gesetz.
* @nicht-modelliert 20000948/p10/abs4: Fixbetrag ohne Zahl.
* @nicht-modelliert 20000948/p10/abs5: Fixbetrag ohne Zahl.
* @nicht-modelliert 20000948/p10/abs7: Verordnungsermächtigung.
* @nicht-modelliert 20000948/p11/abs2: Änderungsklausel im Darlehensvertrag.
* @nicht-modelliert 20000948/p27/abs2: sinngemäße Anwendung der §§ 11 Abs 2, 12, 13.
* @nicht-modelliert 20000948/p27/abs3: Verordnungsermächtigung.
* @nicht-modelliert 20000948/p28/abs4: sinngemäße Anwendung bei Eigenmitteln gemeinnütziger Bauvereinigungen.
* @nicht-modelliert 20000948/p28/abs5: Verordnungsermächtigung.
* @nicht-modelliert 20000948/p38/abs2: Verweis auf § 5 Abs 3 (Darlehensbedingungen).
* @nicht-modelliert 20000948/p38/abs4: Verordnungsermächtigung.
* @nicht-modelliert 20000948/p39a/abs1: Gewährung als Befugnis, Verordnung.
* @nicht-modelliert 20000948/p42/abs2: sinngemäße Anwendung der §§ 11 Abs 2 und 12, Sicherstellung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 15, 16, 27–30, 38–39a, 42–44 Stmk WFG 1993 | `buergschaft_hoechstens_verbuergt`, `fuenfter_abschnitt_nur_ein_jahr`

namespace AustrianLawLean.StmkWFG.Foerderungsarten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- Wiederverlautbarte Fassung: Untergrenze für Paragraphen ohne Novellenvermerk. -/
def fassungWv : Datum := ⟨1993, 1, 1⟩
/-- § 56 Abs 11. -/
def fassung1999 : Datum := ⟨1999, 1, 1⟩
/-- § 56 Abs 12. -/
def fassung2000 : Datum := ⟨2000, 1, 1⟩
/-- § 56 Abs 13. -/
def fassung2001 : Datum := ⟨2001, 9, 11⟩
/-- § 56 Abs 23. -/
def fassung2009 : Datum := ⟨2009, 9, 10⟩
/-- § 56 Abs 41. -/
def fassung2024 : Datum := ⟨2024, 7, 25⟩

/-! ## Laufzeiten und Zinssätze -/

/-- Welche Darlehensbestimmung. -/
inductive Darlehen where
  /-- § 11: Errichtung. Zinssatz bis Basiszinssatz plus 3 Prozentpunkte. -/
  | errichtung
  /-- § 27: Sanierung. -/
  | sanierung
  /-- § 42: Wohnumfeld (VI. Hauptstück). -/
  | wohnumfeld
  deriving DecidableEq, Repr

/-- §§ 11 Abs 1, 27 Abs 1, 42 Abs 1: Liegen Laufzeit (Monate) und Zinssatz (Basispunkte im Jahr) innerhalb der Höchstgrenzen?
    `basiszinsBp` (er kann negativ sein) ist nur für § 11 von Belang. `none` vor dem Beginn der jeweiligen Fassung.
    @key p11/abs1
    @key p27/abs1
    @key p42/abs1 -/
def darlehenZulaessig (stichtag : Datum) (d : Darlehen) (laufzeitMonate zinsBp : Nat) (basiszinsBp : Int) : Option Bool :=
  match d with
  | .errichtung => if Datum.lt stichtag fassung1999 then none else some (decide (laufzeitMonate ≤ 600) && decide ((zinsBp : Int) ≤ basiszinsBp + 300))
  | .sanierung => if Datum.lt stichtag fassung2001 then none else some (decide (laufzeitMonate ≤ 420) && decide (zinsBp ≤ 600))
  | .wohnumfeld => if Datum.lt stichtag fassung2001 then none else some (decide (laufzeitMonate ≤ 600) && decide (zinsBp ≤ 600))

/-- Annuitäten- oder Zinsenzuschüsse nach § 28 (Sanierung) und § 43 (Wohnumfeld). -/
inductive Zuschuss where
  /-- § 28 Abs 1. -/
  | sanierung
  /-- § 43. -/
  | wohnumfeld
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und § 43: Dauer mindestens fünf und höchstens zwanzig Jahre.
    @key p28/abs1
    @key p43 -/
def zuschussDauerZulaessig (stichtag : Datum) (z : Zuschuss) (monate : Nat) : Option Bool :=
  let ab := match z with
    | .sanierung => fassung1999
    | .wohnumfeld => fassungWv
  if Datum.lt stichtag ab then none else some (decide (60 ≤ monate) && decide (monate ≤ 240))

/-- § 38 Abs 1: längste Dauer eines Zinsenzuschusses zum Wohnungserwerb in Monaten.
    @key p38/abs1 -/
def zinsenzuschussMonate (stichtag : Datum) (laufzeitMonate : Nat) : Option Nat :=
  if Datum.lt stichtag fassung1999 then none else some (min laufzeitMonate 120)

/-! ## Annuitätenzuschüsse und Beiträge bei Errichtung -/

/-- § 10 Abs 1 Satz 3 und Abs 6: Wofür ein Annuitätenzuschuss in Betracht kommt. `fremdmittelLaufzeitMonate` ist `none` für Eigenmittel
    gemeinnütziger Bauvereinigungen. Bauvorhaben mit freistehenden Eigenheimen sind nach Abs 6 ausgeschlossen. `none` vor dem
    10. September 2009. „Können gewährt werden“: Ausgeschlossen ist `nein`, sonst `offen` (die übrigen Voraussetzungen, §§ 5 bis 7, sind nicht
    geprüft).
    @key p10/abs1
    @key p10/abs6 -/
def annuitaetenzuschussMoeglich (stichtag : Datum) (enthaeltFreistehendeEigenheime : Bool) (fremdmittelLaufzeitMonate : Option Nat) :
    Option Wertung :=
  if Datum.lt stichtag fassung2009 then none
  else some (if !enthaeltFreistehendeEigenheime && (match fremdmittelLaufzeitMonate with
    | some m => decide (240 ≤ m)
    | none => true) then .offen else .nein)

/-- § 10 Abs 1 Satz 6: Bei Errichtung von Eigentumswohnungen können Eigenmittel von höchstens 20 % vorgesehen werden. -/
def eigenmittelVorgabeZulaessig (stichtag : Datum) (vorgabeProzent : Nat) : Option Bool :=
  if Datum.lt stichtag fassung2009 then none else some (decide (vorgabeProzent ≤ 20))

/-- § 15 Abs 1: Förderungsbeiträge höchstens 50 % der Gesamtbaukosten (Beträge in Cent).
    @key p15/abs1 -/
def beitragErrichtungZulaessig (stichtag : Datum) (beitragCent gesamtbaukostenCent : Nat) : Option Bool :=
  if Datum.lt stichtag fassungWv then none else some (decide (2 * beitragCent ≤ gesamtbaukostenCent))

/-- § 29: Förderungsbeiträge zur Sanierung höchstens in der Höhe der Zuschüsse nach § 28.
    @key p29 -/
def beitragSanierungZulaessig (stichtag : Datum) (beitragCent zuschuesseCent : Nat) : Option Bool :=
  if Datum.lt stichtag fassung2000 then none else some (decide (beitragCent ≤ zuschuesseCent))

/-- § 44: Förderungsbeiträge höchstens in der vollen Höhe der Kosten der Maßnahmen.
    @key p44 -/
def beitragWohnumfeldZulaessig (stichtag : Datum) (beitragCent kostenCent : Nat) : Option Bool :=
  if Datum.lt stichtag fassungWv then none else some (decide (beitragCent ≤ kostenCent))

/-! ## Bürgschaft (§§ 16, 30, 39) -/

/-- Die drei Bürgschaften. -/
inductive Buergschaft where
  /-- § 16: Eigenheim, zu Zuschüssen nach § 14. -/
  | errichtung
  /-- § 30: Sanierung, zu Zuschüssen nach § 28. -/
  | sanierung
  /-- § 39: Wohnungserwerb (V. Hauptstück), zu Zinsenzuschüssen nach § 38. -/
  | wohnungserwerb
  deriving DecidableEq, Repr

/-- Wie viele Jahre Rückstände zurückreichen dürfen. -/
def rueckstandsJahre : Buergschaft → Nat
  | .errichtung => 3
  | .sanierung => 3
  | .wohnungserwerb => 1

/-- §§ 16 Abs 1 und 30 Abs 1: Die Übernahme setzt besondere Härtefälle (Wertung) und Zuschüsse nach der jeweiligen Bestimmung voraus; § 39
    Abs 1 verlangt nur die Zinsenzuschüsse. Sind die Voraussetzungen erfüllt, „kann“ das Land übernehmen (`offen`).
    @key p16/abs1
    @key p30/abs1
    @key p39/abs1 -/
def uebernahmeMoeglich (stichtag : Datum) (b : Buergschaft) (haertefall : Wertung) (zuschuesseGeleistet : Bool) : Option Wertung :=
  if Datum.lt stichtag fassungWv then none
  else some (Wertung.und (if zuschuesseGeleistet then .offen else .nein) (match b with
    | .errichtung => haertefall
    | .sanierung => haertefall
    | .wohnungserwerb => .ja))

/-- Ein Rückstand mit seiner Fälligkeit. -/
structure Rueckstand where
  /-- Fälligkeit. -/
  faellig : Datum
  /-- Betrag in Cent. -/
  cent : Nat

/-- Liegt der Rückstand höchstens die zulässigen Jahre vor der Geltendmachung? Lesart: Genau drei bzw. ein Jahr zurück zählt noch. -/
def erfasst (b : Buergschaft) (geltendmachung : Datum) (r : Rueckstand) : Bool :=
  Datum.le r.faellig geltendmachung &&
    Datum.le (monateZurueck geltendmachung (12 * rueckstandsJahre b)) r.faellig

/-- Summe der erfassten Rückstände. -/
def erfassteRueckstaende (b : Buergschaft) (geltendmachung : Datum) (rs : List Rueckstand) : Nat :=
  ((rs.filter (erfasst b geltendmachung)).map (·.cent)).sum

/-- §§ 16, 30, 39 Abs 2: Umfang der Bürgschaft in Cent: nicht rückständiger Darlehensbetrag samt Zinsen, erfasste Rückstände und
    Kosten der gerichtlichen Durchsetzung, insgesamt höchstens der verbürgte Darlehensbetrag.
    @key p16/abs2
    @key p30/abs2
    @key p39/abs2 -/
def haftungCent (stichtag : Datum) (b : Buergschaft) (verbuergtCent nichtRueckstaendigCent kostenCent : Nat) (geltendmachung : Datum)
    (rs : List Rueckstand) : Option Nat :=
  if Datum.lt stichtag fassungWv then none
  else some (min verbuergtCent (nichtRueckstaendigCent + erfassteRueckstaende b geltendmachung rs + kostenCent))

/-! ## Einstellung und Rückzahlung (§§ 15 Abs 2, 28 Abs 2 und 3, 38 Abs 3, 39a Abs 2) -/

/-- Gründe, die § 28 Abs 2 nennt. -/
structure Sanierungsfoerderung where
  /-- Das Darlehen wurde gekündigt. -/
  darlehenGekuendigt : Bool
  /-- Die gesetzlich obliegende Erhaltung wird unterlassen. -/
  erhaltungUnterlassen : Bool
  /-- Wohnung ohne Zustimmung umgewandelt oder widmungswidrig verwendet oder das zugelassen. -/
  widmungswidrig : Bool
  /-- Bedingungen oder Auflagen der Zusicherung nicht erfüllt. -/
  auflagenVerletzt : Bool

/-- § 28 Abs 2: Zuschüsse zur Sanierung sind einzustellen.
    @key p28/abs2 -/
def sanierungszuschussEinzustellen (stichtag : Datum) (f : Sanierungsfoerderung) : Option Bool :=
  if Datum.lt stichtag fassung1999 then none
  else some (f.darlehenGekuendigt || f.erhaltungUnterlassen || f.widmungswidrig || f.auflagenVerletzt)

/-- § 28 Abs 3 und § 38 Abs 3: Zinssatz (Basispunkte im Jahr) für nach dem Einstellungsgrund ausbezahlte Zuschüsse.
    @key p28/abs3
    @key p38/abs3 -/
def rueckzahlungszinsBp (stichtag : Datum) (basiszinsBp : Int) : Option Int :=
  if Datum.lt stichtag fassung1999 then none else some (basiszinsBp + 500)

/-- § 38 Abs 3 Satz 1: Zinsenzuschüsse zum Wohnungserwerb sind einzustellen.
    @key p38/abs3 -/
def zinsenzuschussEinzustellen (stichtag : Datum) (darlehenGekuendigt auflagenVerletzt : Bool) : Option Bool :=
  if Datum.lt stichtag fassung1999 then none else some (darlehenGekuendigt || auflagenVerletzt)

/-- Beginn der gelesenen Fassung des § 47 (1. September 2016); für frühere Tage ist der Wortlaut nicht gelesen. -/
def fassung47 : Datum := ⟨2016, 9, 1⟩

/-- § 39a Abs 2: Beiträge sind zurückzuzahlen, wenn Bedingungen oder Auflagen nicht erfüllt werden; bei widmungswidriger Verwendung
    ordnet § 47 Abs 8 die Rückzahlung von Förderungen an.
    @key p39a/abs2 -/
def beitragZurueck (stichtag : Datum) (auflagenVerletzt widmungswidrig : Bool) : Option Bool :=
  if Datum.lt stichtag fassung2024 then none else some (auflagenVerletzt || widmungswidrig)

/-- § 15 Abs 2: Förderungsbeiträge sind bei Kündigungsgründen nach § 13 Abs 1 und 3 zurückzuzahlen (§ 13 in
    `AustrianLawLean.StmkWFG.Kuendigung`; hier die Tatsache, dass ein solcher Grund vorliegt) und bei widmungswidriger Verwendung
    (§ 47 Abs 8); ohne Grund nach § 13 ist eine widmungswidrige Verwendung vor dem 1. September 2016 `none`.
    @key p15/abs2 -/
def errichtungsbeitragZurueck (stichtag : Datum) (grundNachParagraph13 widmungswidrig : Bool) : Option Bool :=
  if Datum.lt stichtag fassungWv || (!grundNachParagraph13 && widmungswidrig && Datum.lt stichtag fassung47) then none
  else some (grundNachParagraph13 || widmungswidrig)

/-! ## Sätze -/

/-- Die Haftung übersteigt nie den verbürgten Betrag. -/
theorem buergschaft_hoechstens_verbuergt (s : Datum) (b : Buergschaft) (v n k : Nat) (g : Datum) (rs : List Rueckstand) (x : Nat)
    (h : haftungCent s b v n k g rs = some x) : x ≤ v := by
  unfold haftungCent at h
  split at h
  · cases h
  · simp at h; omega

/-- Ein Zinsenzuschuss zum Wohnungserwerb läuft nie länger als zehn Jahre und nie länger als das Darlehen. -/
theorem zinsenzuschuss_hoechstens_zehn_jahre (s : Datum) (l m : Nat) (h : zinsenzuschussMonate s l = some m) : m ≤ 120 ∧ m ≤ l := by
  unfold zinsenzuschussMonate at h
  split at h
  · cases h
  · simp at h; omega

example : zinsenzuschussMonate ⟨2026, 1, 1⟩ 300 = some 120 := by decide
example : zinsenzuschussMonate ⟨2026, 1, 1⟩ 72 = some 72 := by decide

/-- Ein zwei Jahre alter Rückstand ist bei Errichtung und Sanierung erfasst, beim Wohnungserwerb nicht. -/
theorem fuenfter_abschnitt_nur_ein_jahr :
    erfasst .errichtung ⟨2026, 6, 1⟩ ⟨⟨2024, 6, 1⟩, 100⟩ = true ∧ erfasst .sanierung ⟨2026, 6, 1⟩ ⟨⟨2024, 6, 1⟩, 100⟩ = true
      ∧ erfasst .wohnungserwerb ⟨2026, 6, 1⟩ ⟨⟨2024, 6, 1⟩, 100⟩ = false := by decide +kernel

/-! ## Beispiele -/

example : darlehenZulaessig ⟨2026, 1, 1⟩ .errichtung 600 500 200 = some true := by decide
example : darlehenZulaessig ⟨2026, 1, 1⟩ .errichtung 601 500 200 = some false := by decide
example : darlehenZulaessig ⟨2026, 1, 1⟩ .errichtung 600 501 200 = some false := by decide
example : darlehenZulaessig ⟨2026, 1, 1⟩ .sanierung 420 600 0 = some true := by decide
example : darlehenZulaessig ⟨2026, 1, 1⟩ .sanierung 421 600 0 = some false := by decide
example : darlehenZulaessig ⟨2026, 1, 1⟩ .wohnumfeld 600 601 0 = some false := by decide
example : darlehenZulaessig ⟨2001, 9, 10⟩ .sanierung 1 1 0 = none := by decide
example : zuschussDauerZulaessig ⟨2026, 1, 1⟩ .sanierung 60 = some true := by decide
example : zuschussDauerZulaessig ⟨2026, 1, 1⟩ .sanierung 59 = some false := by decide
example : zuschussDauerZulaessig ⟨2026, 1, 1⟩ .wohnumfeld 240 = some true := by decide
example : zuschussDauerZulaessig ⟨2026, 1, 1⟩ .wohnumfeld 241 = some false := by decide
example : annuitaetenzuschussMoeglich ⟨2026, 1, 1⟩ false (some 240) = some .offen := by decide
example : annuitaetenzuschussMoeglich ⟨2026, 1, 1⟩ false (some 239) = some .nein := by decide
example : annuitaetenzuschussMoeglich ⟨2026, 1, 1⟩ false none = some .offen := by decide
example : annuitaetenzuschussMoeglich ⟨2026, 1, 1⟩ true none = some .nein := by decide
example : eigenmittelVorgabeZulaessig ⟨2026, 1, 1⟩ 20 = some true := by decide
example : eigenmittelVorgabeZulaessig ⟨2026, 1, 1⟩ 21 = some false := by decide
example : beitragErrichtungZulaessig ⟨2026, 1, 1⟩ 50 100 = some true := by decide
example : beitragErrichtungZulaessig ⟨2026, 1, 1⟩ 51 100 = some false := by decide
example : beitragSanierungZulaessig ⟨2026, 1, 1⟩ 100 100 = some true := by decide
example : beitragSanierungZulaessig ⟨2026, 1, 1⟩ 101 100 = some false := by decide
example : beitragWohnumfeldZulaessig ⟨2026, 1, 1⟩ 100 100 = some true := by decide
example : beitragWohnumfeldZulaessig ⟨2026, 1, 1⟩ 101 100 = some false := by decide
example : uebernahmeMoeglich ⟨2026, 1, 1⟩ .errichtung .ja true = some .offen := by decide
example : uebernahmeMoeglich ⟨2026, 1, 1⟩ .errichtung .nein true = some .nein := by decide
example : uebernahmeMoeglich ⟨2026, 1, 1⟩ .sanierung .ja false = some .nein := by decide
example : uebernahmeMoeglich ⟨2026, 1, 1⟩ .wohnungserwerb .nein true = some .offen := by decide
example : haftungCent ⟨2026, 6, 1⟩ .errichtung 1000 500 100 ⟨2026, 6, 1⟩ [⟨⟨2023, 6, 1⟩, 50⟩, ⟨⟨2023, 5, 31⟩, 70⟩] = some 650 := by
  decide +kernel
example : haftungCent ⟨2026, 6, 1⟩ .wohnungserwerb 1000 950 100 ⟨2026, 6, 1⟩ [⟨⟨2025, 6, 1⟩, 50⟩] = some 1000 := by decide +kernel
example : haftungCent ⟨2026, 6, 1⟩ .wohnungserwerb 1000 0 0 ⟨2026, 6, 1⟩ [⟨⟨2025, 5, 31⟩, 50⟩] = some 0 := by decide +kernel
example : sanierungszuschussEinzustellen ⟨2026, 1, 1⟩ ⟨true, false, false, false⟩ = some true := by decide
example : sanierungszuschussEinzustellen ⟨2026, 1, 1⟩ ⟨false, true, false, false⟩ = some true := by decide
example : sanierungszuschussEinzustellen ⟨2026, 1, 1⟩ ⟨false, false, true, false⟩ = some true := by decide
example : sanierungszuschussEinzustellen ⟨2026, 1, 1⟩ ⟨false, false, false, true⟩ = some true := by decide
example : sanierungszuschussEinzustellen ⟨2026, 1, 1⟩ ⟨false, false, false, false⟩ = some false := by decide
example : rueckzahlungszinsBp ⟨2026, 1, 1⟩ 153 = some 653 := by decide
example : zinsenzuschussEinzustellen ⟨2026, 1, 1⟩ false true = some true := by decide
example : zinsenzuschussEinzustellen ⟨2026, 1, 1⟩ true false = some true := by decide
example : zinsenzuschussEinzustellen ⟨2026, 1, 1⟩ false false = some false := by decide
example : beitragZurueck ⟨2026, 1, 1⟩ false true = some true := by decide
example : erfasst .errichtung ⟨2026, 6, 1⟩ ⟨⟨2026, 6, 2⟩, 100⟩ = false := by decide +kernel
example : beitragZurueck ⟨2026, 1, 1⟩ true false = some true := by decide
example : beitragZurueck ⟨2024, 7, 24⟩ true false = none := by decide
example : errichtungsbeitragZurueck ⟨2026, 1, 1⟩ false false = some false := by decide
example : errichtungsbeitragZurueck ⟨2026, 1, 1⟩ false true = some true := by decide
example : errichtungsbeitragZurueck ⟨2010, 1, 1⟩ false true = none := by decide
example : errichtungsbeitragZurueck ⟨2010, 1, 1⟩ true true = some true := by decide

end AustrianLawLean.StmkWFG.Foerderungsarten
