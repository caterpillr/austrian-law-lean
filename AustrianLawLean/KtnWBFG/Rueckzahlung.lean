import AustrianLawLean.KtnWBFG.Kuendigung
import AustrianLawLean.Grundlagen.DatumOrdnung

/-!
# Kärntner Wohnbauförderungsgesetz 2017: Veräußerungsverbot und begünstigte Rückzahlung (§§ 31, 32, 46, 50 K-WBFG 2017)

Fassung: RIS, Landesrecht Kärnten, K-WBFG 2017 (Gesetzesnummer 20000312), Fassung vom 24. Dezember 2026: § 31 (`LKT40011851`) und § 32
(`LKT40011852`), seit 1. Jänner 2018; § 46 (`LKT40019922`, seit 1. Jänner 2025); frühere Fassung des § 46 (`LKT40011866`). Quelle:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 31 Abs 2 Satz 1:** „Ist das Veräußerungsverbot einverleibt, so kann das Eigentum (Baurecht) an der Liegenschaft (Liegenschaftsanteil) durch
  Rechtsgeschäft unter Lebenden nur mit schriftlicher Zustimmung des Landes übertragen werden.“
* **§ 31 Abs 3:** „Die Zustimmung nach Abs. 2 ist zu erteilen, wenn es sich beim Erwerber um eine begünstigte Person handelt und diese die
  Verpflichtung zur Kreditrückzahlung übernommen hat.“
* **§ 32:** „Nach Ablauf von acht Jahren nach seiner Einverleibung hat das Land über Antrag die Zustimmung zur Einverleibung der Löschung des
  Veräußerungsverbotes zu erteilen, wenn der Förderungskredit zurückgezahlt wurde und keine weiteren Förderungsmaßnahmen mehr bestehen.“
* **§ 46 Abs 1 (Auszug):** Für die vorzeitige gänzliche Rückzahlung wird natürlichen Personen „ein Nachlass von 25 % der zum Zeitpunkt der
  Einbringung des Ansuchens noch nicht fälligen Kredit- oder Darlehensrestschuld gewährt, wenn“ kein Grund nach §§ 12 und 13 vorliegt und das
  Familieneinkommen die Höchstgrenze nicht übersteigt. „Der Nachlass vermindert sich um Beträge, die der Darlehensschuldner in den letzten sieben
  Jahren vor dem Ansuchen um begünstigte Rückzahlung an Wohnbeihilfen nach diesem Gesetz oder dem Kärntner Wohnbeihilfegesetz erhalten hat.“
* **§ 46 Abs 2:** „Das Ansuchen kann frühestens zehn Jahre nach Kreditzusicherung und nur in den Fällen gestellt werden, wenn der Kredit zur Gänze
  zugezählt wurde und die Restlaufzeit mindestens fünf Jahre beträgt.“
* **§ 46 Abs 5 Satz 1:** „Der Nachlass gemäß Abs. 1 geht verloren, wenn die vorgeschriebene Zahlungsfrist nicht eingehalten wird.“

## Geltungsbeginn

`zustimmung`, `loeschung` und `nachlass` antworten, wenn das Gesetz für das Vorhaben gilt (`Kuendigung.anwendbar`, § 50 Abs 6 und 7). Für die
vorzeitige Rückzahlung von Krediten nach früherem Recht gelten die früheren Bestimmungen (§ 50 Abs 13 und 14). Die Fassung des § 46 bis
31. Dezember 2024 nannte nur „Wohnbeihilfen“ ohne das Kärntner Wohnbeihilfegesetz; die Zahlen (25 %, sieben, zehn, fünf Jahre) sind gleich.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `ris.py judikatur` ‚Kärntner Wohnbauförderungsgesetz begünstigte Rückzahlung‘ (Justiz, Rechtssätze: kein
Treffer) und ‚Kärntner Wohnbauförderungsgesetz Veräußerungsverbot‘ (Justiz, Entscheidungstexte: kein Treffer). Keine Entscheidung zu §§ 31, 32 oder 46 gefunden.

## Lesarten

* **„Nach Ablauf von acht Jahren“:** erst nach dem achten Jahrestag (§ 902 Abs 2 ABGB analog); bloßer Zeitablauf, ohne Verschiebung.
* **„frühestens zehn Jahre nach Kreditzusicherung“:** ab dem zehnten Jahrestag (Gegenlesart: erst danach).
* **Die Höchstgrenze des Einkommens** ist eine Zahl aus § 5 Z 22 mit Indexierung; das Modell nimmt das Ergebnis des Vergleichs als Eingabe.
* **§ 31 Abs 3 nennt nur, wann zuzustimmen ist;** sonst sagt der Text nichts zur Verweigerung.

## Befunde

