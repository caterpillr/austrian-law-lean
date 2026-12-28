import AustrianLawLean.NOeBestG.Totenbeschau

/-!
# NÖ Bestattungsgesetz 2007: Friedhofsgebühren der Gemeinde

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007, LGBl. 9480, Gesetzesnummer 20000968, Fassung vom 27. Dezember 2026, CC BY 4.0.
§ 34 (`LNO40009955`), § 35 (`LNO40014748`), § 36 (`LNO40014749`), § 37 (`LNO40014750`), § 38 (`LNO40046261`), § 39
(`LNO40009960`).

**§ 34 Abs 1:** „Die Gemeinde kann für die Benützung der von der Gemeinde betriebenen Bestattungsanlagen mit Beschluss des
Gemeinderates Gebühren festsetzen.“ Abs 2: „Der voraussichtliche Jahresertrag aus den Gebühren darf das doppelte
Jahreserfordernis für die Erhaltung und den Betrieb der Anlage sowie für die Verzinsung und Tilgung der Errichtungskosten
unter Berücksichtigung einer der Art der Einrichtung oder Anlage entsprechender Lebensdauer nicht übersteigen.“

**§ 36 Abs 3:** „Die Gebühr für die Verlängerung des Benützungsrechtes darf nicht höher sein als die Grabstellengebühr.“

**§ 38 Abs 1:** Die Gebührenschuld entsteht bei der Grabstellengebühr mit der Zuweisung, bei der Verlängerungsgebühr mit der
weiteren Belegung oder mit Ende der ablaufenden Benützungsdauer (sofern eine anschließende Verlängerung des Benützungsrechtes
erfolgt), bei der Leichenkammer mit dem Beginn der Benützung, bei der
Einäscherung mit dieser, bei der Beerdigung mit der Beisetzung, bei der Enterdigung mit der Erteilung der Bewilligung. Abs 2:
„Die Gebühr für die anschließende Verlängerung des Benützungsrechtes ist bis zum Ende der ablaufenden Benützungsdauer (§ 27
Abs. 5) zu entrichten.“

**§ 39:** „Wird von der benützungsberechtigten Person auf eine Grabstelle, die noch unbelegt ist oder durch Enterdigung leer
geworden ist, vor Ablauf des Benützungsrechts verzichtet, hat die Gemeinde das anteilsmäßige Guthaben festzustellen und
rückzuerstatten.“

## Geltungsbeginn

§ 34 und § 39 gelten in der verwendeten Fassung seit 1. Jänner 2015, §§ 35 bis 38 seit 7. Juli 2015 (§ 38 wurde 2020 nur
sprachlich geändert). Für Tage davor sagen die Funktionen nichts (`none`). Vor dem 7. Juli 2015 trug etwa nach § 38 Abs 3 die
anordnende Gebietskörperschaft die Gebühr behördlich angeordneter Enterdigungen. Nach § 43 Abs 3 gelten alte
Friedhofsgebührenordnungen bis zu neuen weiter; die Höhe der Gebühren steht nur in der Verordnung der Gemeinde.

## Lesarten

* § 39: ‚anteilsmäßiges Guthaben‘ ohne Rechenweise. Das Modell gibt Grenzen: mindestens der Anteil der ganzen noch nicht
  begonnenen Kalenderjahre, höchstens der Anteil einschließlich des laufenden Jahres, bezogen auf die Dauer des Rechts.
* § 37 Abs 1: ‚nach begonnenen Tagen‘ liest das Modell als Kalendertage oder als 24-Stunden-Abschnitte; der Betrag steht nur,
  wenn beide gleich zählen.

## Rechtsprechung

* **Verordnung des Gemeinderates** (LVwG Niederösterreich, 15. 7. 2019, LVwG-AV-639/001-2019,
  ECLI:AT:LVWGNI:2019:LVwG.AV.639.001.2019): Die Vorschreibung einer Beerdigungsgebühr setzt eine Verordnung des
  Gemeinderates voraus.
