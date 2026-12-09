import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UmgrStG.Verschmelzung
import AustrianLawLean.KStG.Koerperschaftsteuer
import AustrianLawLean.EStG.Kapitalertraege

/-!
# Umwandlung (Art II UmgrStG: §§ 7, 8, 9): Betrieb, Stichtag, Buchwert, Sondersteuersatz, Gewinnkapital

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umgründungssteuergesetz (UmgrStG, BGBl. Nr. 699/1991): § 7 (`NOR40254339`),
§ 8 (`NOR40013745`), § 9 in der Fassung bis 31. Dezember 2027 (`NOR40241741`). **Zweite Fassung:** § 9 gilt ab 1. Jänner 2028 in der Fassung
`NOR40279852` (Budgetbegleitgesetz 2027-2028, BGBl. I Nr. 62/2026); sie ändert nur den letzten Teilstrich von Abs 1 Z 3 (besonderer Steuersatz auf den
Unterschiedsbetrag bei späterer Realisierung). Die Inkrafttretensbestimmung steht im 3. Teil (Übergangs- und Schlussbestimmungen) Z 42
(`NOR40279853`, im RIS als „Anl. 1“ geführt). Beide Fassungen sind modelliert (`fassung2026`, `fassung2028`).

Zitate:
* **§ 7 Abs 1 Z 1 und 2 UmgrStG:** „Umwandlungen im Sinne dieses Bundesgesetzes sind 1. errichtende Umwandlungen nach dem Bundesgesetz über die Umwandlung
  von Handelsgesellschaften, BGBl. Nr. 304/1996, wenn am Umwandlungsstichtag und am Tag des Umwandlungsbeschlusses ein Betrieb vorhanden ist,
  2. verschmelzende Umwandlungen nach dem Bundesgesetz über die Umwandlung von Handelsgesellschaften, BGBl. Nr. 304/1996, wenn – am Umwandlungsstichtag und
  am Tag des Umwandlungsbeschlusses ein Betrieb vorhanden ist oder – Hauptgesellschafter eine unter § 7 Abs. 3 des Körperschaftsteuergesetzes 1988
  fallende Körperschaft oder […] ist, 3. vergleichbare Umwandlungen ausländischer Körperschaften im Ausland.“
* **§ 7 Abs 2 Satz 1 UmgrStG:** „Abs. 1 Z 1 bis 3 findet nur insoweit Anwendung, als das Besteuerungsrecht der Republik Österreich hinsichtlich der stillen
  Reserven einschließlich eines allfälligen Firmenwertes beim Rechtsnachfolger nicht eingeschränkt wird.“
* **§ 7 Abs 3 UmgrStG:** „Rechtsnachfolger sind der Hauptgesellschafter (§ 2 Abs. 1 UmwG), beziehungsweise dessen Gesellschafter (Mitunternehmer), oder die
  Gesellschafter (Mitunternehmer) der errichteten Personengesellschaft (§ 5 Abs. 1 UmwG).“
* **§ 8 Abs 1 und 3 UmgrStG:** „Bei der Ermittlung des Gewinnes ist für das mit dem Umwandlungsstichtag endende Wirtschaftsjahr das Betriebsvermögen mit dem
  Wert anzusetzen, der sich nach den steuerrechtlichen Vorschriften über die Gewinnermittlung ergibt. […] (3) Das Einkommen ist so zu ermitteln, als ob der
  Vermögensübergang mit Ablauf des Umwandlungsstichtages erfolgt wäre.“
* **§ 8 Abs 5 Satz 1 UmgrStG:** „Umwandlungsstichtag ist der Tag, zu dem die Schlußbilanz aufgestellt ist, die der Umwandlung zugrunde gelegt wird.“
* **§ 9 Abs 1 Z 1 UmgrStG:** „Für die Rechtsnachfolger gilt Folgendes: 1. Sie haben die zum Umwandlungsstichtag maßgebenden Buchwerte im Sinne des § 8
  fortzuführen. § 8 Abs. 3 gilt für die Rechtsnachfolger mit Beginn des dem Umwandlungsstichtag folgenden Tages.“
