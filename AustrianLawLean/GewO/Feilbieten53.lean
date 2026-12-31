import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Feilbieten im Umherziehen (§§ 53 und 53a GewO 1994)

Wer von Ort zu Ort oder von Haus zu Haus Waren anbietet, braucht eine Anmeldung oder eine Bewilligung der Gemeinde und darf nur bestimmte Waren anbieten. Bäcker, Fleischer und Lebensmittelhändler
dürfen ihre Waren ohne diese Einschränkung anbieten.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 53 (`NOR40168087`) seit 27. März 2015, § 53a (`NOR40010996`) seit 11. August 2000.
Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 53 GewO** (`NOR40168087`):
  * § 53 Abs 1 Satz 1: „Das Feilbieten im Umherziehen von Ort zu Ort oder von Haus zu Haus darf nur ausgeübt werden auf Grund“
  * § 53 Abs 1 Z 1: „der Anmeldung des freien Gewerbes des Feilbietens von Obst, Gemüse, Kartoffeln, Naturblumen, Brennholz, Butter und Eiern oder“
  * § 53 Abs 1 Z 2: „einer Bewilligung der Gemeinde, die nur Gewerbetreibenden, die ihre Tätigkeit in kleinerem Umfang ausüben und auf die nicht die Buchführungspflichten des § 189 Abs. 1 Z 2 UGB zutreffen, zu deren besserem Fortkommen auf Ansuchen für das Feilbieten ihrer eigenen Erzeugnisse, beschränkt auf das Gemeindegebiet, nach Anhörung der zuständigen Gliederung der Landeskammer der gewerblichen Wirtschaft auf Widerruf zu erteilen ist.“
  * § 53 Abs 2: „Die Gemeinde kann das Feilbieten gemäß Abs. 1 für bestimmte Waren, allenfalls auf bestimmte Zeit und allenfalls für bestimmte Gemeindeteile mit Verordnung untersagen oder Beschränkungen unterwerfen, wenn die öffentliche Sicherheit, die Volksgesundheit, der Jugendschutz oder der Schutz der Bevölkerung vor übermäßigen Belästigungen eine solche Maßnahme erfordern.“
  * § 53 Abs 3: „Bei der Ausübung des Feilbietens im Umherziehen gemäß Abs. 1 Z 1 ist die Verständigung über die Eintragung im Gewerbeinformationssystem Austria – GISA (§ 365) stets mitzuführen und auf Verlangen der behördlichen Organe vorzuweisen.“
  * § 53 Abs 4 Satz 1: „Für das Feilbieten gemäß Abs. 1 Z 2 hat die Gemeinde eigene amtliche Legitimationen auszufertigen.“
  * § 53 Abs 4 Satz 2: „Für einen Gewerbetreibenden ist nur je eine Legitimation auszufertigen, die auch auf einen im vorhinein zu nennenden Stellvertreter lauten kann.“
  * § 53 Abs 4 Satz 3: „Bei Ausübung dieses Feilbietens ist die Legitimation stets mitzuführen und auf Verlangen der behördlichen Organe vorzuweisen.“
  * § 53 Abs 5: „Land- und Forstwirten ist das Feilbieten im Umherziehen von Ort zu Ort oder von Haus zu Haus nur hinsichtlich folgender in ihrem land- und forstwirtschaftlichen Betrieb hervorgebrachter Erzeugnisse gestattet: Obst, Gemüse, Kartoffeln, Naturblumen, Brennholz, Rahm, Topfen, Käse, Butter und Eier. Abs. 2 gilt sinngemäß.“
* **§ 53a GewO** (`NOR40010996`):
  * § 53a: „Bäcker, Fleischer und Lebensmittelhändler dürfen Waren, zu deren Feilhaltung sie auf Grund ihrer diesbezüglichen Gewerbeberechtigung berechtigt sind, im Umherziehen von Ort zu Ort oder von Haus zu Haus feilbieten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Spannungen

### Der Verweis auf § 189 Abs 1 Z 2 UGB zeigt heute auf einen anderen Fall
**Art:** Novelle

**Wortlaut:** § 53 Abs 1 Z 2 (`NOR40168087`) lässt die Bewilligung nur Gewerbetreibenden zu, „auf die nicht die Buchführungspflichten des § 189 Abs. 1 Z 2 UGB zutreffen“. Z 2 war bis 19. Juli 2015 die Umsatzschwelle von
700 000 Euro (`NOR40114059`). Heute nennt Z 2 eingetragene Personengesellschaften ohne natürliche Person als unbeschränkt haftenden Gesellschafter; die Schwelle steht in Z 3 (`NOR40275554`, für Geschäftsjahre ab 2027 `NOR40283046` mit einer Million Euro).

