import AustrianLawLean.VwGG.Aufwandersatz

/-!
# Aufwandersatz vor dem Verwaltungsgerichtshof: Aussagen für alle Eingaben (§§ 47 bis 51 VwGG)

Ergänzt `AustrianLawLean.VwGG.Aufwandersatz`. Dort prüfen die Sätze `anspruch_faelle`, `ersatzfaehig_faelle`, `gleicheTeile_grenzen`,
`innenanteil_faelle` und `weitesteEntfernung_faelle` einzelne Werte. Dieses Modul beweist, was für **jede** Eingabe gilt, und
zeigt an Beispielen, wo die Schranken scharf sind. Es ändert keine Definition des Basismoduls.

Fassung und Wortlaut: wie im Basismodul `AustrianLawLean.VwGG.Aufwandersatz` (RIS, geltende Fassung vom 15. Dezember 2026, VwGG, Gesetzesnummer `10000795`:
§ 47 `NOR40254656`, § 48 `NOR40148084`, § 49 `NOR40148142`, § 50 `NOR40148086`, § 51 `NOR40148087`). Zitate in diesem Modul:
* § 47 Abs 2 Z 1: „der Revisionswerber im Fall der Aufhebung des angefochtenen Erkenntnisses oder Beschlusses oder der Entscheidung in der Sache selbst;“
* § 47 Abs 2 Z 2: „der Rechtsträger im Sinne des Abs. 5 im Fall der Abweisung der Revision.“
* § 47 Abs 3: „Mitbeteiligte haben einen Anspruch auf Aufwandersatz im Fall der Abweisung der Revision.“
* § 49 Abs 6 Satz 2: „Der dieser Partei zustehende Ersatz für Schriftsatz- und für Verhandlungsaufwand ist an die die Partei bildenden Mitbeteiligten zu gleichen Teilen zu leisten.“
* § 49 Abs 6 Satz 3: „Der Berechnung der Reisekosten sind die Verhältnisse jenes Mitbeteiligten zugrunde zu legen, der die größte Entfernung zurückzulegen hatte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene Abfrage; Stand der Suche im Dateikopf von `AustrianLawLean.VwGG.Aufwandersatz` (Justiz 0 Treffer zu §§ 47 bis 50, VwGH und VfGH nicht abgefragt).
Dieses Modul enthält keinen Rechtsprechungssatz.

## Befunde

Alle Befunde gelten für die Funktionen des Basismoduls unter deren Annahmen (Beträge in ganzen Cent als Eingabe, Tatsachen als Eingaben).

* **Die Seiten sind getrennt (`revisionswerber_und_traeger_nie_beide`, `revisionswerber_und_mitbeteiligter_nie_beide`):** Für jeden Ausgang, jede Kombination der Gleichstellungen nach §§ 50, 51 und für beide Werte der Art-133-Eingabe hat im
  Modell der §§ 47 bis 51 nie zugleich der Revisionswerber und der Rechtsträger oder der Revisionswerber und ein Mitbeteiligter einen Anspruch; Rechtsträger und Mitbeteiligter haben ihn dagegen immer zusammen oder gar nicht, soweit nicht Abs 4 den Rechtsträger ausschließt
  (`traeger_gdw_mitbeteiligter_ohne_art133`, `traeger_anspruch_gdw`, `mitbeteiligter_anspruch_gdw`). Das folgt aus dem Wortlaut (Aufhebung oder Sachentscheidung einerseits, Abweisung andererseits) und ist hier für alle Eingaben bewiesen.
* **Genau wann der Anspruch besteht (`revisionswerber_anspruch_gdw`, `mitbeteiligter_anspruch_gdw`, `traeger_anspruch_gdw`):** Äquivalenzen für alle Ausgänge einschließlich der Gleichstellungen nach §§ 50 und 51, im Modell der §§ 47 bis 51 (die §§ 52 bis 59 stehen in eigenen Modulen unter `VwGG/` und sind hier nicht herangezogen; sie können weitere Ansprüche geben, etwa dem Revisionswerber bei Klaglosstellung nach § 55).
* **Abs 4 trifft nur zwei Seiten (`anspruch_ausgeschlossen_gdw`):** `ausgeschlossen` kommt genau dann vor, wenn die Art-133-Eingabe gesetzt ist und die Partei nicht Mitbeteiligter ist.
* **Die Gleichstellungen sind stabil (`massgeblicherAusgang_idempotent`):** Wendet man sie zweimal an, ändert sich nichts mehr.
* **Teilen (`gleicheTeile_zerlegung`, `gleicheTeile_rest_scharf`):** `n · Anteil + Rest = Betrag` und `Rest < n`; der Rest kann jeden Wert bis `n − 1` erreichen. Wer den Rest bekommt, sagt der Text nicht (Wortlautfrage des Basismoduls, bleibt offen).
* **Innenverhältnis (`innenanteil_le_zahlung`, `innenanteile_summe_le`, `innenanteil_mono`, `innenanteile_zwei_verlust_hoechstens_ein_cent`):** Kein Anteil übersteigt die Zahlung (sofern der eigene Betrag die Summe nicht übersteigt), die Anteile aller Mitbeteiligten zusammen auch nicht (die Abrundung verteilt nie mehr als gezahlt wurde), und bei zwei Mitbeteiligten gehen höchstens
  ein Cent verloren (scharf, `innenanteile_zwei_verlust_beispiele`). Das ist eine Eigenschaft der Abrundung des Modells (Lesart: der Text sagt nicht, wie ein nicht teilbarer Betrag verteilt wird), nicht des Gesetzes.
