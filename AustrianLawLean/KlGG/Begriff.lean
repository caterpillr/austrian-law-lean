import AustrianLawLean.Grundlagen.Datum

/-!
# Kleingartengesetz: Begriff des Kleingartens, Pachtdauer und Pachtbeschränkungen (§§ 1 bis 3)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, Fassung vom 13. Dezember 2026,
CC BY 4.0. Die Bestimmungen gelten in dieser Fassung seit 10. Jänner 1959 (§§ 1, 2), seit 1. September 1999 (§ 3).

**§ 1 KlGG** (NOR12146546): Abs 1: „Kleingärten im Sinne dieses Bundesgesetzes sind Grundstücke (Grundstücksteile) im
Ausmaße von mehr als 120 m 2 und höchstens 650 m 2 , die der nicht erwerbsmäßigen Nutzung oder der Erholung dienen.
Kleingärten können in oder außerhalb einer Kleingartenanlage liegen.“ Abs 2: „Soweit baurechtliche Vorschriften das
zulässige Ausmaß eines Kleingartens mit mehr als 650 m 2 festsetzen, gilt im Anwendungsbereiche dieser baurechtlichen
Vorschriften das darin enthaltene Höchstausmaß.“ Abs 3: „Die Bestimmungen dieses Bundesgesetzes gelten, soweit darin
nichts anderes bestimmt wird, nicht für Kleingärten auf Eigengrund.“ Abs 4: „Von der Anwendung der Bestimmungen dieses
Bundesgesetzes sind Grundstücke (Grundstücksteile) ausgenommen, die a) zu einem land- oder forstwirtschaftlichen Betrieb
gehören, b) in Gemeinden, deren Einwohnerzahl nach den Ergebnissen der jeweils letzten Volkszählung 5000 nicht übersteigt,
in Einzelpacht vergeben werden, c) im Zusammenhange mit der Innehabung einer Wohnung zur Nutzung überlassen werden, d) im
Zusammenhange mit einem Dienstverhältnisse zur Nutzung überlassen werden, sofern die Überlassung nicht auf einem
Pachtvertrage beruht (§ 17), e) gegen jederzeitigen Widerruf zur Nutzung überlassen werden.“

**§ 2 KlGG** (NOR12146547): „Pachtverträge (General-, Unter- und Einzelpachtverträge) können auf unbestimmte oder
bestimmte Zeit abgeschlossen werden. Pachtverträge auf bestimmte Zeit sind nur zulässig, wenn die Vertragsdauer mindestens
zehn Jahre beträgt; werden Pachtverträge auf eine kürzere Vertragsdauer abgeschlossen, so gelten diese Pachtverträge als auf
zehn Jahre abgeschlossen.“

**§ 3 KlGG** (NOR12159413): Abs 1: „Dem Inhaber eines Kleingartens sowie seinem Ehegatten ist die Pachtung eines weiteren
Kleingartens im selben Bundesland nicht gestattet; dies gilt auch für den Eigentümer eines Kleingartens.“ Abs 2:
„Unterpächter (§ 10) oder Einzelpächter (§ 18) eines Kleingartens kann nur entweder eine einzelne natürliche Person oder
können Ehegatten oder Lebensgefährten gemeinsam sein.“ Abs 3: „Dem Kleingärtner ist die Weiterverpachtung des Kleingartens
nicht gestattet.“

## Rechtsprechung

Abfrage im RIS (Justiz, Norm ‚KlGG‘, ‚KlGG §12‘, ‚KlGG §6‘, ‚KlGG §11‘; die Schreibweise ‚Kleingartengesetz‘ ergab 0
Treffer). Die Rechtssätze zu § 2 sind im Wortlaut gelesen:

