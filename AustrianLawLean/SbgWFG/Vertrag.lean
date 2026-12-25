import AustrianLawLean.SbgWFG.Foerderungswerber
import AustrianLawLean.SbgWFG.Personen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Wohnbauförderungsgesetz 2025: Förderungsvertrag, Kündigung und Übergang (§§ 37, 39, 49, 50 SWFG 2025)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001522, geltende Fassung am 25. Dezember 2026. § 37 (`LSB40028978`), § 39
(`LSB40028980`), § 49 (`LSB40028990`), § 50 (`LSB40030320`, in Kraft seit 1. Februar 2026). Quelle aller Zitate: RIS, CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 37 Abs 3 (`LSB40028978`, Auszug):** „Die Zusicherung wird mit schriftlicher Annahme durch den Förderungswerber bzw die Förderungswerberin zum Förderungsvertrag. Erfolgt keine schriftliche Annahme der Zusicherung binnen 12 Monaten ab Ausstellungsdatum der Zusicherung gilt diese als widerrufen.“
* **§ 39 Abs 1 (`LSB40028980`, Auszug):** „nach schriftlicher Mahnung und Einräumung einer Nachfrist von mindestens drei Monaten zu kündigen“.
* **§ 39 Abs 1 Z 1 (`LSB40028980`, Auszug):** „es sei denn, die Wohnungsinhaber sind wegen Krankheit, zu Kur- oder Unterrichtszwecken oder aus beruflichen Gründen vorübergehend abwesend;“.
* **§ 39 Abs 1 Z 5 (`LSB40028980`, Auszug):** „die Wohnung nicht innerhalb von sechs Monaten nach der Übergabe oder nach der Räumung durch die Vorbenützer in Benützung genommen wird“.
* **§ 39 Abs 2 bis 6 (`LSB40028980`, Auszug):** „Bei Sanierungsförderungen gilt nur Abs 1 Z 6 bis 8.“, „Die Kündigungsfrist beträgt sechs Monate.“,
  „ab dem Tag der Förderungskündigung für den zurückzufordernden Betrag (§ 19 Abs 1) Zinsen in Höhe von 5 % jährlich“, „Dies gilt nicht für Kündigungen gemäß Abs 5.“,
  „Der Förderungsvertrag ist fristlos zu kündigen“ bei Zwangsversteigerung, „Auf eine Kündigung kann verzichtet werden, wenn der Verwendungszweck der Förderung nicht erfüllt werden kann und die Gründe dafür nicht vom Förderungsnehmer zu vertreten sind.“
* **§ 49 Abs 1 (`LSB40028990`, Auszug):** „Dieses Gesetz tritt mit 1. Jänner 2025 in Kraft.“
* **§ 50 Abs 1 (`LSB40030320`, Auszug):** „Auf Förderungen, die vor dem im § 49 Abs 1 bestimmten Zeitpunkt beantragt, zugesagt oder zugesichert worden sind, finden die Bestimmungen des S.WFG 2015 weiterhin Anwendung“, mit den in Z 1 genannten Abweichungen;
  Z 3: „Bei Objektförderungen, die bis 31. Jänner 2025 beantragt werden, ist das Salzburger Wohnbauförderungsgesetz 2015 anzuwenden, wenn der vom Förderwerber angegebene und tatsächliche Baubeginn“ … „bis 31. Mai 2025 erfolgt.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Dieses Modul beschreibt den Geltungsbeginn selbst (§§ 49, 50). `ergebnisAm` wendet die Eigentumsförderung
(`SbgWFG.Foerderungswerber.ergebnis`) nur auf Ansuchen ab dem 1. Jänner 2025 an.

## Rechtsprechung

Abgefragt (25. 12. 2026), siehe `SbgWFG.Personen`: keine Entscheidung zu §§ 37 und 39.

## Befunde

* **Altfälle stehen teils unter dem neuen Recht** (`altfall_kuendigung`): Kündigung, Förderungsvertrag (§ 37 Abs 3 und 4),
  Rückzahlung nach Abs 1 Z 1 und Abs 2 Z 2 und Datenschutz gelten auch für nach dem S.WFG 2015 geförderte Fälle, die
  Eigentumsvoraussetzungen nicht (`eigentum_vor_2025`).
