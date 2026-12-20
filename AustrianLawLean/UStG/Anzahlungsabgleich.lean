import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.UStG.Veranlagung

/-!
# Anzahlungen vor Leistung und Endrechnung
UStG § 11 Abs 1 Z 4, § 12 Abs 1 Z 1 lit b und § 19 Abs 2 Z 1 lit a.
Ein Auftrag und Steuersatz, vollständige Zahlung jeder ausgewiesenen Tranche.
Die Beträge der Teilrechnungen sind mit der gewählten Rundung (`Steuersatz.Rundung`) gerechnet; das UStG schreibt keine
Rundung vor, sie ist eine Eingabe ohne Voreinstellung. Alle sonstigen Voraussetzungen des Vorsteuerabzugs (Pkw,
Reverse Charge, Anteil) prüft `Vorsteuer.abzug`; dieses Modul bestimmt nur den Beginn des Abzugs und den Rest der
Endrechnung. Keine Teil-Leistungen, Rückabwicklung oder taggleiche Abfolge ohne Uhrzeit.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 11 (NOR40273699).

Zitate:
* **§ 11 Abs 1 Z 4 Satz 2 UStG:** „Wird eine Endrechnung erteilt, so sind in ihr die vor Ausführung der Lieferung oder sonstigen Leistung vereinnahmten Teilentgelte und die auf sie entfallenden Steuerbeträge abzusetzen, wenn über die Teilentgelte Rechnungen im Sinne dieses Absatzes ausgestellt worden sind.“
* **§ 12 Abs 1 Z 1 lit b UStG:** „Soweit in den Fällen der lit. a der gesondert ausgewiesene Steuerbetrag auf eine Zahlung vor Ausführung der Umsätze entfällt, ist er bereits abziehbar, wenn die Rechnung vorliegt und die Zahlung geleistet worden ist.“
* **§ 19 Abs 2 Z 1 lit a Satz 2 UStG:** „Wird das Entgelt oder ein Teil des Entgeltes vereinnahmt, bevor die Leistung ausgeführt worden ist, so entsteht insoweit die Steuerschuld mit Ablauf des Voranmeldungszeitraumes, in dem das Entgelt vereinnahmt worden ist;“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 12 (NOR40263528)
* UStG 1994 § 19 (NOR40273700)

## Rechtsprechung
EuGH C-419/02 BUPA betrifft unbestimmte künftige Lieferungen. Eine hinreichend bestimmte Leistung wird hier vorausgesetzt. Terra Baubedarf (C-152/02) ist nur ein Vergleich zum Rechnungsbesitz.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026): 69 Mutanten, 58 gültig, 58 getötet, 0 überlebt, 11 ungültig. Keine Zeile offen. Die Hilfssätze (`le_refl'`, `le_of_not_le'`, `lt_of_not_lt_ne'`) und `steuerschuld_monat` haben keinen brechenden Mutanten.

## Nicht modelliert
Nur Zahlung vor Leistung und Absetzung in der Endrechnung. Rechnungseigenschaft und allgemeines Abzugsrecht sind Voraussetzungen.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p11/abs1/z1-2, 10004873/p11/abs1/z2a, 10004873/p11/abs1/z3, 10004873/p11/abs1/z4/satz1, 10004873/p11/abs1a, 10004873/p11/abs2-15: Nur Zahlung vor Leistung und Absetzung in der Endrechnung. Rechnungseigenschaft und allgemeines Abzugsrecht sind Voraussetzungen.
@nicht-modelliert 10004873/p12/abs1/satz1, 10004873/p12/abs1/z1/lita, 10004873/p12/abs1/z2-3, 10004873/p12/abs1/s1, 10004873/p12/abs1/strich1-4, 10004873/p12/abs1/s2: Nur Zahlung vor Leistung und Absetzung in der Endrechnung. Rechnungseigenschaft und allgemeines Abzugsrecht sind Voraussetzungen.
@nicht-modelliert 10004873/p12/abs2-15: Nur Zahlung vor Leistung und Absetzung in der Endrechnung. Rechnungseigenschaft und allgemeines Abzugsrecht sind Voraussetzungen.
## Befunde

