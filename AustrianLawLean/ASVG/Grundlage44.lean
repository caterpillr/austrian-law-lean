import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# ASVG: Allgemeine Beitragsgrundlage, Trinkgeld und Sachbezüge (§§ 44, 47, 48, 50, 50a ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 44 (`NOR40272322`),
§ 47 (`NOR40124925`), § 48 (`NOR40188742`), § 50 (`NOR40174278`), § 50a (`NOR40259105`). Die Fassung des § 44 ab 1. 1. 2027
(BGBl. I Nr. 62/2026) ist nur in `notstandshilfeProzent` berücksichtigt.

Zitate:
* **§ 44 Abs 3 Satz 1 und 3 ASVG:** „diese Trinkgelder der Bemessung der Beiträge pauschaliert zugrunde zu legen sind.“ und
  „Die festgelegten Pauschalbeträge sind Maximalbeträge und sind jährlich, erstmals mit 1. Jänner 2029, mit der Aufwertungszahl
  zu vervielfachen.“
* **§ 44 Abs 5:** „Die allgemeine Beitragsgrundlage erhöht sich um den Betrag der auf den Versicherten entfallenden Beiträge“.
* **§ 47 lit a:** „einer Arbeitsunterbrechung ohne Entgeltzahlung im Sinne des § 11 Abs. 3 lit. a bis c und e der Betrag, der auf
  den der Dauer einer solchen Arbeitsunterbrechung entsprechenden Zeitabschnitt unmittelbar vor der Unterbrechung entfiel“.
* **§ 50 Abs 1:** „sind mit den um übliche Preisnachlässe verminderten üblichen Endpreisen des Abgabeortes anzusetzen.“
* **§ 50a Abs 2 Satz 1:** „in allen anderen Fällen (Abs. 1 Z 2 bis 4) der 30fache Betrag der Höchstbeitragsgrundlage nach
  § 45 Abs. 1.“

**Schlussbestimmung § 816 ASVG** (BGBl. I Nr. 77/2025): Die §§ 42 Abs 3 und 44 Abs 3 gelten seit 1. 1. 2026; die alten
Pauschalbeträge gelten bis zur Neufestsetzung weiter; die Feststellung der Beiträge auf die Trinkgelder über den alten
Pauschalbeträgen verjährt mit 1. 1. 2026, wenn bis 30. 9. 2026 neue Pauschalbeträge verlautbart wurden, nicht für Erwerbszweige
ohne Verlautbarung.

## Rechtsprechung

Alle zur früheren Fassung des § 44 Abs 3.
* VwGH 21. 9. 1993, 92/08/0064 (`ECLI:AT:VWGH:1993:1992080064.X01`): Ohne Rechtsanspruch auf Trinkgeld und ohne
  Pauschalierung zählen nur Trinkgelder, die auf Grund des Dienstverhältnisses im Beitragszeitraum von Dritten tatsächlich
  erhalten wurden; für Zeiten ohne Möglichkeit, Trinkgeld zu bekommen (Urlaub, Krankheit), dürfen keine angesetzt werden.
* derselbe Fall (`ECLI:AT:VWGH:1993:1992080064.X02`): Die Pauschalierung gilt nicht für Zeiten, in denen die versicherte Person
  mangels Anwesenheit kein Trinkgeld bekommen konnte (`pauschaleFuerZeitraum`).
* VwGH 25. 6. 2013, 2013/08/0085 (`ECLI:AT:VWGH:2013:2013080085.X02`): Von Dritten erstattete Provisionen mit
  Entgeltanspruch sind Entgelt, kein bloßes ‚freiwilliges‘ Trinkgeld.

Abgefragt am 28. 12. 2026: `ASVG §49` mit Suchwort ‚Trinkgeld‘, VwGH, fünf Treffer; `ASVG §44`, VwGH, 207 Treffer, nicht
ausgewertet.

## Spannungen

**Wortlaut:**
* § 44 Abs 1 Z 15a nennt 133 %, aber keine Rundung; das Modell rundet kaufmännisch auf Cent (§ 44 Abs 1 Satz 1 ‚auf Cent
  gerundete‘ ist der einzige Anhaltspunkt).

## Nicht modelliert

Die Ausbildungs- und Sonderfälle des § 44 Abs 1 Z 2 bis 11 außer den gerechneten, die Aufwertung der Beträge ab 2027, die
Pauschalbeträge selbst (vom Versicherungsträger verlautbart, nicht geladen), § 44 Abs 4 und 7.

