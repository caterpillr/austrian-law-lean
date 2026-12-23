import AustrianLawLean.FinStrG.Geltung

/-!
# Verfall und Wertersatz (§§ 17, 18, 19, 29 Abs 4, 30 Abs 1, 30a Abs 9 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 17 `NOR40123209`, § 18 `NOR12043049`, § 19 `NOR12049688`, § 29 `NOR40218770`, § 30 `NOR12043061`, § 30a `NOR40273558`.

* **§ 17 Abs 1:** „Auf die Strafe des Verfalls darf nur in den im II. Hauptstück dieses Abschnittes vorgesehenen Fällen erkannt werden.“
* **§ 17 Abs 2:** Dem Verfall unterliegen „a) die Sachen, hinsichtlich derer das Finanzvergehen begangen wurde, samt Umschließungen“; b) benützte Beförderungsmittel und Behältnisse, „wenn diese Gegenstände mit besonderen Vorrichtungen versehen waren, welche die Begehung des Finanzvergehens erleichtert haben“; c) „soweit dies im II. Hauptstück dieses Abschnittes besonders vorgesehen ist“, Geräte, Rohstoffe und Beförderungsmittel, „wenn in ihnen Gegenstände des Finanzvergehens an Stellen verborgen waren, die für die Verwahrung üblicherweise nicht bestimmt sind, oder wenn das betreffende Finanzvergehen wegen der Beschaffenheit der beförderten Sachen ohne Benützung von Beförderungsmitteln nicht hätte begangen werden können. Beförderungsmittel, die dem allgemeinen Verkehr dienen und unabhängig von den Weisungen des Fahrgastes oder Benützers verkehren, unterliegen nicht dem Verfall.“
* **§ 17 Abs 3:** „Weisen andere Personen ihr Eigentum an den Gegenständen nach, so ist auf Verfall nur dann zu erkennen, wenn diesen Personen vorzuwerfen ist, daß sie a) zumindest in auffallender Sorglosigkeit dazu beigetragen haben, daß mit diesen Gegenständen das Finanzvergehen begangen wurde, oder b) beim Erwerb der Gegenstände die deren Verfall begründenden Umstände kannten oder aus auffallender Sorglosigkeit nicht kannten.“ Es genügt, wenn der Vorwurf „eine Person trifft, die für den Eigentümer über den Gegenstand verfügen kann“.
* **§ 17 Abs 4:** „Monopolgegenstände unterliegen dem Verfall ohne Rücksicht darauf, wem sie gehören.“ Ebenso Gegenstände nach Abs 2 lit b, „es sei denn, daß deren Eigentümer nicht an der Tat beteiligt war, ihn auch sonst kein Vorwurf im Sinne des Abs. 3 trifft und die besonderen Vorrichtungen vor der Entscheidung entfernt werden können“.
* **§ 17 Abs 5:** „nachgewiesene Pfandrechte oder Zurückbehaltungsrechte dritter Personen“ sind anzuerkennen, „wenn diese Personen kein Vorwurf im Sinne des Abs. 3 trifft“.
* **§ 17 Abs 6:** „Stünde der Verfall zur Bedeutung der Tat oder zu dem den Täter treffenden Vorwurf außer Verhältnis, so tritt an die Stelle des Verfalls nach Maßgabe des § 19 die Strafe des Wertersatzes. Dies gilt nicht für Beförderungsmittel und Behältnisse der im Abs. 2 lit. b bezeichneten Art, deren besondere Vorrichtungen nicht entfernt werden können, und für Monopolgegenstände, bei welchen […] zu besorgen ist, dass mit ihnen gegen Monopolvorschriften verstoßen wird.“
* **§ 18:** Selbständiges Verfahren, „a) wenn sowohl der Täter als auch andere an der Tat Beteiligte unbekannt sind, b) wenn der Täter oder andere an der Tat Beteiligte zwar bekannt, aber unbekannten Aufenthalts sind und im übrigen die Voraussetzungen […] für die Durchführung einer Hauptverhandlung nicht gegeben sind.“
* **§ 19 Abs 1:** Wertersatz statt Verfall, „a) wenn im Zeitpunkt der Entscheidung feststeht, daß der Verfall unvollziehbar wäre, b) wenn auf Verfall nur deshalb nicht erkannt wird, weil das Eigentumsrecht einer anderen Person berücksichtigt wird, c) in den Fällen des § 17 Abs. 6 erster Satz.“
* **§ 19 Abs 2:** Wertersatz neben dem Verfall, „wenn im Zeitpunkt der Entscheidung noch nicht feststeht, ob der Verfall vollziehbar sein wird, oder wenn Rechte dritter Personen (§ 17 Abs. 5) anerkannt werden“.
* **§ 19 Abs 3:** „Die Höhe des Wertersatzes entspricht dem gemeinen Wert, den die dem Verfall unterliegenden Gegenstände im Zeitpunkt der Begehung des Finanzvergehens hatten; ist dieser Zeitpunkt nicht feststellbar, so ist der Zeitpunkt der Aufdeckung des Finanzvergehens maßgebend. Soweit der Wert nicht ermittelt werden kann, ist auf Zahlung eines dem vermutlichen Wert entsprechenden Wertersatzes zu erkennen.“ Bei anerkannten Rechten Dritter ist er „in der Höhe der anerkannten Forderung auszusprechen“.
* **§ 19 Abs 4 und 5:** „anteilsmäßig aufzuerlegen“ allen, die „vorsätzlich Finanzvergehen hinsichtlich der dem Verfall unterliegenden Gegenstände begangen haben“; außer Verhältnis stehender Wertersatz: „so ist von seiner Auferlegung ganz oder teilweise abzusehen“.
* **§ 29 Abs 4** (ebenso § 30a Abs 9): „Ungeachtet der Straffreiheit ist auf Verfall von Monopolgegenständen zu erkennen. Dies gilt auch für Behältnisse und Beförderungsmittel der im § 17 Abs. 2 lit. b bezeichneten Art, es sei denn, daß die besonderen Vorrichtungen entfernt werden können“; „Ein Wertersatz ist nicht aufzuerlegen.“
* **§ 30 Abs 1:** Zeigt der dritte Eigentümer die Tat rechtzeitig an, ist „ungeachtet des Umstandes, daß diese Personen ein Vorwurf im Sinne des § 17 Abs. 3 trifft, ihr Eigentumsrecht zu berücksichtigen“.

