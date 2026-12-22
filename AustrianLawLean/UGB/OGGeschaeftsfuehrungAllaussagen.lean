import AustrianLawLean.UGB.OGGeschaeftsfuehrung

/-!
# Offene Gesellschaft: Geschäftsführung (§§ 114 bis 118 UGB), Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `UGB.OGGeschaeftsfuehrung` für **alle** Eingaben (Listen von Gesellschaftern, Wertungen, Tatsachen), wo das
Ausgangsmodul einzelne Werte prüft. Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut und Dokumentnummern der
§§ 114 bis 118 UGB (geltende Fassung 16. Dezember 2026, `NOR40069830`, `NOR40069831`, `NOR40165280`, `NOR40165281`, `NOR40165282`) stehen im Kopf von
`UGB.OGGeschaeftsfuehrung`.

Alle Sätze gelten für das **Modell** der Wertungen und Listen dort, nicht unmittelbar für den Gesetzestext. Was ein Satz über das Gesetz sagt, steht in seinem
Docstring; Sätze, die nur eine Definition entfalten, sind als ‚ausgewiesen‘ gekennzeichnet und stehen nicht unter den Befunden.

## Befunde

* **Wer führt, wer ist ausgeschlossen (`geschaeftsfuehrer_oder_ausgeschlossen`, `geschaeftsfuehrer_ausgeschlossen_disjunkt`):** Jeder Gesellschafter ist
  entweder geschäftsführend oder ausgeschlossen, nie beides, bei jeder Liste von Gesellschaftern und jeder Übertragung nach § 114 Abs 2. Geschäftsführer
  sind immer Gesellschafter (`geschaeftsfuehrer_sublist`); ohne Übertragung führen alle und niemand ist ausgeschlossen. Grenze des Modells: Eine Übertragung an niemanden oder nur an Nichtgesellschafter
  wird nicht abgefangen (dann führt niemand); § 114 Abs 2 setzt eine Übertragung an Gesellschafter voraus.
* **Haftung für Dritte: kein ‚haftet nicht‘ ohne Text (`haftung_gehilfe_nie_haftetNicht`, `haftung_ohne_gestattung_nichtGeregelt`):** Beim Gehilfen
  (Satz 3) gibt das Modell nie ‚haftet nicht‘; beim Übernehmer (Satz 2) ist die Haftung ohne Gestattung der Übertragung stets ‚nicht geregelt‘ (beim Gehilfen dagegen `haftet`, wenn ihn Verschulden trifft).
  Der Text sagt dort nichts über ein Nichteinstehen.
* **Einzelgeschäftsführung: der Widerspruch gewinnt im Modell immer (`handlung_einzel_widerspruch`, `handlung_einzel_gdw`):** **Lesart:** § 115 Abs 1 nennt keine Ausnahme vom Widerspruch;
  das Modell (nur § 115; § 116 ist dabei nicht geprüft) folgert daraus, dass auch Gefahr im Verzug nichts ändert (Abs 2 nennt sie nur für die Gesamtgeschäftsführung; der Umkehrschluss ist nicht belegt). Bei Gesamtgeschäftsführung
  gilt im Modell: zulässig genau bei Zustimmung aller oder Gefahr im Verzug (`handlung_gesamt_gdw`; Lesart: der Text sagt „bedarf es“, also eine notwendige Bedingung; weitere Voraussetzungen, etwa § 116, sind nicht geprüft, und der Widerspruch bleibt dort unberücksichtigt).
* **Befugnis, Prokura, Entzug, Kündigung: nur ein ‚nein‘ steht fest, wo der Text eine notwendige Bedingung nennt** (`befugt_ja_gdw`, `befugt_nein_gdw`,
  `prokuraBestellung_nein_gdw`, `entzug_nein_gdw`, `artKuendigung_nein_gdw`): Das Modell gibt dort nur dann `nein`, wenn die Bedingung fehlt, und nie `ja`,
  wo der Text nicht mehr als die Bedingung nennt (`prokuraBestellung_nie_ja`, `artKuendigung_nie_ja`). Beim Entzug liegen die Voraussetzungen genau bei Klage aller übrigen und feststehendem Grund
  vor (`entzug_ja_gdw`). Die Kündigung ist nie `nein`, weil Abs 2 Satz 1 nur eine hinreichende Bedingung nennt (`kuendigung_nie_nein`).
