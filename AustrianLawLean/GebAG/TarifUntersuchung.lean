import AustrianLawLean.GebAG.Sachverstaendige
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Tarife der Sachverständigen: gemeinsame Regeln und chemische Untersuchungen (§§ 47, 49 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer `10002337`), geltende Fassung am 31. Dezember 2026. § 47 (`NOR40021686`), § 49
(`NOR12037758`), § 66 (`NOR12030152`). Beträge ab 1. 1. 2024: Verordnung BGBl. II Nr. 430/2023 (§ 1 `NOR40259332`, § 2 `NOR40259333`); ihre Werte stehen als
Anmerkungen des RIS beim Gesetzestext.

Zitate:
* **§ 49 Abs 1 GebAG:** „Wird von einem in den §§ 43 bis 48 erfaßten Sachverständigen eine Leistung erbracht, die in diesen Bestimmungen nicht
  angeführt ist, aber wegen ihrer Ähnlichkeit mit den dort angeführten Leistungen ihnen gleichgehalten werden kann, so ist sie mit der für die
  nächstähnliche Leistung vorgesehenen Gebühr zu entlohnen.“
* **§ 49 Abs 2 GebAG:** „Die §§ 43 bis 48 und der Abs. 1 gelten nicht, wenn es sich um eine wissenschaftliche Leistung handelt. In diesem Fall
  ist die Bestimmung der Gebühr in der vollen Höhe der außergerichtlichen Einkünfte (§ 34 Abs. 1) zulässig.“
* **§ 49 Abs 3 GebAG:** „Stammen in den Fällen der §§ 43 bis 48 Befund und Gutachten von verschiedenen Sachverständigen, so gebühren“ dem, der den
  Befund aufgenommen hat, drei Viertel, dem, der das Gutachten abgegeben hat, „wenn eine eingehende wissenschaftliche Begründung notwendig ist,
  drei Viertel“, „sonst die Hälfte der für Befund und Gutachten festgesetzten Gesamtgebühr“.
* **§ 66 GebAG:** „Dieses Bundesgesetz ist auf schriftliche Auskünfte, Befunde und Gutachten von Behörden (Ämtern und Anstalten) an
  Strafgerichte nicht anzuwenden.“
* **§ 47 Abs 2 GebAG:** „Dem Sachverständigen gebührt in den Fällen des Abs. 1 Z 1 bis 5 für jedes quantitativ ermittelte Gift ein Zuschlag in
  der Höhe der halben Gebühr. Müssen verschiedene Organgruppen oder Organteile getrennt untersucht werden, und ist die Notwendigkeit der
  getrennten Untersuchung wissenschaftlich nachgewiesen, so gebührt für jede getrennte Untersuchung die volle Gebühr; das gleiche gilt, wenn ein
  Gegenstand der Reihe nach auf verschiedene Gruppen von Giften untersucht werden muß.“
* **§ 47 Abs 3 GebAG:** „Der Abs. 1 ist auf pharmakologische und pharmakognostische Untersuchungen nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`stichtag` ist in diesem Modul der Tag, an dem die Tätigkeit begonnen wurde.

Gelesen: §§ 69 und 69a GebAG, § 2 der Verordnung BGBl. II Nr. 430/2023 (`NOR40259333`). Die Beträge der Verordnung gelten für Tätigkeiten, die
nach ihrem Inkrafttreten begonnen wurden; für frühere Tätigkeiten liefern die Funktionen `none` bzw. `nichtErfasst`. § 49 gilt in dieser
Fassung seit 1. 1. 1995, § 47 seit 1. 1. 2002. Frühjahr 2020: Keine Funktion hier rechnet eine Frist.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (`ris.py judikatur "GebAG §47"` und `"GebAG §49"`, Justiz: zu § 47 kein Rechtssatz, zu § 49 sechs; beim VwGH zu
§ 47 nicht abgefragt).

* RS0125844 (OGH 12Os22/10t, 6. 5. 2010, `ECLI:AT:OGH0002:2010:RS0125844`): Psychodiagnostische Testverfahren eines psychiatrischen
  Sachverständigen sind seit der Änderung der Ausbildungsordnung »nach § 49 Abs 1 GebAG gesondert zu vergüten«.
