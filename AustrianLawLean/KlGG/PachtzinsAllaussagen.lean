import AustrianLawLean.KlGG.Pachtzins

/-!
# Kleingartengesetz: Rückforderungsfristen für alle Leistungs- und Stichtage (§§ 5 Abs 4, 11 Abs 5 und 6)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, Fassung vom 13. Dezember 2026, CC BY 4.0.
Wortlaut der Stellen und Rechtsprechung: Kopf von `KlGG.Pachtzins` (§ 11 Abs 5 Satz 2, NOR12146556: „innerhalb eines Jahres, gerechnet vom Zeitpunkt der
Leistung“; § 5 Abs 4, NOR12146550, und § 11 Abs 6 Satz 1, NOR12146556: „innerhalb von drei Jahren, gerechnet vom Zeitpunkt der Leistung“). Dieses Modul ändert keine Definition;
es beweist über `abloeseRueckforderbar` und `pachtzinsRueckforderbar` Aussagen für alle Eingaben, wo `KlGG.Pachtzins` Einzelwerte prüft
(`rueckforderung_fristen_vergleich`: ‚nicht allgemein bewiesen‘).

## Was bewiesen ist (jede Regel und jeder Kalender; gültige Leistungsdaten ab dem Jahr 2000 nur bei `abloese_ja_pachtzins_ja`, `pachtzins_nein_abloese_nein`, `rueckforderbar_spaetere_leistung`)

* **Ist die Ablöse rückforderbar, ist es auch der Pachtzins** (`abloese_ja_pachtzins_ja`, `pachtzins_nein_abloese_nein`): Ist die überhöhte Ablöse am Stichtag rückforderbar (`ja`), ist es auch der überhöhte Pachtzins aus
  einer Leistung am selben Tag (zwei Zahlungen am selben Tag; ob eine Zahlung Ablöse oder Pachtzins ist, bleibt außerhalb des Modells); ist die Frist des Pachtzinses ohne Hemmung abgelaufen (`nein`), ist es auch die der Ablöse. Das ist ein Satz über die beiden Zahlen (ein und drei Jahre) im Modell, nicht über das Gesetz.
* **Monotonie im Stichtag** (`rueckforderbar_frueher`, `verspaetet_spaeter`): Wer an einem Tag zurückfordern kann, konnte es an jedem früheren Stichtag. Der Beginn (Stichtag nicht vor der Leistung) wird nicht geprüft: Auch für Stichtage vor der Leistung ist das Ergebnis `ja`, das Gesetz meint dort keine Rückforderung.
* **Monotonie in der Leistung** (`rueckforderbar_spaetere_leistung`): Eine spätere Leistung endet nicht früher.
* **Untere und obere Schranke des Endes** (`rueckforderbar_bis_rechnerisches_ende`, `verspaetet_nach_verschiebung`): Bis zum rechnerischen Ende ist `ja`, nach dem rechnerischen Ende plus 14 Tage
  (`AVG.Fristen.maxVerschiebung`, die Grenze der Verschiebung im Modell) `nein`; dazwischen verschiebt höchstens die Regel.
* **Art 5 EuFrÜb nie ungünstiger als § 903 Satz 3 ABGB** (`abgb903_ja_zivilrecht_ja`): Was nach § 903 Satz 3 allein rechtzeitig ist, ist es auch unter der Regel des Zivilrechts.
* **Entschiedener Karfreitag: nie offen** (`entschieden_nie_offen`): Der Ausgang `offen` kommt nur vor, wenn die Notifikation des Karfreitags offen ist.

Lesart (wie in `KlGG.Pachtzins`): Das Gesetz ordnet die Berechnung nicht an; gerechnet wird nach § 902 ABGB mit Klemmregel, ein Ende an einem freien Tag rückt nach der
Regel `r`. Die Hemmung (§ 11 Abs 6 Satz 2) ist nicht modelliert.

## Nicht modelliert

Die Sätze beweisen nichts über die Höhe der Ablöse oder des Pachtzinses (`KlGG.Pachtzins.betragZulaessig`), nichts über Fristen des § 11a und nichts über eine Hemmung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 Abs 4, 11 Abs 5 und 6 KlGG, Allaussagen | `abloese_ja_pachtzins_ja`, `rueckforderbar_frueher`, `abgb903_ja_zivilrecht_ja`

namespace AustrianLawLean.KlGG.PachtzinsAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KlGG.Pachtzins

