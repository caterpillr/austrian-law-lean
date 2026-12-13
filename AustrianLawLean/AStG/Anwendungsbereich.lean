import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Anwendungsbereich und zuständige Stelle

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), BGBl. I Nr. 105/2015, Gesetzesnummer 20009242, Fassung vom
13. Dezember 2026, CC BY 4.0. § 1 gilt in dieser Form seit 14. August 2015 (`NOR40173782`), § 4 seit 14. August 2015
(`NOR40173785`; die Fassung des § 8 von 2018 betrifft dieses Modul nicht).

**§ 1 AStG** (`NOR40173782`): Abs 1: „Dieses Bundesgesetz regelt das von den Stellen zur alternativen Streitbeilegung gemäß § 4
Abs. 1 durchzuführende Verfahren zur alternativen Beilegung von Streitigkeiten über Verpflichtungen aus einem entgeltlichen
Vertrag zwischen einem in Österreich niedergelassenen Unternehmer und einem in Österreich oder in einem sonstigen
Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum wohnhaften Verbraucher (§ 1 des Konsumentenschutzgesetzes,
BGBl. Nr. 140/1979).“ Abs 2: „Dieses Bundesgesetz gilt nicht für 1. Streitigkeiten über Gesundheitsdienstleistungen, die von
Angehörigen der Gesundheitsberufe gegenüber Patienten erbracht werden, um deren Gesundheitszustand zu beurteilen, zu erhalten
oder wiederherzustellen, einschließlich der Verschreibung, Abgabe und Bereitstellung von Arzneimitteln und Medizinprodukten,
2. Streitigkeiten mit öffentlichen Anbietern von Weiter- oder Hochschulbildung, 3. nichtwirtschaftliche Dienstleistungen von
allgemeinem Interesse und 4. Kaufverträge über unbewegliche Sachen.“

**§ 4 AStG** (`NOR40173785`): Abs 1: „AS-Stellen im Sinne dieses Bundesgesetzes sind im Rahmen ihrer Zuständigkeit 1. die
Schlichtungsstelle der Energie-Control Austria, 2. die Telekom-Schlichtungsstelle der Rundfunk und Telekom Regulierungs-GmbH,
3. die Post-Schlichtungsstelle der Rundfunk und Telekom Regulierungs-GmbH, 4. die Agentur für Passagier- und Fahrgastrechte,
5. die Gemeinsame Schlichtungsstelle der Österreichischen Kreditwirtschaft, 6. der Internet Ombudsmann, 7. die Ombudsstelle
Fertighaus und 8. die Schlichtung für Verbrauchergeschäfte.“ Abs 2: „Für die Behandlung von Beschwerden, die nicht in die
Zuständigkeit einer der in Abs. 1 Z 1 bis 7 genannten AS-Stellen fallen, ist die Schlichtung für Verbrauchergeschäfte gemäß
Abs. 1 Z 8 als Auffangschlichtungsstelle zusätzlich zuständig.“

## Was das Modul rechnet (Lesarten)

* **Alle Merkmale des Abs 1 sind Voraussetzungen (Lesart, Wortlaut „regelt … Streitigkeiten über Verpflichtungen aus einem
  entgeltlichen Vertrag zwischen …“):** Fehlt eines (Verbraucher, niedergelassener Unternehmer, Wohnsitz in Österreich oder
  im EWR, Entgeltlichkeit), ist das Gesetz nicht anwendbar (`Ergebnis.voraussetzungFehlt`); das heißt nicht, dass es keine
  Streitbeilegung gäbe, sondern nur, dass dieses Gesetz sie nicht regelt. Ob jemand „Verbraucher“ ist, regelt § 1 KSchG
  (`KSchG/Geltungsbereich.lean`); das Feld `verbraucher` ist die dort gefundene Tatsache.
* **Ausnahmen Z 1, 2 und 4 sind Tatsachen, Z 3 eine Wertung:** „nichtwirtschaftliche Dienstleistungen von allgemeinem
  Interesse“ ist ein unbestimmter Rechtsbegriff und hat deshalb den Typ `Wertung` (Voreinstellung `offen`).
