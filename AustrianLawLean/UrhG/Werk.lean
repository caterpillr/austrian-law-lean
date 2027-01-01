import AustrianLawLean.Grundlagen.Wertung

/-!
# Werk, Werkarten, Urheber und Urheberschaftsvermutung (§§ 1 bis 4, 10, 12 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 1 (`NOR12024402`), § 2 (`NOR12036601`),
§ 3 (`NOR12038391`), § 4 (`NOR12024405`), § 10 (`NOR12024411`), § 12 (`NOR40041607`).

§ 0 des Gesetzes enthält nur Titel und Fundstellen und keinen Normtext.

Zitate:
* **§ 1 Abs 1 UrhG:** „Werke im Sinne dieses Gesetzes sind eigentümliche geistige Schöpfungen auf den
  Gebieten der Literatur, der Tonkunst, der bildenden Künste und der Filmkunst.“
* **§ 1 Abs 2 UrhG:** „Ein Werk genießt als Ganzes und in seinen Teilen urheberrechtlichen Schutz nach
  den Vorschriften dieses Gesetzes.“
* **§ 2 Z 3 UrhG:** „Werke wissenschaftlicher oder belehrender Art, die in bildlichen Darstellungen in der Fläche oder im Raume bestehen, sofern sie nicht zu den
  Werken der bildenden Künste zählen.“
* **§ 3 Abs 1 UrhG:** „Zu den Werken der bildenden Künste im Sinne dieses Gesetzes gehören auch die
  Werke der Lichtbildkunst (Lichtbildwerke), der Baukunst und der angewandten Kunst (des
  Kunstgewerbes).“
* **§ 4 UrhG:** „Unter Werken der Filmkunst (Filmwerke) versteht dieses Gesetz Laufbildwerke“.
* **§ 10 Abs 1 UrhG:** „Urheber eines Werkes ist, wer es geschaffen hat.“
* **§ 10 Abs 2 UrhG:** „In diesem Gesetz umfaßt der Ausdruck „Urheber“, wenn sich nicht aus dem
  Hinweis auf die Bestimmung des Absatzes 1 das Gegenteil ergibt, außer dem Schöpfer des Werkes auch
  die Personen, auf die das Urheberrecht nach seinem Tode übergegangen ist.“
* **§ 12 Abs 1 UrhG:** „Wer auf den Vervielfältigungsstücken eines erschienenen Werkes oder auf einem
  Urstück eines Werkes der bildenden Künste in der üblichen Weise als Urheber bezeichnet wird, gilt
  bis zum Beweis des Gegenteils als Urheber (§ 10, Absatz 1) des Werkes, wenn die Bezeichnung in der
  Angabe seines wahren Namens oder eines von ihm bekanntermaßen gebrauchten Decknamens oder - bei
  Werken der bildenden Künste - in einem solchen Künstlerzeichen besteht.“
* **§ 12 Abs 2 UrhG:** „Dasselbe gilt von dem, der bei einem öffentlichen Vortrag, einer öffentlichen Aufführung oder Vorführung, bei einer Rundfunksendung oder
  öffentlichen Zurverfügungstellung des Werkes auf die im Absatz 1 angegebene Art als Urheber bezeichnet wird, wenn nicht die im Absatz 1 aufgestellte Vermutung
  der Urheberschaft für einen anderen spricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §1" --gericht Justiz` (100 Rechtssätze, die ersten zehn geladen; ebenso §§ 2 bis 4, 10, 12):
* **RS0115496** (4 Ob 140/01v): »Für die Beurteilung, ob eine eigentümliche geistige Schöpfung vorliegt, ist nach ständiger Rechtsprechung allein die individuelle Eigenart maßgebend. Eine Leistung ist individuell eigenartig, wenn sie sich vom Alltäglichen, Landläufigen, üblicherweise Hervorgebrachten abhebt.« Das ist der Maßstab für die Wertung `eigentuemlich`; die
  Schwelle selbst legt das Modul nicht fest.
