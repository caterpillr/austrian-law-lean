import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte
import AustrianLawLean.JGG.Strafmuendigkeit

/-!
# Fall 6.1: Kellereinbruch, Notwehr und der 15-jährige Komplize

## Sachverhalt

Der 15-jährige Felix (strafmündig, normal reif, kein schweres Verschulden und keine besonderen
spezialpräventiven Gründe) bricht abends in ein fremdes Kellerabteil ein und nimmt ein E-Bike im
Wert von 2 500 Euro an sich.

1. Macht es für Felix' Jugendstrafmündigkeit (§ 4 Abs 2 Z 2 JGG) einen Unterschied, ob er in ein
   **Kellerabteil** (§ 129 Abs 1 StGB) oder in eine **Wohnstätte** (§ 129 Abs 2 Z 1 StGB) einbricht?
2. Als die Bewohnerin Anna ihn im Keller überrascht und Felix auf sie losgeht, wehrt sie sich aus
   **Furcht und Schrecken** (asthenischer Affekt) mit einem Besen über das notwendige Maß hinaus:
   Felix' Handy (300 Euro) geht zu Bruch, und er erleidet eine leichte Prellung (10 Tage Heilungsdauer).
   Macht sich Anna wegen Sachbeschädigung (§ 125 StGB) oder Körperverletzung (§ 83 / § 88 StGB)
   strafbar? Was ändert sich ab 15 Tagen Heilungsdauer — oder wenn sie aus **Wut** (sthenischer
   Affekt) zugeschlagen hätte?
3. Was wäre, wenn Felix den Einbruch schon vor dem Wegnehmen abgebrochen hätte — einmal aus freien
   Stücken, einmal erst, weil Anna das Licht einschaltet?

## Was der Fall zeigt

Ein einziger Vorfall verbindet drei strafrechtliche Module: `StGB/AllgemeinerTeil` (Notwehr § 3,
Vorsatz/Fahrlässigkeit § 7, Versuch/Rücktritt §§ 15–16, Verbrechen/Vergehen § 17, Verjährung § 57),
`StGB/Delikte` (Körperverletzung §§ 83, 88, Sachbeschädigung § 125, Einbruchsdiebstahl § 129) und
`JGG/Strafmuendigkeit` (§ 4 Abs 2 Z 2 JGG) samt OGH-Rechtsprechung (RS0089266, RS0089390, RS0143749,
RS0090216).

## Verwendete Normen

* StGB § 3 (`NOR40194040`), § 7 (`NOR12029548`), § 15 (`NOR12029556`), § 16 (`NOR12029557`),
  § 17 (`NOR12029558`), § 57 (`NOR40166555`), § 83 (`NOR40217848`), § 88 (`NOR40177257`),
  § 125 (`NOR12029668`), § 127 (`NOR12029671`), § 129 (`NOR40177262`)
* JGG 1988 § 4 (`NOR40093020`)

## Nicht modelliert

* Zivilrechtlicher Schadenersatz (§§ 1295 ff ABGB), Beteiligungsformen (§ 12 StGB), Diversion
  (§§ 6–8 JGG) und richterliche Strafzumessung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.EinbruchUndNotwehr

open StGB.AllgemeinerTeil StGB.Delikte JGG.Strafmuendigkeit

/-- Übersetzung der Deliktsart aus `StGB.AllgemeinerTeil` in `JGG.Strafmuendigkeit`. -/
def zuJggDeliktsart : StGB.AllgemeinerTeil.Deliktsart → JGG.Strafmuendigkeit.Deliktsart
  | .verbrechen => .verbrechen
  | .vergehen => .vergehen

/-- Felix' Einbruchsdiebstahl (E-Bike um 2 500 €) mit variabler Einbruchsart. -/
def felixDiebstahl (art : EinbruchsArt) : DiebstahlSachverhalt :=
  { gewahrsamsbruch := true, bereicherungsvorsatz := true,
    sachenWerteCent := [250000], sonstigeQualifikation128 := false,
    einbruch := art, entwendungMotivUndGeringerWert := false,
    naherAngehoeriger := false, andererAngehoerigerInHausgemeinschaft := false,
    bodenerzeugnisGeringerWert := false }

/-- Prüfung der Strafmündigkeit des 15-jährigen Felix nach § 4 Abs 2 Z 2 JGG bei fehlendem
    schweren Verschulden und fehlendem spezialpräventivem Bedarf. -/
def felixStrafbarNachJGG (art : EinbruchsArt) : Bool :=
  match pruefeDiebstahl (felixDiebstahl art) with
  | .strafbar rahmen =>
    let dart := zuJggDeliktsart (StGB.AllgemeinerTeil.deliktsart true rahmen)
    ({ alter := 15, delikt := dart, reif := true,
       schweresVerschulden := false, spezialpraeventionGeboten := false } : JGG.Strafmuendigkeit.Tat).strafbarNachJGG
  | _ => false

