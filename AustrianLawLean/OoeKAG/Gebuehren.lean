import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Krankenanstaltengesetz 1997: Pflege- und Sondergebühren, Zahlungspflicht und Einbringung (§§ 51, 53 bis 56 Oö. KAG 1997)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 26. Dezember 2026 (Gesetzesnummer 10000568): § 51 (`LOO40020840`, seit 1. Jänner 2020),
§ 53 (`LOO40016828`, seit 1. Juli 2015), § 54 (`LOO40016829`, seit 1. Juli 2015), § 55 (`LOO40019190`, seit 28. September 2018),
§ 56 (`LOO40014463`, seit 1. Jänner 2014). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 51 Abs 3 Satz 1:** „Bei Entbindungen ist das Entbindungspauschale das Entgelt für alle Leistungen der Krankenanstalt in der
  allgemeinen Gebührenklasse einschließlich des Beistandes durch eine in der Anstalt angestellte Hebamme und der anschließenden
  Wochenbettpflege bis zu insgesamt zehn Tagen.“
* **§ 51 Abs 4:** „In den Fällen des § 46 Abs. 6 werden die Pflegegebühren nur für eine Person in Rechnung gestellt. Für Begleitpersonen
  in den Fällen des § 46 Abs. 7 sind jedoch Pflegegebühren zu entrichten; die Höhe dieser Pflegegebühren ist von der Landesregierung durch
  Verordnung festzusetzen und darf die für die Unterbringung (einschließlich der Verpflegung) der Begleitperson entstehenden Kosten nicht
  überschreiten.“
* **§ 51 Abs 5:** „Für den Aufnahme- und den Entlassungstag sind die Pflegegebühren in voller Höhe zu entrichten. Bei Überstellung eines
  Patienten in eine andere Krankenanstalt in Oberösterreich hat nur die übernehmende Krankenanstalt Anspruch auf die Pflegegebühren für
  diesen Tag.“
* **§ 53 Abs 3 Satz 2:** „Mit der Ambulanzgebühr werden die Leistungen der Fondskrankenanstalten für jene ambulant untersuchten und
  behandelten Patienten abgegolten, die nicht über den Oö. Gesundheitsfonds durch Ambulanz-Gebührenersätze abgerechnet werden.“
* **§ 53 Abs 3 Satz 3:** „Wird eine Person auf Grund des Ergebnisses der ambulanten Untersuchung oder Behandlung am selben Tag als Patient
  in die Anstalt aufgenommen, ist die auf den Aufnahmetag entfallende Ambulanzgebühr nicht zu entrichten.“
* **§ 54 Abs 1:** Die dort genannten Ärzte „sind berechtigt, von Patienten der Sonderklasse ein Honorar zu verlangen (Ärztehonorar).“
* **§ 54 Abs 3:** „Dem Rechtsträger der Krankenanstalt gebührt für die Bereitstellung der Einrichtungen der Anstalt ein Anteil in der Höhe
  von 31% an den Ärztehonoraren.“
* **§ 55 Abs 1:** „Zur Bezahlung der in einer Krankenanstalt aufgelaufenen Pflege-(Sonder-)gebühren ist in erster Linie der Patient selbst
  verpflichtet, sofern nicht eine andere physische oder juristische Person auf Grund sozialversicherungsrechtlicher Bestimmungen, sonstiger
  gesetzlicher Vorschriften oder vertraglich ganz oder teilweise dazu verpflichtet ist oder dafür Ersatz zu leisten hat.“
* **§ 55 Abs 2 Satz 1:** „Können die Pflege-(Sonder-)gebühren nicht beim Patienten selbst oder bei den sonstigen im Abs. 1 genannten
  Personen hereingebracht werden, sind zum Ersatz die für ihn unterhaltspflichtigen Personen heranzuziehen.“