* **RS0076367:** »Auf dem Gebiet der bildenden Kunst muss die schöpferische Gestaltung begrifflich mit einem gewissen Maß an Originalität verbunden sein; hier ist eine entsprechende Werkhöhe erforderlich, also eine Gestalt gewordene Idee, die den Stempel der persönlichen Eigenart ihres Schöpfers trägt oder sich zumindest durch eine persönliche Note von anderen Erzeugnissen ähnlicher Art abhebt.« (siehe Spannungen).
* **RS0076587:** Die konkrete Ausgestaltung eines menschlichen Erzeugnisses, aus der sich erst sein
  Werkcharakter ergibt, hat als Tatfrage zu behaupten und zu beweisen (bescheinigen), wer für ein
  bestimmtes Erzeugnis urheberrechtlichen Schutz in Anspruch nimmt. (Anwendung im Modell: Wer Schutz
  beansprucht, muss die Eigentümlichkeit belegen.)
* **RS0115740** (4 Ob 179/01d): Ein Foto ist ein Lichtbildwerk, wenn es eigene geistige Schöpfung ist, ohne dass es eines besonderen Maßes an Originalität bedarf.
* **4 Ob 105/11m**, Punkt 1 (Volltext): Nur ein Erzeugnis menschlichen Geistes kann geschützt sein; werden Werke ohne das Eingreifen eines gestaltenden Menschen nur vom Computer geschaffen, liegt kein urheberrechtlich schützbares Werk vor. Dient die Maschine dem Menschen als Werkzeug, schließt das ein Werk nicht aus. `pruefe` rechnet das mit der Eingabe `gestaltenderMensch`; wie viel Gestalten genügt, bleibt Wertung.
* **RS0076658** (4 Ob 127/91 u. a.): »Da § 1 Abs 1 UrhG eine "eigentümliche geistige Schöpfung" voraussetzt und juristische Personen keine das Urheberrecht begründende geistige Tätigkeit entfalten können, kommt als Urheber immer nur eine physische Person in Betracht;«
  `kannOriginaerUrheberSein` übernimmt das. Dass auch eine Maschine nicht Urheberin ist, folgt aus „nur eine physische Person“.
* **RS0076747** (4 Ob 92/94): Die Vermutung des § 12 setzt ein Werk voraus und gilt nur für die Urheberschaft, nicht für die Schutzfähigkeit (Annahme in `vermutung`).
* **RS0129243** (Sportübertragung als Filmwerk) und **RS0119149** (Computerspiel als Filmwerk) stützen `filmwerk`, ohne dort eine Schwelle festzulegen.

## Spannungen

### Werkhöhe bei Werken der bildenden Künste
**Art:** Unionsrecht.
**Wortlaut:** § 1 Abs 1 verlangt eine eigentümliche geistige Schöpfung, ohne eine Stufe je Werkart.
**Rechtsprechung:** RS0076367 verlangt für die bildenden Künste eine Werkhöhe. Der EuGH C-683/17 (Cofemel, Tenor) steht einer nationalen Vorschrift entgegen, nach der
Modelle (dort Bekleidung) geschützt sind, weil sie über den Gebrauchszweck hinaus einen ästhetisch markanten Effekt hervorrufen.
**Modell:** `eigentuemlich` ist eine Eingabe; ob RS0076367 neben dem Unionsbegriff ein zusätzliches Erfordernis bedeutet, entscheidet es nicht.

## Befunde

* **Eigentümlichkeit und Mensch entscheiden (`werk_gdw`):** Ein Erzeugnis ist genau dann ein Werk, wenn es auf einem der vier Gebiete liegt, ein Mensch
  gestaltet hat und die eigentümliche geistige Schöpfung bejaht wird. Ist eines davon offen und keines verneint, ist auch das Ergebnis offen.
* **Nicht „kein Schutz“, sondern „kein Werkschutz“ (`Werkschutz`):** Ein Foto ohne Eigentümlichkeit ist
  kein Werk, aber meist ein Lichtbild nach § 74 UrhG; das Modell trennt die Ergebnisse
  `keinWerkNichtEigentuemlich` und `keinWerkAnderesGebiet`.
* **Vermutung ist widerlegbar (`vermutung_widerlegbar`):** Die Bezeichnung als Urheber begründet nur
  eine Vermutung; mit Gegenbeweis fällt sie.

## Nicht modelliert

