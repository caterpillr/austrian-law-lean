import AustrianLawLean.ASVG.Arbeitsunfall
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gleichgestellte Unfälle: alle Fälle des § 176 ASVG

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 176 (`NOR40264349`).

Zitate:
* **§ 176 Abs 1 Z 2 ASVG** (Auszug): „bei der Rettung eines Menschen aus tatsächlicher oder vermuteter Lebensgefahr oder dem Versuch einer
  solchen Rettung […] in allen diesen Fällen jedoch nur, wenn der Unglücksfall nicht durch den Retter/die Retterin vorsätzlich herbeigeführt
  wurde und wenn nicht nach anderen unfallversicherungs- oder unfallfürsorgerechtlichen Bestimmungen ein Leistungsanspruch besteht;“
* **§ 176 Abs 1 Z 6 ASVG:** „bei einer betrieblichen Tätigkeit, wie sie sonst ein nach § 4 Versicherter ausübt, auch wenn dies nur
  vorübergehend geschieht;“
* **§ 176 Abs 3 ASVG** (Satz 1): „Den im Sinne des Abs. 1 Z 2, 3, 6 bis 8, 10 und 13 tätig werdenden Personen werden die Leistungen der
  Unfallversicherung aus einem bei dieser Tätigkeit eingetretenen Unfall auch gewährt, wenn sie nicht unfallversichert sind.“
* **§ 176 Abs 5 ASVG:** „§ 175 Abs. 2 Z. 1 und Abs. 6 sind entsprechend anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 30. Dezember 2026 (‚ASVG §176‘ und ‚§176 Abs1 Z2‘: Rechtssätze, die unten genannten im Wortlaut gelesen;
‚§176 Abs1 Z6‘: 43 Treffer, die ersten zehn gelesen). VwGH und VfGH nicht abgefragt. Was über den Wortlaut hinausgeht, ist eigene Eingabe.
* **RS0107976:** »Sämtlichen Fallgruppen des § 176 Abs 1 Z 2 ASVG ist gemeinsam, daß es sich stets und ausschließlich um personenbezogene
  Aktivitäten handeln muß.« Die Hilfe muss Menschen gelten, nicht bloß Tieren.
* **RS0084073:** »Alle Fälle des § 176 Abs 1 Z 2 ASVG setzen die Unmittelbarkeit der Gefahrensituation voraus.« Anders **RS0107977**
  (jünger): Die Blutspende und die Unterstützung einer Amtshandlung verlangen kein Dringlichkeitsmoment. Das Modell verlangt die
  Unmittelbarkeit nur in den ersten fünf Fallgruppen.
* **RS0084264:** Eine Tätigkeit, die ihrer Art nach betrieblich ist, steht nicht unter dem Schutz der Z 6, wenn sie, etwa in einem Verein,
  nur auf Grund mitgliedschaftlicher Verpflichtungen ausgeübt wird.
* **RS0084172:** »Erforderlich ist allerdings, dass der Unfallbetroffene in dem fraglichen Betrieb wie ein Arbeitnehmer eingegliedert war.«
* **RS0114484:** Die Z 4 verlangt eine öffentlich-rechtliche Arbeitsverpflichtung; eine bloß privatrechtliche oder ethische genügt nicht.
* **RS0110220:** Die Z 5 erfasst nur berufliche Ausbildung und Fortbildung, pflichtgemäß oder freiwillig.

## Spannungen

**Wortlautfragen ohne Spannungseintrag**
* Z 2 nennt die Unmittelbarkeit der Gefahr nicht; RS0084073 verlangt sie für alle Fälle, RS0107977 nimmt Blutspende und Unterstützung
  eines Sicherheitsorgans aus. Das Modell folgt für die zwei Gruppen dem jüngeren Rechtssatz.
* Z 1 erklärt die Regel für ausgenommene Arbeitsverhältnisse (Personalvertretung) für ‚sinngemäß‘; das Modell gibt dafür offen.

