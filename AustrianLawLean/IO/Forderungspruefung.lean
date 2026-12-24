import AustrianLawLean.IO.AufhebungWirkungen
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Prüfungstagsatzung und Feststellung der Forderungen (§§ 105, 108, 109 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 105 (`NOR40236953`), § 108 (`NOR40236956`), § 109 (`NOR40236957`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 60 (`NOR40236925`) und § 61 (`NOR40118444`), gerechnet in `IO.AufhebungWirkungen`, § 107 (`NOR40236955`).

* **§ 105 Abs 1:** Verwalter und Schuldner „haben“ zur Prüfungstagsatzung „zu erscheinen“.
* **§ 105 Abs 3:** Der Verwalter muss zu jeder Forderung „eine bestimmte Erklärung über ihre Richtigkeit und Rangordnung“ abgeben; „Vorbehalte […] sind unzulässig“.
* **§ 105 Abs 4:** Der Schuldner kann „die Richtigkeit, aber nicht die Rangordnung angemeldeter Forderungen bestreiten“.
* **§ 105 Abs 5:** Gläubiger, „deren Forderung festgestellt oder deren Stimmrecht anerkannt wird“, können beides bestreiten. Wer erst in einer besonderen Tagsatzung geprüft wird, kann „früher geprüfte Forderungen nicht bestreiten“ (§ 107 Abs 3).
* **§ 108:** Das Ergebnis kommt ins Anmeldungsverzeichnis; Gläubiger „können beglaubigte Auszüge verlangen“.
* **§ 109 Abs 1:** Festgestellt ist eine Forderung, „wenn sie vom Insolvenzverwalter anerkannt und von keinem hierzu berechtigten Insolvenzgläubiger bestritten worden ist“.
* **§ 109 Abs 2:** Bestreitet nur der Schuldner, ist das anzumerken, hat aber „für das Insolvenzverfahren keine rechtliche Wirkung“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 105 2/11, § 108 0/7, § 109 6/33; VwGH: § 105 2 zur IO (nicht ausgewertet), sonst 0; VfGH zur IO: je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 4 Ob 174/24b, 5 Ob 165/71, 8 Ob 59/05t, 6 Ob 309/00k.

* **OGH RS0065514** (zur KO, zuletzt 2022): Die Feststellung hat »die Wirkung einer rechtskräftigen Entscheidung über den Bestand der Forderung«. Eine Bestreitung durch den Schuldner ist »nur für die Zeit nach der Konkursaufhebung von Belang«.
* **OGH 4 Ob 174/24b, RS0135253** (2024): Gegenüber späteren Leistungsklagen hat die Feststellung »Bindungswirkungen, die der materiellen Rechtskraft gleichkommen«; sie reicht nur so weit wie die festgestellten Beträge.
* **OGH 5 Ob 165/71, RS0065463** (zur KO, zuletzt 2024): Der Verwalter kann sein Anerkenntnis mit Zustimmung des Gläubigers jederzeit zurücknehmen, ohne sie »nur bis zum Schluß der Prüfungsverhandlung«, und nur, »wenn der Anmeldende bei der Prüfungsverhandlung nicht anwesend war oder nicht verhandelte«.
* **OGH 8 Ob 4/92, RS0065507** (zur KO, zuletzt 2018): Eine Bestreitung kann er nachträglich durch ein Anerkenntnis gegenüber dem Gericht ersetzen.
* **OGH 5 Ob 140/64, RS0065456** (zur KO, 1964): Eine unbestimmte Erklärung führt nicht zu einem Anerkenntnis; es kann zum Prüfungsprozess kommen.
* **OGH 8 Ob 312/98k, RS0113041** (zur KO, zuletzt 2024): Im Schuldenregulierungsverfahren kann auch das ausdrückliche Anerkenntnis des Schuldners die Forderung feststellen. **6 Ob 309/00k** (zur KO, 2001), nur nebenbei in einem Streit über ein Absonderungsrecht: »fällt es doch in die Eigenverwaltung des Schuldners, jede angemeldete Forderung anzuerkennen oder zu bestreiten«.
* **OGH RS0064819** (zur KO, zuletzt 2003): Hat der Schuldner ausdrücklich bestritten, ist die Eintragung kein Exekutionstitel.
* **OGH 9 ObA 50/12m, RS0128386** (2012): Die Feststellung bindet für Grund und Höhe, nicht dafür, ob es eine Insolvenz- oder eine Masseforderung ist. **RS0064818** (zur KO, zuletzt 2025): Bei Absonderungsgläubigern wird der volle Betrag festgestellt.

## Befunde

* **Wer als Schuldner in der Tagsatzung schweigt, bekommt nach dem Verfahren einen fertigen Exekutionstitel gegen sich** (`io_schuldner_bestreitet`). Bestreitet er ausdrücklich, muss ein Gläubiger, der noch keinen Titel hat, erst klagen.
* **Im Verfahren selbst hilft dem Schuldner die Bestreitung nicht** (`io_forderung_festgestellt`).
* **Ein Anerkenntnis unter Vorbehalt ist keines** (`io_forderung_festgestellt`).
* **Wer zu spät anmeldet, kann frühere Forderungen nicht mehr bestreiten** (`io_bestreiten_wer`).

## Auslegung

* **Erklärt sich der Verwalter unbestimmt oder unter Vorbehalt,** ist die Forderung nicht festgestellt (RS0065456).
* **Schuldner in Eigenverwaltung ohne Verwalter:** Er tritt an die Stelle des Verwalters. RS0113041 sagt das für sein Anerkenntnis. Dass auch seine Bestreitung die Feststellung hindert, ist daraus und aus der Nebenbemerkung in 6 Ob 309/00k gefolgert. Ob er dabei auch den Rang bestreiten kann, ist `offen`.
* **Seine Erklärung gibt es nur einmal:** Sie steht bei `festgestellt` an der Stelle der Erklärung des Verwalters. Steht er außerdem in der Liste der anderen Bestreitenden, oder steht dort der Verwalter, ist die Eingabe unmöglich und das Ergebnis `none`.
* **Rücknahme des Anerkenntnisses, wenn der Gläubiger verhandelt hat:** ohne seine Zustimmung nicht mehr möglich (RS0065463).

## Zeitlicher Bereich

* Die Regeln gelten so für Verfahren ab 1. Juli 2010 (§ 109: § 273 Abs 1); davor gab es zusätzlich § 109 Abs 3. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Reihenfolge der Prüfung (§ 105 Abs 2), Klagen über bestrittene Forderungen (§§ 110 bis 113, in `IO.Pruefungsprozess`), Rückforderung zu viel ausgezahlter Quoten, Folgen für die Feststellung, wenn der Schuldner in Eigenverwaltung nur den Rang bestreitet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105, 108, 109 IO (Prüfungstagsatzung, Bestreitung, Feststellung, Anmeldungsverzeichnis), OGH 4 Ob 174/24b, 5 Ob 165/71 | `io_bestreiten_wer`, `io_forderung_festgestellt`, `io_feststellung_ohne_schuldner`, `io_anerkenntnis_ruecknahme`, `io_schuldner_bestreitet`

namespace AustrianLawLean.IO.Forderungspruefung

open AustrianLawLean.IO.AufhebungWirkungen (Aufhebung Verzeichnistitel exekutionAusVerzeichnis bindung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Wer was bestreiten kann (§ 105) -/

/-- Wer in der Prüfungstagsatzung bestreitet. -/
inductive Person where
  /-- Der Insolvenzverwalter. -/
  | verwalter
  /-- Der Schuldner. `anstelleDesVerwalters`: Er hat Eigenverwaltung, und es gibt keinen Verwalter. -/
  | schuldner (anstelleDesVerwalters : Bool)
  /-- Ein Insolvenzgläubiger. `festgestellt`, `stimmrecht`: Seine eigene Forderung ist festgestellt; sein Stimmrecht ist anerkannt. `spaeterGeprueft`: Seine Forderung wird erst in einer besonderen Prüfungstagsatzung verhandelt, die bestrittene war schon früher geprüft. -/
  | glaeubiger (festgestellt stimmrecht spaeterGeprueft : Bool)
  deriving DecidableEq, Repr

/-- Was er bestreitet. -/
inductive Punkt where
  /-- Ob und in welcher Höhe es die Forderung gibt. -/
  | richtigkeit
  /-- Welchen Rang sie hat. -/
  | rang
  deriving DecidableEq, Repr

/-- § 105 Abs 3 bis 5 und § 107 Abs 3: Kann er das bestreiten?
    * @key p105/abs4
    * @key p105/abs5
    * @key p107/abs3
    * @nicht-modelliert p105/abs1/satz1: Verwalter und Schuldner müssen kommen.
    * @nicht-modelliert p105/abs1/satz2: Geschäftsbücher mitbringen.
    * @nicht-modelliert p105/abs2: Reihenfolge der Prüfung. -/
def kannBestreiten : Person → Punkt → Ausgang
  | .verwalter, _ => .besteht
  | .schuldner _, .richtigkeit => .besteht
  | .schuldner anstelle, .rang => if anstelle then .offen else .ausgeschlossen
  | .glaeubiger festgestellt stimmrecht spaeter, _ => if (festgestellt || stimmrecht) && !spaeter then .besteht else .ausgeschlossen

/-- Der Schuldner nur die Richtigkeit; Gläubiger nur mit festgestellter Forderung oder anerkanntem Stimmrecht und nicht gegen früher geprüfte Forderungen. -/
theorem io_bestreiten_wer :
    kannBestreiten .verwalter .rang = .besteht ∧ kannBestreiten (.schuldner false) .richtigkeit = .besteht ∧ kannBestreiten (.schuldner false) .rang = .ausgeschlossen ∧ kannBestreiten (.schuldner true) .rang = .offen ∧ kannBestreiten (.schuldner true) .richtigkeit = .besteht ∧
    kannBestreiten (.glaeubiger true false false) .rang = .besteht ∧ kannBestreiten (.glaeubiger false true false) .richtigkeit = .besteht ∧ kannBestreiten (.glaeubiger false false false) .richtigkeit = .ausgeschlossen ∧ kannBestreiten (.glaeubiger true true true) .richtigkeit = .ausgeschlossen := by
  decide

/-! ## Feststellung (§ 109) -/

/-- Was der Verwalter erklärt, oder der Schuldner in Eigenverwaltung an seiner Stelle. -/
inductive Erklaerung where
  /-- Anerkannt, nach Richtigkeit und Rang. -/
  | anerkannt
  /-- Bestritten; beim Schuldner in Eigenverwaltung: die Richtigkeit. -/
  | bestritten
  /-- Unbestimmt oder unter Vorbehalt. -/
  | unbestimmt
  deriving DecidableEq, Repr

/-- Neben dem Verwalter können nur Gläubiger und ein Schuldner bestreiten, der nicht selbst an der Stelle des Verwalters steht. -/
def moeglich (bestreitende : List (Person × Punkt)) : Bool := bestreitende.all fun (p, _) => match p with
  | .verwalter | .schuldner true => false
  | .schuldner false | .glaeubiger _ _ _ => true

/-- § 109 Abs 1 und 2: Ist die Forderung für das Verfahren festgestellt? `verwalter`: seine Erklärung oder, in Eigenverwaltung ohne Verwalter, die des Schuldners; unbestimmt oder unter Vorbehalt genügt nicht (§ 105 Abs 3). `bestreitende`: alle, die daneben in der Tagsatzung etwas bestritten haben, und was. Eine Bestreitung zählt nur, wenn sie von einem Gläubiger kommt, der dazu berechtigt ist. `none`: unmögliche Eingabe.
    * @key p105/abs3
    * @key p109/abs1
    * @key p109/abs2 -/
def festgestellt (verwalter : Erklaerung) (bestreitende : List (Person × Punkt)) : Option Bool :=
  if moeglich bestreitende then some (verwalter = .anerkannt && !bestreitende.any fun (p, q) => match p with
    | .glaeubiger _ _ _ => kannBestreiten p q = .besteht
    | _ => false) else none

/-- Anerkennung durch den Verwalter und kein Widerspruch eines berechtigten Gläubigers. Der Schuldner und ein nicht berechtigter Gläubiger hindern sie nicht. -/
theorem io_forderung_festgestellt :
    let f := festgestellt
    f .anerkannt [] = some true ∧ f .bestritten [] = some false ∧ f .unbestimmt [] = some false ∧ f .anerkannt [(.schuldner false, .richtigkeit)] = some true ∧ f .anerkannt [(.glaeubiger true false false, .rang)] = some false ∧ f .anerkannt [(.glaeubiger false false false, .richtigkeit)] = some true ∧
    f .anerkannt [(.schuldner false, .richtigkeit), (.glaeubiger false true false, .richtigkeit)] = some false ∧ f .anerkannt [(.glaeubiger true true true, .richtigkeit)] = some true ∧ f .anerkannt [(.schuldner true, .richtigkeit)] = none ∧ f .anerkannt [(.glaeubiger true false false, .rang), (.verwalter, .rang)] = none := by
  decide

/-- § 109 Abs 2 allgemein: Eine Bestreitung durch den Schuldner, der nicht an der Stelle des Verwalters steht, ändert am Ergebnis nie etwas. -/
theorem io_feststellung_ohne_schuldner (v : Erklaerung) (l : List (Person × Punkt)) (q : Punkt) : festgestellt v ((.schuldner false, q) :: l) = festgestellt v l := rfl

/-- RS0065463: Kann der Verwalter sein Anerkenntnis zurücknehmen? `zustimmung`: Der Gläubiger stimmt zu. `abgeschlossen`: Die Prüfungsverhandlung ist zu Ende. `glaeubigerVerhandelte`: Er war dabei und hat verhandelt. -/
def anerkenntnisZuruecknehmen (zustimmung abgeschlossen glaeubigerVerhandelte : Bool) : Ausgang :=
  if zustimmung || (!abgeschlossen && !glaeubigerVerhandelte) then .besteht else .ausgeschlossen

/-- Mit Zustimmung immer, sonst nur vor dem Ende und nur, wenn der Gläubiger nicht verhandelt hat. -/
theorem io_anerkenntnis_ruecknahme :
    anerkenntnisZuruecknehmen true true true = .besteht ∧ anerkenntnisZuruecknehmen false false false = .besteht ∧ anerkenntnisZuruecknehmen false false true = .ausgeschlossen ∧ anerkenntnisZuruecknehmen false true false = .ausgeschlossen := by
  decide

/-- § 109 Abs 2: Hat der Schuldner die Forderung in der Tagsatzung bestritten?
    * @key p109/abs2 -/
def schuldnerBestritt (bestreitende : List (Person × Punkt)) : Bool := bestreitende.any fun (p, q) => match p with
  | .schuldner _ => q = .richtigkeit
  | _ => false

/-- § 109 Abs 2 mit §§ 60, 61: Bindet das Ergebnis der Prüfung nach der Aufhebung die Gerichte, und kann der Gläubiger aus dem Verzeichnis Exekution führen? Für eine unbedingte Forderung. `none`: unmögliche Eingabe.
    * @key p109/abs2
    * @nicht-modelliert p108/abs1: Eintragung des Ergebnisses.
    * @nicht-modelliert p108/abs2/satz1: Das Verzeichnis ist Teil des Protokolls.
    * @nicht-modelliert p108/abs2/satz2: Beglaubigte Auszüge für die Gläubiger. -/
def nachDemVerfahren (a : Aufhebung) (verwalter : Erklaerung) (bestreitende : List (Person × Punkt)) : Option (Ausgang × Verzeichnistitel) :=
  (festgestellt verwalter bestreitende).map fun f =>
    let b := schuldnerBestritt bestreitende
    (bindung f b .gericht, exekutionAusVerzeichnis (some a) f b .ja)

/-- Schweigt der Schuldner, ist er gebunden, und der Auszug ist ein Exekutionstitel. Bestreitet er, beides nicht, obwohl die Forderung im Verfahren festgestellt bleibt. -/
theorem io_schuldner_bestreitet :
    nachDemVerfahren .sonst .anerkannt [] = some (.besteht, .exekution .ganzerRest) ∧ nachDemVerfahren .sonst .anerkannt [(.schuldner false, .richtigkeit)] = some (.nichtGeregelt, .nichtGeregelt) ∧ nachDemVerfahren .zahlungsplan .anerkannt [] = some (.besteht, .exekution .nurNachPlan) ∧ nachDemVerfahren .sonst .bestritten [] = some (.nichtGeregelt, .nichtGeregelt) ∧
    nachDemVerfahren .sonst .anerkannt [(.schuldner false, .rang)] = some (.besteht, .exekution .ganzerRest) ∧ nachDemVerfahren .sonst .anerkannt [(.schuldner true, .richtigkeit)] = none ∧ festgestellt .anerkannt [(.schuldner false, .richtigkeit)] = some true ∧
    schuldnerBestritt [(.glaeubiger true false false, .richtigkeit)] = false ∧ schuldnerBestritt [(.glaeubiger true false false, .richtigkeit), (.schuldner false, .richtigkeit)] = true := by
  decide

end AustrianLawLean.IO.Forderungspruefung