* **Der Abzug beginnt mit dem späteren von Rechnung und Zahlung, und nie ab dem Leistungstag
  (`abzugsbeginn_zwischen`):** § 12 Abs 1 Z 1 lit b nennt Rechnung und Zahlung als hinreichende Voraussetzungen. Im
  Modell ist das der frühestmögliche Beginn. Eine Zahlung oder ein Rechnungseingang am Leistungstag ist ohne Uhrzeit
  nicht als Anzahlung entscheidbar (`Beginn.abfolgeOffen`); später als die Leistung heißt `Beginn.keineAnzahlung`
  (die allgemeine Prüfung nach der Leistung gilt).
* **Die Steuerschuld einer Anzahlung entsteht am Ende des Voranmeldungszeitraums der Zahlung
  (`steuerschuld_monat`, `steuerschuld_quartal`):** Bei Quartalsmeldung bedeutet das für Leistung im Juli und
  Zahlung im April das Ende des zweiten Quartals. Liegt dieses Ende hinter dem Leistungsmonat, bleibt das Verhältnis
  zu § 19 Abs 2 Z 1 lit a Satz 1 offen (`Steuerschuld.verhaeltnisSatz1Offen`).
* **Die Endrechnung setzt Entgelt und Steuer der bezahlten Teilrechnungen ab, nichts geht verloren
  (`anzahlung_steuer_erhalten`, `anzahlung_netto_erhalten`).** Unbezahlte Teilrechnungen bleiben stehen. Bleibt bei
  vollständig abgesetztem Entgelt ein Cent-Rest der Steuer, ist das offen (`Endrechnung.centrestOffen`, Beispiel am
  Ende).
* **Die Rundung ist eine Eingabe.** Weicht der Steuerbetrag einer Teilrechnung von der Steuer nach Satz und gewählter
  Rundung ab, entscheidet das Modul nicht (`Beginn.steuerWeichtAb`, `Endrechnung.steuerWeichtAb`): Das Gesetz schreibt keine Rundung vor.
* Die Belegidentität muss verlässlich sein. Mehrere Sätze, Rückzahlungen und nicht auflösbare taggleiche Abfolgen
  bleiben gesonderte Fälle. Ergänzt den Ratenfall nach Leistung aus `Vorsteuer.abzugBeiRaten`. Die erstmalige Ausübung
  setzt Rechnungsbesitz voraus. EuGH C-152/02 Terra Baubedarf betrifft keine rückwirkende Berichtigung. Bei nicht
  stornierten Teilrechnungen ist § 11 Abs 12 separat zu prüfen.
-/
-- Modultabelle: Anzahlungen und Endrechnungen | `anzahlung_steuer_erhalten`, `anzahlung_netto_erhalten`, `abzugsbeginn_zwischen`, `steuerschuld_monat`, `steuerschuld_quartal`
namespace AustrianLawLean.UStG.Anzahlungsabgleich
open AustrianLawLean.Grundlagen
open AustrianLawLean.UStG.Steuersatz (Rundung Satz)

/-- Eine Teilrechnung über eine Anzahlung. -/
structure Tranche where
  /-- Kennung der Teilrechnung (verschieden je Tranche). -/
  id : Nat
  /-- Entgelt der Teilrechnung in Cent. -/
  netto : Nat
  /-- Ausgewiesene Steuer in Cent. -/
  steuer : Nat
  /-- Ausstellungsdatum. -/
  ausstellung : Datum
  /-- Tag, an dem die Rechnung beim Empfänger vorliegt. -/
  eingang : Datum
  /-- Tag der Zahlung; `none`: nicht bezahlt. -/
  zahlung : Option Datum
  deriving Repr, DecidableEq

