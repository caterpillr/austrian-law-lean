import AustrianLawLean.BgldRDG.Anerkennung

/-!
# Hilfeleistungspflichten, Duldung und Entschädigung (§§ 15 und 16 Bgld. RettungsG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 20001447. Dokumentnummern: § 15 (`LBG40026284`),
§ 16 (`LBG40026285`).

Zitate:
* **§ 15 Abs 1:** „Die Hilfeleistung ist insbesondere dann nicht zumutbar, wenn sie nur unter Gefährdung des Lebens oder der
  Gesundheit des Verpflichteten möglich wäre.“
* **§ 15 Abs 2:** „Besitzer von Nachrichtenübermittlungsanlagen sind zur Weiterleitung diesbezüglicher Meldungen verpflichtet.“
* **§ 16 Abs 3:** „Jedermann hat während eines Hilfs- oder Rettungseinsatzes über Aufforderung der Behörde gegen angemessene
  Entschädigung Sachen, die zur Nachrichtenübermittlung oder für andere Hilfs- oder Rettungsmaßnahmen benötigt werden,
  beizustellen, soweit diese Sachen nicht anderweitig zur Verfügung gestellt werden können.“
* **§ 16 Abs 5:** „Der Anspruch auf Entschädigung oder allfälligen Schadenersatz ist - bei sonstigem Verlust binnen vier Wochen -
  für Hilfs- oder Rettungseinsätze im Rahmen des allgemeinen örtlichen Rettungsdienstes gegenüber der Gemeinde, schriftlich geltend
  zu machen.“

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2024 (§ 21 Abs 1); davor geben die Funktionen mit `stichtag` `offen`.

## Befunde

* **Vier-Wochen-Frist ohne Beginn:** § 16 Abs 5 sagt nicht, womit die vier Wochen beginnen. Das Modell nimmt den Beginn als Eingabe.
  Nimmt man an, dass der Beginn nicht vor dem Einsatz liegen kann (Lesart), dann liegt ein Eingang binnen 28 Tagen ab dem
  Einsatztag auch innerhalb der rechnerischen 28 Tage jedes späteren Beginns (`ab_einsatztag_genuegt`).

## Lesarten

* Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, verschiebt es sich auf den nächsten Werktag (Art 5 EuFrÜb wie
  § 33 Abs 2 AVG); am 24. Dezember und Karfreitag gehen die Regeln auseinander (`offen`). Ob rechtzeitiges Absenden genügt (vgl. § 33 Abs 3 AVG), sagt § 16 Abs 5 nicht: Wurde der Anspruch bis zum Ende aufgegeben oder ist das unbekannt, ist ein späteres Einlangen `offen`.
  Im überörtlichen Dienst ist es immer `offen`, im besonderen Dienst das ganze Ergebnis.
* § 16 Abs 5 Satz 2 nennt für den überörtlichen Dienst nur „der gleiche Anspruch auf Entschädigung“ und wiederholt weder den
  Schadenersatz noch die vier Wochen. Ob „solche Ansprüche“ beide
  samt der Frist meint, lässt das Modell offen: Innerhalb der 28 Tage ist der Anspruch in jeder Lesart gewahrt, danach `offen`.
* ‚Schriftlich‘: Fehlt die Schriftform oder der richtige Adressat, ist der Anspruch in diesen beiden Diensten nicht geltend gemacht.
* Für den besonderen Rettungsdienst nennt Abs 5 keinen Adressaten: `offen`.

## Rechtsprechung

Abfrage am 28. 12. 2026 (RIS, VfGH, VwGH, LVwG, OGH; Suchworte ‚Rettungsbeitrag‘, ‚Rettungsorganisation Anerkennung Burgenland‘,
‚Rettungsgesetz Burgenland Entschädigung‘): in diesen Suchen keine Entscheidung zu den hier modellierten Bestimmungen des Gesetzes 2024.

## Nicht modelliert

