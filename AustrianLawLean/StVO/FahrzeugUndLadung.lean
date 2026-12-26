import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Lenker, Fahrzeug und Ladung (§§ 58 bis 62 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 58 (`NOR12155427`) in Kraft ab 1. Oktober 1994; § 59 (`NOR12146652`) in Kraft ab 1. Jänner 1961; § 60 (`NOR40276974`) in Kraft ab 24. April 2026;
§ 61 (`NOR40065116`) in Kraft ab 1. Juli 2005; § 62 (`NOR12146655`) in Kraft ab 1. Juli 1983.

* **Lenken** darf nur, wer das Fahrzeug beherrschen und die Vorschriften befolgen kann. Das gilt auch fürs Rad und ohne Alkohol, etwa bei Übermüdung.
* **Mangel unterwegs bemerkt:** Kann man ihn nicht sofort beheben, darf man mit den nötigen Sicherheitsvorkehrungen bis zum nächsten Ort fahren, wo das geht.
* **Lenkverbot:** Auch Radfahren und andere führerscheinfreie Fahrzeuge kann die Behörde verbieten.
* **Licht:** Auf der Fahrbahn muss ein Fahrzeug bei Dämmerung, Dunkelheit, Nebel oder schlechter Witterung beleuchtet sein, nicht aber das geschobene Fahrrad.
* **Ladung:** Ragt sie hinten mehr als 1 m hinaus, muss man das kennzeichnen. Was wegwehen kann, muss abgedeckt sein.
* **Be- und Entladen** muss sofort beginnen und ohne Unterbrechung ablaufen. Im Halteverbot braucht man dafür eine Bewilligung, wenn keine Zusatztafel etwas anderes sagt.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §58“ bis „StVO §62“; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

*Fahrtüchtigkeit und Lenkverbot (§§ 58, 59)*

* **OGH RS0065961** (`ECLI:AT:OGH0002:1964:RS0065961`): Zum Lenken nicht geeignet ist, wer »so übermüdet« ist, dass die Beherrschung des Fahrzeugs in Frage gestellt ist.
* **OGH RS0131540** (`ECLI:AT:OGH0002:2017:RS0131540`): Wer Medikamente nimmt, muss den Beipackzettel lesen. Warnt dieser vor eingeschränkter Fahrtüchtigkeit, muss man Arzt oder Apotheker fragen, wenn man nicht schon ärztlich aufgeklärt ist. »Im Zweifel hat er das Lenken eines Fahrzeugs zu unterlassen.«
* **OGH RS0023664** (`ECLI:AT:OGH0002:1970:RS0023664`): Weiterzufahren, obwohl man die eintretende Fahruntüchtigkeit erkennen kann, ist fahrlässig.
* **VwGH Ra 2024/02/0237** (`ECLI:AT:VWGH:2025:RA2024020237.L04`): Unter § 58 fällt »Nur jene Fahruntüchtigkeit, die überhaupt nicht durch Alkohol oder Suchtmittel hervorgerufen wurde«; sonst gilt § 5 Abs 1.
* **VwGH 97/03/0267** (Dokumentnummer `JWR_1997030267_19980218X02`): Bei heftiger Erregung kommt es nicht auf die Ursache an, sondern auf die »Intensität«.
* **VwGH Ro 2023/02/0009** (`ECLI:AT:VWGH:2023:RO2023020009.J02`): Beim Lenkverbot werden Lebensumstände und das Bedürfnis nach »Mobilität« nicht abgewogen. Eine Mindestdauer gibt es nicht (`ECLI:AT:VWGH:2023:RO2023020009.J04`).
  Eine Befristung setzt voraus, dass danach gesetzeskonformes Verhalten zu erwarten ist (`ECLI:AT:VWGH:2023:RO2023020009.J03`).

*Licht und Ladung (§§ 60, 61)*

* **OGH RS0131963** (`ECLI:AT:OGH0002:2018:RS0131963`): Für Greifreifenrollstühle gilt die Beleuchtungspflicht nicht; wer sie benützt, ist wie ein Fußgänger zu behandeln.
* **OGH 2 Ob 249/77** (Dokumentnummer `JJR_19780209_OGH0002_0020OB00249_7700000_001`) und **RS0027579** (`ECLI:AT:OGH0002:1978:RS0027579`): § 60 Abs 3 und § 61 sind Schutzgesetze; wer sie verletzt, kann für den Schaden haften.
* **OGH RS0065743** (`ECLI:AT:OGH0002:1968:RS0065743`): Für die Ladung verantwortlich ist der Lenker, »auch dann, wenn er das Fahrzeug nicht selbst beladen hat«.
* **OGH RS0121511** (`ECLI:AT:OGH0002:2006:RS0121511`): § 61 gilt auch, »wenn die Ladung nicht auf der Ladefläche transportiert wird«, laut Beisatz zu 8 ObA 49/21w etwa für eine Jacke am Fahrradlenker.
* **VwGH Ra 2020/02/0212** (`ECLI:AT:VWGH:2021:RA2020020212.L02`): Auch Tiere im Fahrzeug sind Ladung.
* **VwGH 1844/67** (Dokumentnummer `JWR_1967001844_19680513X01`): Die Ausnahme für Düngerfuhren lässt sich nicht auf andere übelriechende Ladungen übertragen. Damals waren sie von der Abdeckung ganz befreit, heute nur mehr in langsamen Fahrzeugen.

*Ladetätigkeit (§ 62)*

* **VwGH Ra 2026/02/0034** (`ECLI:AT:VWGH:2026:RA2026020034.L02`): »Eine Ladetätigkeit muss ununterbrochen vorgenommen werden.« Ladegut erst zusammenzutragen gehört nicht dazu.
* **VwGH Ra 2024/02/0005** (`ECLI:AT:VWGH:2024:RA2024020005.L02`): Auch nicht dazu gehören die Kontrolle auf Vollständigkeit nach dem Entladen, längeres Warten auf die Übernahme, das Einlagern am Zielort durch rund eine halbe Stunde und das Einschalten eines gelieferten Geräts.

## Befunde

* **1 m Überstand** (`stvo_ladung`): Bis genau 1 m braucht die Ladung hinten keine Kennzeichnung, darüber schon; bei Dunkelheit braucht sie dann eine weiße Tafel mit rotem Rand.
* **Heu am Traktor** (`ueberdecken_beispiele`): Heu, Stroh und Dünger müssen nur abgedeckt sein, wenn das Fahrzeug schneller als 50 km/h fahren darf.
* **Rad schieben ohne Licht** (`beleuchtung_beispiele`): Das ist erlaubt; der Lenker muss es erst beleuchten, wenn er damit fährt.
* **Zwei Jahre Wartezeit** (`aufheben_beispiele`): Ein Lenkverbot wegen gefährlichen Verhaltens, das unbefristet oder für mehr als zwei Jahre gilt, darf erst nach zwei Jahren aufgehoben werden. Bei einem Verbot wegen Krankheit gilt diese Wartezeit nicht.
* **Bewilligung für andere mit** (`stvo_ladebewilligung`): Wer eine Ladebewilligung bekommt, öffnet die Stelle auch für alle anderen im Wesentlichen gleichartigen Ladetätigkeiten.
* **Die Polizei darf Laden am Gehsteig nicht bewilligen** (`stvo_ladebewilligung`), auch nicht im dringenden Einzelfall.

## Auslegung

* **Lenkverbot vor zwei Jahren einschränken:** Das Gesetz sperrt nur das Aufheben. Ob die Behörde das Verbot vorher wenigstens einschränken darf, bleibt `offen`.
* **„Mängel“ beim Verbot wegen Verhaltens:** § 59 Abs 2 Satz 2 spricht nur von Mängeln. Das Modell wendet ihn auch auf das Verbot wegen gefährlichen Verhaltens (lit b) an, weil Satz 3 dessen Aufhebung „überdies“ von der Wartezeit abhängig macht.
* **Licht abseits der Fahrbahn:** § 60 Abs 3 regelt nur Fahrzeuge auf der Fahrbahn. Am Radweg oder Bankett ist das Ergebnis bei schlechter Sicht `offen`; für E-Scooter verlangt § 68a Abs 5 Z 7 Licht auch dort.
* **Zwei Jahre wirksam:** Das Modell zählt sie ab dem Tag, an dem das Verbot wirksam wird; am gleichen Tag zwei Jahre später sind sie erfüllt.
* **Mangel, den man sofort beheben kann:** Aus § 58 Abs 2 liest das Modell, dass man dann nicht weiterfahren darf, bevor er behoben ist.
* **Selbstfahrender Rollstuhl:** Ob er bei Dunkelheit Licht braucht, bleibt `offen`; der OGH hat nur über Greifreifenrollstühle entschieden.
* **Hineinragen auf den Gehsteig:** § 8 Abs 4 erlaubt es für Ladetätigkeiten bis zehn Minuten (`HaltenParken.hineinragenErlaubt`). § 62 Abs 4 regelt das Aufstellen auf dem Gehsteig; das Modell prüft hier nur dieses.

## Zeitlicher Bereich

* Bis 30. Juni 2005 waren Heu- und Düngerfuhren von der Abdeckung ganz befreit, Stroh war nicht genannt. § 60 wurde 2026 nur bei der Bezeichnung des Ministeriums geändert. Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* Kraftfahrzeuge brauchen zusätzlich, was KFG und Kraftfahrverordnungen verlangen (Bauart, Beleuchtung, Ladungssicherung). Hier steht nur die StVO.
* @nicht-modelliert p58/abs1/satz2: siehe `StVO.AlkoholKontrolle`; Zwangsmaßnahmen nach § 5b.
* @nicht-modelliert p58/abs3/satz1: Verweis; `weiterfahrt` gilt ebenso, wenn die Polizei den Mangel beanstandet.
* @nicht-modelliert p59/abs2/satz1: Ermessen der Behörde über Fahrzeugart und Dauer.
* @nicht-modelliert p59/abs3/satz2: Einvernehmen der Landesregierungen untereinander.
* @nicht-modelliert p60/abs4: Verordnungsermächtigung.
* @nicht-modelliert p62/abs2: Vermeidung von Lärm nach Möglichkeit; ohne feste Grenze.
* @nicht-modelliert p62/abs4/satz2: Bedingungen, Befristung und Auflagen der Bewilligung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58 bis 62 StVO | `fahrtuechtig_beispiele`, `stvo_mangel_unterwegs`, `aufheben_beispiele`, `beleuchtung_beispiele`, `stvo_ladung`, `ueberdecken_beispiele`, `ladetaetigkeit_beispiele`, `stvo_ladebewilligung`

namespace AustrianLawLean.StVO.FahrzeugUndLadung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Fahrtüchtigkeit (§ 58 Abs 1) -/

/-- Welche Vorschrift das Lenken in diesem Zustand verbietet. -/
inductive Verbot where
  /-- § 5 Abs 1: Alkohol oder Suchtgift, allein oder mit anderen Ursachen. -/
  | alkoholOderSuchtgift
  /-- § 58 Abs 1: jede andere Fahruntüchtigkeit. -/
  | sonstigeUntuechtigkeit
  /-- Er ist fahrtüchtig, hat aber Alkohol oder Suchtgift konsumiert: Die Grenzwerte in `StVO.Alkohol` und im Führerscheingesetz können das Lenken trotzdem verbieten. -/
  | grenzwertePruefen
  /-- Weder § 58 Abs 1 noch § 5 Abs 1 verbietet es. -/
  | keines
  /-- Hängt davon ab, ob er das Fahrzeug beherrschen und die Vorschriften befolgen kann. -/
  | offen
  deriving DecidableEq, Repr

/-- § 58 Abs 1 Satz 1: Nach welcher Vorschrift ist das Lenken verboten? Lenken darf nur, wer das Fahrzeug beherrschen und die Vorschriften befolgen kann. Hat Alkohol oder Suchtgift mitgewirkt, gilt § 5 Abs 1 (VwGH Ra 2024/02/0237).
    * @key p58/abs1/satz1 -/
def verbot (beherrscht befolgt : Wertung) (alkoholOderSuchtgift : Bool) : Verbot :=
  match und beherrscht befolgt with
  | ja => if alkoholOderSuchtgift then .grenzwertePruefen else .keines
  | nein => if alkoholOderSuchtgift then .alkoholOderSuchtgift else .sonstigeUntuechtigkeit
  | Wertung.offen => .offen

/-- Was man als Nächstes tun muss, wenn man Medikamente nimmt und fahren will. -/
inductive MedikamentSchritt where
  | beipackzettelLesen
  | arztOderApothekerFragen
  | nichtLenken
  | keiner
  deriving DecidableEq, Repr

/-- § 58 Abs 1, OGH RS0131540: Was muss man tun, bevor man mit einem Medikament fährt? `warnung`: Der Beipackzettel weist auf eingeschränkte Fahrtüchtigkeit hin; `aufgeklaert`: Arzt oder Apotheker hat Auskunft gegeben; `zweifel`: danach bleiben Zweifel. -/
def medikamentSchritt (gelesen warnung aufgeklaert zweifel : Bool) : MedikamentSchritt :=
  if !gelesen then .beipackzettelLesen
  else if !warnung then .keiner
  else if !aufgeklaert then .arztOderApothekerFragen
  else if zweifel then .nichtLenken else .keiner

/-- Befund: Wer zu müde ist, um das Fahrzeug zu beherrschen, darf auch ohne Alkohol nicht lenken. Hat Alkohol mitgewirkt, gilt die strengere Vorschrift. -/
theorem fahrtuechtig_beispiele :
    verbot ja ja false = .keines ∧ verbot ja ja true = .grenzwertePruefen ∧ verbot nein ja false = .sonstigeUntuechtigkeit ∧ verbot ja nein false = .sonstigeUntuechtigkeit ∧ verbot nein ja true = .alkoholOderSuchtgift ∧ verbot Wertung.offen ja true = .offen ∧
    medikamentSchritt false false false false = .beipackzettelLesen ∧ medikamentSchritt true false false true = .keiner ∧ medikamentSchritt true true false false = .arztOderApothekerFragen ∧
    medikamentSchritt true true true true = .nichtLenken ∧ medikamentSchritt true true true false = .keiner := by
  decide

/-! ## Mangel unterwegs (§ 58 Abs 2 bis 4) -/

/-- § 58 Abs 2 und 3: Darf man mit dem mangelhaften Fahrzeug oder der mangelhaften Ladung weiterfahren? Nur wenn sich der Mangel nicht sofort beheben lässt, nur bis zum nächsten Ort, wo das geht (`nurBisDorthin`), nur mit den nötigen Sicherheitsvorkehrungen und nicht gegen ein Verbot der Polizei.
    * @key p58/abs2 -/
def weiterfahrt (sofortBehebbar nurBisDorthin : Bool) (vorkehrungen : Wertung) (verbotenVonPolizei : Bool) : Wertung :=
  und (ofBool (!sofortBehebbar && nurBisDorthin && !verbotenVonPolizei)) vorkehrungen

/-- § 58 Abs 3 Satz 2: Darf die Polizei die Weiterfahrt verbieten? Nur aus Gründen der Verkehrssicherheit und wenn die Vorkehrungen nicht ausreichen.
    * @key p58/abs3/satz2 -/
def polizeiDarfVerbieten (verkehrssicherheit vorkehrungenAusreichend : Wertung) : Wertung := und verkehrssicherheit (nicht vorkehrungenAusreichend)

/-- Wem der Lenker den Mangel melden muss. -/
inductive Empfaenger where
  | zulassungsbesitzer
  | besitzerOderVerfuegungsberechtigter
  /-- Der Lenker ist selbst Besitzer oder Zulassungsbesitzer. -/
  | niemand
  deriving DecidableEq, Repr

/-- § 58 Abs 4: Wem muss der Lenker den Mangel melden? Beim Kraftfahrzeug dem Zulassungsbesitzer, sonst dem Besitzer oder Verfügungsberechtigten; ist er das selbst (`selbst`), niemandem.
    * @key p58/abs4 -/
def meldenAn (kraftfahrzeug selbst : Bool) : Empfaenger := if selbst then .niemand else if kraftfahrzeug then .zulassungsbesitzer else .besitzerOderVerfuegungsberechtigter

/-- Befund: Mit einem Mangel, der sich nicht sofort beheben lässt, darf man vorsichtig bis zur nächsten Werkstatt fahren, aber nicht weiter. Wer ein fremdes Auto lenkt, muss den Mangel melden. -/
theorem stvo_mangel_unterwegs :
    weiterfahrt false true ja false = ja ∧ weiterfahrt true true ja false = nein ∧ weiterfahrt false false ja false = nein ∧ weiterfahrt false true nein false = nein ∧ weiterfahrt false true ja true = nein ∧
    polizeiDarfVerbieten ja nein = ja ∧ polizeiDarfVerbieten ja ja = nein ∧ polizeiDarfVerbieten nein nein = nein ∧
    meldenAn true false = .zulassungsbesitzer ∧ meldenAn false false = .besitzerOderVerfuegungsberechtigter ∧ meldenAn true true = .niemand := by
  decide

/-! ## Lenkverbot (§ 59) -/

/-- Grund des Lenkverbots. -/
inductive Grund where
  /-- Lit a: körperliche oder geistige Mängel. -/
  | mangel
  /-- Lit b: Verhalten im Straßenverkehr, insbesondere wiederholte einschlägige Strafen. -/
  | verhalten
  deriving DecidableEq, Repr

/-- § 59 Abs 1: Muss die Behörde das Lenken verbieten? Nur bei Fahrzeugen, für die man keine Berechtigung braucht, etwa dem Fahrrad, und nur, wenn der Mensch ungeeignet (lit a) oder wegen seines Verhaltens im Straßenverkehr eine Gefahr ist (lit b).
    * @key p59/abs1 -/
def mussVerbieten (ohneBerechtigungLenkbar : Bool) (ungeeignet gefahrDurchVerhalten : Wertung) : Wertung := und (ofBool ohneBerechtigungLenkbar) (oder ungeeignet gefahrDurchVerhalten)

/-- Lenkverbot: Grund, erster Tag der Wirksamkeit und letzter Tag (`none`: unbefristet). -/
structure Lenkverbot where
  grund : Grund
  wirksamAb : Datum
  bis : Option Datum
  deriving DecidableEq, Repr

/-- § 59 Abs 2 Satz 3: Gilt für dieses Verbot die Wartezeit von zwei Jahren? Nur bei gefährlichem Verhalten, wenn es unbefristet oder für mehr als zwei Jahre verfügt wurde. -/
def Lenkverbot.wartezeit (v : Lenkverbot) : Bool :=
  v.grund == .verhalten && (match v.bis with | none => true | some b => (Datum.plusJahre v.wirksamAb 2).le b)

/-- Was aus den Mängeln geworden ist, die zum Verbot geführt haben. -/
inductive Maengel where
  | unveraendert
  /-- Sie bestehen nicht mehr in vollem Umfang. -/
  | teilweiseWeggefallen
  | ganzWeggefallen
  deriving DecidableEq, Repr

/-- § 59 Abs 2 Satz 3: Ist das Aufheben am `tag` noch gesperrt? Bis das Verbot zwei Jahre wirksam war, wenn die Wartezeit gilt.
    * @key p59/abs2/satz3 -/
def Lenkverbot.gesperrt (v : Lenkverbot) (tag : Datum) : Bool := v.wartezeit && tag.lt (Datum.plusJahre v.wirksamAb 2)

/-- § 59 Abs 2 Satz 2 und 3: Muss die Behörde das Verbot am `tag` ganz aufheben? Wenn die Mängel ganz weggefallen sind und keine Wartezeit läuft.
    * @key p59/abs2/satz2 -/
def Lenkverbot.aufheben (v : Lenkverbot) (m : Maengel) (tag : Datum) : Bool := m == .ganzWeggefallen && !v.gesperrt tag

/-- § 59 Abs 2 Satz 2: Muss die Behörde das Verbot am `tag` einschränken? Wenn die Mängel nur teilweise weggefallen sind. Ob das Einschränken auch während der Wartezeit möglich ist, sagt das Gesetz nicht (`offen`). -/
def Lenkverbot.einschraenken (v : Lenkverbot) (m : Maengel) (tag : Datum) : Wertung :=
  if m = .unveraendert then nein else if v.gesperrt tag then Wertung.offen else ofBool (m == .teilweiseWeggefallen)

/-- Wer für das Lenkverbot zuständig ist. -/
inductive Zustaendig where
  | behoerde
  | landesregierungDesWohnsitzes
  deriving DecidableEq, Repr

/-- § 59 Abs 3 Satz 1: Wer entscheidet? Soll das Verbot in zwei oder mehr Bundesländern wirken, die Landesregierung des Wohnsitzes.
    * @key p59/abs3/satz1 -/
def zustaendig (bundeslaender : Nat) : Zustaendig := if 2 ≤ bundeslaender then .landesregierungDesWohnsitzes else .behoerde

/-- Befund (Grenzen beidseitig): Das unbefristete Lenkverbot wegen gefährlichen Verhaltens darf erst nach zwei Jahren aufgehoben werden, auch wenn sich der Mensch bessert. Gilt es genau zwei Jahre oder hat es gesundheitliche Gründe, gibt es keine Wartezeit. -/
theorem aufheben_beispiele :
    let v : Lenkverbot := ⟨.verhalten, ⟨2025, 3, 1⟩, none⟩
    v.aufheben .ganzWeggefallen ⟨2027, 2, 28⟩ = false ∧ v.aufheben .ganzWeggefallen ⟨2027, 3, 1⟩ = true ∧ v.aufheben .unveraendert ⟨2027, 3, 1⟩ = false ∧ v.aufheben .teilweiseWeggefallen ⟨2027, 3, 1⟩ = false ∧
    v.einschraenken .ganzWeggefallen ⟨2027, 2, 28⟩ = Wertung.offen ∧ v.einschraenken .teilweiseWeggefallen ⟨2027, 2, 28⟩ = Wertung.offen ∧ v.einschraenken .unveraendert ⟨2027, 2, 28⟩ = nein ∧ v.einschraenken .teilweiseWeggefallen ⟨2027, 3, 1⟩ = ja ∧ v.einschraenken .ganzWeggefallen ⟨2027, 3, 1⟩ = nein ∧
    ({ v with grund := .mangel } : Lenkverbot).aufheben .ganzWeggefallen ⟨2025, 4, 1⟩ = true ∧
    ({ v with bis := some ⟨2027, 2, 28⟩ } : Lenkverbot).wartezeit = false ∧ ({ v with bis := some ⟨2027, 3, 1⟩ } : Lenkverbot).wartezeit = true ∧
    mussVerbieten true nein ja = ja ∧ mussVerbieten true ja nein = ja ∧ mussVerbieten true nein nein = nein ∧ mussVerbieten false ja ja = nein ∧
    zustaendig 1 = .behoerde ∧ zustaendig 2 = .landesregierungDesWohnsitzes := by
  decide

/-! ## Zustand und Licht (§ 60) -/

/-- § 60 Abs 1: Darf man dieses Fahrzeug verwenden? Bei richtigem Betrieb darf es niemanden gefährden, niemanden mehr als gewöhnlich belästigen und nichts beschädigen, vor allem nicht die Fahrbahn.
    * @key p60/abs1 -/
def zustandErlaubt (gefaehrdet belaestigtUeberGewoehnlich beschaedigt : Wertung) : Wertung := nicht (oder gefaehrdet (oder belaestigtUeberGewoehnlich beschaedigt))

/-- Schnee- oder Eisschicht auf der Straße. -/
inductive Schneeschicht where
  | ununterbrochen
  | nichtNennenswertUnterbrochen
  | nennenswertUnterbrochen
  | keine
  deriving DecidableEq, Repr

/-- § 60 Abs 2: Sind Schneekufen erlaubt? Nur auf einer Schnee- oder Eisschicht ohne nennenswerte Unterbrechung.
    * @key p60/abs2 -/
def schneekufenErlaubt : Schneeschicht → Bool
  | .ununterbrochen | .nichtNennenswertUnterbrochen => true
  | .nennenswertUnterbrochen | .keine => false

/-- Was auf der Fahrbahn unterwegs ist oder steht. -/
inductive Unterwegs where
  | fahrzeug
  | fahrradGeschoben
  /-- Mit den Händen bewegt oder geschoben: wie ein Fußgänger. -/
  | rollstuhlMuskelkraft
  | rollstuhlSelbstfahrend
  deriving DecidableEq, Repr

/-- § 60 Abs 3 Satz 1 und 3: Muss das Fahrzeug auf der Fahrbahn beleuchtet sein? `sichtVerlangtLicht`: Dämmerung, Dunkelheit, Nebel oder entsprechende Witterung. Das geschobene Fahrrad ist ausgenommen. Steht das Fahrzeug still und ist es durch anderes Licht aus ungefähr 50 m erkennbar
    (`erkennbar50`), darf das Licht aus bleiben. Abseits der Fahrbahn (Radweg, Bankett) regelt § 60 nichts; dort ist es bei schlechter Sicht `offen`. Ebenso beim selbstfahrenden Rollstuhl: Er ist nach VwGH Ro 2023/02/0001 (`ECLI:AT:VWGH:2025:RO2023020001.J05`) nicht der „Rollstuhl“ des § 2 Abs 1 Z 19, was für die Lichtpflicht spricht; entschieden wurde sie dort nicht.
    * @key p60/abs3/satz1
    * @key p60/abs3/satz3 -/
def mussLeuchten (u : Unterwegs) (aufFahrbahn : Bool) (sichtVerlangtLicht : Wertung) (steht : Bool) (erkennbar50 : Wertung) : Wertung :=
  let pflicht := und sichtVerlangtLicht (if aufFahrbahn then nicht (und (ofBool steht) erkennbar50) else Wertung.offen)
  match u with
  | .fahrzeug => pflicht
  | .fahrradGeschoben | .rollstuhlMuskelkraft => nein
  | .rollstuhlSelbstfahrend => und pflicht Wertung.offen

/-- Lichtfarbe. -/
inductive Licht where
  | weiss
  | rot
  deriving DecidableEq, Repr

/-- § 60 Abs 3 Satz 2: Darf das Licht in diese Richtung leuchten? Weißes nicht nach hinten, rotes nicht nach vorne.
    * @key p60/abs3/satz2 -/
def lichtrichtungErlaubt (l : Licht) (nachVorne : Bool) : Bool := (l == .weiss) == nachVorne

/-- Befund: Wer sein Rad schiebt, braucht kein Licht. Ein geparktes Fahrzeug braucht keines, wenn die Straßenlaterne es aus rund 50 m erkennbar macht. -/
theorem beleuchtung_beispiele :
    mussLeuchten .fahrzeug true ja false ja = ja ∧ mussLeuchten .fahrzeug true nein false nein = nein ∧ mussLeuchten .fahrzeug false ja false nein = Wertung.offen ∧ mussLeuchten .fahrzeug false nein false nein = nein ∧ mussLeuchten .fahrzeug false ja true ja = Wertung.offen ∧ mussLeuchten .fahrzeug true ja true ja = nein ∧ mussLeuchten .fahrzeug true ja true nein = ja ∧
    mussLeuchten .fahrradGeschoben true ja false nein = nein ∧ mussLeuchten .rollstuhlMuskelkraft true ja false nein = nein ∧ mussLeuchten .rollstuhlSelbstfahrend true ja false nein = Wertung.offen ∧ mussLeuchten .rollstuhlSelbstfahrend true nein false nein = nein ∧
    lichtrichtungErlaubt .weiss true = true ∧ lichtrichtungErlaubt .weiss false = false ∧ lichtrichtungErlaubt .rot true = false ∧ lichtrichtungErlaubt .rot false = true ∧
    zustandErlaubt nein nein nein = ja ∧ zustandErlaubt ja nein nein = nein ∧ zustandErlaubt nein ja nein = nein ∧ zustandErlaubt nein nein ja = nein ∧
    schneekufenErlaubt .ununterbrochen = true ∧ schneekufenErlaubt .nichtNennenswertUnterbrochen = true ∧ schneekufenErlaubt .nennenswertUnterbrochen = false ∧ schneekufenErlaubt .keine = false := by
  decide

/-! ## Ladung (§ 61) -/

/-- § 61 Abs 1 Satz 1: Ist die Ladung richtig verwahrt? Sie darf den sicheren Betrieb nicht beeinträchtigen, niemanden gefährden, behindern oder belästigen und die Straße weder beschädigen noch verunreinigen.
    * @key p61/abs1/satz1 -/
def ladungRichtig (betriebBeeintraechtigt andereBetroffen strasseBetroffen : Wertung) : Wertung := nicht (oder betriebBeeintraechtigt (oder andereBetroffen strasseBetroffen))

/-- § 61 Abs 1 Satz 2: Darf ein Teil der Ladung nachschleifen? Nur bei Baumstämmen auf einem Holzbringungsweg mit Erlaubnis des Straßenerhalters.
    * @key p61/abs1/satz2 -/
def nachschleifenErlaubt (baumstaemme holzbringungsweg erlaubnis : Bool) : Bool := baumstaemme && holzbringungsweg && erlaubnis

/-- Wie das hintere Ende der Ladung zu kennzeichnen ist. -/
inductive Kennzeichnung where
  | keine
  | deutlich
  /-- Weiße Tafel mit rotem Rand aus rückstrahlendem Material. -/
  | tafel
  deriving DecidableEq, Repr

/-- § 61 Abs 2: Wie ist die Ladung hinten zu kennzeichnen? Erst wenn sie das Fahrzeug um mehr als 1 m überragt: deutlich, bei Dunkelheit mit der Tafel.
    * @key p61/abs2 -/
def kennzeichnung (ueberstandCm : Nat) (dunkel : Bool) : Kennzeichnung := if ueberstandCm ≤ 100 then .keine else if dunkel then .tafel else .deutlich

/-- § 61 Abs 3 Satz 1: Muss die Ladung in ein geschlossenes, undurchlässiges Fahrzeug oder einen solchen Behälter? Wenn sie durch Staub, Geruch, Abfallen, Ausrinnen oder Verspritzen Menschen belästigen oder die Straße verunreinigen oder vereisen kann.
    * @key p61/abs3/satz1 -/
def mussGeschlossen (kannBelaestigen kannVerunreinigen : Wertung) : Wertung := oder kannBelaestigen kannVerunreinigen

/-- § 61 Abs 3 Satz 2: Muss die Ladung mit einer Plane oder Ähnlichem abgedeckt werden? Wenn sie abgeweht werden kann; Heu, Stroh und Dünger nur, wenn das Fahrzeug schneller als 50 km/h fahren darf (`hoechstKmh`).
    * @key p61/abs3/satz2 -/
def mussUeberdecken (kannWehen : Wertung) (heuStrohDuenger : Bool) (hoechstKmh : Nat) : Wertung := und kannWehen (ofBool (!heuStrohDuenger || decide (50 < hoechstKmh)))

/-- Schutz gegen Lärm der Ladung. -/
inductive Laermschutz where
  | schalldaempfendeLage
  | festZusammengebunden
  | aneinandergepresst
  | keiner
  deriving DecidableEq, Repr

/-- § 61 Abs 4 und 5: Ist die Ladung gegen Lärm und Blenden gesichert? Was beim Fahren lärmen kann, braucht einen Schutz gegen Lärm; was blendet, muss auf offenen Fahrzeugen verhüllt sein.
    * @key p61/abs4
    * @key p61/abs5 -/
def laermUndBlendschutz (kannLaermen : Wertung) (l : Laermschutz) (blendet : Wertung) (offenesFahrzeug verhuellt : Bool) : Wertung :=
  und (oder (nicht kannLaermen) (ofBool (l != .keiner))) (oder (nicht blendet) (ofBool (!offenesFahrzeug || verhuellt)))

/-- Pflicht, wenn Ladung auf die Straße gefallen ist. -/
inductive Pflicht where
  | absichern
  | ladungEntfernen
  | strasseReinigen
  deriving DecidableEq, Repr

/-- § 61 Abs 6: Was muss der Lenker der Reihe nach tun, wenn Ladung auf die Straße fällt? Zuerst absichern, wenn sonst der Verkehr gestört wird, dann die Ladung entfernen und die Straße reinigen. Ist die Störung unklar, verlangt das Modell das Absichern.
    * @key p61/abs6 -/
def nachVerlust (stoerungDroht : Wertung) : List Pflicht := (if stoerungDroht = nein then [] else [.absichern]) ++ [.ladungEntfernen, .strasseReinigen]

/-- Befund (Grenzen beidseitig): Ragt die Ladung hinten 1 m hinaus, braucht sie keine Kennzeichnung, bei 1,01 m schon. -/
theorem stvo_ladung :
    kennzeichnung 100 true = .keine ∧ kennzeichnung 101 false = .deutlich ∧ kennzeichnung 101 true = .tafel ∧
    ladungRichtig nein nein nein = ja ∧ ladungRichtig ja nein nein = nein ∧ ladungRichtig nein ja nein = nein ∧ ladungRichtig nein nein ja = nein ∧ ladungRichtig nein nein Wertung.offen = Wertung.offen ∧
    nachschleifenErlaubt true true true = true ∧ nachschleifenErlaubt false true true = false ∧ nachschleifenErlaubt true false true = false ∧ nachschleifenErlaubt true true false = false ∧
    nachVerlust ja = [.absichern, .ladungEntfernen, .strasseReinigen] ∧ nachVerlust Wertung.offen = [.absichern, .ladungEntfernen, .strasseReinigen] ∧ nachVerlust nein = [.ladungEntfernen, .strasseReinigen] := by
  decide

/-- Befund (Grenzen beidseitig): Heu auf einem Anhänger, der höchstens 50 km/h fahren darf, muss nicht abgedeckt sein, darüber schon. Sand muss immer abgedeckt sein, wenn er wegwehen kann. -/
theorem ueberdecken_beispiele :
    mussUeberdecken ja true 50 = nein ∧ mussUeberdecken ja true 51 = ja ∧ mussUeberdecken ja false 25 = ja ∧ mussUeberdecken nein false 80 = nein ∧
    mussGeschlossen ja nein = ja ∧ mussGeschlossen nein ja = ja ∧ mussGeschlossen nein nein = nein ∧
    laermUndBlendschutz ja .keiner nein true false = nein ∧ laermUndBlendschutz ja .schalldaempfendeLage nein true false = ja ∧ laermUndBlendschutz ja .festZusammengebunden nein true false = ja ∧ laermUndBlendschutz ja .aneinandergepresst nein true false = ja ∧
    laermUndBlendschutz nein .keiner ja true false = nein ∧ laermUndBlendschutz nein .keiner ja true true = ja ∧ laermUndBlendschutz nein .keiner ja false false = ja := by
  decide

/-! ## Be- und Entladen (§ 62) -/

/-- Was jemand rund um das Laden tut. -/
inductive Vorgang where
  | beladen
  | entladen
  /-- Flüssigkeiten in ein Fahrzeug oder aus einem Fahrzeug schlauchen. -/
  | abschlauchen
  /-- Ladegut erst zusammentragen. -/
  | zusammentragen
  /-- Nach dem Entladen prüfen, ob alles da ist. -/
  | vollstaendigkeitPruefen
  /-- Längere Zeit warten, bis jemand die Ware übernimmt. -/
  | langeAufUebernahmeWarten
  /-- Die Ware am Zielort rund eine halbe Stunde lang einlagern. -/
  | amZielortEinlagern
  /-- Ein geliefertes Gerät am Zielort einschalten. -/
  | geraetInBetriebNehmen
  deriving DecidableEq, Repr

/-- § 62 Abs 1: Gehört das zur Ladetätigkeit? Beladen, Entladen und Abschlauchen; die übrigen Fälle hat der VwGH verneint (Ra 2026/02/0034, Ra 2024/02/0005). -/
def Vorgang.ladetaetigkeit : Vorgang → Bool
  | .beladen | .entladen | .abschlauchen => true
  | .zusammentragen | .vollstaendigkeitPruefen | .langeAufUebernahmeWarten | .amZielortEinlagern | .geraetInBetriebNehmen => false

/-- § 62 Abs 1 und 3: Verläuft das Laden vorschriftsmäßig? Es darf die Sicherheit des Verkehrs gar nicht und seine Leichtigkeit nicht wesentlich beeinträchtigen, muss `unverzueglich` beginnen und ohne Unterbrechung durchgeführt werden.
    * @key p62/abs1
    * @key p62/abs3 -/
def ladenRichtig (v : Vorgang) (sicherheitBeeintraechtigt leichtigkeitWesentlichBeeintraechtigt unverzueglich : Wertung) : Wertung :=
  und (ofBool v.ladetaetigkeit) (und (nicht (oder sicherheitBeeintraechtigt leichtigkeitWesentlichBeeintraechtigt)) unverzueglich)

/-- Befund: Der Lieferwagen darf in der Ladezone stehen, solange ausgeladen wird, aber nicht, während die Ware noch zusammengesucht oder im Geschäft eingeräumt wird. -/
theorem ladetaetigkeit_beispiele :
    ladenRichtig .entladen nein nein ja = ja ∧ ladenRichtig .beladen nein nein ja = ja ∧ ladenRichtig .abschlauchen nein nein ja = ja ∧ ladenRichtig .beladen ja nein ja = nein ∧ ladenRichtig .beladen nein ja ja = nein ∧ ladenRichtig .beladen nein nein nein = nein ∧
    ladenRichtig .zusammentragen nein nein ja = nein ∧ ladenRichtig .vollstaendigkeitPruefen nein nein ja = nein ∧ ladenRichtig .langeAufUebernahmeWarten nein nein ja = nein ∧ ladenRichtig .amZielortEinlagern nein nein ja = nein ∧ ladenRichtig .geraetInBetriebNehmen nein nein ja = nein := by
  decide

/-- Wo das Fahrzeug zum Laden steht. -/
inductive Ladeort where
  /-- Halten ist hier erlaubt. -/
  | haltenErlaubt
  /-- Halteverbot; `zusatztafel`: Eine Zusatztafel nach § 52 Z 13b nimmt die Ladetätigkeit aus. -/
  | halteverbot (zusatztafel : Bool)
  /-- Aufstellen auf dem Gehsteig, wo man nicht halten darf. -/
  | gehsteig
  deriving DecidableEq, Repr

/-- § 62 Abs 4 Satz 1: Braucht man für das Laden eine Bewilligung? Im Halteverbot ja, wenn keine Zusatztafel etwas anderes sagt; auf dem Gehsteig ja, wenn man dort nicht halten darf.
    * @key p62/abs4/satz1 -/
def bewilligungNoetig : Ladeort → Bool
  | .haltenErlaubt => false
  | .halteverbot zusatztafel => !zusatztafel
  | .gehsteig => true

/-- Wer die Bewilligung geben soll. -/
inductive Stelle where
  | behoerde
  /-- Organ der Straßenaufsicht, etwa die Polizei vor Ort. -/
  | strassenaufsicht
  deriving DecidableEq, Repr

/-- § 62 Abs 5 Satz 1 und 3: Darf diese Stelle die Bewilligung geben? Voraussetzung ist, dass das Laden anderswo besonders umständlich wäre und weder Schaden am Gehsteig noch weniger Sicherheit noch eine wesentliche Behinderung zu befürchten ist (`bedenken`).
    Die Straßenaufsicht darf es nur im dringenden Einzelfall und nie für den Gehsteig.
    * @key p62/abs5/satz1
    * @key p62/abs5/satz3 -/
def bewilligungMoeglich (s : Stelle) (o : Ladeort) (anderswoUmstaendlich bedenken dringenderEinzelfall : Wertung) : Wertung :=
  let grund := und anderswoUmstaendlich (nicht bedenken)
  match s with
  | .behoerde => grund
  | .strassenaufsicht => und (und grund dringenderEinzelfall) (ofBool (o != .gehsteig))

/-- § 62 Abs 5 Satz 2: Darf man die Bewilligung nützen? Der Antragsteller, und jeder andere für eine im Wesentlichen gleichartige Ladetätigkeit.
    * @key p62/abs5/satz2 -/
def bewilligungGilt (antragsteller : Bool) (gleichartig : Wertung) : Wertung := oder (ofBool antragsteller) gleichartig

/-- Befund: Im Halteverbot braucht man fürs Laden eine Bewilligung, wenn keine Zusatztafel es erlaubt. Die Polizei darf sie im dringenden Einzelfall geben, für den Gehsteig nie. Sie gilt auch für andere, die Gleichartiges laden. -/
theorem stvo_ladebewilligung :
    bewilligungNoetig .haltenErlaubt = false ∧ bewilligungNoetig (.halteverbot false) = true ∧ bewilligungNoetig (.halteverbot true) = false ∧ bewilligungNoetig .gehsteig = true ∧
    bewilligungMoeglich .behoerde .gehsteig ja nein nein = ja ∧ bewilligungMoeglich .behoerde .gehsteig nein nein ja = nein ∧ bewilligungMoeglich .behoerde .gehsteig ja ja ja = nein ∧
    bewilligungMoeglich .strassenaufsicht (.halteverbot false) ja nein ja = ja ∧ bewilligungMoeglich .strassenaufsicht (.halteverbot false) ja nein nein = nein ∧ bewilligungMoeglich .strassenaufsicht (.halteverbot false) ja ja ja = nein ∧
    bewilligungMoeglich .strassenaufsicht .gehsteig ja nein ja = nein ∧
    bewilligungGilt true nein = ja ∧ bewilligungGilt false ja = ja ∧ bewilligungGilt false nein = nein := by
  decide

end AustrianLawLean.StVO.FahrzeugUndLadung