/-- Die Ausgänge der Frage, ab wann der Abzug einer Anzahlung möglich ist. Jeder Ausgang hat genau eine Bedeutung. -/
inductive Beginn where
  /-- Frühester Beginn des Abzugs nach § 12 Abs 1 Z 1 lit b. -/
  | ab (tag : Datum)
  /-- Keine Anzahlung im Sinne der lit b: nicht bezahlt, oder Zahlung oder Rechnung erst nach der Leistung (hier nicht
      entschieden; es gilt die allgemeine Prüfung nach der Leistung) oder Teilrechnung ohne Steuerbetrag. -/
  | keineAnzahlung
  /-- Zahlung oder Rechnungseingang am Leistungstag: Ohne Uhrzeit ist nicht entscheidbar, ob vor der Leistung. -/
  | abfolgeOffen
  /-- Unmögliche Eingabe: ungültiges Datum, Ausstellung nach Eingang oder Teilrechnung ohne Entgelt. -/
  | unmoeglich
  /-- Der ausgewiesene Steuerbetrag weicht von der Steuer nach Satz und gewählter Rundung ab; das Gesetz schreibt keine
      Rundung vor, das Modul entscheidet das nicht. -/
  | steuerWeichtAb
  deriving DecidableEq, Repr

/-- Ob die Eingaben der Teilrechnung möglich sind: gültige Daten, Ausstellung nicht nach Eingang, Entgelt größer null. -/
def Tranche.moeglich (t : Tranche) : Bool :=
  t.ausstellung.gueltig && t.eingang.gueltig && t.ausstellung.le t.eingang && decide (0 < t.netto) &&
    match t.zahlung with | none => true | some p => p.gueltig

/-- § 12 Abs 1 Z 1 lit b: Der frühestmögliche Beginn des Abzugs für eine vor der Leistung bezahlte und belegte
    Anzahlung: der spätere der beiden Tage Rechnungseingang und Zahlung. Bei späterem Rechnungseingang oder späterer
    Zahlung bleibt die allgemeine Prüfung nach der Leistung erforderlich (`Beginn.keineAnzahlung`).
    @key 10004873/p12/abs1/z1/litb
    -/
def abzugsbeginn (leistung : Datum) (t : Tranche) : Beginn :=
  if !(leistung.gueltig && t.moeglich) then .unmoeglich
  else match t.zahlung with
    | none => .keineAnzahlung
    | some p =>
      if decide (t.steuer = 0) || leistung.lt p || leistung.lt t.eingang then .keineAnzahlung
      else if p == leistung || t.eingang == leistung then .abfolgeOffen
      else .ab (if p.le t.eingang then t.eingang else p)

/-- Die Ausgänge der Endrechnung. -/
inductive Endrechnung where
  /-- Entgelt und Steuer, die nach Absetzen der vor der Leistung bezahlten Teilrechnungen bleiben (in Cent). -/
  | rest (netto steuer : Nat)
  /-- Eine Zahlung am Leistungstag: ohne Uhrzeit nicht entscheidbar, ob eine Anzahlung. -/
  | abfolgeOffen
  /-- Das Entgelt ist ganz abgesetzt, die Steuer nicht (oder umgekehrt ist die Steuer ganz abgesetzt, das Entgelt
      nicht): ein Cent-Rest, über den das Gesetz nichts sagt. -/
  | centrestOffen
  /-- Unmögliche Eingabe: ungültiges Datum, doppelte Kennung, Teilrechnung ohne Entgelt oder mehr abgesetzt als die
      Endrechnung ausweist. -/
  | unmoeglich
  /-- Der Steuerbetrag einer Teilrechnung oder der Endrechnung weicht von der Steuer nach Satz und gewählter Rundung ab. -/
  | steuerWeichtAb
  deriving DecidableEq, Repr

/-- Die vor der Leistung bezahlten Teilrechnungen (Zahlung vor dem Leistungstag). -/
def vorLeistung (leistung : Datum) (ts : List Tranche) : List Tranche :=
  ts.filter fun t => t.zahlung.any (fun p => p.lt leistung)