* **Die Zusicherung verfällt ohne schriftliche Annahme nach zwölf Monaten** (`annahme_grenzen`).
* **Bei Mietwohnungen braucht die Kündigung nach Z 4 eine Androhung und sechs Monate** (`z4_miete_androhung`).

## Nicht modelliert

* Die Folgeänderungen im Einzelnen nach § 50 Abs 1 Z 1 (welche Vorschrift welche ersetzt, außer über `gilt2025`), Z 4 und 5
  (Sanierungsförderungen mit Energieausweis), Abs 3 und 4.
* § 39 Abs 1 Z 2, 3, 6 bis 8 nur als Tatsachen; die Androhung der Zinsen im Vertrag (Abs 4) und die Wirkung des Widerrufs.

## Lesarten

* **Lesart: Die Zwölf-Monats-Frist nach § 37 Abs 3 ist zivilrechtlich** (Art 5 EuFrÜb über `Regel.zivilrecht`; die Annahme ist
  eine Willenserklärung, kein Verfahrensschritt).
* **Lesart: ‚vorübergehend abwesend‘ ist eine Tatsache** (`abwesend`).
* **Lesart: Die Nachfrist ist mindestens drei Monate**; die Kündigung ist erst nach ihrem Ende zulässig (Tag nach dem Ende).
-/

-- Modultabelle: §§ 37, 39, 49, 50 SWFG 2025 | `altfall_kuendigung`, `annahme_grenzen`, `z4_miete_androhung`

namespace AustrianLawLean.SbgWFG.Vertrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)
open AustrianLawLean.SbgWFG.Personen (gilt)

/-! ### Übergang (§§ 49, 50) -/

/-- § 50 Abs 1: welche Regeln des neuen Gesetzes auch für Altfälle gelten. -/
inductive Bestimmung where
  /-- §§ 8 bis 10: begünstigte Personen. -/
  | beguenstigt
  /-- §§ 11 und 12: förderbare Wohnnutzfläche, Vergabe. -/
  | wohnnutzflaeche
  /-- §§ 13 bis 15: Einkommen. -/
  | einkommen
  /-- § 19 Abs 1 Z 1: Rückzahlung (Pönale). -/
  | rueckzahlungZ1
  /-- § 19 Abs 2 Z 2: Rechtsnachfolge nahestehender Personen. -/
  | rechtsnachfolge
  /-- § 37 Abs 3 und 4: Förderungsvertrag. -/
  | vertrag
  /-- § 34: Auszahlung, Einstellung und Rückzahlung der Wohnbeihilfe. -/
  | wohnbeihilfe34
  /-- § 39: Kündigung. -/
  | kuendigung
  /-- §§ 43 und 44: Datenschutz. -/
  | datenschutz
  /-- §§ 21 ff: Voraussetzungen der Eigentums- und Objektförderung. -/
  | foerderungsvoraussetzungen
  deriving DecidableEq, Repr

/-- § 50 Abs 1: Gilt die Bestimmung dieses Gesetzes für eine Förderung, die am Tag `beantragt` beantragt, zugesagt oder
    zugesichert wurde? Vor 2025 nur die Bestimmungen der Z 1; die übrigen Fälle bleiben beim S.WFG 2015. -/
def gilt2025 (b : Bestimmung) (beantragt : Datum) : Bool :=
  gilt beantragt || decide (b ≠ .foerderungsvoraussetzungen)

/-- § 50 Abs 1 Z 3: Objektförderungen, die bis 31. Jänner 2025 beantragt werden und deren Baubeginn bis 31. Mai 2025 erfolgt,
    fallen ebenfalls unter das S.WFG 2015. -/
def objektfoerderungNachAltemRecht (beantragt baubeginn : Datum) : Bool :=
  Datum.lt beantragt ⟨2025, 1, 1⟩ ||
    Datum.le beantragt ⟨2025, 1, 31⟩ && Datum.le baubeginn ⟨2025, 5, 31⟩

/-- Eigentumsförderung (`SbgWFG.Foerderungswerber.ergebnis`) zum Tag des Ansuchens: vor 2025 keine Aussage (§ 50 Abs 1). -/
def ergebnisAm (ansuchen : Datum) (f : Foerderungswerber.Fall) : Option Wertung :=
  if gilt ansuchen then some (Foerderungswerber.ergebnis f) else none

/-! ### Förderungsvertrag (§ 37 Abs 3) -/