* **Eigenleistungen** (LVwG Niederösterreich, 29. 5. 2019, LVwG-AV-592/001-2019,
  ECLI:AT:LVWGNI:2019:LVwG.AV.592.001.2019): Die Beerdigungsgebühr entsteht mit der Beisetzung und trifft die
  Vorsorgepflichtigen. Für die Gebühr
  ist eigene Arbeit (dort eines beauftragten Bestatters und Steinmetzen) ohne Bedeutung; über einen zivilrechtlichen
  Ersatzanspruch ist damit nicht entschieden.

## Nicht modelliert

* § 34 Abs 3 (verschiedene Höhen je Friedhof), § 35 Abs 2 (privatrechtliches Entgelt), § 36 Abs 2 und § 37 Abs 1 Sätze 2 und 3
  (Staffelung).
* § 36 Abs 4 (anteilige Gebühr bei Verlängerung durch Belegung: ohne Rechenweise).
* § 37 Abs 2 und 4 (Einäscherungs- und Enterdigungsgebühr außer als Gebührenart), Abs 3 Satz 2 (Herabsetzung für Kinder: nur ‚kann‘).
* Höhe aller Gebühren (Verordnung der Gemeinde) und das Abgabenverfahren (BAO, Verjährung).
-/

-- Modultabelle: §§ 34 bis 39 NÖ Bestattungsgesetz 2007 (Friedhofsgebühren) | `verlaengerung_nie_hoeher`, `rueckerstattung_hoechstens_gebuehr`

namespace AustrianLawLean.NOeBestG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebungBao fristendeBao108)
open NOeBestG.Totenbeschau (seit fassung2015 fassungJuli2015)

/-! ## Rahmen der Gebührenordnung (§§ 34 bis 36) -/

/-- § 34 Abs 1 (LVwG-AV-639/001-2019): Gibt es die Grundlage, ohne die keine Gebühr vorgeschrieben werden darf (Anlage der
Gemeinde, Verordnung des Gemeinderates)? Ob eine bestimmte Gebühr vorzuschreiben ist, hängt daneben an Art, Entstehen und
Schuldner (§§ 35 bis 38). -/
def vorschreibungsGrundlage (stichtag : Datum) (gemeindeBetreibt verordnungGemeinderat : Bool) : Option Bool :=
  seit fassung2015 stichtag (gemeindeBetreibt && verordnungGemeinderat)

/-- § 34 Abs 2: Hält der voraussichtliche Jahresertrag die Grenze des doppelten Jahreserfordernisses? Geprüft ist nur diese
Grenze, nicht ob die Gebührenordnung sonst rechtmäßig ist. -/
def ertragsGrenzeGewahrt (stichtag : Datum) (ertragCent erfordernisCent : Nat) : Option Bool :=
  seit fassung2015 stichtag (decide (ertragCent ≤ 2 * erfordernisCent))

/-- Die Gebührenarten des § 35 Abs 1. -/
inductive Gebuehrenart where
  | grabstelle
  | verlaengerung
  /-- Leichenkammer oder Aufbahrungshalle. -/
  | kammer
  | einaescherung
  /-- Be- und Enterdigung: Beisetzung. -/
  | beerdigung
  /-- Be- und Enterdigung: Enterdigung. -/
  | enterdigung
  deriving DecidableEq, Repr

/-- § 36 Abs 3: Die Verlängerungsgebühr darf nicht höher sein als die Grabstellengebühr. Geprüft ist nur diese Höchstgrenze. -/
def verlaengerungsHoechstgrenzeGewahrt (stichtag : Datum) (grabstelleCent verlaengerungCent : Nat) : Option Bool :=
  seit fassungJuli2015 stichtag (decide (verlaengerungCent ≤ grabstelleCent))