/-- Hilfssatz (Lesart: Das rechnerische Ende ist der Tag `plusJahre`): Mehr Jahre enden rechnerisch nicht früher. -/
theorem plusJahre_tag_mono (d : Datum) (n n' : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) (h : n ≤ n') :
    (Datum.plusJahre d n).toTag ≤ (Datum.plusJahre d n').toTag :=
  Datum.plusMonate_mono_monate d (12 * n) (12 * n') hd h2000 (by omega)

/-- Hilfssatz: Die Verschiebung über `n` Schritte rückt höchstens um `n` Tage vor. -/
theorem verschiebeP_le_add (fr : AVG.Fristen.Tag → Bool) : ∀ (n t : Nat), Fristende.verschiebeP fr n t ≤ t + n := by
  intro n
  induction n with
  | zero => intro t; simp [Fristende.verschiebeP]
  | succ n ih =>
    intro t
    simp only [Fristende.verschiebeP]
    split
    · have h := ih (t + 1)
      exact Nat.le_trans h (Nat.le_of_eq (by rw [Nat.add_assoc, Nat.add_comm 1 n]))
    · exact Nat.le_add_right _ _

/-- Hilfssatz: Das späteste mögliche Fristende liegt höchstens `maxVerschiebung` Tage nach dem rechnerischen Ende. -/
theorem ende_spaet_le (r : Fristende.Regel) (k : Fristende.Fristkalender) (t : Nat) :
    (r.ende k t).spaet ≤ t + AVG.Fristen.maxVerschiebung := by
  have h1 := verschiebeP_le_add (r.frei k false) AVG.Fristen.maxVerschiebung t
  have h2 := verschiebeP_le_add (r.frei k true) AVG.Fristen.maxVerschiebung t
  rcases hk : k.karfreitagNotifiziert
  · rw [Fristende.ende_ja r k t hk]; exact h2
  · rw [Fristende.ende_nein r k t hk]; exact h1
  · rw [Fristende.ende_offen r k t hk, Fristende.aus_spaet]; exact h2

/-- **Ist die Ablöse rückforderbar, ist es auch der Pachtzins** (§ 11 Abs 5 Satz 2 gegen § 11 Abs 6 Satz 1): Ist eine überhöhte Ablöse am Stichtag rückforderbar (`ja`), ist es der überhöhte
    Pachtzins bei einer Leistung am selben Tag auch. Für jede Regel, jeden Kalender und jede Leistung ab dem Jahr 2000. -/
theorem abloese_ja_pachtzins_ja (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hd : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : abloeseRueckforderbar r k leistung stichtag = .ja) : pachtzinsRueckforderbar r k leistung stichtag = .ja := by
  unfold abloeseRueckforderbar rueckforderungInFrist at h
  unfold pachtzinsRueckforderbar rueckforderungInFrist
  have h1 := Fristende.le_frueh_of_rechtzeitig_ja _ _ h
  have h2 := (Fristende.ende_mono r k _ _ (plusJahre_tag_mono leistung 1 3 hd h2000 (by omega))).1
  exact Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans h1 h2)

/-- **Frist des Pachtzinses abgelaufen, Frist der Ablöse abgelaufen** (Gegenstück): Ist die Frist des Pachtzinses am Stichtag ohne Hemmung abgelaufen (`nein`; Hemmung nach § 5 Abs 4 Satz 2 und § 11 Abs 6 Satz 2 nicht modelliert), ist es die der Ablöse bei einer Leistung am selben Tag auch. -/
theorem pachtzins_nein_abloese_nein (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hd : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : pachtzinsRueckforderbar r k leistung stichtag = .nein) : abloeseRueckforderbar r k leistung stichtag = .nein := by
  unfold pachtzinsRueckforderbar rueckforderungInFrist at h
  unfold abloeseRueckforderbar rueckforderungInFrist
  have h1 := Fristende.spaet_lt_of_rechtzeitig_nein _ _ h
  have h2 := (Fristende.ende_mono r k _ _ (plusJahre_tag_mono leistung 1 3 hd h2000 (by omega))).2
  exact Fristende.rechtzeitig_nein_wenn_spaet_lt _ _ (Fristende.ende_frueh_le_spaet _ _ _) (Nat.lt_of_le_of_lt h2 h1)

/-- Anwendung auf Zahlen (Ablöse 10. Mai 2027): Am 10. Mai 2028 sind beide rückforderbar, am 10. Mai 2029 nur noch der Pachtzins. -/
example :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2029, 5, 10⟩ = .nein ∧
    pachtzinsRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ = .nein := by
  decide

/-- **Monotonie im Stichtag:** Ist die Rückforderung an einem Stichtag `ja`, ist sie es an jedem früheren Stichtag auch (für jede Frist von `jahre` Jahren, jede Regel,
    jeden Kalender). -/
theorem rueckforderbar_frueher (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung s s' : Datum) (jahre : Nat)
    (hs : s.toTag ≤ s'.toTag) (h : rueckforderungInFrist r k leistung s' jahre = .ja) :
    rueckforderungInFrist r k leistung s jahre = .ja := by
  unfold rueckforderungInFrist at h ⊢
  exact Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans hs (Fristende.le_frueh_of_rechtzeitig_ja _ _ h))

/-- **Monotonie im Stichtag (Gegenstück):** Ist die Rückforderung an einem Stichtag `nein`, ist sie es an jedem späteren Stichtag auch. -/
theorem verspaetet_spaeter (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung s s' : Datum) (jahre : Nat)
    (hs : s.toTag ≤ s'.toTag) (h : rueckforderungInFrist r k leistung s jahre = .nein) :
    rueckforderungInFrist r k leistung s' jahre = .nein := by
  unfold rueckforderungInFrist at h ⊢
  exact Fristende.rechtzeitig_nein_wenn_spaet_lt _ _ (Fristende.ende_frueh_le_spaet _ _ _)
    (Nat.lt_of_lt_of_le (Fristende.spaet_lt_of_rechtzeitig_nein _ _ h) hs)

/-- Anwendung: Ablöse am 10. Mai 2027, am 10. Mai 2028 `ja`, folglich auch am 1. Jänner 2028; am 11. Mai 2028 `nein`, folglich auch am 1. Jänner 2029. -/
example :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 1, 1⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2029, 1, 1⟩ = .nein := by
  decide

/-- **Monotonie in der Leistung:** Eine spätere Leistung ist am selben Stichtag nicht eher abgelaufen: War die frühere Leistung am Stichtag rückforderbar (`ja`), ist es die
    spätere auch (gültige Daten ab 2000, jede Zahl von Jahren). -/
theorem rueckforderbar_spaetere_leistung (r : Fristende.Regel) (k : Fristende.Fristkalender) (a b stichtag : Datum) (jahre : Nat)
    (ha : a.gueltig = true) (hb : b.gueltig = true) (h2000 : 2000 ≤ a.jahr) (hle : Datum.le a b = true)
    (h : rueckforderungInFrist r k a stichtag jahre = .ja) : rueckforderungInFrist r k b stichtag jahre = .ja := by
  unfold rueckforderungInFrist at h ⊢
  have h1 := Fristende.le_frueh_of_rechtzeitig_ja _ _ h
  have h3 : (Datum.plusJahre a jahre).toTag ≤ (Datum.plusJahre b jahre).toTag :=
    Datum.plusMonate_mono a b (12 * jahre) ha hb h2000 hle
  have h2 := (Fristende.ende_mono r k _ _ h3).1
  exact Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans h1 h2)

/-- Anwendung: Eine Ablöse am 28. Februar 2027 endet am 28. Februar 2028 (Montag), eine am 1. März 2027 am 1. März 2028: Am 29. Februar 2028 ist die frühere
    nicht mehr, die spätere noch rückforderbar. -/
example :
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 2, 28⟩ ⟨2028, 2, 28⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 2, 28⟩ ⟨2028, 2, 29⟩ = .nein ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja := by
  decide

/-- **Untere Schranke:** Bis zum rechnerischen Ende (`plusJahre`) ist die Rückforderung immer `ja` (der Beginn, Stichtag nicht vor der Leistung, wird nicht geprüft), gleich welche Regel und welcher Kalender gilt und wie der Karfreitag gewertet wird. -/
theorem rueckforderbar_bis_rechnerisches_ende (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum) (jahre : Nat)
    (h : stichtag.toTag ≤ (Datum.plusJahre leistung jahre).toTag) :
    rueckforderungInFrist r k leistung stichtag jahre = .ja := by
  unfold rueckforderungInFrist
  exact Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans h (Fristende.ende_frueh_nie_frueher _ _ _))

/-- **Obere Schranke:** Mehr als `maxVerschiebung` (14) Tage nach dem rechnerischen Ende ist die Rückforderung immer `nein`, gleich welche Regel und welcher Kalender gilt.
    Die Zahl 14 ist die Grenze der Verschiebung im Modell (`AVG.Fristen.maxVerschiebung`), keine Zahl des Gesetzes; scharf ist sie hier nicht (die längste Verschiebung im Kalender
    sind wenige Tage). -/
theorem verspaetet_nach_verschiebung (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum) (jahre : Nat)
    (h : (Datum.plusJahre leistung jahre).toTag + AVG.Fristen.maxVerschiebung < stichtag.toTag) :
    rueckforderungInFrist r k leistung stichtag jahre = .nein := by
  unfold rueckforderungInFrist
  exact Fristende.rechtzeitig_nein_wenn_spaet_lt _ _ (Fristende.ende_frueh_le_spaet _ _ _)
    (Nat.lt_of_le_of_lt (ende_spaet_le r k _) h)

/-- Anwendung: Das Jahr der Ablöse vom 10. Mai 2027 endet rechnerisch am 10. Mai 2028; bis dahin `ja` für jede Regel, am 25. Mai (mehr als 14 Tage nach dem rechnerischen Ende) `nein` für jede Regel. -/
example :
    abloeseRueckforderbar .keine beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    abloeseRueckforderbar .abgb903 beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    abloeseRueckforderbar .keine beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 25⟩ = .nein ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 25⟩ = .nein := by
  decide

/-- **Art 5 EuFrÜb nie ungünstiger als § 903 Satz 3 ABGB:** Ist eine Rückforderung nach der Rechnung des § 903 Satz 3 allein (nur Sonntag und anerkannter Feiertag verschieben)
    rechtzeitig (`ja`), ist sie es auch unter der Regel des Zivilrechts (Art 5: zusätzlich Samstag), für jede Frist und jeden Kalender. -/
theorem abgb903_ja_zivilrecht_ja (k : Fristende.Fristkalender) (leistung stichtag : Datum) (jahre : Nat)
    (h : rueckforderungInFrist .abgb903 k leistung stichtag jahre = .ja) :
    rueckforderungInFrist Fristende.Regel.zivilrecht k leistung stichtag jahre = .ja := by
  unfold rueckforderungInFrist at h ⊢
  have h1 := Fristende.le_frueh_of_rechtzeitig_ja _ _ h
  have h2 : (Fristende.Regel.abgb903.ende k (Datum.plusJahre leistung jahre).toTag).frueh ≤
      (Fristende.Regel.zivilrecht.ende k (Datum.plusJahre leistung jahre).toTag).frueh := by
    rcases hk : k.karfreitagNotifiziert
    · rw [Fristende.ende_ja _ k _ hk, Fristende.ende_ja _ k _ hk]
      exact Nat.le_trans (Fristende.ende_abgb903_le_art5 k true _) (Nat.le_refl _)
    · rw [Fristende.ende_nein _ k _ hk, Fristende.ende_nein _ k _ hk]
      exact Fristende.ende_abgb903_le_art5 k false _
    · rw [Fristende.ende_offen _ k _ hk, Fristende.ende_offen _ k _ hk, Fristende.aus_frueh, Fristende.aus_frueh]
      exact Fristende.ende_abgb903_le_art5 k false _
  exact Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans h1 h2)

