import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bund: Einsatzzulagengesetz (Gesetzesnummer `10005814`): Einsatzzulage, Gefahrenzuschlag, Vorbereitung, Kürzung je Kalendertag

@nicht-modelliert p1/abs2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Ersatz der Nebengebühren, Reisegebühren und des Freizeitausgleichs
@nicht-modelliert p1/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): pauschalierte Nebengebühren bleiben
@nicht-modelliert p2/abs2: Vertragsbedienstete: `bezug` ist das Monatsentgelt samt Zulagen
@nicht-modelliert p3/abs2: Beginn der Vorbereitung ist die Alarmierung; Eingabe `stichtag`
@nicht-modelliert p4/abs1: monatliche Auszahlung im Nachhinein, kein Tag bestimmt
@nicht-modelliert p5/abs2: Dauer des Gefahrenzuschlags: Eingabe
@nicht-modelliert p7a/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): keine Rückforderung des trotz Verjährung Geleisteten
@nicht-modelliert p8: Übergangsrecht 2001, abgelaufen
@nicht-modelliert p9: Inkrafttreten

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung in Kraft am 30. Dezember 2026 (`GF_10005814`). Dokumentnummern: § 1 `NOR40274731` (seit 1. 1. 2026),
§ 2 `NOR40172089` (seit 30. 6. 2015), § 2a `NOR40172090` (seit 30. 6. 2015), § 3 `NOR12063833` (seit 1. 7. 1992),
§ 4 `NOR40048895` (seit 1. 1. 2005), § 5 `NOR40274722` (seit 1. 1. 2026), § 7a `NOR40172093`, § 8 `NOR40017102`, § 9 `NOR40274723`.

## Geltungsbeginn

Das Modell rechnet nur Einsätze, die am oder nach dem 1. Jänner 2026 beginnen. Für § 1 Abs 4 und
§ 5 Abs 3 gilt die jetzige Fassung seit diesem Tag (Dienstrechts-Novelle 2025, § 9 Abs 9 Z 2); § 1 Abs 1 seit 1. April 2025.
Ältere Fassungen (vor 2001 nach § 8 Abs 1; vor 2026 mit anderen Rechtsfolgen) rechnet das Modell nicht: `Ergebnis.nichtModelliert`.
**Modellgrenze (Lesart):** Der Beginn des Einsatzes bestimmt die Fassung. § 9 Abs 9 Z 2 setzt die Änderungen nur „mit 1. Jänner 2026“ in Kraft und nennt keine Anknüpfung an den Einsatzbeginn.

Die frühere Fassung des § 5 Abs 3 (Stand 1. 6. 2025, nicht als Eintrag im Stand geführt) unterscheidet sich nur im Wort: „Monatsbetrages“ statt „Monatsbezugs“.

Die Beträge sind in Cent (Monatsbezug ohne Kinderzulage, Referenzbetrag nach § 3 Abs 4 GehG). Der Referenzbetrag ist nach
der Anmerkung zu § 3 Abs 4 GehG von 1. 1. bis 30. 6. 2026 3 409,83 Euro (340983 Cent) und ab 1. 7. 2026 3 522,35 Euro
(352235 Cent; Gehaltsschema: `GehG.Gehaltsschema.referenzbetrag_2026`). Er ist Eingabe, nicht fest verdrahtet.

**Lesarten** (das Gesetz ordnet sie nicht selbst an):
* Die Kürzung nach § 5 Abs 3: Der Text sagt „Monatsbezugs“. Offen ist, ob das der Monatsbezug oder der Monatsbetrag der
  Zulage bzw. des Gefahrenzuschlags ist (Abs 3 erfasst beide). `tagesabzug` nimmt darum den Monatsbetrag als Eingabe und
  gibt den Abzug in Cent aus, nicht den Restbetrag. Sie teilt durch die Kalendertage des Monats (der Text nennt keine Zahl); die Gegenlesart mit 30 Tagen ergibt andere Beträge.