/-- § 37 Abs 1: Die Zahl der begonnenen Tage aus Kalendertagen und 24-Stunden-Abschnitten: nur wenn beide gleich zählen. -/
def kammerTage (stichtag : Datum) (kalendertage stunden : Nat) : Option Nat :=
  if kalendertage = (stunden + 23) / 24 then seit fassungJuli2015 stichtag kalendertage else none

/-- Die Gebühr für die Leichenkammer bei einem Tagessatz. -/
def kammerGebuehrCent (stichtag : Datum) (tagessatzCent kalendertage stunden : Nat) : Option Nat :=
  (kammerTage stichtag kalendertage stunden).map (· * tagessatzCent)

/-! ## Entstehen, Fälligkeit, Schuldner (§ 38) -/

/-- Das Ereignis, mit dem die Schuld entsteht. -/
inductive Ereignis where
  | zuweisung
  /-- Weitere Belegung (§ 27 Abs 6). -/
  | weitereBelegung
  /-- Ende der ablaufenden Benützungsdauer bei anschließender Verlängerung (§ 27 Abs 7). -/
  | endeBenuetzungsdauer
  | beginnBenuetzung
  | einaescherung
  | beisetzung
  | bewilligungEnterdigung
  deriving DecidableEq, Repr

/-- § 38 Abs 1: Lässt dieses Ereignis die Schuld der Art entstehen? -/
def schuldEntsteht (stichtag : Datum) (g : Gebuehrenart) (e : Ereignis) : Option Bool :=
  seit fassungJuli2015 stichtag <| match g, e with
    | .grabstelle, .zuweisung => true
    | .verlaengerung, .weitereBelegung => true
    | .verlaengerung, .endeBenuetzungsdauer => true
    | .kammer, .beginnBenuetzung => true
    | .einaescherung, .einaescherung => true
    | .beerdigung, .beisetzung => true
    | .enterdigung, .bewilligungEnterdigung => true
    | _, _ => false

/-- Letzter Tag der Dreitagesfrist des § 211 Abs 2 BAO nach dem (nach § 108 Abs 3 BAO verschobenen) 31. Dezember: dreimal der
nächste Tag, der nicht Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember ist. -/
def nachfristEnde (endeJahr : Nat) : Datum :=
  let naechster (d : Datum) := fristendeBao108 (d.plusTage 1)
  naechster (naechster (naechster (fristendeBao108 ⟨endeJahr, 12, 31⟩)))

/-- § 38 Abs 2: Ist die Gebühr der anschließenden Verlängerung bis zum Ende der ablaufenden Benützungsdauer (31. Dezember)
entrichtet? Fällt der 31. Dezember auf einen freien Tag, bleibt die Zeit bis zum nächsten Werktag `offen` (§ 108 Abs 3 BAO).
Auch eine Gutschrift in den drei Tagen danach ist `offen`: Bei einer Überweisung bleibt die Verspätung nach § 211 Abs 2 BAO
ohne Rechtsfolgen, die Zahlungsart ist aber nicht Eingabe. `nein` heißt nicht, dass das Recht schon erloschen ist (§ 27 Abs 7,
§ 29 Abs 2). -/
def verlaengerungRechtzeitig (stichtag : Datum) (endeJahr : Nat) (zahlung : Datum) : Option Wertung :=
  seit fassungJuli2015 stichtag <|
    match rechtzeitigMitOderOhneVerschiebungBao ⟨endeJahr, 12, 31⟩ zahlung with
    | .nein => if zahlung.le (nachfristEnde endeJahr) then .offen else .nein
    | r => r

/-- Wer schuldet. -/
inductive Schuldner where
  | benuetzungsberechtigte
  /-- Antragstellende Person beim Eintritt nach § 28 Abs 2. -/
  | antragsteller
  /-- Wer für die Bestattung Vorsorge zu tragen hat. -/
  | vorsorgepflichtige
  | bewilligungsinhaber
  deriving DecidableEq, Repr

