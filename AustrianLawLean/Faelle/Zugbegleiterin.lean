import AustrianLawLean.StGB.Koerperverletzung
import AustrianLawLean.StPO.Diversion
import AustrianLawLean.VOG.Anspruch
import AustrianLawLean.VOG.Leistungen

/-!
# Fall 6.16: Der Schlag gegen die Zugbegleiterin

## Sachverhalt

Tobias (26) fährt im Regionalzug ohne Fahrschein. Die Zugbegleiterin Berat kontrolliert die
Fahrscheine; als sie ihn zur Rede stellt, schlägt er ihr mit der Faust ins Gesicht (Verletzungsvorsatz).
Berat erleidet einen Jochbeinbruch, die Gesundheitsschädigung dauert 40 Tage. Tobias ist nicht
vorbestraft und gesteht.

Welche Strafdrohung gilt, ist der Bruch schwer genug für ein Verbrechen, und was ändert sich, wenn
Tobias nur Misshandlungsvorsatz hatte? Kommt Diversion in Betracht? Was, wenn Berat bleibende
Sehstörungen behält, wenn sie an den Folgen stirbt oder wenn Tobias es gerade auf die schwere
Verletzung angelegt hat? Hilft Tobias der Hinweis, Berat habe ihn zuerst angefasst (Notwehr)? Und
welche Pauschale für Schmerzengeld bekäme Berat nach dem Verbrechensopfergesetz?

## Was der Fall zeigt

Der Fall verbindet vier Module: die Körperverletzungsdelikte (`StGB.Koerperverletzung`), die Notwehr
(`StGB.AllgemeinerTeil`), die Diversion (`StPO.Diversion`) und das Verbrechensopfergesetz (`VOG`).

* **Schwere Folge geht vor Berufsgruppe:** Der Schlag gegen eine Zugbegleiterin allein wäre § 83 Abs 3
  Z 1 (bis 2 Jahre). Dauert die Gesundheitsschädigung länger als 24 Tage, bestimmt die Folge den
  Strafrahmen: § 84 Abs 4, 6 Monate bis 5 Jahre, ein Verbrechen (`tobias_strafrahmen`).
* **Misshandlungsvorsatz mildert:** Wollte Tobias sie nur misshandeln und trat die schwere Folge
  fahrlässig ein, gilt § 84 Abs 1, bis 3 Jahre, ein Vergehen (`variante_misshandlung`). Die Schuldform ist
  eine Wertung und Parameter.
* **Diversion bis fünf Jahre:** Das Höchstmaß des § 84 Abs 4 (5 Jahre) liegt nicht über fünf Jahren, bei
  nicht schwerer Schuld und ohne Todesfolge ist Diversion geboten (§ 198 Abs 2 StPO,
  `diversion_nach_stufen`). Schon bei Absicht (§ 87 Abs 1: bis 10 Jahre), Dauerfolge (§ 85 Abs 2:
  bis 10 Jahre) und Todesfolge (§ 86 Abs 2) ist Diversion unzulässig.
* **Dauerfolge, Tod, Absicht:** Bleibende schwere Sehstörung (Parameter `dauerfolge`) führt zu § 85
  Abs 2, 1 bis 10 Jahre (`variante_dauerfolge`); der Tod zu § 86 Abs 2, 1 bis 15 Jahre
  (`variante_tod`); die Absicht, schwer zu verletzen, zu § 87 Abs 1, 1 bis 10 Jahre
  (`variante_absicht`).
* **Notwehr:** Berat hat Tobias nur am Ärmel festgehalten, der Angriff war nicht rechtswidrig:
  `.notwehrGreiftNicht` (`tobias_notwehr`). Hätte sie ihn zuerst geschlagen und hätte er sich nur
  notwendig verteidigt, wäre er gerechtfertigt; aus Wut zu weit zu gehen, entschuldigt nicht.
* **VOG:** Berat hat dem Grunde nach Anspruch (Verletzungsvorsatz, über 6 Monate bedroht) und, weil die
  Körperverletzung schwer ist, eine Pauschale von 2 000 Euro, bei mehr als drei Monaten Beschwerden
  4 000 Euro; bei schweren Dauerfolgen (§ 85 StGB) 8 000 Euro, ab Pflegestufe 5 12 000 Euro
  (`berat_vog`). Die Dauerfolge ist dort ein Parameter; hier setzt ihn das StGB-Modul
  (`folge t = .schwereDauerfolge`).

