import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.FristendeWerktag
import AustrianLawLean.TirHPG.Hilfeleistung

/-!
# Tiroler Heim- und Pflegeleistungsgesetz (THPG): Rückerstattung, Kostentragung, Kostenersatz, Anzeigepflicht (§§ 31 bis 36, 40)

Fassung: RIS, Landesrecht Tirol, Fassung vom 25. Dezember 2026 (CC BY 4.0). Gesetzesnummer `20000318`. Dokumentnummern:
§ 31 `LTI40051098`, § 32 `LTI40051099`, § 33 `LTI40047048`, § 34 `LTI40047049`, § 35 `LTI40051100`, § 36 `LTI40047051`,
§ 40 `LTI40047055`. Frühere Fassung des § 35: `LTI40047050` (1. 1. 2022 bis 31. 8. 2024).

Zitate (wörtlich nach dem RIS-Text):
* **§ 31 Abs 1 THPG:** „durch a) unwahre Angaben über die Anspruchsvoraussetzungen, insbesondere hinsichtlich der Einkommens- und Vermögensverhältnisse, b) Verschweigen entscheidungswesentlicher Tatsachen oder c) Verletzung der Anzeigepflicht nach § 40 herbeigeführt“
* **§ 32 Abs 2 THPG:** „Die Gemeinden haben dem Land Tirol jährlich einen Beitrag in der Höhe von 35 v.H. des nach Abs. 1 zu tragenden Aufwandes zu ersetzen.“
* **§ 32 Abs 4 THPG:** „dass davon die Gemeinde, in der der Hilfesuchende vor der Unterbringung in der betreffenden Einrichtung seinen Hauptwohnsitz hatte, 35 v. H. und das Land Tirol 65 v. H. zu leisten hat“
* **§ 33 Abs 1 THPG:** „Der Hilfebezieher ist zum Ersatz der für ihn aufgewendeten Kosten verpflichtet, wenn nachträglich bekannt wird, dass er während der Zeit der Gewährung von Hilfeleistungen ein Einkommen hatte.“
* **§ 34 Abs 3 THPG:** „Nicht zum Kostenersatz verpflichtet sind die Kinder, Enkelkinder und Großeltern des (früheren) Hilfebeziehers.“
* **§ 35 Abs 1 Satz 2 THPG:** „Dies gilt jedoch nicht, wenn gegenüber Kindern, Enkelkindern oder Großeltern ein gesetzlicher Unterhaltsanspruch besteht.“
* **§ 36 Abs 1 THPG:** „Nicht grundbücherlich sichergestellte Ersatzansprüche nach den §§ 33 und 34 verjähren drei Jahre nach dem Ablauf des Kalenderjahres, in dem die betreffenden Leistungen erbracht wurden.“
* **§ 40 THPG:** „Der Hilfebezieher hat jede Änderung der für die Gewährung und die Bestimmung des Ausmaßes von Hilfeleistungen maßgeblichen Voraussetzungen binnen zwei Wochen dem für die Gewährung der betreffenden Leistung zuständigen Organ (§ 37) anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) § 31 Abs 1: Jeder der drei Wege genügt, wenn er die Gewährung herbeigeführt hat (Eingaben; die Ursächlichkeit steckt darin).
(2) § 32: Die Anteile werden in Hundertstelcent gerechnet (35 und 65 vom Cent); die Rundung regelt das Gesetz nicht.
(3) § 36 Abs 1: ‚Drei Jahre nach Ablauf des Kalenderjahres‘ reicht bis zum 31. Dezember des dritten folgenden Jahres. Ob ein
    freier letzter Tag rückt, ordnet das THPG nicht an (offene Lesart). Eine Hemmung oder Unterbrechung nach Abs 2 ist Eingabe:
    behauptet, so ist ein sonst abgelaufener Anspruch offen.
(4) § 40: Die zwei Wochen beginnen mit der Änderung (Lesart: ‚jede Änderung … binnen zwei Wochen‘). Ob ein Ende an einem freien
    Tag nach § 33 Abs 2 AVG rückt, ordnet das THPG nicht an; dazwischen ist die Antwort offen.
(5) § 35 Abs 1: Der Vorbehalt ‚sofern sich aus § 46 nichts anderes ergibt‘ (Sozialversicherungsrecht) ist als nicht einschlägig
    angenommen.

## Geltungsbeginn