/-- § 38 Abs 3. `eintrittNach28`: Gebühr beim Eintritt in das Benützungsrecht nach § 28 Abs 2. -/
def schuldner (stichtag : Datum) (g : Gebuehrenart) (eintrittNach28 : Bool) : Option Schuldner :=
  seit fassungJuli2015 stichtag <| match g with
    | .grabstelle | .verlaengerung => if eintrittNach28 then .antragsteller else .benuetzungsberechtigte
    | .kammer | .einaescherung | .beerdigung => .vorsorgepflichtige
    | .enterdigung => .bewilligungsinhaber

/-- LVwG-AV-592/001-2019: Eigene Arbeit mindert die Beerdigungsgebühr nicht. -/
def beerdigungsgebuehrCent (stichtag : Datum) (gebuehrCent _eigenleistungCent : Nat) : Option Nat :=
  seit fassungJuli2015 stichtag gebuehrCent

/-- Die eigene Leistung ändert die Gebühr nicht. -/
theorem eigenleistung_unerheblich (stichtag : Datum) (g a b : Nat) :
    beerdigungsgebuehrCent stichtag g a = beerdigungsgebuehrCent stichtag g b := rfl

/-! ## Rückerstattung (§ 39) -/

/-- § 39: Besteht ein Anspruch auf Rückerstattung? Verzicht der berechtigten Person, Grabstelle unbelegt oder durch Enterdigung
leer, schriftlicher Verzicht (§ 29 Abs 1 Z 2), vor Ablauf des Benützungsrechts (letzter Tag: 31. Dezember des Endjahres). -/
def rueckerstattungAnspruch (verzicht : Datum) (endeJahr : Nat) (durchBerechtigte schriftlich unbelegt leerDurchEnterdigung : Bool) :
    Option Bool :=
  seit fassung2015 verzicht
    (durchBerechtigte && schriftlich && (unbelegt || leerDurchEnterdigung) && decide (verzicht.jahr ≤ endeJahr))

/-- Grenzen des anteiligen Guthabens in Cent: `untergrenze` zählt nur die Kalenderjahre nach dem Jahr des Verzichts,
`obergrenze` das Jahr des Verzichts mit (höchstens die ganze Dauer). -/
structure Spanne where
  untergrenze : Nat
  obergrenze : Nat
  deriving DecidableEq

/-- § 39: Grenzen des Guthabens aus Gebühr, Dauer in Kalenderjahren und letztem Jahr (*Lesart*). Ein Verzicht im Jahr vor Beginn
der Dauer (§ 27 Abs 8) gibt die ganze Gebühr. `none` bei Dauer 0, einem Verzicht nach dem Ende oder noch früher. -/
def guthabenSpanne (verzicht : Datum) (gebuehrCent dauerJahre endeJahr : Nat) : Option Spanne :=
  if dauerJahre = 0 ∨ endeJahr < verzicht.jahr ∨ verzicht.jahr + dauerJahre < endeJahr then none
  else seit fassung2015 verzicht
    ⟨gebuehrCent * (endeJahr - verzicht.jahr) / dauerJahre, gebuehrCent * min dauerJahre (endeJahr - verzicht.jahr + 1) / dauerJahre⟩

/-! ## Sätze -/

/-- Wahrt die Verlängerungsgebühr die Höchstgrenze, ist sie nie höher als die Grabstellengebühr. -/
theorem verlaengerung_nie_hoeher (stichtag : Datum) (g v : Nat)
    (h : verlaengerungsHoechstgrenzeGewahrt stichtag g v = some true) : v ≤ g := by
  unfold verlaengerungsHoechstgrenzeGewahrt seit at h
  split at h <;> simp at h
  exact h

/-- Anwendung: 120 Euro Verlängerung bei 150 Euro Grabstellengebühr. -/
example : (12000 : Nat) ≤ 15000 := verlaengerung_nie_hoeher ⟨2026, 3, 1⟩ 15000 12000 (by decide)

