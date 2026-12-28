import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.KtnFischG.Eignung

/-!
# Kärntner Fischereigesetz (K-FG): Besatz, Fangverbote, Überflutung, Revierbeitrag und Strafrahmen (§§ 21 bis 23, 35, 45, 46, 52, 63)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, K-FG (Gesetzesnummer 20000023), geltende Fassung am 27. Dezember 2026: § 21
(`LKT40001748`), § 22 (`LKT40001749`), § 23 (`LKT40019759`, ab 1. Juli 2024), § 35 (`LKT40001762`), § 45
(`LKT40001772`), § 46 (`LKT40001773`), § 52 (`LKT40009250`), § 63 (`LKT40016982`, ab 23. September 2022). Kärntner
Reviermindestbeitragsverordnung 2026 (K-RMBV 2026, LGBl Nr 79/2025, Gesetzesnummer 20001008), § 1 (`LKT40020752`), in
Kraft seit 1. Jänner 2026.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 21 Abs 2 Satz 1:** „In Aufzuchtgewässern darf der Fischfang nicht ausgeübt werden.“
* **§ 22 Abs 2:** „In die Flussstaue der Drau von der Mauthbrücke (Draukilometer 69,5) flussabwärts bis zur Staatsgrenze
  sowie in künstlichen Speicherseen, die eine Fläche von 10 ha überschreiten, dürfen vom Fischereiaus­übungsberechtigten
  mit Zustimmung des Fischereiberechtigten auch fangfähige Fische besetzt werden.“
* **§ 22 Abs 3 letzter Satz:** „Der Fischbesatz nach lit. a darf nur für einen Zeitraum von höchstens fünf Jahren, der
  Fischbesatz nach lit. b nur für einen Zeitraum von höchstens drei Jahren genehmigt werden.“
* **§ 23 Abs 2 Satz 1 und 2:** „In einem Fischgewässer dürfen nur solche Arten von Wassertieren ausgesetzt werden, die
  gemäß der Verordnung nach Abs. 1 als standortgerecht gelten und im jeweiligen Fischgewässer heimisch sind. Das Aussetzen
  anderer Arten von Wassertieren bedarf der Bewilligung der Landesregierung.“
* **§ 35 Abs 4 lit a bis c:** „a) Explosivstoffe, Betäubungsmittel und Gifte; b) Schußwaffen; c) Fischstecher, Harpunen
  oder Schlingen;“ Abs 5 lit e und f: „e) Verwendung künstlicher Lichtquellen oder chemischer Leuchtstoffe zum Anlocken
  von Wassertieren; f) Verwendung lebender Wirbeltiere als Köder.“
* **§ 35 Abs 12:** „Die Bewilligungen sind auf höchstens drei Jahre zu befristen.“
* **§ 45 Abs 2 Satz 1:** „… sofern der Fischereiausübungsberechtigte seine Berechtigung nach Abs 1 nicht ohne unnötigen
  Aufschub, längstens innerhalb einer Woche, ausübt.“
* **§ 46 Abs 1 Satz 1:** „… hat der Betreiber der Anlage den Fischereiausübungsberechtigten und den Fischereirevierverband
  von der beabsichtigten Maßnahme so rechtzeitig zu verständigen, daß der von einer solchen Maßnahme bedrohte Fischbestand
  geborgen werden kann.“ Satz 2: „Der erste Satz gilt auch bei ungeplanten, störfallbedingten Änderungen des Wasserstandes,
  sobald und soweit der Betreiber der Anlage Kenntnis davon hat.“
* **§ 52 Abs 4 Satz 2:** „Der Hundertsatz darf drei vH nicht übersteigen.“
* **§ 52 Abs 5 Satz 2:** „Soweit die Höhe des Revierbeitrages den Betrag von Euro 15 unterschreitet, ist ein
  Mindestbetrag von Euro 15 vorzuschreiben.“
* **§ 52 Abs 7:** „Die Entrichtung des Revierbeitrages hat bis 30. April jeden Jahres, im Fall der Neufestsetzung des
  Revierbeitrages binnen vier Wochen nach Rechtskraft der Festsetzung des Revierbeitrages zu erfolgen.“
* **§ 63 Abs 3:** „a) in den Fällen des Abs. 1 mit Geldstrafe bis zu 4000 Euro, b) in den Fällen des Abs. 2 mit
  Geldstrafe bis zu 2000 Euro“.
