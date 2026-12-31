import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Nachsicht235
import AustrianLawLean.Grundlagen.Datum

/-!
# Gebarung, Verrechnung, Guthaben und Abrechnungsbescheid (§§ 213 bis 218 BAO)

Fassung: RIS 26.12.2026, BAO (Gesetzesnummer `10003940`) § 213 (`NOR40145075`), § 213a (`NOR40104674`), § 214 (`NOR40218706`), § 215 (`NOR40224290`), § 216 (`NOR40062330`),
§ 217a (`NOR40104677`), § 218 (`NOR40246310`). CC BY 4.0.

**§ 215a BAO** (neu, BGBl. I Nr. 129/2026, § 323 Abs 93 BAO, ab 1. Jänner 2027; die RIS-Gesamtfassung zeigte das am 30. Dezember 2026 noch nicht, gelesen ist die Kundmachung; Art 13 Z 15a): *§ 324 Abs. 3 und 4 ASVG, § 121 Abs. 3 und 4 B-KUVG, § 173 Abs. 3 und 4 BSVG und § 185 Abs. 3 und 4 GSVG, sind weder auf Gutschriften aufgrund einer Abgabenfestsetzung noch auf Guthaben gemäß § 215 anzuwenden.* Abs 2 und 3 (Abruf des Gutschrifts- oder Nachforderungsbetrags durch das Land als Träger der Sozialhilfe) sind erst anzuwenden, wenn die technischen und organisatorischen Voraussetzungen kundgemacht sind (§ 323 Abs 93 Z 3).

**§ 214 Abs 1 Satz 1:** „In den Fällen einer zusammengefaßten Verbuchung der Gebarung sind Zahlungen und sonstige Gutschriften, soweit im
folgenden nicht anderes bestimmt ist, auf die dem Fälligkeitstag nach ältesten verbuchten Abgabenschuldigkeiten zu verrechnen; an die
Stelle des Fälligkeitstages hat der davon abweichende zuletzt maßgebliche gesetzlich zustehende oder durch Bescheid zuerkannte
Zahlungstermin zu treten.“

**§ 216 Satz 2:** „Ein solcher Antrag ist nur innerhalb von fünf Jahren nach Ablauf des Jahres, in dem die betreffende Verbuchung erfolgt
ist oder erfolgen hätte müssen, zulässig.“

## Was das Modul rechnet

Getrennte Verbuchung (`verbuchung`, `zusammenfassungZulaessig`), Reihenfolge der Verrechnung samt Pfandrecht, Mahnung und Widmung
(`reihenfolge`, `mitMahnungZuerst`, `verrechnen`), irrtümliche Verrechnungsweisung (`weisungAufheben`), Gutschriften aus Bescheiden
(`gutschriftAusBescheid`), Verwendung eines Guthabens (`guthabenVerwenden`), Abrechnungsbescheid (`abrechnungsantragEnde`), Landes- und
Gemeindeabgaben (`saeumniszuschlag217a`) und Kosten eines fehlgeschlagenen Einzugs (`kostenErsetzen`).

## Rechtsprechung

VwGH, abgefragt am 26. Dezember 2026 (Rechtssätze mit Text) zu `BAO §214`, `§215` und `§216`:

* ECLI:AT:VWGH:2022:RA2021150016.L03: »Für die Aufrechnung war vor der Erlassung des AbgÄG 2020 ein Bescheid nicht erforderlich; aber auch
  seit dem Inkrafttreten des § 214 Abs. 9 BAO ist eine Aufrechnung weiterhin auch ohne die Erlassung eines Bescheides möglich.«
* ECLI:AT:VWGH:2020:RA2019170109.L02 (Stammrechtssatz): Ein Guthaben entsteht, wenn auf einem Abgabenkonto die Summe der Gutschriften die
  Summe der Lastschriften übersteigt.
* ECLI:AT:VWGH:2008:2006150155.X01 (Stammrechtssatz): »Nach ständiger hg Judikatur kommt den Aufrechnungsvorschriften des Insolvenzrechtes
  der Vorrang vor den Verrechnungsregeln der BAO zu«.