/-- § 37 Abs 3: Letzter Tag der schriftlichen Annahme: zwölf Monate ab Ausstellung, mit der Verschiebung des Zivilrechts. -/
def annahmeEnde (ausstellung : Datum) : Ende :=
  Regel.zivilrecht.ende (argKalender .offen) (ausstellung.plusMonate 12).toTag

/-- § 37 Abs 3: Ist die Annahme am Tag `annahme` rechtzeitig? -/
def annahmeRechtzeitig (ausstellung annahme : Datum) : Wertung :=
  (annahmeEnde ausstellung).rechtzeitig annahme.toTag

/-! ### Kündigung (§ 39) -/

/-- § 39 Abs 1 Z 1 bis 8: die Kündigungsgründe. -/
inductive Grund where
  /-- Z 1: die Wohnung wird nicht regelmäßig verwendet; `abwesend`: vorübergehend wegen Krankheit, Kur, Unterricht oder Beruf. -/
  | nichtVerwendet (abwesend : Bool)
  | nichtNach25Vermietet
  | zuHoherMietzins
  /-- Z 4: die alte Wohnung wird nicht aufgegeben. -/
  | alteNichtAufgegeben
  /-- Z 5: nicht in Benützung genommen; `frist`: Tag der Übergabe oder Räumung, `erstreckt`: Erstreckung in Monaten. -/
  | nichtBezogen (uebergabe : Datum) (erstrecktMonate : Nat)
  | pflichtenOderAuflagen
  | zuschussZweckwidrig
  | umgewidmetOderVeraendert
  deriving Repr

/-- § 39 Abs 1 Z 4 letzter Halbsatz: Bei Mietwohnungen muss die Auflösung schriftlich angedroht worden sein und sechs Monate
    ohne Aufgabe oder Kündigung verstrichen sein. -/
def z4Erfuellt (mietwohnung : Bool) (androhung : Option Datum) (erledigt : Bool) (stichtag : Datum) : Bool :=
  !erledigt && (!mietwohnung || match androhung with
    | some a => Datum.lt (a.plusMonate 6) stichtag
    | none => false)

/-- § 39 Abs 1 Z 5: Sechs Monate ab Übergabe oder Räumung, mit berücksichtigungswürdigen Gründen erstreckbar bis zur Dauer von
    drei Jahren (36 Monate insgesamt). -/
def bezugsfristEnde (uebergabe : Datum) (erstrecktMonate : Nat) : Datum :=
  uebergabe.plusMonate (min 36 (6 + erstrecktMonate))

/-- § 39 Abs 1 und 2: Liegt ein Grund vor, der bei dieser Förderung gilt? Bei Sanierungsförderungen nur Z 6 bis 8. -/
def grundLiegtVor (sanierung mietwohnung : Bool) (androhung : Option Datum) (z4Erledigt : Bool) (stichtag : Datum) : Grund → Bool
  | .nichtVerwendet abwesend => !sanierung && !abwesend
  | .nichtNach25Vermietet => !sanierung
  | .zuHoherMietzins => !sanierung
  | .alteNichtAufgegeben => !sanierung && z4Erfuellt mietwohnung androhung z4Erledigt stichtag
  | .nichtBezogen u e => !sanierung && Datum.lt (bezugsfristEnde u e) stichtag
  | .pflichtenOderAuflagen => true
  | .zuschussZweckwidrig => true
  | .umgewidmetOderVeraendert => true

/-- § 39 Abs 1 und 6: Ist zu kündigen? Nur nach Mahnung und Ablauf der Nachfrist von mindestens drei Monaten (`mahnung`: Tag
    der Mahnung, `nachfristMonate` die gesetzte Frist). Kann der Verwendungszweck unverschuldet nicht erfüllt werden
    (`verzichtGrund`), darf verzichtet werden (`offen`). -/
def kuendigung (grund : Bool) (mahnung : Option Datum) (nachfristMonate : Nat) (verzichtGrund : Bool) (stichtag : Datum) : Wertung :=
  match mahnung with
  | none => .nein
  | some m =>
    if !grund || nachfristMonate < 3 || !Datum.lt (m.plusMonate nachfristMonate) stichtag then .nein
    else if verzichtGrund then .offen else .ja

/-- § 39 Abs 5: fristlose Kündigung bei Zwangsversteigerung der geförderten Wohnung. -/
def fristlos (zwangsversteigert : Bool) : Bool := zwangsversteigert