## Befunde

* **Ohne Versicherung bei Rettung und Feuerwehr (`asvg_ohne_versicherung_nur_genannte`):** Nur für die Tätigkeiten der Z 2, 3, 6, 7, 8, 10
  und 13 (und Kurse in der Karenz) gibt es Leistungen auch ohne Unfallversicherung.
* **Rettung nur ohne eigenen Vorsatz und ohne anderen Anspruch (`asvg_rettung_ausschluss`).**
* **Weg zum Einsatz oder Kurs (`asvg_weg_gleichgestellt`):** Der direkte Weg ist entsprechend § 175 Abs 2 Z 1 geschützt, ein privates
  Wegstück nicht; für den Weg mit einem Kind nach Z 10 verweist Abs 5 nicht (offen).

## Annahmen

* Unbestimmte Merkmale (dringend, angemessen, geeignet, vorübergehend, betrieblich) sind Wertungen. Wo ein Fall alle Merkmale des Wortlauts
  erfüllt, ist er gleichgestellt. Fehlt eines, ist er es nach dieser Ziffer nicht; ein Arbeitsunfall nach § 175 oder einer anderen Ziffer
  bleibt möglich.
* Z 7: ‚obliegende Pflicht‘ fasst Ausbildung, Übung und Einsatz zusammen.

## Nicht modelliert

* Ob der Unfall sich ‚bei‘ der Tätigkeit ereignet hat (zeitlicher und ursächlicher Zusammenhang), ist Sache des Einzelfalls.
* Mutationsprüfung: Überlebende vertauschen nur gleichwertige Argumente oder Regeln (‚oder‘ und ‚und‘) oder die beiden Träger-Angaben der
  Berufskrankheit, die bei einer Anlagen-Krankheit nicht zählen.
* Die Zusatzversicherung nach § 22a und ihre Verordnung sind Eingaben (Z 7 lit b).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 176 ASVG, OGH RS0107976, RS0084172, RS0114484, RS0110220 | `asvg_rettung_ausschluss`, `asvg_ohne_versicherung_nur_genannte`, `asvg_weg_gleichgestellt`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Gleichgestellt176

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Z 1: Betriebsversammlung, Betriebsrat, Schulung -/

/-- Rolle nach Z 1. -/
inductive Betriebsrolle where
  /-- Teilnehmer der Betriebs-, Gruppen-, Betriebshaupt- oder Jugendversammlung. -/
  | versammlung
  /-- Mitglied des Betriebsrates oder Jugendvertrauensrates, Behindertenvertrauensperson, Mitglied eines Wahlvorstandes. -/
  | organ
  /-- Mitwirkung an Aufgaben des Betriebsrates. -/
  | mitwirkung (imSelbenBetriebBeschaeftigt imAuftragOderAufErsuchen : Bool)
  /-- Teilnahme an einer Schulungs- und Bildungsveranstaltung. -/
  | schulung (berechtigungAusArbVGOderBEinstG : Bool)
  /-- Personalvertretung in einem vom ArbVG ausgenommenen Arbeitsverhältnis (‚sinngemäß‘). -/
  | personalvertretung
  deriving DecidableEq, Repr

/-- Z 1. -/
def z1 : Betriebsrolle → Wertung
  | .versammlung => ja
  | .organ => ja
  | .mitwirkung b a => ofBool (b && a)
  | .schulung b => ofBool b
  | .personalvertretung => offen

/-! ## Z 2: Rettung, Hilfe, Spende -/

/-- Die sieben Fallgruppen der Z 2. -/
inductive Hilfe where
  | rettungAusLebensgefahr
  | herbeiholenArztSanitaeterHebamme (dringend : Wertung)
  | sucheVermisster
  | unglueckGefahrNot
  | herbeiholenSeelsorger (personInLebensgefahr : Bool)
  | blutOderOrganspende
  | unterstuetzungSicherheitsorgan (angemessen : Wertung)
  deriving DecidableEq, Repr