* **§ 55 Abs 4:** „Andere als die in den §§ 51, 53 und 54 vorgesehenen Gebühren oder Entgelte dürfen nicht eingehoben werden.“
* **§ 56 Abs 1:** „Die Pflege-(Sonder-)gebühren sind mit dem Tag der Vorschreibung fällig. Nach Ablauf von sechs Wochen ab dem
  Fälligkeitstag sind Verzugszinsen in der Höhe von 8,5% zu berechnen. In der Pflege-(Sonder-)gebührenrechnung ist der Verpflichtete
  aufzufordern, den ausgewiesenen Betrag binnen zwei Wochen zu bezahlen.“
* **§ 56 Abs 2:** Zur Vorauszahlung kann aufgefordert werden; „Dies gilt nicht für unbemittelte oder gemäß § 145 ASVG von einem
  Versicherungsträger eingewiesene Personen, die in die allgemeine Gebührenklasse aufgenommen werden.“
* **§ 56 Abs 3 Satz 2:** „Wurde die Zahlungsfrist erstreckt oder Teilzahlung gewährt, sind die gesetzlichen Verzugszinsen für die Dauer des
  Aufschubes nicht zu berechnen.“
* **§ 56 Abs 7:** „Gegen die Vorschreibung (Abs. 1) steht demjenigen, gegen den sie sich richtet, der Einspruch zu, der binnen zwei Wochen
  nach Zustellung schriftlich bei der Stelle einzubringen ist, die die Pflege-(Sonder-)gebührenrechnung ausgestellt hat.“

**Über den Fonds abgerechnet:** Die Regeln zu Pflegetagen und Gebühren betreffen Patienten, deren Leistungen nicht über den
Oö. Gesundheitsfonds abgerechnet werden (etwa Selbstzahler); bei Sozialversicherten in Fondskrankenanstalten gelten dafür eigene
Gebührenersätze (§§ 59, 60, 66; nicht modelliert).

**Öffentlich oder privat:** Die Funktionen rechnen öffentliche Anstalten. Nach § 88 Abs 1 Z 2 und 2a gelten § 54 auch für private,
§§ 51 bis 53 und § 56 Abs 1 zweiter und dritter Satz (Fälligkeit, Verzugszinsen) nur für gemeinnützige private Anstalten; §§ 55 und
56 im Übrigen (Zahlungspflicht, Einspruch) nennt § 88 nicht. Für die Ärztehonorare
gelten §§ 55 und 56 aber nach § 54 Abs 4 sinngemäß, also auch bei privaten Anstalten. Fristenunterbrechungen des Jahres 2020 (COVID-19)
sind nicht berücksichtigt.

## Stichtage

§ 51 ab 1. Jänner 2020 (die Vorfassung `LOO40007364` nannte den ‚Hauptverband‘ statt des Dachverbands), § 53 ab 1. Juli 2015 (Vorfassung
`LOO40007366`: Ärzteanteile auch aus den Ambulanz-Gebührenersätzen), § 54 Abs 3 ab 1. Juli 2015 (vorher 25 %, `LOO40015305`), § 55 ab 28. September 2018, § 56 ab 1. Jänner 2014 (Vorfassung
`LOO40003962`: Abs 8 sah die Berufung an den Unabhängigen Verwaltungssenat vor). Die Funktionen mit Stichtag geben davor `offen` oder `none`; `imEntbindungspauschale`,
`verrechnetePersonen`, `begleitgebuehrZulaessig` und `endgueltig` nehmen keinen Stichtag.

## Rechtsprechung

* VwGH 31. 1. 2011, 2007/11/0078 (ECLI:AT:VWGH:2011:2007110078.X01): »Eine Zahlungsverpflichtung der unterhaltspflichtigen Person nach § 55
  Abs. 2 OÖ KAG 1997 ist nur dann zu verneinen, wenn im Zeitpunkt der Aufnahme in die Krankenanstalt klar war oder bei sorgfältigem Verhalten
  des zuständigen Arztes der Krankenanstalt (§ 46 Abs. 1 Oö. KAG 1997) erkannt hätte werden müssen, dass der (minderjährige) Patient einer
  Aufnahme in stationäre Behandlung iSd. § 46 Abs. 3 Oö. KAG 1997 gar nicht bedurfte.« (`unterhaltspflichtige`)