/-- § 39 Abs 4: Zinsen von 5 % jährlich ab dem Tag der Förderungskündigung, nicht bei Kündigungen nach Abs 5. -/
def zinsenAbKuendigung (abs5 : Bool) : Bool := !abs5

/-- § 39 Abs 2 Satz 1: Bei Wohnungen ohne Wohnungseigentum nur der Anteil nach der Wohnnutzfläche. -/
def kuendigungsanteil (betragCent flaecheM2 gesamtFlaecheM2 : Nat) (wohnungseigentum : Bool) : Nat :=
  if wohnungseigentum then betragCent else betragCent * flaecheM2 / gesamtFlaecheM2

/-- § 39 Abs 3: Ende der Kündigungsfrist von sechs Monaten (Zeitablauf). -/
def kuendigungsfristEnde (kuendigung : Datum) : Datum := kuendigung.plusMonate 6

/-! ## Sätze -/

/-- § 50 Abs 1: Kündigung, Vertrag, Rückzahlung und Wohnbeihilfe gelten auch für Altfälle, die Förderungsvoraussetzungen nicht. -/
theorem altfall_kuendigung :
    gilt2025 .kuendigung ⟨2019, 5, 1⟩ = true ∧ gilt2025 .vertrag ⟨2019, 5, 1⟩ = true ∧
    gilt2025 .rueckzahlungZ1 ⟨2019, 5, 1⟩ = true ∧ gilt2025 .foerderungsvoraussetzungen ⟨2024, 12, 31⟩ = false ∧
    gilt2025 .foerderungsvoraussetzungen ⟨2025, 1, 1⟩ = true := by decide

/-- § 50 Abs 1 Z 3: Antrag bis 31. Jänner 2025 und Baubeginn bis 31. Mai 2025 bleibt beim alten Recht. -/
theorem objektfoerderung_uebergang :
    objektfoerderungNachAltemRecht ⟨2025, 1, 31⟩ ⟨2025, 5, 31⟩ = true ∧
    objektfoerderungNachAltemRecht ⟨2025, 1, 31⟩ ⟨2025, 6, 1⟩ = false ∧
    objektfoerderungNachAltemRecht ⟨2025, 2, 1⟩ ⟨2025, 5, 1⟩ = false ∧
    objektfoerderungNachAltemRecht ⟨2024, 12, 31⟩ ⟨2026, 5, 1⟩ = true := by decide

/-- § 50 Abs 1: Für ein Ansuchen vor 2025 macht das Modell keine Aussage zur Eigentumsförderung, ab 2025 gilt das Ergebnis des
    Grundmoduls. -/
theorem eigentum_vor_2025 (f : Foerderungswerber.Fall) :
    ergebnisAm ⟨2024, 12, 31⟩ f = none ∧ ergebnisAm ⟨2025, 1, 1⟩ f = some (Foerderungswerber.ergebnis f) := by
  constructor <;> rfl

example : ergebnisAm ⟨2026, 1, 1⟩ Foerderungswerber.beispielErfuellt = some .ja := by decide

/-- § 37 Abs 3: Zusicherung vom 2. März 2026: am 2. März 2027 (Dienstag) angenommen ist rechtzeitig, am 3. März nicht mehr. -/
theorem annahme_grenzen :
    annahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧ annahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = .nein := by
  decide +kernel

/-- § 37 Abs 3: Fällt der Jahrestag auf einen Samstag (6. März 2027), reicht noch der Montag (Art 5 EuFrÜb), der Dienstag nicht. -/
theorem annahme_samstag :
    annahmeRechtzeitig ⟨2026, 3, 6⟩ ⟨2027, 3, 8⟩ = .ja ∧ annahmeRechtzeitig ⟨2026, 3, 6⟩ ⟨2027, 3, 9⟩ = .nein := by
  decide +kernel

/-- § 39 Abs 1 Z 4: Bei Mietwohnungen ohne Androhung nie, mit Androhung erst nach dem sechsten Monat; wer aufgegeben hat
    (`erledigt`), nie; bei Eigentum ohne Androhung sofort. -/
