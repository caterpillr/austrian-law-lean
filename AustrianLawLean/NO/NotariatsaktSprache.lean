import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.NO.Beurkundung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Notariatsakt: fremde Sprache, Übersetzung, Dolmetscher (§§ 62 bis 65 NO)

Darf der Notariatsakt in einer fremden Sprache aufgenommen werden, wann braucht es eine Übersetzung oder einen Dolmetscher, und darf der Dolmetscher zugeschaltet sein?

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 62 (`NOR40244394`), § 62a (`NOR40114750`), § 63 (`NOR40263746`), § 64 (`NOR40015713`), § 65 (`NOR40072157`).

Zitate:
* **§ 62 NO:**
  * § 62 Abs 1 Satz 1: „Ein Notariatsakt darf in einer fremden Sprache nur dann aufgenommen werden, wenn die Parteien es ausdrücklich verlangen und wenn der Notar oder sein Substitut, der den Akt aufnimmt, als allgemein beeideter und gerichtlich zertifizierter Dolmetscher in der betreffenden Sprache bestellt ist oder an einer Universität ein Studium der Translationswissenschaft in der betreffenden Sprache mit einem Arbeitsaufwand von zumindest 120 ECTS-Anrechnungspunkten (§ 54 Abs. 2 Universitätsgesetz 2002) zurückgelegt und mit einem akademischen Grad abgeschlossen oder die Fachprüfung für Übersetzer bestanden hat.“
  * § 62 Abs 1 Satz 2: „Daß dies der Fall ist, muß im Akt ausdrücklich angeführt werden.“
  * § 62 Abs 2 Satz 1: „In einem solchen Falle hat der Notar oder sein Substitut, nachdem er die Willensmeinung der Parteien erforscht hat, den Act in der fremden Sprache aufzunehmen und demselben eine vollständige Uebersetzung in einer der Landessprachen seines Sprengels beizuheften oder in elektronischer Form beizufügen.“
  * § 62 Abs 2 Satz 2: „Die Übersetzung kann unterbleiben, wenn der fremdsprachige Notariatsakt vom Notar errichtet wird, alle Parteien darauf verzichten und die Übersetzung nicht von einem inländischen Gericht oder einer inländischen Behörde verlangt wird.“
* **§ 62a NO:**
  * § 62a Satz 1: „Auf Verlangen einer Partei kann auf den einzelnen Seiten eines Notariatsakts oder notariellen Protokolls dem von allen Parteien als verbindlich anerkannten Text eine von den Parteien gemeinsam vorgelegte fremdsprachige Übersetzung gegenübergestellt werden.“
  * § 62a Satz 2: „Die fremdsprachige Übersetzung hat dabei nicht die Kraft einer öffentlichen Urkunde.“
  * § 62a Satz 3: „Der Umstand der Gegenüberstellung ist am Beginn des deutschen und fremdsprachigen Urkundentexts in der jeweiligen Sprache hervorgehoben ersichtlich zu machen.“