## Verwendete Normen

RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
§§ 83, 84, 85, 86, 87, 88 StGB (`NOR40217848`, `NOR40177255`, `NOR40217849`, `NOR40173617`,
`NOR40217850`, `NOR40177257`), § 3 StGB (`NOR40194040`), §§ 198, 205 StPO, §§ 1, 2 Z 10, 6a VOG.

## Nicht modelliert

* Ob Tobias schuldig ist, welche Vorsatzform vorliegt, ob die Schuld schwer ist und ob die
  Bestrafung trotz Diversion geboten ist (Parameter).
* Ob Berat „mit der Kontrolle der Einhaltung der Beförderungsbedingungen [...] einer dem öffentlichen
  Verkehr dienenden Anstalt betraut“ ist (hier angenommen), ob das Fahren ohne Fahrschein ein
  Verwaltungsstrafverfahren auslöst, Zivilansprüche (Schmerzengeld nach ABGB) und die Einzelheiten der
  VOG-Pauschale (Antrag, Frist, Anrechnung).
* Strafzumessung, Konkurrenz mit anderen Delikten (etwa Nötigung), Privatbeteiligung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Zugbegleiterin

open StGB.AllgemeinerTeil StGB.Koerperverletzung VOG.Anspruch VOG.Leistungen

/-- Der Schlag: Verletzungsvorsatz, 40 Tage Gesundheitsschädigung, Opfer im Verkehrsbetrieb betraut. -/
def tobias : Tat :=
  { schuld := .verletzungsvorsatz, gesundheitsschaedigungTage := 40, verkehrsbetrieb := true }

/-- Teil 1: Die schwere Folge geht vor der Berufsgruppe: § 84 Abs 4 (6 Monate bis 5 Jahre,
    Verbrechen) statt § 83 Abs 3 (bis 2 Jahre). Ohne die 40 Tage wäre es § 83 Abs 3. -/
theorem tobias_strafrahmen :
    folge tobias = .schwereKv ∧
    beurteile .ab2020 tobias = .norm .n84Abs4 ∧
    (beurteile .ab2020 tobias).strafdrohung = some (.freiheitsstrafeMonate 6 60) ∧
    (Norm.n84Abs4).art = .verbrechen ∧
    beurteile .ab2020 { tobias with gesundheitsschaedigungTage := 10 } = .norm .n83Abs3 := by
  decide

/-- Variante: Nur Misshandlungsvorsatz und fahrlässige schwere Folge: § 84 Abs 1, bis 3 Jahre, ein
    Vergehen. -/
theorem variante_misshandlung :
    let t : Tat := { tobias with schuld := .misshandlungsvorsatz }
    beurteile .ab2020 t = .norm .n84Abs1 ∧
    (beurteile .ab2020 t).strafdrohung = some (.freiheitsstrafeMonate 0 36) ∧
    (Norm.n84Abs1).art = .vergehen := by
  decide

/-- Variante: Bleibende schwere Sehstörung (Dauerfolge, Parameter): § 85 Abs 2, 1 bis 10 Jahre. -/
theorem variante_dauerfolge :
    let t : Tat := { tobias with dauerfolge := true }
    folge t = .schwereDauerfolge ∧ beurteile .ab2020 t = .norm .n85Abs2 ∧
    (beurteile .ab2020 t).strafdrohung = some (.freiheitsstrafeMonate 12 120) := by
  decide

/-- Variante: Berat stirbt an den Folgen: § 86 Abs 2, 1 bis 15 Jahre. -/
theorem variante_tod :
    let t : Tat := { tobias with tod := true }
    beurteile .ab2020 t = .norm .n86Abs2 ∧
    (beurteile .ab2020 t).strafdrohung = some (.freiheitsstrafeMonate 12 180) := by
  decide

/-- Variante: Tobias hat es auf die schwere Verletzung angelegt (Absicht): § 87 Abs 1, 1 bis 10 Jahre. -/
theorem variante_absicht :
    let t : Tat := { tobias with schuld := .absichtSchwereKv }
    beurteile .ab2020 t = .norm .n87Abs1 ∧
    (beurteile .ab2020 t).strafdrohung = some (.freiheitsstrafeMonate 12 120) := by
  decide

