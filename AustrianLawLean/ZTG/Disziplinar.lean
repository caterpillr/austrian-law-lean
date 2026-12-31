import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Strafen und Disziplinarrecht der Ziviltechniker (§§ 35, 36, 74, 94, 95, 97, 105, 108, 110 ZTG 2019)

Fassung: RIS, Ziviltechnikergesetz 2019 (ZTG 2019, Gesetzesnummer 20010625, BGBl. I Nr. 29/2019, zuletzt geändert durch
BGBl. I Nr. 50/2025), geltende Fassung am 17. Dezember 2026, CC BY 4.0. Dokumentnummern: § 36 (`NOR40213962`), § 74 (`NOR40214000`), § 94 (`NOR40214020`), § 95 (`NOR40214021`), § 97 (`NOR40214023`), § 105 (`NOR40214031`), § 108 (`NOR40214034`), § 110 (`NOR40214036`). In Kraft seit 1. Juli 2019 (§ 115 Abs 1).

Zitate (wörtlich, Auszug):
* **§ 36 ZTG** (Auszug): „Eine mit einer Geldstrafe bis 14 000 € zu bestrafende Verwaltungsübertretung begeht, wer 1. Tätigkeiten eines
  Ziviltechnikers verrichtet, zu denen er nicht aufgrund dieses Bundesgesetzes oder aufgrund anderer bundesgesetzlicher
  Bestimmungen berechtigt ist, oder 2. während des Ruhens seiner Befugnis unberechtigt Ziviltechnikerleistungen erbringt oder […]“
* **§ 74 ZTG** (Auszug): „[…] ist als Verwaltungsübertretung mit Geldstrafe bis zu 7 260 € zu bestrafen. Die Dauer der für den Fall
  der Uneinbringlichkeit der Geldstrafe zu bestimmenden Ersatzfreiheitsstrafe darf 14 Tage nicht übersteigen.“
* **§ 94 Abs 4 ZTG:** „Ein Ziviltechniker darf wegen eines Disziplinarvergehens nicht mehr verfolgt werden, wenn gegen ihn nicht
  innerhalb eines Jahres, gerechnet von jenem Zeitpunkt, in dem dem Vorsitzenden des Disziplinarausschusses die Anzeige eines
  Disziplinarvergehens vorgelegt wird, ein Disziplinarverfahren eingeleitet worden ist. Sind seit der Beendigung des
  Disziplinarvergehens fünf Jahre verstrichen, so darf ein Erkenntnis nicht mehr gefällt oder vollstreckt werden.“
* **§ 95 Abs 1 ZTG** (Auszug): „Disziplinarstrafen sind: 1. der schriftliche Verweis, 2. Geldstrafen bis zur Höhe von 18 150 €,
  3. Entzug des aktiven und passiven Wahlrechtes für Kammerwahlen bis zur Dauer von fünf Jahren, 4. die Untersagung der
  Befugnisausübung bis zur Dauer von drei Jahren und 5. der Verlust der Befugnis.“
* **§ 97 Abs 2 ZTG:** „Der Angezeigte (Beschuldigte) hat das Recht, binnen einer Woche nach Zustellung des Verweisungsbeschlusses
  ein Mitglied des Senates ohne Angabe von Gründen abzulehnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das ZTG 2019 gilt seit 1. Juli 2019 (§ 115 Abs 1). Die modellierten Bestimmungen lauten in den RIS-Fassungen vom 1. Juli 2019, vom
27. Juli 2021 und in der geltenden gleich. Am 1. Juli 2019 anhängige Disziplinarverfahren werden nach dem Ziviltechnikerkammergesetz zu Ende
geführt (§ 117 Abs 12). Die datierten Funktionen (`…Am`) geben für frühere Tage `none`; die Regeln ohne Datum beschreiben den Text.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 auf der RIS-Website: VwGH zu „ZTG 2019“, „ZTG 2019 § 12“ und „ZTG 1993“, VfGH und Justiz zu „ZTG 2019“: je
0 Treffer. VwGH zu „ZTKG“ (Vorgängergesetz, Disziplinarrecht): 39 Treffer; in den zehn neuesten Entscheidungstexten (2003 bis 2010)
kommt die Verjährung nicht vor. Die übrigen 29 sind nicht gelesen. Die Modelle folgen dem Wortlaut.

## Befunde