/-- Eine Hilfeleistung mit den Ausschlüssen der Z 2 und den Merkmalen der Rechtsprechung. -/
structure Einsatz where
  art : Hilfe
  /-- Der Unglücksfall wurde durch die helfende Person vorsätzlich herbeigeführt. -/
  vorsaetzlichHerbeigefuehrt : Bool
  /-- Anspruch nach anderen unfallversicherungs- oder unfallfürsorgerechtlichen Bestimmungen. -/
  anderweitigerAnspruch : Bool
  /-- RS0107976: Die Aktivität gilt Menschen, nicht bloß Tieren oder Sachen. -/
  giltMenschen : Bool
  /-- RS0084073: unmittelbare, noch nicht beendete Gefahr (nur für die ersten fünf Fallgruppen). -/
  unmittelbareGefahr : Wertung
  deriving DecidableEq, Repr

/-- Die Merkmale der Fallgruppe selbst. -/
def fallgruppe (g : Wertung) : Hilfe → Wertung
  | .rettungAusLebensgefahr => g
  | .herbeiholenArztSanitaeterHebamme d => und d g
  | .sucheVermisster => g
  | .unglueckGefahrNot => g
  | .herbeiholenSeelsorger l => und (ofBool l) g
  | .blutOderOrganspende => ja
  | .unterstuetzungSicherheitsorgan a => a

/-- Z 2. -/
def z2 (e : Einsatz) : Wertung :=
  if e.vorsaetzlichHerbeigefuehrt || e.anderweitigerAnspruch || !e.giltMenschen then nein
  else fallgruppe e.unmittelbareGefahr e.art

/-! ## Z 3 und 4: Land- und Forstwirtschaft, Hand- und Zugdienste -/

/-- Z 3: vorübergehende Tätigkeit auf gesetzlicher Verpflichtung, Auftrag oder ausdrücklicher Zustimmung der Behörde zum Zweck der land-
    oder forstwirtschaftlichen Erzeugung, Erzeugnisse, Baulichkeiten oder Einrichtungen. -/
def z3 (voruebergehend : Wertung) (verpflichtungAuftragOderZustimmung : Bool) (zweckLandForst : Wertung) : Wertung :=
  und voruebergehend (und (ofBool verpflichtungAuftragOderZustimmung) zweckLandForst)

/-- Grundlage der Arbeitsleistung nach Z 4. -/
inductive Grundlage4 where
  | gesetzlich
  | statutarisch
  | altesHerkommen
  /-- Bloß privatrechtlich oder ethisch (RS0114484). -/
  | privatrechtlichOderEthisch
  deriving DecidableEq, Repr

/-- Z 4. -/
def z4 : Grundlage4 → Wertung
  | .privatrechtlichOderEthisch => nein
  | _ => ja

/-! ## Z 5: Berufliche Kurse und Prüfungen -/

