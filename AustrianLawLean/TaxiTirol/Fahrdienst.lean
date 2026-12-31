import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.TaxiTirol.Betrieb

/-!
# Tiroler Personenbeförderungs-Betriebsordnung 2020: Auskunft, Zahlung, Sitzplätze, Großveranstaltungen, Schülertransporte, Strafen

**Landesrecht (Tirol).** Tiroler Personenbeförderungs-Betriebsordnung 2020 (TPBBO 2020), LGBl. Nr. 138/2020, zuletzt geändert durch
VBl. Tirol Nr. 114/2024, Gesetzesnummer 20000858. Fassung: RIS, Landesrecht Tirol, gelesen am 27. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 2 `LTI40045420`, § 3 `LTI40050136`, § 4 `LTI40050130`, § 5 `LTI40051545`, § 7 `LTI40050131`, § 11
`LTI40045428`, § 12 `LTI40050132`, § 15 `LTI40045432`, § 16 `LTI40050134`, § 17 `LTI40045434`, § 19 `LTI40045436`, § 20
`LTI40045437`, § 21 `LTI40050137`.

Keine Rechtsauskunft. Siehe README.

Zitate (wörtlich):
* **§ 2 Abs 4 Satz 2:** „Bei Fahrten außerhalb des Tarifgebietes hat der Lenker unaufgefordert Auskunft über den Fahrpreis zu geben, es sei denn dieser wurde vorab im Zuge der Bestellung bereits kommuniziert.“
* **§ 2 Abs 7:** „Der Lenker darf nicht umherfahren, um Fahrgäste zu gewinnen, und Fahrgäste bei Straßenbahn- oder Omnibus-Haltestellen anwerben.“
* **§ 3 Abs 6:** „Alle im Personenbeförderungsgewerbe mit Pkw – Taxi eingesetzten Fahrzeuge, müssen über funktionierende Einrichtungen zur bargeldlosen Bezahlung“
* **§ 12 Abs 1:** „dürfen andere Personen, Tiere oder Sachen nur mit Zustimmung des Auftraggebers mitbefördert werden.“
* **§ 12 Abs 3:** „sind zu befördern, wenn die zu befördernde Person auf die Begleitung eines solchen Hundes angewiesen ist. Für diese Hunde besteht keine Maulkorb- und Leinenpflicht.“
* **§ 15 Abs 2:** „Weiters dürfen bei Großveranstaltungen, zu denen mehr als 3.000 Besucher oder Teilnehmer gleichzeitig erwartet werden, auch Taxifahrzeuge aus Konzessionsstandorten von unmittelbar angrenzenden Gemeinden oder aus demselben Verwaltungsbezirk auffahren.“
* **§ 20 Abs 1:** „ist an Personenkraftwagen mit mehr als fünf Sitzplätzen einschließlich des Fahrers vorne und hinten je eine Tafel“
* **§ 21 Abs 2:** „mit einer Geldstrafe bis zu 7.267,- Euro zu ahnden ist, wer als Unternehmer“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 22: in Kraft seit 1. Jänner 2021. Laut RIS gelten die hier gelesenen Fassungen der §§ 3 und 21 seit 1. Jänner 2026, die der §§ 4 und
12 seit 1. Jänner 2024, die der §§ 2, 8 und 18 bis 20 seit 1. Jänner 2021. Die Funktionen zu § 3 Abs 6, § 15 Abs 2 und § 21 Abs 2 geben
bei einem Stichtag vor 2025 `none`. Für 2025 war bei §§ 3 und 21 die Fassung 2024/2025 in Kraft: § 3 Abs 6 lautete gleich, § 21 Abs 2
nannte daneben als dritten Fall die nicht mitgeführte Ausnahmegenehmigung nach § 3 Abs 8 oder 9 (befristet bis 31. Dezember 2025; hier
`andere`, also `none`). Vor 2024 nannte § 12 Abs 3 nur Assistenzhunde, keine Therapiebegleithunde. Die übrigen Funktionen haben keinen
Stichtag und geben nur den gelesenen Text wieder.

## Rechtsprechung