* **Zwei Fristen nebeneinander (`verfolgbar_gdw`):** Nicht mehr verfolgbar ist, gegen wen nicht innerhalb eines Jahres ab Vorlage der Anzeige ein
  Verfahren eingeleitet wird; ein Erkenntnis ist nach fünf Jahren ab Ende des Vergehens ausgeschlossen, auch bei rechtzeitiger
  Einleitung.
* **Bedingte Nachsicht nur bei zwei Strafen (`nachsicht_nur_geld_und_untersagung`):** Probezeit gibt es nur für Geldstrafe und
  Untersagung (ob sie gewährt wird, ist offen), nicht für Verweis, Wahlrechtsentzug oder Verlust.
* **Höchstmaße:** 18 150 €, fünf Jahre Wahlrechtsentzug, drei Jahre Untersagung.

**Annahmen (Lesarten):** (1) Fristen nach Jahren, Wochen und Tagen werden kalendarisch gerechnet; ob das Ende an einem freien Tag
auf den nächsten Werktag rückt, ist offen (§ 33 Abs 2 AVG oder keine Verschiebung). (2) Das Erkenntnis darf am fünften Jahrestag
noch gefällt werden, am Tag danach nicht. (3) Ob Disziplinarstrafen kombinierbar sind, die § 95 Abs 2 nicht nennt, ist offen.
(4) Ob die COVID-19-Fristenunterbrechung des Frühjahrs 2020 die Fristen des § 94 Abs 4 verlängert hat, ist offen. (5) Verjährung
der Verwaltungsübertretungen nach § 31 VStG ist nicht modelliert.

**COVID-19 (§ 119):** § 119 ermächtigte für die Jahre 2020 bis 2022 dazu, durch Verordnung Fristen zu hemmen (§ 94 ist in der
gelesenen Fassung nicht genannt). Ob eine Verordnung erging, ist nicht geprüft; die Fristen der §§ 97 und 108 nehmen an, dass
keine sie gehemmt hat.

**Unterbrechung des Frühjahrs 2020 und §§ 97, 108:** Die gesetzliche Unterbrechung des § 1 Abs 1 COVID-19-VwBG
(BGBl. I Nr. 16/2020, `NOR40222502`) gilt nur für Verfahren der Verwaltungsbehörden, auf die die
Verwaltungsverfahrensgesetze anzuwenden sind. In den Angelegenheiten des Disziplinarrechts sind diese nur anzuwenden,
soweit ausdrücklich angeordnet (Art I Abs 3 Z 5 EGVG 2008, `NOR40148193`). Das ZTG ordnet für das Verfahren vor dem
Disziplinarausschuss der Länderkammer (§ 96) das AVG nur für die Rechtsmittelbelehrung an (§ 108 Abs 3), für
Ausschließung und Ablehnung die Strafprozessordnung (§ 97 Abs 1). § 57 Abs 4 (AVG) betrifft nur Verfahren der
Bundeskammer im übertragenen Wirkungsbereich. § 2 Abs 1 COVID-19-VwBG (`NOR40222503`) nennt Fristen für
verfahrenseinleitende Anträge, Entscheidungs- und Verjährungsfristen; die Wochenfrist der Ablehnung ist keine davon,
und die Ausfertigung eines verkündeten Erkenntnisses verstehen wir nicht als Entscheidungsfrist (Lesart). Die §§ 97 und
108 sind daher ohne Unterbrechung gerechnet. Bei § 94 Abs 4 bleibt die Frage offen, weil § 2 Abs 1 Z 3
Verjährungsfristen nennt.

## Nicht modelliert

* § 35 Abs 1 bis 5 (Bezeichnungsschutz im Einzelnen): die Befugnis zur Führung ist Eingabe.
* § 94 Abs 1 und 2 (Vergehen: Wertung), § 95 Abs 3 (Strafzumessung nach StGB), Abs 4 und 5 (Widerruf und Ablauf der Probezeit).
* §§ 96, 98, 99, 101 bis 104, 106, 107, 109, 111 (Organe, Zuständigkeit, Gang des Verfahrens).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36, 74, 94, 95, 97, 105, 108, 110 ZTG 2019 (Geldstrafen, Disziplinarstrafen, Verfolgungsverjährung, Ladung) | `verfolgbar_gdw`, `nachsicht_nur_geld_und_untersagung`, `strafe_ueber_hoechstmass_nie`

namespace AustrianLawLean.ZTG.Disziplinar

open Grundlagen
open Grundlagen.Wertung
open Grundlagen.Fristende