* **Größte Entfernung (`weitesteEntfernung_max`, `weitesteEntfernung_isSome_gdw`):** Das Ergebnis kommt in der Liste vor und ist von keinem Eintrag übertroffen; es gibt genau dann keines, wenn es keine Mitbeteiligten gibt.
* **Fahrkosten (`fahrkostenErsatz_le_tarif`, `fahrkostenErsatz_mono_tarif`, `fahrkostenErsatz_anti_ermaessigung`, `fahrkostenErsatz_null_gdw`):** Nie mehr als der Tarif, steigend im Tarif, fallend in der Ermäßigung, null genau ab Ermäßigung gleich Tarif.
* **Pauschale der Behörde (`pauschaleBehoerdeZulaessig_gdw_halbe`, `pauschaleBehoerdeZulaessig_anti`):** Zulässig genau bis zur abgerundeten Hälfte; bei ungeradem Betrag liegt die Grenze eine halbe Einheit unter der Hälfte (zum Beispiel 999 Cent: höchstens 499).
* **Keine Scheinparameter (`ersatzfaehig_reisekosten_immer`, `ersatzfaehig_paragraph21_ohne_bedingung`, `ersatzfaehig_gebuehren_nur_nicht_paragraph21`, `massgebendeVerhaeltnisse_paragraph21_unabhaengig_vom_berufsvertreter`, `massgebendeVerhaeltnisse_ohne_paragraph21_unabhaengig_von_23`):**
  Was § 48 ohne die Bedingung der Vertretung durch einen Berufsvertreter gewährt (Reisekosten auf der Ebene des § 48, Partei nach § 21 ohne Berufsvertreter), hängt im Modell wirklich nicht von der jeweiligen Eingabe ab.
* **`aufenthaltskostenErsatz`:** `none` genau bei offener Notwendigkeit (`aufenthaltskostenErsatz_offen_gdw`); feststehend schlägt offen, weil der Wert nur an dieser einen Wertung hängt.

**Annahmen:** Wie im Basismodul; die Pauschalbeträge sind Eingaben der Verordnung, nie Konstanten. Sätze, die nur eine Definition entfalten, sind im Docstring als „ausgewiesen“ gekennzeichnet und stehen nicht in der Modultabelle.

## Nicht modelliert

* Alles, was das Basismodul unter „Nicht modelliert“ nennt, und die §§ 52 bis 59 VwGG (andere Module des Verzeichnisses `VwGG/`).
* Eine Aussage zu mehr als zwei Mitbeteiligten über die Summenschranke hinaus: Dass bei `n` Mitbeteiligten höchstens `n − 1` Cent verloren gehen, ist hier nicht bewiesen (nur für zwei).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47 bis 51 VwGG (Allaussagen: Anspruch genau wann, getrennte Seiten, Teilen, Innenanteil, größte Entfernung, Fahrkosten) | `revisionswerber_und_traeger_nie_beide`, `mitbeteiligter_anspruch_gdw`, `innenanteile_summe_le`, `weitesteEntfernung_max`

namespace AustrianLawLean.VwGG.AufwandersatzAllaussagen

open AustrianLawLean.VwGG.Aufwandersatz
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Anspruch (§§ 47, 50, 51) -/

/-- **Satz (§§ 50, 51, ausgewiesen: folgt durch Entfalten, aber für alle Eingaben):** Der Ausgang nach den Gleichstellungen ändert sich bei nochmaliger Anwendung nicht. -/
theorem massgeblicherAusgang_idempotent (a : Ausgang) (nachVorlage aoRevision vorverfahren : Bool) :
    massgeblicherAusgang (massgeblicherAusgang a nachVorlage aoRevision vorverfahren) nachVorlage aoRevision vorverfahren
      = massgeblicherAusgang a nachVorlage aoRevision vorverfahren := by
  cases a <;> cases nachVorlage <;> cases aoRevision <;> cases vorverfahren <;> decide

-- Anwendung auf konkrete Werte:
example : massgeblicherAusgang (massgeblicherAusgang .zurueckziehung true false false) true false false
    = massgeblicherAusgang .zurueckziehung true false false :=
  massgeblicherAusgang_idempotent .zurueckziehung true false false

/-- **Satz (§ 47 Abs 2 Z 1, § 50):** Der Revisionswerber hat genau dann einen Anspruch, wenn Abs 4 nicht eingreift und das Erkenntnis ganz oder teilweise aufgehoben wurde oder der Verwaltungsgerichtshof in der Sache selbst entschieden hat.
    Nach den §§ 47 bis 51 gibt ihm eine Zurückweisung oder Zurückziehung nie einen Anspruch, auch nicht nach der Vorlage (§ 51 stellt sie der Abweisung gleich); die §§ 52 bis 59 (etwa die Klaglosstellung, § 55) sind hier nicht herangezogen. -/
theorem revisionswerber_anspruch_gdw (a : Ausgang) (nachVorlage aoRevision vorverfahren art133 : Bool) :
    anspruchNach47bis51 .revisionswerber a nachVorlage aoRevision vorverfahren art133 = .besteht ↔
      (art133 = false ∧ (a = .aufhebung ∨ a = .teilaufhebung ∨ a = .sachentscheidung)) := by
  cases a <;> cases nachVorlage <;> cases aoRevision <;> cases vorverfahren <;> cases art133 <;> decide

