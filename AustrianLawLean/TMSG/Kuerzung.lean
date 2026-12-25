import AustrianLawLean.TMSG.Bemessung

/-!
# Tiroler Mindestsicherung: Arbeitskraft, Integrationsmaßnahmen, Kürzung und Ruhen (§§ 16, 16a, 19, 19a MSG Tir)

Fassung: RIS, Stand 24. Dezember 2026, CC BY 4.0. Mindestsicherungsgesetz, Tiroler (Gesetzesnummer 20000455).
Dokumentnummern: § 16 `LTI40039849` (seit 1. Juli 2017), § 16a `LTI40054550`, § 19 `LTI40054552`, § 19a `LTI40054553`
(seit 1. Juli 2026).

Zitate (wörtlich, Auszüge):
* **§ 19 Abs 1:** „Die erste Kürzung hat 30 v.H., die zweite Kürzung 50 v.H. und die dritte Kürzung 75 v.H. der Leistung zu
  betragen; jede weitere notwendige Kürzung führt zu einer Einstellung der Leistungen, mit Ausnahme jener nach § 7.“
* **§ 19a Abs 1 Satz 1:** „Der Anspruch auf Grundleistungen ruht, wenn sich der Mindestsicherungsbezieher innerhalb eines
  Jahres mehr als zwei Wochen hindurch im Ausland aufhält.“
* **§ 19a Abs 2 Satz 1:** „Das Ruhen tritt mit dem ersten dem Zeitraum von zwei Wochen nach Abs. 1 erster Satz folgenden Tag
  ein und endet mit dem auf die Rückkehr nach Österreich folgenden Tag.“
* **§ 19a Abs 4:** „Übersteigt die Dauer des Ruhens den Zeitraum von sechs Wochen, so erlischt der Anspruch auf
  Grundleistungen.“

## Geltungsbeginn

§§ 16a, 19 und 19a gelten in dieser Fassung seit 1. Juli 2026, § 16 seit 1. Juli 2017. Am 30. Juni 2026 galten §§ 19 und
19a in den Fassungen `LTI40039851` und `LTI40039868`; § 19 kürzte damals die Hilfe nach § 5 in anderer Gliederung.

Zum Übergang siehe `TMSG.Bemessung`, Geltungsbeginn: Ob ein laufender Bezug neu zu bemessen ist, ist nicht geprüft.

## Rechtsprechung

Abgefragt am 24. 12. 2026 (RIS): `judikatur "MSG Tir §16"`, `§19` beim `Vwgh` (1 und 9 Rechtssätze) und beim `Lvwg` (42 und
138 Treffer, nicht durchgesehen), `§19a` beim `Vwgh` (0) und `Lvwg` (7, zur früheren Fassung, ohne Rechnung in Tagen).

* VwGH 27. 6. 2017, Ro 2017/10/0011: Das Versäumen einer Kontrollmeldung beim AMS erfüllt für sich keine der beiden
  Varianten des § 19 Abs 1 lit d (zur früheren Fassung).
* VwGH 21. 12. 2021, Ra 2020/10/0077: Eine Kürzung des Richtsatzes der Mutter wegen eines nicht verfolgten
  Unterhaltsanspruchs des Kindes gegen den Vater entspricht nicht dem Gesetz (zur früheren Fassung).
* VwGH 5. 1. 2021, Ra 2020/10/0028: Lit a verlangt Vorsatz oder grobe Fahrlässigkeit, nach den Umständen des Einzelfalls.

## Befunde

* **Erloschen ist erst ein Ruhen von mehr als sechs Wochen (`erloeschen_grenze`):** Bei unverbrauchten zwei freien Wochen
  lässt ein durchgehender Aufenthalt von 55 Tagen den Anspruch bestehen, 57 Tage nicht mehr, 56 Tage hängen an der Lesart. Sind
  die freien Tage schon verbraucht, genügen 43 Tage (42 hängen an der Lesart).
* **Die vierte Kürzung ist die Einstellung (`kuerzung_stufen`):** 30, 50 und 75 v.H., dann 100 v.H.; die Stufen sinken nie
  (`kuerzung_monoton`).

## Nicht modelliert

* Die Arbeitsfähigkeit und Zumutbarkeit nach den Kriterien der Notstandshilfe (§ 16 Abs 2) und ob eine Kürzung verhängt wird
  (§ 19 Abs 1 Satz 1: „können gekürzt werden“, Ermessen; hier nur Stufe und Ausmaß) sowie dass Geldleistungen vor
  Sachleistungen zu kürzen sind.