* **Wer in den sieben Jahren vor dem Ansuchen Wohnbeihilfe von einem Viertel der Restschuld oder mehr bezog, erhält keinen Nachlass mehr**
  (`beihilfe_frisst_nachlass`).
* **Während der Vermietung nach § 12 Abs 4 Z 1 gibt es keine begünstigte Rückzahlung** (`vermietung_sperrt`).

## Nicht modelliert

* § 31 Abs 4 (Einkommensnachweis bei Übertragung an Ehegatten und Lebensgefährten), § 32 Satz 2 (frühere Löschung bei Förderungen nach § 14,
  ein Ermessen), § 33 (befristete Vermietung).
* § 46 Abs 3 und 4 (Einreichung, Anrechnung fälliger Annuitäten) außer als Folge.
* § 46 Abs 6 (juristische Personen): Die Landesregierung darf durch Verordnung Begünstigungen vorsehen, der Nachlass höchstens 25 %. Am
  25. Dezember 2026 im RIS (Landesrecht Kärnten) nach Verordnungen mit ‚Rückzahlung‘ im Titel gesucht: nur die Verordnung LGBl 22/1987 zu
  Darlehen aus dem Wohn- und Siedlungsfonds, keine zu § 46 Abs 6 gefunden. Für juristische Personen gibt `nachlass` daher `none`.
* @nicht-modelliert 20000312/p31/abs1: Einverleibung des Verbots vor der Zuzählung; das Modell nimmt sie als Tatsache.
* @nicht-modelliert 20000312/p31/abs4: Einkommensnachweis bei Übertragung an Ehegatten und Partner; Einkommensermittlung ist nicht modelliert.
* @nicht-modelliert 20000312/p32/t1/satz2: Befugnis zur früheren Löschung bei Förderungen nach § 14 (Ermessen).
* @nicht-modelliert 20000312/p46/abs3: Einreichungsstelle.
* @nicht-modelliert 20000312/p46/abs4/satz1: Vorschreibung des Tilgungsbetrags durch das Amt.
* @nicht-modelliert 20000312/p46/abs4/satz2: Fällig werdende Annuitäten laufen nach dem Vertrag weiter.
* @nicht-modelliert 20000312/p46/abs5/satz2: Anrechnung bereits geleisteter Zahlungen auf den Kredit; eine Kontenrechnung.
* @nicht-modelliert 20000312/p46/abs5/satz3: keine Rückerstattung; das Modell rechnet keine Zahlungen.
* @nicht-modelliert 20000312/p46/abs6: Verordnungsermächtigung für die begünstigte Rückzahlung durch juristische Personen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 32, 46 K-WBFG 2017 | `nachlass`, `beihilfe_frisst_nachlass`, `loeschung`

namespace AustrianLawLean.KtnWBFG.Rueckzahlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.KtnWBFG.Kuendigung (Vorhaben anwendbar)

/-- Ergebnis zur Zustimmung zur Übertragung. -/
inductive Zustimmung where
  | nichtNoetig
  | zuErteilen
  /-- Nötig, Voraussetzungen des Abs 3 nicht alle erfüllt: Verweigerung nicht geregelt. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Die Übertragung für § 31 Abs 2 und 3. -/
structure Uebertragung where
  verbotEinverleibt : Bool
  unterLebenden : Bool
  /-- Abs 2 Z 1: nur der Anteil am Mindestanteil (§ 13 Abs 2 WEG 2002) an den österreichischen oder gleichgestellten Ehegatten oder Partner. -/
  anteilAmMindestanteilAnPartner : Bool
  /-- Abs 2 Z 2 und 3: Aufteilung bei Scheidung oder Auflösung an den früheren Ehegatten oder Partner. -/
  aufteilungNachTrennung : Bool
  /-- Abs 2 Z 2 und 3 nennen nur „ein Eigenheim oder eine Eigentumswohnung“. -/
  eigentumswohnungOderEigenheim : Bool
  erwerberBeguenstigt : Wertung
  rueckzahlungUebernommen : Bool

/-- § 31 Abs 2 und 3.
    @key 20000312/p31/abs2
    @key 20000312/p31/abs3 -/
def zustimmung (v : Vorhaben) (u : Uebertragung) : Option Zustimmung :=
  if !anwendbar v then none
  else some <|
    if !(u.verbotEinverleibt && u.unterLebenden) || u.anteilAmMindestanteilAnPartner ||
        (u.aufteilungNachTrennung && u.eigentumswohnungOderEigenheim) then .nichtNoetig
    else
      match Wertung.und u.erwerberBeguenstigt (Wertung.ofBool u.rueckzahlungUebernommen) with
      | .ja => .zuErteilen
      | .nein => .nichtGeregelt
      | .offen => .offen