-- Anwendung auf konkrete Werte:
example : anspruchNach47bis51 .revisionswerber .aufhebung false false false false = .besteht :=
  (revisionswerber_anspruch_gdw .aufhebung false false false false).2 ⟨rfl, Or.inl rfl⟩

/-- **Satz (§ 47 Abs 2 Z 2, Abs 4, §§ 50, 51):** Der Rechtsträger hat genau dann einen Anspruch, wenn Abs 4 nicht eingreift und die Revision abgewiesen wurde oder nach § 51 als abgewiesen gilt. -/
theorem traeger_anspruch_gdw (a : Ausgang) (nachVorlage aoRevision vorverfahren art133 : Bool) :
    anspruchNach47bis51 .parteiNachParagraph21 a nachVorlage aoRevision vorverfahren art133 = .besteht ↔
      (art133 = false ∧ (a = .abweisung ∨ ((a = .zurueckweisung ∨ a = .zurueckziehung) ∧ ((aoRevision = false ∧ nachVorlage = true) ∨ (aoRevision = true ∧ vorverfahren = true))))) := by
  cases a <;> cases nachVorlage <;> cases aoRevision <;> cases vorverfahren <;> cases art133 <;> decide

-- Anwendung auf konkrete Werte:
example : anspruchNach47bis51 .parteiNachParagraph21 .abweisung false false false false = .besteht :=
  (traeger_anspruch_gdw .abweisung false false false false).2 ⟨rfl, Or.inl rfl⟩

/-- **Satz (§ 47 Abs 3, Abs 4, §§ 50, 51):** Ein Mitbeteiligter hat genau dann einen Anspruch, wenn die Revision abgewiesen wurde oder nach § 51 als abgewiesen gilt; die Art-133-Eingabe ändert daran nichts (Abs 4 nennt die Mitbeteiligten nicht). -/
theorem mitbeteiligter_anspruch_gdw (a : Ausgang) (nachVorlage aoRevision vorverfahren art133 : Bool) :
    anspruchNach47bis51 .mitbeteiligter a nachVorlage aoRevision vorverfahren art133 = .besteht ↔
      (a = .abweisung ∨ ((a = .zurueckweisung ∨ a = .zurueckziehung) ∧ ((aoRevision = false ∧ nachVorlage = true) ∨ (aoRevision = true ∧ vorverfahren = true)))) := by
  cases a <;> cases nachVorlage <;> cases aoRevision <;> cases vorverfahren <;> cases art133 <;> decide

-- Anwendung auf konkrete Werte:
example : anspruchNach47bis51 .mitbeteiligter .zurueckweisung false true true false = .besteht :=
  (mitbeteiligter_anspruch_gdw .zurueckweisung false true true false).2 (Or.inr ⟨Or.inl rfl, Or.inr ⟨rfl, rfl⟩⟩)

/-- **Satz (Rechtsträger und Mitbeteiligter zusammen; ausgewiesen: folgt aus den beiden Äquivalenzen darüber, wird hier eigens bewiesen):** Greift Abs 4 nicht ein, hat der Rechtsträger genau dann einen Anspruch, wenn ihn der Mitbeteiligte hat (für jeden Ausgang). -/
theorem traeger_gdw_mitbeteiligter_ohne_art133 (a : Ausgang) (nachVorlage aoRevision vorverfahren : Bool) :
    anspruchNach47bis51 .parteiNachParagraph21 a nachVorlage aoRevision vorverfahren false = .besteht ↔
      anspruchNach47bis51 .mitbeteiligter a nachVorlage aoRevision vorverfahren false = .besteht := by
  cases a <;> cases nachVorlage <;> cases aoRevision <;> cases vorverfahren <;> decide

-- Anwendung auf konkrete Werte:
example : anspruchNach47bis51 .mitbeteiligter .abweisung false false false false = .besteht :=
  (traeger_gdw_mitbeteiligter_ohne_art133 .abweisung false false false).1 (by decide)

/-- **Satz (getrennte Seiten):** Revisionswerber und Rechtsträger haben nie zugleich einen Anspruch, für keinen Ausgang, keine Gleichstellung und beide Werte der Art-133-Eingabe. -/
theorem revisionswerber_und_traeger_nie_beide (a : Ausgang) (nachVorlage aoRevision vorverfahren art133 : Bool) :
    ¬ (anspruchNach47bis51 .revisionswerber a nachVorlage aoRevision vorverfahren art133 = .besteht ∧
       anspruchNach47bis51 .parteiNachParagraph21 a nachVorlage aoRevision vorverfahren art133 = .besteht) := by
  cases a <;> cases nachVorlage <;> cases aoRevision <;> cases vorverfahren <;> cases art133 <;> decide

-- Anwendung auf konkrete Werte:
example : ¬ (anspruchNach47bis51 .revisionswerber .abweisung false false false false = .besteht ∧
    anspruchNach47bis51 .parteiNachParagraph21 .abweisung false false false false = .besteht) :=
  revisionswerber_und_traeger_nie_beide .abweisung false false false false

/-- **Satz (getrennte Seiten):** Revisionswerber und Mitbeteiligter haben nie zugleich einen Anspruch. -/
theorem revisionswerber_und_mitbeteiligter_nie_beide (a : Ausgang) (nachVorlage aoRevision vorverfahren art133 : Bool) :
    ¬ (anspruchNach47bis51 .revisionswerber a nachVorlage aoRevision vorverfahren art133 = .besteht ∧
       anspruchNach47bis51 .mitbeteiligter a nachVorlage aoRevision vorverfahren art133 = .besteht) := by
  cases a <;> cases nachVorlage <;> cases aoRevision <;> cases vorverfahren <;> cases art133 <;> decide