* **Feststehend schlägt offen:** Fehlt eine Voraussetzung oder steht eine Ausnahme der Z 1, 2 oder 4 fest, ist das Ergebnis
  nicht offen, auch wenn Z 3 offen ist (`feststehend_schlaegt_offen`).
* **Auffangstelle (§ 4 Abs 2, Lesart):** Der Wortlaut weist die Auffangstelle den Beschwerden zu, „die nicht in die
  Zuständigkeit einer der in Abs. 1 Z 1 bis 7 genannten AS-Stellen fallen“. Fällt eine Beschwerde in die Zuständigkeit einer
  Fachstelle, ist die Schlichtung für Verbrauchergeschäfte nach diesem Wortlaut dafür nicht zuständig (`zustaendige`); „zusätzlich“
  bezieht das Modell auf die Zuständigkeit neben den Z 1 bis 7 für den Rest. Welche Fachstelle für welche Streitigkeit
  zuständig ist, regeln andere Gesetze (zum Beispiel das E-Control-Gesetz, das Telekommunikationsgesetz); das Modell nimmt die
  Fachstelle als Eingabe.

## Rechtsprechung

Nicht gefunden. Abfragen am 13. 12. 2026: „Alternative-Streitbeilegung-Gesetz“ (Justiz): 0 Treffer; „AStG“ (Justiz): zwei
Rechtssätze, die ein anderes Gesetz meinen (RS0081460 betrifft „AStG 1998“ im Sinn von Allgemeinen Versicherungsbedingungen,
RW0000537 des OLG Wien einen älteren „AStG § 2“ zur Verfahrenshilfe im Arbeits- und Sozialgerichtsverfahren); „AStG“ (VwGH): zwei
Rechtssätze zu „AStG 1999“ (Ausländerbeschäftigung/Studienrecht, nicht dieses Gesetz). Keiner betrifft das AStG 2015.

## Befunde

* **Feststehend schlägt offen (`feststehend_schlaegt_offen`):** Fehlt eine Voraussetzung des Abs 1 oder steht eine Ausnahme
  der Z 1, 2 oder 4 fest, ist das Ergebnis unabhängig von der Wertung zu Z 3 (`Ergebnis.voraussetzungFehlt` bzw.
  `Ergebnis.ausgenommen`), nie `Ergebnis.offen`.
* **Offen nur an Z 3 (`anwendbarW_offen_gdw`):** `anwendbarW` ist genau dann offen, wenn alle Voraussetzungen vorliegen, keine
  Tatsachen-Ausnahme besteht und die Wertung zu Z 3 offen ist; die Monotonie und Exaktheit des Offen-Ausgangs hält
  `pruefen_monoton_exakt` fest.
* **Auffangstelle ist exklusiv (`zustaendige_auffang_gdw`):** Die Schlichtung für Verbrauchergeschäfte ist genau dann zuständig,
  wenn keine der Fachstellen Z 1 bis 7 zuständig ist; `zustaendige_faelle` entfaltet die Definition (eine Fachstelle der Z 1 bis 7, sonst die Auffangstelle; je Beschwerde höchstens eine Fachstelle ist Annahme).

## Nicht modelliert

* Welche Fachstelle für welche Streitigkeit zuständig ist (andere Gesetze); der Begriff „Verbraucher“ und „Unternehmer“ (KSchG);
  die Auslegung von „Gesundheitsdienstleistung“, „öffentlicher Anbieter“ und „unbewegliche Sache“ im Einzelfall.
