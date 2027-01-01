import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirLDHG.Stellvertretung

/-!
# Tiroler Lehrer-Diensthoheitsgesetz 2014: Naturalwohnungen (Zuweisung, Entziehung, Räumung, Benützungsbewilligung)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Lehrer-Diensthoheitsgesetz 2014, Tiroler (Gesetzesnummer 20000562), geltende Fassung am 30. Dezember 2026 (Text aus dem
Zwischenspeicher des Projekts). § 33 `LTI40054394` (seit 1. 6. 2026).

## Geltungsbeginn

Die Fassungen seit 1. Jänner 2015 (`LTI40036458`, `LTI40041178`, `LTI40042675`, gelesen) sind in den gerechneten Regeln gleich; sie
unterscheiden sich im Zitat des Mietrechtsgesetzes. Vor dem 1. Jänner 2015 geben die Funktionen mit Datum `none` oder `offen` aus.
Die Räumungsfrist ist eine materiellrechtliche Frist; die COVID-19-Fristengesetze 2020 sind nicht angewandt.

## Zitate

* **§ 33 Abs 1:** „Die Landesregierung kann einem Landeslehrer eine Naturalwohnung zuweisen.“ „Durch die Zuweisung einer Naturalwohnung wird kein
  Bestandsverhältnis begründet.“
* **§ 33 Abs 3:** „Jede bauliche Änderung einer Naturalwohnung, die sich nicht aus dem gewöhnlichen Gebrauch ergibt, bedarf der Zustimmung der
  Landesregierung.“
* **§ 33 Abs 4:** „Die Landesregierung kann eine Naturalwohnung entziehen, wenn …“
* **§ 33 Abs 5:** „Die Landesregierung hat eine Naturalwohnung zu entziehen, wenn der Landeslehrer dies beantragt.“
* **§ 33 Abs 6:** „Wurde eine Naturalwohnung entzogen, so hat der Landeslehrer diese innerhalb von drei Monaten zu räumen. Diese Frist kann bis
  auf einen Monat verkürzt werden, wenn dienstliche Interessen dies erfordern. Sie kann aber auch bis höchstens ein Jahr verlängert werden, wenn
  der Landeslehrer glaubhaft macht, dass es ihm nicht gelungen ist, innerhalb der Räumungsfrist eine andere Wohnmöglichkeit zu erhalten.“
* **§ 33 Abs 9:** „Im Fall der Auflösung des Dienstverhältnisses erlischt der Anspruch auf eine Naturalwohnung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart andere Gründe:** Abs 4 nennt vier Gründe, aus denen entzogen werden ‚kann‘, Abs 5 den Antrag, bei dem entzogen werden muss. Für
  andere Gründe sieht der Text keine Entziehung vor (`nichtVorgesehen`); Ausnahmen aus anderem Recht (etwa dem Bescheid selbst) sind nicht
  geprüft.
* **Lesart Beginn der Räumungsfrist:** Die drei Monate laufen ab dem Tag, an dem die Entziehung wirksam wird (`wirksam`); wann das ist, ist
  Eingabe. Der Tag nach drei Monaten ist der letzte Tag (Monatsfrist, § 32 AVG, § 902 ABGB). Dass ein freier letzter Tag verschoben wird, ist eine Lesart (so
  auch § 903 ABGB); gerechnet wird mit § 33 Abs 2 AVG und Art 5 EuFrÜb. Samstag und Sonntag verschieben beide, `offen` ist nur,
  was zwischen den beiden Regeln liegt (etwa Karfreitag).
* **Lesart Grenzen der Frist:** Kürzer als ein Monat darf die Frist nicht werden, länger als ein Jahr nicht. Verkürzt werden darf sie nur bei
  dienstlichem Erfordernis, verlängert nur bei Glaubhaftmachung; dass beide Gründe zugleich vorliegen, regelt der Text nicht.
* **Lesart Sondertatbestand Abs 8:** Die Bewilligung nach Abs 8 ist eine ‚kann‘-Regel: die Funktion sagt höchstens, dass Abs 8 ihr nicht
  entgegensteht (`offen`), und `nein`, wenn er nicht greift.

* **Lesart Verlängerung:** ‚bis höchstens ein Jahr verlängert‘ wird als Gesamtdauer gelesen. Gemeint sein könnte auch eine
  Verlängerung um bis zu ein Jahr; deshalb sind 13 bis 15 Monate bei Glaubhaftmachung `offen`, nicht `nein`.

## Befunde

* **Die Räumungsfrist liegt zwischen einem und zwölf Monaten** (`naturalwohnung_raeumungsfrist_grenzen`), drei Monate sind die Regel ohne besonderen Grund.
* **Mit dem Ende des Dienstverhältnisses erlischt der Anspruch auf eine Naturalwohnung** (`naturalwohnungsanspruch`, § 33 Abs 9).
* **Die Zuweisung begründet keinen Bestandvertrag**; das Mietrechtsgesetz spielt nur über den Verweis in Abs 4 lit b eine Rolle.

