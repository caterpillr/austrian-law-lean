import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Strafmündigkeit im gerichtlichen Strafrecht (§§ 1, 4 JGG 1988, § 17 StGB)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 1 JGG: NOR40221713, § 4 JGG: NOR40093020,
§ 17 StGB: NOR12029558.

§ 1 Abs 1 JGG 1988 (Auszug): „Im Sinne dieses Bundesgesetzes ist
1. Unmündiger: wer das vierzehnte Lebensjahr noch nicht vollendet hat;
2. Jugendlicher: wer das vierzehnte, aber noch nicht das achtzehnte Lebensjahr vollendet hat;
3. Jugendstraftat: eine mit gerichtlicher Strafe bedrohte Handlung, die von einem Jugendlichen begangen wird;
[…]
5. Junger Erwachsener: wer das achtzehnte, aber noch nicht das einundzwanzigste Lebensjahr vollendet hat.“

§ 4 JGG 1988: „(1) Unmündige, die eine mit Strafe bedrohte Handlung begehen, sind nicht strafbar.
(2) Ein Jugendlicher, der eine mit Strafe bedrohte Handlung begeht, ist nicht strafbar, wenn
1. er aus bestimmten Gründen noch nicht reif genug ist, das Unrecht der Tat einzusehen oder nach dieser
   Einsicht zu handeln, oder
2. er vor Vollendung des sechzehnten Lebensjahres ein Vergehen begeht, ihn kein schweres Verschulden
   trifft und nicht aus besonderen Gründen die Anwendung des Jugendstrafrechts geboten ist, um den
   Jugendlichen von strafbaren Handlungen abzuhalten.“

§ 17 StGB: „(1) Verbrechen sind vorsätzliche Handlungen, die mit lebenslanger oder mit mehr als
dreijähriger Freiheitsstrafe bedroht sind. (2) Alle anderen strafbaren Handlungen sind Vergehen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0103987** (11Os85/96; 11Os86/96; 12Ns33/22g, `ECLI:AT:OGH0002:1996:RS0103987`):
  „Die Strafmündigkeit beginnt mit dem Ende jenes Tages, an dem das 14. Lebensjahr vollendet wird,
  also mit Ablauf des 14. Geburtstages.“
* **OGH RS0120816** (14Os25/06t; 15Os117/11m, `ECLI:AT:OGH0002:2006:RS0120816`): § 4 Abs 1 JGG ist
  eine unwiderlegliche gesetzliche Vermutung, die auch dann greift, wenn eine unmündige Person das
  Unrecht der Tat zu begreifen und danach zu handeln vermag.
* **OGH RS0086927** (13Os188/93; 12Os127/20y u. a., `ECLI:AT:OGH0002:1994:RS0086927`): § 4 Abs 2 Z 1
  JGG erfordert eine Entwicklungshemmung außergewöhnlichen Grades.
* **OGH RS0127375** (15Os117/11m; 11Os79/15z, `ECLI:AT:OGH0002:2011:RS0127375`): Die
  Sonderbestimmungen für Jugendliche gelten nicht analog für (junge) Erwachsene mit bloßer Reife eines
  Jugendlichen.
* **OGH RS0120333** (12Os114/05i, `ECLI:AT:OGH0002:2005:RS0120333`): Der Strafausschließungsgrund des
  § 4 Abs 2 Z 2 JGG ist selbst bei einem Vergehen mit Todesfolge anwendbar (anders als die Diversion
  nach § 7 Abs 1 JGG).

## Befunde

* Drei Strafmündigkeitsschwellen und eine vierte Grenze: unter 14 absolut straflos (§ 4 Abs 1,
  `unmuendig_nie_strafbar`), 14 bis 15 bedingt strafmündig mit doppeltem Schutz (Reife nach Z 1 und
  Vergehensprivileg nach Z 2), 16 bis 17 nur noch Reifeprüfung nach Z 1 (`sechzehn_kein_z2_schutz`),
  ab 18 kein § 4 JGG mehr (`erwachsen_kein_jgg_schutz`), bis 21 aber noch „junger Erwachsener“
  (§ 1 Abs 1 Z 5, etwa für mildere Strafrahmen nach § 19 JGG).
* Die Unterscheidung **Vergehen vs. Verbrechen** (§ 17 StGB) entscheidet bei 14- und 15-Jährigen:
  Bei einem Verbrechen hilft § 4 Abs 2 Z 2 nicht (`vierzehn_vergehen_vs_verbrechen`), selbst wenn kein
  schweres Verschulden vorliegt.