**Modell:** `ausschlussBuchfuehrung` rechnet beide Lesarten und gibt nur dort ja oder nein, wo sie gleich antworten, sonst `offen`.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze VwGH, VfGH, Justiz): ‚GewO 1994 § 53‘ keine Treffer; ‚§ 53a‘ ein Treffer.

* **VwGH 2011/04/0049** (Rechtssatz, 8. Mai 2013, § 53a):
  § 53a regelt die Ausübung, nicht die Berechtigung: ECLI:AT:VWGH:2013:2011040049.X01 »um eine Vorschrift über die Ausübung des Gewerbes auf Grund einer Gewerbeberechtigung«.
  Ob eine GmbH mit uneingeschränktem Handelsgewerbe so feilbieten durfte, ist danach keine Frage der unbefugten Gewerbeausübung.

## Befunde

* **Land- und Forstwirte dürfen auch Rahm, Topfen und Käse anbieten (`landwirt_mehr_waren`).** Die Liste der freien Anmeldung nach Abs 1 Z 1 nennt sie nicht.
* **Ob eine größere Firma die Gemeindebewilligung bekommt, ist teils offen (`bewilligung_faelle`).** Das Gesetz verweist auf eine Stelle im Unternehmensrecht, die seit 2015 etwas anderes regelt.
* **Für das Feilbieten von Bäckern, Fleischern und Lebensmittelhändlern nennt § 53 keine Verordnungsbefugnis der Gemeinde (`grundlage_je_anbieter`).** Abs 2 spricht vom Feilbieten ‚gemäß Abs. 1‘, Abs 5 erstreckt ihn nur auf Land- und Forstwirte.
* **Ohne Anmeldung oder Bewilligung darf im Umherziehen nicht angeboten werden (`ohne_grundlage`).**

## Annahmen

* `gemeindeGrundlage` und `ausschlussBuchfuehrung` haben kein Datum und rechnen die Regel der gelesenen Fassung.
* Ob die Umsatzschwelle für die Rechnungslegung überschritten ist (`UGB.Rechnungslegung`), ob der Gewerbetreibende eine Personengesellschaft ohne natürlichen Vollhafter ist, ob die Tätigkeit in kleinerem Umfang ausgeübt wird und ob die Erzeugnisse eigene sind, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10007517/p53/abs4/satz1: Die Gemeinde hat eigene amtliche Legitimationen auszufertigen; Organisationspflicht ohne weitere Rechtsfolge. Mitzuführen ist sie nach `mitzufuehren`.
* @nicht-modelliert 10007517/p53/abs4/satz2: je Gewerbetreibendem nur eine Legitimation, auch auf einen Stellvertreter; an die Zahl knüpft die Stelle keine Folge.
* Die Verordnungen der Gemeinden nach Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 53, 53a GewO | `ohne_grundlage`, `landwirt_mehr_waren`, `bewilligung_faelle`, `grundlage_je_anbieter`

namespace AustrianLawLean.GewO.Feilbieten53

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def fassung53 : Datum := ⟨2015, 3, 27⟩
def fassung53a : Datum := ⟨2000, 8, 11⟩

/-- Die angebotene Ware. -/
inductive Ware where
  | obst | gemuese | kartoffeln | naturblumen | brennholz | butter | eier | rahm | topfen | kaese
  | andere
  deriving DecidableEq, Repr

/-- **§ 53 Abs 1 Z 1:** die Waren des freien Gewerbes. -/
def freiGewerbeWare : Ware → Bool
  | .obst | .gemuese | .kartoffeln | .naturblumen | .brennholz | .butter | .eier => true
  | _ => false

/-- **§ 53 Abs 5:** die Waren der Land- und Forstwirte. -/
def landwirtWare : Ware → Bool
  | .andere => false
  | _ => true

/-- Die Voraussetzungen der Gemeindebewilligung nach Abs 1 Z 2. -/
structure Bewilligungsvoraussetzungen where
  gewerbetreibender : Bool
  kleinererUmfang : Wertung
  /-- Umsatzerlöse über der Schwelle für die Rechnungslegung (Z 2 in der alten, Z 3 in der geltenden Fassung des § 189 Abs 1 UGB). -/
  umsatzUeberSchwelle : Wertung
  /-- Eingetragene Personengesellschaft ohne natürliche Person als unbeschränkt haftenden Gesellschafter (Z 2 der geltenden Fassung). -/
  personengesellschaftOhneNatuerlicheVollhafter : Bool
  eigeneErzeugnisse : Bool
  gemeindegebiet : Bool
  antrag : Bool
  kammerGehoert : Bool
  deriving Repr