* **RS0075141** (OGH 7 Ob 562/95): »Gilt ein Pachtvertrag gemäß § 2 KlGG als auf 10
  Jahre abgeschlossen, so liegt ein Vertrag mit bedingtem Endtermin vor, der zur Auflösung zum vorgesehenen Zeitpunkt einer
  vorausgehenden Kündigung bedarf.« Das geht über den Gesetzestext hinaus (der Vertrag endet nicht von selbst); das Modell
  zeigt es als `endetVonSelbst` (Satz `zehnJahresFiktion_endet_nicht_von_selbst`). Die zweite Entscheidung der Kette,
  OGH 8 Ob 240/01d, ist im RIS als ‚Gegenteilig‘ vermerkt (Beisatz T1, siehe „Spannungen“); ihr Volltext ist nicht gelesen.
* **RS0130823** (OGH 4 Ob 105/16v, ECLI:AT:OGH0002:2016:RS0130823, zu §§ 6, 7, 12): »Auch das KlGG ermöglicht befristete Bestandverträge mit unbedingtem Endtermin.«
* **RS0116787** (OGH 8 Ob 240/01d): Der Pächter muss nach Vertragsschluss »zumindest eine
  Pachtdauer von 10 Jahren« haben, »darüberhinaus jedoch« besteht Vertragsfreiheit. Das Modell setzt nur die Untergrenze
  (`geltendeDauerMonate`); die längere Vereinbarung bleibt, wie sie ist (`geltendeDauer_laenger_bleibt`).

## Spannungen

### Die Kette von RS0075141 enthält eine gegenteilige Entscheidung
**Art:** Gerichte

**Wortlaut:** § 2 KlGG: „werden Pachtverträge auf eine kürzere Vertragsdauer abgeschlossen, so gelten diese Pachtverträge als auf
zehn Jahre abgeschlossen.“ (NOR12146547)

**Rechtsprechung:** RS0075141 nach OGH 7 Ob 562/95 (12. 7. 1995): »Ebenso wie im Bereich des Kündigungsschutzes des MRG kann analog im
Bereich des KleingartenG in einem solchen Fall die erforderliche gerichtliche Kündigung des Bestandgebers nur bei Vorliegen wichtiger
Kündigungsgründe vorgenommen werden.« Dieselbe Kette führt OGH 8 Ob 240/01d (8. 8. 2002) als ‚Gegenteilig‘ mit dem Beisatz T1: »Auf
Bestandverhältnisse, die dem Kleingartengesetz unterliegen, sind - mangels Vorliegens einer planwidrigen Unvollständigkeit - die
Bestimmungen des MRG nicht analog anzuwenden (SZ 69/82).« Aus derselben Entscheidung stammt RS0116787 (Vertragsfreiheit über zehn Jahre
hinaus, »sowohl hinsichtlich einer bereits ursprünglich vereinbarten längeren Pachtzeit als auch hinsichtlich nachfolgender Verlängerungen
des Pachtvertrages«).

**Modell:** Das Modell folgt nur dem ersten Satz von RS0075141 nach 7 Ob 562/95 (die Fiktion allein beendet den Vertrag nicht ohne
Kündigung, `zehnJahresFiktion_endet_nicht_von_selbst`); die Analogie zum MRG modelliert es nicht. Ob 8 Ob 240/01d auch dem ersten Satz
widerspricht, ist ohne den Volltext offen.

## Befunde

* **Zehn Jahre sind eine Untergrenze, keine Festlegung** (`geltendeDauer_mindestens_zehn_jahre`,
  `geltendeDauer_laenger_bleibt`): Ein kürzerer Vertrag gilt als auf zehn Jahre geschlossen, ein längerer bleibt unberührt;
  die Untergrenze ist in Monaten scharf (119 Monate werden zu 120, 120 bleiben 120).
* **Die Fiktion ist keine Befristung ohne Kündigung** (`zehnJahresFiktion_endet_nicht_von_selbst`, RS0075141 nach 7 Ob 562/95; siehe
  „Spannungen“; der Satz entfaltet die Definition `endetVonSelbst`).
* **Die Größengrenze liegt bei 120 und 650 Quadratmetern, beidseitig scharf** (`groesse_grenzen`): 120 m² sind noch kein
  Kleingarten, 121 m² schon; 650 m² noch, 651 m² nicht mehr, außer ein baurechtliches Höchstausmaß (§ 1 Abs 2) liegt höher
  (`groesse_baurecht_hoeher`).