/-- § 11 Abs 1 Z 4 Satz 2, Ausstellerseite: In der Endrechnung über `netto` und `steuer` sind die vor der Leistung
    bezahlten Teilrechnungen abzusetzen. Alle angeführten Teilrechnungen sind spätestens zur Endabrechnung
    ausgestellt. Satz und Steuer extern geprüft (`geprueftRest`). Unbezahlte Teilrechnungen werden nicht abgesetzt.
    Keine Überzahlung.
    @key 10004873/p11/abs1/z4/satz2
    -/
def rest (leistung : Datum) (netto steuer : Nat) (ts : List Tranche) : Endrechnung :=
  if !(leistung.gueltig && decide (ts.map Tranche.id).Nodup && ts.all Tranche.moeglich) then .unmoeglich
  else if ts.any (fun t => t.zahlung == some leistung) then .abfolgeOffen
  else
    let n := ((vorLeistung leistung ts).map Tranche.netto).sum
    let s := ((vorLeistung leistung ts).map Tranche.steuer).sum
    if !(decide (n ≤ netto) && decide (s ≤ steuer)) then .unmoeglich
    else if (n == netto) != (s == steuer) then .centrestOffen
    else .rest (netto - n) (steuer - s)

/-- Nichts geht verloren: Was die Endrechnung als Rest ausweist, zusammen mit der Steuer der vor der Leistung bezahlten
    Teilrechnungen, ist die Steuer der Endrechnung. -/
theorem anzahlung_steuer_erhalten (d : Datum) (n s : Nat) (ts : List Tranche) (x y : Nat)
    (h : rest d n s ts = .rest x y) :
    y + ((vorLeistung d ts).map Tranche.steuer).sum = s := by
  unfold rest at h
  dsimp only at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  rename_i h3 h4
  simp only [Endrechnung.rest.injEq] at h
  simp at h3
  omega

/-- Dasselbe für das Entgelt. -/
theorem anzahlung_netto_erhalten (d : Datum) (n s : Nat) (ts : List Tranche) (x y : Nat)
    (h : rest d n s ts = .rest x y) :
    x + ((vorLeistung d ts).map Tranche.netto).sum = n := by
  unfold rest at h
  dsimp only at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  rename_i h3 h4
  simp only [Endrechnung.rest.injEq] at h
  simp at h3
  omega

/-- Die Ausgänge der Frage nach dem Ende der Steuerschuld einer Vorauszahlung. -/
inductive Steuerschuld where
  /-- Die Steuerschuld entsteht mit Ablauf dieses Tages (Ende des Voranmeldungszeitraums der Zahlung). -/
  | ende (tag : Datum)
  /-- Das Entgelt ist nicht vor der Leistung vereinnahmt; Satz 2 gilt nicht. -/
  | keineVorauszahlung
  /-- Zahlung am Leistungstag: ohne Uhrzeit nicht entscheidbar, ob vor der Leistung. -/
  | abfolgeOffen
  /-- Das Ende des Voranmeldungszeitraums liegt nach dem Leistungsmonat desselben Jahres; das Verhältnis zu Satz 1
      (Ablauf des Leistungsmonats) sagt das Gesetz nicht. -/
  | verhaeltnisSatz1Offen
  /-- Unmögliche Eingabe: ungültiges Datum. -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 19 Abs 2 Z 1 lit a Satz 2, Sollbesteuerung: Wird das Entgelt vor der Leistung vereinnahmt (unabhängig vom
    Zugang einer Rechnung), entsteht die Steuerschuld insoweit mit Ablauf des Voranmeldungszeitraums (Monat oder
    Quartal) der Vereinnahmung.
    @key 10004873/p19/abs2/z1/lita/satz2
    -/
def steuerschuld (z : Veranlagung.Zeitraum) (leistung geld : Datum) : Steuerschuld :=
  if !(leistung.gueltig && geld.gueltig) then .unmoeglich
  else if leistung.lt geld then .keineVorauszahlung
  else if geld == leistung then .abfolgeOffen
  else
    let m := match z with | .monat => geld.monat | .quartal => (geld.monat + 2) / 3 * 3
    -- Kein Vorrang des späteren Quartalsendes vor einem früheren Leistungsmonat.
    if geld.jahr < leistung.jahr ∨ m ≤ leistung.monat then .ende ⟨geld.jahr, m, Datum.tageImMonat geld.jahr m⟩
    else .verhaeltnisSatz1Offen