## Spannungen

**Wortlautfragen:**

* § 214 Abs 9 lässt die Aufrechnung „mit Bescheid verfügt werden“; nach dem Rechtssatz zu Ra 2021/15/0016 geht sie auch ohne Bescheid.
  Gerechnet ist nur, dass sie im Ermessen steht (`aufrechnung`), nicht in welcher Form sie erklärt wird.
* Nach § 218 sind Kosten „bei der Entrichtung gemäß § 211 Abs. 1 Z 2“ zu ersetzen. Gelesen ist dieser Zusatz als Bedingung für alle drei
  Ursachen (`kostenErsetzen`).

## Befunde

* **Gerechnet** (`bao_sozialhilfe_215a`) — Ab 1. Jänner 2027 geht eine Steuergutschrift nicht mehr kraft Gesetzes nach den
  Sozialversicherungsgesetzen auf den Träger der Sozialhilfe über. Das Land erfährt den Betrag erst nach der Kundmachung der
  technischen Voraussetzungen und nur bei stationär Untergebrachten, die es gemeldet hat.

* **Gerechnet** (`bao_pfandschuld_zuletzt`) — Eine Schuld mit nicht vertraglichem Pfandrecht wird erst nach allen anderen getilgt, auch
  wenn sie die älteste ist.
* **Gerechnet** (`bao_guthaben_nie_mehr_als_guthaben`) — Die Verwendung eines Guthabens verteilt nie mehr als das Guthaben.

## Nicht modelliert

* Insolvenzrechtliche Aufrechnungsregeln (§§ 19, 20 IO), die nach der Rechtsprechung vorgehen: siehe `IO`.

@nicht-modelliert 10003940/p213/abs5: Zusammengefasste Verbuchung bei Personenvereinigungen nach der Beendigung (Verweis auf § 19 Abs 2).
@nicht-modelliert 10003940/p214/abs1/satz4: Reihenfolge und Zeitpunkt der Verbuchung sind eine Organisationsanordnung.
@nicht-modelliert 10003940/p215/abs2/satz3: Datenschutzrechtliche Ermächtigung zur Verarbeitung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 213 bis 218 BAO, Verrechnung und Guthaben | `bao_pfandschuld_zuletzt`, `bao_guthaben_nie_mehr_als_guthaben`, `bao_weisung_nach_drei_monaten_nie`, `bao_sozialhilfe_215a`

namespace AustrianLawLean.BAO.Gebarung213

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 tagNr)
open AustrianLawLean.BAO.Nachsicht235 (Ausgang)

/-! ## Verbuchung (§§ 213, 213a) -/

/-- Art der Abgabe oder des Anspruchs für die Verbuchung. -/
inductive Art where
  /-- Von derselben Behörde wiederkehrend erhobene Abgabe samt Nebenansprüchen. -/
  | wiederkehrend
  /-- Andere Abgabe. -/
  | sonstige
  /-- Vom Grundsteuermessbetrag oder Einheitswert unmittelbar abhängig. -/
  | grundbesitz
  /-- Geldstrafe, Wertersatz oder sonstiger Anspruch aus dem Finanzstrafverfahren. -/
  | finanzstrafe
  deriving DecidableEq, Repr

/-- Auf welchem Kreis verbucht wird. -/
inductive Kreis where
  | laufendeRechnung | gesondert | jeGrundbesitz | strafen
  deriving DecidableEq, Repr

/-- § 213 Abs 1 bis 3: Wiederkehrende Abgaben in laufender Rechnung, andere abgesondert davon, Grundbesitzabgaben je Einheit, Strafen
    getrennt von den Abgaben.
    @key 10003940/p213/abs1, 10003940/p213/abs2, 10003940/p213/abs3/satz1, 10003940/p213/abs3/satz3 -/
def verbuchung : Art → Kreis
  | .wiederkehrend => .laufendeRechnung
  | .sonstige => .gesondert
  | .grundbesitz => .jeGrundbesitz
  | .finanzstrafe => .strafen

