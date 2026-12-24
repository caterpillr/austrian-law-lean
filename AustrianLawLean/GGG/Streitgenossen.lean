import AustrianLawLean.Grundlagen.Datum

/-!
# Zuschlag für Streitgenossen (Art. 1 § 19a GGG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 19a (`NOR40263866`). Übergang: Art. VI Z 83.

Zitate:
* **Art. 1 § 19a GGG:**
  * Art 1 § 19a Abs 1 Satz 1: „Die in den Tarifposten 1 bis 4 angeführten Gebühren erhöhen sich, wenn in einer Rechtssache mehrere Personen gemeinsam einen Anspruch gerichtlich geltend machen oder gerichtlich in Anspruch genommen werden oder wenn mehrere Personen gemeinsam ein Rechtsmittel erheben oder wenn dem Rechtsmittelwerber mehrere Personen als Rechtsmittelgegner gegenüberstehen.“
  * Art 1 § 19a Abs 1 Satz 2: „Die Erhöhung beträgt 10 vH, wenn zumindest auf einer Seite zwei Streitgenossen (Antragsteller, Antragsgegner), Rechtsmittelwerber oder Rechtsmittelgegner vorhanden sind, und 5 vH für jeden weiteren Streitgenossen (Antragsteller, Antragsgegner), Rechtsmittelwerber oder Rechtsmittelgegner, jedoch nie mehr als insgesamt 50 vH; Erhöhungsbeträge, die nicht auf volle 10 Cent lauten, sind auf die nächsten vollen 10 Cent aufzurunden.“
  * Art 1 § 19a Abs 2: „Abs. 1 gilt nicht in Verbandsklageverfahren auf Abhilfe gemäß §§ 623 ff. ZPO.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS (VwGH, Rechtssätze mit „GGG §“ und Paragraphennummer, höchstens 50 Treffer angezeigt; Justiz ebenso; VfGH nur gezählt, BVwG nicht abgefragt). Treffer: § 19a 16 (VwGH).
* **VwGH Ra 2016/16/0095**: Jeder Rechtsmittelwerber, auch ein Nebenintervenient, zahlt die volle Gebühr.
* **VwGH 2010/16/0304**: Auch formelle Streitgenossen zählen; § 19a ist § 15 RATG nachgebildet.
Zur Zählung, wenn auf beiden Seiten mehrere stehen, wurde nichts gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* „zumindest auf einer Seite zwei Streitgenossen“ und „5 vH für jeden weiteren Streitgenossen“ lassen bei mehreren auf beiden Seiten drei Zählweisen zu; bei 2 gegen 2 sind es 10 oder 15 Prozent (`ggg19a_beidseitig_offen`).

## Befunde

* **Klagen drei gemeinsam gegen eine Person, kommen 15 Prozent dazu**: bei 436 Euro sind das 65,40 Euro (`ggg19a_drei_klaeger`).

**Annahmen:** Ob die Personen gemeinsam auftreten und welche Tarifpost gilt, sind Eingaben. Beträge in Cent.

## Nicht modelliert

* Die Zahl der Personen je Seite ist Eingabe; die Grundgebühr selbst (TP 1 bis 4) wird im Modul `Pauschalgebuehr` nur für TP 1 gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19a GGG, VwGH 2010/16/0304 | `ggg19a_einseitig`, `ggg19a_beidseitig_offen`

namespace AustrianLawLean.GGG.Streitgenossen

open AustrianLawLean.Grundlagen (Datum)

/-- § 19a idF BGBl. I Nr. 85/2024 (Abs 2 neu), seit dem 18. Juli 2024. -/
def lesestand : Datum := ⟨2024, 7, 18⟩

/-- Die drei Lesarten der Zählung, wenn auf beiden Seiten mehrere stehen. Jede gibt den Prozentsatz. -/
def beideSeitenSummiert (a b : Nat) : Nat :=
  let w := (a - 1) + (b - 1)
  if w = 0 then 0 else min (10 + 5 * (w - 1)) 50

/-- Weitere nur über die ersten zwei je Seite. -/
def weitereJeSeite (a b : Nat) : Nat :=
  if a ≤ 1 ∧ b ≤ 1 then 0 else min (10 + 5 * ((a - 2) + (b - 2))) 50

/-- Nur die stärkere Seite zählt. -/
def staerkereSeite (a b : Nat) : Nat :=
  if max a b ≤ 1 then 0 else min (10 + 5 * (max a b - 2)) 50

inductive Prozentsatz where
  | keiner
  | erhoehung (prozent : Nat)
  /-- Die Lesarten gehen auseinander: kleinster und größter Satz. -/
  | offen (mindestens hoechstens : Nat)
  deriving DecidableEq, Repr

/-- § 19a Abs 1 Satz 2: 10 Prozent, wenn zumindest auf einer Seite zwei stehen, je weiterem Streitgenossen 5, höchstens 50. Die
    Zahlen `a` und `b` zählen die Personen je Seite. Stehen beide Seiten mehrfach, gehen die Lesarten auseinander.
    Ohne zwei auf einer Seite gibt es keine Erhöhung.
    @key 10002667/art1p19a/abs1/satz2 -/
def prozent (a b : Nat) : Prozentsatz :=
  if max a b ≤ 1 then .keiner
  else
    let s := beideSeitenSummiert a b
    let j := weitereJeSeite a b
    let m := staerkereSeite a b
    if s = j ∧ j = m then .erhoehung s else .offen (min s (min j m)) (max s (max j m))

/-- Aufrundung auf die nächsten vollen 10 Cent. -/
def aufZehnCent (cent : Nat) : Nat := (cent + 9) / 10 * 10