Am 28. Dezember 2026 im RIS nach Stichworten gesucht (VwGH: Taxi mit Assistenzhund, Rauchverbot, Euro 6 Betriebsordnung, Begutachtung;
LVwG: dieselben, Klimaanlage und Schülertransport; VfGH: Taxi Betriebsordnung). Die zwei gelesenen Entscheidungen (VfGH E 2597/2025, VwGH Ra 2026/03/0051) betreffen die Wiener bzw. bundesweite Betriebsordnung. Die Trefferlisten
nennen zu Tirol unter anderem LVwG-2022/27/1053-1 (bargeldlose Bezahlung), LVwG-2017/41/0471-2 und LVwG-2014/17/2389-5 (Umherfahren),
nicht gelesen. Die übrigen Treffer sind ebenfalls nicht gelesen.
Die Abfragen zum Kern der Verordnung stehen in `AustrianLawLean.TaxiTirol.Betrieb`.

## Befunde

* **Bei Großveranstaltungen über 3 000 Personen dürfen auch Taxis aus Nachbargemeinden und demselben Bezirk auffahren
  (`grossveranstaltung_3000`):** § 15 Abs 2 erweitert die Beschränkung auf die Standortgemeinde in Abs 1 (siehe
  `AustrianLawLean.TaxiTirol.Betrieb.bereithaltenZulaessig`, das nur Abs 1 abbildet). Bei genau 3 000 erwarteten Personen nicht.
  Die Schwelle ist eine andere als die der 1 500 des § 14 Abs 3 (Auffahren außerhalb der Standplätze).
* **Die Strafdrohung bis 7 267 Euro nach § 21 Abs 2 trifft nur zwei Fälle (`strafrahmen_tirol`):** Zuwiderhandeln gegen § 4
  (Ersatz- und Mietfahrzeuge) und die nicht mitgeführte Ausnahmegenehmigung nach § 3 Abs 5. Andere Übertretungen werden nach dem
  Gelegenheitsverkehrs-Gesetz 1996 bestraft (Abs 1), dessen Rahmen hier nicht gelesen ist.

## Nicht modelliert

§ 2 Abs 1 bis 3, 4 Satz 1, 5 und 6 (Verhalten, Auskunft auf Verlangen, Weg, Fundsachen), § 3 Abs 1, 2 und 7, § 4 Abs 2 bis 4
(Kennzeichentafeln, Anzeige, Mietvertrag; die Zahlenregel des Abs 3 steht in `innerhalbKonzessionszahl`), § 16 Abs 1, 4 und 5,
§ 18 (sinngemäße Geltung für Gästewagen), § 19 Abs 2, § 6, § 13, § 20 Abs 1 Sätze 2 und 3 (Abdecken bei anderen Fahrten) und Abs 2 (Alarmblinkanlage).
§ 18: Für Gästewagen gilt § 3 Abs 1 bis 5 sinngemäß, also auch Euro 6 samt Bestand (`Betrieb.euro6Verwendbar`), hier nicht
eigens geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 4, 11, 12, 15 bis 17, 19 bis 21 TPBBO 2020: Auskunft, Zahlung, Mitbeförderung, Großveranstaltung, Schülertransport, Strafen | `grossveranstaltung_3000`, `strafrahmen_tirol`, `assistenzhund_tirol`

namespace AustrianLawLean.TaxiTirol.Fahrdienst

open AustrianLawLean.Grundlagen (Datum)

/-! ## Fassung (Stichtag) -/

/-- Grenze für die Funktionen mit Stichtag: Vor dem 1. Jänner 2025 geben sie `none`; frühere Fassungen sind nicht modelliert
(siehe ‚Geltungsbeginn‘). -/
def vorGelesenerFassung (stichtag : Datum) : Bool :=
  Datum.lt stichtag ⟨2025, 1, 1⟩

/-! ## Auskunft und Heranwinken (§ 2 Abs 4 und 7) -/

/-- § 2 Abs 4 Satz 2: Außerhalb des Tarifgebiets ist der Fahrpreis unaufgefordert mitzuteilen, außer er wurde schon bei der Bestellung
genannt. Innerhalb des Tarifgebiets ergibt der Satz keine Pflicht (`none`); Satz 1 (Auskunft auf Verlangen) bleibt. -/
def preisUnaufgefordert (imTarifgebiet beiBestellungGenannt : Bool) : Option Bool :=
  if imTarifgebiet then none else some (!beiBestellungGenannt)