## Rechtsprechung

Suche im RIS am 31. 12. 2026 (VwGH, LVwG, VfGH): Die Normsuche ‚LDHG Tir 2014‘ hat keinen Treffer. In den Entscheidungstexten nennt eine
Entscheidung des LVwG Tirol (LVwG-2017/37/2119-10) das Gesetz, zu § 2. Zum Vorgänger ‚LDHG Tir 1998‘ führt die Normsuche des VwGH zwei
Rechtssätze zu dessen §§ 2 und 10. Unter diesen Suchen keine Rechtsprechung zu § 33 des geltenden Gesetzes, soweit die Funktionen hier rechnen. Rechtsprechung zu Naturalwohnungen anderer Dienstrechtsgesetze ist nicht ausgewertet.

## Nicht modelliert

* **§ 33 Abs 1 Satz 2 (Auswahl unter Bewerbern nach familiären und sozialen Verhältnissen) und Abs 2 (Bescheidform).**
* **§ 33 Abs 4 lit b:** Ob ein Verhalten einen Kündigungsgrund nach § 30 Abs 2 Z 3 MRG darstellen würde, ist eine Wertung der Eingabe.
* **Verlängerung der Räumung nach § 33 Abs 8 (Benützungsbewilligung) in Verbindung mit Abs 6:** nicht verknüpft.
-/

-- Modultabelle: § 33 Lehrer-Diensthoheitsgesetz 2014 (Tirol): Naturalwohnungen, Entziehung, Räumungsfrist | `naturalwohnung_raeumungsfrist_grenzen`

namespace AustrianLawLean.TirLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Was die Landesregierung bei der Entziehung darf oder muss. -/
inductive Entziehung where
  /-- Abs 5: Auf Antrag ist zu entziehen. -/
  | muss
  /-- Abs 4: Es kann entzogen werden. -/
  | darf
  /-- Weder Abs 4 noch Abs 5 sieht es vor. -/
  | nichtVorgesehen
  /-- Von Wertungen abhängig. -/
  | offen
  deriving DecidableEq, Repr

/-- Gründe nach § 33 Abs 4 und 5. -/
structure Entziehgruende where
  /-- Abs 5: Der Landeslehrer beantragt die Entziehung. -/
  antrag : Bool
  /-- Abs 4 lit a: versetzt an einen anderen Dienstort oder aus dem Dienststand ausgeschieden. -/
  versetztOderAusgeschieden : Bool
  /-- Abs 4 lit b: Verhalten, das einen Kündigungsgrund nach § 30 Abs 2 Z 3 MRG darstellen würde. -/
  kuendigungsverhalten : Wertung
  /-- Abs 4 lit c: Wohnung oder Teile dritten Personen überlassen. -/
  ueberlassen : Bool
  /-- Abs 4 lit d: Verwendung, die den Interessen der Verwaltung in höherem Maße dient. -/
  hoeheresVerwaltungsinteresse : Wertung

/-- § 33 Abs 4 und 5: Darf oder muss die Wohnung entzogen werden? Der Antrag geht vor.
    @key 20000562/p33@LTI40054394/abs4 @key 20000562/p33@LTI40054394/abs5 -/
def entziehung (g : Entziehgruende) : Entziehung :=
  if g.antrag then .muss
  else
    match ((Wertung.ofBool g.versetztOderAusgeschieden).oder g.kuendigungsverhalten).oder
        ((Wertung.ofBool g.ueberlassen).oder g.hoeheresVerwaltungsinteresse) with
    | .ja => .darf
    | .nein => .nichtVorgesehen
    | .offen => .offen

/-- Ausgewiesen: Überlassung an Dritte: darf. Kein Grund: nicht vorgesehen. Nur die offene Wertung: offen. -/
example : entziehung ⟨false, false, .nein, true, .nein⟩ = .darf ∧ entziehung ⟨false, false, .nein, false, .nein⟩ = .nichtVorgesehen ∧
    entziehung ⟨false, false, .offen, false, .nein⟩ = .offen := by decide

/-- Ausgewiesen (entfaltet die Definition): Mit Antrag muss entzogen werden, was auch immer sonst gilt. -/
theorem antrag_geht_vor (g : Entziehgruende) (h : g.antrag = true) : entziehung g = .muss := by
  unfold entziehung
  simp [h]

/-- Ausgewiesen: Antrag bei sonst keinem Grund. -/
example : entziehung ⟨true, false, .nein, false, .nein⟩ = .muss := antrag_geht_vor _ rfl