* **K-RMBV 2026 § 1:** „Die Höhe des Mindestbeitrages für Fischereireviere beträgt jährlich € 22,--.“

## Geltungsbeginn

Funktionen mit Datum gelten einheitlich ab 1. Juli 2024 (`inkraft`, die jüngste der gelesenen Fassungen), der Mindestbeitrag
ab 1. Jänner 2026, der Strafrahmen wie in `KtnFischG.Eignung` ab 23. September 2022. Davor `none`. Der Mindestbeitrag nach der
Reviermindestbeitragsverordnung 2023 ist nicht gelesen.

## Rechtsprechung

RIS-Abfragen am 27. Dezember 2026. Norm ‚FischereiG Krnt 2000‘ (VwGH, Rechtssätze; LVwG): VwGH vier Rechtssätze (zwei zu § 16, siehe
`KtnFischG.Pacht`, zwei zu § 46), LVwG vier Entscheidungen (zu § 52: KLVwG-295/7/2014, KLVwG-776/4/2014,
KLVwG-297/2/2014; keine ändert eine Rechnung dieses Moduls; zu § 39: nicht modelliert).

* VwGH 16. 4. 2024, Ra 2023/03/0014, ECLI:AT:VWGH:2024:RA2023030014.L01: Zwischen unterlassener und verspäteter Verständigung bestehe »kein wesentlicher Unterschied«.
* VwGH 16. 4. 2024, Ra 2023/03/0014, ECLI:AT:VWGH:2024:RA2023030014.L02: Es handle sich um ein Ungehorsamsdelikt, »weil zu seinem Tatbestand der Eintritt eines Schadens oder einer Gefahr nicht gehört«
  (`uebertretung46`, das keinen Schaden als Eingabe hat).

## Befunde

* **Der Gesetzestext nennt 15 Euro, die Verordnung nach § 52 Abs 6 jetzt 22 (`mindestbeitrag_2026`):** Das Modell rechnet
  damit eine 2026 neu ergehende Festsetzung. Die erste Festsetzung gilt nach § 52 Abs 5 auch für die folgenden Jahre; ob die
  Verordnung ältere Bescheide ändert, sagt der Text nicht (nicht gerechnet).
* **Genau 10 ha reichen nicht (`fangfaehigeFische_flaeche`):** Der Speichersee muss 10 ha überschreiten.

## Nicht modelliert

* § 2 Abs 2 (ausgenommene künstliche Wasseransammlungen für Zucht oder in eingefriedeten Gärten und Anlagen): Alle
  Funktionen setzen ein Gewässer im Geltungsbereich voraus.
* § 20 (ordnungsgemäße Bewirtschaftung, Wertungen), § 22 Abs 1, 4 bis 7 (Pflichtbesatz, Genetik, Mitteilung, Aufhebung).
* § 23 Abs 2 Satz 3 und 4 (Voraussetzungen und Befristung der Bewilligung als Wertung der Behörde), Abs 3 (IAS-Verordnung).
* § 35 Abs 4 lit d mit Abs 11 bis 13 nur als Bewilligung; Abs 6 bis 10 (Verordnungen).
* § 52 Abs 2, 3, 5 (Bemessungsgrundlage, Angaben, Bescheid), Abs 8 (Vollstreckung).
* § 63 Abs 4 bis 6 (Ersatzfreiheitsstrafe, Entzug der Karte, Versuch); die Tatbestände sind in `KtnFischG.Eignung` teils geführt.
-/

-- Modultabelle: K-FG §§ 21 bis 23, 35, 45, 46, 52, 63 und K-RMBV 2026 (Besatz, Fangverbote, Revierbeitrag, Strafrahmen) | `mindestbeitrag_2026`, `uebertretung46_verspaetet`

namespace AustrianLawLean.KtnFischG.Bewirtschaftung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Die jüngste der gelesenen Fassungen (§ 23). -/
def inkraft : Datum := ⟨2024, 7, 1⟩