-- Anwendung auf konkrete Werte:
example : ¬ (anspruchNach47bis51 .revisionswerber .aufhebung false false false false = .besteht ∧
    anspruchNach47bis51 .mitbeteiligter .aufhebung false false false false = .besteht) :=
  revisionswerber_und_mitbeteiligter_nie_beide .aufhebung false false false false

/-- **Satz (Abs 4):** `ausgeschlossen` kommt genau dann vor, wenn die Art-133-Eingabe gesetzt ist und die Partei nicht Mitbeteiligter ist (für jeden Ausgang). -/
theorem anspruch_ausgeschlossen_gdw (p : Partei) (a : Ausgang) (nachVorlage aoRevision vorverfahren art133 : Bool) :
    anspruchNach47bis51 p a nachVorlage aoRevision vorverfahren art133 = .ausgeschlossen ↔ (art133 = true ∧ p ≠ .mitbeteiligter) := by
  cases p <;> cases a <;> cases nachVorlage <;> cases aoRevision <;> cases vorverfahren <;> cases art133 <;> decide

-- Anwendung auf konkrete Werte:
example : anspruchNach47bis51 .revisionswerber .aufhebung false false false true = .ausgeschlossen :=
  (anspruch_ausgeschlossen_gdw .revisionswerber .aufhebung false false false true).2 ⟨rfl, by decide⟩

/-- **Beispiel (Nicht-Leerheit der Sätze):** Nach der Vorlage zurückgezogene Revision: Rechtsträger und Mitbeteiligter haben Anspruch, der Revisionswerber nicht; fällt der Fall unter Art 133 Abs 6 Z 2 B-VG, entfällt der des Rechtsträgers. -/
example :
    anspruchNach47bis51 .revisionswerber .zurueckziehung true false false false = .nichtBegruendet ∧
    anspruchNach47bis51 .parteiNachParagraph21 .zurueckziehung true false false false = .besteht ∧
    anspruchNach47bis51 .mitbeteiligter .zurueckziehung true false false false = .besteht ∧
    anspruchNach47bis51 .parteiNachParagraph21 .zurueckziehung true false false true = .ausgeschlossen := by
  decide

/-! ## Kostenarten (§ 48) und Verhältnisse (§ 49 Abs 5) -/

/-- **Satz (§ 48 Abs 1 Z 3, Abs 2 Z 2, Abs 3 Z 3):** Auf der Ebene des § 48 sind Reisekosten für jede Partei und unabhängig von der Vertretung ersatzfähig; § 49 Abs 5 Satz 2 (Reisekosten der Partei neben denen des Berufsvertreters nur bei Ladung, `parteiReisekostenNebenAnwalt`) schränkt das ein und ist hier nicht berücksichtigt. -/
theorem ersatzfaehig_reisekosten_immer (p : Partei) (b : Bool) : ersatzfaehig p .reisekosten b = true := by
  cases p <;> cases b <;> decide

-- Anwendung auf konkrete Werte:
example : ersatzfaehig .revisionswerber .reisekosten false = true := ersatzfaehig_reisekosten_immer _ _

/-- **Satz (§ 48 Abs 2 Z 1 und Z 3, ausgewiesen: folgt durch Entfalten):** Die Partei nach § 21 Abs 1 Z 2 hat Schriftsatz- und Verhandlungsaufwand ohne die Bedingung der Vertretung durch einen Berufsvertreter. -/
theorem ersatzfaehig_paragraph21_ohne_bedingung (k : Kostenart) (b : Bool) (hk : k ≠ .gebuehrenUndBarauslagen) :
    ersatzfaehig .parteiNachParagraph21 k b = true := by
  cases k <;> cases b <;> simp_all [ersatzfaehig]

-- Anwendung auf konkrete Werte:
example : ersatzfaehig .parteiNachParagraph21 .schriftsatzaufwand false = true :=
  ersatzfaehig_paragraph21_ohne_bedingung _ _ (by decide)

/-- **Satz (§ 48 Abs 1 Z 1, Abs 3 Z 1, Abs 2):** Gebühren und Barauslagen sind für jede Partei außer der Partei nach § 21 Abs 1 Z 2 ersatzfähig, unabhängig von der Vertretung. -/
theorem ersatzfaehig_gebuehren_nur_nicht_paragraph21 (p : Partei) (b : Bool) :
    ersatzfaehig p .gebuehrenUndBarauslagen b = true ↔ p ≠ .parteiNachParagraph21 := by
  cases p <;> cases b <;> decide

-- Anwendung auf konkrete Werte:
example : ersatzfaehig .mitbeteiligter .gebuehrenUndBarauslagen false = true :=
  (ersatzfaehig_gebuehren_nur_nicht_paragraph21 _ _).2 (by decide)

/-- **Satz (§ 48 Abs 1 Z 2 und Z 4, Abs 3 Z 2 und Z 4):** Schriftsatz- und Verhandlungsaufwand von Revisionswerber und Mitbeteiligtem sind genau bei Vertretung durch einen Berufsvertreter ersatzfähig. -/
theorem ersatzfaehig_aufwand_gleich_berufsvertreter (p : Partei) (k : Kostenart) (b : Bool) (hp : p ≠ .parteiNachParagraph21)
    (hk : k = .schriftsatzaufwand ∨ k = .verhandlungsaufwand) : ersatzfaehig p k b = b := by
  cases p <;> cases b <;> rcases hk with rfl | rfl <;> simp_all [ersatzfaehig]

