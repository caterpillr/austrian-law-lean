import AustrianLawLean.StGB.FahrlaessigeToetung
import AustrianLawLean.StPO.Diversion
import AustrianLawLean.StPO.Rechte

/-!
# Hinterbliebene als Opfer und die Diversion bei Todesfolge (§§ 65, 67, 198 StPO)

Fassung: RIS, geltende Fassung vom 6. Dezember 2026, CC BY 4.0. StPO (Gesetzesnummer 10002326): § 65
(`NOR40181026`), § 67 (`NOR40229378`), § 198 (`NOR40189442`). Der Wortlaut steht im Kopf von
`StPO.Rechte` und `StPO.Diversion`; hier die zwei Stellen, auf denen dieses Modul beruht.

**§ 65 Z 1 lit b StPO.** „b. der Ehegatte, der eingetragene Partner, der Lebensgefährte, die Verwandten in
gerader Linie, der Bruder oder die Schwester und sonstige Unterhaltsberechtigte einer Person, deren Tod durch
eine Straftat herbeigeführt worden sein könnte, oder andere Angehörige, die Zeugen der Tat waren,“

**§ 198 Abs 2 StPO.** „Ein Vorgehen nach diesem Hauptstück ist jedoch nur zulässig, wenn 1. die Tat nicht mit
mehr als fünf Jahren Freiheitsstrafe bedroht ist, 2. die Schuld des Beschuldigten nicht als schwer (§ 32 StGB)
anzusehen wäre und 3. die Tat nicht den Tod eines Menschen zur Folge gehabt hat, es sei denn, dass ein
Angehöriger des Beschuldigten fahrlässig getötet worden ist und eine Bestrafung im Hinblick auf die durch den
Tod des Angehörigen beim Beschuldigten verursachte schwere psychische Belastung nicht geboten erscheint.“

## Rechtsprechung

Abgefragt mit `ris.py judikatur`: OGH (Justiz) „StPO §65“ (6 Treffer), „StPO §198“ (40 Treffer).

* **Privatbeteiligter nur, wer Opfer ist (OGH RS0130256, erste Entscheidung 11 Os 2/15a, 11. 8. 2015, zuletzt 15 Os 123/19f, 4. 12. 2019):** siehe `StPO.Rechte`
  (`privatbeteiligt_nur_wenn_opfer`); hier angewendet auf die Hinterbliebenen.
* **Fahrlässigkeitsdelikte und schwere Schuld (OGH RS0128762):** „Fahrlässigkeitsdelikte indizieren schon vom
  Unrecht her betrachtet in der Regel kein schweres Verschulden“ (Wortlaut des Rechtssatzes, im RIS gelesen);
  die schwere Schuld bleibt Parameter (`Fall.schwereSchuld`).
* Zu § 198 Abs 2 Z 3 (Tod eines Angehörigen) habe ich unter den 40 Treffern der Abfrage „StPO §198“ keinen
  einschlägigen Rechtssatz gefunden; die Wertung bleibt Parameter.

## Befunde

* **Bei Todesfolge nie Diversion ohne den Angehörigenfall (`todesfolge_sperrt_diversion`):** Hat die Tat den Tod
  zur Folge und wurde kein Angehöriger des Beschuldigten fahrlässig getötet, ist Diversion nie geboten, gleich
  welche Strafdrohung (auch bei § 81 Abs 3, bis 5 Jahre, und § 80 Abs 1, bis 1 Jahr).
* **Ohne Strafdrohung ist die Diversionsfrage offen (`offen_nie_diversion_geboten`):** Bei den Ergebnissen ohne Strafrahmen (kein Toter,
  Fahrlässigkeit fehlt oder ist offen, Rauschqualifikation offen, Vollrausch offen) liefert `diversionsFall` `none`; „Diversion geboten“ folgt daraus nie.