/-- Bei Monatsmeldung endet die Steuerschuld am letzten Tag des Monats der Zahlung. -/
theorem steuerschuld_monat (l g e : Datum) (h : steuerschuld .monat l g = .ende e) :
    e = ⟨g.jahr, g.monat, Datum.tageImMonat g.jahr g.monat⟩ := by
  unfold steuerschuld at h
  dsimp only at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h
  · injection h with h; exact h.symm
  · contradiction

/-- Bei Quartalsmeldung endet die Steuerschuld am Ende des Quartals der Zahlung: Der Endmonat liegt höchstens zwei
    Monate nach dem Zahlungsmonat, ist durch 3 teilbar und nicht früher als dieser. -/
theorem steuerschuld_quartal (l g e : Datum) (h : steuerschuld .quartal l g = .ende e) :
    e.jahr = g.jahr ∧ g.monat ≤ e.monat ∧ e.monat ≤ g.monat + 2 ∧ e.monat % 3 = 0 := by
  unfold steuerschuld at h
  dsimp only at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h
  · injection h with h
    subst h
    show g.jahr = g.jahr ∧ g.monat ≤ (g.monat + 2) / 3 * 3 ∧ (g.monat + 2) / 3 * 3 ≤ g.monat + 2 ∧
      (g.monat + 2) / 3 * 3 % 3 = 0
    omega
  · contradiction

/-- Die Steuer einer Teilrechnung oder der Endrechnung ist die Steuer nach Satz und gewählter Rundung: Sonst
    entscheidet das Modul nicht (`steuerWeichtAb`). -/
def Tranche.steuerPasst (rundung : Rundung) (satz : Satz) (t : Tranche) : Bool :=
  t.steuer == rundung.steuer satz t.netto

/-- Den Beginn des Abzugs nur für eine Teilrechnung mit der Steuer nach Satz und Rundung bestimmen. Die Rundung ist
    eine Eingabe ohne Voreinstellung. -/
def geprueftBeginn (rundung : Rundung) (satz : Satz) (d : Datum) (t : Tranche) : Beginn :=
  if !t.steuerPasst rundung satz then .steuerWeichtAb else abzugsbeginn d t

/-- Den Rest der Endrechnung nur bestimmen, wenn alle Teilrechnungen und die Endrechnung die Steuer nach Satz und
    gewählter Rundung ausweisen. Die Rundung ist eine Eingabe ohne Voreinstellung. -/
def geprueftRest (rundung : Rundung) (satz : Satz) (d : Datum) (netto : Nat) (ts : List Tranche) : Endrechnung :=
  if ts.all (Tranche.steuerPasst rundung satz) then rest d netto (rundung.steuer satz netto) ts
  else .steuerWeichtAb

/-- Hilfssatz: Jeder Tag liegt nicht nach sich selbst. -/
private theorem le_refl' (d : Datum) : d.le d = true := by
  simp [Datum.le]

/-- Hilfssatz: Liegt `a` nicht vor oder gleich `b`, liegt `b` vor oder gleich `a`. -/
private theorem le_of_not_le' (a b : Datum) (h : a.le b = false) : b.le a = true := by
  obtain ⟨a1, a2, a3⟩ := a
  obtain ⟨b1, b2, b3⟩ := b
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.or_eq_false_iff,
    Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne, ne_eq] at *
  omega

/-- Hilfssatz: Liegt `a` nicht vor `b` und ist `b` nicht gleich `a`, liegt `b` vor `a`. -/
private theorem lt_of_not_lt_ne' (a b : Datum) (h : a.lt b = false) (hne : (b == a) = false) :
    b.lt a = true := by
  obtain ⟨a1, a2, a3⟩ := a
  obtain ⟨b1, b2, b3⟩ := b
  simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.or_eq_false_iff,
    Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne, ne_eq, Datum.mk.injEq] at *
  omega