* Der Deckel gilt vor der Hälfte in der Vorbereitung (Lesart: die gedeckelte volle Zulage wird halbiert).
* Die Hälfte nach § 3 Abs 1 und der Gefahrenzuschlag nach § 2a Abs 2 werden kaufmännisch auf ganze Cent gerundet (§ 4 Abs 2).
* Die Zulage in der Vorbereitung ist die Hälfte der Zulage im Einsatz nach demselben Punkt des § 2 Abs 1 (§ 3 Abs 1 spricht vom „halben Ausmaß“).

**Nicht modelliert:** § 2 Abs 2 (Vertragsbedienstete: an die Stelle des Monatsbezugs tritt das Monatsentgelt zuzüglich Zulagen nach § 8a VBG; `bezug` ist hier der Monatsbezug des Beamten, Vertragsbedienstete sind nicht gesondert gerechnet); § 1 Abs 2 und 3 (Ersatz der Nebengebühren nach §§ 16 bis 20 GehG, Reisegebühren und Freizeitausgleich;
Fortbestand pauschalierter Nebengebühren); § 4 Abs 1 (monatliche Auszahlung im Nachhinein); § 5 Abs 1 (Tag der Verfügung
als Anspruchsbeginn: der Beginn ist Eingabe); § 6 (Verpflegung); § 7 (Verweisungen); § 7a Abs 3 (keine Rückforderung des trotz
Verjährung Geleisteten; Abs 1, 2 und 4 rechnet `verjaehrt`); § 8 Abs 2 (verlängerte Einsätze);
§ 9 (Inkrafttreten); § 10 (Vollziehung). Die Voraussetzung „außergewöhnliche Gefährdung“ des § 2a Abs 1 ist eine Wertung
(Eingabe, Voreinstellung offen), keine Rechenregel.
-/

namespace AustrianLawLean.EZulG.Einsatzzulage

open AustrianLawLean.Grundlagen

/-- Einsatzart nach § 2 Abs 1 WG 2001: `litA` ist lit a (Z 1 des § 2 Abs 1 des Einsatzzulagengesetzes: das Dreifache),
`litBC` ist lit b und c (Z 2: das Zweifache). -/
inductive Einsatzart where
  | litA
  | litBC
  deriving DecidableEq, Repr

/-- Verwendung nach § 1 Abs 1 und § 3: im Einsatz, bei der unmittelbaren Vorbereitung eines Einsatzes oder keines von beiden. -/
inductive Verwendung where
  | einsatz (art : Einsatzart)
  | vorbereitung (art : Einsatzart)
  | keine
  deriving DecidableEq, Repr

/-- Eingabe für den Anspruch. Alle Felder sind Tatsachen oder Beträge, ohne Voreinstellung. -/
structure Lage where
  /-- § 1 Abs 1: Dienstverhältnis zum Bundesministerium für Landesverteidigung und Zuordnung zu einer Organisationseinheit des Bundesheeres. -/
  bundesheer : Bool
  /-- § 1 Abs 1 und § 3: die Verwendung. -/
  verwendung : Verwendung
  /-- § 1 Abs 4: Maßnahme der Krisenvorsorge oder -bewältigung nach § 12 B-KSG (kein Anspruch). -/
  krisenvorsorge : Bool
  /-- Stichtag: Beginn des Einsatzes oder der Vorbereitung (§ 5 Abs 1, § 3 Abs 2); maßgebend für die Fassung. -/
  stichtag : Datum
  /-- Monatsbezug ohne Kinderzulage in Cent (§ 2 Abs 1). -/
  bezug : Nat
  /-- Referenzbetrag nach § 3 Abs 4 GehG in Cent (§ 2 Abs 1 Schlussteil, § 2a Abs 2). -/
  referenzbetrag : Nat

/-- Ergebnis für die Einsatzzulage. `nichtGebuehrt`: die Tatsachen schließen den Anspruch aus (§ 1 Abs 1, § 1 Abs 4).
`nichtModelliert`: vor dem Geltungsbeginn des Modells. -/
inductive Ergebnis where
  | betrag (cent : Nat)
  | nichtGebuehrt
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Faktor nach § 2 Abs 1: lit a das Dreifache (Z 1), lit b und c das Zweifache (Z 2). -/
def faktor : Einsatzart → Nat
  | .litA => 3
  | .litBC => 2