/-- § 19a Abs 1 Satz 2: Erhöhungsbetrag zu einer Gebühr der Tarifposten 1 bis 4, aufgerundet auf 10 Cent. -/
def erhoehungsbetrag (gebuehr prozent : Nat) : Nat := aufZehnCent ((gebuehr * prozent + 99) / 100)

/-- Wer mehrere sind (§ 19a Abs 1 Satz 1). -/
structure Parteienlage where
  aktivseite : Nat
  passivseite : Nat
  /-- Die Personen machen den Anspruch gemeinsam geltend oder werden gemeinsam in Anspruch genommen, erheben gemeinsam ein
      Rechtsmittel oder stehen dem Rechtsmittelwerber gegenüber. -/
  gemeinsam : Bool
  deriving DecidableEq, Repr

inductive Zuschlag where
  | betrag (cent : Nat)
  | kein
  | offen (mindestens hoechstens : Nat)
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- § 19a: Der Zuschlag zu den Gebühren der Tarifposten 1 bis 4; in der Verbandsklage auf Abhilfe nicht (Abs 2). Andere
    Tarifposten und Tage vor dem gelesenen Stand: nichtAnwendbar.
    @key 10002667/art1p19a/abs1/satz1
    @key 10002667/art1p19a/abs2 -/
def zuschlag (tarifpost gebuehr : Nat) (p : Parteienlage) (verbandsklageAufAbhilfe : Bool) (tag : Datum) : Zuschlag :=
  if Datum.lt tag lesestand ∨ tarifpost = 0 ∨ 4 < tarifpost then .nichtAnwendbar
  else if verbandsklageAufAbhilfe then .kein
  else if !p.gemeinsam then .kein
  else match prozent p.aktivseite p.passivseite with
    | .keiner => .kein
    | .erhoehung q => .betrag (erhoehungsbetrag gebuehr q)
    | .offen lo hi => .offen (erhoehungsbetrag gebuehr lo) (erhoehungsbetrag gebuehr hi)

/-! ## Sätze -/

/-- Eine Seite einzeln: alle Lesarten stimmen. -/
theorem ggg19a_einseitig :
    prozent 1 1 = .keiner ∧ prozent 2 1 = .erhoehung 10 ∧ prozent 1 2 = .erhoehung 10 ∧ prozent 3 1 = .erhoehung 15 ∧
      prozent 1 4 = .erhoehung 20 ∧ prozent 9 1 = .erhoehung 45 ∧ prozent 10 1 = .erhoehung 50 ∧ prozent 11 1 = .erhoehung 50 ∧
      prozent 0 0 = .keiner := by decide

/-- Auf beiden Seiten mehrere: Die Lesarten gehen auseinander, nie über 50. -/
theorem ggg19a_beidseitig_offen :
    prozent 2 2 = .offen 10 15 ∧ prozent 3 3 = .offen 15 25 ∧ prozent 20 20 = .erhoehung 50 := by decide

theorem ggg19a_hoechstens_50 (a b : Nat) :
    beideSeitenSummiert a b ≤ 50 ∧ weitereJeSeite a b ≤ 50 ∧ staerkereSeite a b ≤ 50 := by
  unfold beideSeitenSummiert weitereJeSeite staerkereSeite
  dsimp only
  refine ⟨?_, ?_, ?_⟩ <;> split <;> omega

theorem ggg19a_rundung :
    aufZehnCent 0 = 0 ∧ aufZehnCent 1 = 10 ∧ aufZehnCent 10 = 10 ∧ aufZehnCent 11 = 20 ∧
      erhoehungsbetrag 43600 15 = 6540 ∧ erhoehungsbetrag 3300 15 = 500 ∧ erhoehungsbetrag 101 10 = 20 := by decide

/-- 436 Euro (Klagen bis 7 000 Euro), drei Kläger gegen einen: 15 Prozent sind 65,40 Euro. -/
theorem ggg19a_drei_klaeger :
    zuschlag 1 43600 ⟨3, 1, true⟩ false ⟨2026, 12, 1⟩ = .betrag 6540 ∧
      zuschlag 1 43600 ⟨3, 1, true⟩ true ⟨2026, 12, 1⟩ = .kein ∧
      zuschlag 1 43600 ⟨3, 1, false⟩ false ⟨2026, 12, 1⟩ = .kein ∧
      zuschlag 5 43600 ⟨3, 1, true⟩ false ⟨2026, 12, 1⟩ = .nichtAnwendbar ∧
      zuschlag 0 43600 ⟨3, 1, true⟩ false ⟨2026, 12, 1⟩ = .nichtAnwendbar ∧
      zuschlag 1 43600 ⟨3, 1, true⟩ false ⟨2024, 7, 17⟩ = .nichtAnwendbar ∧
      zuschlag 4 10000 ⟨1, 1, true⟩ false ⟨2026, 12, 1⟩ = .kein ∧
      zuschlag 2 43600 ⟨2, 2, true⟩ false ⟨2026, 12, 1⟩ = .offen 4360 6540 := by decide

/-- Ohne zwei auf einer Seite ergibt jede Zählweise null; die Aufrundung greift erst nach dem Aufrunden auf ganze Cent. -/
theorem ggg19a_zaehlweisen_null :
    beideSeitenSummiert 1 1 = 0 ∧ weitereJeSeite 1 1 = 0 ∧ weitereJeSeite 0 1 = 0 ∧ staerkereSeite 1 1 = 0 ∧
      staerkereSeite 0 0 = 0 ∧ erhoehungsbetrag 1001 1 = 20 ∧
      zuschlag 1 43600 ⟨3, 1, true⟩ false ⟨2024, 7, 18⟩ = .betrag 6540 := by decide

end AustrianLawLean.GGG.Streitgenossen