* **Die Pachtung eines weiteren Kleingartens im selben Bundesland ist nicht gestattet** (`weitererNachAbs1NichtGesperrt`, `weiterer_nie_bei_bestand`; der Satz entfaltet die Definition, § 3 Abs 1 regelt nur die Pachtung): Schon
  ein Kleingarten des Ehegatten sperrt (Lesart zu „seinem Ehegatten“, siehe dort).

## Nicht modelliert

* § 1 Abs 1 Satz 1 „der nicht erwerbsmäßigen Nutzung oder der Erholung dienen“ ist eine Tatsachenangabe des Aufrufers
  (Pflichtfeld), keine Wertung des Modells.
* @nicht-modelliert 10011324/p1/abs1/satz2: Kleingärten können in oder außerhalb einer Kleingartenanlage liegen: stellt nur klar, dass die Lage in einer Anlage keine Voraussetzung ist; das Modell fragt nicht danach.
* @nicht-modelliert 10011324/p3/abs3: Die Weiterverpachtung des Kleingartens durch den Kleingärtner ist nicht gestattet: Verbot ohne Zahl oder Frist; der Verstoß ist ein Kündigungsgrund (§ 12 Abs 2 lit e, `KlGG/Kuendigung.lean`, dort nur als Aufzählung).
* Der Rechtsbegriff „Eigengrund“ (§ 1 Abs 3) und die Folgen für einzelne Bestimmungen („soweit darin nichts anderes
  bestimmt wird“): Das Modell sagt nur, dass die Grundregel (`Anwendung.nurSoweitBestimmt`) nicht ohne Weiteres gilt.
* Übergangsrecht: § 20 Abs 1 (nur für § 2) und Abs 2 stehen in `KlGG/Uebergang.lean`, Abs 3 in `KlGG/Uebertragung.lean`, nicht in den Funktionen dieses Moduls, die Altverträge von 1958 nicht ausnehmen; Art. II BGBl. Nr. 158/1990 (anhängige Verfahren) und Art. IX Z 11 BGBl. I Nr. 147/1999 (Anwendung auch auf frühere Verträge) sind nicht modelliert; Landesrecht zu Kleingärten (Raumordnung, Bauordnung).
* Rechtsfolgen eines Verstoßes gegen § 3 (Unwirksamkeit, Kündigung nach § 12 Abs 2 lit e: siehe `KlGG/Kuendigung.lean`).
* Wer „Lebensgefährte“ ist (§ 3 Abs 2): Tatsachenangabe des Aufrufers.
* Ob nach § 3 Abs 1 auch das bloße Eigentum des Ehegatten an einem Kleingarten sperrt („dies gilt auch für den Eigentümer“): Die
  Eingaben (`Pachtlage`) kennen diese Tatsache nicht; `weitererNachAbs1NichtGesperrt` sagt dazu nichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 KlGG, OGH RS0075141, RS0116787, RS0130823 | `groesse_grenzen`, `geltendeDauer_mindestens_zehn_jahre`, `ausnahme_gemeinde_grenze`

namespace AustrianLawLean.KlGG.Begriff

/-! ## § 1: Begriff des Kleingartens -/

/-- Die Tatsachen eines Grundstücks für die Prüfung nach § 1 Abs 1 bis 4 KlGG. Alle Felder sind Pflichtfelder; es gibt
    keine stillen Voreinstellungen. -/
