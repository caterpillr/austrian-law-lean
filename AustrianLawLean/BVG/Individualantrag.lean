import AustrianLawLean.EMRK.Garantien
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Individualantrag auf Gesetzesprüfung: Art 140 Abs 1 Z 1 lit c B-VG und die Zurückweisung in G76/2026

Das Modul rechnet nur die **Zulässigkeit** eines Individualantrags (Antrag einer Person, die unmittelbar durch ein Gesetz in ihren Rechten verletzt zu sein behauptet), nicht, ob das
angefochtene Gesetz verfassungsgemäß ist. `zulaessig` heißt nur: Die Prüfung kann nach diesem Modell zur Sache gehen; es sagt nichts über die Begründetheit. Das Modul hält keine Meinung zu
einem Gesetz oder einer Religion; es rechnet Voraussetzungen, die der Wortlaut des Art 140 und der Rechtssatz des VfGH nennen.

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundes-Verfassungsgesetz (Gesetzesnummer 10000138): Art 140 (`NOR40152548`). Keine kundgemachte künftige Fassung.
Rechtsprechung: VfGH G76/2026 ua (25. 6. 2026, `ECLI:AT:VFGH:2026:G76.2026`, Rechtssatz `JFR_20260625_26G00076_01`, Volltext `JFT_20260625_26G00076_00`) und VfGH G4/2020 (11. 12. 2020,
`ECLI:AT:VFGH:2020:G4.2020`, Rechtssatz `JFR_20201211_20G00004_01`, Volltext `JFT_20201211_20G00004_00`).

Zitate:
* **Art 140 Abs 1 Z 1 lit c B-VG:** „auf Antrag einer Person, die unmittelbar durch diese Verfassungswidrigkeit in ihren Rechten verletzt zu sein behauptet, wenn das Gesetz ohne Fällung einer gerichtlichen Entscheidung oder ohne Erlassung eines Bescheides für diese Person wirksam geworden ist“ (Einleitung des Abs 1: „Der Verfassungsgerichtshof erkennt über Verfassungswidrigkeit 1. von Gesetzen“; nur der Wortlaut der lit c ist hier verwendet; sie steht neben lit a, b und d).
* **Rechtssatz VfGH G76/2026 ua:** „Nach stRsp des VfGH kann eine Regelung, die entweder überhaupt noch nicht in Kraft steht oder zumindest für den Antragsteller (nach seinen persönlichen Verhältnissen) noch nicht wirksam geworden ist, nicht bekämpft werden. Eine Ausnahme ist insbesondere dann anzunehmen, wenn Bestimmungen erhebliche Vorwirkungen entfalten und den Antragstellern ein Abwarten des Inkrafttretens daher nicht zumutbar ist.“
* **Rechtssatz G76/2026 ua (Anwendung):** „Die Verbotsregelungen sind im vorliegenden Fall noch nicht in Kraft getreten. Die minderjährigen Antragstellerinnen können wie bisher ungehindert in der Schule ein Kopftuch tragen.“ Und: „Alleine die Möglichkeit einer Verwaltungsstrafe ohne Hinzutreten etwaiger Verpflichtungen, mit denen ein Aufwand oder umfangreiche Vorbereitungen … einhergehen, reicht nicht aus, um Vorwirkungen iSd Judikatur des VfGH zu begründen.“
* **Rechtssatz G4/2020 (zumutbarer Weg, zum früheren § 43a SchUG):** „Den Antragstellerinnen und Antragstellern steht und stand kein anderer zumutbarer Weg zur Verfügung, ihre Bedenken ob der Verfassungsmäßigkeit der angefochtenen Regelung an den Verfassungsgerichtshof heranzutragen.“

## Rechtsprechung