/-- § 115 Abs 1: Das ZTG 2019 gilt ab dem 1. Juli 2019. -/
def giltAm (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨2019, 7, 1⟩

/-! ## Verwaltungsstrafen (§§ 36, 74) -/

/-- § 36 Z 1 bis 5 und § 74. -/
inductive Uebertretung where
  /-- § 36 Z 1: unberechtigte Ziviltechnikertätigkeit. -/
  | unberechtigteTaetigkeit
  /-- § 36 Z 2: Leistungen während des Ruhens. -/
  | leistungImRuhen
  /-- § 36 Z 3: unberechtigte Bezeichnung nach § 35. -/
  | bezeichnung
  /-- § 36 Z 4: Berufsbezeichnung nach § 31 Abs 3. -/
  | niederlassungsbezeichnung
  /-- § 36 Z 5: Information nach § 31 Abs 4. -/
  | information
  /-- § 74: Bezeichnung „Ziviltechnikerkammer“. -/
  | kammerbezeichnung
  deriving DecidableEq, Repr

/-- § 36 und § 74: Höchste Geldstrafe in Cent. -/
def hoechststrafeCent : Uebertretung → Nat
  | .kammerbezeichnung => 726000
  | _ => 1400000

/-- § 74 Satz 2: Ersatzfreiheitsstrafe höchstens 14 Tage; für § 36 nennt das ZTG keine (`none`: nicht geregelt in diesem Gesetz,
    nicht „unbegrenzt“; ob § 16 VStG gilt, ist nicht modelliert). -/
def ersatzfreiheitHoechstTage : Uebertretung → Option Nat
  | .kammerbezeichnung => some 14
  | _ => none

/-- Die beiden Höchstmaße. -/
theorem hoechststrafen_zt :
    hoechststrafeCent .leistungImRuhen = 1400000 ∧ hoechststrafeCent .kammerbezeichnung = 726000 ∧
    ersatzfreiheitHoechstTage .kammerbezeichnung = some 14 ∧ ersatzfreiheitHoechstTage .bezeichnung = none := by decide

/-- Kein Höchstmaß übersteigt 14 000 €. -/
theorem hoechststrafe_le (u : Uebertretung) : hoechststrafeCent u ≤ 1400000 := by
  cases u <;> decide

example : hoechststrafeCent .information ≤ 1400000 := hoechststrafe_le _

/-- `hoechststrafeCent` für eine Tat am `tattag`. -/
def hoechststrafeAm (tattag : Datum) (u : Uebertretung) : Option Nat :=
  if giltAm tattag then some (hoechststrafeCent u) else none

example : hoechststrafeAm ⟨2019, 6, 30⟩ .information = none ∧ hoechststrafeAm ⟨2019, 7, 1⟩ .information = some 1400000 := by decide

/-! ## Disziplinarstrafen (§ 95) -/

/-- § 95 Abs 1 Z 1 bis 5 mit Dauer bzw. Betrag. -/
inductive Strafe where
  | verweis
  | geld (cent : Nat)
  /-- Entzug des Wahlrechts für Kammerwahlen, in Monaten. -/
  | wahlrecht (monate : Nat)
  /-- Untersagung der Befugnisausübung, in Monaten. -/
  | untersagung (monate : Nat)
  | verlust
  deriving DecidableEq, Repr

/-- § 95 Abs 1: Liegt die Strafe im gesetzlichen Rahmen? -/
def Strafe.imRahmen : Strafe → Bool
  | .verweis => true
  | .geld c => decide (c ≤ 1815000)
  | .wahlrecht m => decide (m ≤ 60)
  | .untersagung m => decide (m ≤ 36)
  | .verlust => true

/-- Ausgewiesen (entfaltet die Definition): die Grenzen auf beiden Seiten. -/
theorem hoechstmasse :
    (Strafe.geld 1815000).imRahmen = true ∧ (Strafe.geld 1815001).imRahmen = false ∧
    (Strafe.wahlrecht 60).imRahmen = true ∧ (Strafe.wahlrecht 61).imRahmen = false ∧
    (Strafe.untersagung 36).imRahmen = true ∧ (Strafe.untersagung 37).imRahmen = false := by decide

/-- Jede Geldstrafe über 18 150 € ist außerhalb des Rahmens. -/
theorem strafe_ueber_hoechstmass_nie (c : Nat) (h : 1815000 < c) : (Strafe.geld c).imRahmen = false := by
  simp only [Strafe.imRahmen, decide_eq_false_iff_not]; omega

example : (Strafe.geld 2000000).imRahmen = false := strafe_ueber_hoechstmass_nie _ (by decide)

/-- § 95 Abs 2 Satz 2: Bedingte Nachsicht nur für Geldstrafe und Untersagung, mit Probezeit bis zu drei Jahren. Ob sie
    gewährt werden darf, richtet sich nach den Kriterien des § 43 Abs 1 StGB, die das Modell nicht prüft (`offen`). -/
def nachsicht (s : Strafe) (probezeitMonate : Nat) : Wertung :=
  if probezeitMonate = 0 ∨ 36 < probezeitMonate then .nein
  else
    match s with
    | .geld _ => .offen
    | .untersagung _ => .offen
    | _ => .nein

/-- Verweis, Wahlrechtsentzug und Verlust nie bedingt. -/
theorem nachsicht_nur_geld_und_untersagung (p : Nat) :
    nachsicht .verweis p = .nein ∧ nachsicht .verlust p = .nein ∧ ∀ m, nachsicht (.wahlrecht m) p = .nein := by
  simp [nachsicht]

/-- Die Probezeit: drei Jahre ja, ein Monat mehr nein. -/
theorem probezeit_grenze :
    nachsicht (.geld 1000) 36 = .offen ∧ nachsicht (.geld 1000) 37 = .nein ∧ nachsicht (.untersagung 6) 0 = .nein ∧
    nachsicht (.untersagung 6) 1 = .offen := by decide

example : nachsicht .verweis 12 = .nein := (nachsicht_nur_geld_und_untersagung _).1

/-- `Strafe.imRahmen` für ein Vergehen am `tattag`. -/
def imRahmenAm (tattag : Datum) (s : Strafe) : Option Bool := if giltAm tattag then some s.imRahmen else none

/-- `nachsicht` für ein Vergehen am `tattag`. -/
def nachsichtAm (tattag : Datum) (s : Strafe) (probezeitMonate : Nat) : Option Wertung :=
  if giltAm tattag then some (nachsicht s probezeitMonate) else none

example : imRahmenAm ⟨2019, 6, 30⟩ .verweis = none ∧ imRahmenAm ⟨2019, 7, 1⟩ .verweis = some true ∧
    nachsichtAm ⟨2019, 6, 30⟩ .verlust 12 = none ∧ nachsichtAm ⟨2019, 7, 1⟩ .verlust 12 = some .nein := by decide

/-- § 95 Abs 2 Satz 1: Z 3 und Z 4 können neben Z 2 (Geldstrafe) verhängt werden. Für andere Paare sagt der Text nichts. -/
def kombinierbar : Strafe → Strafe → Wertung
  | .geld _, .wahlrecht _ => .ja
  | .wahlrecht _, .geld _ => .ja
  | .geld _, .untersagung _ => .ja
  | .untersagung _, .geld _ => .ja
  | _, _ => .offen

example : kombinierbar (.geld 5) (.untersagung 3) = .ja ∧ kombinierbar (.wahlrecht 3) (.untersagung 3) = .offen := by decide

/-! ## Verfolgungsverjährung (§ 94 Abs 4) -/

/-- Lag die Frist zum Teil im Zeitraum der COVID-19-Fristenunterbrechung (22. März bis 30. April 2020), ist offen, ob sie sich
    verlängert hat; aus `nein` wird dann für 40 Tage nach dem rechnerischen Ende `offen` (so lange dauerte die Unterbrechung;
    nicht modelliert, ob und welches COVID-Gesetz hier gilt). -/
def covidOffen (beginn ende tag : Datum) (w : Wertung) : Wertung :=
  if w = .nein ∧ Datum.le beginn ⟨2020, 4, 30⟩ = true ∧ Datum.le ⟨2020, 3, 22⟩ ende = true ∧
      Datum.le tag (Datum.plusTage ende 40) = true then .offen else w

/-- § 94 Abs 4 Satz 1: Wurde das Verfahren innerhalb eines Jahres ab Vorlage der Anzeige eingeleitet? `einleitung = none`:
    bisher nicht; dann gilt `heute` (bis zum Ablauf des Jahres ist das Vergehen noch verfolgbar). -/
def rechtzeitigEingeleitet (vorlage : Datum) (einleitung : Option Datum) (heute : Datum) : Wertung :=
  covidOffen vorlage (Datum.plusJahre vorlage 1) (einleitung.getD heute)
    (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre vorlage 1) (einleitung.getD heute))

