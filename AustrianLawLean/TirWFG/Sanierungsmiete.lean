import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Mietzinserhöhung nach geförderter Sanierung (§ 28 TWFG 1991)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer `20000205`), Fassung vom 29. Dezember 2026:
§ 28 (`LTI40034915`, seit 1. Jänner 2014). Frühere Fassungen: `LTI40046199`, `LTI40006201`, `LTI40033774`.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 28 Abs 2:** „An Vereinbarungen über die Höhe des Hauptmietzinses oder des Betrages zur Bildung einer Rückstellung zur Deckung der
  Kosten von Vorhaben nach § 2 Abs. 8 lit. a bis e an gemeinsamen Teilen und Anlagen des Gebäudes sind alle Mieter gebunden, wenn der
  Vereinbarung mindestens drei Viertel der Mieter des Gebäudes, berechnet nach der Anzahl der im Zeitpunkt des Abschlusses der Vereinbarung
  vermieteten Mietgegenstände, zustimmen und eine Belastung aller Mieter des Gebäudes entsprechend der Aufteilung der Gesamtkosten des
  Gebäudes vorgenommen wird.“
* **§ 28 Abs 4 Satz 1:** „Eine Erhöhung der Hauptmietzinse oder der Beträge zur Bildung einer Rückstellung nach den Abs. 1 bis 3 darf unter
  Berücksichtigung der Mietzinsreserve bzw. der Rückstellung nach § 14 Abs. 1 Z 5 des Wohnungsgemeinnützigkeitsgesetzes das zur Deckung der
  Kosten notwendige Ausmaß nicht übersteigen.“
* **§ 28 Abs 4 Satz 2 (Auszug):** „Auf Antrag eines Mieters hat die Schlichtungsstelle bzw. das ordentliche Gericht zu entscheiden“

## Geltungsbeginn

`alleGebunden`, `erhoehungHoechstens` antworten für Vereinbarungen ab dem 1. Jänner 2014 (geltende Fassung), davor `none`. Vor dem
1. Oktober 1996 nannte Abs 2 die Vorhaben anders (§ 2 Abs 8 lit b Z 1 bis 5).

## Rechtsprechung

Abfrage „TWFG §28“ (Justiz, 29. 12. 2026): ein Rechtssatz.

* **OGH 14. 1. 2021, 5 Ob 10/20m, RS0133478** (ECLI:AT:OGH0002:2021:RS0133478): »Eine wirksame Vereinbarung nach § 28 Abs 2 TWFG ist
  erst nach Prüfung des Förderungsbegehrens durch das Land möglich.«

## Spannungen

### Drei Viertel allein genügen nicht, wenn das Land das Förderungsbegehren noch nicht geprüft hat
**Art:** Ergänzung

**Wortlaut:** § 28 Abs 2 TWFG 1991 „wenn der Vereinbarung mindestens drei Viertel der Mieter des Gebäudes, berechnet nach der Anzahl der
im Zeitpunkt des Abschlusses der Vereinbarung vermieteten Mietgegenstände, zustimmen“ (LTI40034915)

**Rechtsprechung:** OGH 5 Ob 10/20m, 14. 1. 2021, RS0133478: »Eine wirksame Vereinbarung nach § 28 Abs 2 TWFG ist erst nach Prüfung des
Förderungsbegehrens durch das Land möglich.«

**Modell:** folgt dem Rechtssatz (`nachPruefungDurchDasLand`, Satz `vor_pruefung_keine_bindung`).

## Befunde

* **Drei Viertel der vermieteten Mietgegenstände genügen, gezählt beim Abschluss** (`drei_viertel_genau`): Bei 8 Mietgegenständen reichen 6,
  5 nicht.
* **Die Bindung aller braucht auch eine Aufteilung nach den Gesamtkosten** (`ohne_aufteilung_keine_bindung`).
* **Vor der Prüfung des Förderungsbegehrens durch das Land bindet die Mehrheit niemanden sonst** (`vor_pruefung_keine_bindung`,
  RS0133478).

## Annahmen und Lesarten

* Abs 3: Sind mehrere im Wesentlichen selbständige Trakte vorhanden und das Vorhaben nur für einen, zählen die Mietgegenstände dieses Trakts;
  der Aufrufer nennt die Zahl des betroffenen Trakts.
* `some false` heißt: Die Vereinbarung bindet nicht alle Mieter über Abs 2. Haben alle zugestimmt, ist jeder schon an seine eigene
  Vereinbarung gebunden (Abs 1, nicht modelliert); fehlen dann Voraussetzungen des Abs 2, ist das Ergebnis `none`.