/-- `none` vor dem Geltungsbeginn. -/
def abGeltung {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.lt stichtag inkraft then none else some x

/-! ## Aufzuchtgewässer und Besatz (§§ 21 bis 23) -/

/-- § 21 Abs 2: Ist eine Tätigkeit in einem Aufzuchtgewässer zulässig? Der Fischfang nie; sonstige fischereiwirtschaftliche
Tätigkeiten nur, wenn keine Gefährdung oder erhebliche Beunruhigung der Brut zu erwarten ist. -/
def inAufzuchtgewaesserZulaessig (fischfang : Bool) (keineGefaehrdung : Wertung) : Wertung :=
  if fischfang then nein else keineGefaehrdung

theorem aufzuchtgewaesser_fischfang (w : Wertung) : inAufzuchtgewaesserZulaessig true w = nein := rfl

example : inAufzuchtgewaesserZulaessig false ja = ja := by decide

/-- § 22 Abs 2: Dürfen auch fangfähige Fische besetzt werden? `drauUnterKm695` heißt Flussstau der Drau unterhalb der
Mauthbrücke; `speicherseeAr` die Fläche eines künstlichen Speichersees in Ar (0, wenn keiner). Nur der
Fischereiausübungsberechtigte darf besetzen, und die Zustimmung des Fischereiberechtigten ist in beiden Fällen nötig. `true`
heißt nur: ohne Genehmigung nach Abs 3. Art, Herkunft und genetische Entsprechung der Fische (Abs 4), die Mitteilung
(Abs 5) und Beschränkungen durch Bescheid (Abs 7) gelten daneben und sind nicht gerechnet. -/
def fangfaehigeFischeOhneGenehmigung (durchAusuebungsberechtigten drauUnterKm695 : Bool) (speicherseeAr : Nat)
    (zustimmung : Bool) : Bool :=
  durchAusuebungsberechtigten && zustimmung && (drauUnterKm695 || decide (1000 < speicherseeAr))

/-- „überschreiten“: 10 ha (1000 Ar) genügen nicht, ein Ar mehr genügt. -/
theorem fangfaehigeFische_flaeche :
    fangfaehigeFischeOhneGenehmigung true false 1000 true = false ∧
    fangfaehigeFischeOhneGenehmigung true false 1001 true = true ∧
    fangfaehigeFischeOhneGenehmigung true true 0 true = true ∧
    fangfaehigeFischeOhneGenehmigung true true 0 false = false ∧
    fangfaehigeFischeOhneGenehmigung false true 0 true = false := by decide

/-- § 22 Abs 3: Der Grund der Genehmigung in anderen Revieren. -/
inductive Besatzgrund where
  /-- lit a: künstlich erheblich verändertes Gewässer. -/
  | veraendert
  /-- lit b: nach Katastrophenereignissen. -/
  | katastrophe
  deriving DecidableEq, Repr

/-- § 22 Abs 3 letzter Satz: die längste Dauer der Genehmigung in Jahren. -/
def hoechstdauerJahre : Besatzgrund → Nat
  | .veraendert => 5
  | .katastrophe => 3

/-- Ist eine Genehmigung vom `beginn` bis zum `letzterTag` zulässig? Ein Ende vor dem Beginn ist keine Dauer: `none`. -/
def besatzdauerZulaessig (g : Besatzgrund) (beginn letzterTag : Datum) : Option Bool :=
  if Datum.lt letzterTag beginn then none
  else abGeltung beginn (Datum.le letzterTag (beginn.plusJahre (hoechstdauerJahre g)).vortag)

theorem besatzdauer_grenzen :
    besatzdauerZulaessig .veraendert ⟨2026, 1, 1⟩ ⟨2030, 12, 31⟩ = some true ∧
    besatzdauerZulaessig .veraendert ⟨2026, 1, 1⟩ ⟨2031, 1, 1⟩ = some false ∧
    besatzdauerZulaessig .katastrophe ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ = some true ∧
    besatzdauerZulaessig .katastrophe ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ = some false ∧
    besatzdauerZulaessig .katastrophe ⟨2024, 6, 30⟩ ⟨2027, 6, 29⟩ = none ∧
    besatzdauerZulaessig .veraendert ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = none ∧
    besatzdauerZulaessig .veraendert ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some true := by decide +kernel

/-- § 23 Abs 2: Dürfen Wassertiere ausgesetzt werden? Standortgerecht und im Gewässer heimisch ohne Bewilligung, andere nur
mit Bewilligung. -/
def aussetzenZulaessig (standortgerecht heimisch bewilligt : Bool) (tag : Datum) : Option Bool :=
  abGeltung tag ((standortgerecht && heimisch) || bewilligt)

/-- Beide Merkmale sind nötig. -/
theorem aussetzen_faelle :
    aussetzenZulaessig true true false ⟨2026, 5, 1⟩ = some true ∧
    aussetzenZulaessig true false false ⟨2026, 5, 1⟩ = some false ∧
    aussetzenZulaessig false true false ⟨2026, 5, 1⟩ = some false ∧
    aussetzenZulaessig false false true ⟨2026, 5, 1⟩ = some true := by decide

/-! ## Nicht weidgerecht (§ 35 Abs 4 und 5) -/

/-- Was § 35 Abs 4 und 5 aufzählen. -/
inductive Mittel where
  | explosivGiftBetaeubung
  | schusswaffe
  | fischstecherHarpuneSchlinge
  | elektrofanggeraet
  | stechen
  | anreissen
  | prellen
  | keulen
  | lichtquelleZumAnlocken
  | lebendesWirbeltierAlsKoeder
  deriving DecidableEq, Repr

/-- § 35 Abs 4 und 5: Gilt die Ausübung so nicht als weidgerecht? Nur das Elektrofanggerät hat eine Bewilligung (Abs 11). -/
def nichtWeidgerecht : Mittel → (elektroBewilligt : Bool) → Bool
  | .elektrofanggeraet, b => !b
  | _, _ => true

theorem nur_elektro_bewilligbar (m : Mittel) (h : m ≠ .elektrofanggeraet) : nichtWeidgerecht m true = true := by
  cases m <;> first | rfl | exact absurd rfl h

example : nichtWeidgerecht .elektrofanggeraet true = false ∧ nichtWeidgerecht .elektrofanggeraet false = true := by decide

/-- § 35 Abs 12 Satz 2: Befristung der Bewilligung für fischereiwirtschaftliche Zwecke auf höchstens drei Jahre. -/
def elektroBefristungZulaessig (beginn letzterTag : Datum) : Option Bool :=
  abGeltung beginn (Datum.le beginn letzterTag && Datum.le letzterTag (beginn.plusJahre 3).vortag)

theorem elektroBefristung_grenze :
    elektroBefristungZulaessig ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ = some true ∧
    elektroBefristungZulaessig ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ = some false ∧
    elektroBefristungZulaessig ⟨2024, 6, 30⟩ ⟨2027, 1, 1⟩ = none := by decide +kernel

/-! ## Überflutung (§ 45 Abs 2) -/

/-- Das Ergebnis, wenn die Woche am Tag `start` beginnt. -/
def fangenAbWochenbeginn (start abgelaufen : Datum) (ausgeuebt : Option Datum) (heute : Datum)
    (unnoetigerAufschub : Wertung) : Wertung :=
  if Datum.lt heute abgelaufen then nein
  else
    let ohne := if Datum.lt (start.plusTage 7) heute then ja else unnoetigerAufschub
    match ausgeuebt with
    | some a =>
      if Datum.lt heute a then ohne
      else if Datum.le a (start.plusTage 7) then unnoetigerAufschub else ja
    | none => ohne

/-- § 45 Abs 2: Dürfen die Grundeigentümer am Tag `heute` die zurückgebliebenen Wassertiere fangen? Erst nach dem Ablaufen
des Wassers (`abgelaufen`) und nur, wenn der Fischereiausübungsberechtigte seine Berechtigung nicht „ohne unnötigen
Aufschub, längstens innerhalb einer Woche“ ausübt. `ausgeuebt` ist der Tag der Ausübung (`none`: noch nicht); eine nach
`heute` liegende Ausübung zählt noch nicht. `unnoetigerAufschub` ist die Wertung für die Zeit innerhalb der Woche. Wann die
Woche beginnt, sagt der Text nicht: mit der Überflutung (`ueberflutet`, ab da besteht das Recht nach Abs 1) oder mit dem
Ablaufen. Gehen die beiden Lesarten auseinander, ist das Ergebnis `offen`. Das Ende der Woche wird nicht auf den nächsten
Werktag verschoben (Lesart: materielle Frist). -/
def grundeigentuemerDuerfenFangen (ueberflutet abgelaufen : Datum) (ausgeuebt : Option Datum) (heute : Datum)
    (unnoetigerAufschub : Wertung) : Option Wertung :=
  abGeltung abgelaufen
    (let a := fangenAbWochenbeginn abgelaufen abgelaufen ausgeuebt heute unnoetigerAufschub
     let b := fangenAbWochenbeginn ueberflutet abgelaufen ausgeuebt heute unnoetigerAufschub
     if a = b then a else offen)

theorem ueberflutung_grenze :
    grundeigentuemerDuerfenFangen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 6, 8⟩) ⟨2026, 6, 20⟩ nein = some nein ∧
    grundeigentuemerDuerfenFangen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 6, 9⟩) ⟨2026, 6, 20⟩ nein = some ja ∧
    grundeigentuemerDuerfenFangen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 6, 10⟩) ⟨2026, 6, 2⟩ nein = some nein ∧
    grundeigentuemerDuerfenFangen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ none ⟨2026, 6, 8⟩ nein = some nein ∧
    grundeigentuemerDuerfenFangen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ none ⟨2026, 6, 9⟩ nein = some ja ∧
    grundeigentuemerDuerfenFangen ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ none ⟨2026, 5, 31⟩ ja = some nein := by decide +kernel