* **Klage aller übrigen und Haftung des Übernehmers (`alleUebrigenKlagen_gdw`, `haftung_uebernehmer_gdw`, `schadensersatz_ja_gdw`):** Die Klage-Voraussetzung ist erfüllt, wenn alle Gesellschafter außer dem
  Betroffenen klagen (seine eigene Klage ist unerheblich; bei nur einem Gesellschafter vakuum); der Übernehmer haftet bei gestatteter Übertragung genau bei Verschulden bei der Übertragung; die Ersatzpflicht
  nach § 117 Abs 3 Satz 2 besteht im Modell genau bei Unzeit ohne wichtigen Grund (**Lesart:** Satz 2 nennt eine hinreichende Bedingung; andere Rechtsgrundlagen für Schadensersatz sind nicht modelliert,
  ‚nein‘ heißt hier nur ‚keine Pflicht nach Satz 2‘).
* **Verträglichkeit mit der Informationsordnung (`befugt_mono`, `entzug_mono`, `schadensersatz_mono`, `verwehrung_mono`):** Entscheidet man eine offene Wertung,
  verfeinert sich das Ergebnis dieser Funktionen; ein bereits festes Ergebnis ändert sich dabei nicht, bewiesen nur für den Entzug (`entzug_bestimmt_bleibt`). Annahme: nur die hier genannten Funktionen;
  `uebertragungAnDrittenErlaubt` ist bewusst nicht monoton (Zweifelsregel: `uebertragung_nicht_mono`).
* **Unerheblich ist, was der Text für unerheblich erklärt (`kontrollrechte_unabhaengig`, `abrede_nur_erweiterung_nicht_nein`):** Die Rechte nach § 118 Abs 1
  hängen nicht davon ab, ob der Gesellschafter von der Geschäftsführung ausgeschlossen ist; ausgeschlossen oder beschränkt ist die Abrede immer unwirksam, nur die
  Erweiterung bleibt offen.

## Mutationstest

Geprüft am 21. Dezember 2026 mit `tools/mutiere.py` an einer Arbeitskopie von `UGB.OGGeschaeftsfuehrung` ohne deren eigene Sätze (damit allein dieses Modul die Mutanten tötet; die eigenen
Beispiele des Ausgangsmoduls binden die Definitionen zusätzlich): 73 Mutanten, 70 gültig, 68 getötet, 2 überlebt, 3 ungültig. Die zwei Überlebenden vertauschen die Argumente einer Kleene-Verknüpfung
(`entzugVoraussetzungen`, `artDerKuendigungZulaessig`; gleichwertig: `und` und `oder` sind nach ihrer Tabelle in beiden Argumenten vertauschbar). Definitionen ohne Killer: keine. Zwei weitere Argumentvertauschungen (`schadensersatzBeiUnzeit`, `verwehrungSachverstaendigerZulaessig`) gelten als getötet, sind aber gleichwertig und scheitern nur an der Form der Beweisterme von `schadensersatz_mono` und `verwehrung_mono`. Sätze ohne brechenden Mutanten: Sie sind als ausgewiesen gekennzeichnet
oder folgen aus einem anderen Satz (`entzug_bestimmt_bleibt` aus `entzug_mono`, eigens bewiesen) oder behaupten etwas, das eine Mutation der Definition nicht ändern kann (Unerheblichkeit einer
Eingabe: eine Mutation, die sie verwendet, scheitert dagegen).

## Nicht modelliert

Die Wertungen (erforderlich, gewöhnlich, wichtiger Grund) liegen in `UGB.OGGeschaeftsfuehrung` als Parameter; dieses Modul fügt dazu nichts hinzu. Das
Gericht, das nach § 117 Abs 1 die Befugnis entzieht, ist nicht modelliert; von den Rechtssätzen des Ausgangsmoduls kommt nur RS0061757 (Sachverständiger bei der Bucheinsicht) in `verwehrung_mono` vor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 114 bis 118 UGB (Allaussagen) | `geschaeftsfuehrer_ausgeschlossen_disjunkt`, `handlung_einzel_gdw`, `befugt_nein_gdw`, `entzug_bestimmt_bleibt`

namespace AustrianLawLean.UGB.OGGeschaeftsfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 114: Geschäftsführer und Ausgeschlossene -/