* Am 14. Geburtstag selbst ist der Täter nach OGH RS0103987 noch **nicht** strafmündig, erst am Tag
  danach (`am_vierzehnten_geburtstag_noch_straflos`). Das weicht von der zivilrechtlichen Regel
  (§ 903 Satz 1 ABGB) ab.
* Monotonie: Wer in einem jüngeren Alter nach § 4 strafbar ist, ist bei gleichen übrigen Umständen
  in einem höheren Alter erst recht strafbar (`aelter_nie_weniger_strafbar`).

## Nicht modelliert

* Allgemeine Schuldausschließungsgründe des StGB, insbesondere § 11 StGB (Zurechnungsunfähigkeit,
  gilt ab 14 statt § 4 Abs 1 JGG, vgl. RS0120816).
* Zweifelsregel des § 1 Abs 2 JGG (Verfahrensrecht), Strafrahmen (§ 5 JGG), Sonderregeln für junge
  Erwachsene (§ 19 JGG), Diversion (§§ 6–8 JGG).
* Ob eine Entwicklungshemmung außergewöhnlichen Grades (§ 4 Abs 2 Z 1), schweres Verschulden oder
  spezialpräventiver Bedarf (§ 4 Abs 2 Z 2) vorliegt: richterliche Wertung, daher Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.JGG.Strafmuendigkeit

open Grundlagen

/-- Die vier Altersgruppen des § 1 Abs 1 JGG 1988. -/
inductive Altersgruppe
  /-- Z 1: unter 14 Jahren. -/
  | unmuendig
  /-- Z 2: 14 bis unter 18 Jahren. -/
  | jugendlich
  /-- Z 5: 18 bis unter 21 Jahren. -/
  | jungerErwachsener
  /-- Ab 21 Jahren (vom JGG nicht mehr erfasst). -/
  | erwachsen
  deriving DecidableEq, Repr

/-- Einordnung nach vollendeten Lebensjahren (§ 1 Abs 1 JGG). -/
def altersgruppe (alter : Nat) : Altersgruppe :=
  if alter < 14 then .unmuendig
  else if alter < 18 then .jugendlich
  else if alter < 21 then .jungerErwachsener
  else .erwachsen

/-- § 17 StGB: Einteilung der strafbaren Handlungen. -/
inductive Deliktsart
  /-- § 17 Abs 2 StGB: alle strafbaren Handlungen, die keine Verbrechen sind. -/
  | vergehen
  /-- § 17 Abs 1 StGB: vorsätzliche Handlungen mit lebenslanger oder mehr als dreijähriger
      Freiheitsstrafe bedroht. -/
  | verbrechen
  deriving DecidableEq, Repr

/-- § 17 StGB aus Vorsatz und Strafdrohung (Höchststrafe in Monaten; `lebenslang = true` überschreibt). -/
def deliktsart (vorsaetzlich : Bool) (lebenslang : Bool) (hoechststrafeMonate : Nat) : Deliktsart :=
  if vorsaetzlich && (lebenslang || 36 < hoechststrafeMonate) then .verbrechen else .vergehen

/-- Sachverhalt zur Prüfung der Strafbarkeit nach § 4 JGG (ohne sonstige StGB-Schuldgründe). -/
structure Tat where
  /-- Alter zur Tatzeit (nach JGG-Zählung: ab Ablauf des Geburtstages, RS0103987). -/
  alter : Nat
  delikt : Deliktsart
  /-- § 4 Abs 2 Z 1: Der Täter ist reif genug, das Unrecht einzusehen und danach zu handeln. -/
  reif : Bool
  /-- § 4 Abs 2 Z 2: Den Täter trifft schweres Verschulden. -/
  schweresVerschulden : Bool
  /-- § 4 Abs 2 Z 2: Aus besonderen Gründen ist Jugendstrafrecht zur Abhaltung geboten. -/
  spezialpraeventionGeboten : Bool
  deriving DecidableEq, Repr

/-- § 4 JGG: Steht § 4 JGG der Strafbarkeit nicht entgegen? (`false` = straflos nach § 4 JGG). -/
def Tat.strafbarNachJGG (t : Tat) : Bool :=
  match altersgruppe t.alter with
  | .unmuendig => false
  | .jugendlich =>
      t.reif &&
      !(t.alter < 16 && decide (t.delikt = .vergehen) &&
        !t.schweresVerschulden && !t.spezialpraeventionGeboten)
  | .jungerErwachsener | .erwachsen => true

/-- Beginn der Strafmündigkeit am Kalendertag `tattag` nach OGH RS0103987: erst nach Ablauf des
    14. Geburtstages. -/
def strafmuendigAmTag (geb tattag : Datum) : Bool :=
  Datum.vollendetNachAblauf geb tattag 14

/-! ## Rechtsprechung -/