* Wann ein Erzeugnis eigentümlich ist (Wertung), Computerprogramme und Datenbankwerke (§§ 40a ff, anderes Paket), Werke zweiter Hand (§ 5, Modul
  `AustrianLawLean.UrhG.FreieWerke`). Wie viel eigenes Gestalten beim Einsatz von Software oder KI genügt (Wertung).
* @nicht-modelliert 10001848/p2/t1/satz1: Einleitungssatz zur Aufzählung; die Nummern stehen in `istLiteraturwerk` und `darstellungswerk`.
* @nicht-modelliert 10001848/p1/abs2: Schutz „als Ganzes und in seinen Teilen“; ob ein Teil selbst eigentümlich ist, ist die Wertung zum Teil (RS0076512).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1–4, 10, 12 UrhG, OGH RS0115496, RS0076587, RS0076658, 4 Ob 105/11m, EuGH C-683/17 | `werk_gdw`, `nicht_eigentuemlich_kein_werk`, `urhg_maschine_und_firma_nicht_urheber`, `vermutung_widerlegbar`

namespace AustrianLawLean.UrhG.Werk

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht ja nein offen)

/-- Die Gebiete des § 1 Abs 1 UrhG sowie „etwas anderes“ (kein Gebiet des § 1 Abs 1). -/
inductive Gebiet where
  | literatur
  | tonkunst
  | bildendeKuenste
  | filmkunst
  | anderes
  deriving DecidableEq, Repr

/-- Ein Erzeugnis. `gestaltenderMensch`: Hat ein Mensch gestaltend eingegriffen (4 Ob 105/11m Punkt 1; eine Maschine als Werkzeug schadet nicht)? `eigentuemlich`
    ist der unbestimmte Rechtsbegriff „eigentümliche geistige Schöpfung“ (§ 1 Abs 1). -/
structure Erzeugnis where
  gebiet : Gebiet
  gestaltenderMensch : Wertung
  eigentuemlich : Wertung
  deriving DecidableEq, Repr

/-- Ergebnis der Werkprüfung. „Kein Werk“ heißt nicht „kein Schutz“ (andere Schutzrechte, etwa § 74
    UrhG, bleiben möglich). -/
inductive Werkschutz where
  /-- Werk nach § 1 Abs 1 UrhG: Schutz als Ganzes und in seinen Teilen (§ 1 Abs 2). -/
  | werk
  /-- Auf einem Gebiet des § 1 Abs 1, aber nicht eigentümlich. -/
  | keinWerkNichtEigentuemlich
  /-- Ohne gestaltenden Menschen geschaffen (4 Ob 105/11m Punkt 1). -/
  | keinWerkOhneGestaltendenMenschen
  /-- Kein Gebiet des § 1 Abs 1. -/
  | keinWerkAnderesGebiet
  /-- Das menschliche Gestalten oder die Eigentümlichkeit ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1 Abs 1 UrhG: ein Werk ist eine eigentümliche geistige Schöpfung auf einem der vier Gebiete.
    @key 10001848/p1/abs1 -/
def pruefe (e : Erzeugnis) : Werkschutz :=
  match e.gebiet with
  | .anderes => .keinWerkAnderesGebiet
  | _ =>
    match e.gestaltenderMensch, e.eigentuemlich with
    | .nein, _ => .keinWerkOhneGestaltendenMenschen
    | _, .nein => .keinWerkNichtEigentuemlich
    | .ja, .ja => .werk
    | _, _ => .offen

/-- Ist es ein Werk nach § 1 Abs 1? -/
def istWerk (e : Erzeugnis) : Wertung :=
  match pruefe e with
  | .werk => ja
  | .offen => offen
  | _ => nein

/-- Ein Werk ist es genau dann, wenn ein Gebiet des § 1 Abs 1 vorliegt, ein Mensch gestaltet hat und die Eigentümlichkeit bejaht wird. -/
theorem werk_gdw (e : Erzeugnis) :
    pruefe e = .werk ↔ e.gebiet ≠ .anderes ∧ e.gestaltenderMensch = ja ∧ e.eigentuemlich = ja := by
  cases e with
  | mk g m b => cases g <;> cases m <;> cases b <;> simp [pruefe]