/-- Teil 2: Diversion nach § 198 Abs 2 StPO: Höchstmaß nicht über fünf Jahre, keine schwere Schuld,
    keine Todesfolge: geboten (`diversionGeboten`). Bei Misshandlungsvorsatz (3 Jahre) ebenso. Bei
    Dauerfolge, Absicht und Tod über fünf Jahre: unzulässig. -/
theorem diversion_nach_stufen :
    let d (t : Tat) : StPO.Diversion.Ergebnis :=
      StPO.Diversion.ergebnis
        { drohung := ((beurteile .ab2020 t).strafdrohung).getD .straflos, todesfolge := t.tod }
    d tobias = .diversionGeboten ∧
    d { tobias with schuld := .misshandlungsvorsatz } = .diversionGeboten ∧
    d { tobias with dauerfolge := true } = .unzulaessig ∧
    d { tobias with schuld := .absichtSchwereKv } = .unzulaessig ∧
    d { tobias with tod := true } = .unzulaessig := by
  decide

/-- Die Notwehrlage, die Tobias behauptet: Berat hält ihn am Ärmel fest. Der Angriff ist nicht
    rechtswidrig (Zugbegleiterin im Dienst), also greift § 3 StGB nicht. -/
def notwehrBehauptet : NotwehrLage :=
  { rechtsgut := .koerperlicheUnversehrtheit, angriffGegenwaertigOderUnmittelbar := true,
    angriffRechtswidrig := false, verteidigungNotwendig := false, offensichtlichUnangemessen := false,
    affekt := .sthenisch, ueberschreitungFahrlaessig := false }

/-- Teil 3: Notwehr greift nicht; hätte Berat ihn rechtswidrig geschlagen und hätte er sich nur
    notwendig verteidigt, wäre er gerechtfertigt; aus Wut (sthenisch) über das Maß hinaus: greift nicht. -/
theorem tobias_notwehr :
    pruefeNotwehr notwehrBehauptet true = .notwehrGreiftNicht ∧
    pruefeNotwehr { notwehrBehauptet with angriffRechtswidrig := true, verteidigungNotwendig := true }
      true = .gerechtfertigt ∧
    pruefeNotwehr { notwehrBehauptet with angriffRechtswidrig := true } true = .notwehrGreiftNicht := by
  decide

/-- Teil 4: Das VOG. Die Körperverletzung ist eine Handlung nach § 1 Abs 1 Z 1 (Vorsatz, über 6 Monate
    bedroht). Pauschale für Schmerzengeld: schwere Körperverletzung 2 000 Euro, bei mehr als drei Monaten
    Beschwerden 4 000 Euro, bei schweren Dauerfolgen (hier aus dem StGB-Modul) 8 000 Euro, ab Pflegestufe
    5 12 000 Euro. Mit nur 10 Tagen Dauer gäbe es keine Pauschale. -/
theorem berat_vog :
    (handlungKv tobias.toKv).istVogTat = true ∧
    pauschaleCent tobias.toKv false (folge tobias == .schwereDauerfolge) 0 = some 200000 ∧
    pauschaleCent tobias.toKv true (folge tobias == .schwereDauerfolge) 0 = some 400000 ∧
    pauschaleCent { tobias with dauerfolge := true }.toKv true
      (folge { tobias with dauerfolge := true } == .schwereDauerfolge) 0 = some 800000 ∧
    pauschaleCent { tobias with dauerfolge := true }.toKv true
      (folge { tobias with dauerfolge := true } == .schwereDauerfolge) 5 = some 1200000 ∧
    pauschaleCent { tobias with gesundheitsschaedigungTage := 10 }.toKv true false 0 = none := by
  decide

/-- Das VOG-Modul rechnet bei Dauerfolgen mit der Strafdrohung von `strafrahmenKv` (bis 5 Jahre); das
    StGB-Modul kennt § 85 Abs 2 (bis 10 Jahre). Für die Schwelle „mehr als sechs Monate“ macht das
    keinen Unterschied. -/
theorem vog_unterschaetzt_dauerfolge :
    let t : Tat := { tobias with dauerfolge := true }
    StGB.Delikte.strafrahmenKv t.toKv = .freiheitsstrafeMonate 6 60 ∧
    (beurteile .ab2020 t).strafdrohung = some (.freiheitsstrafeMonate 12 120) ∧
    (handlungKv t.toKv).istVogTat = true := by
  decide

end AustrianLawLean.Faelle.Zugbegleiterin