structure Grundstueck where
  /-- Fläche in Quadratmetern (§ 1 Abs 1: „mehr als 120 m 2 und höchstens 650 m 2“). -/
  flaecheM2 : Nat
  /-- Baurechtlich festgesetztes zulässiges Ausmaß eines Kleingartens mit mehr als 650 m² (§ 1 Abs 2), falls es eine solche
      Festsetzung im Anwendungsbereich gibt (`none` = keine solche Vorschrift). -/
  baurechtHoechstausmass : Option Nat
  /-- Das Grundstück dient der nicht erwerbsmäßigen Nutzung oder der Erholung (§ 1 Abs 1). -/
  dientNichtErwerbsmaessigOderErholung : Bool
  /-- Kleingarten auf Eigengrund (§ 1 Abs 3). -/
  eigengrund : Bool
  /-- § 1 Abs 4 lit a: gehört zu einem land- oder forstwirtschaftlichen Betrieb. -/
  gehoertZuLandForstwirtschaft : Bool
  /-- § 1 Abs 4 lit b: Einwohnerzahl der Gemeinde nach der jeweils letzten Volkszählung. -/
  gemeindeEinwohner : Nat
  /-- § 1 Abs 4 lit b: wird in Einzelpacht vergeben. -/
  einzelpacht : Bool
  /-- § 1 Abs 4 lit c: im Zusammenhang mit der Innehabung einer Wohnung zur Nutzung überlassen. -/
  imZusammenhangMitWohnung : Bool
  /-- § 1 Abs 4 lit d: im Zusammenhang mit einem Dienstverhältnis zur Nutzung überlassen. -/
  imZusammenhangMitDienstverhaeltnis : Bool
  /-- § 1 Abs 4 lit d: die Überlassung beruht auf einem Pachtvertrag (dann greift die Ausnahme nicht, vgl. § 17). -/
  ueberlassungBeruhtAufPachtvertrag : Bool
  /-- § 1 Abs 4 lit e: gegen jederzeitigen Widerruf zur Nutzung überlassen. -/
  jederzeitWiderruflich : Bool
  deriving DecidableEq, Repr

/-- Obergrenze der Fläche: 650 m² (§ 1 Abs 1), oder das baurechtliche Höchstausmaß, wenn es größer als 650 m² ist
    (§ 1 Abs 2: „zulässige Ausmaß eines Kleingartens mit mehr als 650 m 2“).
    **Lesart:** Eine baurechtliche Festsetzung von höchstens 650 m² wird als ‚nicht mehr als 650‘ nicht angewendet; § 1 Abs 2
    nennt nur Festsetzungen „mit mehr als 650 m 2“.
    @key 10011324/p1/abs2 -/
def obergrenzeM2 (baurecht : Option Nat) : Nat :=
  match baurecht with
  | some h => if 650 < h then h else 650
  | none => 650

/-- § 1 Abs 1 und 2: Größe und Zweck sprechen für einen Kleingarten (mehr als 120 m², höchstens die Obergrenze, nicht
    erwerbsmäßige Nutzung oder Erholung).
    @key 10011324/p1/abs1/satz1 -/
def istKleingarten (g : Grundstueck) : Bool :=
  120 < g.flaecheM2 && g.flaecheM2 ≤ obergrenzeM2 g.baurechtHoechstausmass && g.dientNichtErwerbsmaessigOderErholung

/-- § 1 Abs 4: eine der fünf Ausnahmen liegt vor (lit a bis e). lit b: Einwohnerzahl höchstens 5000 („nicht übersteigt“) und
    Einzelpacht; lit d: nur, wenn die Überlassung nicht auf einem Pachtvertrag beruht.
    @key 10011324/p1/abs4/satz1, 10011324/p1/abs4/lita, 10011324/p1/abs4/litb, 10011324/p1/abs4/litc
    @key 10011324/p1/abs4/litd, 10011324/p1/abs4/lite -/
def ausgenommen (g : Grundstueck) : Bool :=
  g.gehoertZuLandForstwirtschaft
  || (g.gemeindeEinwohner ≤ 5000 && g.einzelpacht)
  || g.imZusammenhangMitWohnung
  || (g.imZusammenhangMitDienstverhaeltnis && !g.ueberlassungBeruhtAufPachtvertrag)
  || g.jederzeitWiderruflich