/-- Teil 1 (Keller vs. Wohnstätte bei einem 15-Jährigen):
    * Kellereinbruch (§ 129 Abs 1: bis 3 Jahre) ist ein **Vergehen** → § 4 Abs 2 Z 2 JGG kann
      greifen (bei geringem Verschulden straflos).
    * Wohnungseinbruch (§ 129 Abs 2 Z 1: 6 Monate bis 5 Jahre) ist ein **Verbrechen** → § 4 Abs 2
      Z 2 JGG ist kraft Gesetzes ausgeschlossen! -/
theorem felix_keller_vs_wohnung :
    felixStrafbarNachJGG .einfach = false ∧
    felixStrafbarNachJGG .wohnstaette = true ∧
    verjaehrungsfrist false (.freiheitsstrafeMonate 0 36) = some (.jahre 5) ∧
    verjaehrungsfrist false (.freiheitsstrafeMonate 6 60) = some (.jahre 5) := by
  decide

/-- Annas Notwehrlage bei überschrittener Abwehr (Besenschlag) mit parametrisierbarem Affekt. -/
def annaNotwehrLage (affekt : Affekt) : NotwehrLage :=
  { rechtsgut := .koerperlicheUnversehrtheit,
    angriffGegenwaertigOderUnmittelbar := true,
    angriffRechtswidrig := true,
    verteidigungNotwendig := false,
    offensichtlichUnangemessen := false,
    affekt := affekt,
    ueberschreitungFahrlaessig := true }

/-- Annas Körperverletzung an Felix bei leichter Fahrlässigkeit und `tage` Heilungsdauer. -/
def annaKv (schuld : KvSchuldform) (tage : Nat) : Koerperverletzung :=
  { schuld := schuld, gesundheitsschaedigungTage := tage, anSichSchwer := false,
    geschuetzteBerufsgruppe := false, beamterZeugeSachverstaendiger := false,
    qualifikation84Abs5 := false, opferAngehoeriger := false,
    taeterGesundheitsberuf := false, groessereZahlMenschen := false }

/-- Teil 2a (Annas Besenschlag aus Furcht/Schrecken = asthenischer Affekt):
    * Beim zerbrochenen Handy (§ 125 StGB) gibt es kein Fahrlässigkeitsdelikt (§ 7 Abs 1) →
      **zwingend straflos** (§ 3 Abs 2, OGH RS0089266).
    * Bei der Körperverletzung entfällt Vorsatz (§ 83); es ist nur Fahrlässigkeit (§ 88) zu prüfen.
      Bei leichter Fahrlässigkeit und 10 Tagen Heilungsdauer greift § 88 Abs 2 Z 2 (vgl. OGH
      RS0143749 zum Putativnotwehrexzess) → **ebenfalls straflos**! Erst ab 15 Tagen droht § 88 Abs 1. -/
theorem anna_asthenischer_exzess :
    pruefeNotwehr (annaNotwehrLage .asthenisch) false = .straflosExzess ∧
    pruefeNotwehr (annaNotwehrLage .asthenisch) true = .exzessNurFahrlaessigPruefen ∧
    strafrahmenKv (annaKv .leichteFahrlaessigkeit 10) = .straflos ∧
    strafrahmenKv (annaKv .leichteFahrlaessigkeit 15) = .freiheitsstrafeMonate 0 3 := by
  decide

/-- Teil 2b (Gegenprobe sthenischer Affekt — Wut/Rache, OGH RS0089390):
    Schlägt Anna aus Wut zu, greift § 3 StGB weder beim Handy noch bei der Körperverletzung — die
    Strafbarkeit richtet sich nach den jeweiligen Vorsatzdelikten (§ 125 und § 83 StGB). -/
theorem anna_sthenischer_exzess_notwehr_greift_nicht :
    pruefeNotwehr (annaNotwehrLage .sthenisch) false = .notwehrGreiftNicht ∧
    pruefeNotwehr (annaNotwehrLage .sthenisch) true = .notwehrGreiftNicht := by
  decide

/-- Teil 3 (Rücktritt vom Versuch, § 16 StGB, OGH RS0090216):
    Bricht Felix vor der Wegnahme aus freien Stücken ab, bleibt er straflos; flüchtet er erst, weil
    Anna das Licht einschaltet (unfreiwillig), bleibt der Versuch strafbar. -/
theorem felix_ruecktritt_freiwillig_vs_entdeckt :
    pruefeVersuch
      { vorsaetzlich := true, ausfuehrungsnah := true, vollendet := false,
        absolutUntauglich := false, fehlgeschlagen := false,
        freiwilligerRuecktritt := true } = .straflosRuecktritt ∧
    pruefeVersuch
      { vorsaetzlich := true, ausfuehrungsnah := true, vollendet := false,
        absolutUntauglich := false, fehlgeschlagen := false,
        freiwilligerRuecktritt := false } = .strafbarVersuch := by
  decide

end AustrianLawLean.Faelle.EinbruchUndNotwehr