* **§ 63 NO:**
  * § 63 Abs 1: „Ist eine der Parteien der Sprache nicht kundig, in welcher der Notariatsact aufgenommen wird, so muß der Verhandlung ein allgemein beeideter und gerichtlich zertifizierter Dolmetscher für die betreffende Sprache beigezogen werden, welcher zugleich alle Eigenschaften eines fähigen Actszeugen besitzen muß.“
  * § 63 Abs 1a Satz 1: „Kann der Verhandlung in angemessener Zeit kein Dolmetscher für die betreffende Sprache beigezogen werden, so kann die Dolmetschleistung unter Nutzung einer elektronischen Kommunikationsmöglichkeit erbracht werden.“
  * § 63 Abs 1a Satz 2: „§ 69b Abs. 3 ist anzuwenden.“
  * § 63 Abs 2 Satz 1: „Die Zuziehung eines Dolmetsches ist jedoch nicht nötig, wenn der Notar und die beiden Zeugen oder der statt der Zeugen einschreitende zweite Notar der Sprache der Partei kundig sind und wenn der die Verhandlung leitende Notar als allgemein beeideter und gerichtlich zertifizierter Dolmetscher bestellt ist oder wenn der Notar an einer Universität ein Studium der Translationswissenschaft in der betreffenden Sprache mit einem Arbeitsaufwand von zumindest 120 ECTS-Anrechnungspunkten (§ 54 Abs. 2 Universitätsgesetz 2002) zurückgelegt und mit einem akademischen Grad abgeschlossen oder die Fachprüfung für Übersetzer bestanden hat.“
  * § 63 Abs 2 Satz 2: „In einem solchen Falle können die Zeugen von der Anwesenheit bei der Vorlesung des Actes seinem ganzen Inhalte nach nicht ausgeschlossen werden, und es muß in dem Acte ausdrücklich angeführt werden, daß die obigen Voraussetzungen für die Aufnahme desselben ohne Zuziehung eines Dolmetsches vorhanden seien.“
* **§ 64 NO:**
  * § 64 Satz 1: „Muß im Sinne des ersten Absatzes des vorhergehenden Paragraphen ein Dolmetsch beigezogen werden, so hat der Notar die Willensmeinung der Partei durch den beigezogenen Dolmetsch zu erforschen, hiernach den Notariatsact in einer der Landessprachen abzufassen und den Aufsatz der Partei durch den Dolmetsch übersetzen zu lassen.“
  * § 64 Satz 2: „Auf Verlangen einer Partei ist durch den Dolmetsch eine Uebersetzung des Actes in die fremde Sprache der Partei zu verfassen und dem Notariatsacte beizuheften.“
* **§ 65 NO:**
  * § 65 Abs 1 Satz 1: „Ist nach Bestimmung des §.“
  * § 65 Abs 1 Satz 2: „56 die Beiziehung von Zeugen nothwendig und wollen die Parteien einen Zeugen beiziehen, welcher der Sprache einer der Parteien oder der Sprache nicht kundig ist, in welcher der Act aufgenommen werden soll, so muß der Verhandlung ein allgemein beeideter und gerichtlich zertifizierter Dolmetscher für die betreffende Sprache, welcher die Eigenschaften eines fähigen Actszeugen besitzt, beigezogen werden.“
  * § 65 Abs 2: „Dieser muß den Inhalt des Verhandelten dem Zeugen in Gegenwart der Parteien verständlich machen, und daß dieß geschehen, muß in dem Acte ausdrücklich angeführt werden.“
  * § 65 Abs 3: „Die Beiziehung eines Dolmetschers ist entbehrlich, wenn der Notar oder sein Substitut, der den Akt aufnimmt, über die für die Aufnahme eines Notariatsakts notwendige Berechtigung in Ansehung dieser Sprache verfügt (§ 62 Abs. 1) und sich keine der Parteien dagegen ausspricht. Abs. 2 ist sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚NO §63‘ (2 Treffer, beide gelesen samt Volltext 6 Ob 49/11s), ‚§62‘, ‚§62a‘, ‚§64‘, ‚§65‘ (0); Volltextsuche ‚Fernübersetzung Notariatsakt‘ (0 Treffer). Nicht abgefragt: VwGH, VfGH zu diesen Normen.

* § 63 Abs 1, OGH **RS0127130** (`ECLI:AT:OGH0002:2011:RS0127130`, 6Ob49/11s): »Die Frage, wann eine Person der Sprache des Notariatsakts „nicht kundig“ iSd § 63 Abs 1 NO ist, kann nicht generell beantwortet werden, sondern es kommt auf den konkreten Gegenstand des Notariatsakts an. Nach dem Schutzzweck des § 63 NO ist entscheidend, ob die betreffende Person der Vorlesung des Notariatsakts so weit folgen kann, dass ihr eine Genehmigung möglich ist.« Einordnung: Die Sprachkunde ist in `dolmetscherNoetig63` eine Wertung.
* § 63 Abs 1, OGH **RS0127131** (`ECLI:AT:OGH0002:2011:RS0127131`, 6Ob49/11s): »Der Gesetzeswortlaut von § 63 Abs 1 NO ist insoweit eindeutig, als er für die Notwendigkeit, einen Dolmetscher beizuziehen, auf keinerlei subjektiven Kriterien ex ante abstellt.« Einordnung: was der Notar erkennen konnte, ist keine Eingabe.