/-- **§ 53 Abs 1 Z 2:** Treffen ‚die Buchführungspflichten des § 189 Abs. 1 Z 2 UGB‘ zu? Die eine Lesart nimmt die geltende Z 2 (Personengesellschaft ohne
    natürlichen Vollhafter), die andere die Z 2, auf die verwiesen wurde (Umsatzschwelle). Wo beide gleich antworten, gilt die Antwort, sonst `offen`. -/
def ausschlussBuchfuehrung (umsatz : Wertung) (personengesellschaft : Bool) : Wertung :=
  if umsatz = Wertung.ofBool personengesellschaft then umsatz else .offen

/-- **§ 53 Abs 1 Z 2:** Ist die Bewilligung zu erteilen? Sie ist auf Widerruf zu erteilen (`widerruflich`).

    @key 10007517/p53/abs1/z2 -/
def bewilligungZuErteilen (tag : Datum) (v : Bewilligungsvoraussetzungen) : Option Wertung :=
  seit fassung53 tag (Wertung.und
    (Wertung.ofBool (v.gewerbetreibender && v.eigeneErzeugnisse && v.gemeindegebiet && v.antrag && v.kammerGehoert))
    (Wertung.und v.kleinererUmfang (Wertung.nicht (ausschlussBuchfuehrung v.umsatzUeberSchwelle v.personengesellschaftOhneNatuerlicheVollhafter))))

/-- Wer anbietet und auf welcher Grundlage. -/
inductive Anbieter where
  /-- Gewerbetreibende mit Anmeldung nach Abs 1 Z 1. -/
  | anmeldungZ1
  /-- Mit Bewilligung der Gemeinde nach Abs 1 Z 2; `eigeneErzeugnisse` und `imGemeindegebiet` der Bewilligung. -/
  | bewilligungZ2 (eigeneErzeugnisse imGemeindegebiet : Bool)
  /-- Land- und Forstwirt. -/
  | landwirt (selbstHervorgebracht : Bool)
  /-- Bäcker, Fleischer, Lebensmittelhändler nach § 53a; `zurFeilhaltungBerechtigt` nach ihrer Gewerbeberechtigung. -/
  | baeckerFleischerLebensmittel (zurFeilhaltungBerechtigt : Bool)
  | keiner
  deriving DecidableEq, Repr

/-- **§ 53 Abs 1 und 5, § 53a:** Darf diese Ware im Umherziehen von Ort zu Ort oder Haus zu Haus angeboten werden? Ohne Berücksichtigung einer
    Verordnung der Gemeinde (Abs 2).

    @key 10007517/p53/abs1/satz1
    @key 10007517/p53/abs1/z1
    @key 10007517/p53/abs5
    @key 10007517/p53a/t1 -/
def darfAnbieten (tag : Datum) (a : Anbieter) (w : Ware) : Option Bool :=
  if (match a with | .baeckerFleischerLebensmittel _ => Datum.le fassung53a tag | _ => Datum.le fassung53 tag) then
    some (match a with
      | .anmeldungZ1 => freiGewerbeWare w
      | .bewilligungZ2 eigene gebiet => eigene && gebiet
      | .landwirt selbst => selbst && landwirtWare w
      | .baeckerFleischerLebensmittel berechtigt => berechtigt
      | .keiner => false)
  else none

/-- Gründe einer Verordnung nach Abs 2. -/
structure Verordnungsgruende where
  oeffentlicheSicherheit : Wertung
  volksgesundheit : Wertung
  jugendschutz : Wertung
  uebermaessigeBelaestigung : Wertung
  deriving Repr

/-- Woher § 53 der Gemeinde die Befugnis gibt, das Feilbieten dieser Anbieter zu beschränken. -/
inductive Grundlage where
  /-- Abs 2: Feilbieten gemäß Abs 1. -/
  | abs2
  /-- Abs 5 letzter Satz: sinngemäß für Land- und Forstwirte. -/
  | abs2Sinngemaess
  /-- § 53 nennt keine Befugnis. -/
  | nichtInP53
  deriving DecidableEq, Repr

/-- **§ 53 Abs 2 und 5, § 53a:** die Grundlage je Anbieter. -/
def gemeindeGrundlage : Anbieter → Grundlage
  | .anmeldungZ1 | .bewilligungZ2 _ _ => .abs2
  | .landwirt _ => .abs2Sinngemaess
  | .baeckerFleischerLebensmittel _ | .keiner => .nichtInP53