* Der Schutz der anderen Personen im Haushalt (§ 19 Abs 2): `gekuerzt` rechnet nur die Leistung der Person, die gekürzt wird.
* Die Jahresfrist des § 19a Abs 1 Satz 2 (Beginn und Neubeginn): Die Auslandstage innerhalb eines Jahres sind Eingabe.
* § 19a Abs 5 (Angehörige bleiben unberührt).
* Ältere Fassungen: §§ 16a, 19 und 19a gelten in der modellierten Fassung seit 1. Juli 2026, § 16 seit 1. Juli 2017; davor
  sagen die Funktionen `none`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 16a, 19, 19a MSG Tir (Arbeitskraft, Integration, Kürzung, Ruhen und Erlöschen) | `erloeschen_grenze`, `kuerzung_stufen`

namespace AustrianLawLean.TMSG.Kuerzung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.TMSG.Bemessung (fassungGilt)

/-- § 16 Abs 3: die aufgezählten Gründe, aus denen der Einsatz der Arbeitskraft nicht verlangt werden darf. -/
structure Lage16 where
  /-- Lit a: Regelpensionsalter nach dem ASVG erreicht. -/
  regelpensionsalter : Bool
  /-- Lit b: Betreuungspflicht für ein Kind, das das dritte Lebensjahr nicht vollendet hat, keine geeignete Betreuung, und
      diese Person ist der eine Elternteil, dem die Pflicht zugerechnet wird. -/
  kleinkindOhneBetreuung : Bool
  /-- Lit c: überwiegende Betreuung Angehöriger (§ 123 ASVG) mit Pflegegeld ab Stufe 3. -/
  pflegeAbStufe3 : Bool
  /-- Lit d: Sterbebegleitung (§ 14a AVRAG) oder Begleitung schwersterkrankter Kinder (§ 14b AVRAG). -/
  sterbebegleitung : Bool
  /-- Lit e: vor dem 18. Lebensjahr begonnene, zielstrebig verfolgte Erwerbs- oder Schulausbildung. -/
  ausbildungVorAchtzehn : Bool
  /-- Lit f: nach dem 18. Lebensjahr begonnene, zielstrebige Ausbildung zum Pflichtschulabschluss oder ersten Lehrabschluss. -/
  nachholenderAbschluss : Bool
  /-- Lit g: vorgeschriebene Fortbildungs-, Ausbildungs- oder Qualifizierungsmaßnahme. -/
  massnahme : Bool
  /-- Lit h: vorgeschriebene Integrationsmaßnahme. -/
  integrationsmassnahme : Bool

/-- § 16 Abs 3 lit a bis h. -/
def Lage16.ausgenommen (l : Lage16) : Bool :=
  l.regelpensionsalter || l.kleinkindOhneBetreuung || l.pflegeAbStufe3 || l.sterbebegleitung || l.ausbildungVorAchtzehn
    || l.nachholenderAbschluss || l.massnahme || l.integrationsmassnahme

/-- § 16 Abs 1 und 3: Wird der Einsatz der Arbeitskraft verlangt? Nicht bei Arbeitsunfähigkeit und in den aufgezählten
    Fällen. Die Aufzählung ist mit „insbesondere“ eingeleitet: Eine sonstige Rücksicht auf die persönliche und familiäre
    Situation (`sonstige`) kann dasselbe bewirken. § 16 gilt in dieser Fassung seit 1. Juli 2017; davor `none`. -/
def verlangt (stichtag : Datum) (arbeitsfaehig : Bool) (l : Lage16) (sonstige : Wertung) : Option Wertung :=
  if !Datum.le ⟨2017, 7, 1⟩ stichtag then none
  else some (if !arbeitsfaehig || l.ausgenommen then nein else Wertung.nicht sonstige)

/-- § 16a Abs 1 und 2: Was ist einer asylberechtigten Person „bei der Gewährung von Grundleistungen“ (`beiGrundleistung`)
    vorzuschreiben, das Paar (Deutsch A2, Werte- und Orientierungskurs)? Jeweils nur, „soweit“ es nicht schon erfüllt ist; eine
    Maßnahme nicht, wenn die entsprechende schon nach Bundesrecht vorgeschrieben wurde (`sprachBund`, `kursBund`, Lesart: je
    Maßnahme), keine, wenn der Integrationsstandard schon besteht. -/