## Spannungen

**Wortlautfragen:**
* § 62 Abs 2 erlaubt, die Übersetzung wegzulassen, wenn der Akt ‚vom Notar‘ errichtet wird; § 62 Abs 1 nennt daneben den Substituten. Das Modell liest den Substituten nicht mit.
* § 63 Abs 2 nennt für das Entfallen des Dolmetschers die ‚beiden Zeugen oder‘ den zweiten Notar; er verlangt zusätzlich die Qualifikation des leitenden Notars.

## Befunde

* **Fremde Sprache** nur auf ausdrückliches Verlangen der Parteien, mit qualifiziertem Notar und mit Vermerk im Akt (`no_fremdsprache_beispiele`).
* **Dolmetscher für einen Zeugen:** nicht nötig, wenn der Notar die Sprache darf und keine Partei widerspricht; verboten ist er nicht (`no_dolmetscher_beispiele`).
* **Übersetzung** kann nur unterbleiben, wenn alle drei Voraussetzungen zusammentreffen (`no_uebersetzung_nur_kumulativ`).
* **Fernübersetzung** seit 1. August 2024, wenn kein Dolmetscher in angemessener Zeit beigezogen werden kann, mit den Regeln der Zweiweg-Verbindung (`no_fernuebersetzung_beispiele`).

## Annahmen

* Ob jemand der Sprache kundig ist, ob ein Dolmetscher in angemessener Zeit beigezogen werden kann, ist Wertung. Die Funktionen gelten ab den Fassungen: § 62 ab 1. 7. 2022, § 62a ab 1. 1. 2010, § 63 Abs 1 und 2 ab 1. 7. 2022, Abs 1a ab 1. 8. 2024, § 64 ab 1871, § 65 ab 1. 1. 2006; davor `none` beziehungsweise bei Abs 1a ‚Bestimmung nicht in Kraft‘.

## Nicht modelliert

* @nicht-modelliert p65/abs1/satz1: Nur der erste Satzteil (‚Ist nach Bestimmung des §.‘); die Regel steht in Satz 2 und ist in `dolmetscherFuerZeugen65` gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62 bis 65 NO (Akt in fremder Sprache, Übersetzung, Gegenüberstellung, Dolmetscher, Fernübersetzung), OGH RS0127130, RS0127131 | `no_fremdsprache_beispiele`, `no_uebersetzung_nur_kumulativ`, `no_dolmetscher_beispiele`, `no_fernuebersetzung_beispiele`

namespace AustrianLawLean.NO.NotariatsaktSprache

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-- Die Qualifikation für eine Sprache (§ 62 Abs 1, § 63 Abs 2, § 78 Abs 1). -/
structure Qualifikation where
  /-- Als allgemein beeideter und gerichtlich zertifizierter Dolmetscher bestellt. -/
  gerichtsdolmetscher : Bool
  /-- ECTS-Anrechnungspunkte des abgeschlossenen Studiums der Translationswissenschaft in der Sprache; `0`: keines. -/
  ectsTranslation : Nat
  /-- Mit einem akademischen Grad abgeschlossen. -/
  akademischerGrad : Bool
  uebersetzerFachpruefung : Bool
  deriving DecidableEq, Repr

/-- Genügt die Qualifikation: Gerichtsdolmetscher, oder Studium mit mindestens 120 ECTS-Punkten und akademischem Grad, oder Fachprüfung für Übersetzer. -/
def Qualifikation.genuegt (q : Qualifikation) : Bool :=
  q.gerichtsdolmetscher || (decide (120 ≤ q.ectsTranslation) && q.akademischerGrad) || q.uebersetzerFachpruefung