/-- § 213 Abs 3 Satz 2: Beim Wechsel zwischen unbeschränkter und beschränkter Steuerpflicht werden die betroffenen Abgaben für Zeiträume
    vor und nach dem Wechsel getrennt verbucht.
    @key 10003940/p213/abs3/satz2 -/
def getrenntWegenWechsel (wechseltag zeitpunktA zeitpunktB : Nat) : Bool :=
  decide (zeitpunktA < wechseltag) != decide (zeitpunktB < wechseltag)

/-- § 213a: § 213 gilt nicht für Landes- und Gemeindeabgaben (`none`); sonst der Verbuchungskreis.
    @key 10003940/p213a/t1 -/
def verbuchungNach213 (bundesabgabe : Bool) (art : Art) : Option Kreis := if bundesabgabe then some (verbuchung art) else none

/-- § 213 Abs 4: Bei Gesamtschuld darf mit nicht vom Gesamtschuldverhältnis umfassten Abgaben zusammengefasst werden, soweit mindestens
    ein Gesamtschuldner sie alle schuldet. Die Liste gibt je Gesamtschuldner an, welche dieser Abgaben er schuldet.
    @key 10003940/p213/abs4 -/
def zusammenfassungZulaessig (schuldet : List (List Nat)) (fremdeAbgaben : List Nat) : Bool :=
  schuldet.any fun s => fremdeAbgaben.all fun a => s.contains a

/-! ## Verrechnung (§ 214) -/

/-- Pfandrecht an der Schuld. -/
inductive Pfand where
  | keines | vertraglich | sonstiges
  deriving DecidableEq, Repr

/-- Eine verbuchte Abgabenschuldigkeit. Tage sind Tagnummern, `verbucht` die Reihenfolge der Verbuchung. -/
structure Schuld where
  faellig : Nat
  /-- Abweichender zuletzt maßgeblicher Zahlungstermin, falls einer gilt. -/
  termin : Option Nat
  verbucht : Nat
  betragCent : Nat
  pfand : Pfand
  /-- Gegenstand der Mahnung, des Vollstreckungsverfahrens oder des Lastschriftmandats. -/
  angemahnt : Bool
  /-- Einhebung ausgesetzt. -/
  ausgesetzt : Bool
  deriving DecidableEq, Repr

/-- § 214 Abs 3 Satz 1: Ein bewilligter Zahlungstermin zählt nur, wenn die Bewilligung bei der Zahlung wirksam ist oder ein Aufschub nach
    § 212 Abs 2 Satz 2 besteht.
    @key 10003940/p214/abs3/satz1 -/
def bewilligterTermin (termin : Nat) (wirksam aufschub : Bool) : Option Nat := if wirksam || aufschub then some termin else none

/-- § 214 Abs 2: Bei zusammengefasster Festsetzung nach § 201 Abs 4 gilt für die ganze Nachforderung der Fälligkeitstag der jüngsten.
    Ohne Fälligkeitstage gibt es keinen (`none`).
    @key 10003940/p214/abs2 -/
def faelligZusammengefasst (tage : List Nat) : Option Nat := tage.max?

/-- § 214 Abs 1 Satz 1 bis 3: `a` geht `b` vor. Zuerst zählt, ob ein nicht vertragliches Pfandrecht besteht (dann jüngste), dann der
    maßgebliche Zahlungstermin, dann der Fälligkeitstag, dann die frühere Verbuchung.
    @key 10003940/p214/abs1/satz1, 10003940/p214/abs1/satz2, 10003940/p214/abs1/satz3 -/
def vor (a b : Schuld) : Bool :=
  let ja := if a.pfand = .sonstiges then 1 else 0
  let jb := if b.pfand = .sonstiges then 1 else 0
  let ta := a.termin.getD a.faellig
  let tb := b.termin.getD b.faellig
  if ja ≠ jb then decide (ja < jb)
  else if ta ≠ tb then decide (ta < tb)
  else if a.faellig ≠ b.faellig then decide (a.faellig < b.faellig)
  else decide (a.verbucht ≤ b.verbucht)