* **VfGH G76/2026 ua** (25. 6. 2026): Der VfGH wies die Individualanträge gegen § 43a, § 80b Abs 2 Z 3 und Z 4 und § 82 Abs 29 Z 1 SchUG sowie gegen Bestimmungen des Privatschulgesetzes **zurück**, weil die aktuelle Betroffenheit fehlte: Die Verbotsregelungen waren noch nicht in Kraft (Inkrafttreten 1. 9. 2026, 68 Tage nach der Entscheidung), und die Antragsteller (minderjährige Mädchen im Alter von neun bis zwölf Jahren und ihre Erziehungsberechtigten) konnten in der Schule bis dahin ungehindert ein Kopftuch tragen. Das Vorbringen einer veränderten öffentlichen Wahrnehmung, von Sorgen und eines Diskriminierungsgefühls begründete nach dem Rechtssatz die Betroffenheit nicht: „Mit diesem Vorbringen kann eine aktuelle Betroffenheit der antragstellenden Parteien im Zeitpunkt der Antragstellung jedoch nicht begründet werden.“ Die bloße Möglichkeit einer Verwaltungsstrafe genügte nicht für Vorwirkungen. Im Volltext (Rn 32) steht, ein Eingriff setze voraus, dass er die Interessen „nicht bloß potentiell, sondern aktuell beeinträchtigt“ und „kein anderer zumutbarer Weg“ zur Verfügung steht (nur im Volltext, nicht im Rechtssatz). **Eine Entscheidung zur Sache (Verfassungsmäßigkeit) ist es nicht.**
* **VfGH G4/2020** (11. 12. 2020): Zum früheren § 43a SchUG (Fassung BGBl. I Nr. 54/2019) sagte der VfGH im Rechtssatz, den Antragstellerinnen und Antragstellern habe „kein anderer zumutbarer Weg“ zur Verfügung gestanden. Im Volltext (Zulässigkeit, Abschnitt 1.5): Es sei einem Rechtsunterworfenen „nicht zumutbar ist, ein verwaltungsbehördliches Strafverfahren zu provozieren und in diesem die Rechtswidrigkeit der Verbotsregelung einzuwenden“. Das Modell überträgt das **nicht** auf die neue Fassung; es hält es als Analogie fest (`keinWegNachG4Analogie`).
* Weitere Rechtsprechung zu Art 140 Abs 1 Z 1 lit c B-VG (etwa zur Frage der Unmittelbarkeit, zum zumutbaren Weg bei Bescheiden oder Strafverfahren, zu Abs 1b) wurde **nicht gelesen**; das Modell gibt sie nicht wieder.

## Befunde

* **Eine Regelung, die noch nicht in Kraft ist, kann nicht bekämpft werden, außer bei erheblichen Vorwirkungen** (`vor_inkrafttreten_ohne_vorwirkung_unzulaessig`): Ohne Inkrafttreten und mit feststehend verneinten Vorwirkungen ist der Antrag unzulässig, gleich wie die übrigen Wertungen ausfallen.
* **Die Vorbringen aus G76/2026 haben die Wertungen des VfGH zu diesem Vorbringen, nicht mehr** (`vorwirkungenAus`): Veränderte Wahrnehmung und Sorge begründen keine Vorwirkung (`nein`), die bloße Möglichkeit einer Verwaltungsstrafe auch nicht (`nein`); beides haben die Antragsteller vorgebracht. Aufwand oder umfangreiche Vorbereitungen haben sie **nicht** vorgebracht: Der Rechtssatz nennt sie nur als das, was zur Strafmöglichkeit hinzutreten müsste, damit Vorwirkungen in Betracht kämen („ohne Hinzutreten“). Er sagt also nur, dass die Strafmöglichkeit **allein** nicht genügt; der Umkehrschluss, mit Aufwand sei die Vorwirkung gegeben, ist eine **Lesart** (nicht entschieden), das Modell gibt dort `offen`.
* **`zulaessig` ist nicht „begründet“** (`zulaessig_iff`): Die Prüfung endet vor der Sache. Ob das angefochtene Gesetz verfassungsgemäß ist, bleibt außerhalb des Modells.
* **Ein feststehender Mangel schlägt Offen** (`mangel_schlaegt_offen`): Ist auch nur eine Voraussetzung `nein`, ist der Antrag unzulässig, gleich wie die anderen ausfallen; ein `offen` bleibt `offen` und wird nie `zulaessig`.
* **Die Zumutbarkeit eines anderen Weges ist die Wertung des Aufrufers** (Voreinstellung `offen`), nicht Rechenergebnis; für das damalige Verbot (früherer § 43a SchUG, mit Strafdrohung gegen die Erziehungsberechtigten) hielt der VfGH in G4/2020 fest, es habe kein anderer zumutbarer Weg bestanden; das auf die neue Regelung zu übertragen ist eine **Analogie**, nicht entschieden.

## Nicht modelliert

