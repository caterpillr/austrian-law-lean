import AustrianLawLean.BDG.UrlaubVerbrauch
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bundesbeamte: Pflegefreistellung, Familienhospiz, Sabbatical, Rehabilitation, Kur und Schutz (§§ 76, 78d bis 79b BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 76 (`NOR40274169`), § 78d (`NOR40206327`), § 78e (`NOR40230005`), § 78f (`NOR40265569`), § 79 (`NOR40274171`),
§ 79a (`NOR40250361`), § 79b (`NOR40265552`). Die Fassungen zum 1. Jänner 2029 lauten gleich;
eine Novelle vom Dezember 2026 zu diesen Paragrafen ist nicht kundgemacht.
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Beamtinnen und Beamte des Bundes (nicht Vertragsbedienstete, Landes- und Gemeindebeamte, Richterinnen und Richter). § 1a wendet
§ 76 Abs 2 sinngemäß auf eingetragene Partnerinnen und Partner an; § 78d Abs 1 verweist auf § 76 Abs 2.

Ergänzend gelesen ist § 1a (Fassung vom 1. Jänner 2027, `NOR40154470`).

Zitate:
* **§ 76 Abs 3 BDG:** „Die Pflegefreistellung nach Abs. 1 darf im Kalenderjahr das Ausmaß der regelmäßigen Wochendienstzeit des Beamten … nicht
  übersteigen.“
* **§ 76 Abs 4 BDG:** „Darüber hinaus besteht … Anspruch auf Pflegefreistellung bis zum Höchstausmaß einer weiteren Woche …“
* **§ 78d Abs 1 BDG:** „… für einen bestimmten, drei Monate nicht übersteigenden Zeitraum …“ und „… die Gesamtdauer der Maßnahmen pro
  Anlassfall sechs Monate nicht überschreiten darf.“
* **§ 78e Abs 3 BDG:** „Die Freistellung darf im Falle einer zwei- oder dreijährigen Rahmenzeit erst nach Zurücklegung einer einjährigen und im
  Falle einer vier- oder fünfjährigen Rahmenzeit erst nach Zurücklegung einer zweijährigen Dienstleistungszeit angetreten werden.“
* **§ 78f Abs 1 BDG:** „… für höchstens vier Wochen pro Kalenderjahr zum Zweck der notwendigen Begleitung des Kindes Anspruch auf
  Dienstfreistellung gegen Entfall der Bezüge.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §76" --gericht Vwgh --text` (5 Treffer, vier gelesen).
* **VwGH 93/12/0103 (ECLI:AT:VWGH:1996:1993120103.X03):** »enthält - abweichend von § 39 Abs 2 AVG - eine Beweislastregel zu Lasten des
  Beamten, der den Nachweis für das Vorliegen der Anspruchsvoraussetzungen für die angestrebte bzw in Anspruch genommene Pflegefreistellung zu
  erbringen hat« („nachweislich“). Daher ist der Nachweis eine Eingabe.
* **VwGH 96/12/0030 (ECLI:AT:VWGH:1996:1996120030.X01):** Die Pflegefreistellung setzt eine Verpflichtung zur Dienstleistung voraus, die
  während eines Urlaubs nicht besteht. Der Rechtssatz stammt von 1996; seit wann § 71 Abs 6 die Urlaubsunterbrechung für Pflege regelt, wurde
  nicht geprüft. Nicht als Eingabe modelliert.
Zu §§ 78d bis 79b nicht abgefragt.

## Annahmen und Lesarten

* § 76 Abs 4: „Das zwölfte Lebensjahr noch nicht überschritten“ ist ein Alter unter zwölf vollendeten Jahren (Gegenlesart: noch bis zum
  13. Geburtstag). § 76 Abs 1 Z 3: „zehnte Lebensjahr noch nicht vollendet“ ist ein Alter unter zehn Jahren.
* § 76 Abs 3 und 4: Das Wochenausmaß ist die regelmäßige Wochendienstzeit in Stunden; bereits verbrauchte Zeiten (auch aus einem
  unmittelbar vorangegangenen Vertragsverhältnis zum Bund, Abs 7, und aus Urlaubsunterbrechungen, Abs 9) sind Eingaben.
* § 78f Abs 3: Die Frist von einer Woche ist eine Handlungsfrist gegenüber der Behörde (§ 33 Abs 2 AVG, § 1 DVG).

## Nicht modelliert

* Ob Pflege notwendig, eine Person schwerst erkrankt, ein Grund glaubhaft oder ein dienstliches Interesse wichtig ist, ist Wertung oder Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76, 78d bis 79b BDG (Pflegefreistellung, Hospiz, Sabbatical, Reha, Kur, Schutz), VwGH 93/12/0103 | `bdg_pflegefreistellung_hoechstens_zwei_wochen`, `bdg_hospiz_hoechstdauer`, `bdg_sabbatical_frueheste_freistellung`

namespace AustrianLawLean.BDG.Freistellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.UrlaubVerbrauch (Gewaehrung)

/-! ## Pflegefreistellung (§ 76) -/

/-- Verhältnis der gepflegten Person zum Beamten. -/
inductive Person where
  /-- Ehegattin, Ehegatte oder (§ 1a) eingetragene Partnerin oder Partner. -/
  | ehegatteOderEP
  /-- In gerader Linie Verwandte. -/
  | geradeLinie
  /-- Geschwister. -/
  | geschwister
  /-- Stief-, Wahl- oder Pflegekind. -/
  | stiefWahlPflegekind
  /-- Person, mit der der Beamte in Lebensgemeinschaft lebt. -/
  | lebensgefaehrte
  /-- Sonstige Person. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 76 Abs 2: nahe Angehörige.
    @key p76/abs2 -/
def naherAngehoeriger : Person → Bool
  | .sonstige => false
  | _ => true

example : naherAngehoeriger .ehegatteOderEP = true ∧ naherAngehoeriger .geradeLinie = true ∧ naherAngehoeriger .geschwister = true ∧
    naherAngehoeriger .stiefWahlPflegekind = true ∧ naherAngehoeriger .lebensgefaehrte = true ∧ naherAngehoeriger .sonstige = false := by
  decide

/-- Die Anlässe des § 76 Abs 1. -/
inductive Anlass where
  /-- Z 1: notwendige Pflege einer erkrankten oder verunglückten Person: nahe angehörig oder im gemeinsamen Haushalt. -/
  | pflege (p : Person) (gemeinsamerHaushalt : Bool)
  /-- Z 2: Betreuung eines Kindes (eigen, Wahl, Pflege, Stief oder des Lebensgefährten), weil die ständige Betreuungsperson aus den Gründen des
      § 15d Abs 2 Z 1 bis 4 MSchG ausfällt. -/
  | betreuungAusfall (erfasstesKind gruendeMSchG : Bool)
  /-- Z 3: Begleitung des erkrankten Kindes beim stationären Aufenthalt; `alter` in vollendeten Jahren. -/
  | begleitung (erfasstesKind : Bool) (alter : Nat)
  deriving DecidableEq, Repr

/-- § 76 Abs 1: Anspruch auf Pflegefreistellung bei nachgewiesener Verhinderung.
    @key p76/abs1/satz1 @key p76/abs1/z1 @key p76/abs1/z2 @key p76/abs1/z3 -/
def anlassErfuellt (nachgewiesen : Bool) : Anlass → Bool
  | .pflege p hh => nachgewiesen && (naherAngehoeriger p || hh)
  | .betreuungAusfall k g => nachgewiesen && k && g
  | .begleitung k a => nachgewiesen && k && decide (a < 10)

example : anlassErfuellt true (.pflege .geschwister false) = true ∧ anlassErfuellt true (.pflege .sonstige true) = true ∧
    anlassErfuellt true (.pflege .sonstige false) = false ∧ anlassErfuellt false (.pflege .geschwister true) = false ∧
    anlassErfuellt true (.betreuungAusfall true true) = true ∧ anlassErfuellt true (.betreuungAusfall true false) = false ∧
    anlassErfuellt true (.betreuungAusfall false true) = false ∧ anlassErfuellt false (.betreuungAusfall true true) = false ∧
    anlassErfuellt true (.begleitung true 9) = true ∧ anlassErfuellt true (.begleitung true 10) = false ∧
    anlassErfuellt true (.begleitung false 3) = false ∧ anlassErfuellt false (.begleitung true 3) = false := by decide

/-- § 76 Abs 4 Z 2 und Abs 10: Gibt es die zweite Woche für dieses Kind? Erkranktes Kind (auch Wahl-, Pflege-, Stiefkind oder Kind des
    Lebensgefährten) im gemeinsamen Haushalt, unter zwölf oder mit erhöhter Familienbeihilfe; für das eigene, Wahl- oder Pflegekind (Abs 10)
    auch ohne gemeinsamen Haushalt.
    @key p76/abs4/z2 @key p76/abs10 -/
def zweiteWocheKind (eigenesOderWahlPflege imHaushalt : Bool) (alter : Nat) (erhoehteFamilienbeihilfe : Bool) : Bool :=
  (imHaushalt || eigenesOderWahlPflege) && (decide (alter < 12) || erhoehteFamilienbeihilfe)

example : zweiteWocheKind false true 11 false = true ∧ zweiteWocheKind false true 12 false = false ∧ zweiteWocheKind false true 30 true = true ∧
    zweiteWocheKind false false 5 false = false ∧ zweiteWocheKind true false 5 false = true ∧ zweiteWocheKind true false 12 false = false := by
  decide

/-- § 76 Abs 3 und 4: Noch zustehende Stunden in diesem Kalenderjahr. Erste Woche für alle Anlässe; eine weitere nur, wenn die erste verbraucht
    ist und die Voraussetzung der zweiten Woche vorliegt. Für `verbraucht` zählen auch Zeiten nach Abs 7 und 9.
    @key p76/abs3 @key p76/abs4/satz1 @key p76/abs4/z1 @key p76/abs7/satz1 @key p76/abs9 -/
def reststunden (wochenstunden verbraucht : Nat) (kindZweiteWoche : Bool) : Nat :=
  (if kindZweiteWoche && decide (wochenstunden ≤ verbraucht) then 2 * wochenstunden else wochenstunden) - verbraucht

/-- Befund: Auch mit Kind gibt es höchstens zwei Wochen im Jahr. -/
theorem bdg_pflegefreistellung_hoechstens_zwei_wochen (w v : Nat) (k : Bool) : reststunden w v k + v ≤ 2 * w ∨ 2 * w < v := by
  unfold reststunden
  split <;> omega

example : reststunden 40 0 false = 40 ∧ reststunden 40 40 false = 0 ∧ reststunden 40 40 true = 40 ∧ reststunden 40 39 true = 1 ∧
    reststunden 40 60 true = 20 ∧ reststunden 40 80 true = 0 := by decide

/-- § 76 Abs 6 und Abs 7 Satz 2: Umrechnung verbrauchter Zeit bei geändertem Wochenausmaß, als Bruch (Stunden, Zähler und Nenner).
    @key p76/abs6 @key p76/abs7/satz2 -/
def umrechnung (verbraucht wochenAlt wochenNeu : Nat) : Nat × Nat := (verbraucht * wochenNeu, wochenAlt)

example : umrechnung 20 40 20 = (400, 40) := by decide

/-- § 76 Abs 8: Ist die Pflegefreistellung erschöpft, kann zu einem Zweck des Abs 4 noch nicht verbrauchter Erholungsurlaub ohne vorherige
    Festlegung angetreten werden.
    @key p76/abs8 -/
def urlaubOhneFestlegung (rest : Nat) (kindZweiteWoche : Bool) (urlaubsguthaben : Nat) : Bool :=
  decide (rest = 0) && kindZweiteWoche && decide (0 < urlaubsguthaben)

example : urlaubOhneFestlegung 0 true 8 = true ∧ urlaubOhneFestlegung 1 true 8 = false ∧ urlaubOhneFestlegung 0 false 8 = false ∧
    urlaubOhneFestlegung 0 true 0 = false := by decide

/-! ## Familienhospiz und schwerst erkrankte Kinder (§ 78d) -/

/-- § 78d Abs 1 Satz 1 und 2 und Abs 4 Satz 1: Für wen gibt es die Maßnahme? Nahe Angehörige (§ 76 Abs 2), Schwiegereltern und -kinder, Wahl- und
    Pflegeeltern, Kinder des Lebensgefährten (Sterbebegleitung), oder ein schwerst erkranktes Kind im gemeinsamen Haushalt.
    @key p78d/abs1/s1/satz1 @key p78d/abs1/s1/satz2 @key p78d/abs4/satz1 -/
def hospizPersonErfasst (p : Person) (schwiegerOderWahlElternOderKindLG schwersterkranktesKindImHaushalt : Bool) : Bool :=
  naherAngehoeriger p || schwiegerOderWahlElternOderKindLG || schwersterkranktesKindImHaushalt

example : hospizPersonErfasst .geradeLinie false false = true ∧ hospizPersonErfasst .sonstige true false = true ∧
    hospizPersonErfasst .sonstige false true = true ∧ hospizPersonErfasst .sonstige false false = false := by decide

/-- Art der Maßnahme (§ 78d Abs 1 Z 1 bis 3). -/
inductive Massnahme where
  /-- Z 1: Dienstplanerleichterung. -/
  | dienstplanerleichterung
  /-- Z 2: Herabsetzung der Wochendienstzeit mit anteiliger Bezugskürzung. -/
  | herabsetzung
  /-- Z 3: gänzliche Dienstfreistellung gegen Entfall der Bezüge. -/
  | dienstfreistellung
  deriving DecidableEq, Repr

/-- § 78d Abs 1: Die verlangte Maßnahme steht auf Ansuchen zu; der Dienstbetrieb darf durch Dienstplanerleichterungen nicht erheblich
    beeinträchtigt werden.
    @key p78d/abs1/satz1 @key p78d/abs1/z1 @key p78d/abs1/z2 @key p78d/abs1/z3 @key p78d/abs1/s1/satz3 -/
def massnahmeGewaehrung (ansuchen personErfasst : Bool) (m : Massnahme) (beeintraechtigt : Wertung) : Gewaehrung :=
  if !ansuchen || !personErfasst then .ausgeschlossen
  else if m == .dienstplanerleichterung then
    match beeintraechtigt with
    | .ja => .ausgeschlossen
    | .nein => .anspruch
    | .offen => .offen
  else .anspruch

example : massnahmeGewaehrung true true .dienstplanerleichterung .nein = .anspruch ∧
    massnahmeGewaehrung true true .dienstplanerleichterung .ja = .ausgeschlossen ∧
    massnahmeGewaehrung true true .dienstplanerleichterung .offen = .offen ∧ massnahmeGewaehrung true true .herabsetzung .ja = .anspruch ∧
    massnahmeGewaehrung true true .dienstfreistellung .offen = .anspruch ∧ massnahmeGewaehrung false true .herabsetzung .nein = .ausgeschlossen ∧
    massnahmeGewaehrung true false .dienstfreistellung .nein = .ausgeschlossen := by decide

/-- § 78d Abs 1 Satz 5 und Abs 4 Satz 2: Höchstdauern in Monaten: erster Zeitraum und Gesamtdauer je Anlassfall.
    @key p78d/abs1/s1/satz5 @key p78d/abs4/satz2 -/
def hospizHoechstdauer (schwersterkranktesKind verlaengerung : Bool) : Nat :=
  match schwersterkranktesKind, verlaengerung with
  | false, false => 3
  | false, true => 6
  | true, false => 5
  | true, true => 9

/-- Befund: Sterbebegleitung höchstens sechs, ein schwerst erkranktes Kind höchstens neun Monate je Anlassfall. -/
theorem bdg_hospiz_hoechstdauer : hospizHoechstdauer false false = 3 ∧ hospizHoechstdauer false true = 6 ∧
    hospizHoechstdauer true false = 5 ∧ hospizHoechstdauer true true = 9 := by decide

/-- § 78d Abs 4 Satz 3: Nach voller Ausschöpfung höchstens zwei weitere Male je höchstens neun Monate bei einer weiteren medizinisch
    notwendigen Therapie. Ergebnis: ist ein weiteres Verlangen noch möglich?
    @key p78d/abs4/satz3 -/
def weiteresVerlangen (ausgeschoepft weitereTherapie : Bool) (schonWeitere : Nat) : Bool :=
  ausgeschoepft && weitereTherapie && decide (schonWeitere < 2)

example : weiteresVerlangen true true 1 = true ∧ weiteresVerlangen true true 2 = false ∧ weiteresVerlangen false true 0 = false ∧
    weiteresVerlangen true false 0 = false := by decide

/-- § 78d Abs 3: Entscheidungsfrist der Dienstbehörde in Arbeitstagen.
    @key p78d/abs3 -/
def entscheidungsArbeitstage (verlaengerung : Bool) : Nat := if verlaengerung then 10 else 5

example : entscheidungsArbeitstage false = 5 ∧ entscheidungsArbeitstage true = 10 := by decide

/-- § 78d Abs 5 Satz 1: Frist der Meldung des Wegfalls (zwei Wochen, § 33 Abs 2 AVG).
    @key p78d/abs5/satz1 -/
def wegfallMeldefrist78d (wegfall : Datum) : Datum := Fristende.fristendeAvg33 (Datum.plusTage wegfall 14)

example : wegfallMeldefrist78d ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ ∧ wegfallMeldefrist78d ⟨2027, 2, 27⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

/-- § 78d Abs 5 Satz 2: Vorzeitige Beendigung auf Antrag („kann“) ohne entgegenstehende dienstliche Interessen; nur für Dienstplanerleichterung und
    gänzliche Dienstfreistellung genannt.
    @key p78d/abs5/satz2 -/
def hospizVorzeitigBeenden (m : Massnahme) (interessenEntgegen : Wertung) : Gewaehrung :=
  if m == .herabsetzung then .offen
  else match interessenEntgegen with
    | .nein => .moeglich
    | .ja => .ausgeschlossen
    | .offen => .offen

example : hospizVorzeitigBeenden .dienstplanerleichterung .nein = .moeglich ∧ hospizVorzeitigBeenden .dienstfreistellung .ja = .ausgeschlossen ∧
    hospizVorzeitigBeenden .dienstfreistellung .offen = .offen ∧ hospizVorzeitigBeenden .herabsetzung .nein = .offen := by decide

/-! ## Sabbatical (§ 78e) -/

/-- § 78e Abs 1: Freistellung von sechs bis zwölf Monaten in einer Rahmenzeit von zwei bis fünf vollen Jahren gegen anteilige Bezugskürzung
    („kann“): keine wichtigen dienstlichen Gründe entgegen und seit mindestens fünf Jahren im Bundesdienst.
    @key p78e/abs1/satz1 @key p78e/abs1/z1 @key p78e/abs1/z2 -/
def sabbatical (antrag : Bool) (monate rahmenJahre dienstJahre : Nat) (gruendeEntgegen : Wertung) : Gewaehrung :=
  if !antrag || decide (monate < 6) || decide (12 < monate) || decide (rahmenJahre < 2) || decide (5 < rahmenJahre) || decide (dienstJahre < 5)
  then .ausgeschlossen
  else match gruendeEntgegen with
    | .nein => .moeglich
    | .ja => .ausgeschlossen
    | .offen => .offen

example : sabbatical true 6 2 5 .nein = .moeglich ∧ sabbatical true 12 5 40 .nein = .moeglich ∧ sabbatical true 5 3 10 .nein = .ausgeschlossen ∧
    sabbatical true 13 3 10 .nein = .ausgeschlossen ∧ sabbatical true 6 1 10 .nein = .ausgeschlossen ∧ sabbatical true 6 6 10 .nein = .ausgeschlossen ∧
    sabbatical true 6 3 4 .nein = .ausgeschlossen ∧ sabbatical false 6 3 10 .nein = .ausgeschlossen ∧
    sabbatical true 6 3 10 .ja = .ausgeschlossen ∧ sabbatical true 6 3 10 .offen = .offen := by decide

/-- § 78e Abs 2: Die Dienstbehörde darf die Vereinbarung nicht eingehen, wenn die Vertretung voraussichtlich nicht wahrgenommen werden kann; der
    Antrag ist dann abzuweisen.
    @key p78e/abs2/satz3 @key p78e/abs2/satz4 -/
def vereinbarungZulaessig (vertretungVorhanden : Wertung) : Gewaehrung :=
  match vertretungVorhanden with
  | .ja => .moeglich
  | .nein => .ausgeschlossen
  | .offen => .offen

example : vereinbarungZulaessig .ja = .moeglich ∧ vereinbarungZulaessig .nein = .ausgeschlossen ∧ vereinbarungZulaessig .offen = .offen := by
  decide

/-- § 78e Abs 3 Satz 1: Mindestens zurückzulegende Dienstleistungszeit in Jahren vor der Freistellung.
    @key p78e/abs3/satz1 -/
def wartezeitJahre (rahmenJahre : Nat) : Nat := if rahmenJahre ≤ 3 then 1 else 2

/-- Befund: Bei zwei oder drei Jahren Rahmenzeit ist ein Jahr Dienst vorausgesetzt, bei vier oder fünf Jahren zwei. -/
theorem bdg_sabbatical_frueheste_freistellung : wartezeitJahre 2 = 1 ∧ wartezeitJahre 3 = 1 ∧ wartezeitJahre 4 = 2 ∧ wartezeitJahre 5 = 2 := by
  decide

/-- § 78e Abs 6: Anlässe, mit denen das Sabbatical endet. -/
inductive EndeAnlass where
  /-- Z 1: Karenzurlaub oder Karenz, ausgenommen Frühkarenzurlaub. -/
  | karenz
  /-- Frühkarenzurlaub nach § 75d. -/
  | fruehkarenz
  /-- Z 2: gänzliche Dienstfreistellung oder Außerdienststellung. -/
  | freistellungOderAusserdienst
  /-- Z 3: Präsenz-, Ausbildungs- oder Zivildienst. -/
  | wehrOderZivildienst
  /-- Z 4: Suspendierung. -/
  | suspendierung
  /-- Z 5: unentschuldigte Abwesenheit. -/
  | unentschuldigt
  /-- Z 6: Beschäftigungsverbot nach dem MSchG. -/
  | mutterschutz
  deriving DecidableEq, Repr

/-- § 78e Abs 6: Das Sabbatical endet, sobald feststeht, dass der Anlass länger als einen Monat dauert.
    @key p78e/abs6/satz1 @key p78e/abs6/z1 @key p78e/abs6/z2 @key p78e/abs6/z3 @key p78e/abs6/z4 @key p78e/abs6/z5 @key p78e/abs6/z6 @key p78e/abs6/s1 -/
def sabbaticalEndet (a : EndeAnlass) (laengerAlsEinMonatSteht : Bool) : Bool := laengerAlsEinMonatSteht && a != .fruehkarenz

example : sabbaticalEndet .karenz true = true ∧ sabbaticalEndet .fruehkarenz true = false ∧ sabbaticalEndet .mutterschutz false = false ∧
    sabbaticalEndet .suspendierung true = true := by decide

/-- § 78e Abs 5: Widerruf oder Beendigung auf Antrag („kann“) ohne entgegenstehende wichtige dienstliche Interessen.
    @key p78e/abs5 -/
def sabbaticalWiderruf (antrag : Bool) (interessenEntgegen : Wertung) : Gewaehrung :=
  if !antrag then .ausgeschlossen
  else match interessenEntgegen with
    | .nein => .moeglich
    | .ja => .ausgeschlossen
    | .offen => .offen

example : sabbaticalWiderruf true .nein = .moeglich ∧ sabbaticalWiderruf true .ja = .ausgeschlossen ∧ sabbaticalWiderruf true .offen = .offen ∧
    sabbaticalWiderruf false .nein = .ausgeschlossen := by decide

/-! ## Rehabilitation eines Kindes (§ 78f) -/

/-- § 78f Abs 1: Anspruch auf unbezahlte Dienstfreistellung zur notwendigen Begleitung: Kind (auch Wahl-, Pflege- oder Kind des Ehegatten,
    eingetragenen Partners oder Lebensgefährten) unter 14, bewilligter stationärer Rehabilitationsaufenthalt, höchstens vier Wochen im
    Kalenderjahr.
    @key p78f/abs1 -/
def rehaBegleitung (erfasstesKind bewilligt : Bool) (alter bereitsWochen wochen : Nat) : Bool :=
  erfasstesKind && bewilligt && decide (alter < 14) && decide (bereitsWochen + wochen ≤ 4)

example : rehaBegleitung true true 13 0 4 = true ∧ rehaBegleitung true true 14 0 1 = false ∧ rehaBegleitung true true 5 3 2 = false ∧
    rehaBegleitung false true 5 0 1 = false ∧ rehaBegleitung true false 5 0 1 = false := by decide

/-- § 78f Abs 2: Gleichzeitig dürfen beide Elternteile nur, wenn therapeutisch notwendig; dann zusammen höchstens vier Wochen. Geteilt zwischen
    den Betreuungspersonen: jeder Teil mindestens eine Woche. Nacheinander zusammen mehr als vier Wochen, jede Person höchstens vier: `offen`,
    weil Satz 2 die gemeinsame Grenze nur für die gleichzeitige Inanspruchnahme nennt. Während eines Anlassfalls keine Pflegefreistellung nach § 76.
    @key p78f/abs2/satz1 @key p78f/abs2/satz2 @key p78f/abs2/satz3 @key p78f/abs2/satz4 -/
def rehaAufteilung (gleichzeitig : Bool) (therapeutischNotwendig : Wertung) (wochenEins wochenZwei : Nat) (pflegefreistellungGenommen : Bool) :
    Wertung :=
  if pflegefreistellungGenommen then .nein
  else if decide (wochenEins = 0) || decide (wochenZwei = 0) || decide (4 < wochenEins) || decide (4 < wochenZwei) then .nein
  else if decide (4 < wochenEins + wochenZwei) then (if gleichzeitig then .nein else .offen)
  else if gleichzeitig then therapeutischNotwendig else .ja

example : rehaAufteilung false .nein 2 2 false = .ja ∧ rehaAufteilung false .nein 3 2 false = .offen ∧ rehaAufteilung false .nein 0 2 false = .nein ∧
    rehaAufteilung false .nein 2 0 false = .nein ∧ rehaAufteilung true .ja 1 1 false = .ja ∧ rehaAufteilung true .nein 1 1 false = .nein ∧
    rehaAufteilung true .offen 1 1 false = .offen ∧ rehaAufteilung false .ja 2 2 true = .nein ∧
    rehaAufteilung true .ja 3 2 false = .nein ∧ rehaAufteilung true .ja 2 2 false = .ja ∧ rehaAufteilung false .nein 5 1 false = .nein ∧
    rehaAufteilung false .nein 1 5 false = .nein ∧ rehaAufteilung false .nein 4 4 false = .offen := by decide

/-- § 78f Abs 3: Vorlage der Bewilligung spätestens eine Woche nach Zugang (§ 33 Abs 2 AVG), mit Beginn und Dauer.
    @key p78f/abs3 -/
def bewilligungVorlagefrist (zugang : Datum) : Datum := Fristende.fristendeAvg33 (Datum.plusTage zugang 7)

example : bewilligungVorlagefrist ⟨2027, 3, 1⟩ = ⟨2027, 3, 8⟩ ∧ bewilligungVorlagefrist ⟨2027, 3, 6⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

/-! ## Kur und Rehabilitationsanstalt (§ 79) -/

/-- § 79 Abs 1 und 4: Dienstbefreiung für eine Kur: Kosten oder Kurkostenbeitrag von Sozialversicherungsträger oder Bundessozialamt und anerkannte,
    ärztlich überwachte Kurform; im Ausland Tätigen genügt ein Gutachten eines Sozialversicherungsträgers.
    @key p79/abs1/satz1 @key p79/abs1/z1 @key p79/abs1/z2 @key p79/abs4 -/
def kurBefreiung (antrag kostentraeger anerkannteKurUeberwacht imAusland gutachtenMedizinisch : Bool) : Bool :=
  antrag && ((kostentraeger && anerkannteKurUeberwacht) || (imAusland && gutachtenMedizinisch))

example : kurBefreiung true true true false false = true ∧ kurBefreiung true false true false false = false ∧
    kurBefreiung true true false false false = false ∧ kurBefreiung true false false true true = true ∧
    kurBefreiung true false false false true = false ∧ kurBefreiung true false false true false = false ∧
    kurBefreiung false true true false false = false := by decide

/-- § 79 Abs 3 und 4: Dienstbefreiung für eine überwiegend der Rehabilitation dienende Krankenanstalt: Einweisung nach chirurgischem Eingriff oder
    schwerer Erkrankung zur völligen Herstellung und Kostenübernahme; im Ausland genügt das Gutachten.
    @key p79/abs3 -/
def rehaAnstaltBefreiung (antrag einweisungNachEingriffOderErkrankung kostenGetragen imAusland gutachtenMedizinisch : Bool) : Bool :=
  antrag && ((einweisungNachEingriffOderErkrankung && kostenGetragen) || (imAusland && gutachtenMedizinisch))

example : rehaAnstaltBefreiung true true true false false = true ∧ rehaAnstaltBefreiung true false true false false = false ∧
    rehaAnstaltBefreiung true true false false false = false ∧ rehaAnstaltBefreiung true false false true true = true ∧
    rehaAnstaltBefreiung true false false false true = false ∧ rehaAnstaltBefreiung true false false true false = false ∧
    rehaAnstaltBefreiung false true true false false = false := by decide

/-! ## Schutz vor Benachteiligung (§§ 79a, 79b) -/

/-- § 79a Abs 1: Ist Benachteiligung, Disziplinierung oder Kündigung wegen des Verlassens des Gefahrenbereichs oder eigener Abwehrmaßnahmen
    unzulässig? Nicht bei Beamten mit besonderen Dienstpflichten zur Hilfe oder Gefahrenabwehr; eigene Maßnahmen bei nicht erreichbaren
    Zuständigen nur ohne grobe Fahrlässigkeit (`nein`: nach diesem Satz nicht geschützt).
    @key p79a/abs1/satz1 @key p79a/abs1/satz2 -/
def gefahrenschutz (besondereDienstpflichten eigeneMassnahmen zustaendigeNichtErreichbar : Bool) (grobFahrlaessig : Wertung) : Wertung :=
  if eigeneMassnahmen then
    if zustaendigeNichtErreichbar then grobFahrlaessig.nicht else .offen
  else if besondereDienstpflichten then .offen else .ja

example : gefahrenschutz false false false .nein = .ja ∧ gefahrenschutz true false false .nein = .offen ∧
    gefahrenschutz false true true .nein = .ja ∧ gefahrenschutz false true true .ja = .nein ∧ gefahrenschutz true true true .offen = .offen ∧
    gefahrenschutz false true false .nein = .offen := by decide

/-- § 79a Abs 2: Sicherheitsvertrauenspersonen, Sicherheitsfachkräfte, Arbeitsmediziner und deren Personal dürfen wegen dieser Tätigkeit nicht
    benachteiligt werden.
    @key p79a/abs2 -/
def sicherheitsfunktionGeschuetzt (funktion benachteiligungWegenFunktion : Bool) : Wertung :=
  if funktion && benachteiligungWegenFunktion then .ja else .offen

example : sicherheitsfunktionGeschuetzt true true = .ja ∧ sicherheitsfunktionGeschuetzt true false = .offen ∧
    sicherheitsfunktionGeschuetzt false true = .offen := by decide

/-- Die Rechte des § 79b. -/
inductive Recht where
  /-- Zulässige Nebenbeschäftigung nach § 56. -/
  | nebenbeschaeftigung
  /-- Telearbeit nach § 36a. -/
  | telearbeit
  /-- Herabsetzung zur Kinderbetreuung nach § 50b. -/
  | kinderherabsetzung
  /-- Pflegeteilzeit nach § 50e. -/
  | pflegeteilzeit
  /-- Frühkarenzurlaub nach § 75d. -/
  | fruehkarenz
  /-- Pflegefreistellung nach § 76. -/
  | pflegefreistellung
  /-- Information zum Dienstverhältnis nach § 5a (nur Abs 2). -/
  | information5a
  /-- Gebührende Bezüge (nur Abs 2). -/
  | bezuege
  deriving DecidableEq, Repr

/-- § 79b: Benachteiligung wegen Ausübung oder Antrag (Abs 1) oder als Reaktion auf die Durchsetzung (Abs 2, auch Information und Bezüge) ist
    verboten. `ja`: verboten; sonst sagt der Paragraf nichts.
    @key p79b/abs1 @key p79b/abs2/satz1 @key p79b/abs2/satz2 -/
def benachteiligungVerboten (r : Recht) (wegenDurchsetzung : Bool) : Wertung :=
  match r with
  | .information5a | .bezuege => if wegenDurchsetzung then .ja else .offen
  | _ => .ja

example : benachteiligungVerboten .telearbeit false = .ja ∧ benachteiligungVerboten .pflegefreistellung true = .ja ∧
    benachteiligungVerboten .bezuege true = .ja ∧ benachteiligungVerboten .bezuege false = .offen ∧
    benachteiligungVerboten .information5a false = .offen ∧ benachteiligungVerboten .information5a true = .ja := by decide

example : urlaubOhneFestlegung 0 true 1 = true := by decide

/-! ## Nicht gerechnet

@nicht-modelliert p78d/abs2/satz1: Glaubhaftmachung von Grund und Angehörigenverhältnis; die Person ist Eingabe
@nicht-modelliert p78d/abs2/satz2: Schriftliche Bescheinigung nur auf Verlangen
@nicht-modelliert p78d/abs1/s1/satz4: Verweis auf §§ 50c und 50d Abs 1 und 2 für die Herabsetzung (Paket zu §§ 50a bis 50g)
@nicht-modelliert p78e/abs2/satz1: Inhalt des Antrags (Beginn und Dauer der Rahmenzeit)
@nicht-modelliert p78e/abs2/satz2: Schriftformvorschrift für Beginn und Ende
@nicht-modelliert p78e/abs3/satz2: Die Freistellung ist ungeteilt zu verbrauchen; die Dauer ist ein einziger Zeitraum (Eingabe)
@nicht-modelliert p78e/abs3/satz3: Keine Heranziehung zum Dienst während der Freistellung; Gebot ohne Rechtsfolgen im Modell
@nicht-modelliert p78e/abs4: Dienst während der Dienstleistungszeit im Ausmaß ohne Sabbatical
@nicht-modelliert p79/abs5: Rechtsfolgenverweis: die Dienstbefreiung gilt als krankheitsbedingte Abwesenheit (§§ 51 ff); keine eigene Berechnung
@nicht-modelliert p79/abs2: Rücksicht auf zwingende dienstliche Gründe bei der Einteilung, ohne Rechtsfolge
-/

end AustrianLawLean.BDG.Freistellung