/-- **§ 62 Abs 1:** Ist der Akt in der fremden Sprache gehörig aufgenommen? Nur, wenn die Parteien es ausdrücklich verlangen, der aufnehmende Notar oder Substitut qualifiziert ist **und** das im Akt angeführt wird.
    * @key p62/abs1/satz1
    * @key p62/abs1/satz2 -/
def fremdspracheZulaessig62 (stichtag : Datum) (ausdruecklichVerlangt : Bool) (q : Qualifikation) (imAktAngefuehrt : Bool) : Option Ausgang :=
  abFassung ⟨2022, 7, 1⟩ stichtag (if ausdruecklichVerlangt && q.genuegt && imAktAngefuehrt then .besteht else .ausgeschlossen)

/-- **§ 62 Abs 2:** Darf die Übersetzung in eine Landessprache unterbleiben? Nur, wenn der Akt vom Notar errichtet wird **und** alle Parteien darauf verzichten **und** kein inländisches Gericht und keine inländische Behörde sie verlangt.
    * @key p62/abs2/satz1
    * @key p62/abs2/satz2 -/
def uebersetzungEntbehrlich62 (stichtag : Datum) (vomNotarErrichtet alleVerzichten behoerdeVerlangt : Bool) : Option Ausgang :=
  abFassung ⟨2022, 7, 1⟩ stichtag (if vomNotarErrichtet && alleVerzichten && !behoerdeVerlangt then .besteht else .ausgeschlossen)

/-- Was eine Gegenüberstellung einer Übersetzung auf den Seiten des Akts bedeutet. -/
structure Gegenueberstellung62a where
  zulaessig : Ausgang
  /-- Hat die Übersetzung die Kraft einer öffentlichen Urkunde? -/
  oeffentlicheUrkunde : Ausgang
  /-- Ersichtlich zu machen am Beginn beider Texte in der jeweiligen Sprache. -/
  hervorhebenNoetig : Bool
  deriving DecidableEq, Repr

/-- **§ 62a:** Auf Verlangen einer Partei kann eine von den Parteien gemeinsam vorgelegte fremdsprachige Übersetzung dem von allen Parteien als verbindlich anerkannten Text gegenübergestellt werden; sie ist keine öffentliche Urkunde. Fehlt eines davon, sagt der Paragraph nichts.
    * @key p62a/t1/satz1
    * @key p62a/t1/satz2
    * @key p62a/t1/satz3 -/
def gegenueberstellung62a (stichtag : Datum) (verlangtVonPartei gemeinsamVorgelegt textVonAllenAlsVerbindlichAnerkannt : Bool) : Option Gegenueberstellung62a :=
  abFassung ⟨2010, 1, 1⟩ stichtag
    (if verlangtVonPartei && gemeinsamVorgelegt && textVonAllenAlsVerbindlichAnerkannt then ⟨.besteht, .ausgeschlossen, true⟩ else ⟨.nichtGeregelt, .nichtGeregelt, false⟩)

/-! ## § 63: Dolmetscher -/

/-- Kann der Notar den Dolmetscher nach § 63 Abs 2 entbehren? -/
structure Verzicht63 where
  notarKundig : Bool
  /-- Beide Zeugen oder der statt ihrer einschreitende zweite Notar sind der Sprache kundig. -/
  zeugenOderZweiterNotarKundig : Bool
  /-- Qualifikation des leitenden Notars. -/
  leitung : Qualifikation
  deriving DecidableEq, Repr

/-- **§ 63 Abs 2:** Ist der Dolmetscher unnötig? Nur bei Kenntnis aller und Qualifikation des leitenden Notars; dann dürfen die Zeugen nicht vom Vorlesen ausgeschlossen werden und die Voraussetzungen sind im Akt anzuführen.
    Dass die Zeugen dann nicht vom Vorlesen ausgeschlossen werden dürfen, rechnet `ausschlussVomVorlesen58`, die Anführung `verletzt54bis65`.
    * @key p63/abs2/satz1 -/