Bis 31. Dezember 2010 (`NOR12054009`) nannte § 17 auch wiederverwendbare Wertzeichen und zählte die Monopole auf; für diese Fassungen ist das Ergebnis `offen`.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 17 (Justiz 64, VwGH 78, VfGH 10 Treffer), § 18 (VwGH 4), § 19 (Justiz 125, VwGH 40); gelesen sind je Abfrage bis zu zwanzig Rechtssätze. Das Bundesfinanzgericht ist nicht durchsucht.

* **VfGH G 114/87:** Ein zwingender Verfall ohne Verhältnismäßigkeitsprüfung ist gleichheitswidrig; seither gibt es § 17 Abs 6 und § 19 Abs 5.
* **VwGH 95/16/0262:** Die »Bedeutung der Tat« richtet sich vor allem nach dem strafbestimmenden Wertbetrag, der »Vorwurf« nach der Schuld; eines von beiden genügt. Ein Missverhältnis liegt vor, »wenn der strafbestimmende Wert weniger als ein Zehntel des Wertersatzes beträgt«. **VwGH 2000/16/0597:** Bei rund 20 % »kann von einem Missverhältnis keine Rede sein«. Dazwischen ist nichts entschieden (`bedeutungNachWertbetrag` ist dort `offen`).
* **VwGH 98/16/0263:** Der Dritte muss sein Eigentum eindeutig nachweisen. Ohne Nachweis steht es dem Verfall nicht entgegen.
* **VwGH 2002/16/0054, 95/16/0115:** Warum der Verfall nicht vollziehbar ist, ist gleichgültig, auch wenn die beschlagnahmten Vögel verendet sind.
* **OGH RS0086284, RS0086277:** Der gemeine Wert ist der inländische Detailverkaufspreis samt Abgaben und Handelsspanne, nicht der Großhandelspreis.
* **OGH RS0132704, RS0132705:** Bei mehreren Verurteilten ist zwingend aufzuteilen; die Summe darf den Betrag nach Abs 3 nicht übersteigen. **OGH RS0106291:** Nur bekannte Beteiligte zählen. **OGH RS0118955:** Zuerst der Anteil, dann die Missverhältnisprüfung.
* **OGH RS0087542, VwGH 92/16/0106:** Nachgezahlte Abgaben wenden Verfall und Wertersatz nicht ab.