/-- Vier Tage Überflutung: Zwischen dem Ende der beiden Wochen ist es `offen`, danach `ja`. -/
theorem ueberflutung_wochenbeginn :
    grundeigentuemerDuerfenFangen ⟨2026, 5, 28⟩ ⟨2026, 6, 1⟩ none ⟨2026, 6, 6⟩ nein = some offen ∧
    grundeigentuemerDuerfenFangen ⟨2026, 5, 28⟩ ⟨2026, 6, 1⟩ none ⟨2026, 6, 9⟩ nein = some ja := by decide +kernel

/-! ## Änderung des Wasserstandes (§ 46 Abs 1, § 63 Abs 2 lit h) -/

/-- § 46 Abs 1 mit § 63 Abs 2 lit h: Liegt eine Übertretung des Betreibers vor? `verstaendigt` heißt: sowohl der
Fischereiausübungsberechtigte als auch der Fischereirevierverband. Geplante Maßnahme: so rechtzeitig, dass der Bestand
geborgen werden kann (`rechtzeitig`, Satz 1). Störfall (`stoerfall`, Satz 2): Die Pflicht gilt „sobald und soweit“ der
Betreiber Kenntnis hat; ohne Kenntnis keine Übertretung, sonst zählt, ob er ab Kenntnis ohne Verzug verständigt hat
(`sofortAbKenntnis`, Lesart), auch wenn dann nichts mehr zu bergen ist. Ein Schaden ist keine Eingabe (VwGH Ra 2023/03/0014:
Ungehorsamsdelikt). Verschulden wird nicht gerechnet; vorausgesetzt ist eine Trockenlegung oder sonstige erhebliche Änderung
des Wasserstandes durch technische Maßnahmen. -/
def uebertretung46 (stoerfall kenntnisFehlt verstaendigt : Bool) (rechtzeitig sofortAbKenntnis : Wertung) : Wertung :=
  if stoerfall && kenntnisFehlt then nein
  else if !verstaendigt then ja
  else Wertung.nicht (if stoerfall then sofortAbKenntnis else rechtzeitig)