def massnahmenVorschreiben (stichtag : Datum) (asylberechtigt beiGrundleistung spracheA2 werteKurs sprachBund kursBund
    standard : Bool) : Option (Bool × Bool) :=
  if !fassungGilt stichtag then none
  else
    let pflicht := asylberechtigt && beiGrundleistung && !standard
    some (pflicht && !spracheA2 && !sprachBund, pflicht && !werteKurs && !kursBund)

/-- § 19 Abs 1 lit a bis i: die Kürzungsgründe. -/
inductive Grund where
  | selbstVerschuldet
  | unsparsam
  | anspruecheNichtVerfolgt
  | arbeitswilligkeitFehlt
  | begutachtungVerweigert
  | massnahmeVersaeumt
  | integrationVersaeumt
  | nachweisFehlt
  | zweckwidrig
  deriving DecidableEq, Repr

/-- § 19 Abs 1 lit a bis i: Liegt ein Kürzungsgrund vor? `vorwarnung` steht bei lit b für die verlangte „Belehrung und
    Ermahnung“, bei lit d für eine schriftliche Ermahnung („trotz schriftlicher Ermahnung“); lit i (`zweckwidrig`) gilt erst seit 1. Juli 2026, die Funktion
    prüft keinen Tag; `erfolgsnachweisUnzumutbar` sperrt nach dem letzten Satz die Kürzung wegen eines fehlenden
    Erfolgsnachweises (lit f, g). -/
def grundGreift (g : Grund) (vorwarnung erfolgsnachweisUnzumutbar nurErfolgsnachweis : Bool) : Bool :=
  match g with
  | .unsparsam | .arbeitswilligkeitFehlt => vorwarnung
  | .massnahmeVersaeumt | .integrationVersaeumt => !(nurErfolgsnachweis && erfolgsnachweisUnzumutbar)
  | _ => true

/-- § 19 Abs 1: Kürzung in v.H. der Leistung für die `n`-te Kürzung (`n = 0` keine): 30, 50, 75, dann Einstellung. -/
def kuerzungProzent : Nat → Nat
  | 0 => 0
  | 1 => 30
  | 2 => 50
  | 3 => 75
  | _ => 100

/-- § 19 Abs 1: die Leistung nach §§ 5b und 5c (Cent) nach der `n`-ten Kürzung (Lesart: Prozentsatz der ungekürzten
    Leistung). Von der Einstellung kann aus besonders berücksichtigungswürdigen Gründen abgesehen werden (`absehen`, dann ist
    das Ausmaß offen). Die Leistungen nach § 7 und die der übrigen Personen im Haushalt bleiben unberührt (Abs 1 und 2). -/
def gekuerzt (stichtag : Datum) (leistung n : Nat) (absehen : Wertung) : Option Nat :=
  if !fassungGilt stichtag then none
  else if kuerzungProzent n = 100 then
    match absehen with
    | .nein => some 0
    | _ => none
  else some (leistung * (100 - kuerzungProzent n) / 100)

/-- § 19a Abs 1 und 3: die Tage im Ausland, die ohne Ruhen bleiben: 14, bei besonders berücksichtigungswürdigen Gründen auf
    bis zu 42 erstreckt (`erstreckt`, in Tagen, das Ausmaß ist Ermessen). -/
def freieTage (erstreckt : Option Nat) : Nat :=
  match erstreckt with
  | none => 14
  | some t => max 14 (min t 42)

/-- § 19a Abs 1 und 3: Ruht der Anspruch? `auslandstage` sind die Tage innerhalb der Jahresfrist, mehrere Aufenthalte
    zusammengezählt. Während einer genehmigten Krankenbehandlung im Ausland ruht er nicht; dass diese Tage auch nicht in die
    zwei Wochen zählen, sagt der Wortlaut nicht (Lesart: `auslandstage` sind die übrigen Tage). -/
def ruht (stichtag : Datum) (auslandstage : Nat) (erstreckt : Option Nat) : Option Bool :=
  if !fassungGilt stichtag then none else some (decide (freieTage erstreckt < auslandstage))

/-- § 19a Abs 2 Satz 3: Mehr als eine Woche dauernde Aufenthalte sind im Vorhinein mitzuteilen. -/
def meldepflichtig (aufenthaltTage : Nat) : Bool := decide (7 < aufenthaltTage)

/-- § 19a Abs 4: Erlischt der Anspruch bei einem durchgehenden Aufenthalt von `tage` Tagen, wenn von den freien Tagen der
    Jahresfrist schon `verbraucht` Tage aufgebraucht sind? Das Ruhen beginnt am Tag nach den freien Tagen und endet mit dem Tag
    nach der Rückkehr, dauert also `tage - frei + 1` Tage, wenn dieser Tag mitzählt (Lesart), sonst `tage - frei`. Erloschen ist,
    wenn es mehr als 42 Tage sind; hängt das an der Lesart, `offen`. -/