/-- Anwendung: Ablöse am 10. Juni 2028 (Samstag + ein Jahr = Sonntag, 10. Juni 2029): unter § 903 Satz 3 allein rückt das Ende auf Montag, 11. Juni, und der 11. Juni ist `ja`; unter der Regel
    des Zivilrechts ebenso (`ja`), der 12. Juni in beiden `nein`. -/
example :
    abloeseRueckforderbar .abgb903 beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 11⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 11⟩ = .ja ∧
    abloeseRueckforderbar .abgb903 beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 12⟩ = .nein ∧
    abloeseRueckforderbar .zivilrecht beispielKalender ⟨2028, 6, 10⟩ ⟨2029, 6, 12⟩ = .nein := by
  decide

/-- **Entschiedener Karfreitag: nie offen:** Ist die Notifikation des Karfreitags entschieden (`ja` oder `nein`), ist die Rückforderung für jede Regel, Leistung und
    jeden Stichtag entweder `ja` oder `nein`. `offen` entsteht in diesem Modul nur über die offene Notifikation (§ 903 Satz 3 ABGB ordnet sie nicht; Lesart). -/
theorem entschieden_nie_offen (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum) (jahre : Nat)
    (hk : k.karfreitagNotifiziert ≠ .offen) :
    rueckforderungInFrist r k leistung stichtag jahre ≠ .offen := by
  unfold rueckforderungInFrist
  obtain ⟨x, hx⟩ := Fristende.ende_entschieden r k (Datum.plusJahre leistung jahre).toTag hk
  rw [hx]
  simp [Fristende.Ende.rechtzeitig, Wertung.ofBool]
  split <;> simp

/-- Anwendung: Mit entschiedener Notifikation (`ja`) ist die Ablöse vom 10. Mai 2027 am Stichtag 10. Mai 2028 `ja` und am 11. Mai `nein`, nie `offen`. -/
example :
    abloeseRueckforderbar .zivilrecht (Fristende.argKalender .ja) ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja ∧
    abloeseRueckforderbar .zivilrecht (Fristende.argKalender .ja) ⟨2027, 5, 10⟩ ⟨2028, 5, 11⟩ = .nein := by
  decide

end AustrianLawLean.KlGG.PachtzinsAllaussagen