/-- Der Abzug beginnt nie vor der Zahlung und nie vor dem Rechnungseingang, und stets vor der Leistung. -/
theorem abzugsbeginn_zwischen (l : Datum) (t : Tranche) (b : Datum) (h : abzugsbeginn l t = .ab b) :
    ∃ p, t.zahlung = some p ∧ p.le b = true ∧ t.eingang.le b = true ∧ b.lt l = true := by
  unfold abzugsbeginn at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  rename_i p hp
  split at h <;> try contradiction
  rename_i h1
  split at h <;> try contradiction
  rename_i h2
  refine ⟨p, hp, ?_⟩
  injection h with h
  simp only [Bool.not_eq_true, Bool.or_eq_false_iff, decide_eq_false_iff_not] at h1 h2
  obtain ⟨⟨_, h1a⟩, h1b⟩ := h1
  obtain ⟨h2a, h2b⟩ := h2
  split at h
  · rename_i hle
    subst h
    exact ⟨hle, le_refl' _, lt_of_not_lt_ne' _ _ h1b h2b⟩
  · rename_i hle
    subst h
    have hle' : p.le t.eingang = false := by simpa using hle
    exact ⟨le_refl' _, le_of_not_le' _ _ hle', lt_of_not_lt_ne' _ _ h1a h2a⟩

private def beispielRate : Tranche := ⟨1,300000,60000,⟨2026,2,28⟩,⟨2026,3,1⟩,some ⟨2026,4,1⟩⟩

/-- Der Beginn: der spätere von Rechnung (1. 3.) und Zahlung (1. 4.); später als die Leistung, am Leistungstag, ohne
    Zahlung, mit ungültigem Datum oder ohne Steuerbetrag ergibt je einen eigenen Ausgang. -/
example : abzugsbeginn ⟨2026,5,1⟩ beispielRate = .ab ⟨2026,4,1⟩ ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with zahlung := some ⟨2026,3,1⟩, eingang := ⟨2026,3,5⟩} = .ab ⟨2026,3,5⟩ ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with zahlung := some ⟨2026,5,2⟩} = .keineAnzahlung ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with eingang := ⟨2026,5,2⟩, ausstellung := ⟨2026,5,1⟩} = .keineAnzahlung ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with zahlung := none} = .keineAnzahlung ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with steuer := 0} = .keineAnzahlung ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with zahlung := some ⟨2026,5,1⟩} = .abfolgeOffen ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with eingang := ⟨2026,5,1⟩} = .abfolgeOffen ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with eingang := ⟨2026,2,31⟩} = .unmoeglich ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with ausstellung := ⟨2026,3,2⟩} = .unmoeglich ∧
    abzugsbeginn ⟨2026,5,1⟩ {beispielRate with netto := 0} = .unmoeglich ∧
    Tranche.moeglich {beispielRate with netto := 1} = true ∧ Tranche.moeglich {beispielRate with netto := 0} = false := by decide

/-- Die Endrechnung: Die bezahlte Teilrechnung wird abgesetzt, die unbezahlte bleibt, eine doppelte Kennung, eine
    Zahlung am Leistungstag, eine Überzahlung und ein Cent-Rest haben je einen eigenen Ausgang. -/
example : rest ⟨2026,5,1⟩ 1000000 200000 [beispielRate] = .rest 700000 140000 ∧
    rest ⟨2026,5,1⟩ 1000000 200000 [beispielRate,beispielRate] = .unmoeglich ∧
    rest ⟨2026,5,1⟩ 1000000 200000 [beispielRate,{beispielRate with id := 2}] = .rest 400000 80000 ∧
    rest ⟨2026,5,1⟩ 1000000 200000 [{beispielRate with zahlung := none}] = .rest 1000000 200000 ∧
    rest ⟨2026,5,1⟩ 1000000 200000 [{beispielRate with zahlung := some ⟨2026,5,1⟩}] = .abfolgeOffen ∧
    rest ⟨2026,5,1⟩ 300000 60001 [beispielRate] = .centrestOffen ∧
    rest ⟨2026,5,1⟩ 400000 60000 [beispielRate] = .centrestOffen ∧
    rest ⟨2026,5,1⟩ 300000 59999 [beispielRate] = .unmoeglich ∧
    rest ⟨2026,5,1⟩ 300000 60000 [{beispielRate with eingang := ⟨2026,2,31⟩}] = .unmoeglich := by decide