def erloschenEinzeln (tage frei ueber : Nat) : Wertung :=
  if 42 < ueber then ja else if ueber + 1 ≤ 42 || tage ≤ frei then nein else offen

/-- § 19a Abs 4: wie `erloschenEinzeln`. `frueherRuhend` sind Ruhenstage früherer Aufenthalte derselben Jahresfrist. Ob
    „die Dauer des Ruhens“ je Ruhenszeitraum oder zusammengezählt (Abs 2) zu nehmen ist, sagt der Wortlaut nicht: Weichen
    beide Lesarten ab, `offen`. -/
def erloschen (stichtag : Datum) (tage verbraucht : Nat) (erstreckt : Option Nat) (frueherRuhend : Nat) : Option Wertung :=
  if !fassungGilt stichtag then none
  else
    let frei := freieTage erstreckt - verbraucht
    let ueber := tage - frei
    let einzeln := erloschenEinzeln tage frei ueber
    let zusammen := erloschenEinzeln tage frei (if ueber = 0 then 0 else ueber + frueherRuhend)
    some (if einzeln = zusammen then einzeln else offen)

/-- § 16 Abs 3: Ausgenommene und Arbeitsunfähige trifft die Pflicht nie, gleich wie die sonstige Rücksicht gewertet wird. -/
theorem ausgenommen_nie (s : Datum) (hs : Datum.le ⟨2017, 7, 1⟩ s = true) (l : Lage16) (w : Wertung) (h : l.ausgenommen = true)
    (a : Bool) : verlangt s a l w = some nein := by
  simp [verlangt, hs, h]

/-- § 16 Abs 3 „insbesondere“: Ohne aufgezählten Grund hängt es an der sonstigen Rücksicht. -/
theorem verlangt_beispiel :
    verlangt ⟨2027, 1, 1⟩ true ⟨false, false, false, false, false, false, false, false⟩ nein = some ja ∧
    verlangt ⟨2027, 1, 1⟩ true ⟨false, false, false, false, false, false, false, false⟩ offen = some offen ∧
    verlangt ⟨2027, 1, 1⟩ true ⟨false, false, true, false, false, false, false, false⟩ nein = some nein ∧
    verlangt ⟨2027, 1, 1⟩ false ⟨false, false, false, false, false, false, false, false⟩ nein = some nein ∧
    verlangt ⟨2017, 6, 30⟩ true ⟨false, false, false, false, false, false, false, false⟩ nein = none := by
  decide +kernel

/-- § 16a: Vorschreibung nur, wenn keine der Ausnahmen greift. -/
theorem massnahmen_beispiel :
    massnahmenVorschreiben ⟨2027, 1, 1⟩ true true false false false false false = some (true, true) ∧
    massnahmenVorschreiben ⟨2027, 1, 1⟩ true true true false false false false = some (false, true) ∧
    massnahmenVorschreiben ⟨2027, 1, 1⟩ true true true true false false false = some (false, false) ∧
    massnahmenVorschreiben ⟨2027, 1, 1⟩ true true false false true false false = some (false, true) ∧
    massnahmenVorschreiben ⟨2027, 1, 1⟩ true true false false false true false = some (true, false) ∧
    massnahmenVorschreiben ⟨2027, 1, 1⟩ true true false false false false true = some (false, false) ∧
    massnahmenVorschreiben ⟨2027, 1, 1⟩ true false false false false false false = some (false, false) ∧
    massnahmenVorschreiben ⟨2027, 1, 1⟩ false true false false false false false = some (false, false) ∧
    massnahmenVorschreiben ⟨2026, 6, 30⟩ true true false false false false false = none := by
  decide +kernel

/-- § 19 Abs 1: Vorwarnung bei lit b und d; Sperre beim Erfolgsnachweis. -/
theorem grund_beispiel :
    grundGreift .unsparsam false false false = false ∧ grundGreift .unsparsam true false false = true ∧
    grundGreift .arbeitswilligkeitFehlt false false false = false ∧
    grundGreift .massnahmeVersaeumt false true true = false ∧ grundGreift .massnahmeVersaeumt false true false = true ∧
    grundGreift .integrationVersaeumt false false true = true ∧ grundGreift .zweckwidrig false true true = true := by
  decide