* RS0122913 (OGH 14Os128/07s, 18. 12. 2007, `ECLI:AT:OGH0002:2007:RS0122913`): Auch wenn bei ‚Alkoholisierungsgutachten‘, wie der
  Beschwerdeführer vorbrachte, meist nur befragt wird, ist eine sinngemäße Anwendung des § 43 iSd § 49 nicht ausgeschlossen.
* RL0000089 (OLG Linz 7Bs200/10a): Ein Aktengutachten ohne körperliche Untersuchung ist nicht schon eine Teilleistung nach § 49 Abs 3.
* RSA0000048 (LG Salzburg 54R61/07w): Mehrere Gutachten nach nur einer Untersuchung werden »analog zu § 49 Abs. 3 Z 2 GebAG« entlohnt. Das
  Modell überträgt das nicht (**Analogie**).
* Nicht ausgewertet: RS0059385 (besonders ausführliche Begründung) und RW0000335 (OLG Wien: nur Befund, drei Viertel, wie § 49 Abs 3 Z 1).

## Befunde

* Stammen Befund und Gutachten von zwei Sachverständigen, kostet das zusammen die Hälfte oder ein Viertel mehr als bei einem
  (`gebag_teilung_teurer`).

## Nicht modelliert

* Die Subsidiarität des § 47 Abs 1 (die Posten gelten nur, soweit die Untersuchung nicht von anderen Tarifposten erfaßt ist): Wer `chemie`
  aufruft, hat das geprüft.
* Mehrere Sachverständige zu einer Amtshandlung haben je die volle Gebühr (§ 25 Abs 2); die Verdoppelung bei Überprüfung eines Gutachtens steht
  in `AustrianLawLean.GebAG.Sachverstaendige.ueberpruefungsGebuehr` (§ 37 Abs 1).