/-- § 32 Satz 1: Muss das Land der Löschung zustimmen? Nur „über Antrag“ (`antragGestellt`).
    @key 20000312/p32/t1/satz1 -/
def loeschung (v : Vorhaben) (heute einverleibtAm : Datum) (antragGestellt zurueckgezahlt weitereFoerderungen : Bool) : Option Bool :=
  if !anwendbar v then none
  else some (antragGestellt && Datum.lt (Datum.plusJahre einverleibtAm 8) heute && zurueckgezahlt && !weitereFoerderungen)

/-- Die Tatsachen für § 46. -/
structure Ansuchen where
  natuerlichePerson : Bool
  zugesichertAm : Datum
  ansuchenAm : Datum
  vollZugezaehlt : Bool
  restlaufzeitMonate : Nat
  /-- § 46 Abs 1 Z 1: ein Grund für Kündigung oder Fälligstellung (§§ 12, 13) liegt vor. -/
  kuendigungsgrund : Bool
  /-- § 46 Abs 1 Z 2: Familieneinkommen höchstens die Grenze des § 5 Z 22. -/
  einkommenBisGrenze : Bool
  /-- § 12 Abs 4 Satz 2: die Wohnung ist nach Abs 4 Z 1 vermietet. -/
  vermietetNachAbs4 : Bool
  /-- Nicht fällige Restschuld in Cent. -/
  restschuldCent : Nat
  /-- Wohnbeihilfen der letzten sieben Jahre in Cent. -/
  beihilfenSiebenJahreCent : Nat

/-- § 46 Abs 1 und 2 und § 12 Abs 4: Sind die Voraussetzungen erfüllt?
    @key 20000312/p46/abs1
    @key 20000312/p46/abs2 -/
def voraussetzungen (a : Ansuchen) : Bool :=
  a.natuerlichePerson && !a.kuendigungsgrund && a.einkommenBisGrenze && !a.vermietetNachAbs4 && a.vollZugezaehlt &&
    decide (60 ≤ a.restlaufzeitMonate) && Datum.le (Datum.plusJahre a.zugesichertAm 10) a.ansuchenAm

/-- § 46 Abs 1: Kann die Zusicherung zum Vorhaben gehören? Sie liegt nicht vor dem Antrag (§ 50 Abs 6) bzw., beim III. Abschnitt
(§ 50 Abs 7), nicht vor dem 1. Jänner 2018, mit dem das Gesetz beginnt (Annahme; ob sie vor dem Programmjahr liegen kann, ist nicht geprüft). -/
def zusicherungMoeglich : Vorhaben → Datum → Bool
  | .andere beantragtAm, zugesichert => Datum.le beantragtAm zugesichert
  | .abschnitt3 _, zugesichert => Datum.le AustrianLawLean.KtnWBFG.Kuendigung.beginn zugesichert

/-- § 46 Abs 1: Nachlass in Cent; `some 0`, wenn die Voraussetzungen fehlen (der Text gibt dann keinen Nachlass an). `none`, wenn das Gesetz für das
    Vorhaben nicht gilt, die Eingabe unmöglich ist (Zusicherung vor dem Antrag) oder der Darlehensschuldner keine natürliche Person ist: für
    juristische Personen verweist Abs 6 auf eine Verordnung, die nicht gefunden wurde (siehe Kopf).
    @key 20000312/p46/abs1 -/
def nachlass (v : Vorhaben) (a : Ansuchen) : Option Nat :=
  if !(anwendbar v && zusicherungMoeglich v a.zugesichertAm && a.natuerlichePerson) then none
  else if voraussetzungen a then some (a.restschuldCent * 25 / 100 - a.beihilfenSiebenJahreCent) else some 0

/-- § 46 Abs 4 und 5: Wirksam wird die Begünstigung erst mit der vollständigen Zahlung in der Frist, sonst verfällt der Nachlass.
    @key 20000312/p46/abs5/satz1
    @key 20000312/p46/abs4/satz3 -/
def nachlassNachZahlung (nachlassCent : Nat) (fristEingehalten : Bool) : Nat := if fristEingehalten then nachlassCent else 0

/-! ## Beispiele und Sätze -/

def antrag2018 : Vorhaben := .andere ⟨2018, 3, 5⟩

/-- Zusicherung am 2. Mai 2018, Ansuchen am 2. Mai 2028, Restschuld 40 000 Euro, Restlaufzeit 10 Jahre. -/
def musterAnsuchen : Ansuchen :=
  { natuerlichePerson := true, zugesichertAm := ⟨2018, 5, 2⟩, ansuchenAm := ⟨2028, 5, 2⟩, vollZugezaehlt := true, restlaufzeitMonate := 120,
    kuendigungsgrund := false, einkommenBisGrenze := true, vermietetNachAbs4 := false, restschuldCent := 4000000, beihilfenSiebenJahreCent := 0 }