## Stellen

@nicht-modelliert p44/abs1/satz2: Einleitung der Aufzählung
@nicht-modelliert p44/abs1/z2: Bezüge in Ausbildung und Entwicklungshilfe, Verweis auf die Bezüge des Trägers
@nicht-modelliert p44/abs1/z3: Erwerbseinkommen öffentlicher Verwalter, Tatfrage
@nicht-modelliert p44/abs1/z4: Verweis auf § 49 Abs 5
@nicht-modelliert p44/abs1/z5: Verweis auf das Lehrbeauftragtengesetz
@nicht-modelliert p44/abs1/z6: Bezüge nach § 4 Abs 1 Z 6, Tatfrage
@nicht-modelliert p44/abs1/z7: Bezüge nach dem Heeresgebührengesetz
@nicht-modelliert p44/abs1/z8: Verweis auf den Ausbildungsbeitrag
@nicht-modelliert p44/abs1/z8a: Verweis auf den Betrag nach § 5 Abs 2
@nicht-modelliert p44/abs1/z9: Verweis auf das Militärberufsförderungsgesetz
@nicht-modelliert p44/abs1/z10: Altersteilzeit, Grundlage vor Herabsetzung der Arbeitszeit ohne Rechnung
@nicht-modelliert p44/abs1/z11: Verweis auf den Ausbildungsbeitrag nach dem UniAbgG
@nicht-modelliert p44/abs1/z13/satz1: Einleitung der lit a bis d
@nicht-modelliert p44/abs1/z13/litc: Ruhen mit Urlaubsentschädigung, Jahresgrundlage nicht gerechnet
@nicht-modelliert p44/abs1/z13/litd: Übernimmt die Geldleistung
@nicht-modelliert p44/abs1/z17: Übernimmt das Übergangsgeld
@nicht-modelliert p44/abs1/z19: Übernimmt Pflegekarenzgeld und Zuschläge
@nicht-modelliert p44/abs1/z19a: Übernimmt den Familienzeitbonus
@nicht-modelliert p44/abs1/z19b: Verweis auf den Betrag nach § 5 Abs 2
@nicht-modelliert p44/abs1/z20: Übernimmt das Überbrückungsgeld
@nicht-modelliert p44/abs1/s1: Aufwertung, die Jahreswerte stehen in `heeresBetrag`
@nicht-modelliert p44/abs2: Beitragszeitraum mit 30 Tagen, im Modul Beitragsgrundlage angesetzt
@nicht-modelliert p44/abs3/satz2: Kriterien der Festsetzung
@nicht-modelliert p44/abs3/satz4: Verlautbarung im Internet
@nicht-modelliert p44/abs4: Ausnahme der Bezüge nach § 49 Abs 3 und 4 in Ausbildung, siehe das Modul Entgelt49
@nicht-modelliert p44/abs6/satz1: Einleitung der lit a bis c
@nicht-modelliert p44/abs6/s1: Aufwertung, die Jahreswerte stehen in `tagesArbeitsverdienst`
@nicht-modelliert p44/abs7/satz1: Zuordnung eingearbeiteten Entgelts, keine Rechnung
@nicht-modelliert p44/abs7/satz2: Durchrechnung, keine Rechnung
@nicht-modelliert p44/abs8/satz3: Anmerkung mit den Jahresbeträgen
@nicht-modelliert p47/t1/satz1: Einleitung der lit a bis c
@nicht-modelliert p48/t1/satz3: Anmerkung mit den Jahresbeträgen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 47, 48, 50, 50a ASVG, § 816 ASVG, VwGH 92/08/0064 | `asvg_trinkgeld_uebergang`, `asvg_beitragsgrundlage_sonderfaelle`

namespace AustrianLawLean.ASVG.Grundlage44

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 44 Abs 3 und § 816 Abs 2 ASVG: Welche Trinkgeldpauschale gilt? -/
inductive Pauschale where
  | alteFestsetzung
  | neueFestsetzung
  deriving DecidableEq, Repr

/-- Ab 1. 1. 2026 gilt die alte Festsetzung weiter, bis für den Erwerbszweig neu festgesetzt ist; davor ist die frühere Fassung
    nicht gerechnet (keine Angabe). Die zweite Eingabe ist der Tag, ab dem die neue Festsetzung gilt.
    @key p44/abs3/satz1
    @key p816/abs2 -/
