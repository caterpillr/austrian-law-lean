import AustrianLawLean.EAVG.Uebergang
import AustrianLawLean.EAVG.Anwendung

/-!
# Energieausweis: Angaben in der Verkaufs- und Vermietungsanzeige (§ 3 EAVG 2012, § 10 Abs 3, § 10a Abs 2 EAVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Energieausweis-Vorlage-Gesetz 2012 (EAVG 2012):
§ 3 (`NOR40278044`, in Kraft ab 1. Juli 2026; abgelöste Stammfassung `NOR40138532`), § 10 (`NOR40138539`), § 10a
(`NOR40278049`), § 9 (`NOR40278046`, nur für den Hinweis auf „die beiden Werte“). Eine kundgemachte spätere Fassung gibt es nicht; beide Fassungen des § 3 sind modelliert.

Zitate:
* **§ 3 EAVG (Fassung 2026):** „Wird ein Gebäude oder ein Nutzungsobjekt in einem Druckwerk oder einem elektronischen Medium
  zum Kauf oder zur In-Bestand-Nahme angeboten, so sind in der Anzeige der Heizwärmebedarf und der Endenergiebedarf des
  Gebäudes oder des Nutzungsobjekts einschließlich der Gesamtenergieeffizienzklasse anzugeben. Diese Pflicht gilt sowohl für
  den Verkäufer oder Bestandgeber als auch für den von diesem beauftragten Immobilienmakler.“
* **§ 3 EAVG (Stammfassung, abgelöst):** „Wird ein Gebäude oder ein Nutzungsobjekt in einem Druckwerk oder einem
  elektronischen Medium zum Kauf oder zur In-Bestand-Nahme angeboten, so sind in der Anzeige der Heizwärmebedarf und der
  Gesamtenergieeffizienz-Faktor des Gebäudes oder des Nutzungsobjekts anzugeben.“
* **§ 10 Abs 3 EAVG:** „Beabsichtigt der Verkäufer oder Bestandgeber, seine Pflicht nach § 4 mit einem höchstens zehn Jahre
  alten und im Einklang mit der Richtlinie 2002/91/EG über die Gesamtenergieeffizienz von Gebäuden, ABl. Nr. L 1 vom 4.
  Jänner 2003, S. 65, erstellten Energieausweis zu erfüllen, so reicht die Angabe des Heizwärmebedarfs in der Anzeige gemäß
  § 3 aus.“
* **§ 10a Abs 2 Satz 2 bis 4 EAVG:** „Energieausweise, die im Einklang mit der Richtlinie 2010/31/EU über die
  Gesamtenergieeffizienz von Gebäuden, ABl. Nr. L 153 vom 18.06.2010 S. 13, erstellt wurden, behalten für eine Dauer von
  zehn Jahren ab ihrer Erstellung ihre Gültigkeit auch für die nach diesem Gesetz in der Fassung des Bundesgesetzes BGBl. I
  Nr. 38/2026 zu erfüllenden Pflichten. In Anzeigen nach § 3 kann diesfalls wie bisher der Heizwärmebedarf und der
  Gesamtenergieeffizienz-Faktor angegeben werden. Gleiches gilt, soweit für die Ausstellung von Energieausweisen mit den
  nach § 3 erforderlichen Angaben keine Rechtsgrundlage besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAVG 2012 §3"` (Justiz und Verwaltungsgerichtshof): 0 Treffer. Keine Entscheidung zum Inhalt der
Anzeigepflicht.

## Befunde

* **Seit 1. Juli 2026 genügen Heizwärmebedarf und Gesamtenergieeffizienz-Faktor allein nur noch in zwei Fällen
  (`neue_fassung_verlangt_drei_angaben`, `ausweis_2010_altes_genuegt`):** Bei einem nach der Richtlinie 2010/31/EU erstellten
  Ausweis (höchstens zehn Jahre alt) „kann diesfalls wie bisher“ angegeben werden, ebenso „soweit für die Ausstellung von
  Energieausweisen mit den nach § 3 erforderlichen Angaben keine Rechtsgrundlage besteht“ (`keine_rechtsgrundlage_ersetzt`);
  sonst sind Heizwärmebedarf, Endenergiebedarf und die Gesamtenergieeffizienzklasse anzugeben. Fehlt die Klasse, genügt die
  Anzeige nicht (`neue_fassung_verlangt_drei_angaben`).