/-- Jeder Gesellschafter ist geschäftsführend oder ausgeschlossen (§ 114 Abs 1 und 2), für jede Liste und jede Übertragung. Eine Übertragung an niemanden oder nur an Nichtgesellschafter ist im Modell nicht abgefangen:
    Dann führt niemand, obwohl § 114 Abs 2 eine Übertragung an einen oder mehrere Gesellschafter voraussetzt. -/
theorem geschaeftsfuehrer_oder_ausgeschlossen (gesellschafter : List Nat) (uebertragen : Option (List Nat)) (x : Nat) (hx : x ∈ gesellschafter) :
    x ∈ geschaeftsfuehrer gesellschafter uebertragen ∨ x ∈ ausgeschlossenVonGeschaeftsfuehrung gesellschafter uebertragen := by
  cases uebertragen with
  | none => exact Or.inl hx
  | some l =>
    by_cases h : l.contains x = true
    · exact Or.inl (List.mem_filter.2 ⟨hx, h⟩)
    · exact Or.inr (List.mem_filter.2 ⟨hx, by simpa using h⟩)

/-- Niemand ist zugleich geschäftsführend und ausgeschlossen (§ 114 Abs 2: „die übrigen“). -/
theorem geschaeftsfuehrer_ausgeschlossen_disjunkt (gesellschafter : List Nat) (uebertragen : Option (List Nat)) (x : Nat) :
    ¬ (x ∈ geschaeftsfuehrer gesellschafter uebertragen ∧ x ∈ ausgeschlossenVonGeschaeftsfuehrung gesellschafter uebertragen) := by
  cases uebertragen with
  | none => simp [ausgeschlossenVonGeschaeftsfuehrung]
  | some l =>
    intro ⟨h1, h2⟩
    have a := (List.mem_filter.1 h1).2
    have b := (List.mem_filter.1 h2).2
    simp_all

/-- Geschäftsführer sind Gesellschafter: Die Liste der Geschäftsführer ist eine Teilliste der Gesellschafter (wer nicht Gesellschafter ist, führt nicht). -/
theorem geschaeftsfuehrer_sublist (gesellschafter : List Nat) (uebertragen : Option (List Nat)) :
    (geschaeftsfuehrer gesellschafter uebertragen).Sublist gesellschafter := by
  cases uebertragen with
  | none => exact List.Sublist.refl _
  | some l => exact List.filter_sublist

/-- Ohne Übertragung (§ 114 Abs 1) führen alle, und niemand ist ausgeschlossen (ausgewiesen: Entfaltung der beiden Definitionen). -/
theorem ohne_uebertragung_alle_fuehren (gesellschafter : List Nat) :
    geschaeftsfuehrer gesellschafter none = gesellschafter ∧ ausgeschlossenVonGeschaeftsfuehrung gesellschafter none = [] := ⟨rfl, rfl⟩

example :
    (2 ∈ geschaeftsfuehrer [1, 2, 3] (some [2, 7]) ∧ 2 ∉ ausgeschlossenVonGeschaeftsfuehrung [1, 2, 3] (some [2, 7])) ∧
    (1 ∈ ausgeschlossenVonGeschaeftsfuehrung [1, 2, 3] (some [2, 7]) ∧ 1 ∉ geschaeftsfuehrer [1, 2, 3] (some [2, 7])) := by decide

/-! ## § 114 Abs 3 und 4 -/

/-- Im Modell (Lesart: ‚nein‘ heißt nur ‚nicht nach Abs 3 geschuldet‘) bestehen Auskunft und Rechenschaft genau dann, wenn der Gesellschafter es verlangt (Abs 3, „auf Verlangen“), gleichgültig, ob Nachrichten erforderlich sind. -/
theorem pflicht_auf_verlangen (p : Pflicht) (hp : p ≠ .nachricht) (verlangt : Bool) (erforderlich : Wertung) :
    pflichtBesteht p verlangt erforderlich = (if verlangt then .ja else .nein) := by
  cases p <;> cases verlangt <;> simp_all [pflichtBesteht, Wertung.ofBool]