def pauschaleMassgeblich (tag : Datum) (neuSeit : Option Datum) : Option Pauschale :=
  if Datum.lt tag ⟨2026, 1, 1⟩ then none
  else if neuSeit.any (fun n => Datum.le n tag) then some .neueFestsetzung else some .alteFestsetzung

/-- § 816 Abs 3: Verjährt das Recht, Beiträge auf Trinkgeld über den alten Pauschalbeträgen festzustellen, mit 1. 1. 2026? Ja,
    wenn bis 30. 9. 2026 neue Pauschalbeträge verlautbart wurden, sonst nicht.
    @key p816/abs3/satz1
    @key p816/abs3/satz2
    @key p816/abs3/satz3 -/
def verjaehrtUeberschreitenderTrinkgeld (verlautbart : Option Datum) : Bool :=
  verlautbart.any (fun v => Datum.le v ⟨2026, 9, 30⟩)

/-- § 44 Abs 3 Satz 3: Die Pauschalbeträge werden ab 1. 1. 2029 aufgewertet; vorher gilt der verlautbarte Betrag.
    @key p44/abs3/satz3 -/
def pauschaleUnveraendert (jahr : Nat) : Bool := decide (jahr < 2029)

/-- VwGH 92/08/0064: Die Pauschale gilt nur für Zeiten, in denen Trinkgeld zu bekommen war. -/
def pauschaleFuerZeitraum (pauschale : Nat) (moeglichTage zeitraumTage : Nat) : Option Nat :=
  if zeitraumTage = 0 || zeitraumTage < moeglichTage then none
  else if moeglichTage = 0 then some 0
  else if moeglichTage = zeitraumTage then some pauschale else none

/-- § 44 Abs 1 Z 15, 16, 18 und § 48 Satz 1 und 2 ASVG: dieselben Jahresbeträge in Cent (Anm. 1: BGBl. II Nr. 329/2018 ff.
    und 263/2025). Außerhalb 2019 bis 2026 keine Angabe.
    @key p44/abs1/z15, p44/abs1/z16, p44/abs1/z18 -/
def heeresBetrag : Nat → Option Nat
  | 2019 => some 186478 | 2020 => some 192259 | 2021 => some 198604 | 2022 => some 202775
  | 2023 => some 209061 | 2024 => some 216378 | 2025 => some 230010 | 2026 => some 246801
  | _ => none

/-- § 44 Abs 1 Z 15a: 133 % der Bezüge nach dem Heeresgebührengesetz, auf Cent kaufmännisch gerundet.
    @key p44/abs1/z15a -/
def ausbildungsdienstGrundlage (bezuege : Nat) : Nat := (bezuege * 133 + 50) / 100

/-- § 44 Abs 1 Z 13 lit a: je Tag ein Dreißigstel von 70 % der Bemessungsgrundlage nach § 21 AlVG (in Cent, abgerundet).
    @key p44/abs1/z13/lita -/
def arbeitslosengeldTagesgrundlage (bemessung : Nat) : Nat := bemessung * 70 / 100 / 30

/-- § 44 Abs 1 Z 13 lit b: Prozentsatz der lit a bei Notstandshilfe. Bis 31. 12. 2026 92 %; ab 2027 nach einem Jahr ab der
    erstmaligen Zuerkennung 69 % (§ 824 Abs 2, BGBl. I Nr. 62/2026).
    @key p44/abs1/z13/litb -/
def notstandshilfeProzent (tag : Datum) (jahrNachErstzuerkennungVorbei : Bool) : Nat :=
  if Datum.lt tag ⟨2027, 1, 1⟩ then 92 else if jahrNachErstzuerkennungVorbei then 69 else 92

/-- § 44 Abs 1 Z 12: das Dreißigfache des täglichen Wochengeldes.
    @key p44/abs1/z12 -/
def wochengeldGrundlage (tagessatz : Nat) : Nat := 30 * tagessatz

/-- § 44 Abs 1 Z 14 und 14a: das Dreißigfache der Bemessungsgrundlage nach § 125; bei Wiedereingliederungsgeld abzüglich des
    herabgesetzten Entgelts. Beim Krankengeld zum Arbeitslosengeld (§ 8 Abs 1 Z 2 lit b) gilt statt dessen der Wert der
    Z 13 (`arbeitslosengeldTagesgrundlage`), bei Selbstversicherten nach § 19a Abs 6 der Betrag nach § 5 Abs 2; beide werden
    hier nicht gerechnet (keine Angabe).
    @key p44/abs1/z14, p44/abs1/z14a -/