def dolmetscherEntbehrlich63 (stichtag : Datum) (v : Verzicht63) : Option Bool :=
  abFassung ⟨2022, 7, 1⟩ stichtag (v.notarKundig && v.zeugenOderZweiterNotarKundig && v.leitung.genuegt)

/-- **§ 63 Abs 1 und 2:** Muss ein Dolmetscher beigezogen werden? Wenn eine Partei der Sprache des Akts nicht kundig ist (Wertung nach RS0127130, objektiv nach RS0127131), außer der Verzicht nach Abs 2 greift. Der Dolmetscher muss die Eigenschaften eines fähigen Aktszeugen besitzen.
    * @key p63/abs1 -/
def dolmetscherNoetig63 (stichtag : Datum) (parteiKundig : Wertung) (v : Verzicht63) : Option Wertung :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (Wertung.und (Wertung.nicht parteiKundig) (Wertung.ofBool (!(v.notarKundig && v.zeugenOderZweiterNotarKundig && v.leitung.genuegt))))

/-- **§ 63 Abs 1:** Taugt der Dolmetscher? Allgemein beeidet und gerichtlich zertifiziert und zugleich mit allen Eigenschaften eines fähigen Aktszeugen (§ 57). -/
def dolmetscherTauglich63 (stichtag : Datum) (gerichtsdolmetscher : Bool) (z : AustrianLawLean.NO.Beurkundung.Zeuge) : Option Bool :=
  abFassung ⟨2022, 7, 1⟩ stichtag (gerichtsdolmetscher && AustrianLawLean.NO.Beurkundung.geeignet z)

/-- Die elektronische Dolmetschleistung nach § 63 Abs 1a. -/
inductive Fernuebersetzung where
  /-- Die Bestimmung gibt es an diesem Tag nicht. -/
  | nichtInKraft
  /-- Zulässig; § 69b Abs 3 (ununterbrochene Verbindung in Echtzeit) ist anzuwenden. -/
  | zulaessigMitVerbindung
  /-- Ein Dolmetscher kann in angemessener Zeit beigezogen werden: Abs 1a erlaubt die Fernübersetzung nicht. -/
  | nichtDurchDiese
  | offen
  deriving DecidableEq, Repr

/-- **§ 63 Abs 1a:** Darf die Dolmetschleistung über eine elektronische Kommunikationsmöglichkeit erbracht werden? Wenn kein Dolmetscher für die Sprache in angemessener Zeit beigezogen werden kann.
    * @key p63/abs1a/satz1
    * @key p63/abs1a/satz2 -/
def fernuebersetzung63 (stichtag : Datum) (inAngemessenerZeitVerfuegbar : Wertung) : Fernuebersetzung :=
  if Datum.lt stichtag ⟨2024, 8, 1⟩ then .nichtInKraft
  else match inAngemessenerZeitVerfuegbar with
    | .ja => .nichtDurchDiese
    | .nein => .zulaessigMitVerbindung
    | .offen => .offen

/-! ## §§ 64, 65: Ablauf mit Dolmetscher -/

/-- Die Schritte bei beigezogenem Dolmetscher (§ 64). -/
inductive Schritt64 where
  | willenDurchDolmetschErforschen
  | aktInLandesspracheAbfassen
  | aufsatzUebersetzenLassen
  /-- Nur auf Verlangen einer Partei: schriftliche Übersetzung, dem Akt beigeheftet. -/
  | uebersetzungBeiheften
  deriving DecidableEq, Repr

/-- **§ 64:** Die Schritte, wenn nach § 63 Abs 1 ein Dolmetscher beigezogen werden muss.
    * @key p64/t1/satz1
    * @key p64/t1/satz2 -/