/-- Ob das Kleingartengesetz auf das Grundstück anzuwenden ist. -/
inductive Anwendung where
  /-- Kein Kleingarten nach § 1 Abs 1 und 2 (Größe oder Zweck), **nach dem Gesetzestext ohne Übergangsrecht**: Nach § 20 Abs 2 gilt das Gesetz
      für Verträge, die bei Inkrafttreten bestanden, auch bei abweichendem Ausmaß; für solche Altverträge ist `keinKleingarten` nicht endgültig
      (siehe `KlGG/Uebergang.lean`). -/
  | keinKleingarten
  /-- Ein Kleingarten, aber nach § 1 Abs 4 von der Anwendung des Gesetzes ausgenommen. -/
  | ausgenommen
  /-- Kleingarten auf Eigengrund: § 1 Abs 3, das Gesetz gilt nur, soweit es selbst anderes bestimmt; das Modell entscheidet
      nicht, welche Bestimmungen das sind. -/
  | nurSoweitBestimmt
  /-- Ein Kleingarten, auf den das Gesetz anzuwenden ist. -/
  | anwendbar
  deriving DecidableEq, Repr

/-- § 1: Prüfung in der Reihenfolge Begriff (Abs 1, 2), Ausnahmen (Abs 4), Eigengrund (Abs 3). Die Reihenfolge von Abs 3
    und Abs 4 ist eine Lesart (beide führen dazu, dass die Grundregel des Gesetzes nicht ohne Weiteres gilt).
    @key 10011324/p1/abs3 -/
def anwendung (g : Grundstueck) : Anwendung :=
  if !istKleingarten g then .keinKleingarten
  else if ausgenommen g then .ausgenommen
  else if g.eigengrund then .nurSoweitBestimmt
  else .anwendbar

/-- Ein Beispiel-Grundstück (Pachtgarten, 300 m², Erholung, keine Ausnahme); die Felder sind alle ausdrücklich gesetzt. -/
def muster : Grundstueck :=
  { flaecheM2 := 300, baurechtHoechstausmass := none, dientNichtErwerbsmaessigOderErholung := true,
    eigengrund := false, gehoertZuLandForstwirtschaft := false, gemeindeEinwohner := 20000, einzelpacht := false,
    imZusammenhangMitWohnung := false, imZusammenhangMitDienstverhaeltnis := false,
    ueberlassungBeruhtAufPachtvertrag := true, jederzeitWiderruflich := false }

/-- **Nicht-Leerheit und Größengrenzen, § 1 Abs 1:** 120 m² sind kein Kleingarten, 121 m² schon; 650 m² noch, 651 m² nicht mehr. -/
theorem groesse_grenzen :
    istKleingarten { muster with flaecheM2 := 120 } = false ∧ istKleingarten { muster with flaecheM2 := 121 } = true ∧
    istKleingarten { muster with flaecheM2 := 650 } = true ∧ istKleingarten { muster with flaecheM2 := 651 } = false := by
  decide

/-- **§ 1 Abs 2:** Setzt das Baurecht ein Höchstausmaß über 650 m² fest, gilt es: 800 m² sind dann noch ein Kleingarten, 801 nicht
    mehr. Ein Höchstausmaß von 600 oder 650 m² senkt die Grenze von 650 m² nicht (Lesart, siehe `obergrenzeM2`): 650 m² sind noch ein Kleingarten,
    651 m² nicht. Ein Höchstausmaß von 651 m² hebt die Grenze auf 651. -/
theorem groesse_baurecht_hoeher :
    istKleingarten { muster with flaecheM2 := 800, baurechtHoechstausmass := some 800 } = true ∧
    istKleingarten { muster with flaecheM2 := 801, baurechtHoechstausmass := some 800 } = false ∧
    istKleingarten { muster with flaecheM2 := 650, baurechtHoechstausmass := some 600 } = true ∧
    istKleingarten { muster with flaecheM2 := 651, baurechtHoechstausmass := some 600 } = false ∧
    istKleingarten { muster with flaecheM2 := 651, baurechtHoechstausmass := some 650 } = false ∧
    istKleingarten { muster with flaecheM2 := 651, baurechtHoechstausmass := some 651 } = true ∧
    istKleingarten { muster with flaecheM2 := 652, baurechtHoechstausmass := some 651 } = false := by
  decide

/-- Die Obergrenze ist nie kleiner als 650 m² (§ 1 Abs 1 und 2). -/
theorem obergrenze_mindestens_650 (b : Option Nat) : 650 ≤ obergrenzeM2 b := by
  unfold obergrenzeM2
  cases b with
  | none => exact Nat.le_refl _
  | some h => by_cases hh : 650 < h <;> simp [hh] <;> omega