* Die Form- und Fristvorschriften des Individualantrags nach dem VfGG (Anwaltspflicht, Eingabengebühr: `VfGG.Eingabengebuehr`, Bezeichnung der Gesetzesstelle, Abgrenzung der angefochtenen Bestimmungen), die Ablehnung der Behandlung bei fehlender Erfolgsaussicht (Art 140 Abs 1b B-VG), die Frage, ob ein Gesetz „unmittelbar“ in die Rechtssphäre eingreift (Prüfung des Eingriffs in rechtlich geschützte Interessen im Einzelnen), die Rechtslage nach Art 140 Abs 1 Z 1 lit a und b (Gerichte) und die Rechtsfolgen der Aufhebung (Abs 3 bis 7).
* Die Beschwerde gegen ein Erkenntnis eines Verwaltungsgerichtes nach Art 144 B-VG (`BVG/Beschwerde.lean`, AP 193): Das ist der Weg, der nach einem Strafverfahren offensteht, mit dem Modell nur durch den Verweis.
* Wie der VfGH den Begriff „erhebliche Vorwirkungen“ im Einzelnen bestimmt (nur der Rechtssatz von G76/2026 liegt vor).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Individualantrag

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK

/-! ## Das Vorbringen zu Vorwirkungen (G76/2026) -/

/-- Vorbringen, mit dem ein Antragsteller eine Betroffenheit vor dem Inkrafttreten begründen will. Die ersten beiden Fälle haben die Antragsteller in G76/2026 vorgebracht und der VfGH geprüft; den dritten
    nennt der Rechtssatz nur als Bedingung, unter der die Strafmöglichkeit genügen könnte (nicht vorgebracht, nicht geprüft; Umkehrschluss, siehe `wertungVorbringen`). -/
inductive Vorbringen where
  /-- Veränderte öffentliche Wahrnehmung, Sorgen, Diskriminierungsgefühl. -/
  | veraenderteWahrnehmungUndSorge
  /-- Die bloße Möglichkeit einer Verwaltungsstrafe. -/
  | moeglichkeitVerwaltungsstrafe
  /-- Verpflichtungen, mit denen ein Aufwand oder umfangreiche Vorbereitungen einhergehen (im Rechtssatz von G76/2026 nur als Bedingung genannt, nicht vorgebracht). -/
  | aufwandOderVorbereitungen
  deriving DecidableEq, Repr

/-- Die Wertung des VfGH in G76/2026 zu einem Vorbringen, ob es „erhebliche Vorwirkungen“ begründet: Wahrnehmung und Sorge `nein`, die bloße Strafmöglichkeit `nein`; bei Aufwand oder
    Vorbereitungen sagt der Rechtssatz nur, die Strafmöglichkeit allein genüge nicht (**Umkehrschluss**, nicht entschieden, kein Vorbringen in G76/2026), daher `offen`. Nur Aussage zu diesem Vorbringen; nie `ja`. -/
def wertungVorbringen : Vorbringen → Wertung
  | .veraenderteWahrnehmungUndSorge => .nein
  | .moeglichkeitVerwaltungsstrafe => .nein
  | .aufwandOderVorbereitungen => .offen

/-- Die Vorwirkungen aus einer Liste von Vorbringen: `offen`, sobald eines `offen` ist, sonst `nein` (auch ohne Vorbringen: dann liegt nichts vor, was Vorwirkungen begründen könnte). Die Wertungen
    der Einzelfälle sind die Aussagen des VfGH zu diesem Vorbringen; das Modell kennt keine Vorbringen, die `ja` ergeben. -/
def vorwirkungenAus (l : List Vorbringen) : Wertung :=
  if l.any (fun v => wertungVorbringen v == .offen) then .offen else .nein

/-- Die zwei Vorbringen aus G76/2026 (Wahrnehmung und Strafmöglichkeit) begründen keine Vorwirkung; das Vorbringen mit Aufwand bleibt offen; ohne Vorbringen `nein`. Ausgewiesen (Auswertung der Definition). -/
theorem vorwirkungen_beispiele :
    vorwirkungenAus [.veraenderteWahrnehmungUndSorge, .moeglichkeitVerwaltungsstrafe] = .nein ∧
    vorwirkungenAus [.moeglichkeitVerwaltungsstrafe, .aufwandOderVorbereitungen] = .offen ∧
    vorwirkungenAus [] = .nein := by
  decide

/-- Kein Vorbringen führt im Modell zu `ja`: Die Vorwirkungen sind nie `ja`. -/
theorem vorwirkungen_nie_ja (l : List Vorbringen) : vorwirkungenAus l ≠ .ja := by
  unfold vorwirkungenAus
  split <;> simp

/-! ## Die Voraussetzungen des Individualantrags -/