def schritte64 (stichtag : Datum) (dolmetschMussBeigezogenWerden uebersetzungVerlangt : Bool) : Option (List Schritt64) :=
  abFassung ⟨1871, 9, 14⟩ stichtag
    (if !dolmetschMussBeigezogenWerden then []
     else [.willenDurchDolmetschErforschen, .aktInLandesspracheAbfassen, .aufsatzUebersetzenLassen] ++ (if uebersetzungVerlangt then [.uebersetzungBeiheften] else []))

/-- Die Lage nach § 65. -/
structure Zeugenlage65 where
  /-- Nach § 56 sind Zeugen notwendig. -/
  zeugenNotwendig : Bool
  /-- Die Parteien wollen einen Zeugen beiziehen, der der Sprache einer Partei oder der Sprache des Akts nicht kundig ist. -/
  sprachunkundigerZeugeGewuenscht : Bool
  /-- Der aufnehmende Notar oder Substitut hat die Berechtigung nach § 62 Abs 1 für diese Sprache. -/
  notarQualifiziert : Qualifikation
  /-- Eine Partei spricht sich dagegen aus. -/
  parteiDagegen : Bool
  deriving DecidableEq, Repr

/-- Ob für den Zeugen ein Dolmetscher beizuziehen ist. ‚Entbehrlich‘ heißt nicht verboten. -/
inductive DolmetschPflicht65 where
  | noetig
  | entbehrlich
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 65 Abs 1 und 3:** Muss für den Zeugen ein Dolmetscher beigezogen werden? Entbehrlich, wenn der Notar berechtigt ist und keine Partei sich dagegen ausspricht.
    * @key p65/abs1/satz2
    * @key p65/abs3 -/
def dolmetscherFuerZeugen65 (stichtag : Datum) (l : Zeugenlage65) : Option DolmetschPflicht65 :=
  abFassung ⟨2006, 1, 1⟩ stichtag
    (if !(l.zeugenNotwendig && l.sprachunkundigerZeugeGewuenscht) then .nichtGeregelt
     else if l.notarQualifiziert.genuegt && !l.parteiDagegen then .entbehrlich
     else .noetig)

/-- **§ 65 Abs 2 (nach Abs 3 sinngemäß auch ohne Dolmetscher):** Wurde der Inhalt dem Zeugen in Gegenwart der Parteien verständlich gemacht und das im Akt angeführt?
    * @key p65/abs2 -/
def verstaendlichmachung65 (stichtag : Datum) (verstaendlichInGegenwartDerParteien imAktAngefuehrt : Bool) : Option Bool :=
  abFassung ⟨2006, 1, 1⟩ stichtag (verstaendlichInGegenwartDerParteien && imAktAngefuehrt)

/-! ## Beispiele -/

def gerichtsdolmetsch : Qualifikation := ⟨true, 0, false, false⟩
def keineQualifikation : Qualifikation := ⟨false, 0, false, false⟩
def musterVerzicht63 : Verzicht63 := ⟨true, true, gerichtsdolmetsch⟩