/-- OGH RS0103987 (`ECLI:AT:OGH0002:1996:RS0103987`): Am 14. Geburtstag selbst ist der Täter nach dem
    JGG noch nicht strafmündig, erst ab dem darauffolgenden Tag. -/
theorem am_vierzehnten_geburtstag_noch_straflos (geb : Datum) :
    strafmuendigAmTag geb (Datum.geburtstag geb 14) = false :=
  (Datum.am_geburtstag_unterschied geb 14).2

/-- OGH RS0120816 (`ECLI:AT:OGH0002:2006:RS0120816`): Unmündige unter 14 sind nie strafbar — selbst
    wenn sie reif genug sind und ein Verbrechen begehen. -/
theorem unmuendig_nie_strafbar (t : Tat) (h : t.alter < 14) : t.strafbarNachJGG = false := by
  have : altersgruppe t.alter = .unmuendig := by simp [altersgruppe, h]
  simp [Tat.strafbarNachJGG, this]

/-- OGH RS0127375 (`ECLI:AT:OGH0002:2011:RS0127375`): Ab 18 (auch für junge Erwachsene unter 21) greift
    § 4 JGG nicht mehr — mangelnde jugendliche Reife nach § 4 Abs 2 Z 1 befreit nicht. -/
theorem erwachsen_kein_jgg_schutz (t : Tat) (h : 18 ≤ t.alter) : t.strafbarNachJGG = true := by
  have h14 : ¬ t.alter < 14 := by omega
  have h18 : ¬ t.alter < 18 := by omega
  by_cases h21 : t.alter < 21 <;> simp [Tat.strafbarNachJGG, altersgruppe, h14, h18, h21]

/-! ## Weitere Sätze -/

/-- Mit 14 oder 15 schützt § 4 Abs 2 Z 2 bei einem Vergehen (ohne schweres Verschulden und ohne
    spezialpräventive Notwendigkeit), nicht aber bei einem Verbrechen. -/
theorem vierzehn_vergehen_vs_verbrechen :
    Tat.strafbarNachJGG ⟨14, .vergehen, true, false, false⟩ = false ∧
    Tat.strafbarNachJGG ⟨14, .verbrechen, true, false, false⟩ = true := by
  decide

/-- Ab 16 gilt § 4 Abs 2 Z 2 nicht mehr: Wer reif genug ist, ist auch bei einem leichten Vergehen
    strafbar. -/
theorem sechzehn_kein_z2_schutz (t : Tat) (h16 : 16 ≤ t.alter) (hr : t.reif = true) :
    t.strafbarNachJGG = true := by
  by_cases h18 : t.alter < 18
  · have h14 : ¬ t.alter < 14 := by omega
    have h16' : ¬ t.alter < 16 := by omega
    simp [Tat.strafbarNachJGG, altersgruppe, h14, h18, h16', hr]
  · exact erwachsen_kein_jgg_schutz t (by omega)

/-- Fahrlässige Taten sind nach § 17 StGB immer Vergehen, unabhängig von der Strafdrohung. -/
theorem fahrlaessig_immer_vergehen (l : Bool) (m : Nat) :
    deliktsart false l m = .vergehen := by
  simp [deliktsart]

/-- Monotonie: Wer jünger nach § 4 JGG strafbar ist, ist bei sonst gleichen Umständen älter erst
    recht strafbar. -/
theorem aelter_nie_weniger_strafbar (t : Tat) (b : Nat) (hab : t.alter ≤ b)
    (h : t.strafbarNachJGG = true) : ({ t with alter := b } : Tat).strafbarNachJGG = true := by
  by_cases h14 : t.alter < 14
  · rw [unmuendig_nie_strafbar t h14] at h; contradiction
  · by_cases hb18 : 18 ≤ b
    · exact erwachsen_kein_jgg_schutz { t with alter := b } hb18
    · have hta18 : t.alter < 18 := by omega
      have hb14 : ¬ b < 14 := by omega
      have hb18' : b < 18 := by omega
      simp only [Tat.strafbarNachJGG, altersgruppe, h14, hta18, hb14, hb18', ite_false, ite_true] at h ⊢
      have h16 : decide (b < 16) = true → decide (t.alter < 16) = true := by simp; omega
      revert h h16
      generalize decide (t.alter < 16) = a16
      generalize decide (b < 16) = b16
      generalize t.reif = rf
      generalize decide (t.delikt = .vergehen) = vg
      generalize t.schweresVerschulden = sv
      generalize t.spezialpraeventionGeboten = sp
      revert a16 b16 rf vg sv sp
      decide

end AustrianLawLean.JGG.Strafmuendigkeit
