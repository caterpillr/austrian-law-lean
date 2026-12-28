import AustrianLawLean.Grundlagen.Fristende

/-!
# Wahlfristen: vom Wahltag zurückgerechnet und vorwärts laufend

Fassung: RIS, Landesrecht in der geltenden Fassung am 28. Dezember 2026. Gemeinsame Rechnung für die burgenländische Landtagswahlordnung
(`BgldLTWO`) mit ihrem § 88 (Gesetzesnummer `10000427`, `LBG40024405`).

Zitate:
* **§ 88 Abs 1 LTWO Burgenland:** „Der Beginn und der Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Samstage, Sonntage,
  Feiertage oder den Karfreitag nicht behindert. Fällt das Ende einer Frist auf einen solchen Tag, ist der nächste Werktag als letzter
  Tag der Frist anzusehen.“

## Geltungsbeginn

Reine Rechenhilfe zu § 88 LTWO Burgenland (Fassung seit 24. Dezember 2021, `LBG40024405`). Sie hat keinen eigenen Stichtag; die
Module, die sie verwenden, prüfen den Wahltag selbst.

## Annahmen (Lesarten)

(1) Bei einer vom Wahltag zurückgerechneten Frist (‚am 37. Tag vor dem Wahltag‘) sagt der Text nicht, ob die Verschiebung
auch sie erfasst. Beide Lesarten werden gerechnet: am rechnerischen Tag stehen geblieben (`Lage.starr`) und auf den nächsten Werktag
gerückt (`Lage.verschoben`). Weichen sie ab, ist die Antwort `offen`. Anders als `Grundlagen.Fristfunktion.rueckwaerts`, das den nächsten Werktag nie als Lesart führt, rechnet diese Hilfe ihn mit, weil § 88 Abs 1
LTWO das Ende einer Frist auf den nächsten Werktag verlegt und rückwärts gerechnete Fristen nicht ausnimmt. (2) „bis 13 Uhr“ schließt 13:00 ein; die Uhrzeit zählt in Minuten
seit Mitternacht.

## Nicht modelliert

Der Postenlauf (§ 88 Abs 3 LTWO) und der Verweis auf § 32 AVG (Abs 2) für Fristen in Wochen oder Monaten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Wahlen.Stichzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ein Eingang: Tag (laufende Tageszahl) und Minute des Tages. -/
structure Eingang where
  tag : Nat
  minute : Nat

/-- Liegt der Eingang nicht nach dem Tag `grenze` um `bis` Minuten? -/
def bisZeit (grenze bis_ : Nat) (e : Eingang) : Bool :=
  decide (e.tag < grenze) || (decide (e.tag = grenze) && decide (e.minute ≤ bis_))

/-- Der auf den nächsten Werktag gerückte Tag (Samstag, Sonntag, Feiertag, Karfreitag; § 88 Abs 1 LTWO Burgenland). -/
def werktag (t : Nat) : Nat :=
  Fristende.Regel.zpo126.verschiebe Fristende.argKalender true t

/-- Das Verschieben rückt nie nach vorne. -/
theorem werktag_nie_frueher (t : Nat) : t ≤ werktag t :=
  Fristende.verschiebeP_nie_frueher _ _ _

/-- Zwei Lesarten eines Fristendes. -/
def beide (starr verschoben : Bool) : Wertung :=
  if starr && verschoben then .ja else if !starr && !verschoben then .nein else .offen

/-- ‚Am `n`-ten Tag vor dem Wahltag bis `bis_` Minuten‘: rechtzeitig nach beiden Lesarten `ja`, nach keiner `nein`. -/
def rueck (wahltag n bis_ : Nat) (e : Eingang) : Wertung :=
  beide (bisZeit (wahltag - n) bis_ e) (bisZeit (werktag (wahltag - n)) bis_ e)

/-- Wer bis zum rechnerischen Tag um die Uhrzeit einlangt, ist nach beiden Lesarten rechtzeitig. -/
theorem rueck_starr_genuegt (wahltag n bis_ : Nat) (e : Eingang) (h : bisZeit (wahltag - n) bis_ e = true) :
    rueck wahltag n bis_ e = .ja := by
  have h2 : bisZeit (werktag (wahltag - n)) bis_ e = true := by
    have hle := werktag_nie_frueher (wahltag - n)
    simp only [bisZeit, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    omega
  simp [rueck, beide, h, h2]

/-- Ende einer vorwärts laufenden Frist von `n` Tagen nach dem Tag des Ereignisses (dieser zählt nicht mit, § 32 Abs 1 AVG), samt
    Verschiebung nach § 88 Abs 1. -/
def vorwaerts (ereignis n : Nat) : Nat := werktag (ereignis + n)

/-- Eine vorwärts laufende Frist endet nie vor dem rechnerischen Tag. -/
theorem vorwaerts_nie_frueher (ereignis n : Nat) : ereignis + n ≤ vorwaerts ereignis n :=
  werktag_nie_frueher _

/-- Wahltag Sonntag, 19. Jänner 2025: der 37. Tag davor ist ein Freitag (13. Dezember 2024); 13:00 ist rechtzeitig, 13:01 nicht. -/
example :
    rueck (Datum.toTag ⟨2025, 1, 19⟩) 37 780 ⟨Datum.toTag ⟨2024, 12, 13⟩, 780⟩ = .ja ∧
      rueck (Datum.toTag ⟨2025, 1, 19⟩) 37 780 ⟨Datum.toTag ⟨2024, 12, 13⟩, 781⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Wahlen.Stichzeit