theorem preis_unaufgefordert :
    preisUnaufgefordert false false = some true ∧ preisUnaufgefordert false true = some false ∧
      preisUnaufgefordert true false = none := by
  decide

/-- § 2 Abs 7: Umherfahren zum Gewinnen von Fahrgästen und Anwerben an Straßenbahn- oder Omnibus-Haltestellen sind verboten; wer
während der Fahrt anhält, darf aufgenommen werden (`some true`). Zum Anwerben an anderen Orten (Bahnhof ohne Haltestelle, Lokal)
schweigt § 2 Abs 7 (`none`). Hält jemand ein Taxi an, das verbotenerweise umherfährt, ist offen, ob Satz 2 (‚jedoch‘) die Aufnahme
erlaubt (`none`); das Umherfahren selbst bleibt verboten. -/
def gewinnenZulaessig (umherfahrenZumGewinnen haltestelleAnwerben angehalten : Bool) : Option Bool :=
  if haltestelleAnwerben then some false
  else if umherfahrenZumGewinnen then (if angehalten then none else some false)
  else if angehalten then some true
  else none

theorem anwerben_tirol :
    gewinnenZulaessig false false true = some true ∧ gewinnenZulaessig true false true = none ∧ gewinnenZulaessig true false false = some false ∧
      gewinnenZulaessig false true false = some false ∧ gewinnenZulaessig false false false = none := by
  decide

/-! ## Bargeldlose Zahlung (§ 3 Abs 6) -/

/-- § 3 Abs 6 lit a und b: ausgenommen sind Fahrzeuge, die ausschließlich für Fahrten auf ärztliche Transportanweisung und/oder
Schülerbeförderung dienen (a) oder ausschließlich für im Voraus bezahlte Fahrten (b). Eine Mischung aus a und b fällt unter keine
lit (Lesart: die lit sind je für sich ausschließlich). -/
def bargeldlosPflicht (stichtag : Datum) (nurTransportanweisungOderSchueler nurVorkasse : Bool) : Option Bool :=
  if vorGelesenerFassung stichtag then none else some (!(nurTransportanweisungOderSchueler || nurVorkasse))

theorem bargeldlos_tirol :
    bargeldlosPflicht ⟨2026, 1, 1⟩ false false = some true ∧ bargeldlosPflicht ⟨2026, 1, 1⟩ true false = some false ∧
      bargeldlosPflicht ⟨2025, 1, 1⟩ false true = some false ∧ bargeldlosPflicht ⟨2024, 12, 31⟩ false false = none := by
  decide

/-! ## Mietfahrzeuge (§ 4 Abs 3) -/

/-- § 4 Abs 3 Satz 2: Mietfahrzeuge nur, wenn ihre Nutzung innerhalb der konzessionierten Zahl der Kraftfahrzeuge liegt. `true` betrifft nur diese Zahlengrenze. `eingesetzt`
ist die Zahl der gleichzeitig eingesetzten Fahrzeuge einschließlich der Mietfahrzeuge (Lesart: „innerhalb“ schließt die Zahl ein). -/
def innerhalbKonzessionszahl (eingesetzt konzessioniert : Nat) : Bool :=
  eingesetzt ≤ konzessioniert

theorem mietfahrzeug_grenze :
    innerhalbKonzessionszahl 3 3 = true ∧ innerhalbKonzessionszahl 4 3 = false := by
  decide

/-! ## Mitbeförderung und Assistenzhunde (§§ 11 und 12) -/

/-- § 12 Abs 1: Außer bei Einzelvergabe von Sitzplätzen dürfen andere Personen, Tiere oder Sachen nur mit Zustimmung des
Auftraggebers mit (`some false` ohne sie); mit Zustimmung und bei Einzelvergabe sagt der Absatz nichts Weiteres (`none`). -/
def mitfahrtZulaessig (einzelvergabe zustimmung : Bool) : Option Bool :=
  if einzelvergabe || zustimmung then none else some false

/-- § 12 Abs 3: Ein Assistenz- oder Therapiebegleithund nach § 39a BBG ist zu befördern, wenn die Person auf seine Begleitung
angewiesen ist; dann gelten keine Maulkorb- und Leinenpflicht. Sonst sagt Abs 3 nichts (`none`). -/
def assistenzhundBefoerderungsPflicht (hundNach39a angewiesen : Bool) : Option Bool :=
  if hundNach39a && angewiesen then some true else none

