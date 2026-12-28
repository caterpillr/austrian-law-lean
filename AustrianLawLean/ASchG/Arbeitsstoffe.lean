import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Welche Stoffe bei der Arbeit als gefährlich gelten (§ 40 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 40 (`NOR40170191`, bis 31. Mai 2027).

Ab 1. Juni 2027 gilt die Fassung `NOR40170211`. Beide sind verglichen: Es fallen nur die Abs 2a, 3a und 4a weg.

* **Vier Gruppen:** explosionsgefährlich, brandgefährlich, gesundheitsgefährdend und biologisch.
* **Einstufung:** Maßgeblich sind die Gefahrenklassen der CLP-Verordnung der EU, auch wenn der Stoff selbst nicht danach eingestuft ist.
* **Alte Einstufung:** Bis 31. Mai 2027 genügt es auch, wenn der Stoff nach dem alten Chemikalienrecht gefährlich ist.
* **Biologische Stoffe:** Bakterien, Viren und Ähnliches in vier Risikogruppen. Nur Gruppe 1 kann harmlos sein, und nur wenn das bei der Gefahrenermittlung festgestellt wurde.
* **Menge egal:** Ein gefährlicher Stoff bleibt gefährlich, auch wenn nur wenig davon verwendet wird.
* **Seit wann:** § 40 gilt in dieser Fassung seit 1. Juni 2015.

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
-- Modultabelle: § 40 ASchG: gefährliche Arbeitsstoffe nach Gefahrenklassen, Risikogruppen, alte Einstufung nur bis 31. Mai 2027 | `gefahrenklasse_macht_gefaehrlich`, `alte_einstufung_bis_mai_2027`, `biologisch_nur_gruppe_eins_harmlos`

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
  /-- Klasse 2.3. `stoffdatenErgebenEs`: Bei Kategorie 2 ergeben anerkannte Stoffdaten, dass die alte Bestimmung passt. -/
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
    * @key 10008910/p40/abs2
    * @key 10008910/p40/abs3
    * @key 10008910/p40/abs4
    * @key 10008910/p40/abs7 -/
def gruppe : Klasse → Gruppe
  | .explosiv => .explosionsgefaehrlich
  | .selbstzersetzlich t | .peroxid t => if t = .A ∨ t = .B then .explosionsgefaehrlich else .brandgefaehrlich
  | .oxidierendesGas | .oxidierendFluessigOderFest | .entzuendbaresGas | .aerosol _ _ | .entzuendbareFluessigkeit _
  | .entzuendbarerFeststoff | .pyrophor | .selbsterhitzend | .mitWasserEntzuendbar _ => .brandgefaehrlich
  | .gasUnterDruck | .metallkorrosiv => .sonstGefaehrlich
  | _ => .gesundheitsgefaehrdend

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
  /-- Mikroorganismus, Zellkultur oder Ähnliches. `ermittelt`: Ergebnis der Gefahrenermittlung, `none`: noch keines. -/
  | biologisch (ermittelt : Option Risikogruppe)
  /-- Nichts davon trifft zu. -/
  | keineGefahr
  deriving DecidableEq, Repr

/-- § 40: Welche gefährliche Gruppe hat der Stoff an diesem Tag? `none`: nicht gefährlich im Sinn des Gesetzes. Für Tage vor 1. Juni 2015 gilt das Modell nicht.
    * @key 10008910/p40/abs1/satz1
    * @key 10008910/p40/abs2a
    * @key 10008910/p40/abs3a
    * @key 10008910/p40/abs4a
    * @key 10008910/p40/abs4b -/
def gefahr (tag : Datum) : Stoff → Option Gruppe
  | .clp k => some (gruppe k)
  | .nurAltesRecht g => if tag.le ⟨2027, 5, 31⟩ && g ∈ [Gruppe.explosionsgefaehrlich, .brandgefaehrlich, .gesundheitsgefaehrdend] then some g else none
  | .fibrogen | .radioaktiv | .biologischInert => some .gesundheitsgefaehrdend
  | .biologisch (some .eins) => none
  | .biologisch _ => some .biologisch
  | .keineGefahr => none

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
theorem gefahrenklasse_macht_gefaehrlich (tag : Datum) :
    gefahr tag (.clp .explosiv) = some .explosionsgefaehrlich ∧ gefahr tag (.clp (.entzuendbareFluessigkeit 2)) = some .brandgefaehrlich ∧
    gefahr tag (.clp (.haut 1)) = some .gesundheitsgefaehrdend ∧ gefahr tag (.clp .gasUnterDruck) = some .sonstGefaehrlich ∧ gefahr tag .keineGefahr = none := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Typ A und B:** Selbstzersetzliche Stoffe und Peroxide dieser Typen gelten als explosionsgefährlich, die übrigen als brandgefährlich. -/
theorem peroxide_nach_typ :
    gruppe (.peroxid .A) = .explosionsgefaehrlich ∧ gruppe (.peroxid .B) = .explosionsgefaehrlich ∧ gruppe (.peroxid .C) = .brandgefaehrlich ∧
    gruppe (.selbstzersetzlich .B) = .explosionsgefaehrlich ∧ gruppe (.selbstzersetzlich .G) = .brandgefaehrlich := by decide

/-- **Brandgefährlich:** entzündbare und oxidierende Stoffe aller Art. Metallkorrosive Stoffe sind auf andere Weise gefährlich. -/
theorem brandgefaehrliche_klassen :
    [Klasse.oxidierendesGas, .oxidierendFluessigOderFest, .entzuendbaresGas, .aerosol 1 false, .entzuendbarerFeststoff, .pyrophor, .selbsterhitzend, .mitWasserEntzuendbar 1].all (fun k => gruppe k == .brandgefaehrlich) = true ∧
    gruppe .metallkorrosiv = .sonstGefaehrlich := by decide

/-- **Gesundheitsgefährdend:** giftige, reizende, krebserzeugende und allergieauslösende Stoffe. -/
theorem gesundheitsgefaehrdende_klassen :
    [Klasse.akutToxisch 4, .augen 2, .sensibilisierend, .erbgutveraendernd, .krebserzeugend, .fortpflanzungsgefaehrdend, .organeEinmalig 3, .organeWiederholt 2, .aspiration].all (fun k => gruppe k == .gesundheitsgefaehrdend) = true := by decide

/-- **Alte Einstufung:** Ist ein Stoff nur nach dem alten Chemikalienrecht gefährlich, zählt das bis 31. Mai 2027. -/
theorem alte_einstufung_bis_mai_2027 :
    gefahr ⟨2027, 5, 31⟩ (.nurAltesRecht .gesundheitsgefaehrdend) = some .gesundheitsgefaehrdend ∧ gefahr ⟨2027, 6, 1⟩ (.nurAltesRecht .gesundheitsgefaehrdend) = none ∧
    gefahr ⟨2026, 12, 28⟩ (.nurAltesRecht .brandgefaehrlich) = some .brandgefaehrlich ∧ gefahr ⟨2026, 12, 28⟩ (.nurAltesRecht .explosionsgefaehrlich) = some .explosionsgefaehrlich ∧
    gefahr ⟨2026, 12, 28⟩ (.nurAltesRecht .biologisch) = none := by decide

/-- **Staub und Strahlung:** Radioaktive Stoffe und lungenschädliche Stäube sind immer gesundheitsgefährdend, auch ungiftiger Staub. -/
theorem staub_und_strahlung (tag : Datum) :
    gefahr tag .radioaktiv = some .gesundheitsgefaehrdend ∧ gefahr tag .fibrogen = some .gesundheitsgefaehrdend ∧ gefahr tag .biologischInert = some .gesundheitsgefaehrdend := by
  exact ⟨rfl, rfl, rfl⟩

/-- **Viren und Bakterien:** Nur wenn die Ermittlung Gruppe 1 ergibt, sind sie nicht gefährlich. Ohne Ermittlung gelten sie als gefährlich. -/
theorem biologisch_nur_gruppe_eins_harmlos (tag : Datum) :
    gefahr tag (.biologisch (some .eins)) = none ∧ gefahr tag (.biologisch (some .zwei)) = some .biologisch ∧ gefahr tag (.biologisch (some .vier)) = some .biologisch ∧ gefahr tag (.biologisch none) = some .biologisch := by
  exact ⟨rfl, rfl, rfl, rfl⟩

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