theorem z4_miete_androhung :
    z4Erfuellt true none false ⟨2026, 10, 1⟩ = false ∧
    z4Erfuellt true (some ⟨2026, 4, 1⟩) false ⟨2026, 10, 1⟩ = false ∧
    z4Erfuellt true (some ⟨2026, 4, 1⟩) false ⟨2026, 10, 2⟩ = true ∧
    z4Erfuellt true (some ⟨2026, 4, 1⟩) true ⟨2027, 1, 1⟩ = false ∧
    z4Erfuellt false none false ⟨2026, 1, 1⟩ = true := by decide

/-- § 39 Abs 1 Z 5: sechs Monate, mit Erstreckung höchstens drei Jahre. -/
theorem bezugsfrist_grenzen :
    bezugsfristEnde ⟨2026, 1, 15⟩ 0 = ⟨2026, 7, 15⟩ ∧ bezugsfristEnde ⟨2026, 1, 15⟩ 30 = ⟨2029, 1, 15⟩ ∧
    bezugsfristEnde ⟨2026, 1, 15⟩ 100 = ⟨2029, 1, 15⟩ ∧
    grundLiegtVor false false none false ⟨2026, 7, 15⟩ (.nichtBezogen ⟨2026, 1, 15⟩ 0) = false ∧
    grundLiegtVor false false none false ⟨2026, 7, 16⟩ (.nichtBezogen ⟨2026, 1, 15⟩ 0) = true := by decide

/-- § 39 Abs 2 Satz 2: Bei Sanierungsförderungen ist keiner der Gründe Z 1 bis 5 ein Grund, die Z 6 bis 8 immer. -/
theorem sanierung_nur_z6_bis_8 (m z : Bool) (a : Option Datum) (t u : Datum) (e : Nat) (w : Bool) :
    grundLiegtVor true m a z t (.nichtVerwendet w) = false ∧ grundLiegtVor true m a z t .nichtNach25Vermietet = false ∧
    grundLiegtVor true m a z t .zuHoherMietzins = false ∧ grundLiegtVor true m a z t .alteNichtAufgegeben = false ∧
    grundLiegtVor true m a z t (.nichtBezogen u e) = false ∧ grundLiegtVor true m a z t .pflichtenOderAuflagen = true ∧
    grundLiegtVor true m a z t .zuschussZweckwidrig = true ∧ grundLiegtVor true m a z t .umgewidmetOderVeraendert = true := by
  simp [grundLiegtVor]

example : grundLiegtVor true false none false ⟨2026, 1, 1⟩ (.nichtVerwendet false) = false ∧
    grundLiegtVor false false none false ⟨2026, 1, 1⟩ (.nichtVerwendet false) = true ∧
    grundLiegtVor false false none false ⟨2026, 1, 1⟩ (.nichtVerwendet true) = false := by decide

/-- § 39 Abs 1 und 6: Ohne Mahnung, ohne Grund oder mit zu kurzer Nachfrist keine Kündigung; erst nach Ablauf der Nachfrist; bei
    unverschuldetem Zweckwegfall Ermessen. -/
theorem kuendigung_voraussetzungen :
    kuendigung true none 3 false ⟨2026, 9, 1⟩ = .nein ∧
    kuendigung false (some ⟨2026, 1, 10⟩) 3 false ⟨2026, 9, 1⟩ = .nein ∧
    kuendigung true (some ⟨2026, 1, 10⟩) 2 false ⟨2026, 9, 1⟩ = .nein ∧
    kuendigung true (some ⟨2026, 1, 10⟩) 3 false ⟨2026, 4, 10⟩ = .nein ∧
    kuendigung true (some ⟨2026, 1, 10⟩) 3 false ⟨2026, 4, 11⟩ = .ja ∧
    kuendigung true (some ⟨2026, 1, 10⟩) 3 true ⟨2026, 4, 11⟩ = .offen := by decide

/-- § 39 Abs 2 bis 5: Anteil nach der Fläche ohne Wohnungseigentum, Zinsen außer bei Zwangsversteigerung, sechs Monate Frist. -/
theorem kuendigung_folgen :
    kuendigungsanteil 1000000 50 200 false = 250000 ∧ kuendigungsanteil 1000000 50 200 true = 1000000 ∧
    fristlos true = true ∧ zinsenAbKuendigung true = false ∧ zinsenAbKuendigung false = true ∧
    kuendigungsfristEnde ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩ := by decide

end AustrianLawLean.SbgWFG.Vertrag