/-- § 33 Abs 6 Satz 1 bis 3: Ist eine Räumungsfrist von `monate` Monaten zulässig? `dienstlich`: dienstliche Interessen erfordern die
    Verkürzung, `glaubhaft`: der Lehrer macht glaubhaft, keine andere Wohnmöglichkeit erhalten zu haben. Drei Monate sind immer zulässig;
    darunter (bis ein Monat) nur bei `dienstlich`, darüber (bis zwölf) nur bei `glaubhaft`; dreizehn bis fünfzehn sind `offen`.
    @key 20000562/p33@LTI40054394/abs6 -/
def raeumungsfristZulaessig (monate : Nat) (dienstlich glaubhaft : Wertung) : Wertung :=
  if monate == 3 then .ja
  else if monate < 1 || 15 < monate then .nein
  else if 12 < monate then glaubhaft.und .offen
  else if monate < 3 then dienstlich
  else glaubhaft

/-- Ausgewiesen: Ein Monat nur dienstlich, ein Jahr nur glaubhaft, dreizehn Monate offen, sechzehn Monate und null Monate nie. -/
example : raeumungsfristZulaessig 1 .ja .nein = .ja ∧ raeumungsfristZulaessig 2 .nein .ja = .nein ∧ raeumungsfristZulaessig 12 .nein .ja = .ja ∧
    raeumungsfristZulaessig 13 .ja .ja = .offen ∧ raeumungsfristZulaessig 16 .ja .ja = .nein ∧ raeumungsfristZulaessig 0 .ja .ja = .nein := by decide

/-- Jede zulässige Räumungsfrist liegt zwischen einem und zwölf Monaten, gleich was die Wertungen sagen. -/
theorem naturalwohnung_raeumungsfrist_grenzen (monate : Nat) (d g : Wertung) (h : raeumungsfristZulaessig monate d g = .ja) : 1 ≤ monate ∧ monate ≤ 12 := by
  unfold raeumungsfristZulaessig at h
  split at h
  · rename_i h3
    have : monate = 3 := by simpa using h3
    omega
  · split at h
    · cases h
    · rename_i hr
      split at h
      · cases g <;> exact absurd h (by decide)
      · rename_i h12
        simp at hr
        omega

/-- Ausgewiesen: Der Satz an der längsten Frist. -/
example : 1 ≤ 12 ∧ 12 ≤ 12 := naturalwohnung_raeumungsfrist_grenzen 12 .nein .ja (by decide)

/-- § 33 Abs 6 Satz 1: Räumt der Landeslehrer am Tag `am` noch rechtzeitig? `wirksam` ist der Tag, an dem die Entziehung wirksam wurde,
    `monate` die (verkürzte oder verlängerte) Frist. Vor dem 1. Jänner 2015 und bei unzulässiger Monatszahl `none`.
    @key 20000562/p33@LTI40054394/abs6/satz1 -/
def raeumungRechtzeitig (wirksam am : Datum) (monate : Nat) : Option Wertung :=
  if Datum.lt wirksam geltungsbeginnGesetz || Datum.lt am geltungsbeginnGesetz || monate < 1 || 12 < monate then none
  else some ((Fristende.endeAvgOderArt5 (Datum.plusMonate wirksam monate)).rechtzeitig am.toTag)

/-- Ausgewiesen: Wirksam am 1. Juni 2026: drei Monate enden am Dienstag, 1. September; an ihm `ja`, am 2. September `nein`. -/
example : raeumungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 3 = some .ja ∧ raeumungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ 3 = some .nein ∧
    raeumungRechtzeitig ⟨2014, 6, 1⟩ ⟨2014, 9, 1⟩ 3 = none := by decide +kernel

/-- Ausgewiesen: Wirksam am 1. Mai 2026: der letzte Tag wäre Samstag, 1. August. Verschoben wird nach beiden Regeln auf Montag, 3. August. -/
example : raeumungRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 8, 3⟩ 3 = some .ja ∧ raeumungRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 8, 4⟩ 3 = some .nein := by
  decide +kernel

/-- § 33 Abs 3: Braucht eine bauliche Änderung die Zustimmung der Landesregierung? Ja, außer sie ergibt sich aus dem gewöhnlichen Gebrauch.
    @key 20000562/p33@LTI40054394/abs3 -/
def aenderungBrauchtZustimmung (baulich gewoehnlicherGebrauch : Bool) : Bool := baulich && !gewoehnlicherGebrauch

/-- Ausgewiesen: Ein Durchbruch braucht Zustimmung, ein Bohrloch aus gewöhnlichem Gebrauch nicht. -/
example : aenderungBrauchtZustimmung true false = true ∧ aenderungBrauchtZustimmung true true = false ∧
    aenderungBrauchtZustimmung false false = false := ⟨rfl, rfl, rfl⟩

