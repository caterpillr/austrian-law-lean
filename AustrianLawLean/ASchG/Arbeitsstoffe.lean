import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Welche Stoffe bei der Arbeit als gefährlich gelten (§ 40 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 40 (`NOR40170191`, bis 31. Mai 2027).

Ab 1. Juni 2027 gilt die Fassung `NOR40170211`. Beide sind verglichen: Es fallen nur die Abs 2a, 3a und 4a weg.

* **Vier Gruppen:** explosionsgefährlich, brandgefährlich, gesundheitsgefährdend und biologisch.
* **Einstufung:** Maßgeblich sind die Gefahrenklassen der CLP-Verordnung der EU, auch wenn der Stoff selbst nicht danach eingestuft ist.
* **Alte Einstufung:** Bis 31. Mai 2027 genügt es auch, wenn der Stoff nach dem alten Chemikalienrecht gefährlich ist.
* **Biologische Stoffe:** Bakterien, Viren und Ähnliches in vier Risikogruppen. Nur Gruppe 1 kann harmlos sein, und nur wenn die Gefahrenermittlung ergibt, dass kein Risiko für die Gesundheit erkennbar ist. Ein Schimmel, der Allergien auslöst, bleibt gefährlich, auch wenn er zur Gruppe 1 gehört.
* **Menge egal:** Ein gefährlicher Stoff bleibt gefährlich, auch wenn nur wenig davon verwendet wird.
* **Seit wann:** § 40 gilt in dieser Fassung seit 1. Juni 2015. Für frühere Tage sagt das Modell `nichtGeprueft`.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §40`.

* **VwGH 96/04/0160, 28. 10. 1997** (`ECLI:AT:VWGH:1997:1996040160.X01`): Ein gesundheitsgefährdender Arbeitsstoff bleibt das »auch wenn er in nur geringer Menge verwendet wird«.

## Zweifel

* **Ab Juni 2027:** Ein Stoff, der nur nach dem alten Chemikalienrecht gefährlich ist, fällt nach dem Wortlaut heraus. Meist passt er auch in eine Gefahrenklasse der CLP-Verordnung. Das ist zu prüfen, bevor man ihn für harmlos hält.
* **Alte Verordnungen:** Sie sprechen noch von „giftig“ oder „leicht entzündlich“. § 40 Abs 8 übersetzt das in die neuen Klassen. Zu „sehr giftig“ sagt Abs 8 nichts.

## Nicht modelliert

* @nicht-modelliert 10008910/p40/abs1/satz2: Kriterien der CLP-Verordnung, auch ohne Einstufung.
* @nicht-modelliert 10008910/p40/abs5/satz1: Begriff des biologischen Arbeitsstoffs.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 40 ASchG: gefährliche Arbeitsstoffe nach Gefahrenklassen, Risikogruppen, alte Einstufung nur bis 31. Mai 2027 | `gefahrenklasse_macht_gefaehrlich`, `alte_einstufung_bis_mai_2027`, `biologisch_nur_ohne_risiko_harmlos`

namespace AustrianLawLean.ASchG.Arbeitsstoffe

open Grundlagen (Datum)

/-- Typ eines selbstzersetzlichen Stoffs oder organischen Peroxids. -/
inductive Typ where
  | A
  | B
  | C
  | D
  | E
  | F
  | G
  deriving DecidableEq, Repr

/-- Gefahrenklassen der CLP-Verordnung, die § 40 nennt. `kat`: Kategorie, bei 1A, 1B und 1C die Zahl 1. -/
inductive Klasse where
  /-- Klasse 2.1 -/
  | explosiv
  /-- Klasse 2.2 -/
  | entzuendbaresGas
  /-- Klasse 2.3, Kategorie 1 bis 3. Kategorie 3 ist nicht entzündbar. `stoffdatenErgebenEs`: Bei Kategorie 2 ergeben anerkannte Stoffdaten, dass die alte Bestimmung passt. -/
  | aerosol (kat : Nat) (stoffdatenErgebenEs : Bool)
  /-- Klasse 2.4 -/
  | oxidierendesGas
  /-- Klasse 2.5 -/
  | gasUnterDruck
  /-- Klasse 2.6 -/
  | entzuendbareFluessigkeit (kat : Nat)
  /-- Klasse 2.7 -/
  | entzuendbarerFeststoff
  /-- Klasse 2.8 -/
  | selbstzersetzlich (typ : Typ)
  /-- Klassen 2.9 und 2.10 -/
  | pyrophor
  /-- Klasse 2.11 -/
  | selbsterhitzend
  /-- Klasse 2.12: entwickelt mit Wasser entzündbare Gase. -/
  | mitWasserEntzuendbar (kat : Nat)
  /-- Klassen 2.13 und 2.14 -/
  | oxidierendFluessigOderFest
  /-- Klasse 2.15 -/
  | peroxid (typ : Typ)
  /-- Klasse 2.16 -/
  | metallkorrosiv
  /-- Klasse 3.1 -/
  | akutToxisch (kat : Nat)
  /-- Klasse 3.2 -/
  | haut (kat : Nat)
  /-- Klasse 3.3 -/
  | augen (kat : Nat)
  /-- Klasse 3.4 -/
  | sensibilisierend
  /-- Klasse 3.5 -/
  | erbgutveraendernd
  /-- Klasse 3.6 -/
  | krebserzeugend
  /-- Klasse 3.7 -/
  | fortpflanzungsgefaehrdend
  /-- Klasse 3.8: schädigt Organe bei einmaliger Einwirkung. -/
  | organeEinmalig (kat : Nat)
  /-- Klasse 3.9: schädigt Organe bei wiederholter Einwirkung. -/
  | organeWiederholt (kat : Nat)
  /-- Klasse 3.10 -/
  | aspiration
  deriving DecidableEq, Repr

/-- Gruppen gefährlicher Arbeitsstoffe. -/
inductive Gruppe where
  | explosionsgefaehrlich
  | brandgefaehrlich
  | gesundheitsgefaehrdend
  | biologisch
  /-- Gase unter Druck und metallkorrosive Stoffe (Abs 7). -/
  | sonstGefaehrlich
  deriving DecidableEq, Repr

/-- § 40 Abs 2, 3, 4 und 7: In welche Gruppe fällt die Gefahrenklasse?
    `none`: Diese Klasse macht den Stoff nicht gefährlich. Das betrifft Aerosole der Kategorie 3, weil sie nicht entzündbar sind.
    * @key 10008910/p40/abs2
    * @key 10008910/p40/abs3
    * @key 10008910/p40/abs4
    * @key 10008910/p40/abs7 -/
def gruppe : Klasse → Option Gruppe
  | .explosiv => some .explosionsgefaehrlich
  | .selbstzersetzlich t | .peroxid t => if t = .A ∨ t = .B then some .explosionsgefaehrlich else some .brandgefaehrlich
  | .aerosol kat _ => if kat = 1 ∨ kat = 2 then some .brandgefaehrlich else none
  | .oxidierendesGas | .oxidierendFluessigOderFest | .entzuendbaresGas | .entzuendbareFluessigkeit _
  | .entzuendbarerFeststoff | .pyrophor | .selbsterhitzend | .mitWasserEntzuendbar _ => some .brandgefaehrlich
  | .gasUnterDruck | .metallkorrosiv => some .sonstGefaehrlich
  | _ => some .gesundheitsgefaehrdend

/-- Risikogruppen biologischer Arbeitsstoffe (§ 40 Abs 5), von harmlos bis sehr gefährlich.
    * @key 10008910/p40/abs5/satz2
    * @key 10008910/p40/abs5/z1
    * @key 10008910/p40/abs5/z2
    * @key 10008910/p40/abs5/z3
    * @key 10008910/p40/abs5/z4 -/
inductive Risikogruppe where
  /-- Krankheit unwahrscheinlich. -/
  | eins
  /-- Kann krank machen, breitet sich aber kaum aus und ist meist behandelbar. -/
  | zwei
  /-- Schwere Krankheit, meist behandelbar. -/
  | drei
  /-- Schwere Krankheit, meist nicht behandelbar. -/
  | vier
  deriving DecidableEq, Repr

/-- Was über einen Arbeitsstoff bekannt ist. -/
inductive Stoff where
  /-- Er fällt in eine Gefahrenklasse. -/
  | clp (k : Klasse)
  /-- Er ist nur nach dem alten Chemikalienrecht gefährlich (Abs 2a, 3a, 4a). `g`: welche Gruppe. -/
  | nurAltesRecht (g : Gruppe)
  /-- Schwebstoff, der die Lunge vernarben lässt. -/
  | fibrogen
  | radioaktiv
  /-- Staub, der nicht giftig ist, aber die Atmung beeinträchtigen kann. -/
  | biologischInert
  /-- Mikroorganismus, Zellkultur oder Ähnliches. `ermittelt`: Ergebnis der Gefahrenermittlung, `none`: noch keines. `keinRisikoErkennbar`: Sie hat auch ergeben, dass kein Risiko für die Gesundheit der Beschäftigten erkennbar ist, etwa durch Allergien. Das zählt nur bei Gruppe 1. -/
  | biologisch (ermittelt : Option Risikogruppe) (keinRisikoErkennbar : Bool)
  /-- Nichts davon trifft zu. -/
  | keineGefahr
  deriving DecidableEq, Repr

/-- Ergebnis nach § 40. -/
inductive Einstufung where
  | gefaehrlich (g : Gruppe)
  /-- Nicht gefährlich im Sinn des Gesetzes. -/
  | nichtGefaehrlich
  /-- Der Tag liegt vor dem 1. Juni 2015. Die damalige Fassung ist nicht modelliert. -/
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- § 40: Ist der Stoff an diesem Tag gefährlich, und in welcher Gruppe?
    * @key 10008910/p40/abs1/satz1
    * @key 10008910/p40/abs2a
    * @key 10008910/p40/abs3a
    * @key 10008910/p40/abs4a
    * @key 10008910/p40/abs4b -/
def gefahr (tag : Datum) (s : Stoff) : Einstufung :=
  if !(⟨2015, 6, 1⟩ : Datum).le tag then .nichtGeprueft else match s with
  | .clp k => match gruppe k with
    | some g => .gefaehrlich g
    | none => .nichtGefaehrlich
  | .nurAltesRecht g => if tag.le ⟨2027, 5, 31⟩ && g ∈ [Gruppe.explosionsgefaehrlich, .brandgefaehrlich, .gesundheitsgefaehrdend] then .gefaehrlich g else .nichtGefaehrlich
  | .fibrogen | .radioaktiv | .biologischInert => .gefaehrlich .gesundheitsgefaehrdend
  | .biologisch ermittelt keinRisikoErkennbar => if ermittelt = some .eins ∧ keinRisikoErkennbar then .nichtGefaehrlich else .gefaehrlich .biologisch
  | .keineGefahr => .nichtGefaehrlich

/-- Begriffe in älteren Verordnungen (§ 40 Abs 8). -/
inductive AlterBegriff where
  | brandfoerdernd
  | entzuendlich
  | leichtEntzuendlich
  | hochentzuendlich
  | giftig
  | gesundheitsschaedlich
  | aetzend
  | reizend
  | sensibilisierend
  | erbgutveraendernd
  | krebserzeugend
  | fortpflanzungsgefaehrdend
  deriving DecidableEq, Repr

/-- § 40 Abs 8: Gilt eine ältere Bestimmung mit diesem Begriff auch für Stoffe dieser Gefahrenklasse?
    * @key 10008910/p40/abs8 -/
def alteBestimmungGilt : AlterBegriff → Klasse → Bool
  | .brandfoerdernd, k => k = .oxidierendesGas ∨ k = .oxidierendFluessigOderFest
  | .entzuendlich, .entzuendbareFluessigkeit kat => kat = 3
  | .entzuendlich, .peroxid t => t = .E ∨ t = .F
  | .leichtEntzuendlich, .entzuendbareFluessigkeit kat => kat = 2
  | .leichtEntzuendlich, .selbstzersetzlich t => t = .C ∨ t = .D ∨ t = .E ∨ t = .F
  | .leichtEntzuendlich, .mitWasserEntzuendbar kat => kat = 2 ∨ kat = 3
  | .leichtEntzuendlich, .peroxid t => t = .C ∨ t = .D
  | .leichtEntzuendlich, .entzuendbarerFeststoff | .leichtEntzuendlich, .pyrophor | .leichtEntzuendlich, .selbsterhitzend => true
  | .hochentzuendlich, .entzuendbaresGas => true
  | .hochentzuendlich, .entzuendbareFluessigkeit kat => kat = 1
  | .hochentzuendlich, .mitWasserEntzuendbar kat => kat = 1
  | .entzuendlich, .aerosol kat daten | .leichtEntzuendlich, .aerosol kat daten | .hochentzuendlich, .aerosol kat daten => kat = 1 ∨ (kat = 2 ∧ daten)
  | .giftig, .akutToxisch kat => 1 ≤ kat ∧ kat ≤ 3
  | .giftig, .organeEinmalig kat | .giftig, .organeWiederholt kat => kat = 1
  | .giftig, .aspiration => true
  | .gesundheitsschaedlich, .akutToxisch kat => kat = 4
  | .gesundheitsschaedlich, .organeEinmalig kat => kat = 2 ∨ kat = 3
  | .gesundheitsschaedlich, .organeWiederholt kat => kat = 2
  | .aetzend, .haut kat | .aetzend, .augen kat => kat = 1
  | .reizend, .haut kat | .reizend, .augen kat => kat = 2
  | .reizend, .organeEinmalig kat => kat = 3
  | .sensibilisierend, k => k = .sensibilisierend
  | .erbgutveraendernd, k => k = .erbgutveraendernd
  | .krebserzeugend, k => k = .krebserzeugend
  | .fortpflanzungsgefaehrdend, k => k = .fortpflanzungsgefaehrdend
  | _, _ => false

/-- **Gefahrenklasse genügt:** Sprengstoff ist explosionsgefährlich, Benzin brandgefährlich, Säure auf der Haut gesundheitsgefährdend. Auch Druckgas zählt. -/
theorem gefahrenklasse_macht_gefaehrlich :
    gefahr ⟨2026, 12, 28⟩ (.clp .explosiv) = .gefaehrlich .explosionsgefaehrlich ∧ gefahr ⟨2026, 12, 28⟩ (.clp (.entzuendbareFluessigkeit 2)) = .gefaehrlich .brandgefaehrlich ∧
    gefahr ⟨2026, 12, 28⟩ (.clp (.haut 1)) = .gefaehrlich .gesundheitsgefaehrdend ∧ gefahr ⟨2026, 12, 28⟩ (.clp .gasUnterDruck) = .gefaehrlich .sonstGefaehrlich ∧ gefahr ⟨2026, 12, 28⟩ .keineGefahr = .nichtGefaehrlich := by decide

/-- **Vor dem 1. Juni 2015:** Für diese Zeit gibt das Modell keine Antwort. -/
theorem vor_juni_2015_nicht_geprueft :
    gefahr ⟨2015, 5, 31⟩ (.clp .explosiv) = .nichtGeprueft ∧ gefahr ⟨2015, 5, 31⟩ .keineGefahr = .nichtGeprueft ∧ gefahr ⟨2015, 6, 1⟩ (.clp .explosiv) = .gefaehrlich .explosionsgefaehrlich := by decide

/-- **Spraydose mit nicht entzündbarem Inhalt:** Kategorie 3 ist nicht brandgefährlich, die Kategorien 1 und 2 schon. Andere Gefahren des Inhalts sind eigens zu prüfen. -/
theorem nicht_entzuendbares_aerosol :
    gefahr ⟨2026, 12, 28⟩ (.clp (.aerosol 3 false)) = .nichtGefaehrlich ∧ gefahr ⟨2026, 12, 28⟩ (.clp (.aerosol 1 false)) = .gefaehrlich .brandgefaehrlich ∧ gefahr ⟨2026, 12, 28⟩ (.clp (.aerosol 2 false)) = .gefaehrlich .brandgefaehrlich := by decide

/-- **Typ A und B:** Selbstzersetzliche Stoffe und Peroxide dieser Typen gelten als explosionsgefährlich, die übrigen als brandgefährlich. -/
theorem peroxide_nach_typ :
    gruppe (.peroxid .A) = some .explosionsgefaehrlich ∧ gruppe (.peroxid .B) = some .explosionsgefaehrlich ∧ gruppe (.peroxid .C) = some .brandgefaehrlich ∧
    gruppe (.selbstzersetzlich .B) = some .explosionsgefaehrlich ∧ gruppe (.selbstzersetzlich .G) = some .brandgefaehrlich := by decide

/-- **Brandgefährlich:** entzündbare und oxidierende Stoffe aller Art. Metallkorrosive Stoffe sind auf andere Weise gefährlich. -/
theorem brandgefaehrliche_klassen :
    [Klasse.oxidierendesGas, .oxidierendFluessigOderFest, .entzuendbaresGas, .aerosol 1 false, .entzuendbarerFeststoff, .pyrophor, .selbsterhitzend, .mitWasserEntzuendbar 1].all (fun k => gruppe k == some .brandgefaehrlich) = true ∧
    gruppe .metallkorrosiv = some .sonstGefaehrlich := by decide

/-- **Gesundheitsgefährdend:** giftige, reizende, krebserzeugende und allergieauslösende Stoffe. -/
theorem gesundheitsgefaehrdende_klassen :
    [Klasse.akutToxisch 4, .augen 2, .sensibilisierend, .erbgutveraendernd, .krebserzeugend, .fortpflanzungsgefaehrdend, .organeEinmalig 3, .organeWiederholt 2, .aspiration].all (fun k => gruppe k == some .gesundheitsgefaehrdend) = true := by decide

/-- **Alte Einstufung:** Ist ein Stoff nur nach dem alten Chemikalienrecht gefährlich, zählt das bis 31. Mai 2027. -/
theorem alte_einstufung_bis_mai_2027 :
    gefahr ⟨2027, 5, 31⟩ (.nurAltesRecht .gesundheitsgefaehrdend) = .gefaehrlich .gesundheitsgefaehrdend ∧ gefahr ⟨2027, 6, 1⟩ (.nurAltesRecht .gesundheitsgefaehrdend) = .nichtGefaehrlich ∧
    gefahr ⟨2026, 12, 28⟩ (.nurAltesRecht .brandgefaehrlich) = .gefaehrlich .brandgefaehrlich ∧ gefahr ⟨2026, 12, 28⟩ (.nurAltesRecht .explosionsgefaehrlich) = .gefaehrlich .explosionsgefaehrlich ∧
    gefahr ⟨2026, 12, 28⟩ (.nurAltesRecht .biologisch) = .nichtGefaehrlich := by decide

/-- **Staub und Strahlung:** Radioaktive Stoffe und lungenschädliche Stäube sind immer gesundheitsgefährdend, auch ungiftiger Staub. -/
theorem staub_und_strahlung :
    gefahr ⟨2026, 12, 28⟩ .radioaktiv = .gefaehrlich .gesundheitsgefaehrdend ∧ gefahr ⟨2026, 12, 28⟩ .fibrogen = .gefaehrlich .gesundheitsgefaehrdend ∧ gefahr ⟨2027, 6, 1⟩ .biologischInert = .gefaehrlich .gesundheitsgefaehrdend := by decide

/-- **Viren, Bakterien, Schimmel:** Harmlos sind sie nur in Gruppe 1 und nur, wenn die Ermittlung kein Gesundheitsrisiko erkennen lässt. Ein Schimmel der Gruppe 1, der Allergien auslöst, ist gefährlich. Ohne Ermittlung gelten alle als gefährlich. -/
theorem biologisch_nur_ohne_risiko_harmlos :
    gefahr ⟨2026, 12, 28⟩ (.biologisch (some .eins) true) = .nichtGefaehrlich ∧ gefahr ⟨2026, 12, 28⟩ (.biologisch (some .eins) false) = .gefaehrlich .biologisch ∧
    gefahr ⟨2026, 12, 28⟩ (.biologisch (some .zwei) true) = .gefaehrlich .biologisch ∧ gefahr ⟨2027, 6, 1⟩ (.biologisch (some .vier) false) = .gefaehrlich .biologisch ∧ gefahr ⟨2026, 12, 28⟩ (.biologisch none true) = .gefaehrlich .biologisch := by decide

/-- **Alte Brandregeln:** Die alten Begriffe entzündlich, leicht entzündlich und hochentzündlich entsprechen bei Flüssigkeiten den Kategorien 3, 2 und 1. -/
theorem alte_begriffe_fluessigkeit :
    alteBestimmungGilt .entzuendlich (.entzuendbareFluessigkeit 3) = true ∧ alteBestimmungGilt .entzuendlich (.entzuendbareFluessigkeit 2) = false ∧
    alteBestimmungGilt .leichtEntzuendlich (.entzuendbareFluessigkeit 2) = true ∧ alteBestimmungGilt .leichtEntzuendlich (.entzuendbareFluessigkeit 1) = false ∧
    alteBestimmungGilt .hochentzuendlich (.entzuendbareFluessigkeit 1) = true ∧ alteBestimmungGilt .hochentzuendlich (.entzuendbareFluessigkeit 2) = false := by decide

/-- **Alte Brandregeln für Feststoffe, Gase und Peroxide.** -/
theorem alte_begriffe_brand :
    alteBestimmungGilt .brandfoerdernd .oxidierendesGas = true ∧ alteBestimmungGilt .brandfoerdernd .oxidierendFluessigOderFest = true ∧ alteBestimmungGilt .brandfoerdernd .pyrophor = false ∧
    [Typ.A, .B, .C, .D, .E, .F, .G].map (fun t => alteBestimmungGilt .entzuendlich (.peroxid t)) = [false, false, false, false, true, true, false] ∧
    [Typ.A, .B, .C, .D, .E, .F, .G].map (fun t => alteBestimmungGilt .leichtEntzuendlich (.peroxid t)) = [false, false, true, true, false, false, false] ∧
    [Typ.A, .B, .C, .D, .E, .F, .G].map (fun t => alteBestimmungGilt .leichtEntzuendlich (.selbstzersetzlich t)) = [false, false, true, true, true, true, false] ∧
    [1, 2, 3, 4].map (fun k => alteBestimmungGilt .leichtEntzuendlich (.mitWasserEntzuendbar k)) = [false, true, true, false] ∧
    [1, 2].map (fun k => alteBestimmungGilt .hochentzuendlich (.mitWasserEntzuendbar k)) = [true, false] ∧
    [Klasse.entzuendbarerFeststoff, .pyrophor, .selbsterhitzend, .entzuendbaresGas].map (alteBestimmungGilt .leichtEntzuendlich) = [true, true, true, false] ∧
    alteBestimmungGilt .hochentzuendlich .entzuendbaresGas = true := by decide

/-- **Spraydosen:** Kategorie 1 fällt unter alle drei alten Brandbegriffe, Kategorie 2 nur, wenn Stoffdaten das ergeben. -/
theorem alte_begriffe_aerosol :
    [AlterBegriff.entzuendlich, .leichtEntzuendlich, .hochentzuendlich].all (fun b => alteBestimmungGilt b (.aerosol 1 false) && alteBestimmungGilt b (.aerosol 2 true) && !alteBestimmungGilt b (.aerosol 2 false) && !alteBestimmungGilt b (.aerosol 3 true)) = true := by decide

/-- **Alte Gesundheitsbegriffe:** „giftig“, „gesundheitsschädlich“, „ätzend“ und „reizend“ nach Kategorien. -/
theorem alte_begriffe_gesundheit :
    [0, 1, 2, 3, 4].map (fun k => alteBestimmungGilt .giftig (.akutToxisch k)) = [false, true, true, true, false] ∧ [3, 4, 5].map (fun k => alteBestimmungGilt .gesundheitsschaedlich (.akutToxisch k)) = [false, true, false] ∧
    [1, 2].map (fun k => alteBestimmungGilt .giftig (.organeEinmalig k)) = [true, false] ∧ [1, 2].map (fun k => alteBestimmungGilt .giftig (.organeWiederholt k)) = [true, false] ∧ alteBestimmungGilt .giftig .aspiration = true ∧
    [1, 2, 3, 4].map (fun k => alteBestimmungGilt .gesundheitsschaedlich (.organeEinmalig k)) = [false, true, true, false] ∧ [1, 2, 3].map (fun k => alteBestimmungGilt .gesundheitsschaedlich (.organeWiederholt k)) = [false, true, false] ∧
    [1, 2].map (fun k => alteBestimmungGilt .aetzend (.haut k)) = [true, false] ∧ [1, 2].map (fun k => alteBestimmungGilt .aetzend (.augen k)) = [true, false] ∧
    [1, 2, 3].map (fun k => alteBestimmungGilt .reizend (.haut k)) = [false, true, false] ∧ [1, 2, 3].map (fun k => alteBestimmungGilt .reizend (.augen k)) = [false, true, false] ∧
    [2, 3].map (fun k => alteBestimmungGilt .reizend (.organeEinmalig k)) = [false, true] := by decide

/-- **Gleich geblieben:** „sensibilisierend“, „erbgutverändernd“, „krebserzeugend“ und „fortpflanzungsgefährdend“ haben je eine eigene neue Klasse. -/
theorem alte_begriffe_je_eine_klasse :
    [Klasse.sensibilisierend, .erbgutveraendernd, .krebserzeugend, .fortpflanzungsgefaehrdend].map (alteBestimmungGilt .sensibilisierend) = [true, false, false, false] ∧
    [Klasse.sensibilisierend, .erbgutveraendernd, .krebserzeugend, .fortpflanzungsgefaehrdend].map (alteBestimmungGilt .erbgutveraendernd) = [false, true, false, false] ∧
    [Klasse.sensibilisierend, .erbgutveraendernd, .krebserzeugend, .fortpflanzungsgefaehrdend].map (alteBestimmungGilt .krebserzeugend) = [false, false, true, false] ∧
    [Klasse.sensibilisierend, .erbgutveraendernd, .krebserzeugend, .fortpflanzungsgefaehrdend].map (alteBestimmungGilt .fortpflanzungsgefaehrdend) = [false, false, false, true] := by decide

end AustrianLawLean.ASchG.Arbeitsstoffe