* **Jeder nahe Hinterbliebene ist Opfer, der Lebensgefährte des Sohnes nicht (`hinterbliebene_opfer`):**
  Ehegatte, eingetragener Partner, Lebensgefährte, Verwandte in gerader Linie, Geschwister und sonstige
  Unterhaltsberechtigte sind Opfer, sobald der Tod durch eine Straftat herbeigeführt worden sein könnte; nur mit
  wirksamer Erklärung sind sie Privatbeteiligte.

## Nicht modelliert

* Wer „Angehöriger des Beschuldigten“ im Sinn des § 198 Abs 2 Z 3 ist (Parameter `todAngehoerigerAusnahme`),
  die Wertung, ob die Bestrafung „nicht geboten erscheint“, andere Opferrechte der Hinterbliebenen (§ 66), die
  Leistungen nach VOG an Hinterbliebene.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StPO.Hinterbliebene

open StGB.AllgemeinerTeil StGB.FahrlaessigeToetung

/-- Beziehung zum Getöteten nach § 65 Z 1 lit b StPO. -/
inductive Beziehung where
  | ehegatte
  | eingetragenerPartner
  | lebensgefaehrte
  | verwandterGeraderLinie
  | geschwister
  | sonstigerUnterhaltsberechtigter
  /-- Anderer Angehöriger (zum Beispiel Onkel), der Zeuge der Tat war. -/
  | andererAngehoerigerZeuge
  /-- Sonstige Person ohne die genannte Beziehung (zum Beispiel Lebensgefährte des Sohnes). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 65 Z 1 lit b StPO: Die Person als `Betroffener`; die Beziehung füllt `angehoerigerBeiTod`
    beziehungsweise `angehoerigerZeuge`. `erklaerung`: wirksame Erklärung nach § 67 Abs 2 StPO. -/
def betroffener (b : Beziehung) (erklaerung : Bool) : Rechte.Betroffener :=
  { angehoerigerBeiTod := decide (b ≠ .andererAngehoerigerZeuge ∧ b ≠ .sonstige),
    angehoerigerZeuge := decide (b = .andererAngehoerigerZeuge),
    erklaerungWirksam := erklaerung }

/-- Befund (§ 65 Z 1 lit b, Z 2 StPO): Alle in lit b genannten nahen Hinterbliebenen sind Opfer, ein
    Fremder nicht; Privatbeteiligter wird nur, wer außerdem die Erklärung abgibt. -/
theorem hinterbliebene_opfer :
    Rechte.istOpfer (betroffener .ehegatte false) = true ∧
    Rechte.istOpfer (betroffener .eingetragenerPartner false) = true ∧
    Rechte.istOpfer (betroffener .lebensgefaehrte false) = true ∧
    Rechte.istOpfer (betroffener .verwandterGeraderLinie false) = true ∧
    Rechte.istOpfer (betroffener .geschwister false) = true ∧
    Rechte.istOpfer (betroffener .sonstigerUnterhaltsberechtigter false) = true ∧
    Rechte.istOpfer (betroffener .andererAngehoerigerZeuge false) = true ∧
    Rechte.istOpfer (betroffener .sonstige false) = false ∧
    Rechte.istPrivatbeteiligter (betroffener .ehegatte false) = false ∧
    Rechte.istPrivatbeteiligter (betroffener .ehegatte true) = true ∧
    Rechte.istPrivatbeteiligter (betroffener .sonstige true) = false := by
  decide

/-- Der Diversionsfall zu einem Ergebnis aus `StGB.FahrlaessigeToetung`: Strafdrohung des Delikts, die
    Todesfolge liegt vor, wenn ein Mensch starb.

    **`none` heißt: die Diversionsfrage ist offen.** Hat das Ergebnis keine Strafdrohung (kein Toter, Fahrlässigkeit fehlt, Fahrlässigkeit offen
    oder Rauschqualifikation offen wegen offener Wertung, Vollrausch offen), liefern die §§ 80, 81 StGB keinen entschiedenen Strafrahmen; dann wird weder „straflos“ noch
    ein Höchstmaß erfunden, und die Prüfung nach § 198 StPO findet nicht statt (`offen_nie_diversion_geboten`). -/