def einordnen (s : Schuld) : List Schuld → List Schuld
  | [] => [s]
  | x :: xs => if vor s x then s :: x :: xs else x :: einordnen s xs

/-- Die Reihenfolge nach § 214 Abs 1. -/
def reihenfolge (l : List Schuld) : List Schuld := l.foldr einordnen []

/-- § 214 Abs 6: Zahlungen auf eine Mahnung, im Vollstreckungsverfahren oder per SEPA-Lastschrift werden in erster Linie auf die
    betroffenen Schulden verrechnet.
    @key 10003940/p214/abs6 -/
def mitMahnungZuerst (bezogen : Bool) (l : List Schuld) : List Schuld :=
  let r := reihenfolge l
  if bezogen then r.filter (·.angemahnt) ++ r.filter (fun s => !s.angemahnt) else r

/-- § 214 Abs 3 Satz 2: Auf ausgesetzte Schulden nur nach § 212a Abs 8.
    @key 10003940/p214/abs3/satz2 -/
def verrechenbar (nach212aAbs8 : Bool) (l : List Schuld) : List Schuld := l.filter fun s => !s.ausgesetzt || nach212aAbs8

/-- Tilgt die Schulden der Reihe nach; das Ergebnis ist je Schuld der getilgte Betrag. -/
def verrechnen : Nat → List Schuld → List Nat
  | _, [] => []
  | betrag, s :: rest => min betrag s.betragCent :: verrechnen (betrag - s.betragCent) rest

/-- Die Pfandschuld steht hinter jeder Schuld ohne Pfandrecht oder mit vertraglichem Pfandrecht. -/
theorem bao_pfandschuld_zuletzt (a b : Schuld) (ha : a.pfand = .sonstiges) (hb : b.pfand ≠ .sonstiges) :
    vor a b = false ∧ vor b a = true := by
  constructor <;> simp [vor, ha, hb]

/-! ## Verrechnungsweisung (§ 214 Abs 4, 5 und 7) -/

/-- § 214 Abs 4: Dem Verwendungszweck auf dem Beleg entsprechend wird verrechnet, soweit die Zahlung Abgabenschuldigkeiten oder Ansprüche
    aus einem Finanz- oder Abgabenstrafverfahren betrifft; sonstige Gutschriften sinngemäß nur im Zusammenhang mit Selbstbemessung oder
    Abzug und Abfuhr.
    @key 10003940/p214/abs4/satz1, 10003940/p214/abs4/lita, 10003940/p214/abs4/litb, 10003940/p214/abs4/s1/satz1, 10003940/p214/abs4/s1/satz2 -/
def zweckBindet (zahlung selbstbemessungsGutschrift betrifftAbgabeOderStrafe : Bool) : Bool :=
  betrifftAbgabeOderStrafe && (zahlung || selbstbemessungsGutschrift)

/-- § 214 Abs 5: Bei irrtümlich unrichtiger (oder irrtümlich nicht erteilter) Weisung sind die Folgen auf Antrag binnen drei Monaten ab
    Erteilung aufzuheben. § 214 Abs 7 Satz 3: Bei irrtümlich nicht verfügter Widmung läuft die Frist ab der Abänderung des Bescheides;
    `fristbeginn` ist dann dieser Tag.
    @key 10003940/p214/abs5/satz1, 10003940/p214/abs5/satz2, 10003940/p214/abs5/satz3, 10003940/p214/abs7/satz3 -/
def weisungAufheben (k : Kalender) (antrag irrtum : Bool) (fristbeginn antragstag : Datum) : Bool :=
  antrag && irrtum && decide (antragstag.toTag ≤ BAO.Fristen.fristEnde k (.monate 3) fristbeginn)

/-- § 214 Abs 5 Satz 1: Vor dem Antrag durchgeführte Einbringungsmaßnahmen und ihre Nebengebühren bleiben.
    @key 10003940/p214/abs5/satz1 -/