/-- Die einzeln benannten Voraussetzungen. -/
inductive Voraussetzung where
  /-- Die Person behauptet, unmittelbar durch die Verfassungswidrigkeit in ihren Rechten verletzt zu sein. -/
  | behauptung
  /-- Das Gesetz ist ohne Fällung einer gerichtlichen Entscheidung oder ohne Erlassung eines Bescheides für diese Person wirksam geworden. -/
  | wirksamOhneEntscheidung
  /-- Das Gesetz ist in Kraft und für die Person wirksam (oder es entfaltet erhebliche Vorwirkungen). -/
  | wirksam
  /-- Die Interessen sind „nicht bloß potentiell, sondern aktuell“ beeinträchtigt (G76/2026, Volltext Rn 32). -/
  | aktuelleBeeintraechtigung
  /-- Es steht „kein anderer zumutbarer Weg“ zur Verfügung (G76/2026 Volltext Rn 32; G4/2020, Zulässigkeit, Abschnitt 1.5). -/
  | keinAndererWeg
  deriving DecidableEq, Repr

/-- Der Sachverhalt eines Individualantrags. Jede Wertung hat die Voreinstellung `offen`; nur `inKraft` und `behauptung` sind Tatsachen. -/
structure Sachverhalt where
  /-- Die Person behauptet die unmittelbare Verletzung in ihren Rechten (Tatsache des Antrags). -/
  behauptung : Bool := true
  /-- Wirksam geworden ohne gerichtliche Entscheidung oder Bescheid (Wertung). -/
  wirksamOhneEntscheidung : Wertung := .offen
  /-- Ist das Gesetz am Tag der Antragstellung in Kraft (aus den Daten, nicht aus der Wertung)? -/
  inKraft : Bool
  /-- Ist das Gesetz für die Person nach ihren persönlichen Verhältnissen wirksam geworden (etwa Alter, Schulbesuch)? -/
  wirksamFuerAntragsteller : Wertung := .offen
  /-- Entfaltet das Gesetz erhebliche Vorwirkungen, sodass das Abwarten nicht zumutbar ist (Ausnahme nach G76/2026; Hilfe: `vorwirkungenAus`)? -/
  vorwirkungen : Wertung := .offen
  /-- Sind die Interessen aktuell (nicht bloß potentiell) beeinträchtigt? -/
  aktuellBeeintraechtigt : Wertung := .offen
  /-- Steht kein anderer zumutbarer Weg zur Verfügung? `ja` heißt: kein anderer Weg. -/
  keinAndererWeg : Wertung := .offen

/-- Die Wertung für „wirksam“: Ist das Gesetz in Kraft **und** für die Person wirksam (`und`), oder entfaltet es erhebliche Vorwirkungen (`oder`)? -/
def wirksamWertung (s : Sachverhalt) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool s.inKraft) s.wirksamFuerAntragsteller) s.vorwirkungen

/-- Die Voraussetzungen als Liste. -/
def voraussetzungen (s : Sachverhalt) : List (Voraussetzung × Wertung) :=
  [(.behauptung, Wertung.ofBool s.behauptung),
   (.wirksamOhneEntscheidung, s.wirksamOhneEntscheidung),
   (.wirksam, wirksamWertung s),
   (.aktuelleBeeintraechtigung, s.aktuellBeeintraechtigt),
   (.keinAndererWeg, s.keinAndererWeg)]

/-- Ergebnis der Zulässigkeitsprüfung. `zulaessig` heißt nur: Die Voraussetzungen sind `ja`; es sagt nichts über die Begründetheit des Antrags. `unzulaessig` nennt die erste Voraussetzung,
    die feststehend fehlt; `offen` die erste offene (nur wenn keine feststehend fehlt); `offen` darf nie wie „zulässig“ gelesen werden. -/
inductive Ergebnis where
  | zulaessig
  | unzulaessig (v : Voraussetzung)
  | offen (v : Voraussetzung)
  deriving DecidableEq, Repr

/-- Prüfung der Zulässigkeit nach Art 140 Abs 1 Z 1 lit c B-VG und G76/2026. Ein feststehender Mangel schlägt jedes `offen`. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  match Garantien.pruefe (voraussetzungen s) with
  | .gewahrt => .zulaessig
  | .verletzt v => .unzulaessig v
  | .offen v => .offen v