/-- § 94 Abs 4 Satz 2: Darf am Tag `tag` noch ein Erkenntnis gefällt oder vollstreckt werden (fünf Jahre seit Beendigung des
    Vergehens)? -/
def erkenntnisMoeglich (beendigung tag : Datum) : Wertung :=
  covidOffen beendigung (Datum.plusJahre beendigung 5) tag
    (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre beendigung 5) tag)

/-- § 94 Abs 4: beide Sätze zusammen. Vor dem 1. Juli 2019 vorgelegte Anzeigen: `offen` (§ 117 Abs 12: anhängige
    Disziplinarverfahren nach dem ZTKG). -/
def verfolgbar (beendigung vorlage : Datum) (einleitung : Option Datum) (heute : Datum) : Wertung :=
  if Datum.lt vorlage ⟨2019, 7, 1⟩ then .offen
  else Wertung.und (rechtzeitigEingeleitet vorlage einleitung heute) (erkenntnisMoeglich beendigung heute)

/-- Verfolgbar genau dann sicher, wenn beide Teile sicher sind. -/
theorem verfolgbar_gdw (b v : Datum) (e : Option Datum) (h : Datum) (hv : Datum.lt v ⟨2019, 7, 1⟩ = false) :
    verfolgbar b v e h = .ja ↔ rechtzeitigEingeleitet v e h = .ja ∧ erkenntnisMoeglich b h = .ja := by
  unfold verfolgbar
  rw [hv]
  cases rechtzeitigEingeleitet v e h <;> cases erkenntnisMoeglich b h <;> decide