* **§ 9 Abs 1 Z 3 letzter Teilstrich, Fassung bis 31. Dezember 2027 (`NOR40241741`):** „Soweit das Besteuerungsrecht der Republik Österreich hinsichtlich der
  Anteile an der durch eine errichtende Umwandlung entstandenen Personengesellschaft entsteht, ist der Unterschiedsbetrag zwischen dem Buchwert und dem gemeinen
  Wert der Anteile am Umwandlungsstichtag bei einer späteren Realisierung der Anteile bei natürlichen Personen als Rechtsnachfolger mit einem besonderen
  Steuersatz von – 25% für vor dem 1. Jänner 2023 gelegene Umgründungsstichtage; – 24% für zwischen dem 31. Dezember 2022 und dem 1. Jänner 2024 gelegene
  Umgründungsstichtage; – 23% für nach dem 31. Dezember 2023 gelegene Umgründungsstichtage zu besteuern. Dies gilt sinngemäß für verschmelzende Umwandlungen auf
  natürliche Personen als Rechtsnachfolger.“
* **§ 9 Abs 1 Z 3 letzter Teilstrich, Fassung ab 1. Jänner 2028 (`NOR40279852`):** „Soweit das Besteuerungsrecht der Republik Österreich hinsichtlich der Anteile
  an der durch eine errichtende Umwandlung entstandenen Personengesellschaft entsteht, ist der Unterschiedsbetrag zwischen dem Buchwert und dem gemeinen Wert der
  Anteile am Umwandlungsstichtag bei einer späteren Realisierung der Anteile bei natürlichen Personen als Rechtsnachfolger mit einem besonderen Steuersatz von
  23% und soweit der Unterschiedsbetrag 1 000 000 Euro übersteigt mit einem besonderen Steuersatz von 24% zu besteuern. Dies gilt sinngemäß für verschmelzende
  Umwandlungen auf natürliche Personen als Rechtsnachfolger.“
* **3. Teil Z 42 UmgrStG (`NOR40279853`):** „§ 9 Abs. 1 Z 3 letzter Teilstrich in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, tritt mit
  1. Jänner 2028 in Kraft und ist erstmalig auf Umwandlungen mit einem Stichtag nach dem 31. Dezember 2027 anzuwenden.“
* **§ 9 Abs 3 Satz 3 UmgrStG:** „Ein sich daraus insgesamt ergebender Gewinn ist in dem dem Umwandlungsstichtag folgenden Wirtschaftsjahr zu berücksichtigen; auf Antrag
  der Rechtsnachfolger ist der Gewinn einschließlich eines steuerwirksamen Buchgewinnes im Sinne des Abs. 2 in den dem Umwandlungsstichtag folgenden drei
  Wirtschaftsjahren gleichmäßig verteilt zu berücksichtigen.“
* **§ 9 Abs 6 Satz 1 bis 3 UmgrStG:** „Mit dem Tag der Anmeldung des Umwandlungsbeschlusses zur Eintragung in das Firmenbuch gilt das Gewinnkapital der übertragenden
  Körperschaft als offen an die Rechtsnachfolger ausgeschüttet. Gewinnkapital ist der Unterschiedsbetrag zwischen dem Umwandlungskapital im Sinne des § 8 Abs. 5 und den
  vorhandenen Einlagen im Sinne des § 4 Abs. 12 des Einkommensteuergesetzes 1988 zum Umwandlungsstichtag. Wurde im Zuge von Umgründungen innerhalb von zehn Jahren vor dem
  Umwandlungsstichtag Vermögen mit negativem Buchwert übernommen, erhöht sich das Gewinnkapital um diesen Betrag, soweit er nicht im Rahmen des § 18 Abs. 2 als ausgeschüttet
  gilt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UmgrStG §9" --gericht Vwgh --text` (14 Treffer, die ersten zehn gelesen) und `"UmgrStG §7"` (Vwgh).
