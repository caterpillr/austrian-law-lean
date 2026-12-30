import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.SbgFischG.Novelle2027

/-!
# Salzburger Fischereigesetz 2002: Meldungen, Besatz, Verständigung und Ruhen (§§ 9 bis 11, 14, 27)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Fischereigesetz 2002 (Gesetzesnummer 20000203), geltende Fassung am 27. Dezember 2026:
§ 9 (`LSB40023717`), § 11 (`LSB40023718`), § 14 (`LSB40023720`), § 27 (`LSB40023730`), alle ab 24. März 2020; § 10
(`LSB40004129`, ab 1. Jänner 2003).

Zitate (Wortlaut aus dem RIS-Text):
* **§ 9 Abs 3 Satz 1:** „Der Bewirtschafter hat für jedes Kalenderjahr über den Besatz eine Besatzmeldung bis spätestens
  1. März des folgenden Jahres dem Landesfischereiverband vorzulegen.“
* **§ 10 Abs 1:** „Die Besitzer von Jahresfischerkarten haben für jedes von ihnen befischte Fischwasser über die in einem
  Kalenderjahr daraus gefangenen Fische und Krebse ein Fangverzeichnis zu führen und dem Bewirtschafter des Fischwassers
  bis spätestens 31. Jänner des folgenden Jahres zu übermitteln. Die Besitzer von Gastfischerkarten haben ihren Ausfang
  dem Bewirtschafter nach Beendigung des Fischfanges mitzuteilen.“
* **§ 10 Abs 2:** „… ein Gesamtverzeichnis über die in einem Kalenderjahr aus seinem Fischwasser gefangenen Fische und
  Krebse zu erstellen und bis spätestens 1. März des folgenden Jahres dem Landesfischereiverband vorzulegen.“
* **§ 11 Abs 2 Satz 2:** „Die Bewilligung darf nur erteilt werden, wenn es sich nicht um eine invasive gebietsfremde
  Wassertierart handelt, durch das Einsetzen keine wesentliche Beeinträchtigung der fischereiwirtschaftlichen
  Verhältnisse und auch sonst keine abträglichen Folgen zu erwarten sind und den Zielen gemäß § 1 nicht widersprochen
  wird.“
* **§ 14 Abs 1:** „… hat der Betreiber den Bewirtschafter des Fischwassers zeitgerecht, mindestens aber drei Wochen vor
  der Ausführung der beabsichtigten Maßnahme oder in Notstandsfällen unverzüglich zu verständigen.“
* **§ 27 Abs 2 Satz 1:** „In stehenden Gewässern oberhalb einer Seehöhe von 1.800 m ist eine fischereiwirtschaftliche
  Nutzung unzulässig, wenn nicht bereits bei Inkrafttreten dieses Gesetzes im Fischereibuch ein Fischereirecht
  eingetragen ist.“
* **§ 27 Abs 4:** „Der Landesfischereiverband kann von Amts wegen das Fischereirecht an Fischteichen (§ 7) mit Bescheid
  ruhend erklären, wenn 1. der Bewirtschafter entgegen § 9 Abs 3 für mindestens zwei aufeinanderfolgende Jahren keine
  Besatzmeldung erstattet;“
* **§ 27 Abs 5:** „Ist der Pächter zugleich auch der Bewirtschafter, ist eine Ruhenderklärung von Amts wegen nur
  zulässig, wenn der Fischereiberechtigte trotz Aufforderung unter gleichzeitigem Hinweis auf eine ansonsten von Amts
  wegen erfolgende Ruhenderklärung die versäumten Handlungen nicht innerhalb einer Frist von vier Wochen nachholt.“

## Fassung ab 1. Jänner 2027 (LGBl. Nr. 133/2026)

§ 14 (`LSB40032283`): Verständigung „schriftlich, nachweislich und zeitgerecht“ (`verstaendigungRechtzeitig2027`);
`verstaendigungRechtzeitig` ist die alte Regel und gibt für Ausführungen ab 2027 `none`. §§ 9 bis 11 und 27 sind nicht
geändert. Die Pflicht nach § 14 Abs 2, Wassergeflügel zu dulden, trifft ab 2027 auch den Bewirtschafter (nicht gerechnet).