## Befunde

* **Wer fremde Sachen verliert** (`fremde_ware_drei_wege`): Bei gewöhnlicher Ware schützt den schuldlosen Dritten sein nachgewiesenes Eigentum, und den Täter trifft Wertersatz. Bei Monopolgegenständen (Tabak) schützt es nie.
* **Selbstanzeige rettet das Schmuggelauto mit festem Versteck nicht** (`selbstanzeige_laesst_verfall`): Straffrei, aber der Wagen verfällt, wenn sich das Versteck nicht entfernen lässt.

## Nicht modelliert

* Welche Finanzvergehen den Verfall androhen (Eingabe `angedroht`; sie liefert `Verfallsdrohung.drohung`), die Beschlagnahme (§ 89), der Ablauf des selbständigen Verfahrens, die Kosten der Entfernung von Vorrichtungen und die Einforderung des Wertersatzes bei anerkannten Rechten aus dem Verwertungserlös.
* Die Gewichtung nach § 19 Abs 6 (Grundsätze der Strafbemessung); Fassungen vor 2011.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 bis 19, 29 Abs 4, 30 Abs 1, 30a Abs 9 FinStrG (Verfall, Eigentum Dritter, Missverhältnis, Wertersatz), VfGH G 114/87, VwGH 95/16/0262, 2000/16/0597, 98/16/0263, OGH RS0086284, RS0132705 | `gegenstaende_faelle`, `fremde_ware_drei_wege`, `missverhaeltnis_grenzen`, `selbstanzeige_laesst_verfall`

namespace AustrianLawLean.FinStrG.Verfall

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Was dem Verfall unterliegt (§ 17 Abs 1 und 2) -/

/-- Die Gegenstände des § 17 Abs 2. -/
inductive Gegenstand where
  /-- lit a: Sache, hinsichtlich derer das Vergehen begangen wurde, samt Umschließung. -/
  | sache
  /-- lit b: Beförderungsmittel oder Behältnis mit besonderen Vorrichtungen, die die Tat erleichtert haben. -/
  | mitVorrichtung
  /-- lit c Z 1: Geräte und Vorrichtungen zur Erzeugung der Sachen. -/
  | erzeugungsgeraet
  /-- lit c Z 2: Rohstoffe, Hilfsstoffe und Halbfabrikate. -/
  | rohstoff
  /-- lit c Z 3: benütztes Beförderungsmittel ohne besondere Vorrichtung. -/
  | befoerderungsmittel
  deriving DecidableEq, Repr

/-- Wem der Gegenstand bei der Entscheidung gehört. -/
inductive Eigentum where
  /-- Täter oder anderer Beteiligter, auch nur als Miteigentümer. -/
  | taeterOderBeteiligter
  /-- Ein Dritter hat sein Eigentum nachgewiesen. -/
  | dritterNachgewiesen
  /-- Ein Dritter behauptet es nur, oder es ist unbekannt. -/
  | nichtNachgewiesen
  deriving DecidableEq, Repr

/-- Lässt sich der Verfall vollziehen (§ 19 Abs 1 lit a, Abs 2)? -/
inductive Vollzug where
  | moeglich
  /-- Es steht fest, dass er unvollziehbar wäre. -/
  | unmoeglich
  /-- Es steht noch nicht fest. -/
  | nochUngewiss
  deriving DecidableEq, Repr