-- Anwendung auf konkrete Werte:
example : ersatzfaehig .revisionswerber .schriftsatzaufwand false = false :=
  ersatzfaehig_aufwand_gleich_berufsvertreter _ _ _ (by decide) (Or.inl rfl)

/-- **Satz (§ 49 Abs 5 Satz 3, ausgewiesen: folgt durch Entfalten):** Für die Partei nach § 21 Abs 1 Z 2 hängen die maßgebenden Verhältnisse nicht davon ab, ob ein Berufsvertreter teilgenommen hat. -/
theorem massgebendeVerhaeltnisse_paragraph21_unabhaengig_vom_berufsvertreter (v : Bool) (b b' : Bool) :
    massgebendeVerhaeltnisse .parteiNachParagraph21 b v = massgebendeVerhaeltnisse .parteiNachParagraph21 b' v := by
  simp [massgebendeVerhaeltnisse]

-- Anwendung auf konkrete Werte:
example : massgebendeVerhaeltnisse .parteiNachParagraph21 true false = massgebendeVerhaeltnisse .parteiNachParagraph21 false false :=
  massgebendeVerhaeltnisse_paragraph21_unabhaengig_vom_berufsvertreter false true false

/-- **Satz (§ 49 Abs 5 Satz 1, ausgewiesen: folgt durch Entfalten):** Für Revisionswerber und Mitbeteiligten hängen die maßgebenden Verhältnisse nicht von der Vertretung nach § 23 Abs 3 ab (diese betrifft nur die Fälle des § 48 Abs 2). -/
theorem massgebendeVerhaeltnisse_ohne_paragraph21_unabhaengig_von_23 (p : Partei) (hp : p ≠ .parteiNachParagraph21) (b v v' : Bool) :
    massgebendeVerhaeltnisse p b v = massgebendeVerhaeltnisse p b v' := by
  cases p <;> simp_all [massgebendeVerhaeltnisse]

-- Anwendung auf konkrete Werte:
example : massgebendeVerhaeltnisse .revisionswerber true true = massgebendeVerhaeltnisse .revisionswerber true false :=
  massgebendeVerhaeltnisse_ohne_paragraph21_unabhaengig_von_23 _ (by decide) true true false

/-- **Beispiel:** Beide Seiten der Sätze: Reisekosten ohne Berufsvertreter, Schriftsatzaufwand ohne Berufsvertreter nur für die Partei nach § 21. -/
example :
    ersatzfaehig .revisionswerber .reisekosten false = true ∧ ersatzfaehig .revisionswerber .schriftsatzaufwand false = false ∧
    ersatzfaehig .parteiNachParagraph21 .schriftsatzaufwand false = true ∧ ersatzfaehig .parteiNachParagraph21 .gebuehrenUndBarauslagen true = false := by
  decide

/-! ## Pauschalen und Fahrtkosten (§ 49 Abs 2 bis 4) -/

/-- **Satz (§ 49 Abs 2 Satz 2, ausgewiesen: Umformung der Definition; Lesart ‚Hälfte ohne Rundung‘ wie im Basismodul):** Die Pauschale der Behörde ist genau dann zulässig, wenn sie höchstens die abgerundete Hälfte der Pauschale des Revisionswerbers beträgt. -/
theorem pauschaleBehoerdeZulaessig_gdw_halbe (b r : Nat) : pauschaleBehoerdeZulaessig b r = true ↔ b ≤ r / 2 := by
  unfold pauschaleBehoerdeZulaessig
  simp only [decide_eq_true_eq]
  omega

-- Anwendung auf konkrete Werte:
example : pauschaleBehoerdeZulaessig 500 1000 = true := (pauschaleBehoerdeZulaessig_gdw_halbe 500 1000).2 (by decide)

/-- **Satz:** Ist eine Pauschale der Behörde zulässig, so auch jede kleinere. -/
theorem pauschaleBehoerdeZulaessig_anti (b b' r : Nat) (h : b' ≤ b) (hb : pauschaleBehoerdeZulaessig b r = true) :
    pauschaleBehoerdeZulaessig b' r = true := by
  unfold pauschaleBehoerdeZulaessig at *
  simp only [decide_eq_true_eq] at *
  omega

-- Anwendung auf konkrete Werte:
example : pauschaleBehoerdeZulaessig 400 1000 = true :=
  pauschaleBehoerdeZulaessig_anti 500 400 1000 (by decide) (by decide)

/-- **Beispiel (beide Seiten bei ungeradem Betrag):** Bei 999 Cent sind 499 zulässig, 500 nicht. -/
example : pauschaleBehoerdeZulaessig 499 999 = true ∧ pauschaleBehoerdeZulaessig 500 999 = false := by decide

/-- **Satz (§ 49 Abs 3 Satz 3):** Der Fahrkostenersatz übersteigt nie den Tarif. -/
theorem fahrkostenErsatz_le_tarif (t e : Nat) : fahrkostenErsatz t e ≤ t := by
  unfold fahrkostenErsatz; omega

-- Anwendung auf konkrete Werte:
example : fahrkostenErsatz 1000 300 ≤ 1000 := fahrkostenErsatz_le_tarif 1000 300

/-- **Satz:** Ein höherer Tarif ergibt bei gleicher Ermäßigung nie weniger Ersatz. -/
theorem fahrkostenErsatz_mono_tarif (t t' e : Nat) (h : t ≤ t') : fahrkostenErsatz t e ≤ fahrkostenErsatz t' e := by
  unfold fahrkostenErsatz; omega

-- Anwendung auf konkrete Werte:
example : fahrkostenErsatz 1000 300 ≤ fahrkostenErsatz 2000 300 := fahrkostenErsatz_mono_tarif 1000 2000 300 (by decide)

/-- **Satz:** Eine höhere Ermäßigung ergibt bei gleichem Tarif nie mehr Ersatz. -/
theorem fahrkostenErsatz_anti_ermaessigung (t e e' : Nat) (h : e ≤ e') : fahrkostenErsatz t e' ≤ fahrkostenErsatz t e := by
  unfold fahrkostenErsatz; omega

-- Anwendung auf konkrete Werte:
example : fahrkostenErsatz 1000 500 ≤ fahrkostenErsatz 1000 300 := fahrkostenErsatz_anti_ermaessigung 1000 300 500 (by decide)

/-- **Satz (Grenze beidseitig):** Der Ersatz ist genau dann null, wenn die Ermäßigung den Tarif erreicht; der Fall „ein Cent weniger“ steht in `fahrkostenErsatz_ein_cent`. -/
theorem fahrkostenErsatz_null_gdw (t e : Nat) : fahrkostenErsatz t e = 0 ↔ t ≤ e := by
  unfold fahrkostenErsatz; omega

-- Anwendung auf konkrete Werte:
example : fahrkostenErsatz 1000 1000 = 0 := (fahrkostenErsatz_null_gdw 1000 1000).2 (by decide)

/-- **Satz (Grenze, ein Cent unter dem Tarif):** Liegt die Ermäßigung einen Cent unter dem Tarif, bleibt genau ein Cent Ersatz. -/
theorem fahrkostenErsatz_ein_cent (t e : Nat) (h : e + 1 = t) : fahrkostenErsatz t e = 1 := by
  unfold fahrkostenErsatz; omega

-- Anwendung auf konkrete Werte:
example : fahrkostenErsatz 1000 999 = 1 := fahrkostenErsatz_ein_cent 1000 999 rfl

/-- **Beispiel:** Beide Seiten der Grenze bei 1000 Cent Tarif. -/
example : fahrkostenErsatz 1000 1000 = 0 ∧ fahrkostenErsatz 1000 999 = 1 := by decide

/-- **Satz (§ 49 Abs 4):** `none` genau bei offener Notwendigkeit des Aufenthalts (ausgewiesen: folgt durch Entfalten, die Aussage bleibt hier für jede Pauschale). -/
theorem aufenthaltskostenErsatz_offen_gdw (w : Wertung) (pauschale : Nat) : aufenthaltskostenErsatz w pauschale = none ↔ w = .offen := by
  cases w <;> simp [aufenthaltskostenErsatz]

-- Anwendung auf konkrete Werte:
example : aufenthaltskostenErsatz .offen 5000 = none := (aufenthaltskostenErsatz_offen_gdw .offen 5000).2 rfl

/-- **Satz (Schranke):** Ist ein Ergebnis da (Notwendigkeit entschieden), ist der Ersatz höchstens die Pauschale. -/
theorem aufenthaltskostenErsatz_le_pauschale (w : Wertung) (pauschale x : Nat) (h : aufenthaltskostenErsatz w pauschale = some x) : x ≤ pauschale := by
  cases w <;> simp [aufenthaltskostenErsatz] at h <;> omega

-- Anwendung auf konkrete Werte:
example : 5000 ≤ 5000 := aufenthaltskostenErsatz_le_pauschale .ja 5000 5000 (by decide)

/-! ## Mehrere Mitbeteiligte (§ 49 Abs 6) -/

/-- **Satz (§ 49 Abs 6 Satz 2, ausgewiesen: Divisionsidentität):** Der Anteil und der Rest ergeben zusammen den Betrag, und der Rest ist kleiner als die Zahl der Mitbeteiligten. -/
theorem gleicheTeile_zerlegung (betrag n q r : Nat) (h : gleicheTeile betrag n = some (q, r)) : n * q + r = betrag ∧ r < n := by
  by_cases hn : n = 0
  · simp [gleicheTeile, hn] at h
  · simp [gleicheTeile, hn] at h
    obtain ⟨rfl, rfl⟩ := h
    exact ⟨Nat.div_add_mod betrag n, Nat.mod_lt _ (Nat.pos_of_ne_zero hn)⟩

-- Anwendung auf konkrete Werte:
example : 3 * 333 + 1 = 1000 ∧ 1 < 3 := gleicheTeile_zerlegung 1000 3 333 1 (by decide)

/-- **Satz:** Es gibt genau dann kein Ergebnis, wenn es keinen Mitbeteiligten gibt. -/
theorem gleicheTeile_none_gdw (betrag n : Nat) : gleicheTeile betrag n = none ↔ n = 0 := by
  unfold gleicheTeile
  by_cases hn : n = 0 <;> simp [hn]

-- Anwendung auf konkrete Werte:
example : gleicheTeile 1000 0 = none := (gleicheTeile_none_gdw 1000 0).2 rfl

/-- **Satz (Schärfe des Rests):** Bei `n` Mitbeteiligten kann jeder Rest von 0 bis `n − 1` auftreten; der Text sagt nicht, wer ihn erhält (Wortlautfrage, bleibt offen). -/
theorem gleicheTeile_rest_scharf (n r : Nat) (h : r < n) : gleicheTeile r n = some (0, r) := by
  have hn : n ≠ 0 := by omega
  simp [gleicheTeile, hn, Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]

-- Anwendung auf konkrete Werte:
example : gleicheTeile 2 3 = some (0, 2) := gleicheTeile_rest_scharf 3 2 (by decide)

/-- **Beispiel:** Bei drei Mitbeteiligten und 1000 Cent bleibt ein Cent, bei 1001 zwei, bei 1002 keiner. -/
example : gleicheTeile 1000 3 = some (333, 1) ∧ gleicheTeile 1001 3 = some (333, 2) ∧ gleicheTeile 1002 3 = some (334, 0) := by decide

/-- Hilfssatz (ausgewiesen: folgt durch Entfalten): Mit `getD 0` ist der Anteil die abgerundete Division (für Summe 0 ist er 0; `none` ist dort die Antwort des Modells). -/
theorem innenanteil_getD (z e s : Nat) : (innenanteil z e s).getD 0 = z * e / s := by
  unfold innenanteil
  by_cases hs : s = 0 <;> simp [hs]

-- Anwendung auf konkrete Werte:
example : (innenanteil 1000 1 3).getD 0 = 1000 * 1 / 3 := innenanteil_getD 1000 1 3

/-- **Satz (§ 49 Abs 6 Satz 6):** Der Anteil eines Mitbeteiligten übersteigt die Zahlung nicht, wenn sein Betrag die Summe nicht übersteigt. -/
theorem innenanteil_le_zahlung (z e s x : Nat) (hs : e ≤ s) (h : innenanteil z e s = some x) : x ≤ z := by
  have hx : x = z * e / s := by
    have := innenanteil_getD z e s
    rw [h] at this
    simpa using this
  subst hx
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm s z]
  exact Nat.mul_le_mul_left z hs

-- Anwendung auf konkrete Werte:
example : 333 ≤ 1000 := innenanteil_le_zahlung 1000 1 3 333 (by decide) (by decide)

/-- **Satz:** Ein höherer eigener Betrag ergibt bei gleicher Summe nie einen kleineren Anteil. -/
theorem innenanteil_mono (z e e' s x x' : Nat) (hee : e ≤ e') (h : innenanteil z e s = some x) (h' : innenanteil z e' s = some x') : x ≤ x' := by
  have hx : x = z * e / s := by
    have := innenanteil_getD z e s
    rw [h] at this
    simpa using this
  have hx' : x' = z * e' / s := by
    have := innenanteil_getD z e' s
    rw [h'] at this
    simpa using this
  subst hx hx'
  exact Nat.div_le_div_right (Nat.mul_le_mul_left z hee)

-- Anwendung auf konkrete Werte:
example : 333 ≤ 666 := innenanteil_mono 1000 1 2 3 333 666 (by decide) (by decide) (by decide)

/-- Hilfssatz: Die Summe der abgerundeten Teile mal `s` übersteigt die Summe der Teile nicht. -/
private theorem summe_div_mul_le (s : Nat) (l : List Nat) : (l.map (· / s)).sum * s ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mul]
    have := Nat.div_mul_le_self a s
    omega

/-- Hilfssatz: Die Summe der mit `z` multiplizierten Teile ist `z` mal die Summe. -/
private theorem summe_mal_vwgg (z : Nat) (l : List Nat) : (l.map (fun e => z * e)).sum = z * l.sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons, Nat.mul_add, ih]