* **VwGH Ro 2020/13/0011 (ECLI:AT:VWGH:2023:RO2020130011.J06):** „Mit der Einführung des § 9 Abs. 1 Z 3 dritter TS UmgrStG 1991 sollten offenbar die stillen Reserven in den
  Anteilen an der durch die errichtende Umwandlung untergehenden Kapitalgesellschaft entsteuert werden, wenn hinsichtlich dieser Anteile der Republik Österreich kein
  Besteuerungsrecht zugekommen war.“ Der Rechtssatz betrifft die Fassung dieses Teilstrichs vor dem Abgabenänderungsgesetz 2012 (Aufwertung der Anteile); der heutige
  Teilstrich nennt den Unterschiedsbetrag und den besonderen Steuersatz. Dass dieselbe Zielrichtung für die heutige Fassung gilt, ist eine **Analogie**.

## Befunde

* **Der Sondersteuersatz ändert sich 2028 nur oberhalb von einer Million Euro (`fassung2028_gleich_bis_grenze`, `fassung2028_hoeher_darueber`):** Ab Stichtag nach dem 31. Dezember 2027 gilt
  für den Unterschiedsbetrag (nur bei natürlichen Personen als Rechtsnachfolger und nur, wenn das Besteuerungsrecht an den Anteilen entsteht) 23 Prozent bis
  1 000 000 Euro und 24 Prozent auf den Rest (`massgeblich`). Bis 1 000 000 Euro Unterschiedsbetrag ändert sich nichts gegenüber der Fassung bis 31. Dezember 2027; darüber ist die Steuer im Modell um etwa ein
  Prozent des übersteigenden Betrags höher (mindestens ein Prozent, abgerundet: `fassung2028_hoeher_ueber_grenze`; `fassung2028_hoeher_darueber` beweist nur „nie niedriger“; Beispiel 1,5 Millionen Euro: 345 000 gegen 350 000 Euro).
* **Gleiche Staffel wie die Körperschaftsteuer ab 2028 (`fassung2028_wie_koest`):** Die Staffel 23 Prozent bis 1 000 000 Euro, 24 Prozent darüber ist zahlengleich mit
  `KStG.Koerperschaftsteuer.steuerJahr` für 2028.
* **Die Umwandlung ohne Betrieb fällt nur dann unter das UmgrStG, wenn der Hauptgesellschafter eine Körperschaft ist (`voraussetzung`):** Eine verschmelzende Umwandlung auf eine natürliche Person
  ohne Betrieb am Stichtag und am Beschlusstag ist keine Umwandlung im Sinn des UmgrStG; was dann gilt, regelt dieses Gesetz nicht (Typ Anwendung.nichtAnwendbar).
* **Das Gewinnkapital gilt am Tag der Anmeldung als ausgeschüttet (`beispiel_gewinnkapital`):** Umwandlungskapital abzüglich Einlagen, erhöht um nicht schon ausgeschüttete negative Buchwerte der
  letzten zehn Jahre; die Kapitalertragsteuer darauf hängt von der Art des Empfängers ab (im Modell das Beispiel für Privatpersonen mit `EStG.Kapitalertraege.kest`).

**Annahmen:** Beträge sind ganze Cent, der Steuersatz wird abgerundet. Ein Unterschiedsbetrag ist nie negativ (ein negativer Unterschiedsbetrag fehlt im Wortlaut und ist nicht modelliert). Das
Gewinnkapital, das nach der Rechnung negativ wäre, gilt im Modell als nicht vorhanden (null). „Gleichmäßig verteilt“ auf drei Wirtschaftsjahre wird als gleiche Teile mit dem Rest im dritten Jahr gelesen.

## Nicht modelliert