§§ 31 bis 36 und 40 stehen seit dem 1. Jänner 2022 im Gesetz (2. Hauptstück). § 35 Abs 1 Satz 2 (kein Übergang gegen Kinder,
Enkelkinder, Großeltern) gilt erst seit dem 1. September 2024 (LGBl Nr 53/2024); die Fassung davor hatte diese Ausnahme nicht.
Die Funktionen mit Datum antworten für Tage vor dem 1. Jänner 2022 nicht; `nachsichtErlaubt`, `gemeindebeitrag` und
`ersatzAnteile` rechnen nur und kennen kein Datum. § 33 Abs 1, § 34 und § 36 stehen seit 2022 unverändert.

## Rechtsprechung

Im RIS abgefragt (Lvwg und Vwgh, Rechtssätze und Entscheidungstexte: ‚THPG‘, ‚Tiroler Heim- und Pflegeleistungsgesetz‘,
Stand 25. Dezember 2026): keine Treffer zu den §§ 31 bis 36 und 40.

## Befunde

* **Mobile Pflege, Kurzzeit- und Tagespflege ohne Kostenersatz (§ 26 Abs 2):** §§ 33 bis 36 gelten nicht; § 31 (Rückerstattung)
  galt dort bis 31. August 2024 nicht.
* **Kinder, Enkel und Großeltern zahlen nicht (`kinder_zahlen_nicht`);** vom Übergang ihrer Unterhaltsansprüche sind sie seit
  dem 1. September 2024 ebenfalls ausgenommen (`uebergang_nach_stichtag`).
* **Verjährung am Jahresende (`verjaehrung_jahresende`):** Ein Anspruch aus Leistungen 2026 ist am 31. Dezember 2029 noch nicht
  verjährt.
* **35 und 65 vom Hundert ergeben das Ganze (`thpg_anteile_summe`).**

## Nicht modelliert

§ 32 Abs 1 und 3 (Aufwand des Landes, Errichtungskosten der Gemeinden), § 31 Abs 2 letzte Sätze im Einzelnen (Raten), § 33 Abs 2
Satz 2 (Raten, Anrechnung), die Unterhaltsbemessung nach §§ 94 und 231 ABGB und § 12 EPG (§ 34 Abs 2: Eingabe), grundbücherlich
sichergestellte Ansprüche (§ 36 Abs 1 gilt nicht), § 37 bis § 39, § 41 und § 42.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31 bis 36 und 40 THPG (Landesrecht Tirol) | `rueckerstattung_jeder_weg`, `kinder_zahlen_nicht`, `uebergang_nach_stichtag`, `verjaehrung_jahresende`, `anzeige_zwei_wochen`

namespace AustrianLawLean.TirHPG.Kostenersatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen neinWirdOffen)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.TirHPG.Hilfeleistung (Form)

/-! ## Geltungsbeginn -/

/-- Seit diesem Tag stehen die §§ 31 bis 40 in ihrer Hauptstückfassung im Gesetz. -/
def giltAb : Datum := ⟨2022, 1, 1⟩

/-! ## Rückerstattung (§ 31) -/

/-- § 31 Abs 1: Zu Unrecht Bezogenes ist zu erstatten, wenn die Gewährung durch unwahre Angaben, durch Verschweigen
    entscheidungswesentlicher Tatsachen oder durch Verletzung der Anzeigepflicht herbeigeführt wurde. -/
def erstattungsGrund (unwahr verschwiegen anzeigeVerletzt : Wertung) : Wertung :=
  oder unwahr (oder verschwiegen anzeigeVerletzt)

/-- **Jeder Weg genügt, ohne keinen:** Ohne unwahre Angaben, Verschweigen und Anzeigeverletzung keine Rückerstattung nach Abs 1. -/
theorem rueckerstattung_jeder_weg :
    erstattungsGrund .ja .nein .nein = .ja ∧ erstattungsGrund .nein .ja .nein = .ja ∧
      erstattungsGrund .nein .nein .ja = .ja ∧ erstattungsGrund .nein .nein .nein = .nein ∧
      erstattungsGrund .nein .offen .nein = .offen := by decide

/-- § 31 Abs 1 mit § 26 Abs 2 am `stichtag` (Tag der Leistung): Für die §§ 23 bis 25 galt § 31 bis 31. August 2024 nicht
    (‚Die §§ 27 bis 31 … gelten nicht‘), seither gilt er. `none` vor 2022. -/