/-- Fünf Jahre nach Beendigung am 10. März 2021 (Dienstag, 10. März 2026): an diesem Tag noch, am Tag danach nicht, trotz
    rechtzeitiger Einleitung. -/
theorem verjaehrung_grenzen_zt :
    verfolgbar ⟨2021, 3, 10⟩ ⟨2025, 6, 2⟩ (some ⟨2025, 9, 1⟩) ⟨2026, 3, 10⟩ = .ja ∧
    verfolgbar ⟨2021, 3, 10⟩ ⟨2025, 6, 2⟩ (some ⟨2025, 9, 1⟩) ⟨2026, 3, 11⟩ = .nein := by decide +kernel

/-- Ein Jahr ab Vorlage am 3. März 2026: Einleitung am 3. März 2027 rechtzeitig, am 4. nicht. Ohne Einleitung ist nach dem Jahrestag
    keine Verfolgung mehr möglich. -/
theorem einleitung_grenzen_zt :
    rechtzeitigEingeleitet ⟨2026, 3, 3⟩ (some ⟨2027, 3, 3⟩) ⟨2028, 1, 1⟩ = .ja ∧
    rechtzeitigEingeleitet ⟨2026, 3, 3⟩ (some ⟨2027, 3, 4⟩) ⟨2028, 1, 1⟩ = .nein ∧
    rechtzeitigEingeleitet ⟨2026, 3, 3⟩ none ⟨2027, 3, 4⟩ = .nein := by decide +kernel

example : (verfolgbar ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 4, 1⟩ = .ja) :=
  (verfolgbar_gdw _ _ _ _ (by decide)).2 ⟨by decide +kernel, by decide +kernel⟩

/-- Anzeige vor dem Inkrafttreten: keine Aussage des Modells. -/
theorem verfolgbar_alt : verfolgbar ⟨2019, 1, 1⟩ ⟨2019, 6, 30⟩ none ⟨2019, 7, 2⟩ = .offen := by decide

/-- Fiel die Fünfjahresfrist in die Zeit der COVID-19-Unterbrechung, ist kurz nach ihrem rechnerischen Ablauf offen, ob sie
    abgelaufen ist; lange danach ist sie es. -/
theorem covid_frist_offen :
    erkenntnisMoeglich ⟨2019, 8, 1⟩ ⟨2024, 9, 1⟩ = .offen ∧ erkenntnisMoeglich ⟨2019, 8, 1⟩ ⟨2026, 1, 1⟩ = .nein := by
  decide +kernel

/-! ## Verfahrensfristen (§§ 97 Abs 2, 105 Abs 1, 108 Abs 2) -/

/-- § 97 Abs 2: Ablehnung binnen einer Woche nach Zustellung des Verweisungsbeschlusses. -/
def ablehnungRechtzeitig (zustellung tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusTage zustellung 7) tag

/-- Zustellung Montag, 5. Oktober 2026: der 12. ja, der 13. nein. -/
theorem ablehnung_grenzen_zt :
    ablehnungRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 10, 12⟩ = .ja ∧ ablehnungRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 10, 13⟩ = .nein := by
  decide +kernel