/-- Die Umstände eines Gegenstands bei der Entscheidung. -/
structure Lage where
  gegenstand : Gegenstand
  /-- Der Tatbestand droht den Verfall an, bei lit c auch für diese Art von Gegenstand. -/
  angedroht : Bool
  /-- Monopolgegenstand (§ 2 Abs 3: Tabakmonopol). -/
  monopol : Bool
  /-- Beförderungsmittel des allgemeinen Verkehrs, das unabhängig vom Fahrgast verkehrt. -/
  allgemeinerVerkehr : Bool
  /-- lit c Z 3: Gegenstände waren an unüblicher Stelle verborgen. -/
  verborgen : Wertung
  /-- lit c Z 3: Ohne Beförderungsmittel war die Tat wegen der Beschaffenheit der Sachen nicht möglich. -/
  nurMitBefoerderung : Wertung
  eigentum : Eigentum
  /-- Den dritten Eigentümer oder den für ihn Verfügungsberechtigten trifft ein Vorwurf nach Abs 3. -/
  vorwurfDritter : Wertung
  /-- Die besonderen Vorrichtungen können entfernt werden. -/
  entfernbar : Wertung
  /-- Abs 6: Der Verfall stünde außer Verhältnis. -/
  missverhaeltnis : Wertung
  /-- Abs 6 Satz 2: Bei Monopolgegenständen ist ein weiterer Verstoß zu besorgen. -/
  verstossZuBesorgen : Wertung
  vollzug : Vollzug
  /-- Ein nachgewiesenes Pfand- oder Zurückbehaltungsrecht wird anerkannt (Abs 5). -/
  rechtAnerkannt : Wertung
  deriving DecidableEq, Repr

/-- Musterfall: eigene geschmuggelte Ware des Täters, Verfall angedroht, verhältnismäßig und vollziehbar. -/
def musterWare : Lage :=
  { gegenstand := .sache, angedroht := true, monopol := false, allgemeinerVerkehr := false, verborgen := .nein, nurMitBefoerderung := .nein, eigentum := .taeterOderBeteiligter, vorwurfDritter := .nein,
    entfernbar := .nein, missverhaeltnis := .nein, verstossZuBesorgen := .nein, vollzug := .moeglich, rechtAnerkannt := .nein }

/-- § 17 Abs 1 und 2: Unterliegt der Gegenstand dem Verfall? -/
def unterliegt (l : Lage) : Wertung :=
  if !l.angedroht then .nein else
  match l.gegenstand with
  | .sache | .erzeugungsgeraet | .rohstoff => .ja
  | .mitVorrichtung => Wertung.ofBool (!l.allgemeinerVerkehr)
  | .befoerderungsmittel => if l.allgemeinerVerkehr then .nein else Wertung.oder l.verborgen l.nurMitBefoerderung

/-- Jede Art von Gegenstand einmal, der Linienbus nie. -/
theorem gegenstaende_faelle :
    unterliegt musterWare = .ja ∧ unterliegt { musterWare with angedroht := false } = .nein ∧
    unterliegt { musterWare with gegenstand := .mitVorrichtung } = .ja ∧ unterliegt { musterWare with gegenstand := .mitVorrichtung, allgemeinerVerkehr := true } = .nein ∧
    unterliegt { musterWare with gegenstand := .erzeugungsgeraet } = .ja ∧ unterliegt { musterWare with gegenstand := .rohstoff } = .ja ∧
    unterliegt { musterWare with gegenstand := .befoerderungsmittel } = .nein ∧ unterliegt { musterWare with gegenstand := .befoerderungsmittel, verborgen := .ja } = .ja ∧
    unterliegt { musterWare with gegenstand := .befoerderungsmittel, nurMitBefoerderung := .ja } = .ja ∧ unterliegt { musterWare with gegenstand := .befoerderungsmittel, verborgen := .offen } = .offen ∧
    unterliegt { musterWare with gegenstand := .befoerderungsmittel, verborgen := .ja, allgemeinerVerkehr := true } = .nein := by
  decide