/-- Auch die Obergrenze des Guthabens übersteigt die Gebühr nicht. -/
theorem rueckerstattung_hoechstens_gebuehr (verzicht : Datum) (g dauer ende : Nat) (s : Spanne)
    (h : guthabenSpanne verzicht g dauer ende = some s) : s.untergrenze ≤ s.obergrenze ∧ s.obergrenze ≤ g := by
  unfold guthabenSpanne seit at h
  split at h
  · simp at h
  · rename_i hc
    split at h
    · simp at h
      subst h
      refine ⟨Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega)), ?_⟩
      apply Nat.div_le_of_le_mul
      rw [Nat.mul_comm dauer]
      exact Nat.mul_le_mul_left _ (by omega)
    · simp at h

/-- Anwendung: 100 Euro, zehn Jahre bis 2035, Verzicht 2030. -/
example : (5000 : Nat) ≤ 6000 ∧ 6000 ≤ 10000 :=
  rueckerstattung_hoechstens_gebuehr ⟨2030, 3, 1⟩ 10000 10 2035 ⟨5000, 6000⟩ (by decide)

/-- Rahmen: doppeltes Jahreserfordernis, Verlängerungsgebühr, Vorschreibung. -/
theorem rahmen_faelle :
    ertragsGrenzeGewahrt ⟨2026, 3, 1⟩ 200 100 = some true ∧ ertragsGrenzeGewahrt ⟨2026, 3, 1⟩ 201 100 = some false ∧
    verlaengerungsHoechstgrenzeGewahrt ⟨2026, 3, 1⟩ 100 100 = some true ∧
    verlaengerungsHoechstgrenzeGewahrt ⟨2026, 3, 1⟩ 100 101 = some false ∧
    verlaengerungsHoechstgrenzeGewahrt ⟨2015, 7, 6⟩ 100 1 = none ∧
    vorschreibungsGrundlage ⟨2026, 3, 1⟩ true true = some true ∧ vorschreibungsGrundlage ⟨2026, 3, 1⟩ true false = some false ∧
    vorschreibungsGrundlage ⟨2026, 3, 1⟩ false true = some false ∧ vorschreibungsGrundlage ⟨2014, 12, 31⟩ true true = none := by decide

/-- Leichenkammer: 3 Kalendertage und 49 bis 72 Stunden zählen gleich; bei 2 Kalendertagen und 49 Stunden nicht. -/
theorem kammer_faelle :
    kammerTage ⟨2026, 3, 1⟩ 3 49 = some 3 ∧ kammerTage ⟨2026, 3, 1⟩ 3 72 = some 3 ∧ kammerTage ⟨2026, 3, 1⟩ 3 73 = none ∧
    kammerTage ⟨2026, 3, 1⟩ 2 49 = none ∧ kammerGebuehrCent ⟨2026, 3, 1⟩ 2000 3 72 = some 6000 ∧
    kammerGebuehrCent ⟨2026, 3, 1⟩ 2000 2 72 = none := by decide