## Geltungsbeginn

Die modellierten Fassungen gelten seit 24. März 2020 (`inkraft`; § 10 unverändert seit 2003). Frühere Fassungen der anderen
Bestimmungen sind nicht gelesen; Funktionen mit Datum sind einheitlich davor `none`, auch die zu § 10.

## Rechtsprechung

RIS-Abfragen am 27. Dezember 2026. Norm ‚FischereiG Slbg 2002‘ (VwGH, Rechtssätze; LVwG): kein Treffer. Norm ‚FischereiG Slbg 1969‘ (VwGH): drei
Rechtssätze zum früheren Gesetz (dingliches Recht, Fischereibuch), keiner zu den hier gerechneten Regeln. Kein Rechtssatz
ist zitiert.

## Befunde

* **Das Gesamtverzeichnis kommt nach den Einzelmeldungen (`fangverzeichnis_vor_gesamt`):** Die Karteninhaber haben bis
  31. Jänner Zeit, der Bewirtschafter bis 1. März.
* **Zwei Jahre in Folge (`ruhenVonAmtsWegen_zwei_jahre`):** Ein einzelnes versäumtes Jahr erlaubt keine
  Ruhenderklärung.
* **Ein alter Eintrag trägt auch über 1 800 m (`nutzungOberhalb_altrecht`):** Ohne Eintrag braucht es eine
  Ausnahmebewilligung der Landesregierung.

## Nicht modelliert

* § 9 Abs 1 und 2 (ordnungsgemäße Bewirtschaftung, Vorschreibungen: Wertungen), Inhalt der Besatzmeldung.
* § 11 Abs 4 im Einzelnen (Bedingungen der Freisetzung: `offen`), § 27 Abs 1 (Fischaufstiegshilfen), Abs 6 (keine Nutzung
  während des Ruhens), § 14 Abs 2 (Wassergeflügel), Abs 4 (IAS-Verordnung).
* § 27 Abs 3 (Ruhen auf Antrag) und Abs 7 (Widerruf): `ruhenWiderruf` gibt nur die drei Gründe.
-/

-- Modultabelle: Slbg FischereiG 2002 §§ 9 bis 11, 14, 27 (Meldungen, Besatz, Verständigung, Ruhen) | `besatzmeldungRechtzeitig`, `ruhenVonAmtsWegen`

namespace AustrianLawLean.SbgFischG.Bewirtschaftung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Ab diesem Tag gelten die modellierten Fassungen (§§ 9, 11, 14, 27). -/
def inkraft : Datum := ⟨2020, 3, 24⟩