def rueckerstattungspflichtig (stichtag : Datum) (form : Form) (unwahr verschwiegen anzeigeVerletzt : Wertung) : Option Wertung :=
  if Datum.lt stichtag giltAb then none
  else if decide (form = .ambulant) && Datum.lt stichtag TirHPG.Hilfeleistung.fassung2024 then some .nein
  else some (erstattungsGrund unwahr verschwiegen anzeigeVerletzt)

example : rueckerstattungspflichtig ⟨2021, 12, 31⟩ .stationaerePflege .ja .nein .nein = none ∧
    rueckerstattungspflichtig ⟨2024, 8, 31⟩ .ambulant .ja .nein .nein = some .nein ∧
    rueckerstattungspflichtig ⟨2024, 9, 1⟩ .ambulant .ja .nein .nein = some .ja := by decide +kernel

/-- § 31 Abs 2 Satz 3: Die gänzliche Nachsicht ist nur in besonders begründeten Fällen erlaubt, wenn durch die Rückerstattung der
    Erfolg der Hilfeleistung gefährdet wäre. „kann“: Befugnis, keine Pflicht. -/
def nachsichtErlaubt (besondersBegruendet erfolgGefaehrdet : Wertung) : Wertung :=
  und besondersBegruendet erfolgGefaehrdet

example : nachsichtErlaubt .ja .nein = .nein ∧ nachsichtErlaubt .nein .ja = .nein ∧ nachsichtErlaubt .ja .ja = .ja ∧
    nachsichtErlaubt .offen .ja = .offen := by decide

/-! ## Kostentragung (§ 32) -/

/-- § 32 Abs 2: Beitrag der Gemeinden in Hundertstelcent (35 vH des Aufwands in Cent). -/
def gemeindebeitrag (aufwandCent : Nat) : Nat := 35 * aufwandCent

/-- § 32 Abs 4 Satz 2: Ersatz an die Standortgemeinde in Hundertstelcent, geteilt in den Anteil der früheren Wohnsitzgemeinde
    (35 vH) und des Landes (65 vH). -/
def ersatzAnteile (kostenCent : Nat) : Nat × Nat := (35 * kostenCent, 65 * kostenCent)

/-- **Alles wird ersetzt:** Die beiden Anteile ergeben zusammen die vollen Kosten. -/
theorem thpg_anteile_summe (k : Nat) : (ersatzAnteile k).1 + (ersatzAnteile k).2 = 100 * k := by
  simp only [ersatzAnteile]; omega

example : gemeindebeitrag 1000000 = 35000000 ∧ ersatzAnteile 1000 = (35000, 65000) := by decide

/-! ## Kostenersatz (§§ 33 und 34) -/

/-- § 33 Abs 1 und 2: Der Hilfebezieher hat die Kosten zu ersetzen, wenn nachträglich bekannt wird, dass er während der Gewährung ein
    Einkommen hatte; die Ersatzpflicht darf den Erfolg der Hilfeleistung nicht gefährden (`erfolgGefaehrdet`, dann offen: Abs 2
    nennt die Grenze, nicht die Rechtsfolge). -/
def ersatzGrund (form : Form) (einkommenNachtraeglichBekannt : Bool) (erfolgGefaehrdet : Wertung) : Wertung :=
  if decide (form ≠ .ambulant) && einkommenNachtraeglichBekannt then
    match erfolgGefaehrdet with
    | .nein => .ja
    | _ => .offen
  else .nein

/-- **Nur bei nachträglich bekanntem Einkommen:** Sonst nie nach Abs 1; gefährdet der Ersatz den Erfolg, ist die Höhe offen. -/
theorem ersatz_nur_bei_einkommen (f : Form) (g : Wertung) : ersatzGrund f false g = .nein := by
  simp [ersatzGrund]

example : ersatzGrund .stationaerePflege true .nein = .ja ∧ ersatzGrund .stationaerePflege true .ja = .offen ∧
    ersatzGrund .stationaereBetreuung true .offen = .offen ∧ ersatzGrund .ambulant true .nein = .nein := by
  decide