* § 2 (Vorrang vor sektorspezifischen Regeln), § 3 (Begriffsbestimmungen), § 5 (AS-Stellen-Zeichen), § 24 (zuständige Behörden).
* Das Online-Streitbeilegungsverfahren der Verordnung (EU) Nr. 524/2013 (§ 1 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AStG.Anwendungsbereich

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Wohnsitz des Verbrauchers (§ 1 Abs 1: „in Österreich oder in einem sonstigen Vertragsstaat des Abkommens über den
    Europäischen Wirtschaftsraum wohnhaften Verbraucher“). -/
inductive Wohnsitz where
  /-- Wohnsitz in Österreich. -/
  | oesterreich
  /-- Wohnsitz in einem sonstigen Vertragsstaat des EWR-Abkommens. -/
  | sonstigerEwr
  /-- Wohnsitz anderswo. -/
  | anderswo
  deriving DecidableEq, Repr

/-- Eine Streitigkeit, soweit § 1 AStG an ihr anknüpft. Alle Tatsachen sind Pflichtfelder; `nichtwirtschaftlichAllgemeinesInteresse`
    ist eine Wertung (§ 1 Abs 2 Z 3) mit der Voreinstellung `offen`. -/
structure Streit where
  /-- Der Vertragspartner ist Verbraucher im Sinn des § 1 KSchG (§ 1 Abs 1). -/
  verbraucher : Bool
  /-- Der Unternehmer ist in Österreich niedergelassen (§ 1 Abs 1). -/
  unternehmerInOesterreich : Bool
  /-- Wohnsitz des Verbrauchers (§ 1 Abs 1). -/
  wohnsitz : Wohnsitz
  /-- Der Vertrag ist entgeltlich (§ 1 Abs 1). -/
  entgeltlich : Bool
  /-- Gesundheitsdienstleistung von Angehörigen der Gesundheitsberufe gegenüber Patienten (§ 1 Abs 2 Z 1). -/
  gesundheitsdienstleistung : Bool
  /-- Streit mit einem öffentlichen Anbieter von Weiter- oder Hochschulbildung (§ 1 Abs 2 Z 2). -/
  oeffentlicheBildung : Bool
  /-- Nichtwirtschaftliche Dienstleistung von allgemeinem Interesse (§ 1 Abs 2 Z 3, unbestimmter Rechtsbegriff). -/
  nichtwirtschaftlichAllgemeinesInteresse : Wertung := .offen
  /-- Kaufvertrag über eine unbewegliche Sache (§ 1 Abs 2 Z 4). -/
  kaufUnbeweglicheSache : Bool

/-- Ausnahmegrund des § 1 Abs 2. -/
inductive Ausnahme where
  /-- Z 1. -/
  | gesundheit
  /-- Z 2. -/
  | bildung
  /-- Z 3. -/
  | nichtwirtschaftlich
  /-- Z 4. -/
  | immobilienkauf
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung des Anwendungsbereichs. `voraussetzungFehlt` und `ausgenommen` heißen nur: dieses Gesetz regelt die
    Streitigkeit nicht, nicht „erlaubt“ oder „unzulässig“. -/
inductive Ergebnis where
  /-- Das Gesetz regelt die Streitigkeit. -/
  | anwendbar
  /-- Mindestens ein Merkmal des Abs 1 fehlt. -/
  | voraussetzungFehlt
  /-- Eine Ausnahme des Abs 2 greift. -/
  | ausgenommen (grund : Ausnahme)
  /-- Nur die Wertung zu Abs 2 Z 3 ist offen. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Die Voraussetzungen des § 1 Abs 1 AStG liegen alle vor (Lesart: jedes genannte Merkmal ist Voraussetzung). -/
def voraussetzungen (s : Streit) : Bool :=
  s.verbraucher && s.unternehmerInOesterreich && s.entgeltlich && s.wohnsitz != .anderswo

/-- Die erste feststehende Ausnahme des § 1 Abs 2 Z 1, 2 oder 4. -/
def festeAusnahme (s : Streit) : Option Ausnahme :=
  if s.gesundheitsdienstleistung then some .gesundheit
  else if s.oeffentlicheBildung then some .bildung
  else if s.kaufUnbeweglicheSache then some .immobilienkauf
  else none

/-- **§ 1 Abs 1 und 2 AStG:** Voraussetzungen vor Ausnahmen, feststehende Ausnahmen (Z 1, 2, 4) vor der offenen
    Wertung (Z 3); nur diese kann das Ergebnis offen lassen. Bei mehreren feststehenden Ausnahmen nennt das Modell die
    erste in der Reihenfolge Z 1, 2, 4 (Lesart; das Gesetz reiht sie nicht). -/
def pruefen (s : Streit) : Ergebnis :=
  if voraussetzungen s = false then .voraussetzungFehlt
  else match festeAusnahme s with
    | some g => .ausgenommen g
    | none =>
      match s.nichtwirtschaftlichAllgemeinesInteresse with
      | .ja => .ausgenommen .nichtwirtschaftlich
      | .nein => .anwendbar
      | .offen => .offen

/-- Praktische Antwort auf die Frage, ob das AStG die Streitigkeit regelt: `ja` = anwendbar, `nein` = voraussetzungsfehlend oder
    ausgenommen, `offen` nur an Z 3. -/
def anwendbarW (s : Streit) : Wertung :=
  match pruefen s with
  | .anwendbar => .ja
  | .offen => .offen
  | _ => .nein

/-- **Satz (feststehend schlägt offen):** Fehlt eine Voraussetzung des Abs 1 oder steht eine Ausnahme der Z 1, 2 oder 4
    fest, ist das Ergebnis für jede Wertung zu Z 3 gleich (nicht offen). -/
theorem feststehend_schlaegt_offen (s : Streit) (w : Wertung)
    (h : voraussetzungen s = false ∨ (festeAusnahme s).isSome = true) :
    pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := w } =
      pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := .nein } ∧
    pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := w } ≠ .offen ∧
    (pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := w } = .voraussetzungFehlt ∨
      ∃ g, pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := w } = .ausgenommen g) := by
  have hs : ∀ v, voraussetzungen { s with nichtwirtschaftlichAllgemeinesInteresse := v } = voraussetzungen s :=
    fun _ => rfl
  have he : ∀ v, festeAusnahme { s with nichtwirtschaftlichAllgemeinesInteresse := v } = festeAusnahme s :=
    fun _ => rfl
  have key : ∀ v, pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := v } = .voraussetzungFehlt ∨
      ∃ g, pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := v } = .ausgenommen g := by
    intro v
    by_cases hv : voraussetzungen s = false
    · exact Or.inl (by simp [pruefen, hs, hv])
    · rcases h with h | h
      · exact absurd h hv
      · obtain ⟨g, hg⟩ := Option.isSome_iff_exists.mp h
        exact Or.inr ⟨g, by simp [pruefen, hs, he, hg, hv]⟩
  have hne : ∀ v, pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := v } ≠ .offen := by
    intro v hv
    rcases key v with k | ⟨g, k⟩ <;> rw [k] at hv <;> cases hv
  refine ⟨?_, hne w, key w⟩
  by_cases hv : voraussetzungen s = false
  · simp [pruefen, hs, hv]
  · rcases h with h | h
    · exact absurd h hv
    · obtain ⟨g, hg⟩ := Option.isSome_iff_exists.mp h
      simp [pruefen, hs, he, hg, hv]