def massnahmeBleibt (massnahmetag antragstag : Nat) : Bool := decide (massnahmetag < antragstag)

/-- Ohne Antrag oder ohne Irrtum wird nie aufgehoben; nach den drei Monaten auch nicht. -/
theorem bao_weisung_nach_drei_monaten_nie (k : Kalender) (a i : Bool) (b t : Datum)
    (h : BAO.Fristen.fristEnde k (.monate 3) b < t.toTag) : weisungAufheben k a i b t = false := by
  unfold weisungAufheben
  have : ¬ t.toTag ≤ BAO.Fristen.fristEnde k (.monate 3) b := Nat.not_le.mpr h
  simp [this]

/-- § 214 Abs 7 Satz 1: Bei zusammengefasster Gesamtschuld-Gebarung geht die Zahlung eines Gesamtschuldners, der nicht alle Abgaben
    schuldet, nur dann ausschließlich auf seine Schulden, wenn der Beleg das ausdrücklich widmet.
    @key 10003940/p214/abs7/satz1 -/
def nurEigene (schuldetNichtAlle ausdruecklichGewidmet : Bool) : Bool := schuldetNichtAlle && ausdruecklichGewidmet

/-- § 214 Abs 7 Satz 2: Zeigt eine spätere Bescheidänderung, dass mehr verrechnet wurde, als er zu tragen hat, wird der Überschuss durch
    Umbuchung herausgelöst.
    @key 10003940/p214/abs7/satz2 -/
def herauszuloesen (verrechnetCent zuTragenCent : Nat) : Nat := verrechnetCent - zuTragenCent

/-! ## Gutschrift aus Bescheid und Aufrechnung (§ 214 Abs 8 und 9) -/

/-- Verteilung einer Gutschrift aus einem Abgabenbescheid. -/
structure Gutschrift8 where
  aufBescheid : Nat
  aufAeltereVorauszahlungen : Nat
  rest : Nat
  deriving DecidableEq, Repr

/-- § 214 Abs 8: Zuerst auf die Schulden, die Gegenstand des Bescheides sind; bei Vorauszahlungen für kürzer als ein Jahr dann auf ältere
    gleichartige Vorauszahlungen desselben Jahres. Satz 2: ebenso bei Aufhebung ohne Neufestsetzung.
    @key 10003940/p214/abs8/satz1, 10003940/p214/abs8/satz2 -/
def gutschriftAusBescheid (kurzzeitVorauszahlung : Bool) (gutschrift bescheidSchuld aeltereVorauszahlungen : Nat) : Gutschrift8 :=
  let a := min gutschrift bescheidSchuld
  let b := if kurzzeitVorauszahlung then min (gutschrift - a) aeltereVorauszahlungen else 0
  ⟨a, b, gutschrift - a - b⟩

/-- § 214 Abs 9: Eine Aufrechnung kann verfügt werden.
    @key 10003940/p214/abs9 -/
def aufrechnung (gegenforderungBesteht : Bool) : Ausgang := if gegenforderungBesteht then .ermessen else .ausgeschlossen

/-! ## Guthaben (§ 215) -/

/-- Guthaben aus der Gebarung, ausgesetzte Abgaben bleiben außer Betracht.
    @key 10003940/p215/abs1 -/
def guthaben (gutschriftenCent : Nat) (l : List Schuld) : Nat :=
  gutschriftenCent - ((l.filter fun s => !s.ausgesetzt).map (·.betragCent)).sum

/-- Wohin ein Guthaben geht. -/
structure Verwendung where
  eigeneBehoerde : Nat
  andereBundesbehoerde : Nat
  finanzstrafen : Nat
  rest : Nat
  deriving DecidableEq, Repr