/-- § 105 Abs 1: Die Ladung erfolgt mindestens zwei Wochen vor der mündlichen Verhandlung. Lesart: ein Mindestabstand, der
    an freien Tagen nicht verschoben wird; `ladung` ist der Tag, an dem geladen wird. -/
def ladungRechtzeitig (ladung termin : Datum) : Bool := Datum.le (Datum.plusTage ladung 14) termin

/-- Vierzehn Tage genügen, dreizehn nicht. -/
theorem ladung_grenzen :
    ladungRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 15⟩ = true ∧ ladungRechtzeitig ⟨2026, 10, 1⟩ ⟨2026, 10, 14⟩ = false := by
  decide +kernel

/-- § 108 Abs 2: Schriftliche Ausfertigung binnen drei Wochen nach der Verkündung. Eine Folge nennt das Gesetz nicht. -/
def ausfertigungRechtzeitig (verkuendung zustellung : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusTage verkuendung 21) zustellung

/-- Verkündung Montag, 2. November 2026: der 23. ja, der 24. nein. -/
theorem ausfertigung_grenzen_zt :
    ausfertigungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 23⟩ = .ja ∧
    ausfertigungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 24⟩ = .nein := by decide +kernel

/-- § 97 Abs 2 in einem am `einleitung` eingeleiteten Verfahren; vor dem 1. Juli 2019 eingeleitet: `none` (§ 117 Abs 12). -/
def ablehnungRechtzeitigAm (einleitung zustellung tag : Datum) : Option Wertung :=
  if giltAm einleitung then some (ablehnungRechtzeitig zustellung tag) else none

/-- § 105 Abs 1, ebenso nach dem Tag der Einleitung. -/
def ladungRechtzeitigAm (einleitung ladung termin : Datum) : Option Bool :=
  if giltAm einleitung then some (ladungRechtzeitig ladung termin) else none

/-- § 108 Abs 2, ebenso nach dem Tag der Einleitung. -/
def ausfertigungRechtzeitigAm (einleitung verkuendung zustellung : Datum) : Option Wertung :=
  if giltAm einleitung then some (ausfertigungRechtzeitig verkuendung zustellung) else none

/-- Ein am 30. Juni 2019 eingeleitetes Verfahren beurteilt das Modell auch für spätere Schritte nicht. -/
example : ablehnungRechtzeitigAm ⟨2019, 6, 30⟩ ⟨2019, 8, 5⟩ ⟨2019, 8, 6⟩ = none ∧
    ablehnungRechtzeitigAm ⟨2019, 7, 1⟩ ⟨2019, 8, 5⟩ ⟨2019, 8, 6⟩ = some .ja ∧
    ladungRechtzeitigAm ⟨2019, 6, 30⟩ ⟨2019, 8, 1⟩ ⟨2019, 9, 1⟩ = none ∧
    ladungRechtzeitigAm ⟨2019, 7, 1⟩ ⟨2019, 8, 1⟩ ⟨2019, 9, 1⟩ = some true ∧
    ausfertigungRechtzeitigAm ⟨2019, 6, 30⟩ ⟨2019, 8, 5⟩ ⟨2019, 8, 6⟩ = none ∧
    ausfertigungRechtzeitigAm ⟨2019, 7, 1⟩ ⟨2019, 8, 5⟩ ⟨2019, 8, 6⟩ = some .ja := by decide +kernel

/-! ## Kosten (§ 110) -/

inductive Kostentraeger where
  | verurteilter
  | laenderkammer
  deriving DecidableEq, Repr

/-- § 110 Satz 1. -/
def kostentraeger (schuldspruch : Bool) : Kostentraeger := if schuldspruch then .verurteilter else .laenderkammer

/-- `kostentraeger` für ein am `einleitung` eingeleitetes Verfahren. -/
def kostentraegerAm (einleitung : Datum) (schuldspruch : Bool) : Option Kostentraeger :=
  if giltAm einleitung then some (kostentraeger schuldspruch) else none

example : kostentraegerAm ⟨2019, 6, 30⟩ true = none ∧ kostentraegerAm ⟨2019, 7, 1⟩ true = some .verurteilter := by decide

/-- Ausgewiesen (entfaltet die Definition): Nur der Schuldspruch belastet den Verurteilten; Einstellung und Freispruch trägt die Länderkammer. -/
theorem kosten_schuldspruch_zt : kostentraeger true = .verurteilter ∧ kostentraeger false = .laenderkammer := by decide

end AustrianLawLean.ZTG.Disziplinar