* Die Ermittlung des Umwandlungskapitals und der Einlagen, der Wechsel der Gewinnermittlungsart (§ 9 Abs 3 Satz 1 und 2; nur die Verteilung auf drei Jahre), das Besteuerungsrecht Österreichs
  hinsichtlich der Anteile (Parameter), internationale Schachtelbeteiligungen (§ 9 Abs 4), Forderungen und Verbindlichkeiten der Anteilsinhaber (Abs 5), Mindeststeuern (Abs 8), Kapitalerträge
  nach § 94 Z 2 und 5 EStG (Abs 9), der Verlustabzug (§ 10) und die sonstigen Rechtsfolgen (§ 11), ausländische Umwandlungen.
* Die gesellschaftsrechtliche Seite (Beschluss, Barabfindung): `AustrianLawLean.UmwG.Umwandlung`; die Grunderwerbsteuer: `AustrianLawLean.UmgrStG.Grunderwerbsteuer`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UmgrStG.Umwandlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-! ## Anwendungsbereich (§ 7 Abs 1) -/

/-- Die Art der Umwandlung nach dem UmwG (§ 7 Abs 1 Z 1 und 2). -/
inductive Art where
  /-- Z 1: errichtende Umwandlung (Umwandlung unter gleichzeitiger Errichtung einer Personengesellschaft, § 5 UmwG). -/
  | errichtend
  /-- Z 2: verschmelzende Umwandlung (Übertragung auf den Hauptgesellschafter, § 2 UmwG). -/
  | verschmelzend
  deriving DecidableEq, Repr

/-- Ob die §§ 8 bis 11 anzuwenden sind. -/
inductive Anwendung where
  /-- Die Umwandlung fällt unter Art II. -/
  | anwendbar
  /-- Die Umwandlung erfüllt die Voraussetzungen des § 7 Abs 1 nicht; was dann gilt, regelt das UmgrStG nicht (nicht modelliert). -/
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 7 Abs 1. -/
structure Sachverhalt where
  /-- Die Art der Umwandlung. -/
  art : Art
  /-- Am Umwandlungsstichtag ist ein Betrieb vorhanden. -/
  betriebAmStichtag : Bool
  /-- Am Tag des Umwandlungsbeschlusses ist ein Betrieb vorhanden. -/
  betriebAmBeschluss : Bool
  /-- Hauptgesellschafter ist eine unter § 7 Abs 3 KStG fallende Körperschaft (oder die EU-Gesellschaft nach der Anlage); nur für die
      verschmelzende Umwandlung erheblich. -/
  hauptgesellschafterKoerperschaft : Bool
  /-- Das Besteuerungsrecht Österreichs hinsichtlich der stillen Reserven beim Rechtsnachfolger wird eingeschränkt (§ 7 Abs 2). -/
  besteuerungsrechtEingeschraenkt : Bool

/-- § 7 Abs 1 und 2: Die Umwandlung fällt unter das UmgrStG: errichtend, wenn an beiden Tagen ein Betrieb vorhanden ist; verschmelzend, wenn das der Fall ist
    oder der Hauptgesellschafter eine Körperschaft ist; in beiden Fällen nur, soweit das Besteuerungsrecht nicht eingeschränkt wird. -/
def voraussetzung (s : Sachverhalt) : Anwendung :=
  let betrieb := s.betriebAmStichtag && s.betriebAmBeschluss
  let erfuellt :=
    match s.art with
    | .errichtend => betrieb
    | .verschmelzend => betrieb || s.hauptgesellschafterKoerperschaft
  if erfuellt && !s.besteuerungsrechtEingeschraenkt then .anwendbar else .nichtAnwendbar

/-- Befund (§ 7 Abs 1 Z 2): Ohne Betrieb ist eine verschmelzende Umwandlung nur anwendbar, wenn der Hauptgesellschafter eine Körperschaft ist; die errichtende
    nie. Alle Ausgänge treten auf. -/