/-- § 215 Abs 1 und 2: Zuerst fällige, nicht ausgesetzte Schulden bei derselben Behörde; bei einer Abgabenbehörde des Bundes danach bekannte
    fällige Schulden bei anderen Bundesbehörden, dann fällige Geldstrafen und Wertersätze bei Finanzstrafbehörden.
    @key 10003940/p215/abs1, 10003940/p215/abs2/satz1, 10003940/p215/abs2/satz2 -/
def guthabenVerwenden (bundesbehoerde : Bool) (guthabenCent faelligEigen faelligAndere faelligStrafen : Nat) : Verwendung :=
  let e := min guthabenCent faelligEigen
  let a := if bundesbehoerde then min (guthabenCent - e) faelligAndere else 0
  let f := if bundesbehoerde then min (guthabenCent - e - a) faelligStrafen else 0
  ⟨e, a, f, guthabenCent - e - a - f⟩

/-- Die Verwendung verteilt genau das Guthaben. -/
theorem bao_guthaben_nie_mehr_als_guthaben (b : Bool) (g e a f : Nat) :
    let v := guthabenVerwenden b g e a f
    v.eigeneBehoerde + v.andereBundesbehoerde + v.finanzstrafen + v.rest = g := by
  cases b <;> simp [guthabenVerwenden] <;> omega

/-- Für wen ein verbleibendes Guthaben zu verwenden ist. -/
inductive Berechtigter where
  | abgabepflichtiger | verfuegungsberechtigte
  deriving DecidableEq, Repr

/-- § 215 Abs 3: Bei nicht rechtsfähigen Abgabepflichtigen zugunsten der im eigenen Namen Verfügungsberechtigten.
    @key 10003940/p215/abs3 -/
def guthabenBerechtigter (rechtsfaehig : Bool) : Berechtigter := if rechtsfaehig then .abgabepflichtiger else .verfuegungsberechtigte

/-- Weg für den Rest. -/
inductive Restweg where
  | rueckzahlung | umbuchung
  deriving DecidableEq, Repr

/-- § 215 Abs 4: Rest nach § 239 zurückzahlen oder auf Antrag des Berechtigten zugunsten eines anderen umbuchen oder überrechnen.
    @key 10003940/p215/abs4 -/
def restweg (antragUmbuchung : Bool) : Restweg := if antragUmbuchung then .umbuchung else .rueckzahlung

/-! ## Abrechnungsbescheid (§ 216) -/

/-- § 216 Satz 2: Letzter Tag des Antrags, fünf Jahre nach Ablauf des Jahres der Verbuchung (oder in dem sie erfolgen hätte müssen).
    @key 10003940/p216/t1/satz2 -/
def abrechnungsantragEnde (k : Kalender) (verbuchungsjahr : Nat) : Nat :=
  BAO.Fristen.fristEnde k (.jahre 5) ⟨verbuchungsjahr, 12, 31⟩

/-- § 216 Satz 1: Der Abrechnungsbescheid ergeht auf Antrag, über die Richtigkeit der Verbuchung und das Erlöschen durch Tilgung.
    @key 10003940/p216/t1/satz1 -/
def abrechnungsbescheidZulaessig (k : Kalender) (antrag : Bool) (verbuchungsjahr antragstag : Nat) : Bool :=
  antrag && decide (antragstag ≤ abrechnungsantragEnde k verbuchungsjahr)

/-! ## Landes- und Gemeindeabgaben (§ 217a), Kosten (§ 218) -/

/-- § 217a: Für Landes- und Gemeindeabgaben entfallen der zweite und dritte Säumniszuschlag (§ 217 Abs 3), der Zuschlag wird mit Zustellung
    fällig und unter 5 Euro nicht festgesetzt. Das Ergebnis ist der festzusetzende Betrag und sein Fälligkeitstag.
    @key 10003940/p217a/t1/satz1, 10003940/p217a/z1, 10003940/p217a/z2, 10003940/p217a/z3 -/
def saeumniszuschlag217a (ersterCent zustellung : Nat) : Option (Nat × Nat) :=
  if 500 ≤ ersterCent then some (ersterCent, zustellung) else none