/-- Ohne Eigentümlichkeit nie ein Werk, gleich auf welchem Gebiet. -/
theorem nicht_eigentuemlich_kein_werk (g : Gebiet) (m : Wertung) :
    istWerk { gebiet := g, gestaltenderMensch := m, eigentuemlich := nein } = nein := by
  cases g <;> cases m <;> rfl

/-- 4 Ob 105/11m Punkt 1: Ohne gestaltenden Menschen nie ein Werk, gleich auf welchem Gebiet und wie eigenartig das Erzeugnis wirkt. -/
theorem urhg_ohne_menschen_kein_werk (g : Gebiet) (b : Wertung) :
    istWerk { gebiet := g, gestaltenderMensch := nein, eigentuemlich := b } = nein := by
  cases g <;> cases b <;> rfl

/-- Nicht-Leerheit: jeder Ausgang kommt vor. Ein Roman (Literatur, eigentümlich) ist ein Werk; ein
    Foto einer Speisekarte ohne Eigentümlichkeit auf dem Gebiet der bildenden Künste nicht; ein
    Algorithmus als bloße Idee liegt auf keinem Gebiet. -/
theorem urhg_werk_beispiele :
    pruefe { gebiet := .literatur, gestaltenderMensch := ja, eigentuemlich := ja } = .werk ∧
    pruefe { gebiet := .bildendeKuenste, gestaltenderMensch := ja, eigentuemlich := nein } = .keinWerkNichtEigentuemlich ∧
    pruefe { gebiet := .anderes, gestaltenderMensch := ja, eigentuemlich := ja } = .keinWerkAnderesGebiet ∧
    pruefe { gebiet := .literatur, gestaltenderMensch := nein, eigentuemlich := ja } = .keinWerkOhneGestaltendenMenschen ∧
    pruefe { gebiet := .literatur, gestaltenderMensch := offen, eigentuemlich := nein } = .keinWerkNichtEigentuemlich ∧
    pruefe { gebiet := .literatur, gestaltenderMensch := offen, eigentuemlich := ja } = .offen ∧
    pruefe { gebiet := .tonkunst, gestaltenderMensch := ja, eigentuemlich := offen } = .offen ∧
    istWerk { gebiet := .filmkunst, gestaltenderMensch := ja, eigentuemlich := ja } = ja ∧
    istWerk { gebiet := .literatur, gestaltenderMensch := ja, eigentuemlich := offen } = offen ∧
    istWerk { gebiet := .anderes, gestaltenderMensch := ja, eigentuemlich := offen } = nein := by
  decide

/-- Werkarten der §§ 2 bis 4 UrhG. -/
inductive Werkart where
  /-- § 2 Z 1: Sprachwerke aller Art einschließlich Computerprogrammen (§ 40a). -/
  | sprachwerk
  /-- § 2 Z 2: choreographische und pantomimische Werke. -/
  | buehnenwerk
  /-- § 2 Z 3: wissenschaftliche oder belehrende bildliche Darstellungen. -/
  | wissenschaftlicheDarstellung
  /-- § 1 Abs 1: Werk der Tonkunst. -/
  | tonwerk
  /-- § 3 Abs 1: Lichtbildwerk. -/
  | lichtbildwerk
  /-- § 3 Abs 1: Baukunst. -/
  | baukunst
  /-- § 3 Abs 1: angewandte Kunst (Kunstgewerbe). -/
  | angewandteKunst
  /-- Sonstiges Werk der bildenden Künste. -/
  | bildendesWerk
  /-- § 4: Filmwerk. -/
  | filmwerk
  deriving DecidableEq, Repr

/-- § 3 Abs 1 (mit §§ 1, 2): Auf welchem Gebiet liegt die Werkart?
    @key 10001848/p3/abs1 -/
def gebietVon : Werkart → Gebiet
  | .sprachwerk | .buehnenwerk | .wissenschaftlicheDarstellung => .literatur
  | .tonwerk => .tonkunst
  | .lichtbildwerk | .baukunst | .angewandteKunst | .bildendesWerk => .bildendeKuenste
  | .filmwerk => .filmkunst

/-- § 2: Ist die Werkart ein Werk der Literatur? Computerprogramme zählen zu den Sprachwerken (§ 2 Z 1).
    @key 10001848/p2/z1
    @key 10001848/p2/z2 -/
