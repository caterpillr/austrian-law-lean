import AustrianLawLean.BgldSHG.Ansprueche
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Persönliche Voraussetzungen, Einsatz des Einkommens und Hilfe zur Sicherung des Lebensbedarfs (§§ 6, 7, 9 bis 13 Bgld. SHG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung zum 25. Dezember 2026, CC BY 4.0. Burgenländisches Sozialhilfegesetz 2024 (Gesetzesnummer `20001460`,
LGBl. Nr. 30/2024, zuletzt geändert durch LGBl. Nr. 40/2026). Dokumentnummern: § 6 (`LBG40026448`), § 7 (`LBG40026449`), § 9
(`LBG40026451`), § 10 (`LBG40028979`, seit 30. Dezember 2025; davor `LBG40026452`), § 11 (`LBG40026453`), § 12 (`LBG40026454`), § 13 (`LBG40026455`).

Zitate (wörtlich, Auszüge):
* **§ 6 Abs 1 Z 3** (`LBG40026448`): „dauerhaft niedergelassene Fremde, die sich seit mindestens fünf Jahren dauerhaft, tatsächlich und
  rechtmäßig im Bundesgebiet aufhalten.“
* **§ 6 Abs 2** (`LBG40026448`): „die ihren Hauptwohnsitz und ihren tatsächlichen Aufenthalt im Burgenland haben.“
* **§ 6 Abs 6 Z 4** (`LBG40026448`): „zu einer unbedingten Freiheitsstrafe von mindestens sechs Monaten verurteilt wurden, für den
  Zeitraum der Verbüßung ihrer Strafe in einer Anstalt“
* **§ 7 Abs 2** (`LBG40026449`): „Der Kostenbeitrag ist mit der Höhe der Kosten der Leistung begrenzt.“
* **§ 7 Abs 6** (`LBG40026449`): „Bei Personen, die das 25. Lebensjahr vollendet haben, gilt die widerlegliche Vermutung der
  Selbsterhaltungsfähigkeit“
* **§ 9 Abs 2** (`LBG40026451`): „Auf Hilfeleistungen gemäß Abs. 1 Z 2 und 3 hat der Hilfesuchende einen Rechtsanspruch.“
* **§ 10 Abs 2** (`LBG40028979`): „in den Monaten Juni und Dezember zusätzlich zur Leistung gemäß Abs. 1 eine Bekleidungsbeihilfe bis
  zur Höhe von 30% des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende“
* **§ 10 Abs 3** (`LBG40028979`): „sind Ersparnisse bis zu einem Freibetrag in Höhe des Sechsfachen des Höchstsatzes nach § 13 Abs. 2
  Z 1 Bgld. SUG (Schonvermögen) zu berücksichtigen und nicht zu verwerten.“
* **§ 11 Abs 2** (`LBG40026453`): „ist vor Einweisung ein amtsärztliches Gutachten einzuholen.“
* **§ 12 Abs 1** (`LBG40026454`): „die Kosten einer einfachen Bestattung einer verstorbenen Person zu übernehmen, soweit sie nicht aus
  deren Vermögen getragen werden können oder von anderen Personen oder Einrichtungen“
* **§ 13 Abs 6** (`LBG40026455`): „Darlehen dürfen nur gewährt werden, wenn die Rückzahlung dem Hilfesuchenden zumutbar ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Oktober 2024 (§ 51 Abs 1). `persoenlichBerechtigt`, `bekleidungsbeihilfeHoechstCent`,
`bestattungUebernahmeCent` und `darlehensSchrankenGewahrt` antworten für einen Tag davor mit `none` (dafür galt das Bgld. SHG 2000, nicht modelliert).
Die übrigen Funktionen kennen kein Datum. § 10 Abs 3 (Schonvermögen) wurde durch LGBl. Nr. 108/2025 angefügt und gilt seit
30. Dezember 2025 (§ 51 Abs 4: der Kundmachung am 29. Dezember 2025 folgender Tag); `ueberSchonvermoegenCent` antwortet davor mit `none`
(die Vorfassung `LBG40026452` enthält keine Regel über Ersparnisse). § 48 Abs 3: Auf beim Inkrafttreten nicht rechtskräftig abgeschlossene Verfahren über
Leistungen des 3. Hauptstücks ist dieses Gesetz anzuwenden (`BgldSHG.Verfahren`).

## Befunde

* **Sechs Monate sind zu viel für den Anspruch, aber nicht für das Ruhen (`sechs_monate_ohne_anspruch`):** § 6 Abs 6 Z 4 schließt
  schon bei *mindestens* sechs Monaten aus, § 21 Abs 1 Z 2 lässt erst bei *mehr als* sechs Monaten ruhen
  (`BgldSHG.Verfahren.strafhaft_ruht_nie_mit_anspruch`). Wer wegen einer unbedingten Freiheitsstrafe
  unter das Ruhen fiele, hat deshalb schon keinen Anspruch (vorbeugende Maßnahmen nennt nur § 21).
  Dazu steht in Spannung, dass § 21 Abs 2 während des Ruhens zweckgebundene Leistungen wie die Miete bis zu 90 Tage weiterlaufen lässt.
* **Kostenbeitrag nie über den Kosten (`kostenbeitrag_hoechstens_kosten`).**

## Lesarten

* § 12: Ob die persönlichen Voraussetzungen des § 6 auch für die verstorbene Person gelten, sagt § 12 nicht; `bestattungUebernahmeCent`
  prüft sie nicht.
* § 14 Abs 5: Der Relativsatz ‚mit denen ein Vertragsverhältnis mit dem Land besteht‘ wird auf Einrichtungen und Organisationen bezogen.
* § 6 Abs 1 Z 3: Die fünf Jahre sind am Tag, an dem sie sich jähren, erfüllt (§ 902 Abs 2 ABGB); die Niederlassung und der
  ununterbrochene rechtmäßige Aufenthalt sind Eingaben.
* § 6 Abs 6 Z 1 nennt ‚Bürger einer Vertragspartei des Abkommens über den Europäischen Wirtschaftsraum oder der Schweizer
  Eidgenossenschaft‘, § 6 Abs 5 EU- und EWR-Bürger, Schweizer und Drittstaatsangehörige: Das Modell führt EU, EWR und Schweiz als eine
  Gruppe (EU-Staaten sind Vertragsparteien des EWR-Abkommens).
* § 6 Abs 7 ist eine Leistung des Landes als Träger von Privatrechten; `kannPrivatrechtlich` heißt deshalb nie mehr als „möglich“.
* § 7 Abs 6 Satz 4: Die Vermutung der Selbsterhaltungsfähigkeit gilt für Unterhaltsansprüche; die Vorschrift über titulierte
  Ansprüche (Satz 3, ‚grundsätzlich zumutbar‘) bleibt für über 25-Jährige offen, wenn beide Sätze zutreffen.
* § 10 Abs 2: ‚bis zur Höhe von 30%‘ ist eine Obergrenze; der Cent wird abgerundet. Ob das Einkommen die Kleidung sicherstellt, ist
  eine Wertung.

## Rechtsprechung

Abgefragt (28. 12. 2026, RIS): VwGH zur Norm ‚SHG Bgld 2024‘ (0 Treffer), Suchworte ‚Burgenland Sozialhilfegesetz 2024‘ (1 Treffer, Ra
2023/10/0436, zum Gesetz von 2000), Suchworte zu Bestattungskosten (3) und zur Unterbringung (5), alle zum Vorgängergesetz; VfGH
‚Burgenland Sozialhilfegesetz 2024‘ (2 Treffer, anderer Gegenstand). Die Norm ‚SHG Bgld 2000‘ hat 70 Rechtssätze; gelesen wurden nur die
neuesten neun Volltexte. Keine davon wird auf die Lesarten dieses Moduls übertragen.

## Nicht modelliert

* § 11 Abs 2 Satz 1 (Gewährung durch die Bezirksverwaltungsbehörde in burgenländischen Einrichtungen) und Abs 3, soweit er
  medizinische Maßnahmen der Rehabilitation nennt.

* §§ 1 bis 5 (Aufgabe, Grundsätze, Begriffe, Leistungsumfang: ohne eigene Zahl oder Frist).
* § 7 Abs 4 (Verordnung und Richtlinien zur Höhe), Abs 5 (Absehen, Ermessen: ‚kann‘).
* § 9 Abs 2 letzter Satz (Art und Weise der Leistung), § 10 Abs 1 (Verweis auf §§ 5 und 13 Bgld. SUG), § 11 Abs 1 und 4 (Verweis
  auf § 16 Bgld. SUG; Übernahme weiterer Kosten nach Ermessen), § 13 Abs 2, 4, 5 Satz 1 (Arten und Auflagen), Abs 7 (Verzicht, ‚kann‘).
* § 30 Abs 3a und § 49 Abs 1 (nach § 51 Abs 4 wie § 10 Abs 3 in der Fassung LGBl. Nr. 108/2025 seit 30. Dezember 2025 in Kraft).
* Der Höchstsatz nach § 13 Bgld. SUG und der Ausgleichszulagenrichtsatz (§ 293 ASVG) sind Eingaben in Cent.
-/

-- Modultabelle: §§ 6, 7, 9 bis 13 Bgld. SHG 2024 (persönliche Voraussetzungen, Einkommen, Lebensunterhalt, Bestattungskosten, Darlehen) | `sechs_monate_ohne_anspruch`, `kostenbeitrag_hoechstens_kosten`

namespace AustrianLawLean.BgldSHG.Anspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen
open AustrianLawLean.BgldSHG.Ansprueche (gilt)

/-! ## § 6: Persönliche Voraussetzungen -/

/-- § 6 Abs 1: die Staatsangehörigkeit bzw. der Status. -/
inductive Status where
  | oesterreich
  | asylberechtigt
  | euEwrSchweiz
  | drittstaat
  deriving DecidableEq, Repr

/-- Die Tatsachen zu §§ 6 Abs 1 bis 6. Alle Wertungen sind Pflichtangaben oder ausdrücklich `offen`. -/
structure Person where
  status : Status
  /-- § 6 Abs 1 Z 3: dauerhaft niedergelassen. -/
  dauerhaftNiedergelassen : Bool
  /-- § 6 Abs 1 Z 3: Beginn des dauerhaften, tatsächlichen und rechtmäßigen Aufenthalts im Bundesgebiet. -/
  aufenthaltSeit : Datum
  /-- § 6 Abs 1 und 5: völkerrechtlich oder unionsrechtlich zwingend geboten (vor Ablauf der fünf Jahre nach Anhörung der
      Fremdenbehörde im Einzelfall festgestellt). -/
  gleichstellungGeboten : Wertung := .offen
  /-- § 6 Abs 5: aufenthaltsberechtigt. -/
  aufenthaltsberechtigt : Wertung := .offen
  /-- § 6 Abs 2: Hauptwohnsitz im Burgenland. -/
  hauptwohnsitzBgld : Bool
  /-- § 6 Abs 2: tatsächlicher Aufenthalt im Burgenland. -/
  aufenthaltBgld : Bool
  /-- § 6 Abs 3: obdachlos, tatsächlicher dauernder Aufenthalt im Burgenland durch Hauptwohnsitzbestätigung nach § 19a MeldeG. -/
  obdachlosMitBestaetigung : Bool
  /-- § 6 Abs 4: Der tatsächliche Aufenthalt ist nur wegen eines medizinisch indizierten Aufenthalts in einer Einrichtung des
      Gesundheitswesens außerhalb geändert, für die Dauer der bewilligten oder notwendigen Leistung. -/
  medizinischAbwesend : Bool
  /-- § 6 Abs 6 Z 1: nicht erwerbstätiger EWR- oder Schweizer Bürger **oder dessen Familienangehöriger** (gleich welcher
      Staatsangehörigkeit), in den ersten drei Monaten des Aufenthalts. -/
  nichtErwerbstaetigOderAngehoerigErsteDreiMonate : Bool
  ausreisepflichtig : Bool
  /-- § 6 Abs 6 Z 3: während eines sichtvermerksfreien oder sichtvermerkspflichtigen Aufenthalts. -/
  sichtvermerksaufenthalt : Bool
  /-- § 6 Abs 6 Z 4: Dauer in vollen Monaten der unbedingten Freiheitsstrafe wegen Vorsatztaten, die gerade in einer Anstalt
      verbüßt wird (0: keine). -/
  strafhaftMonate : Nat
  /-- § 6 Abs 6 Z 5: Zielgruppe des Bgld. Landesbetreuungsgesetzes. -/
  landesbetreuung : Bool

/-- § 6 Abs 1 Z 3: fünf Jahre Aufenthalt am `tag` vollendet. -/
def fuenfJahre (seit stichtag : Datum) : Bool := Datum.le (Datum.plusJahre seit 5) stichtag

/-- § 6 Abs 1 und 5: Gehört die Person zum Kreis der Anspruchsberechtigten? Österreicher und Asylberechtigte immer; dauerhaft
    niedergelassene Fremde nach fünf Jahren; Fremde darunter nur, soweit zwingend geboten (vor Ablauf der Frist aufenthaltsberechtigt).
    Nach fünf Jahren ohne dauerhafte Niederlassung bleibt nur die zwingende Gleichstellung (Abs 1).
    @key 20001460/p6/abs1
    @key 20001460/p6/abs5 -/
def kreis (p : Person) (stichtag : Datum) : Wertung :=
  match p.status with
  | .oesterreich | .asylberechtigt => .ja
  | _ =>
    if p.dauerhaftNiedergelassen && fuenfJahre p.aufenthaltSeit stichtag then .ja
    else if fuenfJahre p.aufenthaltSeit stichtag then p.gleichstellungGeboten
    else Wertung.und p.aufenthaltsberechtigt p.gleichstellungGeboten

/-- § 6 Abs 2 bis 4: Wohnsitz und tatsächlicher Aufenthalt im Burgenland (oder gleichgestellt).
    @key 20001460/p6/abs2
    @key 20001460/p6/abs3
    @key 20001460/p6/abs4 -/
def wohnsitzErfuellt (p : Person) : Bool :=
  p.obdachlosMitBestaetigung || (p.hauptwohnsitzBgld && (p.aufenthaltBgld || p.medizinischAbwesend))

/-- § 6 Abs 6: Einer der Ausschlüsse greift. Z 3 gilt nur, soweit nicht Z 1 anwendbar ist (dann greift ohnehin ein Ausschluss).
    @key 20001460/p6/abs6 -/
def ausgeschlossen (p : Person) : Bool :=
  (p.status != .oesterreich && p.nichtErwerbstaetigOderAngehoerigErsteDreiMonate) || p.ausreisepflichtig || p.sichtvermerksaufenthalt ||
    decide (6 ≤ p.strafhaftMonate) || p.landesbetreuung

/-- § 6: Anspruch auf Leistungen der Sozialhilfe des Landes dem Grunde nach (persönliche Voraussetzungen); `none` vor dem
    1. Oktober 2024. Vermögen, Einkommen und Bedarf prüfen andere Vorschriften. -/
def persoenlichBerechtigt (p : Person) (stichtag : Datum) : Option Wertung :=
  if !gilt stichtag then none
  else if ausgeschlossen p || !wohnsitzErfuellt p then some .nein
  else some (kreis p stichtag)

/-- § 6 Abs 7: Leistungen an andere Personen durch das Land als Träger von Privatrechten: nur, wenn der Lebensunterhalt samt
    Wohnbedarf nicht anderweitig gesichert ist, dies zur Vermeidung besonderer Härten unerlässlich ist und sich die Person rechtmäßig
    im Bundesgebiet aufhält; dazu Wohnsitz und Aufenthalt nach Abs 2 bis 4 (`wohnsitzErfuellt`). `ja` heißt: das Land kann, nicht: es muss.
    @key 20001460/p6/abs7 -/
def kannPrivatrechtlich (wohnsitzNachAbs2 : Bool) (imKreisDesAbs1 nichtGesichert haerteUnerlaesslich rechtmaessig : Wertung) :
    Wertung :=
  Wertung.und (Wertung.ofBool wohnsitzNachAbs2)
    (Wertung.und (Wertung.nicht imKreisDesAbs1) (Wertung.und nichtGesichert (Wertung.und haerteUnerlaesslich rechtmaessig)))

/-! ## § 7: Einsatz des Einkommens -/

/-- Die Leistungen des 3. Hauptstücks (§§ 10 bis 19). -/
inductive Leistung where
  | lebensunterhalt
  | krankenversicherung
  | bestattung
  | besondereLebenslage
  | unterbringung
  | sucht
  | betreuungsfoerderung
  | pflegeStationaer
  | pflegeMobil
  | pflegeTeilstationaer
  | kurzzeitpflege
  | frauenSozialhaus
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Für welche Leistungen ist ein Kostenbeitrag zu erbringen? Für alle des 3. Hauptstücks außer §§ 10 bis 13 und 19.
    @key 20001460/p7/abs1 -/
def beitragspflichtig : Leistung → Bool
  | .lebensunterhalt | .krankenversicherung | .bestattung | .besondereLebenslage | .frauenSozialhaus => false
  | _ => true

/-- § 7 Abs 2 Satz 2: Der Kostenbeitrag, wie bemessen, höchstens die Kosten der Leistung.
    @key 20001460/p7/abs2
    @nicht-modelliert 20001460/p7/abs5: Absehen nach Ermessen („kann“)
    @nicht-modelliert 20001460/p7/abs7: Fälligkeit mit der ersten Inanspruchnahme, ohne Rechenregel -/
def kostenbeitragCent (bemessenCent kostenCent : Nat) : Nat := min bemessenCent kostenCent

/-- § 7 Abs 4 letzter Satz: Bei §§ 15 und 18 ist vom Pflegegeld in dem Ausmaß zu leisten, als durch die Maßnahme die Pflege erfolgt
    (`anteilZaehler / anteilNenner`, höchstens das ganze Pflegegeld). `none` für andere Leistungen und bei Nenner null.
    @key 20001460/p7/abs4 -/
def pflegegeldBeitragCent (l : Leistung) (pflegegeldCent anteilZaehler anteilNenner : Nat) : Option Nat :=
  match l with
  | .unterbringung | .pflegeStationaer | .pflegeMobil | .pflegeTeilstationaer | .kurzzeitpflege =>
      if anteilNenner = 0 then none else some (pflegegeldCent * min anteilZaehler anteilNenner / anteilNenner)
  | _ => none

/-- § 7 Abs 3: Zum Einkommen zählen die Einkünfte, die im Monat ab Beginn der Kosten tatsächlich zufließen, ohne die in § 8 Abs 2
    Bgld. SUG genannten (Eingabe).
    @key 20001460/p7/abs3 -/
def einkommenCent (zugeflossenCent nichtZuBeruecksichtigenCent : Nat) : Nat := zugeflossenCent - nichtZuBeruecksichtigenCent

/-- § 7 Abs 6: Die Art des Anspruchs gegen Dritte. -/
inductive Drittanspruch where
  /-- Unterhalt gegen (geschiedene) Ehegatten oder eingetragene Partner nach Auflösung, oder titulierter Unterhalt. -/
  | partnerOderTitulierterUnterhalt
  | sonstigerUnterhalt
  | anderer
  deriving DecidableEq, Repr

/-- § 7 Abs 6 Satz 1, 3 und 4: Ist die Verfolgung eines Anspruchs gegen Dritte zu verlangen? Nur, wenn bei seiner Erfüllung die
    Leistung nicht oder nicht im erhaltenen Ausmaß erforderlich wäre (`wuerdeMindern`). Nicht bei offensichtlicher
    Unmöglichkeit oder Unzumutbarkeit. Ab vollendetem 25. Lebensjahr bei Unterhalt nur, wenn die fehlende Selbsterhaltungsfähigkeit
    festgestellt ist (Satz 4); für titulierte oder Ehegattenansprüche über 25 ist offen, welcher Satz vorgeht.
    @key 20001460/p7/abs6 -/
def verfolgungVerlangt (a : Drittanspruch) (vollendet25 : Bool) (selbsterhaltungsFehltFestgestellt : Bool)
    (wuerdeMindern unmoeglichOderUnzumutbar : Wertung) : Wertung :=
  let zumutbar := Wertung.und wuerdeMindern (Wertung.nicht unmoeglichOderUnzumutbar)
  match a with
  | .anderer => zumutbar
  | .sonstigerUnterhalt =>
      if vollendet25 && !selbsterhaltungsFehltFestgestellt then .nein else zumutbar
  | .partnerOderTitulierterUnterhalt =>
      if vollendet25 && !selbsterhaltungsFehltFestgestellt then Wertung.und .offen zumutbar else zumutbar

/-- § 7 Abs 6 Satz 2: Solange alle gebotenen Handlungen zur Durchsetzung unternommen werden, dürfen die zur unmittelbaren
    Bedarfsdeckung erforderlichen Leistungen weder verwehrt noch gekürzt werden. `ja`: Kürzen ist verboten. Sonst `offen`: Der Satz sagt
    nicht, wann gekürzt werden darf.
    @key 20001460/p7/abs6 -/
def kuerzungVerboten (alleGebotenenHandlungen bedarfsdeckungErforderlich : Wertung) : Wertung :=
  if Wertung.und alleGebotenenHandlungen bedarfsdeckungErforderlich = .ja then .ja else .offen

/-! ## § 9: Rechtsanspruch auf Hilfe zum Lebensbedarf; § 14: auf Hilfe in Einrichtungen -/

/-- § 9 Abs 2 und § 14 Abs 2 und 3: Auf welche Leistung besteht ein Rechtsanspruch? Krankenversicherung, Bestattungskosten,
    Unterbringung, Suchtkranke und stationäre Pflege ja; mobile und teilstationäre Pflege, Kurzzeitpflege, Förderungen, Frauen- und
    Sozialhäuser, Lebensunterhalt und besondere Lebenslagen nein (Land als Träger von Privatrechten).
    @key 20001460/p9/abs2
    @nicht-modelliert 20001460/p9/abs1: Aufzählung der Hilfen zur Sicherung des Lebensbedarfs
    @key 20001460/p14/abs2
    @key 20001460/p14/abs3
    @nicht-modelliert 20001460/p14/abs1: Aufzählung der Hilfen
    @nicht-modelliert 20001460/p14/abs4: zumutbare Beitragsleistung für soziale Dienste und Form der Leistung, Wertung im Einzelfall -/
def rechtsanspruch : Leistung → Bool
  | .krankenversicherung | .bestattung | .unterbringung | .sucht | .pflegeStationaer => true
  | _ => false

/-- § 14 Abs 5: Kosten dürfen nur für Leistungen von Einrichtungen und Organisationen übernommen werden, mit denen das Land einen
    Vertrag hat: ohne Vertrag `nein`; mit Vertrag `offen`, der Vertrag ist nur notwendig (‚können‘).
    @key 20001460/p14/abs5 -/
def kostenUebernahmeNachVertrag (vertragMitLand : Bool) : Wertung := if vertragMitLand then .offen else .nein

/-! ## § 10 Abs 2: Bekleidungsbeihilfe -/

/-- § 10 Abs 2: Höchstbetrag der Bekleidungsbeihilfe in Cent: nur bei stationärer Unterbringung nach § 15 Abs 1, nur im Juni und
    Dezember, nur wenn das Einkommen nach § 7 die Kleidung nicht sicherstellt, höchstens 30 % des Netto-Ausgleichszulagenrichtsatzes
    für Alleinstehende. Die Beihilfe *kann* gewährt werden, zusätzlich zur Hilfe zum Lebensunterhalt, deren Bezug angenommen ist. Null:
    keine Beihilfe nach diesem Absatz; `none` vor dem 1. Oktober 2024.
    @key 20001460/p10/abs2
    @nicht-modelliert 20001460/p10/abs1: Verweis auf §§ 5 und 13 Bgld. SUG -/
def bekleidungsbeihilfeHoechstCent (stichtag : Datum) (stationaerNach15 : Bool) (einkommenSichert : Wertung)
    (richtsatzCent : Nat) : Option (Nat × Wertung) :=
  if !gilt stichtag then none
  else if !(stationaerNach15 && (stichtag.monat == 6 || stichtag.monat == 12)) then some (0, .nein)
  else some (richtsatzCent * 30 / 100, Wertung.nicht einkommenSichert)

/-! ## § 10 Abs 3: Schonvermögen -/

/-- § 10 Abs 3: Ersparnisse bis zum Sechsfachen des Höchstsatzes nach § 13 Abs 2 Z 1 Bgld. SUG (Eingabe) sind nicht zu verwerten; die
    Funktion gibt den Betrag darüber. Was mit dem Betrag darüber geschieht, sagt § 10 nicht. `none` vor dem 30. Dezember 2025.
    @key 20001460/p10/abs3
    @key 20001460/p51/abs4 -/
def ueberSchonvermoegenCent (stichtag : Datum) (ersparnisseCent hoechstsatzCent : Nat) : Option Nat :=
  if Datum.le ⟨2025, 12, 30⟩ stichtag then some (ersparnisseCent - 6 * hoechstsatzCent) else none

/-! ## § 11 Abs 2: Gutachten bei Behandlung außerhalb des Burgenlandes -/

/-- § 11 Abs 2: Vor der Einweisung in eine Krankenanstalt außerhalb ist ein amtsärztliches Gutachten einzuholen, wenn die Behandlung
    auch im Burgenland möglich wäre. Bei Gefahr in Verzug ist die Aufnahme in eine öffentliche Krankenanstalt der Gewährung
    gleichgesetzt; ob das Gutachten dann entfällt, sagt der Text nicht (`offen`).
    @key 20001460/p11/abs2 -/
def gutachtenErforderlich (ausserhalbBgld auchImBgldMoeglich gefahrInVerzugOeffentlich : Bool) : Wertung :=
  if ausserhalbBgld && auchImBgldMoeglich then (if gefahrInVerzugOeffentlich then .offen else .ja) else .nein

/-- § 11 Abs 3: Die Kosten einer freiwilligen Krankenversicherung *können* übernommen werden, wenn keine Pflichtversicherung besteht.
    @key 20001460/p11/abs3
    @nicht-modelliert 20001460/p11/abs1: Verweis auf § 16 Bgld. SUG
    @nicht-modelliert 20001460/p11/abs4: weitere Kosten nach Ermessen -/
def freiwilligeVersicherungUebernehmbar (pflichtversichert : Bool) : Bool := !pflichtversichert

/-! ## § 12: Bestattungskosten -/

/-- § 12 Abs 1: Zu übernehmen sind die Kosten einer einfachen Bestattung, soweit nicht aus dem Vermögen der verstorbenen Person oder
    von Verpflichteten zu tragen (auch eine eigene gesetzliche oder vertragliche Verpflichtung) und niemand anderer leistet
    (§ 3 Abs 1); `none` vor dem 1. Oktober 2024.
    @key 20001460/p12/abs1 -/
def bestattungUebernahmeCent (stichtag : Datum) (einfacheKostenCent vermoegenCent verpflichteteCent vonAndererSeiteCent : Nat) :
    Option Nat :=
  if gilt stichtag then some (einfacheKostenCent - vermoegenCent - verpflichteteCent - vonAndererSeiteCent) else none

/-- § 12 Abs 2: Die Überführung gehört zu den Bestattungskosten, wenn sie innerhalb des Landes oder aus grenznahen Gebieten erfolgt
    und in familiären oder gleichgelagerten Interessen begründet ist. Dass Vermögen und Verpflichtete vorgehen (Abs 1, sinngemäß),
    prüft `bestattungUebernahmeCent`, wenn die Kosten dort mitgerechnet werden.
    @key 20001460/p12/abs2 -/
def ueberfuehrungErsatzfaehig (imLand grenznah : Bool) (familiaeresInteresse : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (imLand || grenznah)) familiaeresInteresse

/-! ## § 13: Hilfe in besonderen Lebenslagen -/

/-- § 13 Abs 5 Satz 2 und Abs 6 Satz 3: Eine Leistung darf nur gewährt werden, wenn sich die Person zum Rückersatz bei unwahren Angaben
    verpflichtet hat; ein Darlehen nur, wenn die Rückzahlung zumutbar ist. Beides ist notwendig; `ja` heißt nur, dass diese Schranken
    nicht entgegenstehen (auf die Hilfe besteht kein Anspruch). `none` vor dem 1. Oktober 2024.
    @key 20001460/p13/abs5
    @key 20001460/p13/abs6
    @nicht-modelliert 20001460/p13/abs1: Gewährung nach Ermessen („kann“)
    @nicht-modelliert 20001460/p13/abs2: Arten der Hilfe ohne Rechtsfolge
    @nicht-modelliert 20001460/p13/abs3: Hilfe unabhängig von der Hilfe zum Lebensunterhalt, ohne Rechenregel
    @nicht-modelliert 20001460/p13/abs4: Form der Leistung
    @nicht-modelliert 20001460/p13/abs7: Verzicht und Stundung nach Ermessen („kann“) -/
def darlehensSchrankenGewahrt (stichtag : Datum) (rueckersatzVerpflichtung : Bool) (rueckzahlungZumutbar : Wertung) : Option Wertung :=
  if gilt stichtag then some (Wertung.und (Wertung.ofBool rueckersatzVerpflichtung) rueckzahlungZumutbar) else none

/-! ## Beispiele -/

example : kostenUebernahmeNachVertrag false = .nein ∧ kostenUebernahmeNachVertrag true = .offen := by decide

/-- Muster: österreichische Person mit Hauptwohnsitz im Burgenland, keine Ausschlüsse. -/
def musterPerson : Person :=
  { status := .oesterreich, dauerhaftNiedergelassen := false, aufenthaltSeit := ⟨2000, 1, 1⟩,
    hauptwohnsitzBgld := true, aufenthaltBgld := true, obdachlosMitBestaetigung := false, medizinischAbwesend := false,
    nichtErwerbstaetigOderAngehoerigErsteDreiMonate := false, ausreisepflichtig := false, sichtvermerksaufenthalt := false,
    strafhaftMonate := 0, landesbetreuung := false }

/-- Muster: Drittstaatsangehörige, dauerhaft niedergelassen seit 1. März 2021. -/
def musterDrittstaat : Person :=
  { musterPerson with
    status := .drittstaat, dauerhaftNiedergelassen := true, aufenthaltSeit := ⟨2021, 3, 1⟩,
    aufenthaltsberechtigt := .ja, gleichstellungGeboten := .nein }

example : persoenlichBerechtigt musterPerson ⟨2026, 1, 15⟩ = some .ja ∧
    persoenlichBerechtigt musterPerson ⟨2024, 9, 30⟩ = none ∧
    persoenlichBerechtigt { musterPerson with hauptwohnsitzBgld := false } ⟨2026, 1, 15⟩ = some .nein ∧
    persoenlichBerechtigt { musterPerson with hauptwohnsitzBgld := false, obdachlosMitBestaetigung := true }
      ⟨2026, 1, 15⟩ = some .ja ∧
    persoenlichBerechtigt { musterPerson with aufenthaltBgld := false, medizinischAbwesend := true }
      ⟨2026, 1, 15⟩ = some .ja ∧
    persoenlichBerechtigt { musterPerson with hauptwohnsitzBgld := false, medizinischAbwesend := true } ⟨2026, 1, 15⟩ = some .nein := by
  decide +kernel

-- Fünf Jahre: am 28. Februar 2026 noch nicht, am 1. März 2026 erfüllt.
example : persoenlichBerechtigt musterDrittstaat ⟨2026, 2, 28⟩ = some .nein ∧
    persoenlichBerechtigt musterDrittstaat ⟨2026, 3, 1⟩ = some .ja ∧
    persoenlichBerechtigt { musterDrittstaat with gleichstellungGeboten := .ja } ⟨2026, 2, 28⟩ = some .ja ∧
    persoenlichBerechtigt { musterDrittstaat with gleichstellungGeboten := .offen } ⟨2026, 2, 28⟩ = some .offen ∧
    persoenlichBerechtigt { musterDrittstaat with dauerhaftNiedergelassen := false } ⟨2026, 3, 1⟩ = some .nein ∧
    persoenlichBerechtigt { musterPerson with status := .asylberechtigt } ⟨2026, 3, 1⟩ = some .ja := by decide +kernel

-- Ausschlüsse: drei Monate, ausreisepflichtig, Sichtvermerk, Strafhaft, Landesbetreuung.
example :
    persoenlichBerechtigt { musterDrittstaat with nichtErwerbstaetigOderAngehoerigErsteDreiMonate := true } ⟨2026, 3, 1⟩ = some .nein ∧
    persoenlichBerechtigt { musterPerson with ausreisepflichtig := true } ⟨2026, 1, 1⟩ = some .nein ∧
    persoenlichBerechtigt { musterPerson with sichtvermerksaufenthalt := true } ⟨2026, 1, 1⟩ = some .nein ∧
    persoenlichBerechtigt { musterPerson with strafhaftMonate := 5 } ⟨2026, 1, 1⟩ = some .ja ∧
    persoenlichBerechtigt { musterPerson with strafhaftMonate := 6 } ⟨2026, 1, 1⟩ = some .nein ∧
    persoenlichBerechtigt { musterPerson with landesbetreuung := true } ⟨2026, 1, 1⟩ = some .nein := by decide +kernel

example : kannPrivatrechtlich true .nein .ja .ja .ja = .ja ∧ kannPrivatrechtlich true .ja .ja .ja .ja = .nein ∧
    kannPrivatrechtlich true .nein .ja .nein .ja = .nein ∧ kannPrivatrechtlich true .nein .ja .offen .ja = .offen ∧
    kannPrivatrechtlich false .nein .ja .ja .ja = .nein := by decide

example : beitragspflichtig .unterbringung = true ∧ beitragspflichtig .betreuungsfoerderung = true ∧
    beitragspflichtig .lebensunterhalt = false ∧ beitragspflichtig .bestattung = false ∧
    beitragspflichtig .frauenSozialhaus = false := by decide

example : kostenbeitragCent 90000 70000 = 70000 ∧ kostenbeitragCent 50000 70000 = 50000 ∧
    pflegegeldBeitragCent .unterbringung 100000 1 1 = some 100000 ∧ pflegegeldBeitragCent .pflegeMobil 100000 1 4 = some 25000 ∧
    pflegegeldBeitragCent .pflegeMobil 100000 5 4 = some 100000 ∧ pflegegeldBeitragCent .lebensunterhalt 100000 1 1 = none ∧
    einkommenCent 150000 30000 = 120000 ∧ pflegegeldBeitragCent .unterbringung 100000 1 0 = none := by decide

example : verfolgungVerlangt .anderer true false .ja .nein = .ja ∧ verfolgungVerlangt .anderer false false .ja .ja = .nein ∧
    verfolgungVerlangt .anderer false false .nein .nein = .nein ∧
    verfolgungVerlangt .sonstigerUnterhalt true false .ja .nein = .nein ∧ verfolgungVerlangt .sonstigerUnterhalt true true .ja .nein = .ja ∧
    verfolgungVerlangt .sonstigerUnterhalt false false .ja .nein = .ja ∧
    verfolgungVerlangt .partnerOderTitulierterUnterhalt true false .ja .nein = .offen ∧
    verfolgungVerlangt .partnerOderTitulierterUnterhalt true false .ja .ja = .nein ∧
    verfolgungVerlangt .partnerOderTitulierterUnterhalt false false .ja .nein = .ja ∧
    kuerzungVerboten .ja .ja = .ja ∧ kuerzungVerboten .nein .ja = .offen ∧ kuerzungVerboten .ja .nein = .offen := by decide

example : rechtsanspruch .bestattung = true ∧ rechtsanspruch .unterbringung = true ∧ rechtsanspruch .lebensunterhalt = false ∧
    rechtsanspruch .pflegeMobil = false ∧ rechtsanspruch .kurzzeitpflege = false := by decide

example : bekleidungsbeihilfeHoechstCent ⟨2026, 6, 1⟩ true .nein 120000 = some (36000, .ja) ∧
    bekleidungsbeihilfeHoechstCent ⟨2026, 12, 31⟩ true .ja 120000 = some (36000, .nein) ∧
    bekleidungsbeihilfeHoechstCent ⟨2026, 7, 1⟩ true .nein 120000 = some (0, .nein) ∧
    bekleidungsbeihilfeHoechstCent ⟨2026, 6, 1⟩ false .nein 120000 = some (0, .nein) ∧
    bekleidungsbeihilfeHoechstCent ⟨2024, 9, 30⟩ true .nein 120000 = none := by decide

example : ueberSchonvermoegenCent ⟨2025, 12, 30⟩ 800000 120000 = some 80000 ∧
    ueberSchonvermoegenCent ⟨2026, 1, 1⟩ 720000 120000 = some 0 ∧
    ueberSchonvermoegenCent ⟨2025, 12, 29⟩ 800000 120000 = none := by decide

example : gutachtenErforderlich true true false = .ja ∧ gutachtenErforderlich true true true = .offen ∧
    gutachtenErforderlich true false false = .nein ∧ gutachtenErforderlich false true false = .nein ∧
    freiwilligeVersicherungUebernehmbar false = true ∧ freiwilligeVersicherungUebernehmbar true = false := by decide

example : bestattungUebernahmeCent ⟨2026, 1, 1⟩ 400000 100000 50000 0 = some 250000 ∧
    bestattungUebernahmeCent ⟨2026, 1, 1⟩ 400000 100000 50000 100000 = some 150000 ∧
    bestattungUebernahmeCent ⟨2026, 1, 1⟩ 400000 500000 0 0 = some 0 ∧
    bestattungUebernahmeCent ⟨2024, 9, 30⟩ 400000 0 0 0 = none ∧
    ueberfuehrungErsatzfaehig true false .ja = .ja ∧ ueberfuehrungErsatzfaehig false true .ja = .ja ∧
    ueberfuehrungErsatzfaehig false false .ja = .nein ∧ ueberfuehrungErsatzfaehig true false .offen = .offen := by decide

example : darlehensSchrankenGewahrt ⟨2026, 1, 1⟩ true .ja = some .ja ∧ darlehensSchrankenGewahrt ⟨2026, 1, 1⟩ false .ja = some .nein ∧
    darlehensSchrankenGewahrt ⟨2026, 1, 1⟩ true .nein = some .nein ∧ darlehensSchrankenGewahrt ⟨2024, 9, 30⟩ true .ja = none := by decide

/-! ## Sätze -/

/-- **§ 6 Abs 6 Z 4:** Wer eine unbedingte Freiheitsstrafe von mindestens sechs Monaten verbüßt, hat nie einen Anspruch, gleich wie
    alles Übrige liegt. -/
theorem sechs_monate_ohne_anspruch (p : Person) (tag : Datum) (h : 6 ≤ p.strafhaftMonate) (hg : gilt tag = true) :
    persoenlichBerechtigt p tag = some .nein := by
  have : ausgeschlossen p = true := by
    unfold ausgeschlossen
    simp [h]
  simp [persoenlichBerechtigt, hg, this]

/-- **§ 6 Abs 2:** Ohne Wohnsitz und Aufenthalt im Burgenland und ohne Gleichstellung kein Anspruch. -/
theorem ohne_wohnsitz_kein_anspruch (p : Person) (tag : Datum) (h : wohnsitzErfuellt p = false) (hg : gilt tag = true) :
    persoenlichBerechtigt p tag = some .nein := by
  simp [persoenlichBerechtigt, hg, h]

/-- **§ 7 Abs 2 Satz 2:** Der Kostenbeitrag übersteigt nie die Kosten der Leistung. -/
theorem kostenbeitrag_hoechstens_kosten (b k : Nat) : kostenbeitragCent b k ≤ k := Nat.min_le_right _ _

/-- **§ 12 Abs 1:** Die übernommenen Bestattungskosten übersteigen nie die Kosten der einfachen Bestattung. -/
theorem bestattung_hoechstens_kosten (tag : Datum) (k v w f n : Nat) (h : bestattungUebernahmeCent tag k v w f = some n) :
    n ≤ k := by
  unfold bestattungUebernahmeCent at h
  split at h
  · simp only [Option.some.injEq] at h; omega
  · exact absurd h (by simp)

example : sechs_monate_ohne_anspruch { musterPerson with strafhaftMonate := 12 } ⟨2026, 1, 1⟩ (by decide) (by decide) =
    sechs_monate_ohne_anspruch { musterPerson with strafhaftMonate := 12 } ⟨2026, 1, 1⟩ (by decide) (by decide) := rfl
example : kostenbeitragCent 90000 70000 ≤ 70000 := kostenbeitrag_hoechstens_kosten 90000 70000
example : (250000 : Nat) ≤ 400000 := bestattung_hoechstens_kosten ⟨2026, 1, 1⟩ 400000 100000 50000 0 250000 (by decide)
example : persoenlichBerechtigt { musterPerson with hauptwohnsitzBgld := false } ⟨2026, 1, 1⟩ = some .nein :=
  ohne_wohnsitz_kein_anspruch _ _ (by decide) (by decide)

end AustrianLawLean.BgldSHG.Anspruch