/-! ## Eigentum Dritter (§ 17 Abs 3 und 4, § 30 Abs 1) -/

/-- § 30 Abs 1: Der Vorwurf gegen den Dritten zählt nicht, wenn er die Straftat so rechtzeitig angezeigt hat, dass auch eine Selbstanzeige noch strafbefreiend gewesen wäre. -/
def vorwurfNachAnzeige (rechtzeitigAngezeigt vorwurf : Wertung) : Wertung := Wertung.und vorwurf (Wertung.nicht rechtzeitigAngezeigt)

/-- § 17 Abs 3 und 4: Steht das Eigentum eines Dritten dem Verfall entgegen? Nie bei Monopolgegenständen; bei Vorrichtungen (lit b) nur, wenn sie auch entfernt werden können. -/
def eigentumHindert (l : Lage) : Wertung :=
  if l.monopol || l.eigentum ≠ .dritterNachgewiesen then .nein else
  match l.gegenstand with
  | .mitVorrichtung => Wertung.und (Wertung.nicht l.vorwurfDritter) l.entfernbar
  | _ => Wertung.nicht l.vorwurfDritter

/-- Eigentum: Täter, Dritter mit und ohne Vorwurf, bloße Behauptung, Monopolgegenstand, Vorrichtung; die rechtzeitige Anzeige beseitigt den Vorwurf. -/
theorem eigentum_faelle :
    let d : Lage := { musterWare with eigentum := .dritterNachgewiesen }
    eigentumHindert musterWare = .nein ∧ eigentumHindert d = .ja ∧ eigentumHindert { d with vorwurfDritter := .ja } = .nein ∧ eigentumHindert { d with vorwurfDritter := .offen } = .offen ∧
    eigentumHindert { d with eigentum := .nichtNachgewiesen } = .nein ∧ eigentumHindert { d with monopol := true } = .nein ∧
    eigentumHindert { d with gegenstand := .mitVorrichtung } = .nein ∧ eigentumHindert { d with gegenstand := .mitVorrichtung, entfernbar := .ja } = .ja ∧
    eigentumHindert { d with gegenstand := .mitVorrichtung, entfernbar := .ja, vorwurfDritter := .ja } = .nein ∧
    eigentumHindert { d with vorwurfDritter := vorwurfNachAnzeige .ja .ja } = .ja ∧ eigentumHindert { d with vorwurfDritter := vorwurfNachAnzeige .nein .ja } = .nein := by
  decide

/-! ## Missverhältnis (§ 17 Abs 6, § 19 Abs 5) -/

/-- VwGH 95/16/0262 und 2000/16/0597: Steht der Wert des Gegenstands außer Verhältnis zur Bedeutung der Tat, gemessen am strafbestimmenden Wertbetrag? Unter einem Zehntel ja, ab einem Fünftel nein, dazwischen `offen`. -/
def bedeutungNachWertbetrag (wertbetragCent gegenstandCent : Nat) : Wertung :=
  if 10 * wertbetragCent < gegenstandCent then .ja else if gegenstandCent ≤ 5 * wertbetragCent then .nein else .offen

/-- § 17 Abs 6 Satz 1, § 19 Abs 5: Missverhältnis zur Bedeutung der Tat **oder** zum Vorwurf gegen den Täter. -/
def missverhaeltnisW (zurBedeutung zumVorwurf : Wertung) : Wertung := Wertung.oder zurBedeutung zumVorwurf

/-- Grenzen der Rechtsprechung bei einem Wertbetrag von 1 000 Euro. -/
theorem missverhaeltnis_grenzen :
    bedeutungNachWertbetrag 100000 500000 = .nein ∧ bedeutungNachWertbetrag 100000 500001 = .offen ∧ bedeutungNachWertbetrag 100000 1000000 = .offen ∧ bedeutungNachWertbetrag 100000 1000001 = .ja ∧
    missverhaeltnisW .nein .ja = .ja ∧ missverhaeltnisW .ja .nein = .ja ∧ missverhaeltnisW .nein .nein = .nein := by
  decide