def krankengeldGrundlage (zumArbeitslosengeld selbstversichert19a : Bool) (bemessung : Nat)
    (herabgesetztesEntgelt : Option Nat) : Option Nat :=
  if zumArbeitslosengeld || selbstversichert19a then none
  else some (30 * bemessung - herabgesetztesEntgelt.getD 0)

/-- § 44 Abs 1 Z 1: Dienstnehmer und Lehrlinge: Entgelt nach § 49 Abs 1, 3, 4 und 6 (ohne Sonderzahlungen), gerechnet in
    `Beitragsgrundlage.beitragsgrundlage`; hier mit der Übernahme von Beiträgen nach Abs 5.
    @key p44/abs1/satz1, p44/abs1/z1, p44/abs5 -/
def mitUebernommenenBeitraegen (entgelt uebernommen : Nat) : Nat := entgelt + uebernommen

/-- § 44 Abs 6 lit a bis c: Ersatz-Tagesbeträge in Cent (Anm. 2 bis 4). -/
inductive Tagesart where
  | umschulung
  | zivildienst
  | ohneEntgelt
  deriving DecidableEq, Repr

/-- @key p44/abs6/lita, p44/abs6/litb, p44/abs6/litc -/
def tagesArbeitsverdienst : Tagesart → Nat → Option Nat
  | .umschulung, 2019 => some 7554 | .umschulung, 2020 => some 7788 | .umschulung, 2021 => some 8045
  | .umschulung, 2022 => some 8214 | .umschulung, 2023 => some 8469 | .umschulung, 2024 => some 8765
  | .umschulung, 2025 => some 9317 | .umschulung, 2026 => some 9997
  | .zivildienst, 2019 => some 3945 | .zivildienst, 2020 => some 4067 | .zivildienst, 2021 => some 4201
  | .zivildienst, 2022 => some 4289 | .zivildienst, 2023 => some 4422 | .zivildienst, 2024 => some 4577
  | .zivildienst, 2025 => some 4865 | .zivildienst, 2026 => some 5220
  | .ohneEntgelt, 2019 => some 2804 | .ohneEntgelt, 2020 => some 2891 | .ohneEntgelt, 2021 => some 2986
  | .ohneEntgelt, 2022 => some 3049 | .ohneEntgelt, 2023 => some 3144 | .ohneEntgelt, 2024 => some 3254
  | .ohneEntgelt, 2025 => some 3459 | .ohneEntgelt, 2026 => some 3712
  | _, _ => none

/-- § 44 Abs 8: Zahl der Kalendermonate, die die Tätigkeit ganz oder teilweise ausfüllt.
    @key p44/abs8/satz2 -/
def beruehrteMonate (von bis_ : Datum) : Nat := bis_.jahr * 12 + bis_.monat + 1 - (von.jahr * 12 + von.monat)

/-- § 44 Abs 8 Satz 1: Teilung des Gesamtverdienstes durch die Zahl der Monate, auf Cent kaufmännisch gerundet; ohne Monat
    keine Grundlage.
    @key p44/abs8/satz1 -/
def monatsAnteil (gesamt monate : Nat) : Option Nat :=
  if monate = 0 then none else some ((2 * gesamt + monate) / (2 * monate))

/-- § 47: Fall der Beitragsgrundlage während Unterbrechung oder Minderung. -/
inductive Unterbrechung where
  /-- lit a: ohne Entgelt nach § 11 Abs 3 lit a bis c und e. -/
  | ohneEntgelt
  /-- lit b: § 11 Abs 3 lit d, Vergütung für den Verdienstentgang. -/
  | verdienstentgang
  /-- lit c: Minderung durch öffentliches Mandat. -/
  | mandat
  deriving DecidableEq, Repr

/-- § 47: vorher ist der Betrag des entsprechenden Zeitabschnitts oder letzten Beitragszeitraums davor.
    @key p47/lita, p47/litb, p47/litc -/
def grundlage47 : Unterbrechung → (vorher verguetung : Nat) → Nat
  | .ohneEntgelt, vorher, _ => vorher
  | .verdienstentgang, vorher, v => max v vorher
  | .mandat, vorher, _ => vorher

/-- § 48: Mindestbeitragsgrundlage der Fachkräfte der Entwicklungshilfe in der Pensionsversicherung (Cent; ab 2019 wie
    `heeresBetrag`, davor die Anm. 1 für 2017 und 2018).
    @key p48/t1/satz1, p48/t1/satz2 -/
