import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kraftfahrlinien: Betriebspflichtenthebung, Erlöschen, Rechtsnachfolge, Wiedererteilung (§§ 24, 27 bis 29 KflG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Kraftfahrliniengesetz (KflG), Gesetzesnummer 20000098: § 24 (`NOR40074080`, ab 14. Jänner 2006), § 27 (`NOR40170314`, ab 28. Mai 2015), § 28 (`NOR40170315`, ab 28. Mai 2015),
§ 29 (`NOR40170316`, ab 28. Mai 2015).

Zitate:
* **§ 24 Abs 1 und 2 KflG:** „Die Konzessionsbehörde hat den Konzessionsinhaber auf seinen Antrag von der Verpflichtung des § 20 Abs. 1 Z 1 dauernd für den ganzen Betrieb oder einen Teil desselben zu entheben, wenn ihm die
  Weiterführung des Betriebes nicht mehr zugemutet werden kann, oder wenn kein Verkehrsbedürfnis mehr besteht. Bis zur Erteilung der Genehmigung hat der Konzessionsinhaber den Verkehr fahrplangemäß aufrechtzuerhalten.“
  „Die Konzession erlischt hinsichtlich des von der Betriebspflichtenthebung betroffenen Streckenteils.“
* **§ 27 Z 1 KflG:** „bei Tod des Inhabers der Berechtigung, sofern der Aufsichtsbehörde kein Fortbetriebsrecht nach § 28 Abs. 1 angezeigt wird; wenn es sich um keine natürliche Person handelt, bei Untergang des Unternehmens;“
* **§ 28 Abs 1 bis 4 KflG:** „das Fortbetriebsrecht einer natürlichen Person spätestens nach sechs Monaten endet, wenn nicht vorher ein Verkehrsleiter bestellt wird; in begründeten Fällen kann die Behörde eine Verlängerung dieser Frist
  um höchstens drei Monate genehmigen.“ „Im Falle der Geschäftsunfähigkeit des Inhabers der Berechtigung, der die Funktion des Verkehrsleiters innehatte, darf der Sachwalter den Betrieb höchstens sechs Monate weiterführen.
  Danach muss ein Verkehrsleiter bestellt werden, wobei die Aufsichtsbehörde diese Frist um drei Monate verlängern kann.“ „Bei Verschmelzungen, Umwandlungen, Einbringungen, Zusammenschlüssen, Realteilungen und Spaltungen kann
  das ursprüngliche Recht zur Ausübung der Konzession vom bisherigen Konzessionsinhaber auf den Nachfolgeunternehmer übertragen werden, wenn dieser die Voraussetzungen des § 7 Abs. 1 Z 1 und 2 erfüllt.“ „Die Übertragung der
  Konzession nach Abs. 3 ist von der Aufsichtsbehörde (§ 3 Abs. 1 und 2) zu genehmigen, und das Erlöschen der Konzession des bisherigen Konzessionsinhabers ist festzustellen (§ 27 Z 5).“
* **§ 29 Abs 1 und 2 KflG:** „Soll die Konzession für eine Kraftfahrlinie wiedererteilt werden, so ist in Konkurrenz mit einem anderen Konzessionswerber bei sonst gleichem Angebot der bisherige Konzessionsinhaber vor allem zu
  berücksichtigen.“ „Ebenso sind Ersatz- und Nachfolgeverkehre von Schienenbahnen mit öffentlicher Personenbeförderung in Konkurrenz mit einem anderen Konzessionswerber bei sonst gleichem Angebot vor allem zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 27 bis 29 in der modellierten Fassung seit 28. Mai 2015 (BGBl. I Nr. 58/2015); die Fristfunktionen geben für frühere Anlässe `none`.
Die Funktionen mit dem Namensende `Am` und jene mit Datum geben vor dem Beginn der modellierten Fassung `none`; frühere Fassungen sind nicht modelliert. Die Funktionen ohne Datum bilden den Wortlaut der am 28. Dezember 2026
geltenden Fassung ab. Die Übergangsbestimmungen (§§ 52 und 53: alte Konzessionen und Anträge) sind nicht modelliert.

## Rechtsprechung

* VwGH 18. 2. 2015, 2012/03/0128 (ECLI:AT:VWGH:2015:2012030128.X01): »§ 29 Abs 1 KflG 1999 sieht zwar vor, dass im Fall der Wiedererteilung der bisherige Konzessionsinhaber in Konkurrenz mit einem anderen Konzessionswerber bei sonst gleichem Angebot vor allem zu berücksichtigen ist.« Das Anhörungsrecht des § 5 gilt
  trotzdem auch im Verfahren über die Wiedererteilung (Verfahren: Modul `AustrianLawLean.KflG.Konzession`).
* VwGH 8. 9. 2011, 2011/03/0102 (ECLI:AT:VWGH:2011:2011030102.X07), zur damaligen Rechtslage: Will der Inhaber die Linie eigenwirtschaftlich führen, wird die Konzession nur im Verfahren nach § 5 (in Verbindung mit § 29) neu erteilt, unabhängig vom Ausgang eines Vergabeverfahrens.
* Für §§ 24, 27 und 28 fand die Normsuche (`KflG 1999 §24`, `§27`, `§28`; VwGH, 28. 12. 2026) keinen Rechtssatz. Die Normsuche erfasst nicht jede Entscheidung; Treffer der Wortsuche zu § 28 in Entscheidungstexten sind nicht gelesen.

## Annahmen (Lesart)

* **Beginn der sechs Monate (§ 28 Abs 1):** Der Text nennt keinen Tag. Eingabe ist der Tag, an dem das Fortbetriebsrecht beginnt (§§ 41 bis 43 GewO 1994, nicht modelliert). Für den
  Fortbetrieb durch die Verlassenschaft nennt Abs 1 diese Frist nicht: Sie gilt für das Fortbetriebsrecht „einer natürlichen Person“.
* **Wochenende am Fristende:** An das Ende knüpft eine Handlung (Bestellung des Verkehrsleiters), ob Art 5 EuFrÜb oder § 903 ABGB das Ende verschiebt, sagt der Text nicht: Das Ende liegt zwischen dem rechnerischen und dem verschobenen
  Tag (`Ende.offen`), dazwischen ist das Ergebnis `offen`.
* **Verlängerung:** Ob sie vom Ende der sechs Monate läuft (Beginn 31. August: bis 28. Mai) oder mit diesen zusammen eine Frist von neun Monaten ist
  (bis 31. Mai), sagt der Text nicht; dazwischen `offen`.
* **Geschäftsunfähigkeit (§ 28 Abs 2):** Die Behörde „kann“ die Frist „um drei Monate“ verlängern; eine kürzere Verlängerung nennt der Satz nicht (`none`). Die Eingabe `sachwalter` setzt voraus, dass der Inhaber die Funktion des
  Verkehrsleiters innehatte.
* **§ 29:** „vor allem zu berücksichtigen“ ist ein Vorrang bei sonst gleichem Angebot, keine Pflicht zur Erteilung; treffen Abs 1 und Abs 2 auf verschiedene Werber zu, ordnet der Text keine Reihenfolge an (`.offen`).

## Befunde

* **Tod beendet die Konzession nicht, wenn das Fortbetriebsrecht angezeigt ist (`tod_mit_anzeige`).**
* **Enthebung trifft nur den betroffenen Streckenteil (`enthebung_nur_streckenteil`).**
* **Übertragung braucht die Genehmigung (`uebertragung_braucht_genehmigung`):** Ohne Genehmigung der Aufsichtsbehörde wird die Konzession nicht übertragen.

## Nicht modelliert

* Die §§ 41 bis 43 GewO 1994 (wer das Fortbetriebsrecht hat), das Ermessen bei der Verlängerung, § 26 (Amtshilfe).
* § 29 Abs 2 Satz 2.
* § 25 (Widerruf): Modul `AustrianLawLean.KflG.Konzession`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24 und 27 bis 29 KflG (Enthebung von der Betriebspflicht, Erlöschen der Berechtigung, Fortbetrieb und Übertragung, Vorrang bei der Wiedererteilung) | `tod_mit_anzeige`, `enthebung_nur_streckenteil`, `uebertragung_braucht_genehmigung`

namespace AustrianLawLean.KflG.Erloeschen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- §§ 27 bis 29 in der Fassung BGBl. I Nr. 58/2015 gelten ab dem 28. Mai 2015. -/
def fassungAb : Datum := ⟨2015, 5, 28⟩

/-! ## Enthebung von der Betriebspflicht (§ 24) -/

/-- § 24 Abs 1 Satz 1 KflG: Hat die Behörde zu entheben? Auf Antrag, wenn die Weiterführung nicht mehr zugemutet werden kann oder kein Verkehrsbedürfnis mehr besteht. -/
def zuEntheben (antrag : Bool) (nichtMehrZumutbar keinVerkehrsbeduerfnis : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool antrag) (Wertung.oder nichtMehrZumutbar keinVerkehrsbeduerfnis)

/-- § 24 Abs 1 Satz 2 KflG: Bis zur Genehmigung der Enthebung ist der Verkehr fahrplangemäß aufrechtzuerhalten. `false` betrifft nur den Teil, für den enthoben wurde (§ 24 Abs 2). -/
def verkehrAufrechtzuerhalten (enthebungGenehmigt : Bool) : Bool := !enthebungGenehmigt

/-! ## Erlöschen (§ 27) -/

/-- Ein Anlass des § 27. -/
inductive Anlass where
  /-- Z 1: Tod einer natürlichen Person. -/
  | tod (fortbetriebsrechtAngezeigt : Bool)
  /-- Z 1 letzter Halbsatz: Untergang des Unternehmens, wenn der Inhaber keine natürliche Person ist. -/
  | untergang
  /-- Z 2: Widerruf (§ 25). -/
  | widerruf
  /-- Z 3: Ablauf der Konzessionsdauer. -/
  | ablauf
  /-- Z 4: Enthebung von der Betriebspflicht (§ 24 Abs 2). -/
  | enthebung (ganzerBetrieb : Bool)
  /-- Z 5: Übertragung (§ 28 Abs 3), genehmigt (§ 28 Abs 4). -/
  | uebertragung
  /-- Z 6: Ende des Vertrags zwischen Besteller und Unternehmer (§ 23 Abs 4 und 6). -/
  | vertragsende
  deriving DecidableEq, Repr

/-- Wie weit die Berechtigung erlischt. -/
inductive Umfang where
  | ganz
  | betroffenerStreckenteil
  /-- Der Anlass lässt die Berechtigung bestehen (Fortbetriebsrecht angezeigt). -/
  | besteht
  deriving DecidableEq, Repr

/-- § 27 in Verbindung mit § 24 Abs 2 KflG. -/
def erlischt : Anlass → Umfang
  | .tod angezeigt => if angezeigt then .besteht else .ganz
  | .enthebung ganzer => if ganzer then .ganz else .betroffenerStreckenteil
  | .untergang | .widerruf | .ablauf | .uebertragung | .vertragsende => .ganz

/-- Mit angezeigtem Fortbetriebsrecht erlischt die Berechtigung durch den Tod nicht. -/
theorem tod_mit_anzeige (a : Bool) : erlischt (.tod a) = .besteht ↔ a = true := by cases a <;> decide

/-- Eine Teilenthebung lässt die Konzession für den Rest bestehen. -/
theorem enthebung_nur_streckenteil (g : Bool) : erlischt (.enthebung g) = .betroffenerStreckenteil ↔ g = false := by cases g <;> decide

example : zuEntheben true .ja .nein = .ja ∧ zuEntheben true .nein .ja = .ja ∧ zuEntheben true .nein .nein = .nein ∧
    zuEntheben true .offen .nein = .offen ∧ zuEntheben false .ja .ja = .nein := by decide
example : verkehrAufrechtzuerhalten false = true ∧ verkehrAufrechtzuerhalten true = false := by decide
example : erlischt .widerruf = .ganz ∧ erlischt .ablauf = .ganz ∧ erlischt .untergang = .ganz ∧ erlischt .uebertragung = .ganz ∧ erlischt .vertragsende = .ganz := by decide

/-! ## Fortbetrieb und Geschäftsunfähigkeit (§ 28 Abs 1 und 2) -/

/-- Wer den Betrieb ohne Verkehrsleiter weiterführt. -/
inductive Weiterfuehrung where
  /-- § 28 Abs 1: Fortbetriebsrecht einer natürlichen Person nach dem Tod des Inhabers. -/
  | fortbetrieb
  /-- § 28 Abs 2: Sachwalter eines geschäftsunfähigen Inhabers, der die Funktion des Verkehrsleiters innehatte. -/
  | sachwalter
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 2 KflG: Welche genehmigte Verlängerung in Monaten lässt der Text zu? Abs 1: höchstens drei; Abs 2: keine oder drei. -/
def verlaengerungZulaessig : Weiterfuehrung → Nat → Bool
  | .fortbetrieb, m => decide (m ≤ 3)
  | .sachwalter, m => m == 0 || m == 3

/-- § 28 Abs 1 und 2 KflG: Ist die Weiterführung ohne Verkehrsleiter am Tag `tag` noch zulässig? Sechs Monate, dazu die genehmigte Verlängerung `verlaengerungMonate`, gerechnet vom Ende der sechs Monate.
Das Ende liegt zwischen dem rechnerischen und dem nach Art 5 EuFrÜb verschobenen Tag (offene Lesart). `none` vor der Fassung oder bei einer Verlängerung, die der Text nicht nennt. -/
def weiterfuehrungOhneVerkehrsleiter (wer : Weiterfuehrung) (beginn tag : Datum) (verlaengerungMonate : Nat) : Option Wertung :=
  if !(Datum.le fassungAb beginn) || Datum.lt tag ⟨2000, 1, 1⟩ || !verlaengerungZulaessig wer verlaengerungMonate then none
  else
    let t1 := Datum.toTag ((beginn.plusMonate 6).plusMonate verlaengerungMonate)
    let t2 := Datum.toTag (beginn.plusMonate (6 + verlaengerungMonate))
    some ((Ende.aus (min t1 t2) (Regel.zivilrecht.ende argKalender (max t1 t2)).spaet).rechtzeitig (Datum.toTag tag))

/-- Beginn 10. März 2026 (Dienstag): Am 10. September 2026 (Donnerstag) noch zulässig, am 11. nicht mehr; mit drei Monaten Verlängerung bis 10. Dezember 2026. Mehr als drei Monate gibt es nicht, beim Sachwalter auch nicht einen. -/
theorem fortbetrieb_grenzen :
    weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ 0 = some .ja ∧ weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ 0 = some .nein ∧
    weiterfuehrungOhneVerkehrsleiter .sachwalter ⟨2026, 3, 10⟩ ⟨2026, 12, 10⟩ 3 = some .ja ∧ weiterfuehrungOhneVerkehrsleiter .sachwalter ⟨2026, 3, 10⟩ ⟨2026, 12, 11⟩ 3 = some .nein ∧
    weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2026, 3, 10⟩ ⟨2026, 12, 11⟩ 4 = none ∧ weiterfuehrungOhneVerkehrsleiter .sachwalter ⟨2026, 3, 10⟩ ⟨2026, 10, 1⟩ 1 = none ∧
    weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2015, 5, 27⟩ ⟨2015, 6, 1⟩ 0 = none := by
  decide +kernel

/-- Monatsende: Nach Beginn am 31. August 2026 reicht die Frist sicher bis 28. Mai 2027 (sechs Monate, dann drei). Ob sie als neun Monate bis
    31. Mai 2027 läuft, ordnet der Text nicht an: dazwischen `offen`, danach `nein`. -/
theorem fortbetrieb_monatsende :
    weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2026, 8, 31⟩ ⟨2027, 5, 28⟩ 3 = some .ja ∧ weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2026, 8, 31⟩ ⟨2027, 5, 31⟩ 3 = some .offen ∧
    weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2026, 8, 31⟩ ⟨2027, 6, 1⟩ 3 = some .nein := by
  decide +kernel

/-- Endet die Frist an einem Sonntag (Beginn 14. März 2025, Ende 14. September 2025), ist der folgende Montag offen. -/
theorem fortbetrieb_wochenende :
    weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2025, 3, 14⟩ ⟨2025, 9, 14⟩ 0 = some .ja ∧ weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2025, 3, 14⟩ ⟨2025, 9, 15⟩ 0 = some .offen ∧
    weiterfuehrungOhneVerkehrsleiter .fortbetrieb ⟨2025, 3, 14⟩ ⟨2025, 9, 16⟩ 0 = some .nein := by
  decide +kernel

/-! ## Übertragung der Konzession (§ 28 Abs 3 und 4) -/

/-- Die Umgründungen des § 28 Abs 3 und, als Gegenprobe, der bloße Verkauf, den die Bestimmung nicht nennt. -/
inductive Vorgang where
  | verschmelzung
  | umwandlung
  | einbringung
  | zusammenschluss
  | realteilung
  | spaltung
  | verkauf
  deriving DecidableEq, Repr

/-- Ergebnis der Übertragung. -/
inductive Uebertragung where
  /-- Alle Voraussetzungen samt Genehmigung: Die Konzession ist übertragen, die alte erlischt (§ 27 Z 5). -/
  | uebertragen
  /-- Übertragbar, aber noch nicht genehmigt. -/
  | genehmigungFehlt
  /-- Der Nachfolger erfüllt § 7 Abs 1 Z 1 und 2 nicht. -/
  | voraussetzungenFehlen
  /-- Offen, ob der Nachfolger die Voraussetzungen erfüllt. -/
  | offen
  /-- Der Vorgang ist in § 28 Abs 3 nicht genannt; die Bestimmung regelt ihn nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 28 Abs 3 und 4 KflG. `voraussetzungen7`: der Nachfolger erfüllt § 7 Abs 1 Z 1 und 2. -/
def uebertragung (v : Vorgang) (voraussetzungen7 : Wertung) (genehmigt : Bool) : Uebertragung :=
  if v = .verkauf then .nichtGeregelt
  else match voraussetzungen7 with
    | .nein => .voraussetzungenFehlen
    | .offen => .offen
    | .ja => if genehmigt then .uebertragen else .genehmigungFehlt

/-- Übertragen ist die Konzession nur mit Genehmigung. -/
theorem uebertragung_braucht_genehmigung (v : Vorgang) (w : Wertung) (g : Bool) (h : uebertragung v w g = .uebertragen) : g = true ∧ w = .ja ∧ v ≠ .verkauf := by
  cases v <;> cases w <;> cases g <;> first | exact ⟨rfl, rfl, by decide⟩ | exact absurd h (by decide)

example : uebertragung .spaltung .ja true = .uebertragen ∧ uebertragung .spaltung .ja false = .genehmigungFehlt ∧ uebertragung .verschmelzung .nein true = .voraussetzungenFehlen ∧
    uebertragung .einbringung .offen true = .offen ∧ uebertragung .verkauf .ja true = .nichtGeregelt := by decide

/-! ## Vorrang bei der Wiedererteilung (§ 29) -/

/-- Wen die Behörde bei sonst gleichem Angebot vor allem berücksichtigt. -/
inductive Vorrang where
  | ersterWerber
  | zweiterWerber
  /-- Keiner der beiden hat einen Vorrang aus § 29. -/
  | keiner
  /-- Beide Absätze treffen auf verschiedene Werber zu, oder die Angebote sind vielleicht gleich. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Eigenschaften eines Konzessionswerbers nach § 29. -/
structure Werber where
  /-- Abs 1: bisheriger Konzessionsinhaber dieser Linie, die wiedererteilt werden soll. -/
  bisherigerInhaber : Bool
  /-- Abs 2: Ersatz- oder Nachfolgeverkehr einer Schienenbahn. -/
  schienenErsatz : Bool

/-- § 29 Abs 1 und 2 KflG. `sonstGleich`: die Angebote sind im Übrigen gleich. Ohne gleiches Angebot gibt § 29 keinen Vorrang. -/
def vorrang (a b : Werber) (sonstGleich : Wertung) : Vorrang :=
  let va := a.bisherigerInhaber || a.schienenErsatz
  let vb := b.bisherigerInhaber || b.schienenErsatz
  if va = vb then (if va && sonstGleich != .nein then .offen else .keiner)
  else match sonstGleich with
    | .ja => if va then .ersterWerber else .zweiterWerber
    | .nein => .keiner
    | .offen => .offen

/-- Bei ungleichen Angeboten gibt § 29 niemandem den Vorrang. -/
theorem kein_vorrang_bei_ungleichem_angebot (a b : Werber) : vorrang a b .nein = .keiner := by
  cases a with | mk a1 a2 => cases b with | mk b1 b2 => cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide

/-- Muster: der bisherige Inhaber und ein neuer Werber. -/
def musterBisher : Werber := ⟨true, false⟩

/-- Muster: ein neuer Werber ohne Vorrang. -/
def musterNeu : Werber := ⟨false, false⟩

example : vorrang musterBisher musterNeu .ja = .ersterWerber ∧ vorrang musterNeu musterBisher .ja = .zweiterWerber ∧ vorrang musterNeu musterNeu .ja = .keiner ∧
    vorrang musterBisher musterNeu .offen = .offen ∧ vorrang musterBisher ⟨false, true⟩ .ja = .offen := by decide

/-! ## Stichtag

§ 24 gilt in dieser Fassung seit 14. Jänner 2006, die §§ 27 bis 29 seit 28. Mai 2015. -/

/-- Ein Ergebnis gilt nur ab dem Beginn der modellierten Fassung; für frühere Tage `none`. -/
def seit {α : Type} (beginn stichtag : Datum) (ergebnis : α) : Option α :=
  if Datum.le beginn stichtag then some ergebnis else none

/-- § 24 Abs 1 Satz 1 KflG am Stichtag. -/
def zuEnthebenAm (stichtag : Datum) (antrag : Bool) (nichtMehrZumutbar keinVerkehrsbeduerfnis : Wertung) : Option Wertung :=
  seit ⟨2006, 1, 14⟩ stichtag (zuEntheben antrag nichtMehrZumutbar keinVerkehrsbeduerfnis)

/-- § 27 KflG; `stichtag` ist der Tag des Anlasses. -/
def erlischtAm (stichtag : Datum) (a : Anlass) : Option Umfang := seit fassungAb stichtag (erlischt a)

/-- § 28 Abs 3 und 4 KflG am Stichtag. -/
def uebertragungAm (stichtag : Datum) (v : Vorgang) (voraussetzungen7 : Wertung) (genehmigt : Bool) : Option Uebertragung :=
  seit fassungAb stichtag (uebertragung v voraussetzungen7 genehmigt)

/-- § 29 KflG am Stichtag. -/
def vorrangAm (stichtag : Datum) (a b : Werber) (sonstGleich : Wertung) : Option Vorrang := seit fassungAb stichtag (vorrang a b sonstGleich)

example : zuEnthebenAm ⟨2006, 1, 13⟩ true .ja .ja = none ∧ zuEnthebenAm ⟨2006, 1, 14⟩ true .ja .ja = some .ja := by decide
example : erlischtAm ⟨2015, 5, 27⟩ .ablauf = none ∧ erlischtAm ⟨2015, 5, 28⟩ .ablauf = some .ganz := by decide
example : uebertragungAm ⟨2015, 5, 27⟩ .spaltung .ja true = none ∧ vorrangAm ⟨2015, 5, 28⟩ musterBisher musterNeu .ja = some .ersterWerber := by decide

/- Anwendungen der allgemeinen Sätze. -/
example : erlischt (.tod true) = .besteht := (tod_mit_anzeige true).2 rfl
example : erlischt (.enthebung false) = .betroffenerStreckenteil := (enthebung_nur_streckenteil false).2 rfl
example : true = true ∧ Wertung.ja = .ja ∧ Vorgang.spaltung ≠ .verkauf := uebertragung_braucht_genehmigung .spaltung .ja true (by decide)
example : vorrang musterBisher musterNeu .nein = .keiner := kein_vorrang_bei_ungleichem_angebot musterBisher musterNeu

end AustrianLawLean.KflG.Erloeschen