/-- Ohne Erholungs- oder Nutzungszweck gibt es keinen Kleingarten, auch bei passender Größe (§ 1 Abs 1). -/
theorem kein_zweck_kein_kleingarten (g : Grundstueck) (h : g.dientNichtErwerbsmaessigOderErholung = false) :
    anwendung g = .keinKleingarten := by
  unfold anwendung istKleingarten
  simp [h]

/-- **§ 1 Abs 4 lit b, beide Seiten der Grenze:** Bei 5000 Einwohnern und Einzelpacht ist ausgenommen, bei 5001 nicht; ohne
    Einzelpacht nicht, auch bei kleiner Gemeinde. -/
theorem ausnahme_gemeinde_grenze :
    anwendung { muster with gemeindeEinwohner := 5000, einzelpacht := true } = .ausgenommen ∧
    anwendung { muster with gemeindeEinwohner := 5001, einzelpacht := true } = .anwendbar ∧
    anwendung { muster with gemeindeEinwohner := 5000, einzelpacht := false } = .anwendbar := by
  decide

/-- **§ 1 Abs 4 lit d:** Bei einer Überlassung im Zusammenhang mit einem Dienstverhältnis gilt die Ausnahme nur ohne
    Pachtvertrag; mit Pachtvertrag (§ 17) ist das Gesetz anzuwenden. -/
theorem ausnahme_dienstverhaeltnis :
    anwendung { muster with imZusammenhangMitDienstverhaeltnis := true, ueberlassungBeruhtAufPachtvertrag := false } = .ausgenommen ∧
    anwendung { muster with imZusammenhangMitDienstverhaeltnis := true, ueberlassungBeruhtAufPachtvertrag := true } = .anwendbar := by
  decide

/-- **§ 1 Abs 4 lit a und c:** Zugehörigkeit zu einem land- oder forstwirtschaftlichen Betrieb und Überlassung im Zusammenhang
    mit einer Wohnung nehmen aus. -/
theorem ausnahme_betrieb_wohnung :
    anwendung { muster with gehoertZuLandForstwirtschaft := true } = .ausgenommen ∧
    anwendung { muster with imZusammenhangMitWohnung := true } = .ausgenommen := by
  decide

/-- Jeder Ausgang von `anwendung` wird erreicht (Nicht-Leerheit): kein Kleingarten, ausgenommen, Eigengrund, anwendbar. -/
theorem anwendung_alle_ausgaenge :
    anwendung { muster with flaecheM2 := 100 } = .keinKleingarten ∧
    anwendung { muster with jederzeitWiderruflich := true } = .ausgenommen ∧
    anwendung { muster with eigengrund := true } = .nurSoweitBestimmt ∧
    anwendung muster = .anwendbar := by
  decide

/-! ## § 2: Pachtdauer -/

/-- Die vereinbarte Dauer eines Pachtvertrags: unbestimmt oder bestimmt in Monaten (§ 2 Satz 1).
    @key 10011324/p2/t1/satz1 -/
inductive Pachtdauer where
  /-- Auf unbestimmte Zeit. -/
  | unbestimmt
  /-- Auf bestimmte Zeit, Dauer in Monaten. -/
  | bestimmt (monate : Nat)
  deriving DecidableEq, Repr

/-- Die nach § 2 Satz 2 geltende Dauer in Monaten: eine bestimmte Dauer unter zehn Jahren (120 Monate) gilt als auf zehn
    Jahre geschlossen. `none` = unbestimmte Zeit.
    @key 10011324/p2/t1/satz2 -/
def geltendeDauerMonate : Pachtdauer → Option Nat
  | .unbestimmt => none
  | .bestimmt m => some (if m < 120 then 120 else m)

/-- § 2 Satz 2: Die geltende bestimmte Dauer beträgt mindestens zehn Jahre. -/
theorem geltendeDauer_mindestens_zehn_jahre (m : Nat) :
    ∃ d, geltendeDauerMonate (.bestimmt m) = some d ∧ 120 ≤ d := by
  refine ⟨if m < 120 then 120 else m, rfl, ?_⟩
  by_cases h : m < 120 <;> simp [h] <;> omega