def istLiteraturwerk : Werkart → Bool
  | .sprachwerk | .buehnenwerk | .wissenschaftlicheDarstellung => true
  | _ => false

/-- § 2 Z 3 mit § 1 Abs 1: Eine wissenschaftliche oder belehrende bildliche Darstellung ist Literaturwerk, wenn sie ein Werk ist (`werk`: § 1 Abs 1, `istWerk`) und
    nicht zu den Werken der bildenden Künste zählt.
    @key 10001848/p2/z3 -/
def darstellungswerk (wissenschaftlichOderBelehrendBildlich bildendeKunst werk : Wertung) : Wertung :=
  und wissenschaftlichOderBelehrendBildlich (und (nicht bildendeKunst) werk)

/-- § 3 Abs 2: Lichtbildwerke sind durch Photographie oder ein ähnliches Verfahren hergestellte Werke (`werk`: § 1 Abs 1, `istWerk`).
    @key 10001848/p3/abs2 -/
def istLichtbildwerk (photographischesVerfahren werk : Wertung) : Wertung := und photographischesVerfahren werk

/-- § 4: Filmwerke sind Laufbildwerke, die Vorgänge für das Gesicht (und Gehör) darstellen, ohne Rücksicht auf das Verfahren; `werk`: § 1 Abs 1 (`istWerk`).
    @key 10001848/p4/t1 -/
def istFilmwerk (bewegteBildfolge werk : Wertung) : Wertung := und bewegteBildfolge werk

/-- Wer als Schöpfer in Betracht kommt. -/
inductive Schoepfer where
  | mensch
  | juristischePerson
  | maschine
  deriving DecidableEq, Repr

/-- § 10 Abs 1 mit RS0076658: Urheber kann originär nur eine physische Person sein.
    @key 10001848/p10/abs1 -/
def kannOriginaerUrheberSein : Schoepfer → Bool
  | .mensch => true
  | .juristischePerson => false
  | .maschine => false

/-- Weder die Firma noch die Maschine ist originär Urheberin. -/
theorem urhg_maschine_und_firma_nicht_urheber :
    kannOriginaerUrheberSein .maschine = false ∧ kannOriginaerUrheberSein .juristischePerson = false ∧
    kannOriginaerUrheberSein .mensch = true := by decide

theorem urhg_werkart_beispiele :
    gebietVon .sprachwerk = .literatur ∧ gebietVon .buehnenwerk = .literatur ∧ gebietVon .wissenschaftlicheDarstellung = .literatur ∧
    gebietVon .tonwerk = .tonkunst ∧ gebietVon .lichtbildwerk = .bildendeKuenste ∧ gebietVon .baukunst = .bildendeKuenste ∧
    gebietVon .angewandteKunst = .bildendeKuenste ∧ gebietVon .bildendesWerk = .bildendeKuenste ∧ gebietVon .filmwerk = .filmkunst ∧
    istLiteraturwerk .sprachwerk = true ∧ istLiteraturwerk .buehnenwerk = true ∧ istLiteraturwerk .wissenschaftlicheDarstellung = true ∧
    istLiteraturwerk .tonwerk = false ∧ istLiteraturwerk .filmwerk = false ∧
    darstellungswerk ja nein ja = ja ∧ darstellungswerk ja ja ja = nein ∧ darstellungswerk nein nein ja = nein ∧ darstellungswerk ja offen ja = offen ∧ darstellungswerk ja nein nein = nein ∧
    darstellungswerk ja nein offen = offen ∧
    istLichtbildwerk ja ja = ja ∧ istLichtbildwerk ja nein = nein ∧ istLichtbildwerk nein ja = nein ∧
    istFilmwerk ja ja = ja ∧ istFilmwerk ja offen = offen ∧ istFilmwerk nein ja = nein := by decide

/-- Ein Werk, auf das das Urheberrecht nach dem Tod übergegangen ist, hat nach § 10 Abs 2 UrhG
    „Urheber“ im weiteren Sinn: Schöpfer oder Rechtsnachfolger. `schoepfer` ist § 10 Abs 1. -/
structure Person where
  schoepfer : Bool
  rechtsnachfolgerNachTod : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 1: Urheber ist, wer das Werk geschaffen hat. -/