/-- `none` vor dem Geltungsbeginn der gelesenen Fassung. -/
def abGeltung {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.lt stichtag inkraft then none else some x

/-! ## Meldefristen (§§ 9 Abs 3, 10) -/

/-- § 9 Abs 3: Besatzmeldung für das Kalenderjahr `jahr` bis 1. März des folgenden Jahres. -/
def besatzmeldungRechtzeitig (jahr : Nat) (eingang : Datum) : Option Wertung :=
  abGeltung eingang (rechtzeitigAvgOderArt5 ⟨jahr + 1, 3, 1⟩ eingang)

/-- § 10 Abs 1: Fangverzeichnis des Inhabers einer Jahresfischerkarte bis 31. Jänner des folgenden Jahres. -/
def fangverzeichnisRechtzeitig (jahr : Nat) (eingang : Datum) : Option Wertung :=
  abGeltung eingang (rechtzeitigAvgOderArt5 ⟨jahr + 1, 1, 31⟩ eingang)

/-- § 10 Abs 1 Satz 2: Wer mit einer Gastfischerkarte gefischt hat, teilt den Ausfang nach Beendigung des Fischfanges mit. Ist
diese Pflicht erfüllt? Eine Frist in Tagen nennt der Satz nicht. -/
def gastAusfangErfuellt (stichtag : Datum) (gastfischerkarte fischfangBeendet mitgeteilt : Bool) : Option Bool :=
  abGeltung stichtag (!(gastfischerkarte && fischfangBeendet) || mitgeteilt)

/-- Vor der Beendigung ist nichts versäumt, ohne Gastfischerkarte gilt der Satz nicht. -/
theorem gastAusfang_faelle :
    gastAusfangErfuellt ⟨2026, 6, 1⟩ true true false = some false ∧
    gastAusfangErfuellt ⟨2026, 6, 1⟩ true true true = some true ∧
    gastAusfangErfuellt ⟨2026, 6, 1⟩ true false false = some true ∧
    gastAusfangErfuellt ⟨2026, 6, 1⟩ false true false = some true ∧
    gastAusfangErfuellt ⟨2019, 6, 1⟩ true true false = none := by decide

/-- § 10 Abs 2: Gesamtverzeichnis des Bewirtschafters bis 1. März des folgenden Jahres. -/
def gesamtverzeichnisRechtzeitig (jahr : Nat) (eingang : Datum) : Option Wertung :=
  abGeltung eingang (rechtzeitigAvgOderArt5 ⟨jahr + 1, 3, 1⟩ eingang)

/-- Am 1. März 2027 (Montag) rechtzeitig, am 2. März nicht mehr. -/
theorem besatzmeldung_grenze :
    besatzmeldungRechtzeitig 2026 ⟨2027, 3, 1⟩ = some ja ∧
    besatzmeldungRechtzeitig 2026 ⟨2027, 3, 2⟩ = some nein := by decide +kernel

/-- Der 31. Jänner 2027 ist ein Sonntag: Am Montag, 1. Februar, ist noch rechtzeitig, am 2. Februar nicht. -/
theorem fangverzeichnis_sonntag :
    fangverzeichnisRechtzeitig 2026 ⟨2027, 2, 1⟩ = some ja ∧
    fangverzeichnisRechtzeitig 2026 ⟨2027, 2, 2⟩ = some nein := by decide +kernel

/-- Wer sein Einzelverzeichnis am 1. März abgibt, ist zu spät, der Bewirtschafter mit dem Gesamtverzeichnis nicht. -/
theorem fangverzeichnis_vor_gesamt :
    fangverzeichnisRechtzeitig 2026 ⟨2027, 3, 1⟩ = some nein ∧
    gesamtverzeichnisRechtzeitig 2026 ⟨2027, 3, 1⟩ = some ja := by decide +kernel

/-! ## Besatz mit landesfremden Wassertieren (§ 11) -/

/-- Die Art, die eingesetzt werden soll. -/
inductive Herkunft where
  /-- heimisch oder eingebürgert nach der Verordnung -/
  | heimisch
  /-- landesfremd -/
  | landesfremd
  deriving DecidableEq, Repr

/-- § 11 Abs 1 bis 4: Darf der Bewirtschafter die Art einsetzen? Vorausgesetzt ist, dass er selbst einsetzt (Abs 1: „durch den
Bewirtschafter“); das Einsetzen durch andere ist nicht gerechnet. Gentechnisch veränderte Wassertiere sind verboten (Abs 3);
Abs 4 nimmt Freisetzungen außerhalb geschützter Gebiete nach dem Gentechnikgesetz aus, deren Bedingungen das Modell nicht
rechnet (`offen`). Dass auch landesfremde Arten seuchenhygienisch unbedenklich sein müssen, ist eine Lesart. Heimische und eingebürgerte Arten dürfen nur
seuchenhygienisch unbedenklich eingesetzt werden. Landesfremde Arten brauchen eine Bewilligung, außer sie sind durch
Verordnung allgemein zugelassen. Die invasive Art darf nie bewilligt werden (Abs 2 Satz 2). -/
def besatzZulaessig (h : Herkunft) (unbedenklich invasiv allgemeinZugelassen bewilligt gentechnisch
    imSchutzgebiet : Bool) : Wertung :=
  if !unbedenklich then nein
  else if gentechnisch && imSchutzgebiet then nein
  else if !(match h with
     | .heimisch => true
     | .landesfremd => !invasiv && (allgemeinZugelassen || bewilligt)) then nein
  else if gentechnisch then offen
  else ja

/-- Eine invasive landesfremde Art darf trotz Bewilligung nicht eingesetzt werden. -/
theorem invasiv_nie (u z b g s : Bool) : besatzZulaessig .landesfremd u true z b g s = nein := by
  cases u <;> cases z <;> cases b <;> cases g <;> cases s <;> rfl

theorem besatz_faelle :
    besatzZulaessig .heimisch true false false false false false = ja ∧
    besatzZulaessig .heimisch false false false false false false = nein ∧
    besatzZulaessig .landesfremd true false false false false false = nein ∧
    besatzZulaessig .landesfremd true false false true false false = ja ∧
    besatzZulaessig .landesfremd true false true false false false = ja ∧
    besatzZulaessig .heimisch true false false false true true = nein ∧
    besatzZulaessig .heimisch true false false false true false = offen := by decide

/-- § 11 Abs 2 Satz 2: die Bewilligung. `nein` bei invasiver Art, sonst die Wertung, ob weder eine wesentliche Beeinträchtigung
der fischereiwirtschaftlichen Verhältnisse noch sonst abträgliche Folgen zu erwarten sind und den Zielen des § 1 nicht
widersprochen wird. -/
def bewilligungMoeglich (invasiv : Bool) (ohneNachteil : Wertung) : Wertung :=
  if invasiv then nein else ohneNachteil

theorem bewilligung_invasiv (w : Wertung) : bewilligungMoeglich true w = nein ∧ bewilligungMoeglich false w = w := ⟨rfl, rfl⟩

/-! ## Zurückgerechnete Fristen -/

/-- ‚Mindestens `tage` Tage vor‘ einem `ereignis`: rechnerisch spätestens am `tage`-ten Tag davor. Ob ein solcher Termin an
einem freien Tag auf den vorangehenden Werktag rückt, sagt der Text nicht (Lesart): bis zum Werktag davor `ja`, nach dem
rechnerischen Tag `nein`, dazwischen `offen`. Für Ereignisse bis 2000 `offen` (keine Tageszählung). -/
def rueckwaertsRechtzeitig (ereignis : Datum) (tage : Nat) (tag : Datum) : Wertung :=
  if ereignis.jahr ≤ 2000 then offen
  else
    let spaetester := ereignis.toTag - tage
    if Datum.lt (Datum.ofTag spaetester) tag then nein
    else if Datum.le tag (Datum.ofTag (Fristende.vorangehenderWerktag (Fristende.argKalender .offen) spaetester)) then ja
    else offen

/-! ## Verständigung bei Trockenlegung, Räumung, Spülung (§ 14 Abs 1 und 3) -/

/-- § 14 Abs 1: Hat der Betreiber rechtzeitig verständigt? Außer im Notstandsfall „zeitgerecht“ (Wertung), mindestens aber drei Wochen
(21 Tage) vor der Ausführung; im Notstandsfall „unverzüglich“ (Wertung). Fassung bis 31. Dezember 2026; für Ausführungen ab
2027 `none` (siehe `verstaendigungRechtzeitig2027`). -/
def verstaendigungRechtzeitig (verstaendigt ausfuehrung : Datum) (notstand : Bool) (unverzueglich zeitgerecht : Wertung) :
    Option Wertung :=
  if Datum.lt ausfuehrung novelle2027 then
    abGeltung ausfuehrung
      (if notstand then unverzueglich
       else Wertung.und (rueckwaertsRechtzeitig ausfuehrung 21 verstaendigt) zeitgerecht)
  else none

/-- 20 Tage davor genügt nie; bei 21 Tagen entscheidet noch „zeitgerecht“. -/
theorem sbg_fisch_verstaendigung_grenze :
    verstaendigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false offen ja = some ja ∧
    verstaendigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 23⟩ false offen offen = some offen ∧
    verstaendigungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 23⟩ false offen ja = some nein := by decide +kernel

/-- Im Notstandsfall zählt die Frist nicht. -/
theorem verstaendigung_notstand (v a : Datum) (w z : Wertung) (h : Datum.lt a inkraft = false)
    (hn : Datum.lt a novelle2027 = true) : verstaendigungRechtzeitig v a true w z = some w := by
  simp [verstaendigungRechtzeitig, abGeltung, h, hn]

example : verstaendigungRechtzeitig ⟨2026, 3, 20⟩ ⟨2026, 3, 21⟩ true ja offen = some ja := by decide

/-- § 14 Abs 1 in der Fassung LGBl. Nr. 133/2026 (`LSB40032283`), Ausführung ab 2027: Der Betreiber verständigt „schriftlich,
nachweislich und zeitgerecht“. Das Modell verlangt Schriftform und Nachweis auch im Notstandsfall (Lesart; die
Strafbestimmung § 51 Abs 1 Z 8 nennt beides ohne Ausnahme). Wurde schon 2026 ohne diese Form verständigt, ist `offen`, ob das
für eine Ausführung ab 2027 genügt (keine Übergangsbestimmung). -/
def verstaendigungRechtzeitig2027 (verstaendigt ausfuehrung : Datum) (notstand : Bool) (unverzueglich zeitgerecht : Wertung)
    (schriftlich nachweislich : Bool) : Option Wertung :=
  if Datum.lt ausfuehrung novelle2027 then none
  else
    let zeit := if notstand then unverzueglich
      else Wertung.und (rueckwaertsRechtzeitig ausfuehrung 21 verstaendigt) zeitgerecht
    some (if schriftlich && nachweislich then zeit
      else if Datum.lt verstaendigt novelle2027 then Wertung.und zeit offen
      else nein)

theorem verstaendigung2027_form :
    verstaendigungRechtzeitig2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ false offen ja true true = some ja ∧
    verstaendigungRechtzeitig2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ false offen ja false true = some nein ∧
    verstaendigungRechtzeitig2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ false offen ja true false = some nein ∧
    verstaendigungRechtzeitig2027 ⟨2027, 3, 2⟩ ⟨2027, 3, 22⟩ false offen ja true true = some nein ∧
    verstaendigungRechtzeitig2027 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ true ja offen false false = some nein ∧
    verstaendigungRechtzeitig2027 ⟨2026, 12, 1⟩ ⟨2027, 3, 1⟩ false offen ja false false = some offen ∧
    verstaendigungRechtzeitig2027 ⟨2026, 12, 1⟩ ⟨2026, 12, 31⟩ false offen ja true true = none := by decide +kernel

/-- § 14 Abs 3: Information des Verbandes und des Bewirtschafters mindestens eine Woche vor der Fischbestandsuntersuchung. -/
def informationRechtzeitig (information massnahme : Datum) : Option Wertung :=
  abGeltung massnahme (rueckwaertsRechtzeitig massnahme 7 information)

theorem information_grenze :
    informationRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some ja ∧
    informationRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 9⟩ = some nein := by decide +kernel

/-! ## Stehende Gewässer über 1 800 m (§ 27 Abs 2) -/

/-- § 27 Abs 2: Ist eine fischereiwirtschaftliche Nutzung des stehenden Gewässers zulässig? Bis einschließlich 1 800 m gilt
die Schranke nicht („oberhalb“). -/
def nutzungOberhalbZulaessig (stehend : Bool) (seehoeheMeter : Nat) (eintragBeiInkrafttreten bewilligung : Bool) : Bool :=
  !stehend || decide (seehoeheMeter ≤ 1800) || eintragBeiInkrafttreten || bewilligung

/-- Genau 1 800 m ist noch erfasst, 1 801 m braucht Eintrag oder Bewilligung. -/
theorem seehoehe_grenze :
    nutzungOberhalbZulaessig true 1800 false false = true ∧ nutzungOberhalbZulaessig true 1801 false false = false ∧
    nutzungOberhalbZulaessig false 1801 false false = true := by decide

theorem nutzungOberhalb_altrecht (s : Bool) (h : Nat) (b : Bool) : nutzungOberhalbZulaessig s h true b = true := by
  simp [nutzungOberhalbZulaessig]

example : nutzungOberhalbZulaessig true 2100 false true = true := by decide

/-! ## Ruhen des Fischereirechts an Fischteichen (§ 27 Abs 4 bis 7) -/

/-- Die Gründe des § 27 Abs 4. -/
inductive RuhensGrund where
  | keineBesatzmeldung
  | keinFangverzeichnis
  /-- Umlage trotz Fälligkeit nicht entrichtet und Einbringung erfolglos. -/
  | umlageOffen
  deriving DecidableEq, Repr

/-- Zwei aufeinanderfolgende Jahre in der Liste der versäumten Jahre. -/
def zweiInFolge (jahre : List Nat) : Bool := jahre.any (fun j => jahre.contains (j + 1))

/-- § 27 Abs 4 und 5: Darf der Verband von Amts wegen ruhend erklären? Nur bei Fischteichen (§ 7, `fischteich`). `jahre`
sind die versäumten Jahre. Bei der Umlage zählt außerdem, dass die Einbringung erfolglos blieb. Ist der Pächter zugleich
Bewirtschafter, braucht es die Aufforderung an den Fischereiberechtigten mit Hinweis auf die sonst folgende
Ruhenderklärung (`mitHinweisAufgefordert`), den Ablauf der vier Wochen (`nachholfristAbgelaufen`) und dass in dieser
Frist nicht nachgeholt wurde (`nachgeholt`). -/
def ruhenVonAmtsWegen (fischteich : Bool) (g : RuhensGrund) (jahre : List Nat) (einbringungErfolglos paechterIstBewirtschafter
    mitHinweisAufgefordert nachholfristAbgelaufen nachgeholt : Bool) : Bool :=
  fischteich && zweiInFolge jahre && (decide (g ≠ .umlageOffen) || einbringungErfolglos) &&
    (!paechterIstBewirtschafter || (mitHinweisAufgefordert && nachholfristAbgelaufen && !nachgeholt))

/-- Ein einzelnes Jahr oder zwei Jahre mit Lücke reichen nicht. -/
theorem ruhenVonAmtsWegen_zwei_jahre :
    ruhenVonAmtsWegen true .keineBesatzmeldung [2025] false false false false false = false ∧
    ruhenVonAmtsWegen true .keineBesatzmeldung [2023, 2025] false false false false false = false ∧
    ruhenVonAmtsWegen true .keineBesatzmeldung [2024, 2025] false false false false false = true := by decide

/-- Die Umlage braucht zusätzlich die erfolglose Einbringung; beim Pächter als Bewirtschafter braucht es Hinweis, Fristablauf
und das Ausbleiben der Nachholung. -/
theorem ruhen_zusaetze :
    ruhenVonAmtsWegen true .umlageOffen [2024, 2025] false false false false false = false ∧
    ruhenVonAmtsWegen true .umlageOffen [2024, 2025] true false false false false = true ∧
    ruhenVonAmtsWegen true .keinFangverzeichnis [2024, 2025] false true true false false = false ∧
    ruhenVonAmtsWegen true .keinFangverzeichnis [2024, 2025] false true true true false = true ∧
    ruhenVonAmtsWegen true .keinFangverzeichnis [2024, 2025] false true false true false = false ∧
    ruhenVonAmtsWegen true .keinFangverzeichnis [2024, 2025] false true true true true = false ∧
    ruhenVonAmtsWegen false .keineBesatzmeldung [2024, 2025] false false false false false = false := by decide

/-- § 27 Abs 5: Die vier Wochen der Nachholfrist ab Aufforderung sind am Tag `tag` abgelaufen. -/
def nachholfristAbgelaufen (aufforderung tag : Datum) : Option Wertung :=
  abGeltung aufforderung (Wertung.nicht (rechtzeitigAvgOderArt5 (aufforderung.plusTage 28) tag))

theorem nachholfrist_grenze :
    nachholfristAbgelaufen ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some nein ∧
    nachholfristAbgelaufen ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some ja := by decide +kernel

/-- § 27 Abs 7: Die Ruhenderklärung ist zu widerrufen. -/
def ruhenWiderruf (antrag nutzungWaehrendRuhen grundWeggefallen : Bool) : Bool :=
  antrag || nutzungWaehrendRuhen || grundWeggefallen

theorem sbg_fisch_widerruf_gdw (a n g : Bool) : ruhenWiderruf a n g = true ↔ a = true ∨ n = true ∨ g = true := by
  cases a <;> cases n <;> cases g <;> decide

end AustrianLawLean.SbgFischG.Bewirtschaftung