/-- *Ausgewiesen* (entfaltet die Definition). § 2 Satz 2 und RS0116787: Eine Vereinbarung von mindestens zehn Jahren bleibt, wie sie ist (»darüberhinaus jedoch«
    Vertragsfreiheit). -/
theorem geltendeDauer_laenger_bleibt (m : Nat) (h : 120 ≤ m) : geltendeDauerMonate (.bestimmt m) = some m := by
  simp [geltendeDauerMonate, Nat.not_lt.mpr h]

/-- **§ 2, beide Seiten der Grenze:** 119 Monate werden zu 120, 120 bleiben 120, 121 bleiben 121; unbestimmte Zeit bleibt
    unbestimmt. -/
theorem geltendeDauer_grenze :
    geltendeDauerMonate (.bestimmt 119) = some 120 ∧ geltendeDauerMonate (.bestimmt 120) = some 120 ∧
    geltendeDauerMonate (.bestimmt 121) = some 121 ∧ geltendeDauerMonate .unbestimmt = none := by
  decide

/-- **Zu § 2 nach RS0075141 (7 Ob 562/95; die Kette enthält mit 8 Ob 240/01d eine gegenteilige Entscheidung, siehe „Spannungen“):** Ein Vertrag, der nach § 2 als auf zehn Jahre geschlossen gilt, endet nicht
    von selbst, sondern braucht eine Kündigung (»Vertrag mit bedingtem Endtermin«). `endetVonSelbst` ist hier die
    Voraussetzung dafür, dass die Dauer vereinbart und nicht fingiert war: Ein Vertrag mit vereinbarten mindestens 120 Monaten
    ist ein Vertrag mit unbedingtem Endtermin nur, wenn die Parteien das so vereinbart haben (Eingabe `unbedingterEndtermin`; das ist
    eine Annahme des Modells, RS0130823 sagt nur »Auch das KlGG ermöglicht befristete Bestandverträge mit unbedingtem Endtermin.«). Das Modell bildet die Aussage der Fiktion ab:
    die Fiktion allein führt nie zu einem Ende ohne Kündigung. -/
def endetVonSelbst (vereinbart : Pachtdauer) (unbedingterEndtermin : Bool) : Bool :=
  match vereinbart with
  | .unbestimmt => false
  | .bestimmt m => 120 ≤ m && unbedingterEndtermin

/-- *Ausgewiesen* (entfaltet die Definition `endetVonSelbst`). **RS0075141 (7 Ob 562/95):** Wurde eine Dauer unter zehn Jahren vereinbart (also die Fiktion des § 2 angewendet), endet der Vertrag nie
    von selbst, auch wenn die Parteien einen unbedingten Endtermin wollten. -/
theorem zehnJahresFiktion_endet_nicht_von_selbst (m : Nat) (h : m < 120) (b : Bool) :
    endetVonSelbst (.bestimmt m) b = false := by
  simp [endetVonSelbst, Nat.not_le.mpr h]

/-- Nicht-Leerheit zu `endetVonSelbst`: Mit 120 Monaten und unbedingtem Endtermin endet der Vertrag von selbst
    (RS0130823), mit 119 Monaten nicht; ein Vertrag auf unbestimmte Zeit endet nie von selbst, auch mit „unbedingtem Endtermin“ als Eingabe. -/
theorem endetVonSelbst_beispiele :
    endetVonSelbst (.bestimmt 120) true = true ∧ endetVonSelbst (.bestimmt 119) true = false ∧
    endetVonSelbst (.bestimmt 120) false = false ∧
    endetVonSelbst .unbestimmt true = false ∧ endetVonSelbst .unbestimmt false = false := by
  decide

/-! ## § 3: Pachtbeschränkungen -/

