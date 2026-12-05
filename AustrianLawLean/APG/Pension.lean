import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Alterspension: Regelpension, Korridorpension, Schwerarbeitspension (§ 4, § 16 Abs 6 APG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. APG § 4 (`NOR40269794`; Fassung vom 31. Dezember 2025
`NOR40264435`), § 16
(`NOR40274909`), § 38 (`NOR40269795`); ASVG § 253 (`NOR40043193`).

Zitate:
* **§ 4 Abs 1 APG:** „Anspruch auf Alterspension hat die versicherte Person nach Vollendung des 65.
  Lebensjahres (Regelpensionsalter), wenn bis zum Stichtag (§ 223 Abs. 2 ASVG) mindestens 180
  Versicherungsmonate nach diesem oder einem anderen Bundesgesetz vorliegen, von denen mindestens 84 auf
  Grund einer Erwerbstätigkeit erworben wurden (Mindestversicherungszeit).“
* **§ 4 Abs 2 APG:** „Abweichend von Abs. 1 kann die Alterspension bereits nach Vollendung des 63.
  Lebensjahres beansprucht werden (Korridorpension), wenn die versicherte Person 1. mindestens 504 für
  die Leistung zu berücksichtigende Versicherungsmonate nach diesem oder einem anderen Bundesgesetz
  erworben hat und 2. am Stichtag (§ 223 Abs. 2 ASVG) weder einer Pflichtversicherung in der
  Pensionsversicherung auf Grund einer Erwerbstätigkeit unterliegt noch ein Erwerbseinkommen bezieht,
  welches das nach § 5 Abs. 2 ASVG jeweils in Betracht kommende Monatseinkommen übersteigt.“
* **§ 4 Abs 3 APG:** „Abweichend von Abs. 1 kann bei Vorliegen von Schwerarbeitszeiten die Alterspension
  bereits nach Vollendung des 60. Lebensjahres beansprucht werden (Schwerarbeitspension), wenn die
  versicherte Person 1. mindestens 540 Versicherungsmonate nach diesem oder einem anderen Bundesgesetz
  erworben hat, von denen mindestens 120 Schwerarbeitsmonate (Abs. 4) sind, die innerhalb der letzten
  240 Kalendermonate vor dem Stichtag (§ 223 Abs. 2 ASVG) liegen, und 2. am Stichtag (§ 223 Abs. 2 ASVG)
  weder einer Pflichtversicherung in der Pensionsversicherung auf Grund einer Erwerbstätigkeit
  unterliegt noch ein Erwerbseinkommen bezieht, welches das nach § 5 Abs. 2 ASVG jeweils in Betracht
  kommende Monatseinkommen übersteigt.“
* **§ 16 Abs 6 APG:** „Abweichend von § 4 Abs. 1 bestimmt sich das Anfallsalter für weibliche
  Versicherte, die das 60. Lebensjahr vor dem 1. Jänner 2024 vollenden, nach § 253 Abs. 1 ASVG (§ 130
  Abs. 1 GSVG, § 121 Abs. 1 BSVG); für weibliche Versicherte, die das 60. Lebensjahr am oder nach dem
  1. Jänner 2024 vollenden, bestimmt sich das Anfallsalter nach § 3 des Bundesverfassungsgesetzes über
  unterschiedliche Altersgrenzen von männlichen und weiblichen Sozialversicherten, BGBl. Nr. 832/1992.
  Es ist das in der rechten Spalte genannte vollendete Lebensjahr, wenn die Versicherte in dem in der
  linken Spalte genannten Zeitraum geboren ist: 1. Jänner 1964 bis 30. Juni 1964 60,5. Lebensjahr 1.
  Juli 1964 bis 31. Dezember 1964 61. Lebensjahr 1. Jänner 1965 bis 30. Juni 1965 61,5. Lebensjahr 1.
  Juli 1965 bis 31. Dezember 1965 62. Lebensjahr 1. Jänner 1966 bis 30. Juni 1966 62,5. Lebensjahr 1.
  Juli 1966 bis 31. Dezember 1966 63. Lebensjahr 1. Jänner 1967 bis 30. Juni 1967 63,5. Lebensjahr 1.
  Juli 1967 bis 31. Dezember 1967 64. Lebensjahr 1. Jänner 1968 bis 30. Juni 1968 64,5. Lebensjahr nach
  dem 30. Juni 1968 65. Lebensjahr“
* **§ 38 Abs 2 APG (Schlussbestimmung zu BGBl. I Nr. 25/2025):** „§ 4 Abs. 2 in der Fassung des genannten
  Bundesgesetzes ist nur auf Versicherungsfälle anzuwenden, in denen der Stichtag nach dem 31. Dezember
  2025 liegt, und zwar so, dass 1. an die Stelle des vollendeten 63. Lebensjahres in § 4 Abs. 2
  einleitender Satz das in der rechten Spalte genannte Alter (in vollendeten Jahren und Monaten) tritt,
  wenn die versicherte Person in dem in der linken Spalte genannten Zeitraum geboren ist: Vor dem
  1. Jänner 1964 62 Jahre 1. Jänner 1964 bis 31. März 1964 62 Jahre und 2 Monate 1. April 1964 bis
  30. Juni 1964 62 Jahre und 4 Monate 1. Juli 1964 bis 30. September 1964 62 Jahre und 6 Monate
  1. Oktober 1964 bis 31. Dezember 1964 62 Jahre und 8 Monate 1. Jänner 1965 bis 31. März 1965 62 Jahre
  und 10 Monate 2. an die Stelle der notwendigen 504 Versicherungsmonate in § 4 Abs. 2 Z 1 die in der
  rechten Spalte genannten Versicherungsmonate treten, wenn die versicherte Person in dem in der linken
  Spalte genannten Zeitraum geboren ist: Vor dem 1. Jänner 1964 480 Versicherungsmonate 1. Jänner 1964
  bis 31. März 1964 482 Versicherungsmonate 1. April 1964 bis 30. Juni 1964 484 Versicherungsmonate
  1. Juli 1964 bis 30. September 1964 486 Versicherungsmonate 1. Oktober 1964 bis 31. Dezember 1964 488
  Versicherungsmonate 1. Jänner 1965 bis 31. März 1965 490 Versicherungsmonate 1. April 1965 bis
  30. Juni 1965 492 Versicherungsmonate 1. Juli 1965 bis 30. September 1965 494 Versicherungsmonate
  1. Oktober 1965 bis 31. Dezember 1965 496 Versicherungsmonate 1. Jänner 1966 bis 31. März 1966 498
  Versicherungsmonate 1. April 1966 bis 30. Juni 1966 500 Versicherungsmonate 1. Juli 1966 bis
  30. September 1966 502 Versicherungsmonate“
* **§ 38 Abs 3 APG:** „Für Arbeitnehmerinnen und Arbeitnehmer, die eine Altersteilzeitvereinbarung im Sinne
  des § 27 AlVG, BGBl. Nr. 609/1977, in der Fassung des Bundesgesetzes BGBl. I Nr. 189/2023 oder einer
  früheren Fassung abgeschlossen haben, die vor dem 16. Juni 2025 wirksam geworden ist, gilt § 4 Abs. 2 in
  der am 31. Dezember 2025 in Kraft stehenden Fassung weiter. Dies gilt auch dann, wenn die Arbeitgeberin
  bzw. der Arbeitgeber nur deshalb kein Altersteilzeitgeld nach § 27 AlVG erhalten hat, weil das der
  verringerten Arbeitszeit entsprechende Entgelt die Höchstbeitragsgrundlage überschritten hat.“
* **§ 38 Abs 4 APG:** „Für Arbeitnehmerinnen und Arbeitnehmer, die zum 16. Juni 2025 bereits
  Überbrückungsgeld nach § 13l Bauarbeiter-Urlaubs- und Abfertigungsgesetz (BUAG), BGBl. Nr. 414/1972,
  beziehen und für Arbeitnehmerinnen und Arbeitnehmer, deren Gewährung von Überbrückungsgeld bereits vor
  dem 16. Juni 2025 durch die Urlaubs- und Abfertigungskasse gemäß § 13n Abs. 2 BUAG zuerkannt wurde, gilt
  § 4 Abs. 2 in der am 31. Dezember 2025 in Kraft stehenden Fassung weiter.“
* **§ 4 Abs 2 APG in der Fassung vom 31. Dezember 2025:** „Abweichend von Abs. 1 kann die Alterspension
  bereits nach Vollendung des 62. Lebensjahres beansprucht werden (Korridorpension), wenn die versicherte
  Person 1. mindestens 480 für die Leistung zu berücksichtigende Versicherungsmonate nach diesem oder
  einem anderen Bundesgesetz erworben hat und 2. am Stichtag (§ 223 Abs. 2 ASVG) weder einer
  Pflichtversicherung in der Pensionsversicherung auf Grund einer Erwerbstätigkeit unterliegt noch ein
  Erwerbseinkommen bezieht, welches das nach § 5 Abs. 2 ASVG jeweils in Betracht kommende
  Monatseinkommen übersteigt.“
* **§ 253 Abs 1 ASVG:** „Anspruch auf Alterspension hat der Versicherte nach Vollendung des 65.
  Lebensjahres (Regelpensionsalter), die Versicherte nach Vollendung des 60. Lebensjahres
  (Regelpensionsalter), wenn die Wartezeit (§ 236) erfüllt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH, Abfrage `ris.py judikatur "APG §4" --gericht Justiz` (7 Treffer); VwGH: keine Treffer zu APG § 4
(Abfragen `"APG §4"` und `"APG 2005 §4"`). Der Rechtssatz **RS0135506** (OGH, 10 ObS 68/25k) sagt
wörtlich: „Der Erhöhungsbetrag nach § 34 Abs 1 Z 3 APG steht auch einem Versicherten zu, dessen
Dienstverhältnis vor Eintritt der Anspruchsberechtigung für eine Korridorpension nach § 4 Abs 2 APG
einvernehmlich beendet wurde und der zwei Monate vor Pensionsantritt Arbeitslosengeld bezog.“ Er betrifft
den Erhöhungsbetrag (§ 34 APG, nicht modelliert), nicht die Anspruchsvoraussetzungen. **RS0132842**
(OGH, 10 ObS 36/19w u. a., zu § 4 Abs 4 APG): „Der Gesetzgeber verfolgt die Absicht, nicht jede Art von
schwerer Arbeit schlechthin, mag sie auch psychisch belastend sein, sondern nur bestimmte Formen von
besonders belastender Schwerarbeit zu berücksichtigen.“ (Schwerarbeitsmonate sind im Modell eine Eingabe.) **RS0129869** (OGH, 10 ObS 44/14i u. a.; Normen
unter anderem APG § 16 Abs 6, § 4 Abs 2, § 5 Abs 2): „§ 130 Abs 1 GSVG verstößt nicht gegen die in Art 20,
Art 21 Abs 1 und Art 23 Abs 1 GRC verankerten Grundsätze der Gleichbehandlung und der
Nichtdiskriminierung“. Der Rechtssatz sagt das ausdrücklich zu § 130 Abs 1 GSVG; dass dasselbe für das
unterschiedliche Anfallsalter nach § 16 Abs 6 APG gilt, ist **Analogie** (die Norm steht als Quelle im
Rechtssatz, die Aussage selbst ist zu § 130 GSVG getroffen).

## Befunde

* **Die Angleichung des Frauen-Pensionsalters (`regelalter_frau_monoton`):** Je später eine Frau geboren
  ist, desto später (nie früher) ist ihr Regelpensionsalter; für Geburten nach dem 30. Juni 1968 beträgt
  es 65 Jahre wie bei Männern (`ab_juli_1968_gleich`); keine Frau hat ein höheres Alter als ein Mann
  (`frau_nie_spaeter_als_mann`).
* **Geboren 1965 (`geboren_1965`):** Eine im März 1965 geborene Frau erreicht mit 61,5 Jahren im
  September 2026 das Regelpensionsalter (bei erfüllter Mindestversicherungszeit; im Modell zum
  Monatsersten, bei Geburt am Monatsersten); eine im Oktober 1965 geborene mit 62 Jahren im Oktober
  2027; ein im März 1965 geborener Mann mit 65 Jahren im März 2030.
* **Korridorpension: Übergangsrecht des § 38 Abs 2 APG (`korridoralter_nie_unter_62`,
  `korridor_ab_april_1965_63_und_504`, `korridor_maerz_1965`):** Das Korridorpensionsalter steigt nach
  Geburtsquartalen um je zwei Monate von 62 Jahren (vor 1964 Geborene) auf 63 Jahre (ab 1. April 1965
  Geborene), die nötigen Versicherungsmonate von 480 auf 504 (ab 1. Oktober 1966 Geborene). Ein im März
  1965 geborener Mann braucht 62 Jahre und 10 Monate (Jänner 2028) und 490 Versicherungsmonate, nicht
  63 Jahre und 504 Monate.
* **Korridor- und Schwerarbeitspension (`korridor_nie_vor_62`, `schwerarbeit_nie_vor_60`):** Kein
  Anspruch vor Vollendung des 62. (Korridor, ab Geburt 1. April 1965 des 63.) bzw. 60. Lebensjahres, und wer am Stichtag erwerbstätig
  pflichtversichert ist, hat keinen Anspruch auf Korridor- oder Schwerarbeitspension
  (`korridor_braucht_erwerbsende`); die Mindestzeiten zeigt das Beispiel am Ende.
* **Altes Korridorrecht (`altes_recht_nie_strenger`, `korridor_altes_recht_beispiele`):** Bei einem Stichtag bis
  31. Dezember 2025 (§ 38 Abs 2), bei einer vor dem 16. Juni 2025 wirksam gewordenen Altersteilzeitvereinbarung
  (Abs 3) und bei Überbrückungsgeld nach BUAG (Abs 4) gilt § 4 Abs 2 in der Fassung vom 31. Dezember 2025
  weiter: Korridorpension mit 62 Jahren und 480 Versicherungsmonaten, auch für nach März 1965 Geborene. Das
  alte Recht ist nie strenger als die Tabelle: Wer nach der Tabelle Anspruch hat, hat ihn auch dann.
* **Der Korridor lohnt nur bei Regelpensionsalter über 63 (`korridor_nur_vorteil_fuer_hohes_regelalter`):**
  Wer ein Regelpensionsalter von höchstens 63 Jahren hat (Frauen, die bis zum 31. Dezember 1966 geboren
  sind), kommt mit der Korridorpension nie früher in Pension als mit der Regelpension. Frauen ab Jahrgang
  1967 und alle Männer können früher, mit Abschlag (siehe `APG.Pensionskonto`).

**Annahmen:** (1) Zeitpunkte als Monate seit Jahr 0 (`datum`). Das Modell rechnet, als wäre jede
Person am Monatsersten ihres Geburtsmonats geboren, und der Anspruch gilt zum Monatsersten des Monats, in
dem das Alter erreicht ist. Wer später im Monat geboren ist, erreicht das Alter erst später im Monat; ob
die Pension dann zum Ersten des Folgemonats anfällt (Stichtag, § 223 Abs 2 ASVG, nicht abgefragt), ist
nicht modelliert. (2) Die
Korridorpension verlangt neben Z 1 und 2 nicht zusätzlich die 84 Erwerbsmonate des Abs 1 (der Wortlaut
nennt nur Z 1 und 2). (3) Geburten von Frauen vor 1964 haben nach § 253 Abs 1 ASVG das Alter 60.
(4) **Die Korridorpension steht im Text des § 4 Abs 2 mit 63 Jahren und 504 Versicherungsmonaten (Fassung
ab 1. 1. 2026); § 38 Abs 2 APG regelt für Geburtsjahrgänge bis 1966 ein stufenweises Übergangsrecht
(Quartale, je zwei Monate), das das Modell abbildet (`korridoralter`, `korridorMonate`).** Die Tabelle
gilt nach Abs 2 nur für Stichtage nach dem 31. Dezember 2025 (für frühere Stichtage galten 62 Jahre und
480 Monate, so wie die Tabelle für vor 1964 Geborene). Das Modell nimmt als Stichtag den Monat des
Anspruchs (`altesKorridorrecht`); die Fortgeltung des alten Rechts nach § 38 Abs 3 und 4 APG ist über zwei
Eingaben der `Stichtagslage` abgebildet, ob die Altersteilzeitvereinbarung vor dem 16. Juni 2025 wirksam
geworden ist und ob Überbrückungsgeld nach BUAG zum 16. Juni 2025 bezogen oder vor diesem Tag zuerkannt wurde.
Ob diese Voraussetzungen vorliegen (etwa Altersteilzeit im Sinn des § 27 AlVG), prüft der Aufrufer. (5) Das Erwerbseinkommen am Stichtag ist
ein Monatsbetrag in Cent; die Grenze ist ein Parameter (§ 5 Abs 2 ASVG, im Modell 2026 aus
`ASVG.Pflichtversicherung.grenze2026`).

## Nicht modelliert

* Die Voraussetzungen des § 38 Abs 3 und 4 APG im Einzelnen (Altersteilzeit nach § 27 AlVG, Überbrückungsgeld
  nach §§ 13l, 13n BUAG): Sie sind Eingaben.
* Stichtag (§ 223 Abs 2 ASVG), Antragstellung, Wartezeiten nach § 236 ASVG und die Günstigkeitsregel
  des § 16 Abs 3 APG (ASVG-Voraussetzungen, wenn günstiger; für nach 1954 Geborene mit Versicherungsmonat
  vor 2005), die Übergangsregeln für Geborene vor 1955 (§ 16 Abs 4, 4a, 5).
* Die Schwerarbeitsverordnung (Abs 4), die als Versicherungsmonate geltenden Zeiten (§ 4 Abs 5) und
  die Ausnahmen des Abs 6 (Hausbesorger, BSVG usw.), die Wahrung des Anspruchs (Abs 7).
* Teilpension (§ 4a), Invaliditäts- und Berufsunfähigkeitspension (§ 6), Hinterbliebenenpensionen (§ 7),
  der Erhöhungsbetrag (§ 34), Ausgleichszulage und Pensionsanpassung.
* Die Bewertung der Versicherungsmonate (Beitragsmonate, Ersatzmonate): Der Aufrufer gibt die Zahlen
  ein.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.APG.Pension

/-- Geschlecht der versicherten Person (maßgeblich für das Anfallsalter nach § 16 Abs 6 APG). -/
inductive Geschlecht where
  | maennlich | weiblich
  deriving DecidableEq, Repr

/-- Die Art der Alterspension (§ 4 Abs 1, 2, 3 APG). -/
inductive Pensionsart where
  /-- Regelpension (§ 4 Abs 1). -/
  | regel
  /-- Korridorpension (§ 4 Abs 2). -/
  | korridor
  /-- Schwerarbeitspension (§ 4 Abs 3). -/
  | schwerarbeit
  deriving DecidableEq, Repr

/-- Ein Monat als fortlaufende Zahl: `datum jahr monat = jahr * 12 + (monat - 1)`. -/
def datum (jahr monat : Nat) : Nat := jahr * 12 + (monat - 1)

/-- Geburtsjahr und Geburtsmonat (1 bis 12). -/
structure Geburt where
  jahr : Nat
  monat : Nat
  deriving DecidableEq, Repr

/-- Der Geburtsmonat als fortlaufende Zahl. -/
def Geburt.idx (g : Geburt) : Nat := datum g.jahr g.monat

/-- Das Regelpensionsalter in Monaten (§ 4 Abs 1 und § 16 Abs 6 APG, § 253 Abs 1 ASVG). Männer: 65
    Jahre (780 Monate). Frauen, die das 60. Lebensjahr vor dem 1. 1. 2024 vollenden (geboren vor 1964):
    60 Jahre; danach nach der Tabelle des § 16 Abs 6: alle sechs Monate Geburtsdatum ein halbes Jahr
    mehr, ab Geburt nach dem 30. Juni 1968 65 Jahre. -/
def regelalter (g : Geschlecht) (b : Geburt) : Nat :=
  match g with
  | .maennlich => 780
  | .weiblich =>
    if b.jahr < 1964 then 720
    else min 780 (726 + 12 * (b.jahr - 1964) + (if b.monat ≤ 6 then 0 else 6))

/-- Geburtsquartale seit dem 1. Quartal 1964 (0 für Jänner bis März 1964); vor 1964 Geborene: 0. -/
def quartaleSeit1964 (b : Geburt) : Nat :=
  if b.jahr < 1964 then 0 else (b.jahr - 1964) * 4 + (b.monat - 1) / 3

/-- § 38 Abs 2 Z 1 APG: Das Korridorpensionsalter in Monaten. Vor 1964 Geborene 62 Jahre, danach je
    Quartal zwei Monate mehr (Q1 1964: 62 Jahre 2 Monate, bis Q1 1965: 62 Jahre 10 Monate); ab
    1. April 1965 Geborene 63 Jahre (§ 4 Abs 2). -/
def korridoralter (b : Geburt) : Nat :=
  if b.jahr < 1964 then 62 * 12 else min (63 * 12) (62 * 12 + 2 + 2 * quartaleSeit1964 b)

/-- § 38 Abs 2 Z 2 APG: Die notwendigen Versicherungsmonate der Korridorpension. Vor 1964 Geborene
    480, danach je Quartal zwei mehr (Q1 1964: 482, bis Q3 1966: 502); ab 1. Oktober 1966 Geborene 504
    (§ 4 Abs 2 Z 1). -/
def korridorMonate (b : Geburt) : Nat :=
  if b.jahr < 1964 then 480 else min 504 (480 + 2 + 2 * quartaleSeit1964 b)

/-- Das Mindestalter in Monaten für die Pensionsart (§ 4 Abs 1 bis 3 APG): Regelpensionsalter,
    Korridorpensionsalter nach § 38 Abs 2 APG (62 bis 63 Jahre; bei altem Recht `alt` 62 Jahre), 60 Jahre
    (Schwerarbeit). -/
def mindestalter (a : Pensionsart) (g : Geschlecht) (b : Geburt) (alt : Bool := false) : Nat :=
  match a with
  | .regel => regelalter g b
  | .korridor => if alt then 62 * 12 else korridoralter b
  | .schwerarbeit => 60 * 12

/-- Versicherungszeiten der Person (Eingabe, in Monaten). -/
structure Zeiten where
  /-- Versicherungsmonate nach APG oder einem anderen Bundesgesetz bis zum Stichtag. -/
  versicherungsmonate : Nat
  /-- Davon auf Grund einer Erwerbstätigkeit erworben (§ 4 Abs 1). -/
  erwerbsmonate : Nat
  /-- Schwerarbeitsmonate innerhalb der letzten 240 Kalendermonate (§ 4 Abs 3 Z 1). -/
  schwerarbeitsmonate : Nat := 0
  deriving DecidableEq, Repr

/-- Die Lage am Stichtag (§ 4 Abs 2 Z 2, Abs 3 Z 2). -/
structure Stichtagslage where
  /-- Pflichtversicherung in der Pensionsversicherung auf Grund einer Erwerbstätigkeit. -/
  erwerbstaetigPflichtversichert : Bool := false
  /-- Monatliches Erwerbseinkommen in Cent. -/
  erwerbseinkommen : Nat := 0
  /-- § 38 Abs 3 APG: Altersteilzeitvereinbarung (§ 27 AlVG), die vor dem 16. Juni 2025 wirksam geworden
      ist. -/
  altersteilzeitVor2025 : Bool := false
  /-- § 38 Abs 4 APG: Überbrückungsgeld nach § 13l BUAG zum 16. Juni 2025 bezogen oder vor diesem Tag
      zuerkannt (§ 13n Abs 2 BUAG). -/
  buagUebergangVor2025 : Bool := false
  deriving DecidableEq, Repr

/-- Gilt für die Korridorpension das bis 31. Dezember 2025 geltende Recht (62 Jahre, 480 Versicherungsmonate)?
    Ja, wenn der Stichtag (im Modell der Monat des Anspruchs) nicht nach dem 31. Dezember 2025 liegt
    (§ 38 Abs 2 APG), bei einer Altersteilzeitvereinbarung nach § 38 Abs 3 APG oder bei Überbrückungsgeld
    nach BUAG nach § 38 Abs 4 APG. -/
def altesKorridorrecht (l : Stichtagslage) (stichtag : Nat) : Bool :=
  decide (stichtag < datum 2026 1) || l.altersteilzeitVor2025 || l.buagUebergangVor2025

/-- Die Voraussetzungen der Pensionsart bis auf das Alter: Mindestversicherungszeit (Abs 1),
    Versicherungsmonate nach § 38 Abs 2 Z 2 APG (480 bis 504, `korridorMonate`) und Ausscheiden aus der Erwerbstätigkeit (Abs 2), 540 Versicherungsmonate mit
    120 Schwerarbeitsmonaten und Ausscheiden (Abs 3). `grenze` ist das nach § 5 Abs 2 ASVG in Betracht
    kommende Monatseinkommen in Cent. -/
def zeitenErfuellt (a : Pensionsart) (b : Geburt) (grenze : Nat) (z : Zeiten) (l : Stichtagslage)
    (alt : Bool := false) : Bool :=
  match a with
  | .regel => decide (180 ≤ z.versicherungsmonate) && decide (84 ≤ z.erwerbsmonate)
  | .korridor => decide ((if alt then 480 else korridorMonate b) ≤ z.versicherungsmonate) && !l.erwerbstaetigPflichtversichert &&
      decide (l.erwerbseinkommen ≤ grenze)
  | .schwerarbeit => decide (540 ≤ z.versicherungsmonate) && decide (120 ≤ z.schwerarbeitsmonate) &&
      !l.erwerbstaetigPflichtversichert && decide (l.erwerbseinkommen ≤ grenze)

/-- Anspruch auf die Alterspension der Art `a` im Monat `stichtag` (fortlaufende Zahl): Das Alter ist
    erreicht und die übrigen Voraussetzungen sind erfüllt. -/
def anspruch (a : Pensionsart) (g : Geschlecht) (b : Geburt) (grenze : Nat) (z : Zeiten)
    (l : Stichtagslage) (stichtag : Nat) : Bool :=
  decide (b.idx + mindestalter a g b (altesKorridorrecht l stichtag) ≤ stichtag) &&
    zeitenErfuellt a b grenze z l (altesKorridorrecht l stichtag)

/-- Der früheste Monat, in dem das Alter für die Pensionsart erreicht ist. -/
def fruehesterMonat (a : Pensionsart) (g : Geschlecht) (b : Geburt) : Nat :=
  b.idx + mindestalter a g b

/-- Befund: Je später eine Frau geboren ist, desto später (nie früher) beginnt ihr Regelpensionsalter.
    „Später geboren“ heißt: späteres Jahr, oder dasselbe Jahr und späterer Monat. -/
theorem regelalter_frau_monoton (b b' : Geburt)
    (h : b.jahr < b'.jahr ∨ (b.jahr = b'.jahr ∧ b.monat ≤ b'.monat)) :
    regelalter .weiblich b ≤ regelalter .weiblich b' := by
  unfold regelalter
  repeat' split
  all_goals omega

/-- Befund: Keine Frau hat ein höheres Regelpensionsalter als ein Mann. -/
theorem frau_nie_spaeter_als_mann (b : Geburt) :
    regelalter .weiblich b ≤ regelalter .maennlich b := by
  unfold regelalter
  repeat' split
  all_goals omega

/-- Befund: Wer nach dem 30. Juni 1968 geboren ist, hat das Regelpensionsalter 65 Jahre, wie Männer. -/
theorem ab_juli_1968_gleich (b : Geburt) (h : 1968 < b.jahr ∨ (b.jahr = 1968 ∧ 6 < b.monat)) :
    regelalter .weiblich b = regelalter .maennlich b := by
  unfold regelalter
  repeat' split
  all_goals omega

/-- Befund: Die Korridorpension gibt es nie vor Vollendung des 62. Lebensjahres (§ 38 Abs 2 Z 1 APG);
    für nach dem 31. März 1965 Geborene nie vor dem 63. (`korridor_ab_april_1965_63_und_504`). -/
theorem korridor_nie_vor_62 (g : Geschlecht) (b : Geburt) (grenze : Nat) (z : Zeiten)
    (l : Stichtagslage) (st : Nat) (h : anspruch .korridor g b grenze z l st = true) :
    b.idx + 62 * 12 ≤ st := by
  simp only [anspruch, mindestalter, korridoralter, Bool.and_eq_true] at h
  have := of_decide_eq_true h.1
  split at this <;> (try split at this) <;> omega

/-- Befund (§ 38 Abs 2 APG): Das Korridorpensionsalter liegt nie unter 62 und nie über 63 Jahren und
    steigt mit dem Geburtstag nie; die nötigen Versicherungsmonate liegen nie unter 480 und nie über 504. -/
theorem korridoralter_nie_unter_62 (b : Geburt) :
    62 * 12 ≤ korridoralter b ∧ korridoralter b ≤ 63 * 12 ∧
    480 ≤ korridorMonate b ∧ korridorMonate b ≤ 504 := by
  simp only [korridoralter, korridorMonate]
  split <;> omega

/-- Befund (§ 4 Abs 2 APG): Wer nach dem 31. März 1965 geboren ist, braucht 63 Jahre; wer nach dem
    30. September 1966 geboren ist, 504 Versicherungsmonate; wer im ersten Quartal 1965 geboren ist, 62
    Jahre 10 Monate und 490 Versicherungsmonate. -/
theorem korridor_ab_april_1965_63_und_504 (b : Geburt)
    (h : 1965 < b.jahr ∨ (b.jahr = 1965 ∧ 3 < b.monat)) :
    korridoralter b = 63 * 12 := by
  simp only [korridoralter, quartaleSeit1964]
  split <;> omega

theorem korridor_ab_oktober_1966_504 (b : Geburt)
    (h : 1966 < b.jahr ∨ (b.jahr = 1966 ∧ 9 < b.monat)) : korridorMonate b = 504 := by
  simp only [korridorMonate, quartaleSeit1964]
  split <;> omega

/-- Beispiele zum Übergangsrecht (§ 38 Abs 2 APG): Die Tabelle des Gesetzes, Quartal für Quartal. -/
theorem korridor_tabelle :
    korridoralter ⟨1963, 12⟩ = 744 ∧ korridorMonate ⟨1963, 12⟩ = 480 ∧
    korridoralter ⟨1964, 1⟩ = 746 ∧ korridorMonate ⟨1964, 3⟩ = 482 ∧
    korridoralter ⟨1964, 4⟩ = 748 ∧ korridorMonate ⟨1964, 6⟩ = 484 ∧
    korridoralter ⟨1964, 7⟩ = 750 ∧ korridorMonate ⟨1964, 9⟩ = 486 ∧
    korridoralter ⟨1964, 10⟩ = 752 ∧ korridorMonate ⟨1964, 12⟩ = 488 ∧
    korridoralter ⟨1965, 3⟩ = 754 ∧ korridorMonate ⟨1965, 1⟩ = 490 ∧
    korridoralter ⟨1965, 4⟩ = 756 ∧ korridorMonate ⟨1965, 6⟩ = 492 ∧
    korridorMonate ⟨1965, 7⟩ = 494 ∧ korridorMonate ⟨1965, 12⟩ = 496 ∧
    korridorMonate ⟨1966, 3⟩ = 498 ∧ korridorMonate ⟨1966, 6⟩ = 500 ∧
    korridorMonate ⟨1966, 9⟩ = 502 ∧ korridorMonate ⟨1966, 10⟩ = 504 := by
  decide

/-- Befund (§ 38 Abs 3 und 4 APG): Das alte Recht ist nie strenger als die Tabelle des § 38 Abs 2. Wer die
    Korridorpension nach der Tabelle bekommt, bekommt sie auch bei einer Altersteilzeitvereinbarung
    nach § 38 Abs 3 (bzw. bei Überbrückungsgeld nach Abs 4), denn 62 Jahre und 480 Monate sind nie mehr als
    die Werte der Tabelle. -/
theorem altes_recht_nie_strenger (g : Geschlecht) (b : Geburt) (grenze : Nat) (z : Zeiten)
    (l : Stichtagslage) (st : Nat) (h : anspruch .korridor g b grenze z l st = true) :
    anspruch .korridor g b grenze z { l with altersteilzeitVor2025 := true } st = true := by
  have hk := korridoralter_nie_unter_62 b
  have h' : altesKorridorrecht { l with altersteilzeitVor2025 := true } st = true := by
    simp [altesKorridorrecht]
  simp only [anspruch, zeitenErfuellt, mindestalter, h', ite_true, Bool.and_eq_true, decide_eq_true_eq,
    Bool.not_eq_true'] at ⊢
  simp only [anspruch, zeitenErfuellt, mindestalter, Bool.and_eq_true, decide_eq_true_eq,
    Bool.not_eq_true'] at h
  obtain ⟨h1, ⟨h2, h3⟩, h4⟩ := h
  have hX : 62 * 12 ≤ (if altesKorridorrecht l st = true then 62 * 12 else korridoralter b) := by
    split <;> omega
  have hY : 480 ≤ (if altesKorridorrecht l st = true then 480 else korridorMonate b) := by
    split <;> omega
  have h1' := of_decide_eq_true h1
  exact ⟨by omega, ⟨by omega, h3⟩, h4⟩

/-- Beispiele (Nicht-Leerheit, § 38 Abs 2 bis 4 APG): Ein im Oktober 1966 geborener Mann (Tabelle: 63 Jahre und
    504 Monate) hat mit 62 Jahren (Oktober 2028) und 480 Versicherungsmonaten Anspruch auf Korridorpension
    bei einer Altersteilzeitvereinbarung (Abs 3) oder bei Überbrückungsgeld nach BUAG (Abs 4), sonst nicht.
    Ein im Dezember 1963 geborener Mann hat im Dezember 2025 (Stichtag vor 2026, altes Recht) mit 62 Jahren
    Anspruch; ein im April 1965 geborener ohne Sonderfall mit 480 Monaten im Dezember 2027 (62 Jahre und
    8 Monate) nicht. -/
theorem korridor_altes_recht_beispiele :
    anspruch .korridor .maennlich ⟨1966, 10⟩ 55110 ⟨480, 480, 0⟩ { altersteilzeitVor2025 := true }
      (datum 2028 10) = true ∧
    anspruch .korridor .maennlich ⟨1966, 10⟩ 55110 ⟨480, 480, 0⟩ { buagUebergangVor2025 := true }
      (datum 2028 10) = true ∧
    anspruch .korridor .maennlich ⟨1966, 10⟩ 55110 ⟨480, 480, 0⟩ {} (datum 2028 10) = false ∧
    anspruch .korridor .maennlich ⟨1966, 10⟩ 55110 ⟨480, 480, 0⟩ { altersteilzeitVor2025 := true }
      (datum 2028 9) = false ∧
    anspruch .korridor .maennlich ⟨1963, 12⟩ 55110 ⟨480, 480, 0⟩ {} (datum 2025 12) = true ∧
    anspruch .korridor .maennlich ⟨1965, 4⟩ 55110 ⟨480, 480, 0⟩ {} (datum 2027 12) = false := by
  decide

theorem schwerarbeit_nie_vor_60 (g : Geschlecht) (b : Geburt) (grenze : Nat) (z : Zeiten)
    (l : Stichtagslage) (st : Nat) (h : anspruch .schwerarbeit g b grenze z l st = true) :
    b.idx + 60 * 12 ≤ st := by
  simp only [anspruch, mindestalter, Bool.and_eq_true] at h
  exact of_decide_eq_true h.1

/-- Befund: Wer am Stichtag erwerbstätig pflichtversichert ist, hat keinen Anspruch auf Korridorpension
    (und auf Schwerarbeitspension), auch bei genügend Versicherungsmonaten und Alter. -/
theorem korridor_braucht_erwerbsende (g : Geschlecht) (b : Geburt) (grenze : Nat) (z : Zeiten)
    (l : Stichtagslage) (st : Nat) (h : l.erwerbstaetigPflichtversichert = true) :
    anspruch .korridor g b grenze z l st = false ∧ anspruch .schwerarbeit g b grenze z l st = false := by
  simp [anspruch, zeitenErfuellt, h]

/-- Befund: Die Korridorpension bringt nur dann einen früheren Termin als die Regelpension, wenn das
    Regelpensionsalter über dem Korridorpensionsalter liegt. Bei einem Regelpensionsalter von höchstens
    62 Jahren (Frauen, die bis Ende 1965 geboren sind) ist der Korridor nie früher. -/
theorem korridor_nur_vorteil_fuer_hohes_regelalter (g : Geschlecht) (b : Geburt)
    (h : regelalter g b ≤ korridoralter b) :
    fruehesterMonat .regel g b ≤ fruehesterMonat .korridor g b := by
  simp only [fruehesterMonat, mindestalter, Bool.false_eq_true, ite_false]
  omega

/-- Befund (Frage „Wann kann ich in Pension gehen, wenn ich 1965 geboren bin?“): Im Modell erreicht
    eine im März 1965 geborene Frau das Regelpensionsalter (61,5 Jahre) im September 2026, nicht im
    August 2026; eine im Oktober 1965 geborene Frau mit 62 Jahren im Oktober 2027; ein im März 1965
    geborener Mann (65 Jahre) im März 2030. -/
theorem geboren_1965 :
    regelalter .weiblich ⟨1965, 3⟩ = 738 ∧
    fruehesterMonat .regel .weiblich ⟨1965, 3⟩ = datum 2026 9 ∧
    regelalter .weiblich ⟨1965, 10⟩ = 744 ∧
    fruehesterMonat .regel .weiblich ⟨1965, 10⟩ = datum 2027 10 ∧
    fruehesterMonat .regel .maennlich ⟨1965, 3⟩ = datum 2030 3 := by
  decide

/-- Beispiele (Nicht-Leerheit): Anspruch und Nicht-Anspruch bei jeder Pensionsart. Die Grenze ist die
    Geringfügigkeitsgrenze 2026 als Annahme (55 110 Cent = 551,10 Euro, nicht aufgewertet, siehe
    `ASVG.Pflichtversicherung`). -/
example :
    -- Frau, März 1965: Regelpension im September 2026 ja, im August 2026 nein
    anspruch .regel .weiblich ⟨1965, 3⟩ 55110 ⟨200, 150, 0⟩ {} (datum 2026 9) = true ∧
    anspruch .regel .weiblich ⟨1965, 3⟩ 55110 ⟨200, 150, 0⟩ {} (datum 2026 8) = false ∧
    -- ohne Mindestversicherungszeit nein
    anspruch .regel .weiblich ⟨1965, 3⟩ 55110 ⟨170, 150, 0⟩ {} (datum 2026 9) = false ∧
    -- Mann, März 1965 (§ 38 Abs 2 APG): Korridor mit 62 Jahren 10 Monaten (Jänner 2028) mit 490
    -- Monaten ja, mit 489 nein, im Dezember 2027 noch nicht
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨490, 490, 0⟩ {} (datum 2028 1) = true ∧
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨489, 489, 0⟩ {} (datum 2028 1) = false ∧
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨504, 504, 0⟩ {} (datum 2027 12) = false ∧
    -- Mann, April 1965: erst mit 63 (April 2028) und 492 Monaten
    anspruch .korridor .maennlich ⟨1965, 4⟩ 55110 ⟨492, 492, 0⟩ {} (datum 2028 3) = false ∧
    anspruch .korridor .maennlich ⟨1965, 4⟩ 55110 ⟨492, 492, 0⟩ {} (datum 2028 4) = true ∧
    anspruch .korridor .maennlich ⟨1965, 4⟩ 55110 ⟨491, 491, 0⟩ {} (datum 2028 4) = false ∧
    -- Mann, Oktober 1966: 63 Jahre und 504 Monate
    anspruch .korridor .maennlich ⟨1966, 10⟩ 55110 ⟨503, 503, 0⟩ {} (datum 2029 10) = false ∧
    anspruch .korridor .maennlich ⟨1966, 10⟩ 55110 ⟨504, 504, 0⟩ {} (datum 2029 10) = true ∧
    -- Korridor mit geringfügigem Einkommen ja, mit mehr nein
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨504, 504, 0⟩ { erwerbseinkommen := 55110 }
      (datum 2028 3) = true ∧
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨504, 504, 0⟩ { erwerbseinkommen := 55111 }
      (datum 2028 3) = false ∧
    -- Schwerarbeit mit 60 (März 2025) mit 540 Monaten und 120 Schwerarbeitsmonaten ja
    anspruch .schwerarbeit .maennlich ⟨1965, 3⟩ 55110 ⟨540, 540, 120⟩ {} (datum 2025 3) = true ∧
    anspruch .schwerarbeit .maennlich ⟨1965, 3⟩ 55110 ⟨540, 540, 119⟩ {} (datum 2025 3) = false := by
  decide

end AustrianLawLean.APG.Pension