/-- **§ 53 Abs 2:** Darf die Gemeinde mit Verordnung untersagen oder beschränken? Nur, wenn einer der vier Gründe es erfordert und § 53 ihr die
    Befugnis gibt; sonst ist für § 53 nichts gesagt (`offen`).

    @key 10007517/p53/abs2 -/
def gemeindeDarfBeschraenken (tag : Datum) (a : Anbieter) (g : Verordnungsgruende) : Option Wertung :=
  seit fassung53 tag (
    if gemeindeGrundlage a = .nichtInP53 then .offen
    else Wertung.oder g.oeffentlicheSicherheit (Wertung.oder g.volksgesundheit (Wertung.oder g.jugendschutz g.uebermaessigeBelaestigung)))

/-- Was beim Feilbieten mitzuführen ist. -/
inductive Mitzufuehren where
  | gisaVerstaendigung
  | gemeindeLegitimation
  /-- § 53 verlangt nichts. -/
  | nichtsNachP53
  deriving DecidableEq, Repr

/-- **§ 53 Abs 3 und Abs 4 Satz 3:** Nachweis beim Feilbieten; vorzuweisen auf Verlangen der Behördenorgane.

    @key 10007517/p53/abs3
    @key 10007517/p53/abs4/satz3 -/
def mitzufuehren (tag : Datum) (a : Anbieter) : Option Mitzufuehren :=
  seit fassung53 tag (match a with
    | .anmeldungZ1 => .gisaVerstaendigung
    | .bewilligungZ2 _ _ => .gemeindeLegitimation
    | _ => .nichtsNachP53)

/-! ## Sätze und Beispiele -/

def tag0 : Datum := ⟨2026, 3, 1⟩

theorem ohne_grundlage (w : Ware) : darfAnbieten tag0 .keiner w = some false := by
  cases w <;> decide +kernel

theorem landwirt_mehr_waren :
    darfAnbieten tag0 (.landwirt true) .rahm = some true ∧ darfAnbieten tag0 (.landwirt true) .topfen = some true ∧
    darfAnbieten tag0 (.landwirt true) .kaese = some true ∧ darfAnbieten tag0 .anmeldungZ1 .rahm = some false ∧
    darfAnbieten tag0 .anmeldungZ1 .topfen = some false ∧ darfAnbieten tag0 .anmeldungZ1 .kaese = some false ∧
    darfAnbieten tag0 .anmeldungZ1 .butter = some true ∧ darfAnbieten tag0 (.landwirt false) .obst = some false ∧
    darfAnbieten tag0 (.landwirt true) .andere = some false ∧ darfAnbieten tag0 (.bewilligungZ2 true true) .andere = some true ∧
    darfAnbieten tag0 (.bewilligungZ2 false true) .obst = some false ∧ darfAnbieten tag0 (.bewilligungZ2 true false) .obst = some false := by
  decide +kernel

theorem baecker_ohne_beschraenkung :
    darfAnbieten tag0 (.baeckerFleischerLebensmittel true) .andere = some true ∧
    darfAnbieten tag0 (.baeckerFleischerLebensmittel false) .andere = some false ∧
    mitzufuehren tag0 (.baeckerFleischerLebensmittel true) = some .nichtsNachP53 ∧
    gemeindeDarfBeschraenken tag0 (.baeckerFleischerLebensmittel true) ⟨.ja, .nein, .nein, .nein⟩ = some .offen ∧
    darfAnbieten ⟨2015, 3, 26⟩ (.baeckerFleischerLebensmittel true) .andere = some true ∧
    darfAnbieten ⟨2015, 3, 26⟩ .anmeldungZ1 .obst = none ∧
    darfAnbieten ⟨2000, 8, 10⟩ (.baeckerFleischerLebensmittel true) .andere = none := by decide +kernel

theorem gemeinde_faelle :
    gemeindeDarfBeschraenken tag0 .anmeldungZ1 ⟨.ja, .nein, .nein, .nein⟩ = some .ja ∧
    gemeindeDarfBeschraenken tag0 (.bewilligungZ2 true true) ⟨.nein, .ja, .nein, .nein⟩ = some .ja ∧
    gemeindeDarfBeschraenken tag0 (.landwirt true) ⟨.nein, .nein, .ja, .nein⟩ = some .ja ∧
    gemeindeDarfBeschraenken tag0 .anmeldungZ1 ⟨.nein, .nein, .nein, .ja⟩ = some .ja ∧
    gemeindeDarfBeschraenken tag0 .anmeldungZ1 ⟨.nein, .nein, .nein, .nein⟩ = some .nein ∧
    gemeindeDarfBeschraenken tag0 .anmeldungZ1 ⟨.offen, .nein, .nein, .nein⟩ = some .offen := by decide +kernel