theorem no_fremdsprache_beispiele :
    fremdspracheZulaessig62 ⟨2026, 12, 24⟩ true gerichtsdolmetsch true = some .besteht ∧ fremdspracheZulaessig62 ⟨2026, 12, 24⟩ false gerichtsdolmetsch true = some .ausgeschlossen ∧
    fremdspracheZulaessig62 ⟨2026, 12, 24⟩ true keineQualifikation true = some .ausgeschlossen ∧ fremdspracheZulaessig62 ⟨2026, 12, 24⟩ true ⟨false, 120, true, false⟩ true = some .besteht ∧
    fremdspracheZulaessig62 ⟨2026, 12, 24⟩ true ⟨false, 119, true, false⟩ true = some .ausgeschlossen ∧ fremdspracheZulaessig62 ⟨2026, 12, 24⟩ true ⟨false, 120, false, false⟩ true = some .ausgeschlossen ∧
    fremdspracheZulaessig62 ⟨2026, 12, 24⟩ true ⟨false, 0, false, true⟩ true = some .besteht ∧ fremdspracheZulaessig62 ⟨2022, 6, 30⟩ true gerichtsdolmetsch true = none ∧ fremdspracheZulaessig62 ⟨2022, 7, 1⟩ true gerichtsdolmetsch true = some .besteht ∧
    fremdspracheZulaessig62 ⟨2026, 12, 24⟩ true gerichtsdolmetsch false = some .ausgeschlossen ∧
    gegenueberstellung62a ⟨2026, 12, 24⟩ true true true = some ⟨.besteht, .ausgeschlossen, true⟩ ∧ gegenueberstellung62a ⟨2026, 12, 24⟩ false true true = some ⟨.nichtGeregelt, .nichtGeregelt, false⟩ ∧
    gegenueberstellung62a ⟨2026, 12, 24⟩ true false true = some ⟨.nichtGeregelt, .nichtGeregelt, false⟩ ∧ gegenueberstellung62a ⟨2009, 12, 31⟩ true true true = none ∧ gegenueberstellung62a ⟨2026, 12, 24⟩ true true false = some ⟨.nichtGeregelt, .nichtGeregelt, false⟩ ∧ gegenueberstellung62a ⟨2010, 1, 1⟩ true true true = some ⟨.besteht, .ausgeschlossen, true⟩ := by decide

theorem no_uebersetzung_nur_kumulativ :
    uebersetzungEntbehrlich62 ⟨2026, 12, 24⟩ true true false = some .besteht ∧ uebersetzungEntbehrlich62 ⟨2026, 12, 24⟩ false true false = some .ausgeschlossen ∧
    uebersetzungEntbehrlich62 ⟨2026, 12, 24⟩ true false false = some .ausgeschlossen ∧ uebersetzungEntbehrlich62 ⟨2026, 12, 24⟩ true true true = some .ausgeschlossen ∧
    uebersetzungEntbehrlich62 ⟨2022, 6, 30⟩ true true false = none ∧ uebersetzungEntbehrlich62 ⟨2022, 7, 1⟩ true true false = some .besteht := by decide

