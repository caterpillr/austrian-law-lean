import AustrianLawLean.HebG.Pflichten

/-!
# Hebammenpraxen und Übergangsrecht (§§ 55, 56, 61, 61a, 62a HebG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Bundesgesetz über den Hebammenberuf (Hebammengesetz – HebG),
BGBl. Nr. 310/1994, Gesetzesnummer `10010804`. Dokumentnummern: § 55 (`NOR12137429`), § 56 (`NOR12137430`),
§ 61 (`NOR12137435`), § 61a (`NOR40097195`), § 62a (`NOR40271189`).

Zitate (am 28. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 55 HebG:** „Diese Ausbildungen sind nach den bisher geltenden Bestimmungen fortzusetzen und abzuschließen.“
* **§ 56 Abs 2 HebG:** „Die zulässige Bettenhöchstzahl darf fünf nicht übersteigen.“
* **§ 56 Abs 4 HebG:** „Werden die Mängel nicht fristgerecht behoben, ist die Bewilligung gemäß Abs. 1 oder 3 zurückzunehmen.“
* **§ 61 Abs 1 HebG:** „75 vH des Vermögens der Landeshebammengremien sowie der bestehenden Wohlfahrtseinrichtungen der
  Landeshebammengremien fließen dem Österreichischen Hebammengremium zu und sind von diesem weiter zu verwalten.“
* **§ 61a Abs 2 HebG:** „Die zum Ablauf des 30. Juni 2008 anhängigen Verfahren gemäß §§ 14 und 14a sind nach der vor diesem
  Zeitpunkt geltenden Rechtslage fortzusetzen und abzuschließen.“
* **§ 61a Abs 3 HebG:** „sind bis spätestens 31. Dezember 2010 abzuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§§ 55, 56 und 61 gelten seit dem 29. April 1994 (Tag laut RIS); die Funktionen mit Stichtag geben davor `none`. Die Funktionen
zu § 55 Satz 2, § 61 Abs 1, § 61a und § 62a haben keinen Stichtag. § 56 ist eine
Grundsatzbestimmung: Er bindet die Landesgesetze, die Ergebnisse sind also der Rahmen, nicht das Landesrecht. § 61a gilt in der
Fassung ab dem 1. Juli 2008. § 62a Abs 6 Z 4 (Ausbildungen an Hebammenakademien) knüpft an den Ablauf des Tages der Kundmachung
des BGBl. I Nr. 197/2013 an; das Modell liest ihn aus dem Inkrafttretensdatum der Dokumente (27. September 2013), also als
26. September 2013 (*Lesart*).

## Rechtsprechung

Abgefragt am 28. Dezember 2026 mit ‚HebG 1994 §‘ 56 und 61a bei Justiz, VwGH und LVwG: keine Treffer.

## Befunde

* § 56 Abs 2 nennt für Hebammenpraxen nur eine Obergrenze von fünf Betten. Das Modell antwortet über fünf Betten mit `nein` und
  sonst mit `offen`, weil das Landesrecht weniger zulassen kann (`ueber_fuenf_betten_unzulaessig`).
* § 56 Abs 4 verlangt die Rücknahme erst nach einem Auftrag mit Frist und deren Versäumen; ohne Auftrag keine Rücknahme nach Abs 4.

## Nicht modelliert

* § 57 (Weitergeltung der Hebammen-Dienstordnung als Landesgesetz), §§ 58 und 59 (Bundeshebammenlehranstalten gelten als
  Akademien, Niederlassungsbewilligungen als Bewilligungen: reine Gleichstellung), § 60 (Fristen der ersten Wahlen 1994), § 61
  Abs 2 (Beiträge bis zur Beitragsordnung), § 61b bis § 61d (Unionsrecht, Verweise, Datenverarbeitung), § 62 und die übrigen
  Absätze des § 62a (Inkrafttreten; die Stichtage stehen bei den Funktionen der anderen Module).
* Die Landesausführungsgesetze zu § 56.
* @nicht-modelliert 10010804/p61/abs2: Beiträge bis zur Beitragsordnung.
* @nicht-modelliert 10010804/p62a: Inkrafttreten der Novellen; modelliert ist nur Abs 6 Z 4 Satz 2.
* § 56 Abs 1 Satz 1 (Praxen sind keine Krankenanstalten) und Abs 4 Satz 1 (regelmäßige Überprüfung durch den Amtsarzt) sind
  nicht gerechnet.

-/

-- Modultabelle: §§ 55, 56, 61, 61a, 62a Abs 6 HebG | `ueber_fuenf_betten_unzulaessig`, `verfahren14_am_30_juni_2008`

namespace AustrianLawLean.HebG.Uebergang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-! ## § 56: Hebammenpraxen -/

/-- § 56 Abs 1 und 3: Braucht Errichtung und Betrieb einer Hebammenpraxis eine Bewilligung der Landesregierung? Nicht, wer die
Praxis nach Abs 3 mit der alten Bewilligung der Bezirksverwaltungsbehörde (§ 6 Hebammen-Dienstordnung) weiterführt.
@key 10010804/p56/t1
@key 10010804/p56/abs3 -/
def bewilligungDerLandesregierungNoetig (stichtag : Datum) (altbewilligungWeitergefuehrt : Bool) : Option Bool :=
  abStichtag ⟨1994, 4, 29⟩ stichtag (!altbewilligungWeitergefuehrt)

example : bewilligungDerLandesregierungNoetig ⟨2026, 12, 29⟩ false = some true := by decide +kernel
example : bewilligungDerLandesregierungNoetig ⟨2026, 12, 29⟩ true = some false := by decide +kernel
example : bewilligungDerLandesregierungNoetig ⟨1994, 4, 28⟩ false = none := by decide +kernel

/-- § 56 Abs 2: Mit so vielen Betten: `nein` über fünf, sonst `offen` (das Landesrecht kann weniger zulassen).
@key 10010804/p56/abs2 -/
def bettenzahlImRahmen (stichtag : Datum) (betten : Nat) : Option Wertung :=
  abStichtag ⟨1994, 4, 29⟩ stichtag (if 5 < betten then .nein else .offen)

/-- § 56 Abs 2: Mehr als fünf Betten liegen nie im Rahmen. -/
theorem ueber_fuenf_betten_unzulaessig (s : Datum) (n : Nat) (hs : Datum.lt s ⟨1994, 4, 29⟩ = false) (h : 5 < n) :
    bettenzahlImRahmen s n = some .nein := by
  simp [bettenzahlImRahmen, abStichtag, hs, h]

example : bettenzahlImRahmen ⟨2026, 12, 29⟩ 6 = some .nein :=
  ueber_fuenf_betten_unzulaessig _ _ (by decide +kernel) (by decide)
example : bettenzahlImRahmen ⟨2026, 12, 29⟩ 5 = some .offen := by decide +kernel

/-- § 56 Abs 4: Ist die Bewilligung zurückzunehmen? Nur nach einem Auftrag, die festgestellten Mängel binnen angemessener Frist zu
beheben, und wenn sie nicht fristgerecht behoben wurden.
@key 10010804/p56/abs4 -/
def bewilligungZurueckzunehmen (stichtag : Datum) (maengel : Wertung) (behebungAufgetragen : Bool)
    (fristgerechtBehoben : Wertung) : Option Wertung :=
  abStichtag ⟨1994, 4, 29⟩ stichtag
    (if behebungAufgetragen then Wertung.und maengel fristgerechtBehoben.nicht else .nein)

/-- § 56 Abs 4: Wer fristgerecht behoben hat, verliert die Bewilligung nicht. -/
theorem behobene_maengel_keine_ruecknahme (s : Datum) (m : Wertung) (a : Bool) (hs : Datum.lt s ⟨1994, 4, 29⟩ = false) :
    bewilligungZurueckzunehmen s m a .ja = some .nein := by
  cases a <;> cases m <;> simp [bewilligungZurueckzunehmen, abStichtag, hs, Wertung.und, Wertung.nicht]

example : bewilligungZurueckzunehmen ⟨2026, 12, 29⟩ .ja true .nein = some .ja := by decide +kernel
example : bewilligungZurueckzunehmen ⟨2026, 12, 29⟩ .ja false .nein = some .nein := by decide +kernel
example : bewilligungZurueckzunehmen ⟨2026, 12, 29⟩ .ja true .offen = some .offen := by decide +kernel
example : bewilligungZurueckzunehmen ⟨2026, 12, 29⟩ .ja true .ja = some .nein :=
  behobene_maengel_keine_ruecknahme _ _ _ (by decide +kernel)

/-! ## § 55: Ausbildungen nach dem Hebammengesetz 1963 -/

/-- § 55 Satz 2: Eine nach dem Hebammengesetz 1963 begonnene, bei Inkrafttreten (29. April 1994) nicht abgeschlossene Ausbildung ist
nach den bisherigen Bestimmungen fortzusetzen und abzuschließen. `abschluss = none`: noch nicht abgeschlossen.
@key 10010804/p55 -/
def nachAltemAusbildungsrecht (nach1963Begonnen : Bool) (abschluss : Option Datum) : Bool :=
  nach1963Begonnen && (match abschluss with
    | none => true
    | some a => !Datum.lt a ⟨1994, 4, 29⟩)

example : nachAltemAusbildungsrecht true none = true := by decide +kernel
example : nachAltemAusbildungsrecht true (some ⟨1994, 4, 28⟩) = false := by decide +kernel
example : nachAltemAusbildungsrecht true (some ⟨1994, 4, 29⟩) = true := by decide +kernel
example : nachAltemAusbildungsrecht true (some ⟨1995, 6, 30⟩) = true := by decide +kernel
example : nachAltemAusbildungsrecht false none = false := by decide +kernel

/-- § 55 Satz 1: Die Hebammen-Ausbildungsordnung 1971 gilt bis zum Ablauf des 31. Dezember 1996 als Gesetz.
@key 10010804/p55 -/
def ausbildungsordnung1971Gilt (stichtag : Datum) : Option Bool :=
  abStichtag ⟨1994, 4, 29⟩ stichtag (!Datum.lt ⟨1996, 12, 31⟩ stichtag)

example : ausbildungsordnung1971Gilt ⟨1996, 12, 31⟩ = some true := by decide +kernel
example : ausbildungsordnung1971Gilt ⟨1997, 1, 1⟩ = some false := by decide +kernel

/-! ## § 61 Abs 1: Vermögen der Landeshebammengremien -/

/-- § 61 Abs 1: 75 vH des Vermögens in Cent gehen an das Österreichische Hebammengremium. Eine Rundung nennt der Text nicht.
@key 10010804/p61/abs1 -/
def anteilBundesgremium (vermoegenCent : Nat) : Rat := (vermoegenCent : Rat) * 3 / 4

example : anteilBundesgremium 400000 = 300000 := by decide +kernel
example : anteilBundesgremium 1 = 3 / 4 := by decide +kernel

/-! ## § 61a: anhängige Verfahren -/

/-- § 61a Abs 1: War ein Verfahren nach § 12 ‚zum 1. Jänner 2003‘ anhängig, gilt die frühere Rechtslage. Antrag oder Erledigung
genau an diesem Tag lässt das Modell offen (*Lesart*). `erledigt = none`: noch nicht erledigt.
@key 10010804/p61a/abs1 -/
def verfahren12NachAltemRecht (eingebracht : Datum) (erledigt : Option Datum) : Wertung :=
  let d : Datum := ⟨2003, 1, 1⟩
  if Datum.lt d eingebracht then .nein
  else match erledigt with
    | some e => if Datum.lt e d then .nein else if e = d ∨ eingebracht = d then .offen else .ja
    | none => if eingebracht = d then .offen else .ja

example : verfahren12NachAltemRecht ⟨2002, 12, 31⟩ none = .ja := by decide +kernel
example : verfahren12NachAltemRecht ⟨2002, 12, 31⟩ (some ⟨2002, 12, 31⟩) = .nein := by decide +kernel
example : verfahren12NachAltemRecht ⟨2002, 12, 31⟩ (some ⟨2003, 1, 1⟩) = .offen := by decide +kernel
example : verfahren12NachAltemRecht ⟨2002, 12, 31⟩ (some ⟨2003, 1, 2⟩) = .ja := by decide +kernel
example : verfahren12NachAltemRecht ⟨2003, 1, 1⟩ none = .offen := by decide +kernel
example : verfahren12NachAltemRecht ⟨2003, 1, 2⟩ none = .nein := by decide +kernel

/-- § 61a Abs 2: War ein Verfahren nach §§ 14, 14a ‚zum Ablauf des 30. Juni 2008‘ anhängig (also noch nicht erledigt, nachdem dieser
Tag abgelaufen war), gilt die frühere Rechtslage.
@key 10010804/p61a/abs2 -/
def verfahren14NachAltemRecht (eingebracht : Datum) (erledigt : Option Datum) : Bool :=
  !Datum.lt ⟨2008, 6, 30⟩ eingebracht && (match erledigt with
    | none => true
    | some e => Datum.lt ⟨2008, 6, 30⟩ e)

/-- § 61a Abs 2: Wird am 30. Juni 2008 erledigt, ist das Verfahren nicht mehr anhängig; ab dem 1. Juli erledigt, war es das. -/
theorem verfahren14_am_30_juni_2008 (b : Datum) (h : Datum.lt ⟨2008, 6, 30⟩ b = false) :
    verfahren14NachAltemRecht b (some ⟨2008, 6, 30⟩) = false ∧ verfahren14NachAltemRecht b (some ⟨2008, 7, 1⟩) = true := by
  unfold verfahren14NachAltemRecht
  rw [h]
  decide +kernel

example : verfahren14NachAltemRecht ⟨2008, 6, 30⟩ none = true := by decide +kernel
example : verfahren14NachAltemRecht ⟨2008, 7, 1⟩ none = false := by decide +kernel
example : verfahren14NachAltemRecht ⟨2007, 1, 1⟩ (some ⟨2008, 6, 30⟩) = false :=
  (verfahren14_am_30_juni_2008 _ (by decide +kernel)).1

/-- § 61a Abs 3: Eine bei der Nostrifikation vorgeschriebene Ergänzungsausbildung ist bis spätestens 31. Dezember 2010
abzuschließen.
@key 10010804/p61a/abs3 -/
def ergaenzungsausbildungRechtzeitig (abschluss : Datum) : Bool := !Datum.lt ⟨2010, 12, 31⟩ abschluss

example : ergaenzungsausbildungRechtzeitig ⟨2010, 12, 31⟩ = true := by decide +kernel
example : ergaenzungsausbildungRechtzeitig ⟨2011, 1, 1⟩ = false := by decide +kernel

/-! ## § 62a Abs 6 Z 4: Ausbildungen an Hebammenakademien -/

/-- § 62a Abs 6 Z 4: Vor dem Ablauf des Tages der Kundmachung des BGBl. I Nr. 197/2013 (*Lesart*: 26. September 2013) begonnene
Akademieausbildungen sind nach den bis dahin geltenden Bestimmungen fortzusetzen und abzuschließen. Gilt nur für noch laufende
Ausbildungen: Ein Abschluss ist keine Eingabe.
@key 10010804/p62a/abs6/z4/satz2 -/
def akademieAusbildungNachAltemRecht (beginn : Datum) : Bool := !Datum.lt ⟨2013, 9, 26⟩ beginn

example : akademieAusbildungNachAltemRecht ⟨2013, 9, 26⟩ = true := by decide +kernel
example : akademieAusbildungNachAltemRecht ⟨2013, 9, 27⟩ = false := by decide +kernel

end AustrianLawLean.HebG.Uebergang