/-- Hilfssatz: Teilt man durch null, ist jeder Teil null. -/
private theorem summe_div_null (l : List Nat) : (l.map (· / 0)).sum = 0 := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons]; rw [Nat.div_zero, ih]

/-- **Satz (§ 49 Abs 6 Satz 6, Lesart Abrundung):** Verteilt man die Zahlung auf beliebig viele Mitbeteiligte im Verhältnis ihrer Beträge (Summe `s`), übersteigen die Anteile zusammen die Zahlung nie. -/
theorem innenanteile_summe_le (z : Nat) (es : List Nat) :
    (es.map (fun e => (innenanteil z e es.sum).getD 0)).sum ≤ z := by
  have hf : (es.map (fun e => (innenanteil z e es.sum).getD 0)) = (es.map (fun e => z * e)).map (· / es.sum) := by
    simp [List.map_map, Function.comp_def, innenanteil_getD]
  rw [hf]
  by_cases hs : es.sum = 0
  · rw [hs, summe_div_null]; exact Nat.zero_le z
  · have h1 := summe_div_mul_le es.sum (es.map (fun e => z * e))
    rw [summe_mal_vwgg] at h1
    exact Nat.le_of_mul_le_mul_right h1 (Nat.pos_of_ne_zero hs)

-- Anwendung auf konkrete Werte:
example : ([1, 2].map (fun e => (innenanteil 1000 e [1, 2].sum).getD 0)).sum ≤ 1000 := innenanteile_summe_le 1000 [1, 2]