* VwGH 13. 8. 2003, 2002/11/0222 (ECLI:AT:VWGH:2003:2002110222.X01): bei Ablehnung der Leistungspflicht durch den Sozialversicherungsträger
  ist der Patient zur Zahlung verpflichtet; die Auffassungsunterschiede sind im Leistungsstreitverfahren auszutragen.
* VwGH 18. 12. 2006, 2003/11/0267 (ECLI:AT:VWGH:2006:2003110267.X01), zu §§ 45 Abs 3 und 54: »Aus einer vom Patienten unterschriebenen
  Verpflichtungserklärung ergibt sich unzweifelhaft, dass dieser Patient damit die Aufnahme in die Sonderklasse des Krankenhauses verlangt
  hat.« (nicht modelliert).
* Abfragen nach ‚Oö. KAG 1997 § 56‘ (Justiz, VwGH, LVwG) ohne Treffer, Stand 26. Dezember 2026, nur Rechtssätze.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): Ob die Zweiwochenfrist für den Einspruch (§ 56 Abs 7) an einem
Samstag, Sonntag oder Feiertag auf den nächsten Werktag verlängert wird, sagt das Gesetz nicht. Die Rechnung ist eine Forderung des
Rechtsträgers, kein Bescheid; das Modell gibt am Wochenende daher `offen` zwischen den Lesarten ohne und mit Verschiebung.

## Befunde

* **Keine Zinsen in den ersten sechs Wochen (`zinsen_erst_nach_sechs_wochen`):** Die Zahlung ist binnen zwei Wochen zu leisten; Verzugszinsen
  laufen aber erst nach Ablauf von sechs Wochen ab der Vorschreibung.
* **Überstellung (`pflegetage_bei_ueberstellung`):** Der Überstellungstag zählt nur bei der übernehmenden Anstalt; die abgebende rechnet einen
  Tag weniger.

**Annahmen (Lesarten):** (1) Ein Aufenthalt über die Tage `aufnahme` bis `entlassung` (beide voll) zählt so viele Pflegetage wie Kalendertage.
(2) Die sechs Wochen bis zu den
Zinsen zählen ab der Vorschreibung und werden nicht verschoben (an ihrem Ende hängt keine Handlung).
(3) Die Berechnung des Anteils von 31 % rundet das Gesetz nicht; das Modell rechnet mit `Rat`. (4) Beim Einspruch ist
`eingebracht` der Tag des Einlangens.

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

Die Höhe der Pflege- und Sondergebühren (Verordnungen der Landesregierung, § 53 Abs 5), die Ambulanzgebühr und die Ärzteanteile im Einzelnen
(§ 53 Abs 4), die Aufteilung des Ärztehonorars unter den Ärzten (§ 54 Abs 2 und 5), die Vollstreckung aus Rückstandsausweisen (§ 56 Abs 5 und
6), das Verfahren nach dem Einspruch (§ 56 Abs 7 ab Satz 4) und die Wirkung eines Einspruchs auf die Vollstreckbarkeit nach Abs 4. Die Kosten nach § 51 Abs 2 sind nur als Sondergebühr geführt. Die Mindesthöhe der Pflegegebühren nicht von Gebietskörperschaften verwalteter Anstalten (§ 62 Abs 2) und die
Verbote nach § 55 Abs 4 sind nicht gerechnet.