/-- Die Pflicht zu Nachrichten hängt nur an der Erforderlichkeit, nie am Verlangen (Abs 3). (ausgewiesen: entfaltet die Definition). -/
theorem pflicht_nachricht_unabhaengig_vom_verlangen (v v' : Bool) (e : Wertung) :
    pflichtBesteht .nachricht v e = pflichtBesteht .nachricht v' e := rfl

/-- Bei einem Gehilfen (Satz 3) gibt das Modell nie ‚haftet nicht‘: Der Text nennt dort nur das Einstehen, nicht ein Nichteinstehen. -/
theorem haftung_gehilfe_nie_haftetNicht (g v1 v2 : Bool) : haftungFuerDritten .gehilfe g v1 v2 ≠ .haftetNicht := by
  cases v2 <;> simp [haftungFuerDritten]

/-- Ohne Gestattung der Übertragung (Satz 2 gilt nur für den gestatteten Fall) bleibt die Haftung für den Übernehmer ‚nicht geregelt‘, auch bei Verschulden. -/
theorem haftung_ohne_gestattung_nichtGeregelt (v1 v2 : Bool) : haftungFuerDritten .uebernehmer false v1 v2 = .nichtGeregelt := by
  simp [haftungFuerDritten]

/-- Bei gestatteter Übertragung entscheidet im Modell nur das Verschulden bei der Übertragung; das Verschulden eines Gehilfen ist für den Übernehmer unerheblich (das folgt aus der Trennung von Übernehmer und Gehilfe im Modell, nicht aus einem eigenen Satz des Textes). -/
theorem haftung_uebernehmer_gestattet (v1 v2 v2' : Bool) :
    haftungFuerDritten .uebernehmer true v1 v2 = haftungFuerDritten .uebernehmer true v1 v2' := by
  simp [haftungFuerDritten]

/-- Bei gestatteter Übertragung steht der Übernehmer genau dann ein, wenn ihm bei der Übertragung ein Verschulden zur Last fällt (Satz 2: „nur ein ihm bei der Übertragung zur Last fallendes Verschulden“). -/
theorem haftung_uebernehmer_gdw (v1 v2 : Bool) :
    (haftungFuerDritten .uebernehmer true v1 v2 = .haftet ↔ v1 = true) ∧ (haftungFuerDritten .uebernehmer true v1 v2 = .haftetNicht ↔ v1 = false) := by
  cases v1 <;> simp [haftungFuerDritten]

/-- Die Zweifelsregel (Abs 4 Satz 1) ist **nicht** monoton in der Informationsordnung: Aus `offen` wird `nein`, obwohl `offen ⊑ ja` und das Ergebnis bei `ja` `ja` ist. Das ist
    gewollt (im Zweifel gilt das Verbot), aber eine Grenze der Verträglichkeitssätze unten. -/
theorem uebertragung_nicht_mono :
    ¬ (∀ a b : Wertung, Wertung.Verfeinert a b → Wertung.Verfeinert (uebertragungAnDrittenErlaubt a) (uebertragungAnDrittenErlaubt b)) := by
  intro h
  have := h .offen .ja (Wertung.offen_verfeinert _)
  revert this
  decide

/-- Die Zweifelsregel ergibt nie `offen`: Das Ergebnis steht immer fest. -/
theorem uebertragung_nie_offen (g : Wertung) : uebertragungAnDrittenErlaubt g ≠ .offen := by
  cases g <;> simp [uebertragungAnDrittenErlaubt]

/-! ## § 115: Handlungsbefugnis -/

/-- Bei Einzelgeschäftsführung bleibt die Handlung bei Widerspruch eines anderen unzulässig, auch bei Zustimmung aller und bei Gefahr im Verzug (§ 115 Abs 1 nennt keine Ausnahme). -/
theorem handlung_einzel_widerspruch (z g : Bool) : handlungZulaessig .einzel true z g = false := by
  simp [handlungZulaessig]

/-- Bei Einzelgeschäftsführung steht § 115 der Handlung genau dann nicht entgegen, wenn kein Widerspruch vorliegt; Zustimmung und Gefahr im Verzug sind unerheblich (Lesart, siehe Befund). Ob die Handlung über den gewöhnlichen
    Geschäftsbetrieb hinausgeht und einen einstimmigen Beschluss braucht (§ 116), ist hier nicht geprüft. -/
theorem handlung_einzel_gdw (w z g : Bool) : handlungZulaessig .einzel w z g = true ↔ w = false := by
  cases w <;> simp [handlungZulaessig]

/-- Bei Gesamtgeschäftsführung ist die Handlung genau dann zulässig, wenn alle zustimmen oder Gefahr im Verzug ist; ein Widerspruch ist dort unerheblich (Lesart zu § 115 Abs 2). -/
theorem handlung_gesamt_gdw (w z g : Bool) : handlungZulaessig .gesamt w z g = true ↔ (z = true ∨ g = true) := by
  cases z <;> cases g <;> simp [handlungZulaessig]

/-- Gefahr im Verzug ändert nur bei Gesamtgeschäftsführung etwas: Bei Einzelgeschäftsführung ist das Ergebnis dafür gleich. (ausgewiesen: entfaltet die Definition). -/
theorem handlung_einzel_gefahr_unerheblich (w z g g' : Bool) :
    handlungZulaessig .einzel w z g = handlungZulaessig .einzel w z g' := rfl

/-- Weisungsabweichung (§ 115 Abs 3 Satz 1): Ohne Bindung an Weisungen sagt der Text nichts (`none`), bei Bindung gilt die Wertung der Billigung unverändert. -/
theorem abweichung_gdw_gebunden (g : Bool) (w : Wertung) :
    (abweichungVonWeisung g w = none ↔ g = false) ∧ (g = true → abweichungVonWeisung g w = some w) := by
  cases g <;> simp [abweichungVonWeisung]

/-- Abweichung von Weisungen (Abs 3 Satz 2): Die Anzeige ist ohne Gefahr im Verzug geschuldet (`ja`), mit Gefahr im Verzug `offen` und
    nie `nein` (Lesart: der Text lässt offen, ob die Anzeige entfällt). -/
theorem abweichung_anzeige_nie_nein (g : Bool) : (pflichtenBeiAbweichung g).anzeigen ≠ .nein := by
  cases g <;> simp [pflichtenBeiAbweichung]

/-- Das Abwarten entfällt genau bei Gefahr im Verzug (Abs 3 Satz 2: „wenn nicht Gefahr im Verzug ist“). -/
theorem abweichung_abwarten_gdw (g : Bool) : (pflichtenBeiAbweichung g).abwarten = true ↔ g = false := by
  cases g <;> simp [pflichtenBeiAbweichung]

/-! ## § 116: Befugnis und Prokura -/

/-- `befugt` ist genau dann `ja`, wenn die Handlung gewöhnlich ist: Der einstimmige Beschluss allein macht aus einer ungewöhnlichen Handlung kein `ja`
    („erforderlich“ ist eine notwendige Bedingung). -/
theorem befugt_ja_gdw (g : Wertung) (b : Bool) : befugt g b = .ja ↔ g = .ja := by
  cases g <;> cases b <;> simp [befugt]

/-- `befugt` ist genau dann `nein`, wenn die Handlung nicht gewöhnlich ist und der einstimmige Beschluss fehlt (§ 116 Abs 2). -/
theorem befugt_nein_gdw (g : Wertung) (b : Bool) : befugt g b = .nein ↔ (g = .nein ∧ b = false) := by
  cases g <;> cases b <;> simp [befugt]

/-- `befugt` ist monoton: Entscheidet man die Wertung ‚gewöhnlich‘, verfeinert sich das Ergebnis. -/
theorem befugt_mono {g g' : Wertung} (h : Wertung.Verfeinert g g') (b : Bool) :
    Wertung.Verfeinert (befugt g b) (befugt g' b) := by
  cases g <;> cases g' <;> cases b <;> simp_all [Wertung.Verfeinert, befugt]

/-- Die Voraussetzungsprüfung der Prokurabestellung ist nie `ja`: Zustimmung aller oder Gefahr im Verzug ist notwendige Bedingung, nicht schon hinreichend (§ 116 Abs 3 Satz 1; weitere Voraussetzungen nicht modelliert). -/
theorem prokuraBestellung_nie_ja (gf z : List Nat) (g : Bool) : prokuraBestellungVoraussetzung gf z g ≠ .ja := by
  unfold prokuraBestellungVoraussetzung
  split <;> simp

/-- `nein` genau dann, wenn weder alle geschäftsführenden Gesellschafter zugestimmt haben noch Gefahr im Verzug ist. -/
theorem prokuraBestellung_nein_gdw (gf z : List Nat) (g : Bool) :
    prokuraBestellungVoraussetzung gf z g = .nein ↔ (∃ x ∈ gf, x ∉ z) ∧ g = false := by
  unfold prokuraBestellungVoraussetzung
  cases g <;> simp [List.all_eq_true]

/-- Der Widerruf der Prokura ist für jeden Befugten möglich (`some true`) und sonst nie `some false`: Der Text sagt zu Nichtbefugten nichts. -/
theorem prokuraWiderruf_nie_false (b : List Nat) (w : Nat) : prokuraWiderrufMoeglich b w ≠ some false := by
  unfold prokuraWiderrufMoeglich
  split <;> simp

/-- Jeder zur Erteilung Befugte kann widerrufen (Satz 2). -/
theorem prokuraWiderruf_befugte (b : List Nat) (w : Nat) (h : w ∈ b) : prokuraWiderrufMoeglich b w = some true := by
  simp [prokuraWiderrufMoeglich, h]

/-! ## § 117: Entzug und Kündigung -/

/-- Der Entzug setzt die Klage aller übrigen voraus: Klagen nicht alle, ist das Ergebnis `nein`, welche Wertung auch gilt (Feststehend schlägt offen). -/
theorem entzug_nein_gdw (k : Bool) (w : Wertung) :
    entzugVoraussetzungen k w = .nein ↔ (k = false ∨ w = .nein) := by
  cases k <;> cases w <;> simp [entzugVoraussetzungen, Wertung.und, Wertung.ofBool]

/-- Die Voraussetzungen des Entzugs liegen genau dann vor (`ja`), wenn alle übrigen klagen und der wichtige Grund feststeht. -/
theorem entzug_ja_gdw (k : Bool) (w : Wertung) :
    entzugVoraussetzungen k w = .ja ↔ (k = true ∧ w = .ja) := by
  cases k <;> cases w <;> simp [entzugVoraussetzungen, Wertung.und, Wertung.ofBool]

/-- `entzugVoraussetzungen` ist monoton in der Wertung des wichtigen Grundes. -/
theorem entzug_mono (k : Bool) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (entzugVoraussetzungen k w) (entzugVoraussetzungen k w') := by
  cases k <;> cases w <;> cases w' <;> simp_all [Wertung.Verfeinert, entzugVoraussetzungen, Wertung.und, Wertung.ofBool]

/-- Steht das Ergebnis schon fest, bleibt es nach Entscheidung der Wertung gleich. -/
theorem entzug_bestimmt_bleibt (k : Bool) {w w' : Wertung} (h : Wertung.Verfeinert w w')
    (hb : entzugVoraussetzungen k w ≠ .offen) : entzugVoraussetzungen k w = entzugVoraussetzungen k w' :=
  Wertung.gleich_wenn_bestimmt (entzug_mono k h) hb

/-- Klage „aller übrigen“ (§ 117 Abs 1): Es klagen alle Gesellschafter außer dem Betroffenen; ob der Betroffene selbst klagt, ist unerheblich. -/
theorem alleUebrigenKlagen_gdw (ges kl : List Nat) (b : Nat) :
    alleUebrigenKlagen ges kl b = true ↔ ∀ x ∈ ges, x ≠ b → x ∈ kl := by
  simp only [alleUebrigenKlagen, List.all_eq_true, List.mem_filter, bne_iff_ne, ne_eq, List.contains_iff_mem, and_imp]

/-- Ob der Betroffene selbst klagt, ändert die Voraussetzung nicht. -/
theorem alleUebrigenKlagen_betroffener_unerheblich (ges kl : List Nat) (b : Nat) :
    alleUebrigenKlagen ges (b :: kl) b = alleUebrigenKlagen ges kl b := by
  apply Bool.eq_iff_iff.2
  rw [alleUebrigenKlagen_gdw, alleUebrigenKlagen_gdw]
  constructor
  · intro h x hx hne
    rcases List.mem_cons.1 (h x hx hne) with h1 | h1
    · exact absurd h1 hne
    · exact h1
  · intro h x hx hne
    exact List.mem_cons_of_mem _ (h x hx hne)

/-- Grobe Pflichtverletzung und Unfähigkeit sind wichtige Gründe, welche Wertung für sonstige Gründe auch gilt (§ 117 Abs 1, „insbesondere“: Beispiele neben der Grundregel). -/
theorem wichtigerGrund_beispiele_ja (g u : Bool) (h : g = true ∨ u = true) (s : Wertung) : wichtigerGrundEntzug g u s = .ja := by
  rcases h with rfl | rfl <;> simp [wichtigerGrundEntzug]

/-- Ohne die genannten Beispiele entscheidet allein die Wertung (der Text führt sie nur als Beispiele: kein ‚nein‘ aus ihrem Fehlen). -/
theorem wichtigerGrund_ohne_beispiele (s : Wertung) : wichtigerGrundEntzug false false s = s := by
  simp [wichtigerGrundEntzug]

/-- Die Kündigung ist nie `nein` (der Text nennt nur eine hinreichende Bedingung, Abs 2 Satz 1). -/
theorem kuendigung_nie_nein (w : Wertung) : kuendigungMoeglich w ≠ .nein := by
  cases w <;> simp [kuendigungMoeglich]

/-- Die Kündigung ist genau bei wichtigem Grund `ja`. -/
theorem kuendigung_ja_gdw (w : Wertung) : kuendigungMoeglich w = .ja ↔ w = .ja := by
  cases w <;> simp [kuendigungMoeglich]

/-- Die Art der Kündigung ist nie `ja` (notwendige Bedingung, Abs 3 Satz 1). -/
theorem artKuendigung_nie_ja (v : Bool) (w : Wertung) : artDerKuendigungZulaessig v w ≠ .ja := by
  cases v <;> cases w <;> simp [artDerKuendigungZulaessig, Wertung.oder, Wertung.ofBool]

/-- `nein` genau dann, wenn keine Vorsorge möglich ist und ein wichtiger Grund für die Unzeit nicht besteht. -/
theorem artKuendigung_nein_gdw (v : Bool) (w : Wertung) :
    artDerKuendigungZulaessig v w = .nein ↔ (v = false ∧ w = .nein) := by
  cases v <;> cases w <;> simp [artDerKuendigungZulaessig, Wertung.oder, Wertung.ofBool]

/-- Steht ein wichtiger Grund fest (`ja`), besteht keine Ersatzpflicht nach Satz 2; ist der Grund offen, ist das Ergebnis bei Kündigung zur Unzeit `offen` und sonst `nein`. Andere Rechtsgrundlagen sind nicht modelliert. -/
theorem schadensersatz_mit_wichtigem_grund_nein (u : Bool) : schadensersatzBeiUnzeit u .ja = .nein := by
  cases u <;> simp [schadensersatzBeiUnzeit, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- Schadensersatz bei Unzeit besteht (`ja`) genau bei Kündigung zur Unzeit ohne wichtigen Grund; ohne Unzeit ist er immer `nein` (Abs 3 Satz 2). -/
theorem schadensersatz_ja_gdw (u : Bool) (w : Wertung) : schadensersatzBeiUnzeit u w = .ja ↔ (u = true ∧ w = .nein) := by
  cases u <;> cases w <;> simp [schadensersatzBeiUnzeit, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- Ohne Kündigung zur Unzeit besteht keine Pflicht nach Satz 2. -/
theorem schadensersatz_ohne_unzeit_nein (w : Wertung) : schadensersatzBeiUnzeit false w = .nein := by
  cases w <;> simp [schadensersatzBeiUnzeit, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- Entscheidet man die Wertung des wichtigen Grundes, verfeinert sich das Ergebnis. -/
theorem schadensersatz_mono (u : Bool) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (schadensersatzBeiUnzeit u w) (schadensersatzBeiUnzeit u w') := by
  unfold schadensersatzBeiUnzeit
  exact Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.nicht_mono h)

/-- Der Verzicht auf das Kündigungsrecht ist nie wirksam (Abs 2 Satz 2; ausgewiesen: Konstante). -/
theorem verzicht_nie_wirksam : verzichtAufKuendigungsrechtWirksam = false := rfl

/-! ## § 118: Kontrollrecht -/

/-- Die Kontrollrechte hängen nicht davon ab, ob der Gesellschafter von der Geschäftsführung ausgeschlossen ist (§ 118 Abs 1: „auch wenn“). (ausgewiesen: entfaltet die Definition). -/
theorem kontrollrechte_unabhaengig (a b : Bool) : kontrollrechte a = kontrollrechte b := rfl

/-- Jedes der drei Rechte des Abs 1 steht jedem Gesellschafter zu, und es gibt genau diese drei (ohne Doppelte). -/
theorem kontrollrechte_vollstaendig (a : Bool) (r : Kontrollrecht) : r ∈ kontrollrechte a ∧ (kontrollrechte a).length = 3 := by
  cases r <;> simp [kontrollrechte]

/-- Nur die Erweiterung des Kontrollrechts bleibt offen; Ausschluss und Beschränkung sind unwirksam (Abs 2). -/
theorem abrede_nur_erweiterung_nicht_nein (a : Abrede) : abredeWirksam a ≠ .nein ↔ a = .erweiterung := by
  cases a <;> simp [abredeWirksam]

/-- Die Verwehrung des Sachverständigen ist monoton in beiden Wertungen (RS0061757, Modell der Rechtssatz-Lesart). -/
theorem verwehrung_mono {a a' b b' : Wertung} (ha : Wertung.Verfeinert a a') (hb : Wertung.Verfeinert b b') :
    Wertung.Verfeinert (verwehrungSachverstaendigerZulaessig a b) (verwehrungSachverstaendigerZulaessig a' b') :=
  Wertung.oder_mono ha hb

/-! ## Beispiele zu den Allaussagen (jeder Satz an konkreten Eingaben) -/

example : pflichtBesteht .auskunft true .nein = .ja ∧ pflichtBesteht .rechenschaft false .ja = .nein := by decide
example : pflichtBesteht .nachricht true .offen = pflichtBesteht .nachricht false .offen := by decide
example : haftungFuerDritten .gehilfe true true false = .nichtGeregelt ∧ haftungFuerDritten .gehilfe true true true = .haftet := by decide
example : haftungFuerDritten .uebernehmer false true true = .nichtGeregelt := by decide
example : haftungFuerDritten .uebernehmer true true true = haftungFuerDritten .uebernehmer true true false := by decide
example : uebertragungAnDrittenErlaubt .offen = .nein ∧ uebertragungAnDrittenErlaubt .ja = .ja := by decide
example : handlungZulaessig .einzel true true true = false ∧ handlungZulaessig .einzel false false false = true := by decide
example : handlungZulaessig .gesamt true false true = true ∧ handlungZulaessig .gesamt true false false = false := by decide
example : (pflichtenBeiAbweichung true).anzeigen = .offen ∧ (pflichtenBeiAbweichung false).abwarten = true := by decide
example : befugt .nein true = .offen ∧ befugt .nein false = .nein ∧ befugt .ja false = .ja := by decide
example : prokuraBestellungVoraussetzung [1, 2] [1] false = .nein ∧ prokuraBestellungVoraussetzung [1, 2] [1, 2] false = .offen := by decide
example : prokuraWiderrufMoeglich [4, 5] 5 = some true ∧ prokuraWiderrufMoeglich [4, 5] 6 = none := by decide
example : entzugVoraussetzungen false .offen = .nein ∧ entzugVoraussetzungen true .offen = .offen ∧ entzugVoraussetzungen true .ja = .ja := by decide
example : wichtigerGrundEntzug true false .nein = .ja ∧ wichtigerGrundEntzug false false .offen = .offen := by decide
example : kuendigungMoeglich .nein = .offen ∧ kuendigungMoeglich .ja = .ja := by decide
example : artDerKuendigungZulaessig false .nein = .nein ∧ artDerKuendigungZulaessig true .nein = .offen := by decide
example : schadensersatzBeiUnzeit true .ja = .nein ∧ schadensersatzBeiUnzeit false .nein = .nein ∧ schadensersatzBeiUnzeit true .nein = .ja := by decide
example : haftungFuerDritten .uebernehmer true true false = .haftet ∧ haftungFuerDritten .uebernehmer true false true = .haftetNicht := by decide
example : kontrollrechte true = kontrollrechte false ∧ Kontrollrecht.einsicht ∈ kontrollrechte true := by decide
example : abweichungVonWeisung false .ja = none ∧ abweichungVonWeisung true .offen = some .offen := by decide
example : alleUebrigenKlagen [1, 2, 3] [2, 3] 1 = true ∧ alleUebrigenKlagen [1, 2, 3] [1, 3] 1 = false := by decide
example : alleUebrigenKlagen [1, 2, 3] [1, 2, 3] 1 = alleUebrigenKlagen [1, 2, 3] [2, 3] 1 := by decide
example : abredeWirksam .erweiterung = .offen ∧ abredeWirksam .beschraenkung = .nein := by decide
example : verwehrungSachverstaendigerZulaessig .offen .ja = .ja := by decide

end AustrianLawLean.UGB.OGGeschaeftsfuehrung