* Ob die Entschädigung angemessen ist, die Höhe des Schadenersatzes und sein Verhältnis zum ABGB.
* § 95 StGB, den § 15 Abs 1 unberührt lässt (`StGB` hat dafür eigene Module).
* § 16 Abs 2 Z 1 und 2 im Einzelnen; die Strafen dazu in `BgldRDG/Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 und 16 Bgld. RettungsG 2024 (Rettungs- und Verständigungspflicht, Beistellung und Duldung, Entschädigung samt Vier-Wochen-Frist) | `gefaehrdung_unzumutbar`, `ab_einsatztag_genuegt`

namespace AustrianLawLean.BgldRDG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BgldRDG.Anerkennung

/-! ## § 15: Rettungs- und Verständigungspflicht -/

/-- Die Lage eines Zeugen einer Gefahr. -/
structure Zeuge where
  /-- Eine Person ist in unmittelbar ihr Leben oder ihre Gesundheit bedrohender erheblicher Gefahr. -/
  gefahr : Wertung
  moeglich : Wertung
  /-- Hilfe wäre nur unter Gefährdung des eigenen Lebens oder der eigenen Gesundheit möglich. -/
  nurUnterEigengefaehrdung : Wertung
  /-- Zumutbarkeit aus anderen Gründen. -/
  sonstZumutbar : Wertung

/-- § 15 Abs 1 Satz 2: Eigengefährdung macht die Hilfe unzumutbar. -/
def Zeuge.zumutbar (z : Zeuge) : Wertung := Wertung.und (Wertung.nicht z.nurUnterEigengefaehrdung) z.sonstZumutbar

/-- Was § 15 von dem Zeugen verlangt. -/
inductive Pflicht
  /-- Selbst retten. -/
  | retten
  /-- Unverzüglich verständigen oder auf andere Weise für Hilfe sorgen. -/
  | verstaendigen
  /-- § 15 verlangt hier nichts (keine Gefahr). -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 2: `kannMitEigenenKraeften` heißt, die nötige Hilfe kann er selbst leisten. Ist die Rettung nicht möglich oder nicht
    zumutbar, gibt es zwei Lesarten: Abs 2 spricht nur den nach Abs 1 Verpflichteten an (dann nichts geschuldet), oder gerade wer
    nicht helfen kann, hat zu verständigen. Das Modell entscheidet nicht (`offen`). -/
def Zeuge.pflicht (z : Zeuge) (stichtag : Datum) (kannMitEigenenKraeften : Wertung) : Pflicht :=
  if vorInkrafttreten stichtag then .offen
  else match z.gefahr with
    | .nein => .keine
    | .offen => .offen
    | .ja => match Wertung.und z.moeglich z.zumutbar with
      | .ja => match kannMitEigenenKraeften with
        | .ja => .retten
        | .nein => .verstaendigen
        | .offen => .offen
      | .nein => .offen
      | .offen => .offen

/-- Wer nur unter Gefährdung des eigenen Lebens helfen könnte, dem ist die Hilfe nicht zumutbar, was immer sonst gilt. -/
theorem gefaehrdung_unzumutbar (z : Zeuge) (h : z.nurUnterEigengefaehrdung = .ja) : z.zumutbar = .nein := by
  unfold Zeuge.zumutbar
  rw [h]
  cases z.sonstZumutbar <;> rfl

/-- Muster: eine Person in Gefahr, Hilfe möglich und ohne Eigengefahr zumutbar. -/
def musterZeuge : Zeuge := ⟨.ja, .ja, .nein, .ja⟩

example : { musterZeuge with nurUnterEigengefaehrdung := .ja }.zumutbar = .nein := gefaehrdung_unzumutbar _ rfl
example : musterZeuge.pflicht ⟨2025, 3, 1⟩ .ja = .retten := by decide +kernel
example : musterZeuge.pflicht ⟨2025, 3, 1⟩ .nein = .verstaendigen := by decide +kernel
example : musterZeuge.pflicht ⟨2025, 3, 1⟩ .offen = .offen := by decide +kernel
example : { musterZeuge with gefahr := .nein }.pflicht ⟨2025, 3, 1⟩ .ja = .keine := by decide +kernel
example : { musterZeuge with nurUnterEigengefaehrdung := .ja }.pflicht ⟨2025, 3, 1⟩ .ja = .offen := by decide +kernel
example : { musterZeuge with moeglich := .nein }.pflicht ⟨2025, 3, 1⟩ .nein = .offen := by decide +kernel
example : musterZeuge.pflicht ⟨2024, 6, 30⟩ .ja = .offen := by decide +kernel

/-- § 15 Abs 2 Satz 2: Besitzer von Nachrichtenübermittlungsanlagen haben Meldungen weiterzuleiten. -/
def weiterleitungspflicht (besitztAnlage meldungUeberGefahr : Bool) : Bool := besitztAnlage && meldungUeberGefahr

example : weiterleitungspflicht true true = true := rfl
example : weiterleitungspflicht true false = false := rfl

/-! ## § 16 Abs 1 bis 4: Hilfe, Sachen und Duldung während eines Einsatzes -/

/-- § 16 Abs 1: Zumutbare Hilfe auf Aufforderung der Behörde, unentgeltlich. `aufforderungBehoerde` schließt eine gültige
    Aufforderung des Einsatzleiters namens der Behörde ein (§ 17 Abs 2, `BgldRDG.Beirat.einsatzleiterDarf`). -/
def hilfepflichtAufAufforderung (einsatzLaeuft aufforderungBehoerde : Bool) (zumutbar : Wertung) : Wertung :=
  if einsatzLaeuft && aufforderungBehoerde then zumutbar else .nein

example : hilfepflichtAufAufforderung true true .ja = .ja := rfl
example : hilfepflichtAufAufforderung true false .ja = .nein := rfl
example : hilfepflichtAufAufforderung false true .ja = .nein := rfl

/-- § 16 Abs 3: Sachen beistellen, auf Aufforderung der Behörde, soweit sie nicht anderweitig verfügbar sind.
    `aufforderungBehoerde` schließt eine gültige Aufforderung nach § 17 Abs 2 ein. -/
def beistellpflicht (einsatzLaeuft aufforderungBehoerde benoetigt : Bool) (anderweitigVerfuegbar : Wertung) : Wertung :=
  if einsatzLaeuft && aufforderungBehoerde && benoetigt then Wertung.nicht anderweitigVerfuegbar else .nein

example : beistellpflicht true true true .nein = .ja := rfl
example : beistellpflicht true true true .ja = .nein := rfl
example : beistellpflicht true true false .nein = .nein := rfl

/-- § 16 Abs 4: Betreten und Benützung von Grund und Baulichkeiten dulden: auf Aufforderung der Behörde, oder bei Gefahr in Verzug
    auf Aufforderung des Leiters des Rettungseinsatzes ohne behördlichen Auftrag. `aufforderungBehoerde` meint ein Organ der Behörde
    selbst; die Aufforderung namens der Behörde nach § 17 Abs 2 beurteilt `BgldRDG.Beirat.einsatzleiterDarf`. -/
def duldungspflicht (einsatzLaeuft aufforderungBehoerde aufforderungLeiter : Bool) (gefahrInVerzug : Wertung) : Wertung :=
  if !einsatzLaeuft then .nein
  else if aufforderungBehoerde then .ja
  else if aufforderungLeiter then gefahrInVerzug
  else .nein

/-- Ohne Aufforderung gibt es keine Duldungspflicht, auch nicht bei Gefahr in Verzug. -/
theorem ohne_aufforderung_keine_duldung (e : Bool) (g : Wertung) : duldungspflicht e false false g = .nein := by
  unfold duldungspflicht
  cases e <;> rfl

example : duldungspflicht true false false .ja = .nein := ohne_aufforderung_keine_duldung true .ja
example : duldungspflicht true true false .nein = .ja := rfl
example : duldungspflicht true false true .ja = .ja := rfl
example : duldungspflicht true false true .nein = .nein := rfl
example : duldungspflicht false true true .ja = .nein := rfl

/-! ## § 16 Abs 5: Geltendmachung der Entschädigung -/

/-- Bereich des Einsatzes, für den Abs 5 einen Adressaten nennt oder nicht. -/
inductive Einsatzbereich
  | oertlich
  | ueberoertlich
  | besonders
  deriving DecidableEq, Repr

inductive Adressat
  | gemeinde
  | land
  deriving DecidableEq, Repr

/-- § 16 Abs 5: örtlich gegenüber der Gemeinde, überörtlich gegenüber dem Land; für den besonderen Rettungsdienst nennt der Text
    keinen Adressaten. -/
def adressat : Einsatzbereich → Option Adressat
  | .oertlich => some .gemeinde
  | .ueberoertlich => some .land
  | .besonders => none

example : adressat .oertlich = some .gemeinde := rfl
example : adressat .ueberoertlich = some .land := rfl
example : adressat .besonders = none := rfl

/-- Rechnerisches Ende der vier Wochen (28 Tage nach dem Beginn). -/
def fristEnde (beginn : Datum) : Datum := Datum.plusTage beginn 28

/-- Ob der Anspruch, am Tag `eingang` beim Adressaten eingelangt, gewahrt ist. `bisEndeAufgegeben`: Er wurde bis zum Fristende
    zur Beförderung aufgegeben. Ob das genügt (vgl. § 33 Abs 3 AVG), sagt § 16 Abs 5 nicht: Bei späterem Einlangen ist im
    örtlichen Rettungsdienst nur ein feststehend nicht rechtzeitig aufgegebener Anspruch `nein`, sonst `offen`. Die vier Wochen
    nennt nur Satz 1 für den örtlichen Dienst; im überörtlichen Dienst ist ein späteres Einlangen `offen` (ob ‚der gleiche
    Anspruch‘ die Frist mitnimmt, steht nicht fest). Zum besonderen Rettungsdienst sagt Abs 5 nichts (`offen`). -/
def anspruchGewahrt (bereich : Einsatzbereich) (beginn eingang : Datum) (schriftlich beimRichtigen : Bool)
    (bisEndeAufgegeben : Wertung) : Wertung :=
  if vorInkrafttreten beginn then .offen
  else match adressat bereich with
    | none => .offen
    | some _ =>
      if !schriftlich || !beimRichtigen then .nein
      else match rechtzeitigAvgOderArt5 (fristEnde beginn) eingang with
        | .nein => match bereich, bisEndeAufgegeben with
          | .oertlich, .nein => .nein
          | _, _ => .offen
        | w => w

/-- Im örtlichen und überörtlichen Dienst ist ein nicht schriftlicher Anspruch nicht gewahrt, auch wenn er früh einlangt. -/
theorem muendlich_nicht_gewahrt (b e : Datum) (r : Bool) (w : Wertung) (h : vorInkrafttreten b = false) :
    anspruchGewahrt .oertlich b e false r w = .nein ∧ anspruchGewahrt .ueberoertlich b e false r w = .nein := by
  unfold anspruchGewahrt
  simp [h, adressat]

/-- Einsatz am 2. März 2026: vier Wochen enden am Montag, 30. März. -/
example : fristEnde ⟨2026, 3, 2⟩ = ⟨2026, 3, 30⟩ := by decide +kernel
example : anspruchGewahrt .oertlich ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ true true .offen = .ja := by decide +kernel
example : anspruchGewahrt .oertlich ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true true .nein = .nein := by decide +kernel
/-- Dasselbe späte Einlangen beim Land oder im besonderen Dienst: `offen`. -/
example : anspruchGewahrt .ueberoertlich ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true true .nein = .offen := by decide +kernel
example : anspruchGewahrt .besonders ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true true .nein = .offen := by decide +kernel
example : anspruchGewahrt .ueberoertlich ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ true true .nein = .ja := by decide +kernel
example : anspruchGewahrt .besonders ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ false false .nein = .offen := by decide +kernel
example : anspruchGewahrt .oertlich ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ false true .offen = .nein :=
  (muendlich_nicht_gewahrt _ _ _ _ (by decide +kernel)).1
example : anspruchGewahrt .ueberoertlich ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ true false .offen = .nein := by decide +kernel
/-- Fällt das Ende auf einen Samstag (28. März 2026), genügt der Montag, 30. März. -/
example : anspruchGewahrt .oertlich ⟨2026, 2, 28⟩ ⟨2026, 3, 30⟩ true true .offen = .ja := by decide +kernel
example : anspruchGewahrt .oertlich ⟨2026, 2, 28⟩ ⟨2026, 3, 31⟩ true true .nein = .nein := by decide +kernel
example : anspruchGewahrt .oertlich ⟨2024, 6, 30⟩ ⟨2024, 7, 2⟩ true true .nein = .offen := by decide +kernel

/-- Spät eingelangt, Aufgabetag unbekannt: `offen`. -/
example : anspruchGewahrt .oertlich ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true true .offen = .offen := by decide +kernel

/-- Die Lesart ‚Beginn an einem beliebigen Tag ab dem Einsatz‘: Wer binnen 28 Tagen ab dem Einsatztag einlangt, ist auch bei einem
    späteren Beginn im Rahmen dessen rechnerischer Frist. -/
theorem ab_einsatztag_genuegt (einsatz beginn eingang : Datum) (h : einsatz.toTag ≤ beginn.toTag)
    (hr : eingang.toTag ≤ einsatz.toTag + 28) : eingang.toTag ≤ beginn.toTag + 28 := by
  omega

example : (⟨2026, 3, 20⟩ : Datum).toTag ≤ (⟨2026, 3, 10⟩ : Datum).toTag + 28 :=
  ab_einsatztag_genuegt ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ ⟨2026, 3, 20⟩ (by decide +kernel) (by decide +kernel)

end AustrianLawLean.BgldRDG.Pflichten