/-- Rechtsprechungssatz (ECLI:AT:VWGH:2024:RA2023030014.L01): Verspätet verständigt steht dem Unterlassen gleich. -/
theorem uebertretung46_verspaetet (k : Bool) (w s : Wertung) :
    uebertretung46 false k true nein s = uebertretung46 false k false w s := by cases k <;> rfl

theorem uebertretung46_faelle :
    uebertretung46 false false true ja nein = nein ∧ uebertretung46 false false false ja ja = ja ∧
    uebertretung46 false false true offen ja = offen ∧ uebertretung46 true true false nein nein = nein ∧
    uebertretung46 true false true nein ja = nein ∧ uebertretung46 true false true ja nein = ja := by decide

/-! ## Revierbeitrag (§ 52) -/

/-- § 52 Abs 4 Satz 2: Der Hundertsatz (in Zehntelprozent) darf 3 vH nicht übersteigen. -/
def hundertsatzZulaessig (zehntelProzent : Nat) : Bool := decide (zehntelProzent ≤ 30)

theorem hundertsatz_grenze : hundertsatzZulaessig 30 = true ∧ hundertsatzZulaessig 31 = false := by decide

/-- Der Mindestbeitrag in Cent nach der K-RMBV 2026 (seit 1. Jänner 2026); davor `none` (frühere Verordnungen nicht
gelesen). -/
def mindestbeitragCent (jahr : Nat) : Option Nat := if Datum.le ⟨2026, 1, 1⟩ ⟨jahr, 1, 1⟩ then some 2200 else none