/-- **Satz (Offen nur an Z 3):** `anwendbarW` ist genau dann offen, wenn alle Voraussetzungen vorliegen, keine
    Tatsachen-Ausnahme besteht und Z 3 offen ist. -/
theorem anwendbarW_offen_gdw (s : Streit) :
    anwendbarW s = .offen ↔
      voraussetzungen s = true ∧ festeAusnahme s = none ∧ s.nichtwirtschaftlichAllgemeinesInteresse = .offen := by
  unfold anwendbarW pruefen
  cases hv : voraussetzungen s <;> simp
  cases hf : festeAusnahme s <;> simp
  cases s.nichtwirtschaftlichAllgemeinesInteresse <;> simp

/-- Ist nichts feststehend ausgeschlossen, hängt das Ergebnis an Z 3 und nur dort: `ja` gibt `ausgenommen .nichtwirtschaftlich`,
    `nein` gibt `anwendbar`, `offen` gibt `offen`. -/
theorem pruefen_ohne_feste (s : Streit) (hv : voraussetzungen s = true) (hf : festeAusnahme s = none) (w : Wertung) :
    pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := w } =
      match w with
      | .ja => .ausgenommen .nichtwirtschaftlich
      | .nein => .anwendbar
      | .offen => .offen := by
  have hv' : voraussetzungen { s with nichtwirtschaftlichAllgemeinesInteresse := w } = true := hv
  have hf' : festeAusnahme { s with nichtwirtschaftlichAllgemeinesInteresse := w } = none := hf
  cases w <;> simp [pruefen, hv', hf']