theorem assistenzhund_tirol :
    assistenzhundBefoerderungsPflicht true true = some true ∧ assistenzhundBefoerderungsPflicht true false = none ∧
      assistenzhundBefoerderungsPflicht false true = none ∧ mitfahrtZulaessig false false = some false ∧
      mitfahrtZulaessig true false = none ∧ mitfahrtZulaessig false true = none := by
  decide

/-- § 11 Satz 2: Bei Einzelvergabe von Sitzplätzen sind alle verlangten Ziele anzufahren, außer die Zufahrt ist technisch oder rechtlich unmöglich oder den anderen
Fahrgästen nicht zumutbar. -/
def zielAnzufahren (einzelvergabe technischUnmoeglich rechtlichUnmoeglich andereUnzumutbar : Bool) : Option Bool :=
  if !einzelvergabe then none else some (!(technischUnmoeglich || rechtlichUnmoeglich || andereUnzumutbar))

theorem ziel_anzufahren :
    zielAnzufahren true false false false = some true ∧ zielAnzufahren true false false true = some false ∧
      zielAnzufahren false false false false = none := by
  decide

/-! ## Großveranstaltungen (§ 15 Abs 2) -/

/-- Woher ein Taxi kommt. -/
inductive Herkunft where
  | standortgemeinde
  | angrenzendeGemeinde
  | selberBezirk
  | weiterWeg

/-- § 15 Abs 2: Bei Veranstaltungen mit mehr als 3 000 gleichzeitig erwarteten Besuchern oder Teilnehmern dürfen auch Taxis aus
angrenzenden Gemeinden oder demselben Verwaltungsbezirk auffahren. `some true`: nach Abs 2; `some false`: bei nicht mehr
als 3 000 oder von weiter weg; `none`: Taxis der Standortgemeinde, für sie gilt Abs 1 (siehe
`Betrieb.bereithaltenZulaessig`). Ob das Taxi ohne Standplatz
auffahren darf, sagt § 14 Abs 3 (1 500). -/
def auffahrenHerkunft (stichtag : Datum) (h : Herkunft) (erwartet : Nat) : Option Bool :=
  if vorGelesenerFassung stichtag then none else match h with
  | .standortgemeinde => none
  | .angrenzendeGemeinde | .selberBezirk => some (decide (3000 < erwartet))
  | .weiterWeg => some false

theorem grossveranstaltung_3000 :
    auffahrenHerkunft ⟨2026, 1, 1⟩ .angrenzendeGemeinde 3001 = some true ∧
      auffahrenHerkunft ⟨2026, 1, 1⟩ .angrenzendeGemeinde 3000 = some false ∧
      auffahrenHerkunft ⟨2025, 1, 1⟩ .selberBezirk 3001 = some true ∧
      auffahrenHerkunft ⟨2026, 1, 1⟩ .weiterWeg 100000 = some false ∧
      auffahrenHerkunft ⟨2026, 1, 1⟩ .standortgemeinde 100 = none ∧
      auffahrenHerkunft ⟨2024, 12, 31⟩ .selberBezirk 5000 = none := by
  decide

/-- Über der Schwelle bleibt die Erlaubnis bestehen (monoton in der Zahl der Erwarteten). -/
theorem grossveranstaltung_monoton (stichtag : Datum) (h : Herkunft) (n m : Nat) (hnm : n ≤ m)
    (hn : auffahrenHerkunft stichtag h n = some true) : auffahrenHerkunft stichtag h m = some true := by
  unfold auffahrenHerkunft at hn ⊢
  cases hv : vorGelesenerFassung stichtag <;> simp [hv] at hn ⊢
  cases h <;> simp at hn ⊢ <;> omega

example : auffahrenHerkunft ⟨2026, 1, 1⟩ .selberBezirk 5000 = some true :=
  grossveranstaltung_monoton ⟨2026, 1, 1⟩ .selberBezirk 3001 5000 (by decide) (by decide)

/-! ## Verhalten auf Standplätzen (§ 16 Abs 2) -/