/-- Art der Bildungsteilnahme nach Z 5. -/
inductive Bildung where
  /-- Beruflicher Kurs: `beruflich` (RS0110220), `foerdertFortkommen` (Wortlaut ‚geeignet‘). -/
  | kurs (beruflich foerdertFortkommen : Wertung)
  /-- Lehrabschlussprüfung oder Ausbilderprüfung. -/
  | lehrabschlussOderAusbilder
  /-- Meister-, Befähigungs- oder Konzessionsprüfung. -/
  | befaehigung (voraussetzungSelbstaendigeTaetigkeit : Bool)
  /-- Prüfung im Bereich der Land- und Forstwirtschaft. -/
  | landForstPruefung (haengtMitErwerbstaetigkeitZusammen : Bool)
  /-- Berufliche Wettbewerbsveranstaltung. -/
  | wettbewerb (vonInteressenvertretungDerDienstnehmerOderDienstgeber : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- Z 5. -/
def z5 : Bildung → Wertung
  | .kurs b g => und b g
  | .lehrabschlussOderAusbilder => ja
  | .befaehigung v => ofBool v
  | .landForstPruefung z => ofBool z
  | .wettbewerb i => ofBool i
  | .sonstige => nein

/-! ## Z 6: Betriebliche Tätigkeit -/

/-- Z 6 mit den Merkmalen der Rechtsprechung: `wieVersicherter` die Tätigkeit, wie sie ein nach § 4 Versicherter ausübt (auch
    vorübergehend); `eingegliedert` RS0084172; `nurAusVereinspflicht` RS0084264. -/
def z6 (wieVersicherter eingegliedert : Wertung) (nurAusVereinspflicht : Bool) : Wertung :=
  if nurAusVereinspflicht then nein else und wieVersicherter eingegliedert

/-! ## Z 7: Freiwillige Feuerwehr, Rotes Kreuz, Bergrettung und andere -/

/-- Wer bei welcher Tätigkeit nach Z 7 lit a geschützt ist. -/
inductive Helferrolle where
  /-- Mitglied einer genannten Organisation bei Ausbildung, Übung oder Einsatz. -/
  | mitglied (genannteOrganisation : Bool) (obliegendePflicht : Wertung)
  /-- Freiwilliger Helfer, Mitglied einer Pflichtfeuerwehr oder ehrenamtlicher Sanitäter. -/
  | helfer (genannteOrganisationOderPflichtfeuerwehr einsatzfall : Bool)
  /-- Organisierter Rettungsdienst. -/
  | rettungsdienst (einsatzfall ersteAerztlicheHilfeImInland ohneGewinnzweck : Bool)
  deriving DecidableEq, Repr

/-- Z 7 lit a. -/
def z7a : Helferrolle → Wertung
  | .mitglied g p => und (ofBool g) p
  | .helfer g e => ofBool (g && e)
  | .rettungsdienst e z n => ofBool (e && z && n)

/-- Z 7 lit b: andere Tätigkeiten der Mitglieder der genannten Organisationen. -/
def z7b (genannteOrganisation : Bool) (imWirkungsbereich : Wertung) (ohneBezuege zusatzversichert antragNach22a : Bool) : Wertung :=
  und (ofBool (genannteOrganisation && ohneBezuege && zusatzversichert && antragNach22a)) imWirkungsbereich

/-! ## Z 8 bis 13 -/

/-- Z 8: Leistungen nach AlVG, AMFG, KBGG, FamZeitbG, AMSG, oder Aufsuchen einer Stelle oder Eignungsprüfung auf Veranlassung des AMS. -/
def z8 (leistungNachGenanntemGesetz aufVeranlassungAMS : Bool) : Wertung :=
  ofBool (leistungNachGenanntemGesetz || aufVeranlassungAMS)

/-- Z 9: Ausübung des Wahlrechtes zu einer gesetzlichen beruflichen Vertretung oder Betriebsvertretung. -/
def z9 (gesetzlicheBerufsvertretung betriebsvertretung : Bool) : Wertung :=
  ofBool (gesetzlicheBerufsvertretung || betriebsvertretung)

/-- Z 10: Schulwegsicherung (§ 97a StVO). -/
def z10 (mitSchulwegsicherungBetraut ausuebungDerPflicht : Bool) : Wertung :=
  ofBool (mitSchulwegsicherungBetraut && ausuebungDerPflicht)

/-- Ebene der Schülervertretung nach Z 11. -/
inductive Schuelervertretung where
  | mitverwaltung
  | schulgemeinschaftsausschuss
  | ueberschulisch
  | andere
  deriving DecidableEq, Repr

/-- Z 11. -/
def z11 : Schuelervertretung → Wertung
  | .andere => nein
  | _ => ja

/-- Z 12: Tätigkeiten in den Organen der Österreichischen Hochschülerschaft. -/
def z12 (inOrganDerOeH taetigkeitImOrgan : Bool) : Wertung := ofBool (inOrganDerOeH && taetigkeitImOrgan)

/-- Z 13: Prüfungen, soweit die Teilnahme nicht unter Z 5 oder 8 fällt. -/
def z13 (genanntePruefung unterZ5OderZ8 : Bool) : Wertung := ofBool (genanntePruefung && !unterZ5OderZ8)

/-! ## Alle Fälle des Abs 1 -/

/-- Eine Tätigkeit nach § 176 Abs 1 mit den Angaben ihrer Ziffer. -/
inductive Fall where
  | betrieb (r : Betriebsrolle)
  | hilfe (e : Einsatz)
  | landForst (voruebergehend : Wertung) (grundlage : Bool) (zweck : Wertung)
  | handZugdienst (g : Grundlage4)
  | bildung (b : Bildung)
  | betrieblich (wieVersicherter eingegliedert : Wertung) (nurVerein : Bool)
  | freiwilligeOrganisation (r : Helferrolle)
  | freiwilligeSonstige (organisation : Bool) (wirkungsbereich : Wertung) (ohneBezuege zusatz antrag : Bool)
  | arbeitsmarkt (leistung veranlassung : Bool)
  | wahl (berufsvertretung betriebsvertretung : Bool)
  | schulwegsicherung (betraut ausuebung : Bool)
  | schuelervertretung (e : Schuelervertretung)
  | hochschuelerschaft (organ taetigkeit : Bool)
  | pruefung (genannt unterZ5OderZ8 : Bool)
  deriving DecidableEq, Repr

/-- Ziffer des Abs 1. -/
def ziffer : Fall → Nat
  | .betrieb _ => 1
  | .hilfe _ => 2
  | .landForst .. => 3
  | .handZugdienst _ => 4
  | .bildung _ => 5
  | .betrieblich .. => 6
  | .freiwilligeOrganisation _ => 7
  | .freiwilligeSonstige .. => 7
  | .arbeitsmarkt .. => 8
  | .wahl .. => 9
  | .schulwegsicherung .. => 10
  | .schuelervertretung _ => 11
  | .hochschuelerschaft .. => 12
  | .pruefung .. => 13

/-- § 176 Abs 1: Ist ein Unfall bei dieser Tätigkeit dem Arbeitsunfall gleichgestellt?
    @key 10008147/p176/abs1/satz1
    @key 10008147/p176/abs1/z1
    @key 10008147/p176/abs1/z2
    @key 10008147/p176/abs1/z3
    @key 10008147/p176/abs1/z4
    @key 10008147/p176/abs1/z5
    @key 10008147/p176/abs1/z6
    @key 10008147/p176/abs1/z7/lita
    @key 10008147/p176/abs1/z7/litb
    @key 10008147/p176/abs1/z8
    @key 10008147/p176/abs1/z9
    @key 10008147/p176/abs1/z10
    @key 10008147/p176/abs1/z11
    @key 10008147/p176/abs1/z12
    @key 10008147/p176/abs1/z13 -/
def gleichstellung : Fall → Wertung
  | .betrieb r => z1 r
  | .hilfe e => z2 e
  | .landForst v g z => z3 v g z
  | .handZugdienst g => z4 g
  | .bildung b => z5 b
  | .betrieblich w e v => z6 w e v
  | .freiwilligeOrganisation r => z7a r
  | .freiwilligeSonstige o w b z a => z7b o w b z a
  | .arbeitsmarkt l v => z8 l v
  | .wahl b c => z9 b c
  | .schulwegsicherung b a => z10 b a
  | .schuelervertretung e => z11 e
  | .hochschuelerschaft o t => z12 o t
  | .pruefung g u => z13 g u

/-- § 176 Abs 2: Eine Krankheit der Anlage 1, durch eine Tätigkeit nach Abs 1 verursacht, ist unter den dort angeführten Voraussetzungen
    der Berufskrankheit gleichgestellt.
    @key 10008147/p176/abs2 -/
def krankheitGleichgestellt (f : Fall) (inAnlage1 voraussetzungen verursachtDurchTaetigkeit : Bool) : Wertung :=
  if Arbeitsunfall.berufskrankheit inAnlage1 voraussetzungen verursachtDurchTaetigkeit false false = .nachAnlage1 then gleichstellung f
  else nein

/-- § 176 Abs 3: Gibt es Leistungen der Unfallversicherung für diesen Unfall? `karenzkurs`: Kursbesuch nach Z 5 in einer Karenz nach MSchG
    oder VKG ohne Anspruch nach § 7 Abs 3 B-KUVG.
    @key 10008147/p176/abs3/satz1
    @key 10008147/p176/abs3/satz2 -/
def leistungen (f : Fall) (unfallversichert karenzkurs : Bool) : Wertung :=
  if unfallversichert || Arbeitsunfall.leistungOhneVersicherung (ziffer f) karenzkurs then gleichstellung f else nein

/-- § 176 Abs 5: Schutz auf dem Weg zur oder von der Tätigkeit, entsprechend § 175 Abs 2 Z 1 und Abs 6. Den Weg mit einem Kind (Z 10)
    nennt Abs 5 nicht: offen. `versichert` der Wegprüfung wird durch die Tätigkeit ersetzt.
    @key 10008147/p176/abs5 -/
def wegGleichgestellt (f : Fall) (w : Arbeitsunfall.Weg) : Wertung :=
  if w.stueck = .kinderbringen then und (gleichstellung f) offen
  else und (gleichstellung f) (ofBool (Arbeitsunfall.wegGeschuetzt { w with versichert := true }))

/-! ## Sätze -/

/-- Vorsatz oder ein anderer Anspruch schließt die Z 2 in jeder Fallgruppe aus. -/
theorem asvg_rettung_ausschluss (e : Einsatz) (h : e.vorsaetzlichHerbeigefuehrt = true ∨ e.anderweitigerAnspruch = true) :
    gleichstellung (.hilfe e) = nein := by
  cases h with
  | inl h => simp [gleichstellung, z2, h]
  | inr h => simp [gleichstellung, z2, h]

/-- Wer nicht unfallversichert ist, bekommt außerhalb der Z 2, 3, 6, 7, 8, 10, 13 und des Karenzkurses nichts. -/
theorem asvg_ohne_versicherung_nur_genannte (f : Fall) (h : ziffer f ∈ [1, 4, 9, 11, 12]) (k : Bool) :
    leistungen f false k = nein := by
  have h5 : ziffer f ≠ 5 := by
    intro e; rw [e] at h; simp at h
  have h' : Arbeitsunfall.leistungOhneVersicherung (ziffer f) k = false := by
    simp [Arbeitsunfall.leistungOhneVersicherung, h5]
    simp at h
    omega
  simp [leistungen, h']

/-- Der Weg: direkter Weg geschützt, privates Wegstück nicht, Kinderweg offen; Tätigkeit, die nicht gleichgestellt ist, gibt keinen Schutz. -/
theorem asvg_weg_gleichgestellt :
    wegGleichgestellt (.freiwilligeOrganisation (.helfer true true)) { stueck := .arbeitsweg } = ja ∧
    wegGleichgestellt (.freiwilligeOrganisation (.helfer true true)) { stueck := .eigenwirtschaftlich } = nein ∧
    wegGleichgestellt (.freiwilligeOrganisation (.helfer true true)) { stueck := .kinderbringen, aufsichtspflicht := true } = offen ∧
    wegGleichgestellt (.freiwilligeOrganisation (.helfer true false)) { stueck := .arbeitsweg } = nein ∧
    wegGleichgestellt (.freiwilligeOrganisation (.helfer true false)) { stueck := .kinderbringen } = nein := by
  decide

/-- Vereinbarkeit mit der älteren Funktion `Arbeitsunfall.gleichgestellt` (Z 1 und 2): Für Rettung in unmittelbarer Gefahr an Menschen
    antworten beide gleich. -/
theorem asvg_gleichstellung_wie_bisher (v a : Bool) :
    gleichstellung (.hilfe ⟨.rettungAusLebensgefahr, v, a, true, ja⟩) = ofBool (Arbeitsunfall.gleichgestellt .rettungOderBlutspende v a) ∧
    gleichstellung (.betrieb .organ) = ofBool (Arbeitsunfall.gleichgestellt .betriebsratsarbeit v a) := by
  cases v <;> cases a <;> decide

/-- Jeder Fall trägt die Ziffer seiner Tätigkeit, und `gleichstellung` rechnet je Ziffer die eigene Regel (die Fälle Z 12 und 13 unterscheiden
    sich von den verwandten Regeln). -/
theorem asvg_ziffern :
    [ziffer (.betrieb .organ), ziffer (.hilfe ⟨.sucheVermisster, false, false, true, ja⟩), ziffer (.landForst ja true ja),
     ziffer (.handZugdienst .gesetzlich), ziffer (.bildung .sonstige), ziffer (.betrieblich ja ja false),
     ziffer (.freiwilligeOrganisation (.helfer true true)), ziffer (.freiwilligeSonstige true ja true true true),
     ziffer (.arbeitsmarkt true false), ziffer (.wahl true false), ziffer (.schulwegsicherung true true),
     ziffer (.schuelervertretung .andere), ziffer (.hochschuelerschaft true true), ziffer (.pruefung true false)]
    = [1, 2, 3, 4, 5, 6, 7, 7, 8, 9, 10, 11, 12, 13] ∧
    gleichstellung (.hochschuelerschaft true true) = ja ∧ gleichstellung (.pruefung true true) = nein ∧
    gleichstellung (.pruefung true false) = ja := by decide

/-! ## Beispiele -/

/-- Z 1: jede Rolle. -/
example : z1 .versammlung = ja ∧ z1 .organ = ja ∧ z1 (.mitwirkung true true) = ja ∧ z1 (.mitwirkung false true) = nein ∧
    z1 (.mitwirkung true false) = nein ∧ z1 (.schulung true) = ja ∧ z1 (.schulung false) = nein ∧ z1 .personalvertretung = offen := by decide

/-- Z 2: jede Fallgruppe, die Ausschlüsse und die Merkmale der Rechtsprechung (Gefahr offen oder beendet). -/
example :
    z2 ⟨.rettungAusLebensgefahr, false, false, true, ja⟩ = ja ∧ z2 ⟨.rettungAusLebensgefahr, false, false, true, offen⟩ = offen ∧
    z2 ⟨.rettungAusLebensgefahr, false, false, true, nein⟩ = nein ∧ z2 ⟨.rettungAusLebensgefahr, false, false, false, ja⟩ = nein ∧
    z2 ⟨.herbeiholenArztSanitaeterHebamme ja, false, false, true, ja⟩ = ja ∧
    z2 ⟨.herbeiholenArztSanitaeterHebamme nein, false, false, true, ja⟩ = nein ∧
    z2 ⟨.sucheVermisster, false, false, true, ja⟩ = ja ∧ z2 ⟨.unglueckGefahrNot, false, false, true, ja⟩ = ja ∧
    z2 ⟨.herbeiholenSeelsorger true, false, false, true, ja⟩ = ja ∧ z2 ⟨.herbeiholenSeelsorger false, false, false, true, ja⟩ = nein ∧
    z2 ⟨.blutOderOrganspende, false, false, true, nein⟩ = ja ∧ z2 ⟨.unterstuetzungSicherheitsorgan ja, false, false, true, nein⟩ = ja ∧
    z2 ⟨.unterstuetzungSicherheitsorgan offen, false, false, true, ja⟩ = offen ∧
    z2 ⟨.blutOderOrganspende, true, false, true, ja⟩ = nein ∧ z2 ⟨.blutOderOrganspende, false, true, true, ja⟩ = nein := by decide

/-- Z 3 bis 6. -/
example : z3 ja true ja = ja ∧ z3 ja false ja = nein ∧ z3 nein true ja = nein ∧ z3 ja true offen = offen ∧
    z4 .gesetzlich = ja ∧ z4 .statutarisch = ja ∧ z4 .altesHerkommen = ja ∧ z4 .privatrechtlichOderEthisch = nein ∧
    z5 (.kurs ja ja) = ja ∧ z5 (.kurs ja offen) = offen ∧ z5 (.kurs nein ja) = nein ∧ z5 .lehrabschlussOderAusbilder = ja ∧
    z5 (.befaehigung true) = ja ∧ z5 (.befaehigung false) = nein ∧ z5 (.landForstPruefung true) = ja ∧
    z5 (.landForstPruefung false) = nein ∧ z5 (.wettbewerb true) = ja ∧ z5 (.wettbewerb false) = nein ∧ z5 .sonstige = nein ∧
    z6 ja ja false = ja ∧ z6 ja nein false = nein ∧ z6 offen ja false = offen ∧ z6 ja ja true = nein := by decide

/-- Z 7. -/
example : z7a (.mitglied true ja) = ja ∧ z7a (.mitglied false ja) = nein ∧ z7a (.mitglied true offen) = offen ∧
    z7a (.helfer true true) = ja ∧ z7a (.helfer true false) = nein ∧ z7a (.helfer false true) = nein ∧
    z7a (.rettungsdienst true true true) = ja ∧ z7a (.rettungsdienst false true true) = nein ∧
    z7a (.rettungsdienst true false true) = nein ∧ z7a (.rettungsdienst true true false) = nein ∧
    z7b true ja true true true = ja ∧ z7b false ja true true true = nein ∧ z7b true ja false true true = nein ∧
    z7b true ja true false true = nein ∧ z7b true ja true true false = nein ∧ z7b true offen true true true = offen := by decide

/-- Z 8 bis 13. -/
example : z8 true false = ja ∧ z8 false true = ja ∧ z8 false false = nein ∧ z9 true false = ja ∧ z9 false true = ja ∧
    z9 false false = nein ∧ z10 true true = ja ∧ z10 false true = nein ∧ z10 true false = nein ∧ z11 .mitverwaltung = ja ∧
    z11 .schulgemeinschaftsausschuss = ja ∧ z11 .ueberschulisch = ja ∧ z11 .andere = nein ∧ z12 true true = ja ∧
    z12 false true = nein ∧ z12 true false = nein ∧ z13 true false = ja ∧ z13 true true = nein ∧ z13 false false = nein := by decide

/-- Ziffer, Leistung ohne Versicherung (Karenzkurs nur bei Z 5) und Krankheit nach Abs 2. -/
example :
    leistungen (.bildung (.kurs ja ja)) false true = ja ∧ leistungen (.bildung (.kurs ja ja)) false false = nein ∧
    leistungen (.bildung (.kurs ja ja)) true false = ja ∧ leistungen (.arbeitsmarkt true false) false false = ja ∧
    leistungen (.schulwegsicherung true true) false false = ja ∧ leistungen (.pruefung true false) false false = ja ∧
    leistungen (.wahl true false) false false = nein ∧ leistungen (.wahl true false) true false = ja ∧
    krankheitGleichgestellt (.freiwilligeOrganisation (.helfer true true)) true true true = ja ∧
    krankheitGleichgestellt (.freiwilligeOrganisation (.helfer true true)) false true true = nein ∧
    krankheitGleichgestellt (.freiwilligeOrganisation (.helfer true true)) true false true = nein ∧
    krankheitGleichgestellt (.freiwilligeOrganisation (.helfer true true)) true true false = nein := by decide

end AustrianLawLean.ASVG.Gleichgestellt176