/-- **Satz (Monotonie und Exaktheit):** Entscheidet man die Wertung zu Z 3, verfeinert sich das Ergebnis; ist es offen, gibt es zwei
    Entscheidungen mit verschiedenen Ergebnissen. -/
theorem pruefen_monoton_exakt (s : Streit) :
    Monoton (fun w : Wertung => pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := w }) ∧
    Exakt (fun w : Wertung => pruefen { s with nichtwirtschaftlichAllgemeinesInteresse := w }) := by
  by_cases fest : voraussetzungen s = false ∨ (festeAusnahme s).isSome = true
  · have key := fun w => feststehend_schlaegt_offen s w fest
    refine ⟨fun a b _ => Or.inr ?_, fun a ha => ?_⟩
    · exact (((key a).1).trans ((key b).1).symm)
    · exact absurd (Decidable.of_not_not ha) (key a).2.1
  · have hv : voraussetzungen s = true := by
      cases h : voraussetzungen s
      · exact absurd (Or.inl h) fest
      · rfl
    have hf : festeAusnahme s = none := by
      cases h : festeAusnahme s
      · rfl
      · exact absurd (Or.inr (by simp [h])) fest
    have e := pruefen_ohne_feste s hv hf
    refine ⟨fun a b h => ?_, fun a ha => ?_⟩
    · rcases h with rfl | rfl
      · show _ = _ ∨ _ = _
        dsimp only
        rw [e .offen]
        left; rfl
      · exact Or.inr rfl
    · cases a
      · dsimp only at ha; rw [e .ja] at ha; exact (ha (by show _ ≠ _; decide)).elim
      · dsimp only at ha; rw [e .nein] at ha; exact (ha (by show _ ≠ _; decide)).elim
      · refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
        · show _ ≠ _
          dsimp only; rw [e .ja]; decide
        · show _ ≠ _
          dsimp only; rw [e .nein]; decide
        · show ¬ (_ = _ ∨ _ = _)
          dsimp only; rw [e .ja, e .nein]; decide

/-! ## § 4 AStG: zuständige Stelle -/

/-- Die AS-Stellen des § 4 Abs 1 Z 1 bis 8. -/
inductive Stelle where
  /-- Z 1: Schlichtungsstelle der Energie-Control Austria. -/
  | energieControl
  /-- Z 2: Telekom-Schlichtungsstelle der RTR-GmbH. -/
  | telekom
  /-- Z 3: Post-Schlichtungsstelle der RTR-GmbH. -/
  | post
  /-- Z 4: Agentur für Passagier- und Fahrgastrechte. -/
  | passagiere
  /-- Z 5: Gemeinsame Schlichtungsstelle der Österreichischen Kreditwirtschaft. -/
  | kreditwirtschaft
  /-- Z 6: Internet Ombudsmann. -/
  | internetOmbudsmann
  /-- Z 7: Ombudsstelle Fertighaus. -/
  | fertighaus
  /-- Z 8: Schlichtung für Verbrauchergeschäfte (Auffangstelle nach Abs 2). -/
  | verbrauchergeschaefte
  deriving DecidableEq, Repr

/-- **§ 4 Abs 1 Z 1 bis 8 und Abs 2:** Die zuständige Stelle, wenn `fachstelle` die Stelle der Z 1 bis 7 ist, in deren Zuständigkeit
    die Beschwerde fällt (`none`: keine). Eingabe ist die Fachstelle, weil sich ihre Zuständigkeit aus anderen Gesetzen
    ergibt. Lesart: `fachstelle = some .verbrauchergeschaefte` ist keine Fachstelle der Z 1 bis 7 und gilt wie `none`. -/
def zustaendige (fachstelle : Option Stelle) : Stelle :=
  match fachstelle with
  | some .verbrauchergeschaefte => .verbrauchergeschaefte
  | some s => s
  | none => .verbrauchergeschaefte

/-- **Satz (Auffangstelle genau dann, wenn keine Fachstelle):** Die Schlichtung für Verbrauchergeschäfte ist zuständig genau
    dann, wenn keine der Stellen Z 1 bis 7 zuständig ist (§ 4 Abs 2). -/