theorem nachweise :
    mitzufuehren tag0 .anmeldungZ1 = some .gisaVerstaendigung ∧ mitzufuehren tag0 (.bewilligungZ2 true true) = some .gemeindeLegitimation ∧
    mitzufuehren tag0 (.landwirt true) = some .nichtsNachP53 := by decide +kernel

def beispielKleiner : Bewilligungsvoraussetzungen :=
  { gewerbetreibender := true, kleinererUmfang := .ja, umsatzUeberSchwelle := .nein,
    personengesellschaftOhneNatuerlicheVollhafter := false, eigeneErzeugnisse := true,
    gemeindegebiet := true, antrag := true, kammerGehoert := true }

theorem bewilligung_faelle :
    bewilligungZuErteilen tag0 beispielKleiner = some .ja ∧
    bewilligungZuErteilen tag0 { beispielKleiner with umsatzUeberSchwelle := .ja, personengesellschaftOhneNatuerlicheVollhafter := true } = some .nein ∧
    bewilligungZuErteilen tag0 { beispielKleiner with umsatzUeberSchwelle := .ja } = some .offen ∧
    bewilligungZuErteilen tag0 { beispielKleiner with personengesellschaftOhneNatuerlicheVollhafter := true } = some .offen ∧
    bewilligungZuErteilen tag0 { beispielKleiner with umsatzUeberSchwelle := .offen } = some .offen ∧
    bewilligungZuErteilen tag0 { beispielKleiner with kleinererUmfang := .nein } = some .nein ∧
    bewilligungZuErteilen tag0 { beispielKleiner with kleinererUmfang := .offen } = some .offen ∧
    bewilligungZuErteilen tag0 { beispielKleiner with gewerbetreibender := false } = some .nein ∧
    bewilligungZuErteilen tag0 { beispielKleiner with eigeneErzeugnisse := false } = some .nein ∧
    bewilligungZuErteilen tag0 { beispielKleiner with gemeindegebiet := false } = some .nein ∧
    bewilligungZuErteilen tag0 { beispielKleiner with antrag := false } = some .nein ∧
    bewilligungZuErteilen tag0 { beispielKleiner with kammerGehoert := false } = some .nein ∧
    bewilligungZuErteilen ⟨2015, 3, 26⟩ beispielKleiner = none := by decide +kernel

/-- Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und nicht davor. -/
theorem fassungsgrenzen53 :
    (darfAnbieten ⟨2015, 3, 27⟩ .anmeldungZ1 .obst).isSome = true ∧
    (darfAnbieten ⟨2015, 3, 26⟩ .anmeldungZ1 .obst).isSome = false ∧
    (darfAnbieten ⟨2000, 8, 11⟩ (.baeckerFleischerLebensmittel true) .andere).isSome = true ∧
    (darfAnbieten ⟨2000, 8, 10⟩ (.baeckerFleischerLebensmittel true) .andere).isSome = false ∧
    (bewilligungZuErteilen ⟨2015, 3, 27⟩ beispielKleiner).isSome = true ∧
    (bewilligungZuErteilen ⟨2015, 3, 26⟩ beispielKleiner).isSome = false ∧
    (gemeindeDarfBeschraenken ⟨2015, 3, 27⟩ .anmeldungZ1 ⟨.ja, .ja, .ja, .ja⟩).isSome = true ∧
    (gemeindeDarfBeschraenken ⟨2015, 3, 26⟩ .anmeldungZ1 ⟨.ja, .ja, .ja, .ja⟩).isSome = false ∧
    (mitzufuehren ⟨2015, 3, 27⟩ .anmeldungZ1).isSome = true ∧
    (mitzufuehren ⟨2015, 3, 26⟩ .anmeldungZ1).isSome = false := by decide +kernel

theorem grundlage_je_anbieter :
    gemeindeGrundlage .anmeldungZ1 = .abs2 ∧ gemeindeGrundlage (.bewilligungZ2 true true) = .abs2 ∧
    gemeindeGrundlage (.landwirt true) = .abs2Sinngemaess ∧ gemeindeGrundlage (.baeckerFleischerLebensmittel true) = .nichtInP53 ∧
    gemeindeGrundlage .keiner = .nichtInP53 := by decide

end AustrianLawLean.GewO.Feilbieten53