theorem nachlass_viertel : nachlass antrag2018 musterAnsuchen = some 1000000 := by decide

theorem zehn_und_fuenf_jahre :
    voraussetzungen { musterAnsuchen with ansuchenAm := ⟨2028, 5, 1⟩ } = false ∧
    voraussetzungen { musterAnsuchen with restlaufzeitMonate := 60 } = true ∧
    voraussetzungen { musterAnsuchen with restlaufzeitMonate := 59 } = false := by decide

theorem vermietung_sperrt (a : Ansuchen) (h : a.vermietetNachAbs4 = true) : voraussetzungen a = false := by
  simp [voraussetzungen, h]

example : voraussetzungen { musterAnsuchen with vermietetNachAbs4 := true } = false := vermietung_sperrt _ rfl

/-- Juristische Personen: keine Antwort, auch wenn sonst alles erfüllt ist. -/
theorem ktn_juristische_person_offen : nachlass antrag2018 { musterAnsuchen with natuerlichePerson := false } = none := by decide

theorem beihilfe_frisst_nachlass (v : Vorhaben) (a : Ansuchen)
    (hv : (anwendbar v && zusicherungMoeglich v a.zugesichertAm && a.natuerlichePerson) = true)
    (h : a.restschuldCent * 25 / 100 ≤ a.beihilfenSiebenJahreCent) : nachlass v a = some 0 := by
  unfold nachlass
  rw [hv]
  simp only [Bool.not_true, Bool.false_eq_true, ite_false]
  split
  · exact congrArg some (Nat.sub_eq_zero_of_le h)
  · rfl

example : nachlass antrag2018 { musterAnsuchen with beihilfenSiebenJahreCent := 1000000 } = some 0 :=
  beihilfe_frisst_nachlass _ _ (by decide) (by decide)

/-- III. Abschnitt: eine Zusicherung vor 2018 ergibt nichts. -/
theorem zusicherung_vor_gesetz :
    nachlass (.abschnitt3 2019) { musterAnsuchen with zugesichertAm := ⟨2005, 1, 1⟩ } = none := by decide

/-- Eine Zusicherung vor dem Antrag ist unmöglich. -/
theorem zusicherung_vor_antrag : nachlass antrag2018 { musterAnsuchen with zugesichertAm := ⟨2005, 1, 1⟩ } = none := by decide

theorem fristverlust :
    nachlassNachZahlung 1000000 false = 0 ∧ nachlassNachZahlung 1000000 true = 1000000 := by decide

theorem ktn_acht_jahre :
    loeschung antrag2018 ⟨2026, 5, 2⟩ ⟨2018, 5, 2⟩ true true false = some false ∧
    loeschung antrag2018 ⟨2026, 5, 3⟩ ⟨2018, 5, 2⟩ true true false = some true ∧
    loeschung antrag2018 ⟨2027, 1, 1⟩ ⟨2018, 5, 2⟩ true true true = some false ∧
    loeschung antrag2018 ⟨2027, 1, 1⟩ ⟨2018, 5, 2⟩ true false false = some false ∧
    loeschung (.andere ⟨2017, 6, 1⟩) ⟨2027, 1, 1⟩ ⟨2018, 5, 2⟩ true true false = none ∧
    loeschung antrag2018 ⟨2027, 1, 1⟩ ⟨2018, 5, 2⟩ false true false = some false := by decide

def musterUebertragung : Uebertragung :=
  { verbotEinverleibt := true, unterLebenden := true, anteilAmMindestanteilAnPartner := false, aufteilungNachTrennung := false, eigentumswohnungOderEigenheim := true,
    erwerberBeguenstigt := .ja, rueckzahlungUebernommen := true }

theorem ktn_zustimmung_beispiele :
    zustimmung antrag2018 musterUebertragung = some .zuErteilen ∧
    zustimmung antrag2018 { musterUebertragung with rueckzahlungUebernommen := false } = some .nichtGeregelt ∧
    zustimmung antrag2018 { musterUebertragung with erwerberBeguenstigt := .offen } = some .offen ∧
    zustimmung antrag2018 { musterUebertragung with aufteilungNachTrennung := true, rueckzahlungUebernommen := false } = some .nichtNoetig ∧
    zustimmung antrag2018 { musterUebertragung with unterLebenden := false } = some .nichtNoetig ∧
    zustimmung antrag2018 { musterUebertragung with aufteilungNachTrennung := true, eigentumswohnungOderEigenheim := false } = some .zuErteilen := by decide

end AustrianLawLean.KtnWBFG.Rueckzahlung