/-- Das Ende der Steuerschuld: Quartalsende bei Leistung im Juli und Zahlung im April; Ende des Monats bei
    Monatsmeldung; Zahlung nach der Leistung, am Leistungstag, Quartalsende nach dem Leistungsmonat und ungültiges
    Datum haben je einen eigenen Ausgang. -/
example : steuerschuld .quartal ⟨2026,7,1⟩ ⟨2026,4,1⟩ = .ende ⟨2026,6,30⟩ ∧
    steuerschuld .monat ⟨2026,7,1⟩ ⟨2026,4,1⟩ = .ende ⟨2026,4,30⟩ ∧
    steuerschuld .monat ⟨2026,5,1⟩ ⟨2026,5,1⟩ = .abfolgeOffen ∧
    steuerschuld .monat ⟨2026,5,1⟩ ⟨2026,5,2⟩ = .keineVorauszahlung ∧
    steuerschuld .quartal ⟨2026,5,1⟩ ⟨2026,4,1⟩ = .verhaeltnisSatz1Offen ∧
    steuerschuld .quartal ⟨2026,6,15⟩ ⟨2026,4,1⟩ = .ende ⟨2026,6,30⟩ ∧
    steuerschuld .monat ⟨2026,4,20⟩ ⟨2026,4,10⟩ = .ende ⟨2026,4,30⟩ ∧
    steuerschuld .quartal ⟨2027,1,15⟩ ⟨2026,11,1⟩ = .ende ⟨2026,12,31⟩ ∧
    steuerschuld .monat ⟨2026,5,1⟩ ⟨2026,2,30⟩ = .unmoeglich := by decide

/-- Die Rundung als Eingabe: Eine Teilrechnung über 100,03 Euro netto mit 20,01 Euro Steuer passt zur kaufmännischen,
    nicht zur abgeschnittenen Rundung; mit 20,00 Euro Steuer umgekehrt. Die Steuer nach Satz und Rundung entscheidet,
    ob das Modul den Beleg bestimmt oder `steuerWeichtAb` meldet. -/
example : geprueftBeginn .kaufmaennisch .normal ⟨2026,5,1⟩ {beispielRate with netto := 10003, steuer := 2001} = .ab ⟨2026,4,1⟩ ∧
    geprueftBeginn .abschneiden .normal ⟨2026,5,1⟩ {beispielRate with netto := 10003, steuer := 2001} = .steuerWeichtAb ∧
    geprueftBeginn .abschneiden .normal ⟨2026,5,1⟩ {beispielRate with netto := 10003, steuer := 2000} = .ab ⟨2026,4,1⟩ ∧
    geprueftBeginn .kaufmaennisch .normal ⟨2026,5,1⟩ {beispielRate with netto := 10003, steuer := 2000} = .steuerWeichtAb ∧
    geprueftBeginn .abschneiden .normal ⟨2026,5,1⟩ {beispielRate with steuer := 1} = .steuerWeichtAb := by decide

example : geprueftRest .abschneiden .normal ⟨2026,5,1⟩ 1000000
      [{beispielRate with ausstellung := ⟨2026,5,2⟩, eingang := ⟨2026,5,3⟩}] = .rest 700000 140000 ∧
    geprueftRest .abschneiden .normal ⟨2026,5,1⟩ 1000000 [{beispielRate with eingang := ⟨2026,6,1⟩}] = .rest 700000 140000 ∧
    geprueftRest .abschneiden .zehn ⟨2026,5,1⟩ 1000000 [beispielRate] = .steuerWeichtAb := by decide

end AustrianLawLean.UStG.Anzahlungsabgleich