/-- **Satz (zwei Mitbeteiligte, scharf):** Bei zwei Mitbeteiligten mit Beträgen `a` und `b` (Summe `s > 0`) gehen durch die Abrundung höchstens ein Cent verloren. -/
theorem innenanteile_zwei_verlust_hoechstens_ein_cent (z a b : Nat) (hs : 0 < a + b) :
    z ≤ z * a / (a + b) + z * b / (a + b) + 1 := by
  have h1 := Nat.div_add_mod (z * a) (a + b)
  have h2 := Nat.div_add_mod (z * b) (a + b)
  have h3 := Nat.mod_lt (z * a) hs
  have h4 := Nat.mod_lt (z * b) hs
  have h5 : z * a + z * b = (a + b) * z := by rw [← Nat.mul_add, Nat.mul_comm]
  refine Nat.le_of_not_lt (fun hc => ?_)
  have h6 : (a + b) * (z * a / (a + b) + z * b / (a + b) + 2) ≤ (a + b) * z := Nat.mul_le_mul_left _ (by omega)
  rw [Nat.mul_add, Nat.mul_add] at h6
  omega

-- Anwendung auf konkrete Werte:
example : 1000 ≤ 1000 * 1 / (1 + 2) + 1000 * 2 / (1 + 2) + 1 :=
  innenanteile_zwei_verlust_hoechstens_ein_cent 1000 1 2 (by decide)