* Die Zahl der zustimmenden Mieter wird wie im Text nach vermieteten Mietgegenständen gezählt, nicht nach Personen.

* Abs 4: „unter Berücksichtigung“ der Reserve wird als voller Abzug von den Kosten gerechnet.

## Nicht modelliert

* @nicht-modelliert 20000205/p28/abs1: Zulässigkeit der Vereinbarung selbst, die Einzelvereinbarung bindet nur ihre Parteien.
* @nicht-modelliert 20000205/p28/abs3/satz2: Aufteilung der Aufwendungen auf die Trakte im Verhältnis zueinander.
* @nicht-modelliert 20000205/p28/abs5: Absetzbarkeit und Berücksichtigung der Kreditrückzahlungen.
* § 29 (Zumutbarkeit nach § 4 Abs 4 und § 8 Abs 2 und 3 MRG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 28 Abs 2 bis 4 TWFG 1991 | `drei_viertel_genau`, `mehr_zustimmung_bindet`, `ohne_aufteilung_keine_bindung`

namespace AustrianLawLean.TirWFG.Sanierungsmiete

open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der geltenden Fassung des § 28. -/
def fassung28 : Datum := ⟨2014, 1, 1⟩

/-- Eine Vereinbarung über die Erhöhung nach geförderter Sanierung. -/
structure Vereinbarung where
  /-- § 28 Abs 1: Für die Sanierung wurde eine Förderung gewährt. -/
  sanierungGefoerdert : Bool
  /-- Die Förderung stammt aus einem früheren Gesetz; § 45 Abs 9 nennt § 28 nicht. -/
  altesGesetz : Bool
  /-- Tag des Abschlusses der Vereinbarung. -/
  stichtag : Datum
  /-- § 2 Abs 8 lit a bis e. -/
  vorhabenLitAbisE : Bool
  /-- An gemeinsamen Teilen und Anlagen des Gebäudes. -/
  gemeinsameTeile : Bool
  /-- Beim Abschluss vermietete Mietgegenstände (im Trakt, wenn Abs 3 gilt). -/
  vermietet : Nat
  /-- Davon zustimmend. -/
  zustimmend : Nat
  /-- Alle Mieter werden entsprechend der Aufteilung der Gesamtkosten belastet. -/
  belastungNachAufteilung : Bool
  /-- RS0133478: Abgeschlossen erst nach Prüfung des Förderungsbegehrens durch das Land. -/
  nachPruefungDurchDasLand : Bool

/-- § 28 Abs 2: Sind alle Mieter gebunden? `none`, wenn die Angaben unmöglich sind (mehr Zustimmungen als Mietgegenstände, keiner
    vermietet), ohne geförderte Sanierung, bei alter Förderung (§ 28 sagt dazu nichts) oder vor dem 1. Jänner 2014.
    @key 20000205/p28/abs2
    @key 20000205/p28/abs3/satz1 -/
def alleGebunden (v : Vereinbarung) : Option Bool :=
  if Datum.lt v.stichtag fassung28 || v.altesGesetz || !v.sanierungGefoerdert || v.vermietet == 0 || decide (v.vermietet < v.zustimmend) then none
  else
    let bindet := v.vorhabenLitAbisE && v.gemeinsameTeile && decide (3 * v.vermietet ≤ 4 * v.zustimmend) &&
      v.belastungNachAufteilung && v.nachPruefungDurchDasLand
    if !bindet && v.zustimmend == v.vermietet then none else some bindet

/-- § 28 Abs 4 Satz 1: Obergrenze der Erhöhung in Cent: die Kosten abzüglich der Mietzinsreserve bzw. Rückstellung, nie unter 0 (setzt eine Vereinbarung nach Abs 1 oder 2 voraus); `none` vor
    dem 1. Jänner 2014.
    @key 20000205/p28/abs4 -/
def erhoehungHoechstens (stichtag : Datum) (kostenCent reserveCent : Nat) : Option Nat :=
  if Datum.lt stichtag fassung28 then none else some (kostenCent - reserveCent)

/-- Acht Mietgegenstände, sechs stimmen zu. -/
def musterVereinbarung : Vereinbarung :=
  { sanierungGefoerdert := true, altesGesetz := false, stichtag := ⟨2026, 3, 1⟩, vorhabenLitAbisE := true, gemeinsameTeile := true, vermietet := 8, zustimmend := 6,
    belastungNachAufteilung := true, nachPruefungDurchDasLand := true }

/-- Genau drei Viertel binden, einer weniger nicht. -/
theorem drei_viertel_genau :
    alleGebunden musterVereinbarung = some true ∧ alleGebunden { musterVereinbarung with zustimmend := 5 } = some false := by decide

/-- Mehr Zustimmungen nehmen die Bindung nie wieder weg (solange die Zahlen möglich sind). -/
theorem mehr_zustimmung_bindet (v : Vereinbarung) (z : Nat) (h : v.zustimmend ≤ z) (hz : z ≤ v.vermietet)
    (hb : alleGebunden v = some true) : alleGebunden { v with zustimmend := z } = some true := by
  unfold alleGebunden at hb ⊢
  split at hb
  · contradiction
  · rename_i hc
    simp only [Bool.or_eq_true, not_or, decide_eq_true_eq] at hc
    have h3 : ¬ v.vermietet < z := by omega
    have hbind : (v.vorhabenLitAbisE && v.gemeinsameTeile && decide (3 * v.vermietet ≤ 4 * v.zustimmend) &&
        v.belastungNachAufteilung && v.nachPruefungDurchDasLand) = true := by
      dsimp only at hb
      split at hb
      · contradiction
      · exact Option.some.inj hb
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hbind
    have h4 : 3 * v.vermietet ≤ 4 * z := by omega
    have hbind' : (v.vorhabenLitAbisE && v.gemeinsameTeile && decide (3 * v.vermietet ≤ 4 * z) &&
        v.belastungNachAufteilung && v.nachPruefungDurchDasLand) = true := by
      simp [hbind.1.1.1.1, hbind.1.1.1.2, hbind.1.2, hbind.2, h4]
    have hc' : ¬ (Datum.lt v.stichtag fassung28 || v.altesGesetz || !v.sanierungGefoerdert || v.vermietet == 0 ||
        decide (v.vermietet < z)) = true := by
      simp only [Bool.or_eq_true, not_or, decide_eq_true_eq]
      exact ⟨hc.1, h3⟩
    dsimp only
    rw [ite_eq_right hc', hbind']
    simp