/-- § 17 Abs 6: Tritt wegen Missverhältnisses Wertersatz an die Stelle des Verfalls? Nicht bei Vorrichtungen, die nicht entfernt werden können, und nicht bei Monopolgegenständen, mit denen ein weiterer Verstoß zu besorgen ist. -/
def ersatzWegenMissverhaeltnis (l : Lage) : Wertung :=
  let ausnahme := Wertung.oder (if l.gegenstand = .mitVorrichtung then Wertung.nicht l.entfernbar else .nein) (if l.monopol then l.verstossZuBesorgen else .nein)
  Wertung.und l.missverhaeltnis (Wertung.nicht ausnahme)

/-- Missverhältnis mit und ohne die beiden Ausnahmen. -/
theorem ausnahmen_abs6 :
    let m : Lage := { musterWare with missverhaeltnis := .ja }
    ersatzWegenMissverhaeltnis musterWare = .nein ∧ ersatzWegenMissverhaeltnis m = .ja ∧ ersatzWegenMissverhaeltnis { m with gegenstand := .mitVorrichtung } = .nein ∧
    ersatzWegenMissverhaeltnis { m with gegenstand := .mitVorrichtung, entfernbar := .ja } = .ja ∧ ersatzWegenMissverhaeltnis { m with monopol := true } = .ja ∧
    ersatzWegenMissverhaeltnis { m with monopol := true, verstossZuBesorgen := .ja } = .nein ∧ ersatzWegenMissverhaeltnis { m with verstossZuBesorgen := .ja } = .ja := by
  decide

/-! ## Ergebnis (§ 17 und § 19 Abs 1 und 2) -/

/-- Worauf zu erkennen ist. -/
inductive Folge where
  | keine
  | verfall
  /-- § 19 Abs 2: beides. -/
  | verfallUndWertersatz
  /-- § 19 Abs 1: Wertersatz statt Verfall. -/
  | wertersatz
  | offen
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Ist statt auf Verfall auf Wertersatz zu erkennen? Einer der drei Gründe genügt. -/
def stattVerfall (l : Lage) : Wertung := Wertung.oder (Wertung.ofBool (decide (l.vollzug = .unmoeglich))) (Wertung.oder (eigentumHindert l) (ersatzWegenMissverhaeltnis l))

/-- § 19 Abs 2: Ist neben dem Verfall auf Wertersatz zu erkennen? -/
def nebenVerfall (l : Lage) : Wertung := Wertung.oder (Wertung.ofBool (decide (l.vollzug = .nochUngewiss))) l.rechtAnerkannt

/-- §§ 17 und 19: Verfall, Wertersatz oder beides (Recht seit 1. Jänner 2011, davor `offen`). -/
def folge (recht : Datum) (l : Lage) : Folge :=
  if !seit .novelle2011 recht then .offen else
  match unterliegt l, stattVerfall l, nebenVerfall l with
  | .nein, _, _ => .keine
  | .ja, .ja, _ => .wertersatz
  | .ja, .nein, .ja => .verfallUndWertersatz
  | .ja, .nein, .nein => .verfall
  | _, _, _ => .offen

/-- Alle Ausgänge: jeder Buchstabe des § 19 Abs 1 und jeder Fall des Abs 2. -/
theorem folge_faelle :
    folge ⟨2024, 3, 1⟩ musterWare = .verfall ∧ folge ⟨2024, 3, 1⟩ { musterWare with angedroht := false } = .keine ∧ folge ⟨2024, 3, 1⟩ { musterWare with vollzug := .unmoeglich } = .wertersatz ∧
    folge ⟨2024, 3, 1⟩ { musterWare with eigentum := .dritterNachgewiesen } = .wertersatz ∧ folge ⟨2024, 3, 1⟩ { musterWare with missverhaeltnis := .ja } = .wertersatz ∧
    folge ⟨2024, 3, 1⟩ { musterWare with vollzug := .nochUngewiss } = .verfallUndWertersatz ∧ folge ⟨2024, 3, 1⟩ { musterWare with rechtAnerkannt := .ja } = .verfallUndWertersatz ∧
    folge ⟨2024, 3, 1⟩ { musterWare with missverhaeltnis := .offen } = .offen ∧ folge ⟨2024, 3, 1⟩ { musterWare with rechtAnerkannt := .offen } = .offen ∧
    folge ⟨2011, 1, 1⟩ musterWare = .verfall ∧ folge ⟨2010, 12, 31⟩ musterWare = .offen := by
  decide +kernel