def mindest48 : Nat → Option Nat
  | 2017 => some 177670 | 2018 => some 182822
  | j => heeresBetrag j

/-- § 48: die Grundlage ist mindestens die Mindestbeitragsgrundlage. -/
def pvGrundlage48 (entgelt jahr : Nat) : Option Nat := (mindest48 jahr).map (max entgelt)

/-- § 50 Abs 1 bis 3: Wert eines Sachbezugs. Eine Verordnung geht vor (Abs 2); ohne sie beim Mitarbeiterrabatt der Preis für
    fremde Letztverbraucher (bei Abnehmern, die keine Letztverbraucher sind, der übliche Endpreis des Abgabeortes), sonst der
    übliche Endpreis, je um übliche Nachlässe vermindert.
    @key p50/abs1, p50/abs2, p50/abs3/satz1, p50/abs3/satz2 -/
def sachbezugswert (verordnung : Option Nat) (mitarbeiterrabatt abnehmerLetztverbraucher : Bool)
    (preisLetztverbraucher endpreis : Nat) : Nat :=
  match verordnung with
  | some w => w
  | none => if mitarbeiterrabatt && abnehmerLetztverbraucher then preisLetztverbraucher else endpreis

/-- § 50a Abs 1: Ereignisse, mit denen eine Start-Up-Beteiligung Entgelt wird. -/
inductive StartUpEreignis where
  /-- Z 1: Veräußerung im aufrechten Dienstverhältnis (auch Rückübertragung, Abs 2 Satz 2). -/
  | veraeusserungAufrecht
  /-- Z 2: Ende des Dienstverhältnisses. -/
  | dienstEnde
  /-- Z 3: Aufhebung der Vinkulierung ohne Veräußerung im Jahr. -/
  | vinkulierungEnde
  /-- Z 4: Ende der Pflichtversicherung in Österreich. -/
  | versicherungEnde
  /-- Rückübertragung an den Dienstgeber, auch beim Ende des Dienstverhältnisses. -/
  | rueckuebertragung
  deriving DecidableEq, Repr

/-- § 50a Abs 2: Veräußerung und Rückübertragung (Abs 1 Z 1: sie gilt als Veräußerung): Erlös abzüglich der Zahlungen nach
    § 67a Abs 2 Z 1 EStG 1988; sonst das 30fache der Höchstbeitragsgrundlage des Tages (2026: 231 €).
    @key p50a/abs1/satz1, p50a/abs1/z1, p50a/abs1/z2, p50a/abs1/z3, p50a/abs1/z4, p50a/abs2/satz1, p50a/abs2/satz2 -/
def startUpGrundlage (e : StartUpEreignis) (erloes zahlungen hbgTag : Nat) : Nat :=
  match e with
  | .veraeusserungAufrecht | .rueckuebertragung => erloes - zahlungen
  | _ => 30 * hbgTag

/-- Trinkgeld: alte Pauschale bis zur neuen Festsetzung, neue ab ihrem Tag; Verjährung nur bei Verlautbarung bis 30. 9. 2026. -/
theorem asvg_trinkgeld_uebergang :
    pauschaleMassgeblich ⟨2025, 12, 31⟩ none = none ∧
    pauschaleMassgeblich ⟨2026, 1, 1⟩ none = some .alteFestsetzung ∧
    pauschaleMassgeblich ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) = some .alteFestsetzung ∧
    pauschaleMassgeblich ⟨2026, 4, 1⟩ (some ⟨2026, 4, 1⟩) = some .neueFestsetzung ∧
    verjaehrtUeberschreitenderTrinkgeld (some ⟨2026, 9, 30⟩) = true ∧
    verjaehrtUeberschreitenderTrinkgeld (some ⟨2026, 10, 1⟩) = false ∧
    verjaehrtUeberschreitenderTrinkgeld none = false ∧
    pauschaleUnveraendert 2028 = true ∧ pauschaleUnveraendert 2029 = false ∧
    pauschaleFuerZeitraum 5000 30 30 = some 5000 ∧ pauschaleFuerZeitraum 5000 0 30 = some 0 ∧
    pauschaleFuerZeitraum 5000 15 30 = none ∧ pauschaleFuerZeitraum 5000 31 30 = none ∧
    pauschaleFuerZeitraum 5000 0 0 = none := by decide