/-- Obergrenze nach § 2 Abs 1 Schlussteil: das Vierfache des Referenzbetrages. -/
def obergrenze (ref : Nat) : Nat := 4 * ref

/-- Zulage für einen vollen Monat im Einsatz in Cent: Faktor mal Monatsbezug, höchstens die Obergrenze.
Der Deckel gilt für beide Punkte des § 2 Abs 1, denn der Schlussteil steht „zu allen Punkten davor“.
    @key p2/abs1 -/
def volleZulage (art : Einsatzart) (bezug ref : Nat) : Nat :=
  min (faktor art * bezug) (obergrenze ref)

/-- Hälfte in Cent, kaufmännisch gerundet (§ 3 Abs 1 und § 4 Abs 2; Lesart der Rundung).
    @key p4/abs2 -/
def halb (x : Nat) : Nat := (x + 1) / 2

/-- Zulage nach der Verwendung: im Einsatz die volle Zulage, in der Vorbereitung deren Hälfte (§ 3 Abs 1), sonst nichts.
    @key p3/abs1 -/
def zulageNachVerwendung (v : Verwendung) (bezug ref : Nat) : Option Nat :=
  match v with
  | .einsatz art => some (volleZulage art bezug ref)
  | .vorbereitung art => some (halb (volleZulage art bezug ref))
  | .keine => none

/-- Ergebnis des Gefahrenzuschlags. `nichtGeregelt`: § 2a Abs 1 nennt nur lit b und c, und das Gesetz sagt für lit a nichts. -/
inductive Gefahr where
  | nichtGeregelt
  | gebuehrt (cent : Nat)
  | nichtGebuehrt
  | offen
  deriving DecidableEq, Repr

/-- Gefahrenzuschlag in Cent: 40 % des Referenzbetrages (§ 2a Abs 2), kaufmännisch gerundet (Lesart nach § 4 Abs 2).
    @key p2a/abs2 -/
def gefahrenzuschlagBetrag (ref : Nat) : Nat := (40 * ref + 50) / 100

/-- Gefahrenzuschlag nach § 2a Abs 1. Die außergewöhnliche Gefährdung ist eine Wertung (Eingabe), keine Rechenregel.
Die übrigen Voraussetzungen (Personenkreis nach § 1 Abs 1, keine Krisenvorsorge nach § 1 Abs 4, Einsatz statt Vorbereitung, Dauer nach § 5 Abs 2)
prüft das Modell hier nicht; sie sind Annahmen des Aufrufers.
    @key p2a/abs1 -/
def gefahrenzuschlag (art : Einsatzart) (gefaehrdung : Grundlagen.Wertung.Wertung) (ref : Nat) : Gefahr :=
  match art with
  | .litA => .nichtGeregelt
  | .litBC =>
    match gefaehrdung with
    | .ja => .gebuehrt (gefahrenzuschlagBetrag ref)
    | .nein => .nichtGebuehrt
    | .offen => .offen

/-- Abzug in Cent für Kalendertage ohne Anspruch nach § 5 Abs 3 (Lesart: je Tag 1/Kalendertage des Monats, kaufmännisch
gerundet). Welcher `monatsbetrag` einzusetzen ist (Monatsbezug oder Zulage bzw. Gefahrenzuschlag), ist offen.
`none`, wenn der Monat kein Kalendermonat mit 28 bis 31 Tagen ist oder mehr Tage ohne Anspruch als Tage im Monat genannt werden.
    @key p5/abs3 -/
def tagesabzug (monatsbetrag tageOhne tage : Nat) : Option Nat :=
  if tage < 28 ∨ 31 < tage ∨ tage < tageOhne then none
  else some ((2 * monatsbetrag * tageOhne + tage) / (2 * tage))

/-- Anspruch auf die Einsatzzulage nach den Tatsachen der Lage. Vor dem 1. Jänner 2026 gibt das Modell kein Ergebnis aus.
    @key p1/abs1 @key p1/abs4 @key p5/abs1 -/