def diversionsFall (e : Ergebnis) (schwereSchuld angehoerigerAusnahme : Bool) : Option Diversion.Fall :=
  e.strafdrohung.map fun d =>
    { drohung := d, todesfolge := true, schwereSchuld := schwereSchuld,
      todAngehoerigerAusnahme := angehoerigerAusnahme }

/-- Der Ausgang der Diversionsprüfung zu einem Ergebnis; `none`: ohne Strafdrohung nicht entschieden (siehe `diversionsFall`). -/
def diversionsErgebnis (e : Ergebnis) (schwereSchuld angehoerigerAusnahme : Bool) : Option Diversion.Ergebnis :=
  (diversionsFall e schwereSchuld angehoerigerAusnahme).map Diversion.ergebnis

/-- Befund (§ 198 Abs 2 Z 3 StPO): Ohne den Angehörigenfall ist bei einem Todesfall nie Diversion geboten. -/
theorem todesfolge_sperrt_diversion (e : Ergebnis) (s : Bool) :
    diversionsErgebnis e s false ≠ some .diversionGeboten := by
  intro h
  unfold diversionsErgebnis diversionsFall at h
  cases hd : e.strafdrohung with
  | none => simp [hd] at h
  | some d =>
    simp [hd] at h
    have := (Diversion.diversion_nur_wenn_alles_erfuellt _ h).2.2.1
    simp [Diversion.zulaessig] at this

/-- **Befund (offen bleibt offen):** Hat ein Ergebnis keine Strafdrohung, ist die Diversion weder geboten noch unzulässig, sondern
    nicht geprüft (`none`). Das gilt auch für die Offen-Ausgänge `fahrlaessigkeitOffen`, `rauschQualifikationOffen` und `vollrauschOffen`, ebenso für `keinTod` und
    `fahrlaessigkeitFehlt`; „Diversion geboten“ kommt bei ihnen nie heraus, gleich wie die übrigen Parameter stehen. Und umgekehrt:
    Wo es eine Strafdrohung gibt, liegt ein Fall vor. -/
theorem offen_nie_diversion_geboten (s a : Bool) :
    diversionsErgebnis .fahrlaessigkeitOffen s a = none ∧
    (∀ b, diversionsErgebnis (.rauschQualifikationOffen b) s a = none) ∧
    diversionsErgebnis .vollrauschOffen s a = none ∧
    diversionsErgebnis .keinTod s a = none ∧ diversionsErgebnis .fahrlaessigkeitFehlt s a = none ∧
    ∀ e : Ergebnis, (diversionsFall e s a).isSome = e.strafdrohung.isSome := by
  refine ⟨rfl, fun _ => rfl, rfl, rfl, rfl, ?_⟩
  intro e
  cases e <;> rfl

/-- Nicht-Leerheit: Bei einem Todesfall (nach § 81 Abs 3 bis zu 5 Jahre, sonst § 80 Abs 1 bis 1 Jahr) ist
    Diversion nur im Angehörigenfall geboten; bei schwerer Schuld auch dann nicht. Ohne Strafdrohung
    (`fahrlaessigkeitOffen`, `rauschQualifikationOffen`) ist die Frage offen, auch im Angehörigenfall. -/
theorem beispiele_diversion :
    diversionsErgebnis (.norm .n80Abs1) false false = some .unzulaessig ∧
    diversionsErgebnis (.norm .n80Abs1) false true = some .diversionGeboten ∧
    diversionsErgebnis (.norm .n81Abs3) false true = some .diversionGeboten ∧
    diversionsErgebnis (.norm .n81Abs3) true true = some .unzulaessig ∧
    diversionsErgebnis (.norm .n81Abs2) false false = some .unzulaessig ∧
    diversionsErgebnis .fahrlaessigkeitOffen false true = none ∧
    diversionsErgebnis (.rauschQualifikationOffen .n80Abs1) false true = none := by
  decide

end AustrianLawLean.StPO.Hinterbliebene