/-- `zulaessig` genau dann, wenn jede Voraussetzung `ja` ist. Ein `offen` genügt nie. -/
theorem zulaessig_iff (s : Sachverhalt) :
    pruefe s = .zulaessig ↔ ∀ p ∈ voraussetzungen s, p.2 = Wertung.ja := by
  rw [← Garantien.gewahrt_iff]
  unfold pruefe
  cases hp : Garantien.pruefe (voraussetzungen s) <;> simp

/-- Ein feststehender Mangel schlägt Offen: Ist die Behauptung nicht aufgestellt, ist der Antrag unzulässig, gleich wie die übrigen Wertungen ausfallen. -/
theorem mangel_schlaegt_offen (s : Sachverhalt) (h : s.behauptung = false) : ∃ v, pruefe s = .unzulaessig v := by
  obtain ⟨g, hg⟩ := Garantien.mangel_geht_vor_offen (voraussetzungen s) (.behauptung, Wertung.ofBool s.behauptung) (by simp [voraussetzungen]) (by simp [h, Wertung.ofBool])
  exact ⟨g, by simp [pruefe, hg]⟩

/-- Vor dem Inkrafttreten (Tatsache `inKraft = false`) und mit feststehend verneinten Vorwirkungen ist der Antrag unzulässig, gleich wie die übrigen Wertungen ausfallen (Rechtssatz von G76/2026:
    „noch nicht in Kraft steht“ … „nicht bekämpft werden“). Die Ausnahme der Vorwirkungen ist die Wertung `vorwirkungen`; bleibt sie `offen`, bleibt auch das Ergebnis `offen`. -/
theorem vor_inkrafttreten_ohne_vorwirkung_unzulaessig (s : Sachverhalt) (hk : s.inKraft = false) (hv : s.vorwirkungen = .nein) :
    ∃ v, pruefe s = .unzulaessig v := by
  obtain ⟨g, hg⟩ := Garantien.mangel_geht_vor_offen (voraussetzungen s) (.wirksam, wirksamWertung s) (by simp [voraussetzungen])
    (by simp [wirksamWertung, hk, hv, Wertung.ofBool, Wertung.und, Wertung.oder])
  exact ⟨g, by simp [pruefe, hg]⟩

/-! ## Analogie zu G4/2020 -/

/-- **Analogie** zu G4/2020 (zum früheren § 43a SchUG): Wirkt ein Verbot unmittelbar, mit Strafdrohung für den Fall der Zuwiderhandlung, und gibt es keinen anderen Weg als ein provoziertes
    Verwaltungsstrafverfahren, nahm der VfGH dort „kein anderer zumutbarer Weg“ an. Das Modell setzt die Wertung `ja` nur, wenn der Aufrufer diese Analogie ausdrücklich verwendet; die
    Gleichheit der Lage bei der neuen Regelung ist **nicht entschieden**. -/
def keinWegNachG4Analogie : Wertung := .ja

/-- Beispiel für Nicht-Leerheit: ein Antrag nach dem Inkrafttreten, in der Lage des Falls (Person betroffen, Verbot wirksam), mit der Analogie zu G4/2020, ist `zulaessig`. -/
def beispielNachInkrafttreten : Sachverhalt :=
  { wirksamOhneEntscheidung := .ja, inKraft := true, wirksamFuerAntragsteller := .ja, vorwirkungen := .nein, aktuellBeeintraechtigt := .ja,
    keinAndererWeg := keinWegNachG4Analogie }

/-- Ein Antrag vor dem Inkrafttreten, mit den Vorbringen aus G76/2026 (Wahrnehmung und Strafmöglichkeit), ohne Vorwirkungen. -/
def beispielVorInkrafttreten : Sachverhalt :=
  { beispielNachInkrafttreten with
    inKraft := false
    wirksamFuerAntragsteller := .nein
    aktuellBeeintraechtigt := .nein
    vorwirkungen := vorwirkungenAus [.veraenderteWahrnehmungUndSorge, .moeglichkeitVerwaltungsstrafe] }

/-- Alle drei Ausgänge werden erreicht: `zulaessig` (nach Inkrafttreten, mit der Analogie), `unzulaessig .wirksam` (vor Inkrafttreten wie in G76/2026), `offen .keinAndererWeg` (nur die Zumutbarkeit
    ist offen). -/
theorem alle_ausgaenge :
    pruefe beispielNachInkrafttreten = .zulaessig ∧
    pruefe beispielVorInkrafttreten = .unzulaessig .wirksam ∧
    pruefe { beispielNachInkrafttreten with keinAndererWeg := .offen } = .offen .keinAndererWeg := by
  decide

end AustrianLawLean.BVG.Individualantrag