theorem betrieb_und_koerperschaft :
    voraussetzung ⟨.verschmelzend, false, false, true, false⟩ = .anwendbar ∧
    voraussetzung ⟨.verschmelzend, false, false, false, false⟩ = .nichtAnwendbar ∧
    voraussetzung ⟨.errichtend, false, false, true, false⟩ = .nichtAnwendbar ∧
    voraussetzung ⟨.errichtend, true, true, false, false⟩ = .anwendbar ∧
    voraussetzung ⟨.errichtend, true, false, false, false⟩ = .nichtAnwendbar ∧
    voraussetzung ⟨.errichtend, true, true, false, true⟩ = .nichtAnwendbar := by
  decide

/-- Befund (§ 7 Abs 2): Wird das Besteuerungsrecht eingeschränkt, ist die Umwandlung nie anwendbar, auch bei Betrieb. -/
theorem eingeschraenkt_nie_anwendbar (a : Art) (b1 b2 h : Bool) :
    voraussetzung ⟨a, b1, b2, h, true⟩ = .nichtAnwendbar := by
  unfold voraussetzung
  simp

/-! ## Buchwert und Stichtag (§ 8, § 9 Abs 1 Z 1) -/

/-- § 8 Abs 3 und § 9 Abs 1 Z 1 Satz 2: Der Vermögensübergang gilt für die Rechtsnachfolger mit Beginn des dem Umwandlungsstichtag folgenden Tages (der Tag, ab dem sie
    anstelle der Körperschaft besteuert werden); die Buchwerte führen sie fort (die Rechnung dazu ist die der Verschmelzung, `AustrianLawLean.UmgrStG.Verschmelzung.aufgedeckt`). -/
def uebergangAb (stichtag : Datum) : Datum := folgetag stichtag

/-! ## Besonderer Steuersatz auf den Unterschiedsbetrag (§ 9 Abs 1 Z 3 letzter Teilstrich) -/

/-- Die Grenze der Staffel ab 2028: 1 000 000 Euro, in Cent (wie `KStG.Koerperschaftsteuer.obergrenze`). -/
def grenze : Nat := 100000000

/-- Der Satz der Fassung bis 31. Dezember 2027 in Prozent, nach dem Umwandlungsstichtag: 25 vor dem 1. Jänner 2023, 24 zwischen dem 31. Dezember 2022 und dem
    1. Jänner 2024 (also im Jahr 2023), 23 nach dem 31. Dezember 2023. -/
def satz2026 (stichtag : Datum) : Nat :=
  if lt stichtag ⟨2023, 1, 1⟩ then 25
  else if lt stichtag ⟨2024, 1, 1⟩ then 24
  else 23

/-- Die Steuer der Fassung bis 31. Dezember 2027 in Cent auf den Unterschiedsbetrag `u` (Cent), abgerundet. -/
def fassung2026 (stichtag : Datum) (u : Nat) : Nat := u * satz2026 stichtag / 100

/-- Die Steuer der Fassung ab 1. Jänner 2028 in Cent: 23 Prozent des Unterschiedsbetrags bis 1 000 000 Euro, 24 Prozent des darüber liegenden Teils, jeder Teil
    abgerundet. -/
def fassung2028 (u : Nat) : Nat := (min u grenze) * 23 / 100 + (u - grenze) * 24 / 100

/-- 3. Teil Z 42: Die neue Fassung gilt erstmals für Umwandlungen mit einem Stichtag nach dem 31. Dezember 2027. -/
def neueFassungAnzuwenden (stichtag : Datum) : Bool := lt ⟨2027, 12, 31⟩ stichtag

/-- Der maßgebliche Betrag nach beiden Fassungen: für Stichtage nach dem 31. Dezember 2027 die neue Staffel, sonst die Fassung bis 31. Dezember 2027. -/
def massgeblich (stichtag : Datum) (u : Nat) : Nat :=
  if neueFassungAnzuwenden stichtag then fassung2028 u else fassung2026 stichtag u