/-- Die Lage des Pächters für § 3 Abs 1 (Kleingärten im selben Bundesland). -/
structure Pachtlage where
  /-- Der Pächter ist Inhaber eines Kleingartens im selben Bundesland. -/
  inhaberImBundesland : Bool
  /-- Der Ehegatte des Pächters ist Inhaber eines Kleingartens im selben Bundesland. -/
  ehegatteInhaberImBundesland : Bool
  /-- Der Pächter ist Eigentümer eines Kleingartens im selben Bundesland. -/
  eigentuemerImBundesland : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 1: `true` heißt nur, dass § 3 Abs 1 der Pachtung eines weiteren Kleingartens im selben Bundesland nach den Eingaben
    **nicht entgegensteht**: weder der Pächter noch sein Ehegatte ist Inhaber eines Kleingartens, und der Pächter ist nicht Eigentümer
    eines Kleingartens. Ob die Pachtung sonst zulässig ist (etwa § 3 Abs 2), prüft die Funktion nicht.
    **Lesart:** „dies gilt auch für den Eigentümer“ bezieht sich auf den Pächter selbst; ob auch der Ehegatte als bloßer
    Eigentümer sperrt, sagt der Wortlaut nicht (das Modell sperrt hier nicht). Dass der Ehegatte als Inhaber sperrt, folgt aus
    § 3 Abs 1 („sowie seinem Ehegatten“) und deckt sich mit § 15 Abs 3.
    @key 10011324/p3/abs1 -/
def weitererNachAbs1NichtGesperrt (l : Pachtlage) : Bool :=
  !(l.inhaberImBundesland || l.ehegatteInhaberImBundesland || l.eigentuemerImBundesland)

/-- *Ausgewiesen* (entfaltet die Definition). § 3 Abs 1: Ist der Pächter oder sein Ehegatte schon Inhaber oder der Pächter Eigentümer, sperrt § 3 Abs 1 die Pachtung eines weiteren Kleingartens. -/
theorem weiterer_nie_bei_bestand (l : Pachtlage) (h : l.inhaberImBundesland = true ∨ l.ehegatteInhaberImBundesland = true ∨ l.eigentuemerImBundesland = true) :
    weitererNachAbs1NichtGesperrt l = false := by
  unfold weitererNachAbs1NichtGesperrt
  rcases h with h | h | h <;> simp [h]

/-- Beide Seiten (Nicht-Leerheit): ohne Bestand sperrt § 3 Abs 1 nicht, mit Bestand beim Pächter, beim Ehegatten oder als Eigentümer nicht. -/
theorem weiterer_beispiele :
    weitererNachAbs1NichtGesperrt ⟨false, false, false⟩ = true ∧ weitererNachAbs1NichtGesperrt ⟨true, false, false⟩ = false ∧
    weitererNachAbs1NichtGesperrt ⟨false, true, false⟩ = false ∧ weitererNachAbs1NichtGesperrt ⟨false, false, true⟩ = false := by
  decide

/-- Wer § 3 Abs 2 zufolge Unterpächter oder Einzelpächter sein kann. -/
inductive Pachtpartei where
  /-- Eine einzelne natürliche Person. -/
  | einzelperson
  /-- Ehegatten gemeinsam. -/
  | ehegatten
  /-- Lebensgefährten gemeinsam. -/
  | lebensgefaehrten
  /-- Jede andere Gestaltung (mehrere Personen, juristische Person, Verwandte u. a.). -/
  | andere
  deriving DecidableEq, Repr

/-- § 3 Abs 2: „nur entweder eine einzelne natürliche Person oder [...] Ehegatten oder Lebensgefährten gemeinsam“.
    @key 10011324/p3/abs2 -/
def parteiZulaessig : Pachtpartei → Bool
  | .andere => false
  | _ => true

/-- § 3 Abs 2: Beide Seiten: Einzelperson, Ehegatten und Lebensgefährten sind zulässig, jede andere Gestaltung nicht. -/
theorem partei_beispiele :
    parteiZulaessig .einzelperson = true ∧ parteiZulaessig .ehegatten = true ∧ parteiZulaessig .lebensgefaehrten = true ∧
    parteiZulaessig .andere = false := by
  decide

end AustrianLawLean.KlGG.Begriff