@nicht-modelliert 10000568/p51/abs1: allgemeine Begriffsbestimmung der Pflegegebühr ohne eigene Regel.
@nicht-modelliert 10000568/p51/abs2: Aufzählung der nicht inbegriffenen Leistungen, hier nur als Sondergebühr geführt.
@nicht-modelliert 10000568/p51/abs3a: Tagesklinik-Pflegegebühr, Höhe durch Verordnung.
@nicht-modelliert 10000568/p53/abs1: Aufzählung der Sondergebühren ohne Höhe.
@nicht-modelliert 10000568/p53/abs2: entfallen.
@nicht-modelliert 10000568/p53/abs4: Ärzteanteile an der Ambulanzgebühr, Anzeige und Untersagung.
@nicht-modelliert 10000568/p53/abs5: Verordnungsermächtigung.
@nicht-modelliert 10000568/p53/abs6: sinngemäße Anwendung des § 51 Abs 5 auf die Anstaltsgebühr.
@nicht-modelliert 10000568/p54/abs1: Honorar nur von Patienten der Sonderklasse; die Klasse ist eine Tatsache ohne eigene Rechnung.
@nicht-modelliert 10000568/p55/abs4: Verbot anderer Entgelte; ob ein Entgelt vorgesehen ist, ist die ganze Frage.
@nicht-modelliert 10000568/p54/abs2: Aufteilung unter den Ärzten.
@nicht-modelliert 10000568/p54/abs4: Einbringung namens der Ärzteschaft.
@nicht-modelliert 10000568/p54/abs5: Vereinbarung über die Honorarberechtigung nach § 46 KAKuG.
@nicht-modelliert 10000568/p55/abs3: entfallen.
@nicht-modelliert 10000568/p56/abs5: Vollstreckung aus Rückstandsausweisen.
@nicht-modelliert 10000568/p56/abs6: sinngemäße Anwendung auf Vorauszahlungen.
-/

-- Modultabelle: §§ 51, 53 bis 56 Oö. KAG (Pflegegebühren, Ärztehonorar, Zahlungspflicht, Rechnung, Zinsen, Einspruch) | `zinsen_erst_nach_sechs_wochen`

namespace AustrianLawLean.OoeKAG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Pflegetage und Pflegegebühren (§ 51) -/

/-- Pflegetage, die die abgebende Anstalt für einen Aufenthalt von `aufnahme` bis `entlassung` berechnen darf; Aufnahme- und
Entlassungstag zählen voll, bei Überstellung in eine andere Anstalt in Oberösterreich nicht der Entlassungstag. `none` vor dem
1. Jänner 2020 (Aufnahmetag) und bei einer Entlassung vor der Aufnahme.
@key 10000568/p51/abs5 -/
def pflegetage (aufnahme entlassung : Datum) (ueberstellungInOoe : Bool) : Option Nat :=
  if Datum.lt aufnahme ⟨2020, 1, 1⟩ || Datum.lt entlassung aufnahme then none
  else some (Datum.toTag entlassung - Datum.toTag aufnahme + (if ueberstellungInOoe then 0 else 1))

theorem pflegetage_bei_ueberstellung :
    pflegetage ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ false = some 5 ∧ pflegetage ⟨2026, 3, 9⟩ ⟨2026, 3, 13⟩ true = some 4 ∧
      pflegetage ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ false = some 1 ∧ pflegetage ⟨2026, 3, 9⟩ ⟨2026, 3, 9⟩ true = some 0 ∧
      pflegetage ⟨2019, 12, 31⟩ ⟨2020, 1, 5⟩ false = none ∧ pflegetage ⟨2026, 3, 13⟩ ⟨2026, 3, 9⟩ false = none := by
  decide +kernel

/-- § 51 Abs 3: Ist ein Tag der Wochenbettpflege (ab der Entbindung gezählt, Tag 1 = erster) noch mit dem Entbindungspauschale
abgegolten? Bis zu insgesamt zehn Tage. `none` für den Tag 0, den es nicht gibt. @key 10000568/p51/abs3 -/
def imEntbindungspauschale (wochenbetttag : Nat) : Option Bool :=
  if wochenbetttag = 0 then none else some (decide (wochenbetttag ≤ 10))

theorem ooekag_pauschale_grenze :
    imEntbindungspauschale 10 = some true ∧ imEntbindungspauschale 11 = some false ∧ imEntbindungspauschale 0 = none := by decide

/-- Wessen Aufenthalt eine Begleitperson begleitet. -/
inductive Begleitfall where
  /-- § 46 Abs 6: Säugling und Mutter bzw. Begleitperson nur gemeinsam. -/
  | gemeinsamNoetig
  /-- § 46 Abs 7: besonders berücksichtigungswürdige Begleitung. -/
  | besondereBegleitung
  deriving DecidableEq, Repr