/-- § 16 Abs 2: Die Lenker der ersten beiden Taxis haben sich in unmittelbarer Nähe aufzuhalten, die übrigen in leicht erreichbarer
Nähe mit Blickkontakt. `platz` zählt ab 1. -/
def unmittelbareNaehePflicht (platz : Nat) : Bool :=
  platz ≤ 2

theorem erste_zwei : unmittelbareNaehePflicht 1 = true ∧ unmittelbareNaehePflicht 2 = true ∧
    unmittelbareNaehePflicht 3 = false := by
  decide

/-! ## Halten mit Umgehungszweck (§ 17 Abs 2) -/

/-- § 17 Abs 2: Eine ‚außer Dienst‘-Kennzeichnung, die offensichtlich die Umgehung des Abs 1 bezweckt, ist unzulässig (`some false`);
sonst sagt der Absatz nichts (`none`). -/
def ausserDienstKennzeichnung (offensichtlichUmgehung : Bool) : Option Bool :=
  if offensichtlichUmgehung then some false else none

example : ausserDienstKennzeichnung true = some false ∧ ausserDienstKennzeichnung false = none := by decide

/-! ## Gästewagen und Schülertransporte (§ 19 Abs 1, § 20) -/

/-- § 19 Abs 1: grüne quadratische Tafel hinten, 150 mm Seitenlänge, 10 mm schwarzer Rand, ‚G‘ 75 mm hoch. Abweichende Maße:
`some false`; Farbe und Anbringung sind nicht geprüft (`none`). -/
def gaestewagenTafelMasse (seiteMm randMm buchstabeMm : Nat) : Option Bool :=
  if seiteMm = 150 ∧ randMm = 10 ∧ buchstabeMm = 75 then none else some false

theorem gaestewagen_tafel_tirol :
    gaestewagenTafelMasse 150 10 75 = none ∧ gaestewagenTafelMasse 149 10 75 = some false := by
  decide

/-- § 20 Abs 1: Bei Schülertransporten brauchen Personenkraftwagen mit mehr als fünf Sitzplätzen einschließlich Fahrer vorne und
hinten je eine Tafel. Bei Fahrzeugen bis fünf Sitzplätze sagt § 20 nichts (`none`). -/
def schuelertafelnPflicht (sitzplaetze : Nat) : Option Bool :=
  if 5 < sitzplaetze then some true else none

theorem schueler_tirol : schuelertafelnPflicht 6 = some true ∧ schuelertafelnPflicht 5 = none := by
  decide

/-! ## Strafen (§ 21 Abs 2) -/

/-- Die Zuwiderhandlungen, die § 21 Abs 2 nennt. -/
inductive Uebertretung where
  | paragraph4
  | ausnahmegenehmigungNichtMitgefuehrt
  | andere

/-- § 21 Abs 2: Höchststrafe in Euro, wenn der Unternehmer die genannte Übertretung begeht; `none`: § 21 Abs 2 gibt für diesen Fall
keinen Rahmen (nach Abs 1 gilt das Gelegenheitsverkehrs-Gesetz 1996, hier nicht gelesen). Für 2025 sagt `none` bei `andere` nichts
über den damals zusätzlich genannten Fall (Ausnahmegenehmigung nach § 3 Abs 8 oder 9). Abs 2 gilt ‚abgesehen von‘ den Fällen des
§ 15 GelverkG. -/
def hoechststrafeEuro (stichtag : Datum) (unternehmer : Bool) (u : Uebertretung) : Option Nat :=
  if vorGelesenerFassung stichtag then none else match u with
    | .paragraph4 => if unternehmer then some 7267 else none
    | .ausnahmegenehmigungNichtMitgefuehrt => if unternehmer then some 7267 else none
    | .andere => none

theorem strafrahmen_tirol :
    hoechststrafeEuro ⟨2026, 1, 1⟩ true .paragraph4 = some 7267 ∧
      hoechststrafeEuro ⟨2026, 1, 1⟩ true .ausnahmegenehmigungNichtMitgefuehrt = some 7267 ∧
      hoechststrafeEuro ⟨2026, 1, 1⟩ true .andere = none ∧ hoechststrafeEuro ⟨2026, 1, 1⟩ false .paragraph4 = none ∧
      hoechststrafeEuro ⟨2024, 12, 31⟩ true .paragraph4 = none := by
  decide

end AustrianLawLean.TaxiTirol.Fahrdienst
