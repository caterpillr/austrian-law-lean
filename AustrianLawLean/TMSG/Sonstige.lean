import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Mindestsicherung: Krankenschutz, Bestattung, sonstige Leistungen, Ansprüche gegen Dritte (§§ 7, 8, 10 bis 12, 17, 24 MSG Tir)

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. Mindestsicherungsgesetz, Tiroler (Gesetzesnummer 20000455).
Dokumentnummern: § 7 `LTI40054546` (ab 1. Juli 2026), § 8 `LTI40030310` (ab 1. Jänner 2011), § 10 `LTI40039449` (ab 31. März 2017),
§ 11 `LTI40054547` (ab 1. Juli 2026), § 12 `LTI40030314` (ab 1. Jänner 2011), § 17 `LTI40052080` (ab 1. April 2025), § 24
`LTI40030326` (ab 1. Jänner 2011).

Zitate (wörtlich, Auszüge):
* **§ 7 Abs 1:** „Der Schutz bei Krankheit, Schwangerschaft und Entbindung besteht a) während der Dauer des Bezuges von Leistungen
  nach § 5 in der Übernahme der Beiträge zur gesetzlichen Krankenversicherung, b) bei Nichtvorliegen der Voraussetzungen für eine
  Einbeziehung in die gesetzliche Krankenversicherung“ (weiter: Übernahme der Beiträge zur freiwilligen Krankenversicherung oder der
  tatsächlich nachgewiesenen Kosten).
* **§ 7 Abs 2:** „Unabhängig vom Bezug von Leistungen nach Abs. 1 sind allfällige Selbstbehalte und Rezeptgebühren für
  Pflichtleistungen der allgemeinen gesetzlichen Krankenversicherung zu übernehmen.“
* **§ 8 Abs 1:** „Tatsächlich nachgewiesene Bestattungskosten sind, soweit sie nicht aus dem Vermögen des Verstorbenen gedeckt
  werden können oder von Dritten getragen werden, im Ausmaß der Kosten für ein einfaches Begräbnis zu übernehmen.“
* **§ 8 Abs 2:** „Ist eine Überführung erforderlich, so sind die dafür anfallenden Kosten bis zur Höhe der für ein einfaches
  Begräbnis anfallenden Kosten zu übernehmen.“
* **§ 10 Abs 2:** „Leistungen nach dem Tiroler Kinder- und Jugendhilfegesetz, LGBl. Nr. 150/2013, gehen Leistungen nach Abs. 1 vor.“
* **§ 11 Abs 1 lit a:** „der Gewährung finanzieller Zuschüsse an den Arbeitgeber in der Höhe von 20 v.H. der Lohnkosten
  einschließlich der Arbeitgeberbeiträge zur Sozialversicherung“; „Zuschüsse nach lit. a dürfen höchstens 75 v.H. des
  Ausgangsbetrages nach der Ausgangsbetragsverordnung (§ 5a Abs. 2) betragen. Sie dürfen höchstens für die Dauer von zwölf Monaten
  gewährt werden.“
* **§ 11 Abs 1 lit c:** „der Übernahme der nachgewiesenen Fahrtkosten, höchstens jedoch den Tarif des kostengünstigsten
  öffentlichen Verkehrsmittels, vom Wohnort zum Kursort“.
* **§ 11 Abs 2:** „Hilfe zur Arbeit darf nur arbeitsfähigen und arbeitswilligen Personen, die eine Grundleistung beziehen, bis zur
  Erreichung des Regelpensionsalters gewährt werden.“
* **§ 12 Abs 2:** „Ein Hilfeplan kann erstellt werden, wenn die Mindestsicherung bereits über einen Zeitraum von zumindest sechs
  Monaten gewährt wurde und ein Zusammenwirken des Landes mit anderen Hilfesystemen zur Erreichung der Ziele nach Abs. 1
  erforderlich ist.“
* **§ 17 Abs 1:** „Vor der Gewährung von Mindestsicherung hat der Hilfesuchende öffentlich-rechtliche oder privatrechtliche
  Ansprüche auf bedarfsdeckende oder bedarfsmindernde Leistungen gegen Dritte zu verfolgen, soweit dies nicht offensichtlich
  aussichtslos oder unzumutbar ist. Leistungen, die in einer Verordnung nach § 15 Abs. 2 genannt sind, sind davon nicht umfasst.“
* **§ 17 Abs 2:** „Mindestsicherung ist unbeschadet der Verpflichtung nach Abs. 1 als Vorausleistung zu gewähren, wenn der
  Hilfesuchende bis zur tatsächlichen Durchsetzung seiner Ansprüche anspruchsberechtigt im Sinn dieses Gesetzes ist. Die
  unmittelbar erforderliche Bedarfsdeckung ist jedenfalls zu gewährleisten.“