def ergebnis (l : Lage) : Ergebnis :=
  if Datum.lt l.stichtag ⟨2026, 1, 1⟩ then .nichtModelliert
  else if !l.bundesheer then .nichtGebuehrt
  else if l.krisenvorsorge then .nichtGebuehrt
  else match zulageNachVerwendung l.verwendung l.bezug l.referenzbetrag with
    | none => .nichtGebuehrt
    | some c => .betrag c

/-- § 7a Abs 1 und 2: Verjährung eines Anspruchs (ab Leistung oder Entstehen) oder eines Rückforderungsrechts (ab
Entrichtung) nach drei Jahren. `ja`: verjährt; `nein`: innerhalb der drei Jahre nicht verjährt; `offen`: drei Jahre sind um, aber
Hemmung und Unterbrechung nach bürgerlichem Recht (Abs 4) sind möglich (`ohneHemmung` nicht festgestellt).
    @key p7a/abs1 @key p7a/abs2 @key p7a/abs4 -/
def verjaehrt (beginn geltendMachung : Datum) (ohneHemmung : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  if Datum.le geltendMachung (Datum.plusJahre beginn 3) then .nein
  else if ohneHemmung = .ja then .ja else .offen

/-- Genau drei Jahre nach dem 1. März 2026 noch nicht, einen Tag später ja (ohne Hemmung) oder offen. -/
theorem ezulg_verjaehrung :
    verjaehrt ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ .offen = .nein ∧ verjaehrt ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ .ja = .ja ∧
    verjaehrt ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ .offen = .offen ∧ verjaehrt ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ .nein = .offen := by
  decide

/-- Die Obergrenze gilt für die volle Zulage, auch für lit b und c (Schlussteil des § 2 Abs 1). -/
theorem ezulg_zulage_gedeckelt (art : Einsatzart) (bezug ref : Nat) :
    volleZulage art bezug ref ≤ 4 * ref := by
  unfold volleZulage obergrenze
  exact Nat.min_le_right _ _

/-- Beispiel: lit b mit 10.000 Euro Monatsbezug erreicht den Deckel von 4 × 3.522,35 Euro = 14.089,40 Euro. -/
example : volleZulage .litBC 1000000 352235 = 1408940 ∧ volleZulage .litA 300000 352235 = 900000 := by
  decide

/-- Grenzfall: bei lit a ist der Deckel ab 469.647 Cent Monatsbezug erreicht. Bei 469.646 Cent liegt die Zulage darunter. -/
example : volleZulage .litA 469646 352235 = 1408938 ∧ volleZulage .litA 469647 352235 = 1408940 := by
  decide

/-- Eine Zulage für lit a ist nie niedriger als für lit b und c bei gleichem Bezug und gleichem Referenzbetrag. -/
theorem ezulg_litA_nicht_niedriger (bezug ref : Nat) :
    volleZulage .litBC bezug ref ≤ volleZulage .litA bezug ref := by
  simp only [volleZulage, faktor, obergrenze]
  omega

/-- Die Vorbereitung zahlt die Hälfte, auf ganze Cent aufgerundet: das Doppelte liegt um höchstens einen Cent über der Zulage im Einsatz. -/
theorem ezulg_vorbereitung_halb (x : Nat) : x ≤ 2 * halb x ∧ 2 * halb x ≤ x + 1 := by
  unfold halb
  omega

/-- Beispiel: 3.522,35 Euro Referenzbetrag, Vorbereitung lit a mit 3.000 Euro Bezug: 9.000 Euro im Einsatz, 4.500 Euro in der Vorbereitung. -/
example : zulageNachVerwendung (.einsatz .litA) 300000 352235 = some 900000 ∧
    zulageNachVerwendung (.vorbereitung .litA) 300000 352235 = some 450000 ∧
    zulageNachVerwendung .keine 300000 352235 = none := by
  decide

/-- Beispiel: bei ungerader Zulage (301 Cent) ist die Hälfte 151 Cent, kaufmännisch gerundet (Lesart nach § 4 Abs 2); bei gerader (300 Cent) ist sie 150 Cent. -/
example : halb 301 = 151 ∧ halb 300 = 150 := by
  decide

/-- Gefahrenzuschlag: 40 % des Referenzbetrages. Beispiel: 3.522,35 Euro ergeben 1.408,94 Euro. -/
example : gefahrenzuschlagBetrag 352235 = 140894 ∧ gefahrenzuschlagBetrag 3 = 1 ∧ gefahrenzuschlagBetrag 4 = 2 := by
  decide

/-- Ausgewiesen (entfaltet nur die Definition): für lit a gibt es nach dem Modell keinen Gefahrenzuschlag-Ausgang außer „nicht geregelt“, weil § 2a Abs 1 nur lit b und c nennt. -/
theorem ezulg_gefahr_litA_nicht_geregelt (w : Grundlagen.Wertung.Wertung) (ref : Nat) :
    gefahrenzuschlag .litA w ref = .nichtGeregelt := by
  rfl

/-- Beispiel: lit b mit feststehend außergewöhnlicher Gefährdung bekommt 40 %; ohne Wertung bleibt es offen. -/
example : gefahrenzuschlag .litBC .ja 352235 = .gebuehrt 140894 ∧ gefahrenzuschlag .litBC .offen 352235 = .offen := by
  decide

/-- Kürzung nach § 5 Abs 3 für einen vollen Monat ohne Anspruch: der ganze eingesetzte Monatsbetrag (31 von 31 Tagen).
Die beiden Lesarten unterscheiden sich: Monatsbezug 3.000 Euro oder Zulage (lit a) 9.000 Euro. -/
example : tagesabzug 300000 31 31 = some 300000 ∧ tagesabzug 900000 31 31 = some 900000 := by
  decide

/-- Beispiel (Lesart): ein Tag ohne Anspruch in einem Monat mit 31 Tagen bei 3.000 Euro: 96,77 Euro. Mit 28 Tagen
107,14 Euro; 27 und 32 Tage sind kein Kalendermonat. -/
example : tagesabzug 300000 1 31 = some 9677 ∧ tagesabzug 900000 1 31 = some 29032 ∧
    tagesabzug 300000 1 30 = some 10000 ∧ tagesabzug 300000 1 28 = some 10714 ∧
    tagesabzug 300000 1 27 = none ∧ tagesabzug 300000 1 32 = none ∧ tagesabzug 300000 32 31 = none := by
  decide

/-- Vor dem Geltungsbeginn 1. Jänner 2026 gibt das Modell kein Ergebnis aus. -/
theorem ezulg_vor_geltungsbeginn (l : Lage) (h : Datum.lt l.stichtag ⟨2026, 1, 1⟩ = true) :
    ergebnis l = .nichtModelliert := by
  unfold ergebnis
  simp [h]

/-- Beispiele: Einsatz am 1. Jänner und am 1. Februar 2026 mit lit a und 3.000 Euro Bezug (Referenzbetrag 3.409,83 Euro);
Krisenvorsorge (§ 1 Abs 4) und fehlende Zuordnung (§ 1 Abs 1) schließen den Anspruch aus. -/
example :
    ergebnis ⟨true, .einsatz .litA, false, ⟨2026, 1, 1⟩, 300000, 340983⟩ = .betrag 900000 ∧
    ergebnis ⟨true, .einsatz .litA, false, ⟨2026, 2, 1⟩, 300000, 340983⟩ = .betrag 900000 ∧
    ergebnis ⟨true, .einsatz .litA, true, ⟨2026, 2, 1⟩, 300000, 340983⟩ = .nichtGebuehrt ∧
    ergebnis ⟨false, .einsatz .litA, false, ⟨2026, 2, 1⟩, 300000, 340983⟩ = .nichtGebuehrt ∧
    ergebnis ⟨true, .einsatz .litA, false, ⟨2025, 12, 31⟩, 300000, 340983⟩ = .nichtModelliert := by
  decide

end AustrianLawLean.EZulG.Einsatzzulage