/-- Gegenstände nach Abs 7, für die die Abs 1 bis 6 sinngemäß gelten. -/
inductive Gegenstand where
  | wohnung
  | grundstueckGartenGarageAbstellplatz (privatrechtlicheVereinbarung : Bool)
  deriving DecidableEq, Repr

/-- § 33 Abs 7: Gelten die Regeln für Naturalwohnungen? Für Wohnungen ja, für Grundstücke, Gärten, Garagen und Abstellplätze nur ohne
    privatrechtliche Vereinbarung.
    @key 20000562/p33@LTI40054394/abs7 -/
def regelnGelten : Gegenstand → Bool
  | .wohnung => true
  | .grundstueckGartenGarageAbstellplatz v => !v

/-- Ausgewiesen: Eine vereinbarte Garage folgt nicht diesen Regeln. -/
example : regelnGelten (.grundstueckGartenGarageAbstellplatz true) = false ∧ regelnGelten (.grundstueckGartenGarageAbstellplatz false) = true :=
  ⟨rfl, rfl⟩

/-- Wer die Benützungsbewilligung nach Abs 8 bekommen kann. -/
inductive Antragsperson where
  /-- Landeslehrer, an einen anderen Dienstort versetzt. -/
  | versetzt
  /-- Landeslehrer im Ruhestand. -/
  | ruhestand
  /-- Hinterbliebene; `gemeinsamerHaushaltBisTod` nach Abs 8. -/
  | hinterbliebene (gemeinsamerHaushaltBisTod : Bool)
  /-- Andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 33 Abs 8 Satz 1: Kann die Landesregierung die tatsächliche Benützung bewilligen? `nein`, wenn die Person nicht erfasst ist oder die
    Wohnung dringend für eine aktive Lehrperson benötigt wird; sonst `offen` (Ermessen).
    @key 20000562/p33@LTI40054394/abs8/satz1 -/
def bewilligungMoeglich (p : Antragsperson) (dringendBenoetigt : Wertung) : Wertung :=
  match p with
  | .sonstige | .hinterbliebene false => .nein
  | _ =>
    match dringendBenoetigt with
    | .ja => .nein
    | _ => .offen

/-- Ausgewiesen: Hinterbliebene ohne gemeinsamen Haushalt und Außenstehende nie; dringender Bedarf schließt aus; sonst Ermessen. -/
example : bewilligungMoeglich (.hinterbliebene false) .nein = .nein ∧ bewilligungMoeglich .sonstige .nein = .nein ∧
    bewilligungMoeglich .ruhestand .ja = .nein ∧ bewilligungMoeglich (.hinterbliebene true) .nein = .offen := by decide

/-- § 33 Abs 9: „Im Fall der Auflösung des Dienstverhältnisses erlischt der Anspruch auf eine Naturalwohnung.“ `nein`, wenn das
    Dienstverhältnis aufgelöst ist; sonst `offen` (ob ein Anspruch besteht, folgt aus anderen Regeln, etwa der Zuweisung und der
    Entziehung). Vor dem 1. Jänner 2015 `offen`.
    @key 20000562/p33@LTI40054394/abs9 -/
def naturalwohnungsanspruch (am : Datum) (dienstverhaeltnisAufgeloest : Wertung) : Wertung :=
  if Datum.lt am geltungsbeginnGesetz then .offen
  else match dienstverhaeltnisAufgeloest with
    | .ja => .nein
    | _ => .offen

/-- Mit der Auflösung ist der Anspruch weg, vorher folgt aus Abs 9 allein nichts. -/
theorem naturalwohnung_erlischt_mit_dienstende :
    naturalwohnungsanspruch ⟨2015, 1, 1⟩ .ja = .nein ∧ naturalwohnungsanspruch ⟨2026, 6, 1⟩ .nein = .offen ∧
      naturalwohnungsanspruch ⟨2026, 6, 1⟩ .offen = .offen ∧ naturalwohnungsanspruch ⟨2014, 12, 31⟩ .ja = .offen := by decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000562/p33@LTI40054394/abs1: Zuweisung ist Ermessen, die Auswahl nach familiären und sozialen Verhältnissen; kein Bestandsverhältnis.
@nicht-modelliert 20000562/p33@LTI40054394/abs2: Zuweisung und Entziehung mit Bescheid.
@nicht-modelliert 20000562/p33@LTI40054394/abs8/satz2: Widerruf, wenn die Wohnung nun dringend benötigt wird; die Voraussetzung steht in `bewilligungMoeglich`.
@nicht-modelliert 20000562/p33@LTI40054394/abs8/satz3: Verweis auf die Abs 1 bis 7 für die Benützungsbewilligung.
-/

end AustrianLawLean.TirLDHG