/-- **Befund:** Dieselbe fremde Ware eines schuldlosen Dritten: gewöhnliche Ware bleibt ihm (Wertersatz trifft den Täter), Tabak verfällt, und bei auffallender Sorglosigkeit verliert er auch die gewöhnliche Ware. -/
theorem fremde_ware_drei_wege :
    let d : Lage := { musterWare with eigentum := .dritterNachgewiesen }
    folge ⟨2024, 3, 1⟩ d = .wertersatz ∧ folge ⟨2024, 3, 1⟩ { d with monopol := true } = .verfall ∧ folge ⟨2024, 3, 1⟩ { d with vorwurfDritter := .ja } = .verfall := by
  decide +kernel

/-! ## Rechte Dritter nach dem Verfall (§ 17 Abs 5 und 7) -/

/-- § 17 Abs 5 (mit § 30 Abs 1): Ist das Pfand- oder Zurückbehaltungsrecht eines Dritten anzuerkennen? Sonst erlischt es mit der Rechtskraft (Abs 7). -/
def pfandrechtAnerkannt (nachgewiesen : Bool) (vorwurf rechtzeitigAngezeigt : Wertung) : Wertung :=
  if nachgewiesen then Wertung.nicht (vorwurfNachAnzeige rechtzeitigAngezeigt vorwurf) else .nein

/-- Pfandrecht: nur nachgewiesen und ohne Vorwurf, oder nach rechtzeitiger Anzeige. -/
theorem pfandrecht_p17_faelle :
    pfandrechtAnerkannt true .nein .nein = .ja ∧ pfandrechtAnerkannt false .nein .nein = .nein ∧ pfandrechtAnerkannt true .ja .nein = .nein ∧ pfandrechtAnerkannt true .ja .ja = .ja := by
  decide

/-! ## Selbständiges Verfahren (§ 18) -/

/-- § 18: Ist im selbständigen Verfahren auf Verfall zu erkennen? Nur wenn der Verfall angedroht ist (`angedroht`). lit a: Täter und Beteiligte unbekannt; lit b: bekannt, aber unbekannten Aufenthalts, und eine Verhandlung ohne sie ist nicht möglich. -/
def selbstaendigesVerfahren (angedroht alleUnbekannt bekanntOhneAufenthalt verhandlungMoeglich : Bool) : Bool := angedroht && (alleUnbekannt || (bekanntOhneAufenthalt && !verhandlungMoeglich))

/-- Beide Buchstaben des § 18; ohne angedrohten Verfall nie. -/
theorem selbstaendig_faelle :
    selbstaendigesVerfahren true true false false = true ∧ selbstaendigesVerfahren true false true false = true ∧ selbstaendigesVerfahren true false true true = false ∧ selbstaendigesVerfahren true false false false = false ∧ selbstaendigesVerfahren false true false false = false := by
  decide

/-! ## Höhe und Aufteilung des Wertersatzes (§ 19 Abs 3 bis 5) -/

/-- § 19 Abs 3: Wertersatz in Cent. Ist ein Pfand- oder Zurückbehaltungsrecht anerkannt (§ 17 Abs 5), die Höhe der anerkannten Forderung (Satz 3, `anerkannteForderung`); sonst der gemeine Wert zur Tatzeit, bei nicht feststellbarer Tatzeit zur Zeit der Aufdeckung; ist der Wert nicht zu ermitteln, der vermutliche Wert. -/
def hoehe (anerkannteForderung : Option Nat) (tatzeitFeststellbar : Bool) (wertTatzeit wertAufdeckung : Option Nat) (vermutlich : Nat) : Nat := anerkannteForderung.getD ((if tatzeitFeststellbar then wertTatzeit else wertAufdeckung).getD vermutlich)