/-- § 52 Abs 5: Der bei einer im Jahr `jahr` neu ergehenden Festsetzung vorzuschreibende Revierbeitrag in Cent: der
berechnete, mindestens der Mindestbeitrag. -/
def revierbeitragCent (jahr berechnetCent : Nat) : Option Nat :=
  (mindestbeitragCent jahr).map (fun m => max berechnetCent m)

/-- Bei einer 2026 neuen Festsetzung kommen auch für 15 Euro 22 Euro heraus, und ab 22 Euro der berechnete Betrag. -/
theorem mindestbeitrag_2026 :
    revierbeitragCent 2026 1500 = some 2200 ∧ revierbeitragCent 2026 2199 = some 2200 ∧
    revierbeitragCent 2026 2201 = some 2201 ∧ revierbeitragCent 2025 1500 = none := by decide

/-- Der vorgeschriebene Betrag ist nie kleiner als der berechnete. -/
theorem revierbeitrag_nie_kleiner (jahr b r : Nat) (h : revierbeitragCent jahr b = some r) : b ≤ r := by
  unfold revierbeitragCent at h
  cases hm : mindestbeitragCent jahr with
  | none => rw [hm] at h; cases h
  | some m =>
    simp [hm] at h
    omega

example : revierbeitragCent 2027 5000 = some 5000 := by decide

/-- § 52 Abs 7 erster Fall: Entrichtung bis 30. April jedes Jahres. -/
def beitragRechtzeitig (jahr : Nat) (eingang : Datum) : Option Wertung :=
  abGeltung eingang (rechtzeitigAvgOderArt5 ⟨jahr, 4, 30⟩ eingang)

/-- § 52 Abs 7 zweiter Fall: nach Neufestsetzung binnen vier Wochen nach Rechtskraft. -/
def neufestsetzungRechtzeitig (rechtskraft eingang : Datum) : Option Wertung :=
  abGeltung rechtskraft (rechtzeitigAvgOderArt5 (rechtskraft.plusTage 28) eingang)

theorem ktn_fischerei_beitrag_grenze :
    beitragRechtzeitig 2026 ⟨2026, 4, 30⟩ = some ja ∧ beitragRechtzeitig 2026 ⟨2026, 5, 1⟩ = some nein ∧
    neufestsetzungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some ja ∧
    neufestsetzungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some nein := by decide +kernel

/-! ## Strafrahmen (§ 63 Abs 3) -/

/-- Der Absatz, unter den die Übertretung fällt. -/
inductive Strafabsatz where
  | abs1
  | abs2
  deriving DecidableEq, Repr

/-- § 63 Abs 3: Höchststrafe in Cent am Tattag, gerechnet in `KtnFischG.Eignung` an je einer Übertretung des Absatzes
(die Beträge sind je Absatz gleich); `none` vor dem 23. September 2022. -/
def hoechststrafeAbsatzCent (a : Strafabsatz) (tat : Datum) : Option Nat :=
  AustrianLawLean.KtnFischG.hoechststrafeCent
    (match a with
     | .abs1 => .ohneKarte
     | .abs2 => .nichtMitfuehren) tat

/-- Ist eine Geldstrafe in dieser Höhe zulässig? -/
def geldstrafeImRahmen (a : Strafabsatz) (euro : Nat) (tat : Datum) : Option Bool :=
  (hoechststrafeAbsatzCent a tat).map (fun m => decide (euro * 100 ≤ m))

theorem ktn_fischerei_strafrahmen_grenzen :
    geldstrafeImRahmen .abs1 4000 ⟨2026, 1, 1⟩ = some true ∧ geldstrafeImRahmen .abs1 4001 ⟨2026, 1, 1⟩ = some false ∧
    geldstrafeImRahmen .abs2 2000 ⟨2026, 1, 1⟩ = some true ∧ geldstrafeImRahmen .abs2 2001 ⟨2026, 1, 1⟩ = some false ∧
    geldstrafeImRahmen .abs1 4000 ⟨2023, 6, 1⟩ = some true ∧ geldstrafeImRahmen .abs1 4000 ⟨2022, 9, 22⟩ = none := by
  decide

end AustrianLawLean.KtnFischG.Bewirtschaftung