theorem no_dolmetscher_beispiele :
    dolmetscherNoetig63 ⟨2026, 12, 24⟩ .nein ⟨false, true, gerichtsdolmetsch⟩ = some .ja ∧ dolmetscherNoetig63 ⟨2026, 12, 24⟩ .ja ⟨false, false, keineQualifikation⟩ = some .nein ∧
    dolmetscherNoetig63 ⟨2026, 12, 24⟩ .offen ⟨false, false, keineQualifikation⟩ = some .offen ∧ dolmetscherNoetig63 ⟨2026, 12, 24⟩ .nein musterVerzicht63 = some .nein ∧
    dolmetscherNoetig63 ⟨2026, 12, 24⟩ .nein { musterVerzicht63 with notarKundig := false } = some .ja ∧ dolmetscherNoetig63 ⟨2026, 12, 24⟩ .nein { musterVerzicht63 with zeugenOderZweiterNotarKundig := false } = some .ja ∧
    dolmetscherNoetig63 ⟨2026, 12, 24⟩ .nein { musterVerzicht63 with leitung := keineQualifikation } = some .ja ∧ dolmetscherNoetig63 ⟨2022, 6, 30⟩ .nein musterVerzicht63 = none ∧ dolmetscherNoetig63 ⟨2022, 7, 1⟩ .nein musterVerzicht63 = some .nein ∧
    dolmetscherEntbehrlich63 ⟨2026, 12, 24⟩ musterVerzicht63 = some true ∧ dolmetscherEntbehrlich63 ⟨2026, 12, 24⟩ { musterVerzicht63 with leitung := keineQualifikation } = some false ∧
    dolmetscherEntbehrlich63 ⟨2022, 6, 30⟩ musterVerzicht63 = none ∧ dolmetscherEntbehrlich63 ⟨2022, 7, 1⟩ musterVerzicht63 = some true ∧
    dolmetscherTauglich63 ⟨2026, 12, 24⟩ true ⟨40, true, true, true, false, false⟩ = some true ∧ dolmetscherTauglich63 ⟨2026, 12, 24⟩ false ⟨40, true, true, true, false, false⟩ = some false ∧
    dolmetscherTauglich63 ⟨2026, 12, 24⟩ true ⟨40, true, true, true, true, false⟩ = some false ∧ dolmetscherTauglich63 ⟨2022, 6, 30⟩ true ⟨40, true, true, true, false, false⟩ = none ∧ dolmetscherTauglich63 ⟨2022, 7, 1⟩ true ⟨40, true, true, true, false, false⟩ = some true ∧
    schritte64 ⟨2026, 12, 24⟩ true false = some [.willenDurchDolmetschErforschen, .aktInLandesspracheAbfassen, .aufsatzUebersetzenLassen] ∧
    schritte64 ⟨2026, 12, 24⟩ true true = some [.willenDurchDolmetschErforschen, .aktInLandesspracheAbfassen, .aufsatzUebersetzenLassen, .uebersetzungBeiheften] ∧
    schritte64 ⟨2026, 12, 24⟩ false true = some [] ∧ schritte64 ⟨1871, 9, 13⟩ true true = none ∧
    dolmetscherFuerZeugen65 ⟨2026, 12, 24⟩ ⟨true, true, keineQualifikation, false⟩ = some .noetig ∧ dolmetscherFuerZeugen65 ⟨2026, 12, 24⟩ ⟨true, true, gerichtsdolmetsch, false⟩ = some .entbehrlich ∧
    dolmetscherFuerZeugen65 ⟨2026, 12, 24⟩ ⟨true, true, gerichtsdolmetsch, true⟩ = some .noetig ∧ dolmetscherFuerZeugen65 ⟨2026, 12, 24⟩ ⟨false, true, keineQualifikation, false⟩ = some .nichtGeregelt ∧
    dolmetscherFuerZeugen65 ⟨2026, 12, 24⟩ ⟨true, false, keineQualifikation, false⟩ = some .nichtGeregelt ∧ dolmetscherFuerZeugen65 ⟨2005, 12, 31⟩ ⟨true, true, keineQualifikation, false⟩ = none ∧ dolmetscherFuerZeugen65 ⟨2006, 1, 1⟩ ⟨true, true, keineQualifikation, false⟩ = some .noetig ∧
    verstaendlichmachung65 ⟨2026, 12, 24⟩ true true = some true ∧ verstaendlichmachung65 ⟨2026, 12, 24⟩ false true = some false ∧ verstaendlichmachung65 ⟨2026, 12, 24⟩ true false = some false ∧
    verstaendlichmachung65 ⟨2005, 12, 31⟩ true true = none ∧ verstaendlichmachung65 ⟨2006, 1, 1⟩ true true = some true := by decide

theorem no_fernuebersetzung_beispiele :
    fernuebersetzung63 ⟨2026, 12, 24⟩ .nein = .zulaessigMitVerbindung ∧ fernuebersetzung63 ⟨2026, 12, 24⟩ .ja = .nichtDurchDiese ∧ fernuebersetzung63 ⟨2026, 12, 24⟩ .offen = .offen ∧
    fernuebersetzung63 ⟨2024, 7, 31⟩ .nein = .nichtInKraft ∧ fernuebersetzung63 ⟨2024, 8, 1⟩ .nein = .zulaessigMitVerbindung := by decide

/-! Am ersten Tag der jeweiligen Fassung wird schon geantwortet. -/

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn1_NotariatsaktSprache :
    schritte64 ⟨1871, 9, 14⟩ true false = some [.willenDurchDolmetschErforschen, .aktInLandesspracheAbfassen, .aufsatzUebersetzenLassen] := by decide

end AustrianLawLean.NO.NotariatsaktSprache