* **Mehr Angaben schaden nie (`genuegt_mono`):** Wer zusätzlich zu einem genügenden Satz weitere Angaben macht, erfüllt die
  Pflicht weiter.
* **Eine Verlängerung wird nicht „zur In-Bestand-Nahme angeboten“:** Anders als § 2 Z 5 (Fassung 2026) nennt § 3 nur Kauf und
  In-Bestand-Nahme; das Modell gibt dafür den eigenen Grund `Anzeigepflicht.keinAngebotZumKaufOderZurBestandnahme` zurück,
  nicht „erlaubt“.
* **Die Ausnahmen des § 5 gelten auch für die Anzeige (`ausnahme_keine_pflicht`):** Ein frostfrei gehaltener Schuppen braucht
  keine Angaben in der Anzeige.
* **Die Strafbestimmung spricht noch von „den beiden Werten“:** § 9 Abs 1 Satz 2 spricht (auch in der Fassung 2026) von der
  „Bekanntgabe der beiden Werte“, obwohl § 3 nun Heizwärmebedarf, Endenergiebedarf und die Klasse nennt; siehe `EAVG.Strafe`.

**Annahmen:** Die Herkunft (`Herkunft`) des Ausweises zählt nur, solange der Ausweis am Tag der Veröffentlichung noch höchstens zehn Jahre alt ist
(§ 10 Abs 3: „höchstens zehn Jahre alten“; § 10a Abs 2 Satz 2: „behalten … ihre Gültigkeit“, Satz 3: „diesfalls“); das prüft `anzeigePruefung` nicht,
der Aufrufer übergibt für einen älteren Ausweis `.rl2024`. Ein Ausweis nach der Richtlinie 2002/91/EG kann seit Ende 2022 nicht mehr höchstens
zehn Jahre alt sein (erstellt bis November 2012, § 10 Abs 2); der Zweig `.rl2002` hat für Anzeigen seit 2026 keinen Anwendungsfall und steht nur
wegen des Wortlauts des § 10 Abs 3. Ob eine Werbung ein „Druckwerk“ oder „elektronisches Medium“ ist (Plakat, Aushang, Schaufenster, Messenger),
beantwortet der Aufrufer über `Medium`; das Modell trifft dazu keine Aussage. Die Angaben gelten als gemacht, wenn die Anzeige
sie enthält; ihre Richtigkeit steht nicht in § 3 und ist nicht modelliert. Die Anzeige wird nach der Fassung beurteilt, die am Tag
ihrer Veröffentlichung gilt (`Uebergang.fassungAnzeige`). § 10 Abs 3 (Angabe des Heizwärmebedarfs genügt bei einem Ausweis nach
der Richtlinie 2002/91/EG) ist wörtlich übernommen und nicht eigens an die Fassung 2026 angepasst, ob er dort weiter gilt, folgt aus
der unveränderten Stelle (Annahme, keine Entscheidung).

## Nicht modelliert

* Die Kennwerte selbst (Einheiten, Berechnung, Klassengrenzen der Gesamtenergieeffizienzklassen): Sie stehen nicht im
  Energieausweis-Vorlage-Gesetz, sondern in den Vorschriften zur Ausstellung des Energieausweises (Landesrecht, OIB-Richtlinie 6,
  Richtlinie (EU) 2024/1275). Das Modell prüft nur, ob die Angabe in der Anzeige steht.