/-- § 38: welches Ereignis, bis wann, wer. -/
theorem schuld_faelle :
    schuldEntsteht ⟨2026, 3, 1⟩ .grabstelle .zuweisung = some true ∧
    schuldEntsteht ⟨2026, 3, 1⟩ .grabstelle .beisetzung = some false ∧
    schuldEntsteht ⟨2026, 3, 1⟩ .verlaengerung .weitereBelegung = some true ∧
    schuldEntsteht ⟨2026, 3, 1⟩ .verlaengerung .endeBenuetzungsdauer = some true ∧
    schuldEntsteht ⟨2026, 3, 1⟩ .kammer .beginnBenuetzung = some true ∧
    schuldEntsteht ⟨2026, 3, 1⟩ .einaescherung .einaescherung = some true ∧
    schuldEntsteht ⟨2026, 3, 1⟩ .beerdigung .beisetzung = some true ∧
    schuldEntsteht ⟨2026, 3, 1⟩ .enterdigung .bewilligungEnterdigung = some true ∧
    schuldEntsteht ⟨2026, 3, 1⟩ .enterdigung .beisetzung = some false ∧
    verlaengerungRechtzeitig ⟨2026, 3, 1⟩ 2030 ⟨2030, 12, 31⟩ = some .ja ∧
    verlaengerungRechtzeitig ⟨2026, 3, 1⟩ 2030 ⟨2031, 1, 2⟩ = some .offen ∧
    verlaengerungRechtzeitig ⟨2026, 3, 1⟩ 2030 ⟨2031, 1, 7⟩ = some .offen ∧
    verlaengerungRechtzeitig ⟨2026, 3, 1⟩ 2030 ⟨2031, 1, 8⟩ = some .nein ∧
    verlaengerungRechtzeitig ⟨2026, 3, 1⟩ 2028 ⟨2029, 1, 2⟩ = some .offen ∧
    schuldner ⟨2026, 3, 1⟩ .grabstelle false = some .benuetzungsberechtigte ∧
    schuldner ⟨2026, 3, 1⟩ .verlaengerung true = some .antragsteller ∧
    schuldner ⟨2026, 3, 1⟩ .beerdigung false = some .vorsorgepflichtige ∧
    schuldner ⟨2026, 3, 1⟩ .kammer true = some .vorsorgepflichtige ∧
    schuldner ⟨2026, 3, 1⟩ .einaescherung false = some .vorsorgepflichtige ∧
    schuldner ⟨2026, 3, 1⟩ .enterdigung false = some .bewilligungsinhaber ∧
    beerdigungsgebuehrCent ⟨2026, 3, 1⟩ 30000 0 = some 30000 ∧
    beerdigungsgebuehrCent ⟨2026, 3, 1⟩ 30000 10000 = some 30000 := by decide +kernel

/-- § 39: Anspruch nur bei leerer Grabstelle vor Ablauf; 100 Euro für zehn Jahre bis 2035, Verzicht 2030: zwischen 50 und 60 Euro. -/
theorem noe_rueckerstattung_faelle :
    rueckerstattungAnspruch ⟨2030, 3, 1⟩ 2035 true true true false = some true ∧
    rueckerstattungAnspruch ⟨2030, 3, 1⟩ 2035 true true false true = some true ∧
    rueckerstattungAnspruch ⟨2030, 3, 1⟩ 2035 true true false false = some false ∧
    rueckerstattungAnspruch ⟨2030, 3, 1⟩ 2035 false true true false = some false ∧
    rueckerstattungAnspruch ⟨2035, 12, 31⟩ 2035 true true true false = some true ∧
    rueckerstattungAnspruch ⟨2036, 1, 1⟩ 2035 true true true false = some false ∧
    rueckerstattungAnspruch ⟨2030, 3, 1⟩ 2035 true false true false = some false ∧
    guthabenSpanne ⟨2030, 3, 1⟩ 10000 10 2035 = some ⟨5000, 6000⟩ ∧
    guthabenSpanne ⟨2035, 3, 1⟩ 10000 10 2035 = some ⟨0, 1000⟩ ∧
    guthabenSpanne ⟨2026, 3, 1⟩ 10000 10 2035 = some ⟨9000, 10000⟩ ∧
    guthabenSpanne ⟨2025, 3, 1⟩ 10000 10 2035 = some ⟨10000, 10000⟩ ∧
    guthabenSpanne ⟨2024, 3, 1⟩ 10000 10 2035 = none ∧ guthabenSpanne ⟨2036, 1, 1⟩ 10000 10 2035 = none ∧
    guthabenSpanne ⟨2030, 3, 1⟩ 10000 0 2035 = none := by decide

end AustrianLawLean.NOeBestG.Gebuehren