/-- § 51 Abs 4: Zahl der Personen, für die von Patient und Begleitperson Pflegegebühren verrechnet werden.
@key 10000568/p51/abs4 -/
def verrechnetePersonen : Begleitfall → Nat
  | .gemeinsamNoetig => 1
  | .besondereBegleitung => 2

/-- § 51 Abs 4 Satz 2: Die Gebühr für die Begleitperson darf die Kosten nicht überschreiten.
@key 10000568/p51/abs4 -/
def begleitgebuehrZulaessig (gebuehrCent kostenCent : Nat) : Bool := decide (gebuehrCent ≤ kostenCent)

theorem begleitgebuehr_grenze :
    begleitgebuehrZulaessig 4000 4000 = true ∧ begleitgebuehrZulaessig 4001 4000 = false ∧
      verrechnetePersonen .gemeinsamNoetig = 1 ∧ verrechnetePersonen .besondereBegleitung = 2 := by decide

/-! ## Ambulanzgebühr am Aufnahmetag (§ 53 Abs 3) -/

/-- Ist die Ambulanzgebühr für den Tag zu entrichten? Nicht, wenn die Person auf Grund der ambulanten Untersuchung am selben Tag als
Patient aufgenommen wird. Die Leistungen nach § 51 Abs 2 sind von der Ambulanzgebühr ausgenommen (`leistungNachAbs2`). Wird die
Behandlung über den Oö. Gesundheitsfonds durch Ambulanz-Gebührenersätze abgerechnet (`ueberFonds`, Satz 2; etwa bei
Sozialversicherten in Fondskrankenanstalten), schuldet der Patient keine Ambulanzgebühr. `none` vor dem
1. Juli 2015. @key 10000568/p53/abs3 -/
def ambulanzgebuehr (stichtag : Datum) (leistungNachAbs2 aufgenommenAmSelbenTagAufGrundDerAmbulanz ueberFonds : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2015, 7, 1⟩ then none
  else some (!leistungNachAbs2 && !aufgenommenAmSelbenTagAufGrundDerAmbulanz && !ueberFonds)

theorem ambulanz_faelle :
    ambulanzgebuehr ⟨2026, 1, 7⟩ false false false = some true ∧ ambulanzgebuehr ⟨2026, 1, 7⟩ false true false = some false ∧
      ambulanzgebuehr ⟨2026, 1, 7⟩ true false false = some false ∧ ambulanzgebuehr ⟨2026, 1, 7⟩ false false true = some false ∧
      ambulanzgebuehr ⟨2015, 6, 30⟩ false false false = none := by
  decide +kernel

/-! ## Ärztehonorar (§ 54) -/

/-- § 54 Abs 3: Anteil des Rechtsträgers, 31 % der Ärztehonorare (in Cent, ungerundet). `none` vor dem 1. Juli 2015 (die Vorfassung
`LOO40015305` sah 25 % vor). @key 10000568/p54/abs3 -/
def anteilTraeger (stichtag : Datum) (honorarCent : Nat) : Option Rat :=
  if Datum.lt stichtag ⟨2015, 7, 1⟩ then none else some ((honorarCent : Rat) * 31 / 100)

theorem ooekag_anteil_beispiel : anteilTraeger ⟨2015, 7, 1⟩ 100000 = some 31000 ∧ anteilTraeger ⟨2015, 6, 30⟩ 100000 = none := by
  decide +kernel

/-! ## Wer zahlt (§ 55) -/

/-- Wie weit ein anderer nach Sozialversicherungsrecht, Gesetz oder Vertrag verpflichtet ist. -/
inductive Verpflichtung where
  | keine
  | teilweise
  | ganz
  deriving DecidableEq, Repr

/-- Wer zahlt. -/
inductive Zahler where
  | patient
  | andereVerpflichtete
  /-- jeder für seinen Teil. -/
  | beide
  deriving DecidableEq, Repr

/-- § 55 Abs 1: in erster Linie der Patient, soweit nicht ein anderer ‚ganz oder teilweise‘ verpflichtet ist.
@key 10000568/p55/abs1 -/
def ersterZahler (stichtag : Datum) : Verpflichtung → Option Zahler := fun v =>
  if Datum.lt stichtag ⟨2018, 9, 28⟩ then none
  else some (match v with | .keine => .patient | .teilweise => .beide | .ganz => .andereVerpflichtete)

theorem erster_zahler_faelle :
    ersterZahler ⟨2026, 1, 7⟩ .keine = some .patient ∧ ersterZahler ⟨2026, 1, 7⟩ .teilweise = some .beide ∧
      ersterZahler ⟨2026, 1, 7⟩ .ganz = some .andereVerpflichtete ∧ ersterZahler ⟨2018, 9, 27⟩ .keine = none := by decide +kernel

/-- Verhältnis der unterhaltspflichtigen Person zum Patienten, soweit § 47 Oö. SHG 1998 danach unterscheidet. -/
inductive Angehoerige where
  | grosselternOderEnkel
  /-- ein minderjähriges Kind, das für die Gebühren eines Elternteils herangezogen würde. -/
  | minderjaehrigesKind
  | sonstige
  deriving DecidableEq, Repr

/-- § 55 Abs 2: Sind Unterhaltspflichtige heranzuziehen? Erst, wenn die Gebühren beim Patienten und den anderen Verpflichteten nicht
hereingebracht werden können. Satz 2 erklärt ‚§ 47 Abs. 3 Z 1 und 2‘ des Oö. SHG 1998 für sinngemäß anwendbar; diese Ausnahmen
(Großeltern und Enkel; Minderjährige für Leistungen an ihre Eltern) stehen seit LGBl. Nr. 39/2018 in § 47 Abs 2 (`LOO40018744`,
vorher Abs 3, `LOO12009180`). Die Verweisung nennt eine Stelle, die es nicht mehr gibt; für diese Angehörigen ist das Ergebnis daher
`offen`. Nach VwGH 2007/11/0078 nicht heranzuziehen, wenn bei der Aufnahme klar war oder erkannt hätte werden müssen, dass der
(minderjährige) Patient der stationären Aufnahme nicht bedurfte (`nichtBeduerftigErkennbar`).
@key 10000568/p55/abs2 -/
def unterhaltspflichtige (stichtag : Datum) (unterhaltspflichtig hereinbringbar : Bool) (verhaeltnis : Angehoerige)
    (patientMinderjaehrig : Bool) (nichtBeduerftigErkennbar : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2018, 9, 28⟩ then .offen
  else if !unterhaltspflichtig || hereinbringbar then .nein
  else
    let grund : Wertung := if patientMinderjaehrig then nichtBeduerftigErkennbar.nicht else .ja
    match verhaeltnis with
    | .sonstige => grund
    | _ => grund.und .offen

theorem unterhaltspflichtige_faelle :
    unterhaltspflichtige ⟨2026, 1, 7⟩ true false .sonstige true .nein = .ja ∧
      unterhaltspflichtige ⟨2026, 1, 7⟩ true false .sonstige true .ja = .nein ∧
      unterhaltspflichtige ⟨2026, 1, 7⟩ true false .sonstige true .offen = .offen ∧
      unterhaltspflichtige ⟨2026, 1, 7⟩ true false .sonstige false .ja = .ja ∧
      unterhaltspflichtige ⟨2026, 1, 7⟩ true false .grosselternOderEnkel false .nein = .offen ∧
      unterhaltspflichtige ⟨2026, 1, 7⟩ true false .minderjaehrigesKind false .nein = .offen ∧
      unterhaltspflichtige ⟨2026, 1, 7⟩ true true .sonstige true .nein = .nein ∧
      unterhaltspflichtige ⟨2026, 1, 7⟩ false false .sonstige true .nein = .nein ∧
      unterhaltspflichtige ⟨2018, 9, 27⟩ true false .sonstige true .nein = .offen := by decide +kernel

/-! ## Rechnung, Zahlung und Zinsen (§ 56 Abs 1 bis 4) -/

/-- § 56 Abs 1: Ist eine Zahlung an `zahlung` innerhalb der zwei Wochen? Ab welchem Tag sie zählen (Vorschreibung oder Zustellung der
Rechnung), sagt der Satz nicht, und ob ein Ende am Wochenende oder Feiertag verschoben wird, auch nicht; wo die Lesarten auseinander
gehen, `offen`. Eine Zustellung vor der Vorschreibung ist eine unmögliche Angabe (`offen`). Vor dem 1. Jänner 2014 `offen`.
@key 10000568/p56/abs1 -/
def zahlungRechtzeitig (vorschreibung zustellung zahlung : Datum) : Wertung :=
  if Datum.lt vorschreibung ⟨2014, 1, 1⟩ || Datum.lt zustellung vorschreibung then .offen
  else
    let a := rechtzeitigMitOderOhneVerschiebung (Datum.plusTage vorschreibung 14) zahlung
    let b := rechtzeitigMitOderOhneVerschiebung (Datum.plusTage zustellung 14) zahlung
    if a = b then a else .offen

/-- § 56 Abs 1 Satz 3: Sind am Tag `heute` Verzugszinsen auf einen unbezahlten Betrag zu berechnen? Erst nach Ablauf von sechs Wochen ab dem Fälligkeitstag; nicht für
die Dauer eines Aufschubs oder einer Teilzahlung (Abs 3).
@key 10000568/p56/abs1
@key 10000568/p56/abs3 -/
def zinsenAm (vorschreibung heute : Datum) (waehrendAufschub : Bool) : Option Bool :=
  if Datum.lt vorschreibung ⟨2014, 1, 1⟩ then none
  else some (Datum.lt (Datum.plusTage vorschreibung 42) heute && !waehrendAufschub)

/-- Der gesetzliche Verzugszinssatz von 8,5 v. H. -/
def verzugszinssatz : Rat := 17 / 200

theorem zinsen_erst_nach_sechs_wochen :
    zinsenAm ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ false = some false ∧ zinsenAm ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ false = some true ∧
      zinsenAm ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true = some false ∧ zinsenAm ⟨2013, 12, 31⟩ ⟨2014, 3, 1⟩ false = none := by
  decide +kernel

theorem ooekag_zahlung_faelle :
    zahlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧
      zahlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
      zahlungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 3, 18⟩ = .offen ∧
      zahlungRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 7⟩ ⟨2026, 3, 22⟩ = .offen ∧
      zahlungRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ ⟨2014, 1, 3⟩ = .offen ∧
      zahlungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = .offen := by decide +kernel

/-- § 56 Abs 2: Darf eine Vorauszahlung verlangt werden? Nicht von unbemittelten oder nach § 145 ASVG eingewiesenen Personen, die in die
allgemeine Gebührenklasse aufgenommen werden. @key 10000568/p56/abs2 -/
def vorauszahlungVerlangbar (stichtag : Datum) (unbemitteltOderEingewiesen145 allgemeineKlasse : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none else some (!(unbemitteltOderEingewiesen145 && allgemeineKlasse))

theorem vorauszahlung_faelle :
    vorauszahlungVerlangbar ⟨2026, 1, 7⟩ true true = some false ∧ vorauszahlungVerlangbar ⟨2026, 1, 7⟩ true false = some true ∧
      vorauszahlungVerlangbar ⟨2026, 1, 7⟩ false true = some true ∧ vorauszahlungVerlangbar ⟨2013, 1, 7⟩ false true = none := by
  decide +kernel

/-- Worauf die Vollstreckbarkeit nach § 56 Abs 4 abstellt. -/
inductive Zahlungsplan where
  /-- ohne Aufschub: nach Ablauf der zweiwöchigen Zahlungsfrist. -/
  | keiner
  /-- erstreckte Zahlungsfrist, sie endet an `ende`: zwei Wochen danach. -/
  | erstreckt (ende : Datum)
  /-- Teilzahlung, ein Teilbetrag war an `faellig` nicht bezahlt: zwei Wochen nach der Fälligkeit, für den ganzen Rest. -/
  | teilzahlungVersaeumt (faellig : Datum)
  deriving DecidableEq, Repr

/-- Ist die unbezahlte Forderung am `heute` nach Abs 4 vollstreckbar, also die maßgebende Frist abgelaufen? Vor dem 1. Jänner 2014
`offen`. @key 10000568/p56/abs4 -/
def vollstreckbar (vorschreibung zustellung heute : Datum) : Zahlungsplan → Wertung := fun p =>
  if Datum.lt vorschreibung ⟨2014, 1, 1⟩ || Datum.lt zustellung vorschreibung then .offen
  else match p with
    | .keiner => (zahlungRechtzeitig vorschreibung zustellung heute).nicht
    | .erstreckt e => (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage e 14) heute).nicht
    | .teilzahlungVersaeumt f => (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage f 14) heute).nicht

theorem vollstreckbar_faelle :
    vollstreckbar ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .keiner = .nein ∧
      vollstreckbar ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .keiner = .ja ∧
      vollstreckbar ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 6, 13⟩ (.erstreckt ⟨2026, 5, 29⟩) = .ja ∧
      vollstreckbar ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 6, 14⟩ (.erstreckt ⟨2026, 5, 30⟩) = .offen ∧
      vollstreckbar ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 16⟩ (.teilzahlungVersaeumt ⟨2026, 4, 1⟩) = .ja ∧
      vollstreckbar ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 15⟩ (.teilzahlungVersaeumt ⟨2026, 4, 1⟩) = .nein ∧
      vollstreckbar ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ ⟨2014, 3, 3⟩ .keiner = .offen ∧
      vollstreckbar ⟨2026, 3, 9⟩ ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ (.erstreckt ⟨2026, 4, 1⟩) = .offen := by decide +kernel

/-! ## Einspruch (§ 56 Abs 7) -/

/-- § 56 Abs 7 Satz 1: Ist ein schriftlicher Einspruch an `eingebracht` rechtzeitig? Zwei Wochen ab Zustellung; am Wochenende oder
Feiertag `offen` (Verschiebung nicht geregelt). Ein Einspruch vor der Zustellung: `offen` (dazu sagt Satz 1 nichts). Vor dem
1. Jänner 2014 `offen`.
@key 10000568/p56/abs7 -/
def einspruchRechtzeitig (zustellung eingebracht : Datum) : Wertung :=
  if Datum.lt zustellung ⟨2014, 1, 1⟩ || Datum.lt eingebracht zustellung then .offen
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusTage zustellung 14) eingebracht