* Die Anzeigepflicht des beauftragten Immobilienmaklers neben dem Verkäufer (§ 3 Satz 2) als Rechenregel: Sie ist eine
  Strafbarkeitsfrage (`EAVG.Strafe`); die Zuständigkeit der Vollziehung regelt § 11 (`EAVG.Uebergang`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAVG.Anzeige

open Grundlagen
open Uebergang
open Anwendung

/-- Die Angaben, um die es in § 3 EAVG geht. -/
inductive Angabe where
  /-- Der Heizwärmebedarf des Gebäudes oder Nutzungsobjekts. -/
  | heizwaermebedarf
  /-- Der Endenergiebedarf (Fassung 2026). -/
  | endenergiebedarf
  /-- Die Gesamtenergieeffizienzklasse (Fassung 2026). -/
  | gesamtenergieeffizienzklasse
  /-- Der Gesamtenergieeffizienz-Faktor (Stammfassung; nach § 10a Abs 2 „wie bisher“ weiter zulässig). -/
  | gesamtenergieeffizienzFaktor
  deriving DecidableEq, Repr

/-- Welche Angaben eine Anzeige enthält. Alle Felder sind Angaben des Aufrufers. -/
structure Angaben where
  /-- Heizwärmebedarf angegeben. -/
  heizwaermebedarf : Bool := false
  /-- Endenergiebedarf angegeben. -/
  endenergiebedarf : Bool := false
  /-- Gesamtenergieeffizienzklasse angegeben. -/
  gesamtenergieeffizienzklasse : Bool := false
  /-- Gesamtenergieeffizienz-Faktor angegeben. -/
  gesamtenergieeffizienzFaktor : Bool := false
  deriving DecidableEq, Repr

/-- Ob die Anzeige die Angabe enthält. -/
def enthalten (a : Angaben) : Angabe → Bool
  | .heizwaermebedarf => a.heizwaermebedarf
  | .endenergiebedarf => a.endenergiebedarf
  | .gesamtenergieeffizienzklasse => a.gesamtenergieeffizienzklasse
  | .gesamtenergieeffizienzFaktor => a.gesamtenergieeffizienzFaktor

/-- Die Angabemengen, mit denen die Anzeige § 3 EAVG in der jeweiligen Fassung erfüllt (jede Menge genügt allein).
    Stammfassung: Heizwärmebedarf und Gesamtenergieeffizienz-Faktor. Fassung 2026: Heizwärmebedarf, Endenergiebedarf und
    Gesamtenergieeffizienzklasse; bei einem Ausweis nach der Richtlinie 2010/31/EU oder wenn keine Rechtsgrundlage für die
    neuen Angaben besteht, auch „wie bisher“ Heizwärmebedarf und Gesamtenergieeffizienz-Faktor (§ 10a Abs 2). Bei einem
    Ausweis nach der Richtlinie 2002/91/EG reicht der Heizwärmebedarf (§ 10 Abs 3). -/
def zulaessigeMengen (f : Fassung) (h : Herkunft) (keineRechtsgrundlage : Bool) : List (List Angabe) :=
  if h = .rl2002 then [[.heizwaermebedarf]]
  else match f with
    | .alt2012 => [[.heizwaermebedarf, .gesamtenergieeffizienzFaktor]]
    | .neu2026 =>
      if h = .rl2010 || keineRechtsgrundlage then
        [[.heizwaermebedarf, .gesamtenergieeffizienzFaktor],
         [.heizwaermebedarf, .endenergiebedarf, .gesamtenergieeffizienzklasse]]
      else [[.heizwaermebedarf, .endenergiebedarf, .gesamtenergieeffizienzklasse]]

/-- Genügen die Angaben § 3 EAVG (und § 10 Abs 3, § 10a Abs 2)? -/
def genuegt (f : Fassung) (h : Herkunft) (keineRechtsgrundlage : Bool) (a : Angaben) : Bool :=
  (zulaessigeMengen f h keineRechtsgrundlage).any (fun m => m.all (enthalten a))

/-- Die Angaben, die zur ersten zulässigen Menge fehlen (leer, wenn die Anzeige genügt). -/
def fehlend (f : Fassung) (h : Herkunft) (keineRechtsgrundlage : Bool) (a : Angaben) : List Angabe :=
  if genuegt f h keineRechtsgrundlage a then []
  else match zulaessigeMengen f h keineRechtsgrundlage with
    | m :: _ => m.filter (fun x => !enthalten a x)
    | [] => []

/-- Das Medium der Anzeige (§ 3: „in einem Druckwerk oder einem elektronischen Medium“). -/
inductive Medium where
  /-- Ein Druckwerk (Zeitung, Prospekt). -/
  | druckwerk
  /-- Ein elektronisches Medium (Plattform, Website). -/
  | elektronisch
  /-- Weder Druckwerk noch elektronisches Medium nach Einschätzung des Aufrufers. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ob die Anzeigepflicht des § 3 EAVG das Angebot trifft, mit dem Grund, wenn nicht. -/
inductive Anzeigepflicht where
  /-- Die Pflicht zur Angabe in der Anzeige trifft das Angebot. -/
  | pflicht
  /-- Eine Ausnahme des § 5 trifft zu. -/
  | ausgenommen (a : Ausnahme)
  /-- Das Geschäft wird nicht „zum Kauf oder zur In-Bestand-Nahme angeboten“ (Verlängerung, sonstiges Geschäft). -/
  | keinAngebotZumKaufOderZurBestandnahme
  /-- Das Medium ist nach dem Wortlaut kein Druckwerk und kein elektronisches Medium. -/
  | keinDruckwerkOderElektronischesMedium
  deriving DecidableEq, Repr

/-- Trifft die Anzeigepflicht das Angebot (§ 3 und § 5 EAVG)? Die Gründe werden in dieser Reihenfolge geprüft:
    Art des Geschäfts, Ausnahme des § 5, Medium. -/
def anzeigepflicht (a : Geschaeftsart) (g : Gebaeude) (m : Medium) : Anzeigepflicht :=
  if a = .bestandVerlaengerung || a = .sonstiges then .keinAngebotZumKaufOderZurBestandnahme
  else match ausnahmen a g with
    | x :: _ => .ausgenommen x
    | [] => if m = .anderes then .keinDruckwerkOderElektronischesMedium else .pflicht

/-- Ergebnis der Prüfung einer Anzeige nach § 3 EAVG. -/
inductive Anzeigeergebnis where
  /-- Es besteht keine Pflicht (Grund siehe `Anzeigepflicht`). -/
  | keinePflicht (grund : Anzeigepflicht)
  /-- Die Pflicht besteht und die Angaben genügen. -/
  | erfuellt
  /-- Die Pflicht besteht und diese Angaben fehlen. -/
  | verletzt (fehlend : List Angabe)
  deriving DecidableEq, Repr

/-- Prüfung der Anzeige nach § 3 EAVG in der Fassung, die am Tag der Veröffentlichung gilt (`Uebergang.fassungAnzeige`),
    mit der Herkunft des Ausweises, den der Verkäufer oder Bestandgeber vorlegen will (§ 10 Abs 3, § 10a Abs 2). -/
def anzeigePruefung (veroeffentlicht : Datum) (a : Geschaeftsart) (g : Gebaeude) (m : Medium) (h : Herkunft)
    (keineRechtsgrundlage : Bool) (angaben : Angaben) : Anzeigeergebnis :=
  match anzeigepflicht a g m with
  | .pflicht =>
    let f := fassungAnzeige veroeffentlicht
    if genuegt f h keineRechtsgrundlage angaben then .erfuellt
    else .verletzt (fehlend f h keineRechtsgrundlage angaben)
  | grund => .keinePflicht grund

/-- Befund: Seit 1. Juli 2026 genügen Heizwärmebedarf und Endenergiebedarf allein nicht; erst mit der
    Gesamtenergieeffizienzklasse genügt die Anzeige zu einem nach der Richtlinie (EU) 2024/1275 erstellten Ausweis. Der
    Gesamtenergieeffizienz-Faktor allein genügt dann nicht mehr. -/
theorem neue_fassung_verlangt_drei_angaben :
    genuegt .neu2026 .rl2024 false { heizwaermebedarf := true, endenergiebedarf := true } = false ∧
    genuegt .neu2026 .rl2024 false
      { heizwaermebedarf := true, endenergiebedarf := true, gesamtenergieeffizienzklasse := true } = true ∧
    genuegt .neu2026 .rl2024 false { heizwaermebedarf := true, gesamtenergieeffizienzFaktor := true } = false ∧
    fehlend .neu2026 .rl2024 false { heizwaermebedarf := true, endenergiebedarf := true }
      = [.gesamtenergieeffizienzklasse] := by
  decide

/-- Befund: Die Stammfassung verlangt Heizwärmebedarf und Gesamtenergieeffizienz-Faktor; der Faktor allein oder der
    Heizwärmebedarf allein genügt nicht. -/
theorem alte_fassung_zwei_angaben :
    genuegt .alt2012 .rl2010 false { heizwaermebedarf := true, gesamtenergieeffizienzFaktor := true } = true ∧
    genuegt .alt2012 .rl2010 false { heizwaermebedarf := true } = false ∧
    genuegt .alt2012 .rl2010 false { gesamtenergieeffizienzFaktor := true } = false := by
  decide

/-- Befund: Bei einem Ausweis nach der Richtlinie 2010/31/EU genügt auch nach dem 1. Juli 2026 „wie bisher“ Heizwärmebedarf
    plus Gesamtenergieeffizienz-Faktor (§ 10a Abs 2 Satz 3); bei einem Ausweis nach der Richtlinie 2024/1275 nicht. -/
theorem ausweis_2010_altes_genuegt :
    genuegt .neu2026 .rl2010 false { heizwaermebedarf := true, gesamtenergieeffizienzFaktor := true } = true ∧
    genuegt .neu2026 .rl2024 false { heizwaermebedarf := true, gesamtenergieeffizienzFaktor := true } = false := by
  decide

/-- Befund: Besteht für die Ausstellung mit den neuen Angaben keine Rechtsgrundlage, genügen die alten Angaben
    auch bei einem neuen Ausweis (§ 10a Abs 2 Satz 4: „Gleiches gilt“). -/
theorem keine_rechtsgrundlage_ersetzt :
    genuegt .neu2026 .rl2024 true { heizwaermebedarf := true, gesamtenergieeffizienzFaktor := true } = true := by
  decide

/-- Befund: Bei einem Ausweis nach der Richtlinie 2002/91/EG reicht der Heizwärmebedarf (§ 10 Abs 3). -/
theorem ausweis_2002_hwb_genuegt (f : Fassung) (k : Bool) :
    genuegt f .rl2002 k { heizwaermebedarf := true } = true := by
  cases f <;> simp [genuegt, zulaessigeMengen, enthalten]

/-- Befund: Wer mehr angibt, erfüllt die Pflicht weiter (Monotonie): Enthält eine zweite Anzeige alle Angaben der ersten,
    genügt sie, wenn die erste genügt. -/
theorem genuegt_mono (f : Fassung) (h : Herkunft) (k : Bool) (a a' : Angaben)
    (hle : ∀ x, enthalten a x = true → enthalten a' x = true) (hg : genuegt f h k a = true) :
    genuegt f h k a' = true := by
  unfold genuegt at hg ⊢
  rw [List.any_eq_true] at hg ⊢
  obtain ⟨m, hm, hall⟩ := hg
  refine ⟨m, hm, ?_⟩
  rw [List.all_eq_true] at hall ⊢
  intro x hx
  exact hle x (hall x hx)

/-- Befund: Trifft eine Ausnahme des § 5 zu, so besteht keine Anzeigepflicht (ein frostfrei gehaltenes Gebäude braucht
    keine Angaben), gleich was die Anzeige enthält und in welchem Medium sie steht. -/
theorem ausnahme_keine_pflicht (veroeffentlicht : Datum) (a : Geschaeftsart) (g : Gebaeude) (m : Medium) (h : Herkunft)
    (k : Bool) (angaben : Angaben) (hA : a ≠ .bestandVerlaengerung) (hS : a ≠ .sonstiges)
    (hx : g.nurFrostfrei = true) :
    anzeigePruefung veroeffentlicht a g m h k angaben = .keinePflicht (.ausgenommen .frostfrei) := by
  have hk : (ausnahmen a g).head? = some Ausnahme.frostfrei := by
    unfold ausnahmen
    simp [hx]
  cases hl : ausnahmen a g with
  | nil => simp [hl] at hk
  | cons x xs =>
    simp [hl] at hk
    subst hk
    simp [anzeigePruefung, anzeigepflicht, hA, hS, hl]

/-- Befund: `verletzt` gibt es nur, wenn die Anzeigepflicht besteht. -/
theorem verletzt_nur_bei_pflicht (veroeffentlicht : Datum) (a : Geschaeftsart) (g : Gebaeude) (m : Medium)
    (h : Herkunft) (k : Bool) (angaben : Angaben) (fe : List Angabe)
    (hv : anzeigePruefung veroeffentlicht a g m h k angaben = .verletzt fe) : anzeigepflicht a g m = .pflicht := by
  unfold anzeigePruefung at hv
  split at hv
  · assumption
  · simp at hv

/-- Nicht-Leerheit: Alle Ausgänge werden erreicht (Anzeige vom 15. September 2026 für ein gewöhnliches Haus):
    `erfuellt`, `verletzt` mit fehlender Klasse, `keinePflicht` aus jedem der drei Gründe; ebenso eine Anzeige vom
    1. Juni 2026 nach der Stammfassung (nur Heizwärmebedarf: `verletzt` mit dem fehlenden Faktor). -/
theorem anzeige_beispiele :
    anzeigePruefung ⟨2026, 9, 15⟩ .verkauf {} .elektronisch .rl2024 false
      { heizwaermebedarf := true, endenergiebedarf := true, gesamtenergieeffizienzklasse := true } = .erfuellt ∧
    anzeigePruefung ⟨2026, 9, 15⟩ .verkauf {} .elektronisch .rl2024 false
      { heizwaermebedarf := true, endenergiebedarf := true } = .verletzt [.gesamtenergieeffizienzklasse] ∧
    anzeigePruefung ⟨2026, 9, 15⟩ .bestandgabe {} .druckwerk .rl2024 false {}
      = .verletzt [.heizwaermebedarf, .endenergiebedarf, .gesamtenergieeffizienzklasse] ∧
    anzeigePruefung ⟨2026, 9, 15⟩ .verkauf { nurFrostfrei := true } .druckwerk .rl2024 false {}
      = .keinePflicht (.ausgenommen .frostfrei) ∧
    anzeigePruefung ⟨2026, 9, 15⟩ .bestandVerlaengerung {} .elektronisch .rl2024 false {}
      = .keinePflicht .keinAngebotZumKaufOderZurBestandnahme ∧
    anzeigePruefung ⟨2026, 9, 15⟩ .verkauf {} .anderes .rl2024 false {}
      = .keinePflicht .keinDruckwerkOderElektronischesMedium ∧
    anzeigePruefung ⟨2026, 6, 1⟩ .verkauf {} .elektronisch .rl2010 false { heizwaermebedarf := true }
      = .verletzt [.gesamtenergieeffizienzFaktor] ∧
    anzeigePruefung ⟨2026, 6, 1⟩ .verkauf {} .elektronisch .rl2010 false
      { heizwaermebedarf := true, gesamtenergieeffizienzFaktor := true } = .erfuellt := by
  decide

end AustrianLawLean.EAVG.Anzeige