def urheberEngerSinn (p : Person) : Bool := p.schoepfer

/-- § 10 Abs 2: der Ausdruck „Urheber“ umfasst, wenn nicht aus dem Hinweis auf Abs 1 das Gegenteil
    folgt, auch die Rechtsnachfolger nach dem Tod.
    @key 10001848/p10/abs2 -/
def urheberWeiterSinn (p : Person) : Bool := p.schoepfer || p.rechtsnachfolgerNachTod

/-- Wer Urheber im engen Sinn ist, ist es auch im weiten Sinn. -/
theorem eng_impliziert_weit (p : Person) :
    urheberEngerSinn p = true → urheberWeiterSinn p = true := by
  cases p with
  | mk a b => cases a <;> simp [urheberEngerSinn, urheberWeiterSinn]

/-- Die Bezeichnung auf einem Werkstück (§ 12 Abs 1). -/
structure Bezeichnung where
  /-- in der üblichen Weise als Urheber bezeichnet -/
  alsUrheberBezeichnet : Bool
  /-- Wahrer Name, bekanntermaßen gebrauchter Deckname oder (bildende Künste) Künstlerzeichen. -/
  nameDecknameOderKuenstlerzeichen : Bool
  /-- Vervielfältigungsstücke eines erschienenen Werkes oder Urstück eines Werkes der bildenden
      Künste. -/
  erschienenOderUrstueck : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Vermutung nach § 12 Abs 1. -/
inductive Urheberschaft where
  /-- Gilt „bis zum Beweis des Gegenteils“ als Urheber. -/
  | vermutet
  /-- Vermutung durch Beweis des Gegenteils widerlegt. -/
  | widerlegt
  /-- § 12 Abs 1 begründet keine Vermutung (Voraussetzungen fehlen); das sagt nichts über die
      tatsächliche Urheberschaft. -/
  | keineVermutung
  deriving DecidableEq, Repr

/-- § 12 Abs 1 UrhG: Vermutung der Urheberschaft; `gegenbeweis` ist der „Beweis des Gegenteils“.
    @key 10001848/p12/abs1 -/
def vermutung (b : Bezeichnung) (gegenbeweis : Bool) : Urheberschaft :=
  if b.alsUrheberBezeichnet && b.nameDecknameOderKuenstlerzeichen && b.erschienenOderUrstueck then
    (if gegenbeweis then .widerlegt else .vermutet)
  else .keineVermutung

/-- Die Vermutung ist widerlegbar: Mit Gegenbeweis bleibt sie nie bestehen. -/
theorem vermutung_widerlegbar (b : Bezeichnung) :
    vermutung b true ≠ .vermutet := by
  unfold vermutung
  split <;> simp

/-- § 12 Abs 2: Vermutung bei öffentlichem Vortrag, Aufführung, Vorführung, Sendung oder Zurverfügungstellung. Spricht die Vermutung des Abs 1 für einen
    anderen, gilt sie nicht. `nameDecknameOderKuenstlerzeichen` wie in Abs 1.
    @key 10001848/p12/abs2 -/
def vermutungBeiDarbietung (alsUrheberBezeichnet nameDecknameOderKuenstlerzeichen abs1SprichtFuerAnderen gegenbeweis : Bool) : Urheberschaft :=
  if alsUrheberBezeichnet && nameDecknameOderKuenstlerzeichen && !abs1SprichtFuerAnderen then
    (if gegenbeweis then .widerlegt else .vermutet)
  else .keineVermutung

theorem urhg_vermutung_darbietung_beispiele :
    vermutungBeiDarbietung true true false false = .vermutet ∧ vermutungBeiDarbietung true true false true = .widerlegt ∧
    vermutungBeiDarbietung true true true false = .keineVermutung ∧ vermutungBeiDarbietung false true false false = .keineVermutung ∧
    vermutungBeiDarbietung true false false false = .keineVermutung := by decide

/-- Nicht-Leerheit: alle drei Ausgänge kommen vor. -/
example :
    vermutung ⟨true, true, true⟩ false = .vermutet ∧
    vermutung ⟨true, true, true⟩ true = .widerlegt ∧
    vermutung ⟨true, false, true⟩ false = .keineVermutung := by
  decide

end AustrianLawLean.UrhG.Werk