* **§ 24 Abs 2:** „Die schriftliche Anzeige bewirkt mit ihrem Einlangen beim Dritten den Übergang des Anspruches für die
  Aufwendungen, die in der Zeit zwischen dem Beginn des Bezuges von Leistungen der Mindestsicherung und dessen Beendigung
  entstanden sind bzw. entstehen.“

## Geltungsbeginn

Die Funktionen mit `stichtag` (Tag der Leistung) sagen vor dem Beginn der modellierten Fassung `none`; `anrechenbareForderung` gibt nur
den Rechtssatz wieder. Die früheren Fassungen
sind nicht modelliert. Gelesen wurde die Fassung bis 30. Juni 2026 bei §§ 7 und 11: § 7 nannte neben § 5 auch § 6, § 11 verwies für die
Obergrenze auf § 9. § 17 hatte bis 31. März 2025 nicht den zweiten Satz des Abs 1 (Verordnung nach § 15 Abs 2). Die Novelle
LGBl. Nr. 38/2026 (1. Juli 2026) enthält keine Übergangsbestimmung (siehe `TMSG.Bemessung`, Geltungsbeginn).

Lesarten und Annahmen:
* § 8 Abs 2 regelt nur die erforderliche Überführung; für eine nicht erforderliche gibt das Modell keine Antwort (`ueberfuehrung`).
* Beträge in ganzen Cent; Anteile werden abgerundet (das Gesetz regelt keine Rundung).
* § 8 Abs 1: Der Wortlaut lässt offen, ob das Vermögen und die Beiträge Dritter zuerst von den tatsächlichen Kosten abgezogen und
  der Rest beim einfachen Begräbnis gedeckelt wird, oder ob zuerst gedeckelt und dann abgezogen wird. `bestattungskosten` gibt
  beide Werte als `Spanne` zurück und entscheidet nicht (`bestattung_lesarten_verschieden`).
* § 11 Abs 1 lit a: Die Grenze von 75 v.H. wird auf den Zuschuss eines Monats bezogen (Lesart; die Gegenlesart, die Grenze auf den
  Zuschuss der ganzen zwölf Monate zu beziehen, ergibt weniger, siehe `lohnzuschuss_lesart`).
* § 24 Abs 1: „bis zur Höhe der Aufwendungen“ ist als Minimum aus Anspruch und Aufwendungen gefasst. § 24 Abs 1 erfasst „Ansprüche
  auf Leistungen nach § 17 Abs. 1“; Leistungen, die nach § 17 Abs 1 Satz 2 davon nicht umfasst sind (Verordnung nach § 15 Abs 2),
  gehen daher nicht über (Lesart, ab 1. April 2025).

## Rechtsprechung

Abgefragt am 26. 12. 2026 (RIS), Norm `MSG Tir` mit §, beim `Vwgh` (nur Rechtssätze) und beim `Lvwg`: § 7 (1 und 29 Treffer), § 8 (1 und
5), § 10 (1 und 11), § 11 (0 und 1), § 12 (0 und 0), § 17 (16 und 57), § 24 (1 und 3). Die Treffer beim LVwG sind, bis auf den zu § 11,
nicht gelesen. Gelesen:
* VwGH 24. 3. 2022, Ro 2020/10/0030, ECLI:AT:VWGH:2022:RO2020100030.J01: Das Ausmaß der zu übernehmenden Selbstbehalte richtet sich
  nach der medizinischen Notwendigkeit der Behandlung (§ 7 Abs 2; der Selbstbehalt ist nicht eng auf den Vertragstarif zu verstehen).
* VwGH 24. 6. 2015, 2012/10/0111, ECLI:AT:VWGH:2015:2012100111.X01: »Dem Lebensgefährten einer Verstorbenen kommt keine
  Parteistellung gemäß § 8 Abs. 1 Tir MSG 2010 zu.«
* VwGH 29. 5. 2020, Ro 2019/10/0031, ECLI:AT:VWGH:2020:RO2019100031.J01: Die Erziehungskosten des § 10 Abs 1 umfassen auch
  Aufwendungen nach dem Tiroler Kinderbildungs- und Kinderbetreuungsgesetz 2010 (Kindergarten).
* VwGH 17. 12. 2014, Ro 2014/10/0004, ECLI:AT:VWGH:2014:RO2014100004.J01: Forderungen gegen Dritte zählen nur dann und nur insoweit
  zu den eigenen Mitteln, als sie verfügbar, das heißt liquide oder rasch liquidierbar sind; sonst ist in Vorlage zu treten (§ 17
  Abs 2).