/-- Ursache der Kosten. -/
inductive Ursache where
  | mangelndeDeckung | widerruf | erstattung | andere
  deriving DecidableEq, Repr

/-- § 218: Kosten bei Entrichtung nach § 211 Abs 1 Z 2 wegen mangelnder Deckung, Widerrufs oder Erstattung sind zu ersetzen.
    @key 10003940/p218/t1 -/
def kostenErsetzen (entrichtungNach211Z2 : Bool) (u : Ursache) : Bool := entrichtungNach211Z2 && u != .andere

/-! ## Beispiele -/

private def s (faellig verbucht betrag : Nat) (pfand : Pfand) (angemahnt : Bool) (termin : Option Nat) : Schuld :=
  ⟨faellig, termin, verbucht, betrag, pfand, angemahnt, false⟩

/-- Reihenfolge: älteste zuerst, abweichender Termin ersetzt die Fälligkeit, Pfandschuld zuletzt (vertraglich nicht), bei gleichem Tag die
    früher verbuchte; Mahnung geht vor. -/
example :
    let alt := s 10 1 100 .sonstiges false none
    let a := s 20 2 100 .keines false none
    let b := s 15 3 100 .keines true (some 30)
    let c := s 20 1 100 .vertraglich false none
    reihenfolge [alt, a, b, c] = [c, a, b, alt] ∧ mitMahnungZuerst true [alt, a, b, c] = [b, c, a, alt] ∧
    mitMahnungZuerst false [alt, a, b, c] = [c, a, b, alt] ∧ verrechnen 150 (reihenfolge [alt, a, b, c]) = [100, 50, 0, 0] := by
  decide

/-- Ausgesetzte Schulden nur nach § 212a Abs 8. -/
example :
    let x := { s 10 1 100 .keines false none with ausgesetzt := true }
    verrechenbar false [x] = [] ∧ verrechenbar true [x] = [x] ∧ guthaben 300 [x] = 300 ∧
    guthaben 300 [s 10 1 100 .keines false none] = 200 := by
  decide

/-- Guthaben 1 000: je 400 bei der eigenen und einer anderen Bundesbehörde, der Rest an die Finanzstrafbehörde; bei Ländern nur eigene. -/
example : guthabenVerwenden true 1000 400 400 400 = ⟨400, 400, 200, 0⟩ ∧ guthabenVerwenden false 1000 400 400 400 = ⟨400, 0, 0, 600⟩ ∧
    gutschriftAusBescheid true 500 200 100 = ⟨200, 100, 200⟩ ∧ gutschriftAusBescheid false 500 200 100 = ⟨200, 0, 300⟩ ∧
    herauszuloesen 500 300 = 200 ∧ guthabenBerechtigter false = .verfuegungsberechtigte ∧ restweg true = .umbuchung ∧
    restweg false = .rueckzahlung ∧ guthabenBerechtigter true = .abgabepflichtiger := by
  decide

/-- Weisung vom 10. März 2026: Frist bis 10. Juni 2026 (Mittwoch). Abrechnungsbescheid für eine Verbuchung 2021 bis 31. Dezember 2026. -/
example : weisungAufheben kalender2026 true true ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = true ∧
    weisungAufheben kalender2026 true true ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = false ∧
    weisungAufheben kalender2026 false true ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = false ∧
    weisungAufheben kalender2026 true false ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = false ∧
    abrechnungsbescheidZulaessig kalender2026 true 2021 (tagNr 2026 12 31) = true ∧
    abrechnungsbescheidZulaessig kalender2026 true 2021 (tagNr 2027 1 1) = false ∧
    abrechnungsbescheidZulaessig kalender2026 false 2021 (tagNr 2026 1 1) = false := by
  decide +kernel