/-- Befund: Die Fassungen gleichen sich bis zur Grenze von 1 000 000 Euro Unterschiedsbetrag (23 Prozent der gesamten Summe). -/
theorem fassung2028_gleich_bis_grenze (u : Nat) (h : u ≤ grenze) : fassung2028 u = u * 23 / 100 := by
  unfold fassung2028 grenze at *
  have h1 : min u 100000000 = u := by omega
  have h2 : u - 100000000 = 0 := by omega
  rw [h1, h2]
  omega

/-- Befund: Die Steuer nach der neuen Fassung ist nie niedriger als nach der Fassung für Stichtage ab 2024 (23 Prozent des Ganzen); bis zur Grenze ist sie gleich, darüber höher
    (`fassung2028_hoeher_ueber_grenze`). -/
theorem fassung2028_hoeher_darueber (u : Nat) : u * 23 / 100 ≤ fassung2028 u := by
  unfold fassung2028 grenze
  by_cases h : u ≤ 100000000
  · have h1 : min u 100000000 = u := by omega
    have h2 : u - 100000000 = 0 := by omega
    rw [h1, h2]
    omega
  · have h1 : min u 100000000 = 100000000 := by omega
    rw [h1]
    omega

/-- Befund: Liegt der Unterschiedsbetrag mindestens einen Euro (100 Cent) über der Grenze, ist die Steuer nach der neuen Fassung um mindestens ein Prozent des übersteigenden Betrags (abgerundet)
    höher als 23 Prozent des Ganzen, und strikt höher. -/
theorem fassung2028_hoeher_ueber_grenze (u : Nat) (h : grenze + 100 ≤ u) :
    u * 23 / 100 + (u - grenze) / 100 ≤ fassung2028 u ∧ u * 23 / 100 < fassung2028 u := by
  unfold fassung2028 grenze at *
  have h1 : min u 100000000 = 100000000 := by omega
  rw [h1]
  omega

/-- Befund: Die Staffel ab 2028 ist zahlengleich mit `KStG.Koerperschaftsteuer.steuerJahr` für 2028 (23 Prozent bis zur Grenze, 24 Prozent darüber). -/
theorem fassung2028_wie_koest (u : Nat) :
    KStG.Koerperschaftsteuer.steuerJahr 2028 (u : Int) = some (fassung2028 u) := by
  simp [KStG.Koerperschaftsteuer.steuerJahr, KStG.Koerperschaftsteuer.satz, KStG.Koerperschaftsteuer.satzObere,
    KStG.Koerperschaftsteuer.obergrenze, fassung2028, grenze]

/-- Befund (Beispiel, 1,5 Millionen Euro Unterschiedsbetrag, Stichtag 31. Dezember 2027 gegen 1. Jänner 2028 nach Z 42: „nach dem 31. Dezember 2027“ ist erst der 1. Jänner 2028):
    Fassung bis 2027: 345 000 Euro; neue Fassung: 230 000 Euro auf die ersten 1 000 000 Euro und 120 000 Euro auf die übrigen 500 000 Euro, zusammen 350 000 Euro.
    Bei 1 000 000 Euro ist es gleich (230 000 Euro) und bei einem Stichtag im Jahr 2022 sind es 25 Prozent. -/
theorem beispiel_sondersteuer :
    massgeblich ⟨2027, 12, 31⟩ 150000000 = 34500000 ∧
    massgeblich ⟨2028, 1, 1⟩ 150000000 = 35000000 ∧
    massgeblich ⟨2027, 12, 31⟩ 100000000 = massgeblich ⟨2028, 1, 1⟩ 100000000 ∧
    massgeblich ⟨2022, 12, 31⟩ 100000000 = 25000000 ∧
    massgeblich ⟨2023, 6, 30⟩ 100000000 = 24000000 := by
  decide