* VwGH 23. 10. 2012, 2011/10/0201, ECLI:AT:VWGH:2012:2011100201.X01: Der Unterhaltsanspruch eines Elternteils gegen ein Kind ist ein
  Anspruch im Sinn des § 17 Abs 1.
* VwGH 29. 3. 2017, Ro 2016/10/0041, ECLI:AT:VWGH:2017:RO2016100041.J02: Der Übergang nach § 24 betrifft nur das Verhältnis zwischen
  Drittem und Träger; der Anspruch auf Mindestsicherung bleibt unberührt.

Entscheidungstexte (26. Dezember 2026), Suchworte ‚Tiroler Mindestsicherungsgesetz‘: Justiz 8, VwGH 54, BVwG 7, LVwG 809 Treffer; nicht
gelesen, ausgenommen die oben genannten.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): die Reihenfolge von Abzug und Deckel in § 8 Abs 1 und der
Bezug der 75-v.H.-Grenze in § 11 Abs 1.

## Befunde

* **Bestattungskosten: zwei Lesarten liegen auseinander** (`bestattung_lesarten_verschieden`), sobald die tatsächlichen Kosten über
  denen eines einfachen Begräbnisses liegen und zugleich Vermögen oder Dritte etwas tragen. Sonst sind sie gleich
  (`bestattung_eindeutig`).
* **Kurskosten einer Integrationsmaßnahme sind nicht geregelt** (`kurs_integration_nicht_geregelt`): § 11 Abs 1 nennt für sie nur die
  Fahrtkosten (lit c).

## Nicht modelliert

* § 4 (Einteilung der Leistungen) und § 14a (Hilfe zur Überbrückung außergewöhnlicher Notstände): Die Hilfe „kann“ gewährt werden,
  die Voraussetzungen und das Ausmaß stehen in Richtlinien der Landesregierung, die nicht gelesen sind.
* § 8 Abs 2: Ob Nachlass oder Dritte die Überführung decken (§ 1 Abs 4). § 17 Abs 2 Satz 2 (die unmittelbar erforderliche
  Bedarfsdeckung ist jedenfalls zu gewährleisten): ohne eigene Rechengröße.
* § 9 (aufgehoben), § 11 Abs 1 lit b und d im Einzelnen über die Kosten hinaus, § 12 Abs 1 und 3 bis 6 (Inhalt und Erstellung des
  Hilfeplans, Betreuungsvereinbarung).
* § 7 Abs 1 lit b Z 1 und 2: welche der beiden Arten die Behörde wählt; welche Behandlung „Pflichtleistung“ ist.
* Ob eine Behandlung medizinisch notwendig, ein Anspruch aussichtslos oder unzumutbar und eine Forderung rasch liquidierbar ist:
  Wertungen (Parameter).