theorem zustaendige_auffang_gdw (f : Option Stelle) :
    zustaendige f = .verbrauchergeschaefte ↔ ∀ s, f = some s → s = .verbrauchergeschaefte := by
  cases f with
  | none => simp [zustaendige]
  | some s => cases s <;> simp [zustaendige]

/-- **Satz (Fälle der Definition, ausgewiesen):** Fällt die Beschwerde in die Zuständigkeit einer Fachstelle der Z 1 bis 7,
    ist es diese; sonst die Auffangstelle. Das ist die Entfaltung von `zustaendige`; dass es je Beschwerde nur eine Stelle
    gibt, steckt im Typ der Funktion und setzt voraus, dass höchstens eine Fachstelle zuständig ist (Annahme, nicht bewiesen). -/
theorem zustaendige_faelle (f : Option Stelle) :
    (∀ s, f = some s → s ≠ .verbrauchergeschaefte → zustaendige f = s) ∧
      (f = none → zustaendige f = .verbrauchergeschaefte) := by
  refine ⟨fun s hs hne => ?_, fun h => by simp [zustaendige, h]⟩
  subst hs
  cases s <;> simp [zustaendige] at hne ⊢

/-! ## Beispiele -/

/-- Ein Fernabsatzkauf: Verbraucher in Österreich, Unternehmer in Österreich, entgeltlich, keine Ausnahme. -/
def beispielOnlineKauf : Streit :=
  { verbraucher := true, unternehmerInOesterreich := true, wohnsitz := .oesterreich, entgeltlich := true,
    gesundheitsdienstleistung := false, oeffentlicheBildung := false, kaufUnbeweglicheSache := false,
    nichtwirtschaftlichAllgemeinesInteresse := .nein }

/-- Alle Ausgänge von `pruefen`: anwendbar (Online-Kauf), Voraussetzung fehlt (kein Verbraucher; Wohnsitz anderswo), jede
    Ausnahme (Arztbehandlung, öffentliche Hochschule, Immobilienkauf, Z 3 entschieden), und offen. -/
theorem pruefen_beispiele :
    pruefen beispielOnlineKauf = .anwendbar ∧
    pruefen { beispielOnlineKauf with verbraucher := false } = .voraussetzungFehlt ∧
    pruefen { beispielOnlineKauf with wohnsitz := .anderswo } = .voraussetzungFehlt ∧
    pruefen { beispielOnlineKauf with wohnsitz := .sonstigerEwr } = .anwendbar ∧
    pruefen { beispielOnlineKauf with gesundheitsdienstleistung := true } = .ausgenommen .gesundheit ∧
    pruefen { beispielOnlineKauf with oeffentlicheBildung := true } = .ausgenommen .bildung ∧
    pruefen { beispielOnlineKauf with kaufUnbeweglicheSache := true } = .ausgenommen .immobilienkauf ∧
    pruefen { beispielOnlineKauf with nichtwirtschaftlichAllgemeinesInteresse := .ja } = .ausgenommen .nichtwirtschaftlich ∧
    pruefen { beispielOnlineKauf with nichtwirtschaftlichAllgemeinesInteresse := .offen } = .offen := by decide

/-- Feststehend schlägt offen, an einem Beispiel: Kaufvertrag über eine Wohnung mit offener Z 3 ist ausgenommen, nicht offen;
    ohne Verbraucher fehlt die Voraussetzung. -/
theorem feststehend_beispiele :
    pruefen { beispielOnlineKauf with kaufUnbeweglicheSache := true, nichtwirtschaftlichAllgemeinesInteresse := .offen } =
      .ausgenommen .immobilienkauf ∧
    pruefen { beispielOnlineKauf with verbraucher := false, nichtwirtschaftlichAllgemeinesInteresse := .offen } =
      .voraussetzungFehlt := by decide

/-- Zuständigkeit: Strom → E-Control; ohne Fachstelle → Schlichtung für Verbrauchergeschäfte. -/
theorem zustaendige_beispiele :
    zustaendige (some .energieControl) = .energieControl ∧ zustaendige none = .verbrauchergeschaefte ∧
    zustaendige (some .passagiere) ≠ .verbrauchergeschaefte := by decide

end AustrianLawLean.AStG.Anwendungsbereich