/-- Befund: Im Beispiel (1,5 Millionen Euro Unterschiedsbetrag) ist die neue Staffel um 5 000 Euro (500 000 Cent) höher als der gleichbleibende Satz von 23 Prozent;
    das ist ein Prozent des über der Grenze liegenden Betrags von 500 000 Euro. -/
theorem unterschied_beispiel :
    fassung2028 150000000 - fassung2026 ⟨2028, 1, 1⟩ 150000000 = 500000 := by
  decide

/-! ## Verteilung des Gewinns auf drei Wirtschaftsjahre (§ 9 Abs 3 Satz 3) -/

/-- § 9 Abs 3 Satz 3 (Lesart): Auf Antrag wird der Gewinn in den dem Umwandlungsstichtag folgenden drei Wirtschaftsjahren gleichmäßig verteilt: ein Drittel
    (abgerundet) in den ersten beiden Jahren, der Rest im dritten. -/
def verteilung (gewinn : Int) : List Int :=
  [gewinn / 3, gewinn / 3, gewinn - 2 * (gewinn / 3)]

/-- Befund: Die drei Teile ergeben den Gewinn. -/
theorem verteilung_summe (g : Int) : (verteilung g).sum = g := by
  simp [verteilung]
  omega

/-! ## Gewinnkapital (§ 9 Abs 6) -/

/-- § 9 Abs 6 Satz 2 und 3 (Lesart): Das Gewinnkapital: Umwandlungskapital abzüglich vorhandener Einlagen, erhöht um negative Buchwerte aus Umgründungen innerhalb von zehn
    Jahren, soweit sie nicht schon nach § 18 Abs 2 als ausgeschüttet gelten; ein negatives Ergebnis gilt als kein Gewinnkapital (null). Alle Beträge in Cent. -/
def gewinnkapital (umwandlungskapital einlagen : Int) (negativeBuchwerte schonAusgeschuettet : Nat) : Nat :=
  (umwandlungskapital - einlagen + ((negativeBuchwerte - schonAusgeschuettet : Nat) : Int)).toNat

/-- Befund: Mehr Einlagen bedeuten nie mehr Gewinnkapital. -/
theorem mehr_einlagen_weniger_gewinnkapital (k e e' : Int) (n s : Nat) (h : e ≤ e') :
    gewinnkapital k e' n s ≤ gewinnkapital k e n s := by
  unfold gewinnkapital
  omega

/-- Beispiel: Umwandlungskapital 500 000 Euro, Einlagen 100 000 Euro, negative Buchwerte der letzten zehn Jahre 30 000 Euro, davon 10 000 Euro schon ausgeschüttet:
    Gewinnkapital 420 000 Euro; mit Einlagen über dem Umwandlungskapital null. Die Kapitalertragsteuer auf die fiktive Ausschüttung einer Privatperson an einer GmbH beträgt
    nach `EStG.Kapitalertraege.kest` 27,5 Prozent: 115 500 Euro. -/
theorem beispiel_gewinnkapital :
    gewinnkapital 50000000 10000000 3000000 1000000 = 42000000 ∧
    gewinnkapital 50000000 60000000 0 0 = 0 ∧
    EStG.Kapitalertraege.kest .dividende 42000000 = some 11550000 := by
  decide

/-! ## Weitere Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Beim Stichtag 31. Dezember 2025 gehen die Buchwerte mit Beginn des 1. Jänner 2026 auf den Rechtsnachfolger über; stille Reserven von
    1 000 000 Euro (Buchwert 200 000 Euro, gemeiner Wert 1 200 000 Euro) werden bei Buchwertfortführung nicht aufgedeckt. -/
theorem beispiel_buchwert :
    uebergangAb ⟨2025, 12, 31⟩ = ⟨2026, 1, 1⟩ ∧
    Verschmelzung.aufgedeckt .buchwert 20000000 120000000 = some 0 := by
  decide

end AustrianLawLean.UmgrStG.Umwandlung