* Die Verordnung nach § 15 Abs 2 und die Anrechnung eigener Mittel (`TMSG/Mittel.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 10 bis 12, 17, 24 MSG Tir (sonstige Leistungen, Ansprüche gegen Dritte) | `bestattung_lesarten_verschieden`, `verfolgung_entfaellt_gdw`, `kurs_integration_nicht_geregelt`

namespace AustrianLawLean.TMSG.Sonstige

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Gilt die Fassung, die ab `beginn` in Kraft ist, am `stichtag`? -/
def ab (beginn stichtag : Datum) : Bool := Datum.le beginn stichtag

/-- Beginn der Fassungen ab 1. Juli 2026 (§§ 7, 11). -/
def juli2026 : Datum := ⟨2026, 7, 1⟩

/-- Beginn der Stammfassung (§§ 8, 12, 24). -/
def stammfassung : Datum := ⟨2011, 1, 1⟩

/-! ## § 7: Krankheit, Schwangerschaft, Entbindung -/

/-- Wie die Mindestsicherung den Krankenschutz leistet (§ 7 Abs 1). -/
inductive Krankenschutz where
  /-- Lit a: Beiträge zur gesetzlichen Krankenversicherung. -/
  | gesetzlicheBeitraege
  /-- Lit b: Beiträge zur freiwilligen Versicherung oder nachgewiesene Kosten im Leistungsumfang der gesetzlichen (Wahl offen). -/
  | freiwilligOderKosten
  /-- Kein Fall des Abs 1. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 7 Abs 1: `einbeziehbar` sagt, ob die Voraussetzungen für eine Einbeziehung in die gesetzliche Krankenversicherung vorliegen,
    `bezugNach5`, ob Leistungen nach § 5 bezogen werden. -/
def krankenschutz (stichtag : Datum) (einbeziehbar bezugNach5 : Bool) : Option Krankenschutz :=
  if !ab juli2026 stichtag then none
  else some (if !einbeziehbar then .freiwilligOderKosten
    else if bezugNach5 then .gesetzlicheBeitraege else .nichtGeregelt)

/-- § 7 Abs 2 in der Auslegung des VwGH Ro 2020/10/0030: Selbstbehalte und Rezeptgebühren für eine Pflichtleistung sind zu übernehmen,
    soweit die Behandlung medizinisch notwendig ist. Für Leistungen, die keine Pflichtleistungen sind, sagt Abs 2 nichts (`offen`). -/
def selbstbehalt (stichtag : Datum) (pflichtleistung : Bool) (medizinischNotwendig : Wertung) : Option Wertung :=
  if !ab juli2026 stichtag then none else some (if pflichtleistung then medizinischNotwendig else offen)

/-! ## § 8: Bestattungskosten -/

/-- Zwei Lesarten eines Betrags: `von_` ist die kleinere, `bis` die größere. Gleich, so steht der Betrag fest. -/
structure Spanne where
  /-- Die kleinere Lesart, in Cent. -/
  von_ : Nat
  /-- Die größere Lesart, in Cent. -/
  bis : Nat
  deriving DecidableEq, Repr

/-- § 8 Abs 1: `kosten` sind die nachgewiesenen, `gedeckt` das Vermögen des Verstorbenen und die Beiträge Dritter, `einfach` die
    Kosten eines einfachen Begräbnisses (alles in Cent). Kleinere Lesart: zuerst bei `einfach` deckeln, dann abziehen; größere:
    zuerst abziehen, dann deckeln. -/
def bestattungskosten (stichtag : Datum) (kosten gedeckt einfach : Nat) : Option Spanne :=
  if !ab stammfassung stichtag then none
  else some ⟨min kosten einfach - gedeckt, min (kosten - gedeckt) einfach⟩

/-- § 8 Abs 2: Überführungskosten, soweit eine Überführung erforderlich ist, höchstens die Kosten eines einfachen Begräbnisses. Über die
    nicht erforderliche Überführung sagt Abs 2 nichts (`none`). -/
def ueberfuehrung (stichtag : Datum) (erforderlich : Bool) (kosten einfach : Nat) : Option Nat :=
  if !ab stammfassung stichtag || !erforderlich then none else some (min kosten einfach)

/-! ## § 10: Hilfe zur Erziehung und Erwerbsbefähigung -/

/-- § 10 Abs 1 und 2: Kosten (Erziehung, Ausbildung, Unterbringung, Fahrten) abzüglich dessen, was nach dem Kinder- und
    Jugendhilfegesetz geleistet wird (dieses geht vor). -/
def erziehungskosten (stichtag : Datum) (kosten kjhgLeistung : Nat) : Option Nat :=
  if !ab ⟨2017, 3, 31⟩ stichtag then none else some (kosten - kjhgLeistung)

/-! ## § 11: Hilfe zur Arbeit -/

/-- § 11 Abs 1 lit a und Sätze 2 und 3: Zuschuss für den `monat`-ten Monat (ab 1) an den Arbeitgeber. 20 v.H. der monatlichen Lohnkosten,
    höchstens 75 v.H. des Ausgangsbetrags (Lesart: je Monat), höchstens zwölf Monate. -/
def lohnzuschuss (stichtag : Datum) (lohnkosten ausgangsbetrag monat : Nat) : Option Nat :=
  if !ab juli2026 stichtag then none
  else some (if 1 ≤ monat ∧ monat ≤ 12 then min (lohnkosten * 20 / 100) (ausgangsbetrag * 75 / 100) else 0)

/-- Die Art der Kursmaßnahme nach § 11 Abs 1 lit b bis d. -/
inductive Kursart where
  /-- Vom AMS oder einer Behörde vorgeschriebene Fortbildung, Ausbildung oder Qualifizierung. -/
  | fortbildung
  /-- Vorgeschriebene Integrationsmaßnahme (Deutsch-, Orientierungs- oder Wertekurs). -/
  | integration
  /-- Prüfungskosten eines vorgeschriebenen Deutschkurses A2 oder B1. -/
  | pruefungDeutsch
  deriving DecidableEq, Repr

/-- § 11 Abs 1 lit b und d: Kurs- und Prüfungskosten, soweit nicht von Dritten getragen; nur wenn vorgeschrieben. Lit b nennt nur
    Fortbildungen; die Kosten einer Integrationsmaßnahme nennt weder lit b noch lit d, das Modell sagt dazu nichts (`none`), siehe
    `kurs_integration_nicht_geregelt`. -/
def kurskosten (stichtag : Datum) (art : Kursart) (vorgeschrieben : Bool) (kosten vonDritten : Nat) : Option Nat :=
  if !ab juli2026 stichtag || art == .integration then none
  else some (if vorgeschrieben then kosten - vonDritten else 0)

/-- § 11 Abs 1 lit c: nachgewiesene Fahrtkosten zu einer vorgeschriebenen Integrations- oder Fortbildungsmaßnahme, höchstens der
    günstigste öffentliche Tarif. Fahrten zu einer Prüfung nennt lit c nicht (`none`). -/
def fahrtkosten (stichtag : Datum) (art : Kursart) (vorgeschrieben : Bool) (nachgewiesen tarif : Nat) : Option Nat :=
  if !ab juli2026 stichtag || art == .pruefungDeutsch then none
  else some (if vorgeschrieben then min nachgewiesen tarif else 0)

/-- § 11 Abs 2: Die Hilfe zur Arbeit „darf nur“ gewährt werden, wenn alles vorliegt. Fehlt etwas, `nein`; liegt alles vor, ist damit
    noch nichts gewährt (`offen`), denn der Text sagt nur, wann sie nicht darf. -/
def arbeitshilfe (stichtag : Datum) (arbeitsfaehig arbeitswillig : Wertung) (grundleistung vorPensionsalter : Bool) :
    Option Wertung :=
  if !ab juli2026 stichtag then none
  else some (und (und arbeitsfaehig arbeitswillig) (und (ofBool (grundleistung && vorPensionsalter)) offen))

/-! ## § 12: Hilfeplan -/

/-- § 12 Abs 2: Ein Hilfeplan „kann erstellt werden, wenn“ die Mindestsicherung seit mindestens sechs Monaten gewährt wird und das
    Zusammenwirken mit anderen Hilfesystemen erforderlich ist. Fehlt eine Voraussetzung, regelt der Text nichts (`offen`). -/
def hilfeplan (stichtag : Datum) (monateGewaehrt : Nat) (zusammenwirkenErforderlich : Wertung) : Option Wertung :=
  if !ab stammfassung stichtag then none
  else some (if 6 ≤ monateGewaehrt ∧ zusammenwirkenErforderlich = ja then ja else offen)

/-! ## § 17: Ansprüche gegen Dritte -/

/-- § 17 Abs 1: Muss der Anspruch vor der Gewährung verfolgt werden? Leistungen, die in der Verordnung nach § 15 Abs 2 stehen, sind
    ausgenommen; sonst entfällt die Pflicht, soweit die Verfolgung offensichtlich aussichtslos oder unzumutbar ist. -/
def mussVerfolgen (stichtag : Datum) (inVerordnung : Bool) (aussichtslos unzumutbar : Wertung) : Option Wertung :=
  if !ab ⟨2025, 4, 1⟩ stichtag then none
  else some (if inVerordnung then nein else nicht (oder aussichtslos unzumutbar))

/-- § 17 Abs 2: Vorausleistung. `berechtigtBisDurchsetzung`: Ist die Person bis zur Durchsetzung anspruchsberechtigt? Wenn ja, ist zu
    leisten; für den Fall ohne Berechtigung ordnet Abs 2 nichts an (`offen`). -/
def vorausleistung (stichtag : Datum) (berechtigtBisDurchsetzung : Wertung) : Option Wertung :=
  if !ab ⟨2025, 4, 1⟩ stichtag then none
  else some (if berechtigtBisDurchsetzung = ja then ja else offen)

/-- VwGH Ro 2014/10/0004: Eine Forderung gegen Dritte zählt nur zu den eigenen Mitteln, soweit sie liquide oder rasch liquidierbar ist
    (dann zählt sie mit `betrag` zu den eigenen Mitteln, sonst gar nicht). -/
def anrechenbareForderung (rasch : Wertung) (betrag : Nat) : Option Nat :=
  match rasch with
  | ja => some betrag
  | nein => some 0
  | offen => none

/-! ## § 24: Übergang von Rechtsansprüchen -/

/-- § 24 Abs 1 und 2: Der Teil eines Anspruchs, der durch die schriftliche Anzeige auf den Träger der Mindestsicherung übergeht.
    `aufwendungen` sind die Aufwendungen im Bezugszeitraum (Beginn bis Beendigung), `einlangen` das Einlangen der Anzeige beim Dritten,
    `tag` der betrachtete Tag. Vor dem Einlangen und ohne Anzeige geht nichts über. Ergibt sich aus § 42 (Vorschriften über die
    Beziehungen zu den Sozialversicherungsträgern) etwas anderes (`anderesAusParagraph42`), sagt das Modell nichts (`none`).
    `inVerordnung`: Die Leistung steht in der Verordnung nach § 15 Abs 2 und ist ab 1. April 2025 nicht umfasst (§ 17 Abs 1 Satz 2). -/
def uebergang (stichtag : Datum) (anderesAusParagraph42 inVerordnung : Bool) (einlangen : Option Datum) (tag : Datum) (anspruch aufwendungen : Nat) :
    Option Nat :=
  if !ab stammfassung stichtag || anderesAusParagraph42 then none
  else some (if inVerordnung && ab ⟨2025, 4, 1⟩ stichtag then 0 else match einlangen with
    | none => 0
    | some e => if Datum.le e tag then min anspruch aufwendungen else 0)

/-! ## Sätze -/

/-- Die beiden Lesarten des § 8 Abs 1 sind geordnet: die kleinere nie über der größeren. -/
theorem bestattung_geordnet (s : Datum) (k g e : Nat) (x : Spanne) (h : bestattungskosten s k g e = some x) : x.von_ ≤ x.bis := by
  unfold bestattungskosten at h
  split at h
  · cases h
  · injection h with h
    subst h
    show min k e - g ≤ min (k - g) e
    omega

/-- Liegen die Kosten nicht über einem einfachen Begräbnis oder ist nichts anderweitig gedeckt, stimmen beide Lesarten überein. -/
theorem bestattung_eindeutig (s : Datum) (k g e : Nat) (x : Spanne) (h : bestattungskosten s k g e = some x)
    (hk : k ≤ e ∨ g = 0) : x.von_ = x.bis := by
  unfold bestattungskosten at h
  split at h
  · cases h
  · injection h with h
    subst h
    show min k e - g = min (k - g) e
    omega

/-- Beide Lesarten liegen auseinander: 5 000 Euro Kosten, 2 000 Euro Nachlass, 4 000 Euro einfaches Begräbnis. -/
theorem bestattung_lesarten_verschieden :
    bestattungskosten ⟨2027, 1, 1⟩ 500000 200000 400000 = some ⟨200000, 300000⟩ := by
  decide

/-- § 8 Abs 2: Die Überführung hat eine eigene Grenze in Höhe eines einfachen Begräbnisses. -/
theorem ueberfuehrung_grenze (s : Datum) (k e n : Nat) (h : ueberfuehrung s true k e = some n) : n ≤ e := by
  unfold ueberfuehrung at h
  split at h
  · cases h
  · injection h with h
    subst h
    exact Nat.min_le_right k e

/-- § 11: Der Zuschuss übersteigt nie 75 v.H. des Ausgangsbetrags. -/
theorem lohnzuschuss_grenze (s : Datum) (l a m n : Nat) (h : lohnzuschuss s l a m = some n) : n ≤ a * 75 / 100 := by
  unfold lohnzuschuss at h
  split at h
  · cases h
  · injection h with h
    subst h
    split
    · exact Nat.min_le_right _ _
    · exact Nat.zero_le _

/-- § 11: Nach dem zwölften Monat gibt es nichts mehr. -/
theorem lohnzuschuss_nach_zwoelf (l a m : Nat) (hm : 12 < m) : lohnzuschuss ⟨2027, 1, 1⟩ l a m = some 0 := by
  have h : ab juli2026 ⟨2027, 1, 1⟩ = true := by decide
  unfold lohnzuschuss
  rw [h]
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, Option.some.injEq]
  split
  · omega
  · rfl

/-- Nach der Monatslesart zahlen die Monate 1 bis 12 zusammen 7 200 Euro (3 000 Euro Lohnkosten, 1 000 Euro Ausgangsbetrag, Grenze je
    Monat 750). Die Gegenlesart, die 75 v.H. auf die zwölf Monate zusammen zu beziehen, ergäbe höchstens 750 Euro und ist nicht
    modelliert. -/
theorem lohnzuschuss_lesart :
    ((List.range 12).map (fun m => (lohnzuschuss ⟨2027, 1, 1⟩ 300000 100000 (m + 1)).getD 0)).sum = 720000 ∧
    100000 * 75 / 100 < 720000 := by
  decide +kernel

/-- § 11 Abs 2: Die Hilfe zur Arbeit wird nie bejaht, nur verneint oder offen gelassen. -/
theorem arbeitshilfe_nie_ja (s : Datum) (f w : Wertung) (g p : Bool) : arbeitshilfe s f w g p ≠ some ja := by
  unfold arbeitshilfe
  split
  · simp
  · cases f <;> cases w <;> cases g <;> cases p <;> simp [und, ofBool]

/-- § 11 Abs 2: Fehlt die Grundleistung oder ist das Regelpensionsalter erreicht, steht das „nein“ fest, auch wenn die Wertungen offen sind. -/
theorem arbeitshilfe_ausgeschlossen (w1 w2 : Wertung) (g p : Bool) (h : g = false ∨ p = false) :
    arbeitshilfe ⟨2027, 1, 1⟩ w1 w2 g p = some nein := by
  have hab : ab juli2026 ⟨2027, 1, 1⟩ = true := by decide
  unfold arbeitshilfe
  rw [hab]
  rcases h with rfl | rfl <;> cases w1 <;> cases w2 <;> first | rfl | (cases g <;> rfl) | (cases p <;> rfl)

/-- § 12 Abs 2 an der Grenze: mit fünf Monaten offen, mit sechs und erforderlichem Zusammenwirken möglich. -/
theorem hilfeplan_grenze :
    hilfeplan ⟨2027, 1, 1⟩ 5 ja = some offen ∧ hilfeplan ⟨2027, 1, 1⟩ 6 ja = some ja ∧
    hilfeplan ⟨2027, 1, 1⟩ 6 offen = some offen := by
  decide

/-- § 17 Abs 1: Außerhalb der Verordnung ist die Pflicht zur Verfolgung genau dann verneint (`nein`), wenn die Verfolgung
    offensichtlich aussichtslos oder unzumutbar ist. -/
theorem verfolgung_entfaellt_gdw (a u : Wertung) :
    mussVerfolgen ⟨2027, 1, 1⟩ false a u = some nein ↔ a = ja ∨ u = ja := by
  cases a <;> cases u <;> decide

/-- § 24 Abs 2 (ausgewiesen, entfaltet die Definition): Wann die Anzeige einlangt, ändert den übergehenden Betrag nicht, sobald sie
    eingelangt ist. -/
theorem uebergang_ab_einlangen (s e1 e2 t : Datum) (a w : Nat) (h1 : Datum.le e1 t = true) (h2 : Datum.le e2 t = true) :
    uebergang s false false (some e1) t a w = uebergang s false false (some e2) t a w := by
  unfold uebergang
  simp only [h1, h2]

/-- § 24 Abs 1: Es geht nie mehr über als die Aufwendungen. -/
theorem tmsg_uebergang_hoechstens (s t : Datum) (p v : Bool) (e : Option Datum) (a w n : Nat) (h : uebergang s p v e t a w = some n) :
    n ≤ w ∧ n ≤ a := by
  unfold uebergang at h
  split at h
  · cases h
  · injection h with h
    subst h
    split
    · exact ⟨Nat.zero_le _, Nat.zero_le _⟩
    · cases e with
      | none => exact ⟨Nat.zero_le _, Nat.zero_le _⟩
      | some e =>
        dsimp only
        split
        · exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩
        · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

example : krankenschutz ⟨2027, 1, 1⟩ true true = some .gesetzlicheBeitraege ∧
    krankenschutz ⟨2027, 1, 1⟩ false true = some .freiwilligOderKosten ∧
    krankenschutz ⟨2027, 1, 1⟩ false false = some .freiwilligOderKosten ∧
    krankenschutz ⟨2027, 1, 1⟩ true false = some .nichtGeregelt ∧ krankenschutz ⟨2026, 6, 30⟩ true true = none := by decide
example : selbstbehalt ⟨2027, 1, 1⟩ true ja = some ja ∧ selbstbehalt ⟨2027, 1, 1⟩ true nein = some nein ∧
    selbstbehalt ⟨2027, 1, 1⟩ false ja = some offen ∧ selbstbehalt ⟨2026, 6, 30⟩ true ja = none := by decide
example : bestattungskosten ⟨2010, 12, 31⟩ 500000 0 400000 = none ∧ bestattungskosten ⟨2011, 1, 1⟩ 500000 0 400000 = some ⟨400000, 400000⟩ := by
  decide
example : ueberfuehrung ⟨2027, 1, 1⟩ true 900000 400000 = some 400000 ∧ ueberfuehrung ⟨2027, 1, 1⟩ false 900000 400000 = none ∧
    ueberfuehrung ⟨2027, 1, 1⟩ true 300000 400000 = some 300000 ∧ ueberfuehrung ⟨2010, 12, 31⟩ true 1 1 = none ∧
    ueberfuehrung ⟨2011, 1, 1⟩ true 1 2 = some 1 := by decide
example : erziehungskosten ⟨2027, 1, 1⟩ 100000 30000 = some 70000 ∧ erziehungskosten ⟨2027, 1, 1⟩ 30000 100000 = some 0 ∧
    erziehungskosten ⟨2017, 3, 30⟩ 1 0 = none := by decide
example : lohnzuschuss ⟨2027, 1, 1⟩ 200000 100000 1 = some 40000 ∧ lohnzuschuss ⟨2027, 1, 1⟩ 500000 100000 1 = some 75000 ∧
    lohnzuschuss ⟨2027, 1, 1⟩ 200000 100000 0 = some 0 ∧ lohnzuschuss ⟨2026, 6, 30⟩ 200000 100000 1 = none := by decide
/-- § 11 Abs 1: Für die Kosten einer Integrationsmaßnahme selbst gibt es keine Regel, anders als für die Fahrten dorthin. -/
theorem kurs_integration_nicht_geregelt :
    kurskosten ⟨2027, 1, 1⟩ .integration true 50000 0 = none ∧ fahrtkosten ⟨2027, 1, 1⟩ .integration true 5000 3000 = some 3000 := by
  decide

example : kurskosten ⟨2027, 1, 1⟩ .fortbildung true 50000 20000 = some 30000 ∧
    kurskosten ⟨2027, 1, 1⟩ .pruefungDeutsch true 9000 0 = some 9000 ∧ kurskosten ⟨2027, 1, 1⟩ .fortbildung false 50000 0 = some 0 ∧
    kurskosten ⟨2026, 6, 30⟩ .fortbildung true 1 0 = none := by decide
example : fahrtkosten ⟨2027, 1, 1⟩ .integration true 5000 3000 = some 3000 ∧ fahrtkosten ⟨2027, 1, 1⟩ .fortbildung true 2000 3000 = some 2000 ∧
    fahrtkosten ⟨2027, 1, 1⟩ .pruefungDeutsch true 2000 3000 = none ∧ fahrtkosten ⟨2027, 1, 1⟩ .integration false 2000 3000 = some 0 ∧
    fahrtkosten ⟨2026, 6, 30⟩ .integration true 1 1 = none := by decide
example : arbeitshilfe ⟨2027, 1, 1⟩ ja ja true true = some offen ∧ arbeitshilfe ⟨2027, 1, 1⟩ nein ja true true = some nein ∧
    arbeitshilfe ⟨2027, 1, 1⟩ ja nein true true = some nein ∧ arbeitshilfe ⟨2026, 6, 30⟩ ja ja true true = none := by decide
example : mussVerfolgen ⟨2027, 1, 1⟩ false nein nein = some ja ∧ mussVerfolgen ⟨2027, 1, 1⟩ true nein nein = some nein ∧
    mussVerfolgen ⟨2027, 1, 1⟩ false offen nein = some offen ∧ mussVerfolgen ⟨2025, 3, 31⟩ false nein nein = none := by decide
example : vorausleistung ⟨2027, 1, 1⟩ ja = some ja ∧ vorausleistung ⟨2027, 1, 1⟩ nein = some offen ∧
    vorausleistung ⟨2025, 3, 31⟩ ja = none := by decide
example : anrechenbareForderung ja 50000 = some 50000 ∧ anrechenbareForderung nein 50000 = some 0 ∧
    anrechenbareForderung offen 50000 = none := by decide
example : uebergang ⟨2027, 1, 1⟩ false false (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ 100000 60000 = some 0 ∧
    uebergang ⟨2027, 1, 1⟩ false false (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ 100000 60000 = some 60000 ∧
    uebergang ⟨2027, 1, 1⟩ false false none ⟨2027, 3, 1⟩ 100000 60000 = some 0 ∧
    uebergang ⟨2027, 1, 1⟩ false false (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ 40000 60000 = some 40000 ∧
    uebergang ⟨2027, 1, 1⟩ true false (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ 40000 60000 = none ∧
    uebergang ⟨2010, 12, 31⟩ false false none ⟨2010, 12, 31⟩ 1 1 = none ∧
    uebergang ⟨2027, 1, 1⟩ false true (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ 40000 60000 = some 0 ∧
    uebergang ⟨2025, 3, 31⟩ false true (some ⟨2025, 3, 1⟩) ⟨2025, 3, 31⟩ 40000 60000 = some 40000 := by decide

end AustrianLawLean.TMSG.Sonstige