/-- Verbuchung, Zusammenfassung, § 217a und § 218. -/
example : verbuchung .wiederkehrend = .laufendeRechnung ∧ verbuchung .finanzstrafe = .strafen ∧ verbuchung .sonstige = .gesondert ∧
    verbuchung .grundbesitz = .jeGrundbesitz ∧ getrenntWegenWechsel 100 99 100 = true ∧ getrenntWegenWechsel 100 100 101 = false ∧
    verbuchungNach213 false .wiederkehrend = none ∧ verbuchungNach213 true .sonstige = some .gesondert ∧ zusammenfassungZulaessig [[1], [1, 2]] [1, 2] = true ∧
    zusammenfassungZulaessig [[1], [2]] [1, 2] = false ∧ saeumniszuschlag217a 499 7 = none ∧
    saeumniszuschlag217a 500 7 = some (500, 7) ∧ kostenErsetzen true .widerruf = true ∧ kostenErsetzen false .widerruf = false ∧
    kostenErsetzen true .andere = false ∧ zweckBindet false false true = false ∧ zweckBindet false true true = true ∧
    nurEigene true false = false ∧ nurEigene true true = true ∧ faelligZusammengefasst [3, 9, 5] = some 9 ∧
    massnahmeBleibt 3 4 = true ∧ massnahmeBleibt 4 4 = false ∧ bewilligterTermin 8 false false = none ∧
    bewilligterTermin 8 false true = some 8 ∧ aufrechnung false = .ausgeschlossen ∧ aufrechnung true = .ermessen := by
  decide

/-- Gleicher Fälligkeitstag, gleicher Termin und gleiche Verbuchung: Das Gesetz regelt den Gleichstand nicht; das Modell behält die
    Reihenfolge der Eingabe. -/
example :
    let x := s 10 1 100 .keines false none
    let y := s 10 1 200 .keines false none
    reihenfolge [x, y] = [x, y] ∧ reihenfolge [y, x] = [y, x] := by
  decide

/-- Ohne Festsetzung kein Fälligkeitstag; der Rest der Gutschrift geht nur so weit auf ältere Vorauszahlungen, wie er reicht. -/
example : faelligZusammengefasst [] = none ∧ gutschriftAusBescheid true 250 200 100 = ⟨200, 50, 0⟩ := by
  decide

/-! ## Sozialhilfe und Steuergutschrift (§ 215a, ab 2027) -/

/-- § 215a Abs 1: Sind die Übergangsregeln der Sozialversicherungsgesetze (§ 324 Abs 3 und 4 ASVG und die entsprechenden) auf
    eine Steuergutschrift oder ein Guthaben anzuwenden? Ab 2027 nein. Vorher sagt die BAO dazu nichts (`none`). -/
def legalzessionAufGutschrift (tag : Datum) : Option Bool :=
  if Datum.lt tag ⟨2027, 1, 1⟩ then none else some false

/-- § 215a Abs 2: Wird dem Land der Betrag aus dem Einkommensteuerbescheid zum Abruf bereitgestellt? Erst nach der Kundmachung
    der technischen Voraussetzungen (§ 323 Abs 93 Z 3), bei stationärer Unterbringung auf Kosten eines Trägers der Sozialhilfe
    und nach der Meldung des Landes. -/
def betragFuerLandBereit (tag : Datum) (kundgemacht stationaerAufKostenSozialhilfe vomLandGemeldet : Bool) : Bool :=
  !Datum.lt tag ⟨2027, 1, 1⟩ && kundgemacht && stationaerAufKostenSozialhilfe && vomLandGemeldet

theorem bao_sozialhilfe_215a :
    legalzessionAufGutschrift ⟨2026, 12, 31⟩ = none ∧ legalzessionAufGutschrift ⟨2027, 1, 1⟩ = some false ∧
    betragFuerLandBereit ⟨2027, 1, 1⟩ true true true = true ∧ betragFuerLandBereit ⟨2027, 1, 1⟩ false true true = false ∧
    betragFuerLandBereit ⟨2027, 1, 1⟩ true false true = false ∧ betragFuerLandBereit ⟨2027, 1, 1⟩ true true false = false ∧
    betragFuerLandBereit ⟨2026, 12, 31⟩ true true true = false := by decide

end AustrianLawLean.BAO.Gebarung213