/-- § 47, § 44 Abs 8 und die Jahresbeträge. -/
theorem asvg_beitragsgrundlage_sonderfaelle :
    grundlage47 .verdienstentgang 200000 150000 = 200000 ∧ grundlage47 .verdienstentgang 200000 250000 = 250000 ∧
    grundlage47 .ohneEntgelt 200000 999 = 200000 ∧ grundlage47 .mandat 200000 999 = 200000 ∧
    beruehrteMonate ⟨2026, 3, 20⟩ ⟨2026, 5, 2⟩ = 3 ∧ monatsAnteil 100000 3 = some 33333 ∧
    monatsAnteil 100002 4 = some 25001 ∧ monatsAnteil 5 0 = none ∧
    heeresBetrag 2026 = some 246801 ∧ heeresBetrag 2027 = none ∧ mindest48 2017 = some 177670 ∧
    pvGrundlage48 100000 2026 = some 246801 ∧ pvGrundlage48 300000 2026 = some 300000 := by decide

/-- § 44 Abs 1 Z 12 bis 15a und Abs 6. -/
theorem asvg_beitragsgrundlage_leistungen :
    arbeitslosengeldTagesgrundlage 300000 = 7000 ∧ notstandshilfeProzent ⟨2026, 12, 31⟩ true = 92 ∧
    notstandshilfeProzent ⟨2027, 1, 1⟩ true = 69 ∧ notstandshilfeProzent ⟨2027, 1, 1⟩ false = 92 ∧
    wochengeldGrundlage 5000 = 150000 ∧ krankengeldGrundlage false false 5000 none = some 150000 ∧
    krankengeldGrundlage false false 5000 (some 60000) = some 90000 ∧
    krankengeldGrundlage true false 5000 none = none ∧ krankengeldGrundlage false true 5000 none = none ∧ ausbildungsdienstGrundlage 100000 = 133000 ∧
    mitUebernommenenBeitraegen 200000 36000 = 236000 ∧ tagesArbeitsverdienst .umschulung 2026 = some 9997 ∧
    tagesArbeitsverdienst .zivildienst 2026 = some 5220 ∧ tagesArbeitsverdienst .ohneEntgelt 2026 = some 3712 ∧
    tagesArbeitsverdienst .ohneEntgelt 2027 = none := by decide

/-- § 50 und § 50a; 30 × 231 € = 6 930 €. -/
theorem asvg_sachbezug_und_startup :
    sachbezugswert (some 500) true true 700 900 = 500 ∧ sachbezugswert none true true 700 900 = 700 ∧
    sachbezugswert none true false 700 900 = 900 ∧ sachbezugswert none false true 700 900 = 900 ∧
    startUpGrundlage .veraeusserungAufrecht 100000 30000 Beitragsgrundlage.hbgTag2026 = 70000 ∧
    startUpGrundlage .rueckuebertragung 100000 30000 Beitragsgrundlage.hbgTag2026 = 70000 ∧
    startUpGrundlage .dienstEnde 100000 30000 Beitragsgrundlage.hbgTag2026 = 693000 := by decide

/-- Die verlautbarten Jahresbeträge 2017 bis 2026 nach § 44 Abs 1 Z 15, 16 und 18 und § 48 (Cent). -/
theorem asvg_jahresbetraege44 :
    [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map heeresBetrag =
      [none, some 186478, some 192259, some 198604, some 202775, some 209061, some 216378, some 230010, some 246801] ∧
    [2016, 2017, 2018, 2019].map mindest48 = [none, some 177670, some 182822, some 186478] ∧
    pvGrundlage48 100 2017 = some 177670 ∧ ausbildungsdienstGrundlage 53 = 70 ∧ ausbildungsdienstGrundlage 50 = 67 := by
  decide

/-- Die Ersatz-Tagesbeträge des § 44 Abs 6 lit a bis c, 2019 bis 2026 (Cent). -/
theorem asvg_tagesbetraege44 :
    [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map (tagesArbeitsverdienst .umschulung) =
      [none, some 7554, some 7788, some 8045, some 8214, some 8469, some 8765, some 9317, some 9997] ∧
    [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map (tagesArbeitsverdienst .zivildienst) =
      [none, some 3945, some 4067, some 4201, some 4289, some 4422, some 4577, some 4865, some 5220] ∧
    [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map (tagesArbeitsverdienst .ohneEntgelt) =
      [none, some 2804, some 2891, some 2986, some 3049, some 3144, some 3254, some 3459, some 3712] := by decide

end AustrianLawLean.ASVG.Grundlage44