/-- Ohne Belastung aller Mieter nach der Aufteilung der Gesamtkosten bindet die Vereinbarung nicht alle. -/
theorem ohne_aufteilung_keine_bindung (v : Vereinbarung) (h : v.belastungNachAufteilung = false) : alleGebunden v ≠ some true := by
  unfold alleGebunden
  split
  · simp
  · simp [h]

/-- Rechtsprechungssatz (RS0133478, ECLI:AT:OGH0002:2021:RS0133478): Ohne vorherige Prüfung durch das Land bindet die
    Vereinbarung nicht alle, gleich wie viele zustimmen. -/
theorem vor_pruefung_keine_bindung (v : Vereinbarung) (h : v.nachPruefungDurchDasLand = false) : alleGebunden v ≠ some true := by
  unfold alleGebunden
  split
  · simp
  · simp [h]

/-- Die Sätze am Beispiel. -/
example : alleGebunden { musterVereinbarung with zustimmend := 7 } = some true :=
  mehr_zustimmung_bindet musterVereinbarung 7 (by decide) (by decide) (by decide)

example : alleGebunden { musterVereinbarung with belastungNachAufteilung := false } ≠ some true :=
  ohne_aufteilung_keine_bindung _ rfl

example : alleGebunden { musterVereinbarung with vorhabenLitAbisE := false } = some false ∧
    alleGebunden { musterVereinbarung with gemeinsameTeile := false } = some false ∧
    alleGebunden { musterVereinbarung with zustimmend := 9 } = none ∧ alleGebunden { musterVereinbarung with vermietet := 0, zustimmend := 0 } = none ∧
    alleGebunden { musterVereinbarung with stichtag := ⟨2013, 12, 31⟩ } = none := by decide

example : alleGebunden { musterVereinbarung with sanierungGefoerdert := false } = none ∧
    alleGebunden { musterVereinbarung with altesGesetz := true } = none := by decide

example : erhoehungHoechstens ⟨2026, 1, 1⟩ 100000 30000 = some 70000 ∧ erhoehungHoechstens ⟨2026, 1, 1⟩ 100000 100000 = some 0 ∧
    erhoehungHoechstens ⟨2026, 1, 1⟩ 100000 130000 = some 0 ∧ erhoehungHoechstens ⟨2013, 12, 31⟩ 1 0 = none := by decide

example : alleGebunden { musterVereinbarung with nachPruefungDurchDasLand := false } = some false ∧
    alleGebunden { musterVereinbarung with zustimmend := 8 } = some true ∧
    alleGebunden { musterVereinbarung with zustimmend := 8, vorhabenLitAbisE := false } = none := by decide

end AustrianLawLean.TirWFG.Sanierungsmiete