/-- § 19 Abs 1: die Stufen 30, 50, 75 und die Einstellung ab der vierten. -/
theorem kuerzung_stufen :
    (List.range 6).map kuerzungProzent = [0, 30, 50, 75, 100, 100] := by decide

/-- § 19 Abs 1: Eine weitere Kürzung kürzt nie weniger. -/
theorem kuerzung_monoton (n : Nat) : kuerzungProzent n ≤ kuerzungProzent (n + 1) := by
  match n with
  | 0 | 1 | 2 | 3 => decide
  | _ + 4 => simp [kuerzungProzent]

/-- § 19 Abs 1: Beispiele über alle Stufen, Absehen von der Einstellung bleibt offen. -/
theorem gekuerzt_beispiel :
    gekuerzt ⟨2027, 1, 1⟩ 100000 0 nein = some 100000 ∧ gekuerzt ⟨2027, 1, 1⟩ 100000 1 nein = some 70000 ∧
    gekuerzt ⟨2027, 1, 1⟩ 100000 3 nein = some 25000 ∧ gekuerzt ⟨2027, 1, 1⟩ 100000 4 nein = some 0 ∧
    gekuerzt ⟨2027, 1, 1⟩ 100000 4 ja = none ∧ gekuerzt ⟨2027, 1, 1⟩ 100000 4 offen = none ∧
    gekuerzt ⟨2026, 6, 30⟩ 100000 1 nein = none := by
  decide +kernel

/-- § 19a Abs 1 und 3: zwei Wochen frei, am 15. Tag ruht der Anspruch; mit Erstreckung auf sechs Wochen am 43. Tag. -/
theorem ruhen_grenze :
    ruht ⟨2027, 1, 1⟩ 14 none = some false ∧ ruht ⟨2027, 1, 1⟩ 15 none = some true ∧
    ruht ⟨2027, 1, 1⟩ 42 (some 42) = some false ∧ ruht ⟨2027, 1, 1⟩ 43 (some 42) = some true ∧
    ruht ⟨2027, 1, 1⟩ 43 (some 100) = some true ∧ meldepflichtig 7 = false ∧ meldepflichtig 8 = true := by
  decide +kernel

/-- § 19a Abs 4: Mit allen 14 freien Tagen 55 Tage nicht, 56 offen, 57 erloschen; sind die freien Tage schon verbraucht,
    41 nein, 42 offen (mit dem Tag nach der Rückkehr 43 Ruhenstage) und ab 43 ja. -/
theorem erloeschen_grenze :
    erloschen ⟨2027, 1, 1⟩ 55 0 none 0 = some nein ∧ erloschen ⟨2027, 1, 1⟩ 56 0 none 0 = some offen ∧
    erloschen ⟨2027, 1, 1⟩ 57 0 none 0 = some ja ∧ erloschen ⟨2027, 1, 1⟩ 10 0 none 0 = some nein ∧
    erloschen ⟨2027, 1, 1⟩ 41 14 none 0 = some nein ∧ erloschen ⟨2027, 1, 1⟩ 42 14 none 0 = some offen ∧
    erloschen ⟨2027, 1, 1⟩ 43 14 none 0 = some ja ∧
    erloschen ⟨2027, 1, 1⟩ 84 0 (some 42) 0 = some offen ∧ erloschen ⟨2027, 1, 1⟩ 83 0 (some 42) 0 = some nein ∧
    erloschen ⟨2026, 6, 30⟩ 57 0 none 0 = none ∧
    erloschen ⟨2027, 1, 1⟩ 30 14 none 100 = some offen := by
  decide +kernel

/-- § 19a Abs 1 und 4: Wer ohne verbrauchte Tage erloschen ist, ruhte auch. -/
theorem erloschen_ruht (s : Datum) (t : Nat) (e : Option Nat) (h : erloschen s t 0 e 0 = some ja) : ruht s t e = some true := by
  unfold erloschen at h
  unfold ruht
  split at h
  · contradiction
  · rename_i hs
    rw [ite_eq_right hs]
    dsimp only at h
    have gleich : (if t - (freieTage e - 0) = 0 then 0 else t - (freieTage e - 0) + 0) = t - (freieTage e - 0) := by
      split <;> omega
    rw [gleich] at h
    simp only [↓reduceIte, erloschenEinzeln, Option.some.injEq] at h
    split at h
    · simp only [Option.some.injEq, decide_eq_true_eq]
      omega
    · split at h <;> simp at h

end AustrianLawLean.TMSG.Kuerzung