* Die Rundung nach § 39 Abs 2 (erst am Gebührenbetrag im Ganzen) und die Bestimmung der Gebühr bei wissenschaftlicher Leistung
  (`AustrianLawLean.GebAG.Sachverstaendige.satzZulaessig`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47 und 49 GebAG: chemische Untersuchungen, nächstähnliche Leistung, wissenschaftliche Leistung, getrennter Befund | `gebag_teilung_teurer`, `tarif_nur_ohne_wissenschaft`

namespace AustrianLawLean.GebAG.TarifUntersuchung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.GebAG.Sachverstaendige (Verfahrensart inkraftBetraege nachTarif beispielZivil)

/-! ## Grundbetrag und Verordnung -/

/-- Der Zuschlag von 45 vH der Verordnung BGBl. II Nr. 430/2023 (§ 1 Abs 1) auf den zuletzt festgesetzten Betrag in Cent, kaufmännisch auf volle
10 Cent (§ 64 GebAG). -/
def mitZuschlag (grundCent : Nat) : Nat := (grundCent * 145 + 500) / 1000 * 10

/-- Die Beträge ab 2024 gelten nur für Tätigkeiten, die ab dem 1. 1. 2024 begonnen wurden. -/
def ab2024 (stichtag : Tag) (cent : Nat) : Option Nat := if stichtag < inkraftBetraege then none else some cent

theorem ab2024_seit (stichtag : Tag) (h : inkraftBetraege ≤ stichtag) (c : Nat) : ab2024 stichtag c = some c := by
  simp [ab2024, Nat.not_lt.mpr h]

/-! ## Ergebnis mit offenem Ausgang -/

/-- Gebühr, wo eine Wertung oder die Wahl eines Postens mitspielt. -/
inductive Gebuehr where
  /-- Betrag in der Einheit der Funktion (Cent, bei `gutachtenViertelcent` Viertelcent). -/
  | betrag (n : Nat)
  | offen
  /-- Tätigkeit vor dem 1. 1. 2024. -/
  | nichtErfasst
  /-- Dieser Posten bzw. diese Abrechnung steht nicht zu. -/
  | keinPosten
  deriving DecidableEq, Repr

namespace Gebuehr

instance : Verfeinerbar Gebuehr := Verfeinerbar.flach .offen

/-- Rechnet auf dem Betrag weiter; die anderen Ausgänge bleiben. -/
def map (f : Nat → Nat) : Gebuehr → Gebuehr
  | .betrag n => .betrag (f n)
  | g => g

/-- Betrag ab 2024, sonst `nichtErfasst`. -/
def ab2024 (stichtag : Tag) (cent : Nat) : Gebuehr := if stichtag < inkraftBetraege then .nichtErfasst else .betrag cent

theorem ab2024_seit (stichtag : Tag) (h : inkraftBetraege ≤ stichtag) (c : Nat) : ab2024 stichtag c = .betrag c := by
  simp [ab2024, Nat.not_lt.mpr h]

end Gebuehr

/-- Eine Funktion einer Wertung in einen flachen Ergebnistyp ist monoton, wenn sie bei `offen` offen ist oder dort schon feststeht. -/
theorem flach_monoton {β : Type} (o : β) (f : Wertung → β) (h : f .offen = o ∨ (f .ja = f .offen ∧ f .nein = f .offen)) :
    @Monoton Wertung β _ (Verfeinerbar.flach o) f := by
  intro a b hab
  rcases hab with rfl | rfl
  · rcases h with h | ⟨hj, hn⟩
    · exact Or.inl h
    · cases b
      · exact Or.inr hj.symm
      · exact Or.inr hn.symm
      · exact Or.inr rfl
  · exact Or.inr rfl

/-! ## § 34 Abs 2 und § 49 Abs 2: Tarif oder freie Bemessung -/

/-- Wonach sich die Gebühr für Mühewaltung richtet. -/
inductive Bemessung where
  /-- Nach den Tarifen der §§ 43 bis 48 und 51. -/
  | tarif
  /-- Nach den außergerichtlichen Einkünften (§ 34 Abs 1). -/
  | freieBemessung
  | offen
  /-- § 66: Auskunft, Befund oder Gutachten einer Behörde an ein Strafgericht; das GebAG gilt nicht. -/
  | nichtAnwendbar
  /-- Tätigkeit vor dem 1. 1. 2024. -/
  | nichtErfasst
  deriving DecidableEq, Repr

instance : Verfeinerbar Bemessung := Verfeinerbar.flach .offen

/-- **§ 66 und § 34 Abs 2 mit § 49 Abs 2:** Gar kein Anspruch nach dem GebAG für schriftliche Auskünfte, Befunde und Gutachten von Behörden
an Strafgerichte; sonst Tarife nur in den Verfahren des § 34 Abs 2. § 49 Abs 2 nimmt wissenschaftliche Leistungen nur von den §§ 43 bis 48
aus, nicht vom Schätzungstarif des § 51 (`schaetzungNach51`; die Bewertung nach § 48 Z 3 ist damit nicht gemeint). Bei einer
wissenschaftlichen Leistung (`freieBemessung`) gilt die volle Höhe der außergerichtlichen Einkünfte; der Abschlag des § 34 Abs 2 Satz 2 gilt dann nicht. Steht fest, dass das Verfahren nicht dazugehört, kommt es auf die
Wissenschaftlichkeit nicht an.

@key 10002337/p49/abs2
@key 10002337/p66 -/
def bemessung (stichtag : Tag) (v : Verfahrensart) (schriftlichVonBehoerdeAnStrafgericht schaetzungNach51 : Bool) (wissenschaftlich : Wertung) :
    Bemessung :=
  if stichtag < inkraftBetraege then .nichtErfasst
  else if schriftlichVonBehoerdeAnStrafgericht && v.strafsache then .nichtAnwendbar
  else match nachTarif stichtag v with
    | none => .nichtErfasst
    | some false => .freieBemessung
    | some true =>
      if schaetzungNach51 then .tarif
      else match wissenschaftlich with
        | .ja => .freieBemessung
        | .nein => .tarif
        | .offen => .offen

/-- Ein Tarif der §§ 43 bis 48 gilt nur, wenn die Leistung nicht wissenschaftlich ist. -/
theorem tarif_nur_ohne_wissenschaft (t : Tag) (v : Verfahrensart) (b : Bool) (w : Wertung) (h : bemessung t v b false w = .tarif) :
    w = .nein := by
  unfold bemessung at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · cases h
      · cases w <;> simp at h ⊢

theorem gebag_bemessung_monoton (t : Tag) (v : Verfahrensart) (b s : Bool) : Monoton (fun w : Wertung => bemessung t v b s w) := by
  apply flach_monoton
  unfold bemessung
  split
  · exact Or.inr ⟨rfl, rfl⟩
  · split
    · exact Or.inr ⟨rfl, rfl⟩
    · split
      · exact Or.inr ⟨rfl, rfl⟩
      · exact Or.inr ⟨rfl, rfl⟩
      · cases s
        · exact Or.inl rfl
        · exact Or.inr ⟨rfl, rfl⟩

/-- Ein Strafverfahren im Februar 2026. -/
def beispielStraf : Verfahrensart := { beispielZivil with strafsache := true }

example : bemessung (tagNr 2026 2 1) beispielStraf false false .nein = .tarif ∧
    bemessung (tagNr 2026 2 1) beispielStraf false false .ja = .freieBemessung ∧
    bemessung (tagNr 2026 2 1) beispielStraf false true .ja = .tarif ∧
    bemessung (tagNr 2026 2 1) beispielStraf false false .offen = .offen ∧
    bemessung (tagNr 2026 2 1) beispielZivil false false .offen = .freieBemessung ∧
    bemessung (tagNr 2026 2 1) beispielStraf true false .nein = .nichtAnwendbar ∧
    bemessung (tagNr 2026 2 1) beispielZivil true false .nein = .freieBemessung ∧
    bemessung (tagNr 2023 12 31) beispielStraf false false .nein = .nichtErfasst := by decide

example : Wertung.nein = .nein :=
  tarif_nur_ohne_wissenschaft (tagNr 2026 2 1) beispielStraf false .nein (by decide)

/-! ## § 49 Abs 1: nächstähnliche Leistung -/

/-- Entlohnung einer im Tarif nicht angeführten Leistung. -/
inductive Aehnlich where
  | mitTarif (cent : Nat)
  /-- Nicht gleichzuhalten: kein Tarifbetrag aus § 49 Abs 1. -/
  | nichtTarifiert
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Aehnlich := Verfeinerbar.flach .offen

/-- **§ 49 Abs 1:** Kann die Leistung wegen ihrer Ähnlichkeit gleichgehalten werden, gilt die Gebühr der nächstähnlichen.

@key 10002337/p49/abs1 -/
def nichtAngefuehrt (gleichzuhalten : Wertung) (naechstaehnlichCent : Nat) : Aehnlich :=
  match gleichzuhalten with
  | .ja => .mitTarif naechstaehnlichCent
  | .nein => .nichtTarifiert
  | .offen => .offen

example : nichtAngefuehrt .ja 5760 = .mitTarif 5760 ∧ nichtAngefuehrt .nein 5760 = .nichtTarifiert ∧ nichtAngefuehrt .offen 5760 = .offen := by
  decide

theorem nichtAngefuehrt_monoton (c : Nat) : Monoton (fun w : Wertung => nichtAngefuehrt w c) :=
  flach_monoton _ _ (Or.inl rfl)

/-! ## § 49 Abs 3: Befund und Gutachten von verschiedenen Sachverständigen -/

/-- **§ 49 Abs 3 Z 1:** Anteil des Befundaufnehmers in Viertelcent: drei Viertel der Gesamtgebühr.

@key 10002337/p49/abs3/z1 -/
def befundViertelcent (gesamtCent : Nat) : Nat := 3 * gesamtCent

/-- **§ 49 Abs 3 Z 2:** Anteil des Gutachters in Viertelcent: drei Viertel, wenn eine eingehende wissenschaftliche Begründung notwendig ist,
sonst die Hälfte; `offen`, wenn das offen ist.

@key 10002337/p49/abs3/z2 -/
def gutachtenViertelcent (gesamtCent : Nat) : Wertung → Gebuehr
  | .ja => .betrag (3 * gesamtCent)
  | .nein => .betrag (2 * gesamtCent)
  | .offen => .offen

theorem gutachtenViertelcent_monoton (g : Nat) : Monoton (gutachtenViertelcent g) := flach_monoton _ _ (Or.inl rfl)

/-- **Zwei statt einer:** Zusammen sind es mehr als die Gesamtgebühr, nämlich sechs oder fünf statt vier Viertel.

@key 10002337/p49/abs3/satz1 -/
theorem gebag_teilung_teurer (g : Nat) (hg : 0 < g) (w : Wertung) (a : Nat) (h : gutachtenViertelcent g w = .betrag a) :
    4 * g < befundViertelcent g + a := by
  cases w <;> simp [gutachtenViertelcent] at h <;> simp [befundViertelcent] <;> omega

example : 4 * 5760 < befundViertelcent 5760 + 11520 := gebag_teilung_teurer 5760 (by decide) .nein 11520 (by decide)

example : gutachtenViertelcent 4390 .ja = .betrag 13170 ∧ gutachtenViertelcent 4390 .offen = .offen ∧ befundViertelcent 4390 = 13170 := by decide

/-! ## § 47: chemische Untersuchungen -/

/-- Die Tarifposten des § 47 Abs 1. -/
inductive Chemie where
  | leicheFluechtig | leicheMetall | leichePflanzen
  | blutFluechtig | blutMetall | blutPflanzen
  | arzneienUndGeraete | einfacheKoerper | gemische
  | einfach | aufwendig
  deriving DecidableEq, Repr

namespace Chemie

/-- Der Betrag nach der Verordnung von 2007 in Cent. -/
def grund : Chemie → Nat
  | leicheFluechtig => 4890 | leicheMetall => 7310 | leichePflanzen => 8810
  | blutFluechtig => 3030 | blutMetall => 4330 | blutPflanzen => 5830
  | arzneienUndGeraete => 5830 | einfacheKoerper => 3030 | gemische => 5830
  | einfach => 1670 | aufwendig => 3210

/-- Der Betrag ab 1. 1. 2024 in Cent. -/
def cent : Chemie → Nat
  | leicheFluechtig => 7090 | leicheMetall => 10600 | leichePflanzen => 12770
  | blutFluechtig => 4390 | blutMetall => 6280 | blutPflanzen => 8450
  | arzneienUndGeraete => 8450 | einfacheKoerper => 4390 | gemische => 8450
  | einfach => 2420 | aufwendig => 4650

/-- Die Zahlen 1 bis 5 des Abs 1 (Z 6 ist die letzte). -/
def mitZuschlagFaehig : Chemie → Bool
  | einfach | aufwendig => false
  | _ => true

/-- Jeder Betrag ab 2024 ist der Betrag von 2007 mit 45 vH Zuschlag. -/
theorem gebag_tarifuntersuchung_cent_eq (p : Chemie) : p.cent = AustrianLawLean.GebAG.TarifUntersuchung.mitZuschlag p.grund := by cases p <;> decide

end Chemie

/-- Die Lage bei einer chemischen Untersuchung. -/
structure ChemieLage where
  position : Chemie
  /-- § 47 Abs 3: pharmakologische oder pharmakognostische Untersuchung. -/
  pharmakologisch : Bool
  /-- Quantitativ ermittelte Gifte. -/
  quantitativeGifte : Nat
  /-- Zahl der Untersuchungen desselben Gegenstands. -/
  untersuchungen : Nat
  /-- Abs 2 Satz 2 erster Fall: Getrennte Untersuchung verschiedener Organgruppen oder -teile ist notwendig und wissenschaftlich nachgewiesen. -/
  trennungNachgewiesen : Wertung := .offen
  /-- Abs 2 Satz 2 zweiter Fall: der Reihe nach auf verschiedene Gruppen von Giften. -/
  nachGiftgruppen : Bool

/-- Wie oft die Gebühr anfällt (§ 47 Abs 2 Satz 2); `none`, wenn die Notwendigkeit der getrennten Untersuchung offen ist. -/
def chemieZahl (untersuchungen : Nat) (nachGiftgruppen : Bool) (trennung : Wertung) : Option Nat :=
  if untersuchungen = 1 then some 1
  else if nachGiftgruppen then some untersuchungen
  else match trennung with
    | .ja => some untersuchungen
    | .nein => some 1
    | .offen => none

/-- **§ 47:** Gebühr für Mühewaltung. `keinPosten` bei pharmakologischen Untersuchungen oder null Untersuchungen, `offen` bei offener Frage der
getrennten Untersuchung. Der Zuschlag je quantitativ ermitteltem Gift (halbe Gebühr) gilt nur in den Z 1 bis 5 (**Lesart:** er bemisst sich
nach der einfachen Gebühr, nicht nach der Summe mehrerer Untersuchungen; `gift_zuschlag_einfach`).

@key 10002337/p47/abs1
@key 10002337/p47/abs2
@key 10002337/p47/abs3/satz1 -/
def chemie (stichtag : Tag) (l : ChemieLage) : Gebuehr :=
  if stichtag < inkraftBetraege then .nichtErfasst
  else if l.pharmakologisch then .keinPosten
  else if l.untersuchungen = 0 then .keinPosten
  else match chemieZahl l.untersuchungen l.nachGiftgruppen l.trennungNachgewiesen with
    | none => .offen
    | some n =>
      .betrag (n * l.position.cent + if l.position.mitZuschlagFaehig then l.quantitativeGifte * (l.position.cent / 2) else 0)

theorem chemie_monoton (t : Tag) (l : ChemieLage) : Monoton (fun w : Wertung => chemie t { l with trennungNachgewiesen := w }) := by
  apply flach_monoton
  by_cases h1 : t < inkraftBetraege
  · exact Or.inr (by simp [chemie, h1])
  cases h2 : l.pharmakologisch
  case true => exact Or.inr (by simp [chemie, h1])
  by_cases h3 : l.untersuchungen = 0
  · exact Or.inr (by simp [chemie, h1, h3])
  by_cases h4 : l.untersuchungen = 1
  · exact Or.inr (by simp [chemie, chemieZahl, h1, h4])
  cases h5 : l.nachGiftgruppen
  · exact Or.inl (by simp [chemie, chemieZahl, h1, h3, h4])
  · exact Or.inr (by simp [chemie, chemieZahl, h1, h3, h4])

/-- Eine Blutuntersuchung auf Metallgifte. -/
def beispielChemie : ChemieLage := ⟨.blutMetall, false, 0, 1, .offen, false⟩

example : chemie (tagNr 2026 2 1) beispielChemie = .betrag 6280 ∧
    chemie (tagNr 2026 2 1) { beispielChemie with quantitativeGifte := 2 } = .betrag 12560 ∧
    chemie (tagNr 2026 2 1) { beispielChemie with position := .aufwendig, quantitativeGifte := 2 } = .betrag 4650 ∧
    chemie (tagNr 2026 2 1) { beispielChemie with untersuchungen := 3, trennungNachgewiesen := .ja } = .betrag 18840 ∧
    chemie (tagNr 2026 2 1) { beispielChemie with untersuchungen := 3, trennungNachgewiesen := .nein } = .betrag 6280 ∧
    chemie (tagNr 2026 2 1) { beispielChemie with untersuchungen := 3 } = .offen ∧
    chemie (tagNr 2026 2 1) { beispielChemie with untersuchungen := 3, nachGiftgruppen := true } = .betrag 18840 ∧
    chemie (tagNr 2026 2 1) { beispielChemie with pharmakologisch := true } = .keinPosten ∧
    chemie (tagNr 2026 2 1) { beispielChemie with untersuchungen := 0 } = .keinPosten ∧
    chemie (tagNr 2023 12 31) beispielChemie = .nichtErfasst ∧ chemie (tagNr 2024 1 1) beispielChemie = .betrag 6280 := by decide

/-- **Die Lesart zum Giftzuschlag:** Bei drei getrennten Untersuchungen und zwei Giften gibt das Modell 251,20 Euro. Bemäße sich der halbe
Zuschlag je Gift nach der Summe der drei Gebühren, wären es 376,80 Euro. -/
theorem gift_zuschlag_einfach :
    chemie (tagNr 2026 2 1) { beispielChemie with untersuchungen := 3, quantitativeGifte := 2, nachGiftgruppen := true } = .betrag 25120 ∧
    3 * Chemie.blutMetall.cent + 2 * (3 * Chemie.blutMetall.cent / 2) = 37680 := by decide

/-- **Jedes quantitativ ermittelte Gift** erhöht die Gebühr in den Z 1 bis 5 um die halbe Gebühr. -/
theorem je_gift (t : Tag) (h : inkraftBetraege ≤ t) (p : Chemie) (hp : p.mitZuschlagFaehig = true) (q : Nat) (w : Wertung) (b : Bool) :
    chemie t ⟨p, false, q + 1, 1, w, b⟩ = (chemie t ⟨p, false, q, 1, w, b⟩).map (· + p.cent / 2) := by
  simp [chemie, chemieZahl, Gebuehr.map, hp, Nat.not_lt.mpr h, Nat.succ_mul]
  omega

example : chemie (tagNr 2026 2 1) ⟨.blutMetall, false, 2, 1, .offen, false⟩
    = (chemie (tagNr 2026 2 1) ⟨.blutMetall, false, 1, 1, .offen, false⟩).map (· + 3140) :=
  je_gift (tagNr 2026 2 1) (by decide) .blutMetall rfl 1 .offen false

end AustrianLawLean.GebAG.TarifUntersuchung