/-- **Beispiel (beide Enden, mit `innenanteil`):** Zwei gleiche Beträge, Zahlung 1 Cent: beide Anteile 0, ein Cent geht verloren; Zahlung 2 Cent: je 1, nichts geht verloren. -/
theorem innenanteile_zwei_verlust_beispiele :
    innenanteil 1 1 2 = some 0 ∧ 1 - (0 + 0) = 1 ∧ innenanteil 2 1 2 = some 1 ∧ 2 - (1 + 1) = 0 := by decide

/-- Hilfssatz: Die größte Entfernung als Faltung mit `max` (Anfangswert `x`). -/
private theorem foldl_max_eig (l : List Nat) (x : Nat) :
    (∀ e ∈ l, e ≤ l.foldl max x) ∧ x ≤ l.foldl max x ∧ (l.foldl max x = x ∨ l.foldl max x ∈ l) := by
  induction l generalizing x with
  | nil => simp
  | cons y t ih =>
    obtain ⟨h1, h2, h3⟩ := ih (max x y)
    simp only [List.foldl_cons]
    refine ⟨?_, by omega, ?_⟩
    · intro e he
      rcases List.mem_cons.mp he with rfl | he
      · omega
      · exact h1 e he
    · rcases h3 with h3 | h3
      · rw [h3]
        rcases Nat.le_total y x with h | h
        · exact Or.inl (by omega)
        · exact Or.inr (by rw [show max x y = y by omega]; exact List.mem_cons_self)
      · exact Or.inr (List.mem_cons_of_mem _ h3)

/-- Hilfssatz: Die Faltung des Basismoduls über `Option` ist die Faltung mit `max`. -/
private theorem foldl_option (l : List Nat) (x : Nat) :
    l.foldl (fun (acc : Option Nat) e => some (match acc with | none => e | some a => max a e)) (some x) = some (l.foldl max x) := by
  induction l generalizing x with
  | nil => rfl
  | cons y t ih => simp only [List.foldl_cons]; exact ih (max x y)

/-- Hilfssatz (ausgewiesen: Entfalten): Bei nicht leerer Liste ist das Ergebnis die Faltung mit `max`. -/
private theorem weitesteEntfernung_cons (x : Nat) (t : List Nat) : weitesteEntfernung (x :: t) = some (t.foldl max x) := by
  unfold weitesteEntfernung
  simp only [List.foldl_cons]
  exact foldl_option t x

/-- **Satz (§ 49 Abs 6 Satz 3):** Die gewählte Entfernung kommt unter den Entfernungen der Mitbeteiligten vor, und keine ist größer. -/
theorem weitesteEntfernung_max (l : List Nat) (m : Nat) (h : weitesteEntfernung l = some m) : m ∈ l ∧ ∀ e ∈ l, e ≤ m := by
  cases l with
  | nil => simp [weitesteEntfernung] at h
  | cons x t =>
    have h' : some (t.foldl max x) = some m := by
      rw [← h, weitesteEntfernung_cons]
    have hm : t.foldl max x = m := Option.some.inj h'
    obtain ⟨h1, h2, h3⟩ := foldl_max_eig t x
    rw [hm] at h1 h2 h3
    refine ⟨?_, ?_⟩
    · rcases h3 with h3 | h3
      · rw [← h3]; exact List.mem_cons_self
      · exact List.mem_cons_of_mem _ h3
    · intro e he
      rcases List.mem_cons.mp he with rfl | he
      · exact h2
      · exact h1 e he

-- Anwendung auf konkrete Werte:
example : 9 ∈ [4, 9, 2] ∧ ∀ e ∈ [4, 9, 2], e ≤ 9 := weitesteEntfernung_max [4, 9, 2] 9 (by decide)

/-- **Satz:** Es gibt genau dann eine größte Entfernung, wenn es Mitbeteiligte gibt. -/
theorem weitesteEntfernung_isSome_gdw (l : List Nat) : (weitesteEntfernung l).isSome = true ↔ l ≠ [] := by
  cases l with
  | nil => simp [weitesteEntfernung]
  | cons x t =>
    rw [weitesteEntfernung_cons]
    simp

-- Anwendung auf konkrete Werte:
example : (weitesteEntfernung [4]).isSome = true := (weitesteEntfernung_isSome_gdw [4]).2 (by decide)

/-- **Beispiel:** Die Sätze an einer Liste mit mehreren Stellen für das Maximum (auch gleich große Entfernungen). -/
example : weitesteEntfernung [120, 340, 80, 340] = some 340 ∧ weitesteEntfernung [] = none := by decide

end AustrianLawLean.VwGG.AufwandersatzAllaussagen