/-- § 19 Abs 4 (OGH RS0132705): Hält die Aufteilung auf die Verurteilten den Betrag des Abs 3 ein? -/
def aufteilungZulaessig (hoeheCent : Nat) (anteile : List Nat) : Bool := decide (anteile.sum ≤ hoeheCent)

/-- Höhe in den vier Lagen des Abs 3 Satz 1 und 2, bei anerkannter Forderung (Satz 3) und die Grenze der Aufteilung. -/
theorem hoehe_faelle :
    hoehe none true (some 800) (some 900) 700 = 800 ∧ hoehe none false (some 800) (some 900) 700 = 900 ∧ hoehe none true none (some 900) 700 = 700 ∧ hoehe none false (some 800) none 700 = 700 ∧
    hoehe (some 250) true (some 800) (some 900) 700 = 250 ∧ aufteilungZulaessig 900 [300, 600] = true ∧ aufteilungZulaessig 900 [300, 601] = false := by
  decide

/-! ## Verfall trotz Straffreiheit (§ 29 Abs 4, § 30a Abs 9) -/

/-- Warum der Täter straffrei ist. -/
inductive Straffreiheit where
  /-- § 29. -/
  | selbstanzeige
  /-- § 30a. -/
  | verkuerzungszuschlag
  deriving DecidableEq, Repr

/-- § 29 Abs 4, § 30a Abs 9: Verfällt der Gegenstand, obwohl der Täter straffrei ist? Nur Monopolgegenstände und nicht entfernbare Vorrichtungen; Wertersatz gibt es dann nie. § 30a Abs 9 gibt es seit 30. Dezember 2014 (`NOR40166767`), davor schwieg das Gesetz beim
    Verkürzungszuschlag: `offen`. Vor 2011 `offen` wie `folge`. -/
def verfallTrotzStraffreiheit (recht : Datum) (s : Straffreiheit) (l : Lage) : Wertung :=
  if !seit .novelle2011 recht || (decide (s = .verkuerzungszuschlag) && Datum.lt recht ⟨2014, 12, 30⟩) then .offen else
  Wertung.und (unterliegt l) (if l.monopol then .ja else if l.gegenstand = .mitVorrichtung then Wertung.nicht l.entfernbar else .nein)

/-- **Befund:** Nach der Selbstanzeige bleibt die gewöhnliche Ware beim Anzeiger; Tabak und der Wagen mit nicht entfernbarem Versteck verfallen. Beim Verkürzungszuschlag gilt das erst seit 30. Dezember 2014. -/
theorem selbstanzeige_laesst_verfall :
    let v := verfallTrotzStraffreiheit ⟨2024, 3, 1⟩ .selbstanzeige
    let tabak : Lage := { musterWare with monopol := true }
    v musterWare = .nein ∧ v tabak = .ja ∧ v { musterWare with gegenstand := .mitVorrichtung } = .ja ∧ v { musterWare with gegenstand := .mitVorrichtung, entfernbar := .ja } = .nein ∧ v { tabak with angedroht := false } = .nein ∧
    verfallTrotzStraffreiheit ⟨2014, 12, 30⟩ .verkuerzungszuschlag tabak = .ja ∧ verfallTrotzStraffreiheit ⟨2014, 12, 29⟩ .verkuerzungszuschlag tabak = .offen ∧
    verfallTrotzStraffreiheit ⟨2011, 1, 1⟩ .selbstanzeige tabak = .ja ∧ verfallTrotzStraffreiheit ⟨2010, 12, 31⟩ .selbstanzeige tabak = .offen := by
  decide +kernel

end AustrianLawLean.FinStrG.Verfall