/-- § 33 am `stichtag` (Tag der Leistung): `none` vor 2022. -/
def ersatzpflichtBezieher (stichtag : Datum) (form : Form) (einkommenNachtraeglichBekannt : Bool) (erfolgGefaehrdet : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag giltAb then none else some (ersatzGrund form einkommenNachtraeglichBekannt erfolgGefaehrdet)

example : ersatzpflichtBezieher ⟨2021, 12, 31⟩ .stationaerePflege true .nein = none ∧
    ersatzpflichtBezieher ⟨2026, 1, 1⟩ .stationaerePflege true .nein = some .ja := by decide +kernel

/-- Wer für den Bezieher ein Dritter ist (§ 34). -/
inductive Dritter where
  | kind
  | enkelkind
  | grosselternteil
  /-- Gesetzlich Unterhaltspflichtige nach §§ 94 und 231 ABGB oder § 12 EPG, die nicht zu den Ausgenommenen gehören. -/
  | unterhaltspflichtiger
  /-- Jemand, gegen den der Bezieher einen anderen Anspruch nach § 28 hatte. -/
  | sonstiger
deriving DecidableEq

/-- § 34 Abs 3: Kinder, Enkelkinder und Großeltern. -/
def Dritter.ausgenommen : Dritter → Bool
  | .kind | .enkelkind | .grosselternteil => true
  | _ => false

/-- § 34 Abs 1 und 3: Ein Dritter hat Kosten zu ersetzen, wenn der Bezieher im Bezugszeitraum Ansprüche auf bedarfsdeckende oder
    bedarfsmindernde Leistungen gegen ihn hatte (`anspruch`) und er nicht ausgenommen ist. `none` vor 2022. -/
def ersatzpflichtDritter (form : Form) (wer : Dritter) (anspruch : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt tag giltAb then none
  else some (if decide (form = .ambulant) || wer.ausgenommen then .nein else anspruch)

/-- **Kinder, Enkel und Großeltern zahlen nie,** auch wenn der Bezieher einen Anspruch gegen sie hatte; andere Unterhaltspflichtige
    schon. -/
theorem kinder_zahlen_nicht :
    ersatzpflichtDritter .stationaerePflege .kind .ja ⟨2026, 5, 1⟩ = some .nein ∧ ersatzpflichtDritter .stationaerePflege .enkelkind .ja ⟨2026, 5, 1⟩ = some .nein ∧
      ersatzpflichtDritter .stationaerePflege .grosselternteil .ja ⟨2026, 5, 1⟩ = some .nein ∧
      ersatzpflichtDritter .stationaerePflege .unterhaltspflichtiger .ja ⟨2026, 5, 1⟩ = some .ja ∧
      ersatzpflichtDritter .stationaerePflege .sonstiger .offen ⟨2026, 5, 1⟩ = some .offen ∧
      ersatzpflichtDritter .stationaerePflege .kind .ja ⟨2021, 12, 31⟩ = none ∧
      ersatzpflichtDritter .ambulant .unterhaltspflichtiger .ja ⟨2026, 5, 1⟩ = some .nein := by decide +kernel

/-! ## Übergang von Ansprüchen (§ 35) -/

/-- Die Fassung des § 35 mit der Ausnahme für Kinder, Enkel und Großeltern gilt ab diesem Tag (`LTI40051100`). -/
def ausnahmeUebergangAb : Datum := ⟨2024, 9, 1⟩

/-- § 35 Abs 1 und 2: Geht der Anspruch durch die schriftliche Anzeige (`angezeigt`) auf den Träger der Hilfeleistungen über?
    `anzeigeTag`: Tag des Einlangens beim Dritten; er entscheidet, welche Fassung gilt (Lesart). `unterhalt`: Der Anspruch ist
    ein gesetzlicher Unterhaltsanspruch. Seit 1. September 2024 kein Übergang eines gesetzlichen Unterhaltsanspruchs gegen
    Kinder, Enkelkinder oder Großeltern; davor hatte der Text diese Ausnahme nicht. Vor 2022 `none`. -/
def geht_ueber (form : Form) (angezeigt : Bool) (wer : Dritter) (unterhalt : Bool) (anzeigeTag : Datum) : Option Bool :=
  if Datum.lt anzeigeTag giltAb then none
  else some (decide (form ≠ .ambulant) && angezeigt && !(Datum.le ausnahmeUebergangAb anzeigeTag && unterhalt && wer.ausgenommen))

/-- **Am Tag der Änderung:** Der Unterhaltsanspruch gegen ein Kind geht am 31. August 2024 noch über, am 1. September 2024 nicht mehr;
    ein anderer Anspruch gegen dasselbe Kind geht weiterhin über. -/
theorem uebergang_nach_stichtag :
    geht_ueber .stationaerePflege true .kind true ⟨2024, 8, 31⟩ = some true ∧ geht_ueber .stationaerePflege true .kind true ⟨2024, 9, 1⟩ = some false ∧
      geht_ueber .stationaerePflege true .kind false ⟨2024, 9, 1⟩ = some true ∧ geht_ueber .stationaerePflege true .unterhaltspflichtiger true ⟨2024, 9, 1⟩ = some true ∧
      geht_ueber .stationaerePflege false .sonstiger false ⟨2024, 9, 1⟩ = some false ∧
      geht_ueber .ambulant true .sonstiger false ⟨2024, 9, 1⟩ = some false := by decide +kernel

/-! ## Verjährung (§ 36) -/

/-- § 36 Abs 1: Letzter Tag der Verjährungsfrist für Leistungen des Jahres `leistungsjahr` (Annahme 3). -/
def verjaehrungsEnde (leistungsjahr : Nat) : Datum := ⟨leistungsjahr + 3, 12, 31⟩

/-- § 36: Ist der nicht sichergestellte Anspruch am `tag` noch nicht verjährt? `hemmung`: eine Hemmung oder Unterbrechung nach
    bürgerlichem Recht wird behauptet (Abs 2); dann wird ein sonst abgelaufener Anspruch offen. -/
def verjaehrungOffenBis (leistungsjahr : Nat) (tag : Datum) (hemmung : Bool) : Wertung :=
  neinWirdOffen (inFristVerschiebungOffen (argKalender .offen) (verjaehrungsEnde leistungsjahr) tag) hemmung

/-- § 36 mit dem Geltungsbeginn: Leistungen vor 2022 kennt das Modell nicht (`none`). -/
def nichtVerjaehrt (leistungsjahr : Nat) (tag : Datum) (hemmung : Bool) : Option Wertung :=
  if leistungsjahr < giltAb.jahr then none else some (verjaehrungOffenBis leistungsjahr tag hemmung)

/-- **Jahresende:** Leistungen aus 2026 sind am Montag, 31. Dezember 2029, noch nicht verjährt, am 5. Jänner 2030 ohne Hemmung
    schon; mit behaupteter Hemmung ist es offen. -/
theorem verjaehrung_jahresende :
    nichtVerjaehrt 2026 ⟨2029, 12, 31⟩ false = some .ja ∧ nichtVerjaehrt 2026 ⟨2030, 1, 5⟩ false = some .nein ∧
      nichtVerjaehrt 2026 ⟨2030, 1, 5⟩ true = some .offen ∧ nichtVerjaehrt 2021 ⟨2024, 1, 1⟩ false = none := by decide +kernel

/-! ## Anzeigepflicht (§ 40) -/

/-- § 40: Rechnerisches Ende der zwei Wochen ab der Änderung. -/
def anzeigeEnde (aenderung : Datum) : Datum := aenderung.plusTage 14

/-- § 40 (Annahme 4): Bis zum rechnerischen Ende `ja`, nach dem Werktag, auf den § 33 Abs 2 AVG verschieben würde, `nein`,
    dazwischen `offen`, weil das THPG keine Verschiebung anordnet. `none` vor 2022. -/
def anzeigeRechtzeitig (aenderung anzeige : Datum) : Option Wertung :=
  if Datum.lt aenderung giltAb then none
  else some (if Datum.le anzeige (anzeigeEnde aenderung) then .ja
    else if decide (anzeige.toTag ≤ AustrianLawLean.Grundlagen.Fristende.werktagAvg (anzeigeEnde aenderung).toTag) then .offen
    else .nein)

/-- **Zwei Wochen, mit Wochenende:** Änderung am Samstag, 7. März 2026: Das rechnerische Ende ist Samstag, 21. März; der Montag, 23.
    März, ist offen, der 24. März zu spät. -/
theorem anzeige_zwei_wochen :
    anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some .nein ∧
      anzeigeRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 21⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ = some .offen ∧
      anzeigeRechtzeitig ⟨2026, 3, 7⟩ ⟨2026, 3, 24⟩ = some .nein ∧ anzeigeRechtzeitig ⟨2021, 12, 31⟩ ⟨2022, 1, 3⟩ = none := by
  decide +kernel

end AustrianLawLean.TirHPG.Kostenersatz