/-- § 56 Abs 7 Satz 2 und 3: Ist die Zahlungsverpflichtung endgültig festgelegt? Erst nach Ablauf der Frist und nur, wenn in ihr kein
Einspruch erhoben wurde; ein Ansuchen um Aufschub oder Teilzahlung gilt nicht als Einspruch. `rechtzeitigerEinspruch` sagt, ob ein
Einspruch (kein bloßes Ansuchen) rechtzeitig erhoben wurde (etwa `einspruchRechtzeitig`; ohne jeden Einspruch `nein`).
@key 10000568/p56/abs7 -/
def endgueltig (fristAbgelaufen : Bool) (rechtzeitigerEinspruch : Wertung) : Wertung :=
  if !fristAbgelaufen then .nein else rechtzeitigerEinspruch.nicht

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem vor_fristablauf_nie_endgueltig (w : Wertung) : endgueltig false w = .nein := rfl

theorem ooekag_einspruch_faelle :
    einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
      einspruchRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = .offen ∧
      endgueltig true (einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩) = .ja ∧
      endgueltig true (einspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩) = .nein ∧
      endgueltig true .nein = .ja ∧ endgueltig true .offen = .offen ∧
      einspruchRechtzeitig ⟨2013, 3, 4⟩ ⟨2013, 3, 5⟩ = .offen ∧
      einspruchRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 2⟩ = .offen := by decide +kernel

end AustrianLawLean.OoeKAG.Gebuehren
