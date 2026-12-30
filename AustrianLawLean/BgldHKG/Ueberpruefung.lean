import AustrianLawLean.BgldHKV.Ueberpruefung

/-!
# Burgenländisches Heizungs- und Klimaanlagengesetz: Wann eine Feuerungsanlage überprüft werden muss (§§ 25, 27, 28, 30)

Fassung: RIS, Gesamtfassung am 30. Dezember 2026 (Gesetzesnummer 20001217). Dokumentnummern in Klammern.

Zitate (wörtlich, gekürzt mit […]):
* **§ 25 Abs 2** (`LBG40023951`, seit 29. September 2021): „Von einer Überprüfung sind ausgenommen: […]“ mit den vier Fällen der Z 1 bis 4 und dem Schlussteil „Das Vorliegen dieser Ausnahmetatbestände hat die Betreiberin oder der Betreiber den Prüfberechtigten und der Überwachungsstelle nachzuweisen.“
* **§ 25 Abs 4**: „Die erstmalige Überprüfung einer neu errichteten fanggebundenen Anlage ist von der Überwachungsstelle durchführen zu lassen.“
* **§ 26 Abs 1** (`LBG40023952`): „Einzelraumheizgeräte sind von einer oder einem Prüfberechtigten spätestens innerhalb von vier Wochen nach Inbetriebnahme einer erstmaligen Überprüfung zu unterziehen.“
* **§ 27 Abs 1** (`LBG40023953`): „mindestens alle vier Jahre bei Gasfeuerungsanlagen mit einer Nennwärmeleistung unter 26 kW;“, „alle zwei Jahre bei Feuerungsanlagen mit einer Nennwärmeleistung unter 50 kW;“, „jährlich“ ab 50 kW und bei Blockheizkraftwerken. Schlussteil: „Die wiederkehrende Überprüfung kann auch jeweils innerhalb von drei Monaten vor oder innerhalb von einem Monat nach dem sich aus diesem Absatz ergebenden Zeitpunkt erfolgen, ohne dass sich der Termin für die nächste Überprüfung dadurch verschiebt.“
* **§ 28 Abs 1** (`LBG40023954`): „alle drei Jahre bei Feuerungsanlagen und Blockheizkraftwerken mit einer Brennstoffwärmeleistung von 1 MW bis 20 MW;“, „jährlich bei Feuerungsanlagen und Blockheizkraftwerken mit einer Brennstoffwärmeleistung über 20 MW.“ Schlussteil: „Die umfassende Überprüfung kann auch jeweils von drei Monaten vor oder einem Monat innerhalb von drei Monaten nach dem sich aus diesem Absatz ergebenden Zeitpunkt erfolgen […]“.
* **§ 28 Abs 2**: „In den Jahren, in denen eine umfassende Überprüfung durchgeführt wird, entfällt eine einfache Überprüfung nach § 27.“
* **§ 30 Abs 2** (`LBG40023956`): „Die außerordentliche Überprüfung ist von der Behörde mit Bescheid unter Setzung einer acht Wochen nicht überschreitenden Frist anzuordnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Alle Regeln sind in der Fassung des Gesetzes LGBl. Nr. 70/2021 modelliert, laut RIS seit 29. September 2021. Die Fassungen davor lauteten anders: § 25 Abs 2 Z 1 (`LBG40020914`) nahm Anlagen aus, „die nur als Ausfallreserve dienen oder nicht mehr als 250 Stunden pro Jahr betrieben werden“; § 27 Abs 1 Z 1 (`LBG40020916`) verlangte bei Gasfeuerungsanlagen unter 26 kW alle drei Jahre; die Zeitfenster der §§ 27 und 28 waren vom 1. Juli 2019 bis 16. April 2020 (`LBG40020916`, `LBG40020917`) je ein Monat vor oder nach dem Zeitpunkt, vom 17. April 2020 an (`LBG40022285`, `LBG40022286`) ein Monat vor oder drei Monate danach. Funktionen mit einem Datum geben für Sachverhalte vor dem 29. September 2021 `offen` oder `none`. Ohne Datum sind `grundLiegtVor`, `einfacheFaellig`, `erstPrueferStehtNichtImWeg` und `fristZurUeberpruefungZulaessig`: Sie beschreiben nur die geltende Fassung.

Die Unterbrechung und Verlängerung von Fristen im Frühjahr 2020 (COVID-19-VwBG, 1. COVID-19-JuBG) berührt keine dieser Regeln: Das Modell beantwortet keinen Sachverhalt vor dem 29. September 2021.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt: `ris.py judikatur --suchworte "Heizungs- und Klimaanlagengesetz Burgenland Überprüfung Feuerungsanlage" --entscheidungstexte` bei VwGH, VfGH und Landesverwaltungsgerichten sowie `ris.py judikatur "Bgld. HKG" --gericht Lvwg` (jeweils 0 Treffer); die Suche nach dem Titel des Gesetzes beim Abruf vom 28. Dezember 2026 fand auch keinen Rechtssatz. Der Justizbereich ist nicht abgefragt. Dieses Modul trifft keine Rechtsprechungsaussage.

## Wortlautfragen ohne eigenen Rechtssatz

**Nicht als Spannung geführt:**
* **Das Zeitfenster des § 28 Abs 1 ist sprachlich gestört** („von drei Monaten vor oder einem Monat innerhalb von drei Monaten nach“). Ein Tag innerhalb eines Monats vor bis eines Monats nach dem Zeitpunkt liegt in jeder Lesart (auch der des § 27 und der früheren Fassungen) im Fenster, ein Tag außerhalb von drei Monaten vor bis drei Monaten nach in keiner: `umfassendImFenster` sagt dort `ja` bzw. `nein`, dazwischen `offen`.
* **Gasfeuerungsanlagen unter 26 kW** fallen auch unter Z 2 („Feuerungsanlagen mit einer Nennwärmeleistung unter 50 kW“, alle zwei Jahre). Gelesen wird Z 1 als die engere Regel (vier Jahre); sonst hätte sie keinen Anwendungsbereich.
* **‚Soweit … keine umfassende Überprüfung durchzuführen ist‘** (§ 27 Abs 1) und § 28 Abs 2 (in den Jahren mit umfassender Überprüfung ‚entfällt‘ die einfache) werden so gelesen, dass die einfache Überprüfung in den übrigen Jahren auch bei Anlagen ab 1 MW stattfindet.
* **Ein nicht nachgewiesener Ausnahmegrund** führt nicht zu einem sicheren ‚nein‘: Der Nachweis ist gegenüber Prüfberechtigten und Überwachungsstelle zu führen, das Modell sagt `offen`.

* **§ 33 Abs 3 Z 3 spricht von Anlagen, die ‚weniger als 250 Stunden‘ betrieben werden**, § 25 Abs 2 Z 1 von ‚nicht mehr als 250 Stunden‘. Modelliert ist § 25.

## Befunde

* **Die Abstände der einfachen Überprüfung hängen an der Nennwärmeleistung, die der umfassenden an der Brennstoffwärmeleistung.** Zwei verschiedene Größen; beide sind Eingaben in Watt.
* **Bei Gasfeuerungen unter 26 kW seit 29. September 2021 alle vier statt drei Jahre** (`einfachIntervall`; davor `LBG40023129`).
* **Seit 29. September 2021 muss für die Ausnahme als Ausfallreserve beides zutreffen** (nur Reserve und höchstens 250 Stunden), davor genügte nach dem Wortlaut eines.

## Nicht modelliert

* § 25 Abs 3 (Prüfpunkte), Abs 5 bis 8 (Energieberatung, Prüfbericht, Datenbank) außer der Aufbewahrung nach Abs 6; § 26 (Einzelraumheizgeräte) außer der Vierwochenfrist in `erstpruefungRechtzeitig`.
* § 27 Abs 1 Schlussteil zweiter Satz (bestehende Anlagen ohne bisherige Pflicht binnen zwei Jahren), Abs 2 bis 5 (Messverfahren).
* § 28 Abs 3 bis 6 (Messverfahren, Beurteilung, wer die Anlage über 400 kW prüft), § 29 (kontinuierliche Überwachung über 10 MW).
* § 24 (Messöffnungen), § 30 Abs 3, § 31 (Zutritt und Auskunft).

@nicht-modelliert 20001217/p25@LBG40023951/abs2/z1/satz2-3: Nachweise mit technischen Einrichtungen und Vorlage auf Verlangen; der Nachweis ist Eingabe.
@nicht-modelliert 20001217/p25@LBG40023951/abs3: Katalog der Prüfpunkte.
@nicht-modelliert 20001217/p25@LBG40023951/abs4/satz3: Pflicht, Unterlagen vorzulegen, ohne Rechenregel.
@nicht-modelliert 20001217/p25@LBG40023951/abs5: Empfehlung des Prüforgans und Vermerk.
@nicht-modelliert 20001217/p25@LBG40023951/abs6/satz1-2: Erstellung und Aushändigung des Prüfberichts.
@nicht-modelliert 20001217/p25@LBG40023951/abs6/satz4: Vorlage auf Verlangen.
@nicht-modelliert 20001217/p25@LBG40023951/abs7: Erfassung in der Datenbank.
@nicht-modelliert 20001217/p25@LBG40023951/abs8: Liste der Datenbankangaben.
@nicht-modelliert 20001217/p26@LBG40023952/abs2: Umfang der Überprüfung eines Einzelraumheizgeräts (Katalog).
@nicht-modelliert 20001217/p26@LBG40023952/abs3: Sinngemäße Anwendung auf Geräte für mehrere Räume; das Modell unterscheidet diese Geräte nicht.
@nicht-modelliert 20001217/p26@LBG40023952/abs4: Verweis auf § 25 Abs 5 bis 8.
@nicht-modelliert 20001217/p27@LBG40023953/abs1/s1/satz2: Übergangsfrist für bestehende Anlagen; die zwei Jahre ab Inkrafttreten sind abgelaufen.
@nicht-modelliert 20001217/p27@LBG40023953/abs2: Messgrößen.
@nicht-modelliert 20001217/p27@LBG40023953/abs3: Messbedingungen.
@nicht-modelliert 20001217/p27@LBG40023953/abs4: Beurteilung des Messergebnisses gegen Grenzwerte der Verordnung.
@nicht-modelliert 20001217/p27@LBG40023953/abs5: Verweis auf § 25 Abs 5 bis 8.
@nicht-modelliert 20001217/p28@LBG40023954/abs1/z1/s1: Nachweispflicht bei nicht standardisierten Brennstoffen gegen Grenzwerte der Verordnung.
@nicht-modelliert 20001217/p28@LBG40023954/abs3: Messverfahren.
@nicht-modelliert 20001217/p28@LBG40023954/abs4: Beurteilung der Messwerte.
@nicht-modelliert 20001217/p28@LBG40023954/abs5: Wer die Überprüfung über 400 kW durchführt; die Veranlassungspflicht rechnet das Modul `Strafen`.
@nicht-modelliert 20001217/p28@LBG40023954/abs6: Verweis auf § 25 Abs 5 bis 8.
@nicht-modelliert 20001217/p30@LBG40023956/abs1/satz2-3: Teilnahme einer Vertretung der Behörde.
@nicht-modelliert 20001217/p30@LBG40023956/abs2/satz2: Mindestumfang der Überprüfung.
@nicht-modelliert 20001217/p30@LBG40023956/abs3: Verweis auf § 25.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 25, 27, 28, 30 Bgld. HKG | `einfach_vier_jahre_grenze`, `umfassend_grenzen`, `fenster_umfassend`

namespace AustrianLawLean.BgldHKG.Ueberpruefung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Tag, ab dem die Fassung des Gesetzes LGBl. Nr. 70/2021 gilt. -/
def stichtag2021 : Datum := ⟨2021, 9, 29⟩

/-- Art der Anlage nach § 27 Abs 1: Gasfeuerungsanlage, sonstige Feuerungsanlage oder Blockheizkraftwerk. -/
inductive Anlage where
  | gasfeuerung
  | feuerung
  | bhkw
  /-- Einzelraumheizgerät: nur die erstmalige Überprüfung (§ 26 Abs 1 und 3). -/
  | einzelraum
  deriving DecidableEq, Repr

/-- Abstand der wiederkehrenden einfachen Überprüfung. -/
inductive Abstand where
  | jahre (n : Nat)
  /-- Keine wiederkehrende Überprüfung (Einzelraumheizgerät). -/
  | keiner
  /-- Vor dem 29. September 2021. -/
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1 Z 1 bis 3: Abstand der einfachen Überprüfung in Jahren (bei Z 1: höchstens dieser Abstand).
`nennW` ist die Nennwärmeleistung in Watt. Einzelraumheizgeräte haben keinen Abstand (§ 26 Abs 1 und 3); vor dem 29. September 2021 `offen`.
@key 20001217/p27@LBG40023953/abs1/satz2
@key 20001217/p27@LBG40023953/abs1/z1
@key 20001217/p27@LBG40023953/abs1/z2
@key 20001217/p27@LBG40023953/abs1/z3 -/
def einfachIntervall (a : Anlage) (nennW : Nat) (am : Datum) : Abstand :=
  if Datum.lt am stichtag2021 then .offen
  else if a = .einzelraum then .keiner
  else .jahre (
    if a = .bhkw then 1
    else if a = .gasfeuerung && decide (nennW < 26000) then 4
    else if nennW < 50000 then 2
    else 1)

/-- § 28 Abs 1 Z 2 und 3: Abstand der umfassenden Überprüfung in Jahren. `brennW` ist die Brennstoffwärmeleistung in Watt.
`some none` heißt: keine wiederkehrende umfassende Überprüfung; `none`: vor dem 29. September 2021.
@key 20001217/p28@LBG40023954/abs1/z2
@key 20001217/p28@LBG40023954/abs1/z3 -/
def umfassendIntervall (brennW : Nat) (am : Datum) : Option (Option Nat) :=
  if Datum.lt am stichtag2021 then none
  else some (
    if 20000000 < brennW then some 1
    else if 1000000 ≤ brennW then some 3
    else none)

/-- § 28 Abs 1 Z 1: spätestens vier Wochen nach Inbetriebnahme ist statt der einfachen eine umfassende Überprüfung erforderlich für
Feuerungsanlagen bis 400 kW mit nicht standardisierten biogenen Brennstoffen (`biogenNichtStandard`), Feuerungsanlagen über 400 kW
und Blockheizkraftwerke. Einzelraumheizgeräte: `none`; § 26 regelt ihre Erstprüfung eigens (Abs 2, ohne Emissionsmessung), und §§ 28
und 29 gelten nach § 26 Abs 3 nur für Geräte, die mehrere Aufstellungsräume beheizen, was das Modell nicht unterscheidet.
@key 20001217/p28@LBG40023954/abs1/satz1
@key 20001217/p28@LBG40023954/abs1/z1/satz1
@key 20001217/p28@LBG40023954/abs1/z1/lita
@key 20001217/p28@LBG40023954/abs1/z1/litb
@key 20001217/p28@LBG40023954/abs1/z1/litc -/
def erstUmfassend (a : Anlage) (nennW : Nat) (biogenNichtStandard : Bool) (am : Datum) : Option Bool :=
  if Datum.lt am stichtag2021 || decide (a = .einzelraum) then none
  else some (decide (a = .bhkw) || decide (400000 < nennW) || biogenNichtStandard)

/-- § 28 Abs 2 mit § 27 Abs 1: Fällt in diesem Jahr eine einfache Überprüfung an, wenn sie nach dem Abstand fällig wäre?
In einem Jahr mit umfassender Überprüfung entfällt sie.
@key 20001217/p28@LBG40023954/abs2
@key 20001217/p27@LBG40023953/abs1/satz1 -/
def einfacheFaellig (umfassendImJahr einfachNachAbstand : Bool) : Bool :=
  einfachNachAbstand && !umfassendImJahr

/-- § 25 Abs 1, § 26 Abs 1, § 27 Abs 1 und § 28 Abs 1 Z 1: die erstmalige Überprüfung spätestens vier Wochen nach Inbetriebnahme.
Das Gesetz sagt nicht, ob das Ende an einem freien Tag rückt: bis zum 28. Tag `ja`, nach dem verschobenen Tag `nein`, dazwischen
`offen`. Vor dem 29. September 2021 und bei einer Prüfung vor der Inbetriebnahme `offen`.
@key 20001217/p25@LBG40023951/abs1
@key 20001217/p26@LBG40023952/abs1 -/
def erstpruefungRechtzeitig (inbetriebnahme pruefung : Datum) : Wertung :=
  if Datum.lt inbetriebnahme stichtag2021 || Datum.lt pruefung inbetriebnahme then .offen
  else rechtzeitigMitOderOhneVerschiebung (inbetriebnahme.plusTage 28) pruefung

/-- § 25 Abs 4 Satz 1 und 2: Wer darf die erstmalige Überprüfung durchführen? Bei einer neu errichteten fanggebundenen Anlage nur
die Überwachungsstelle, sonst jede prüfberechtigte Person. `true` heißt nur, dass dieser Absatz nicht entgegensteht.
@key 20001217/p25@LBG40023951/abs4/satz1
@key 20001217/p25@LBG40023951/abs4/satz2 -/
def erstPrueferStehtNichtImWeg (neuFanggebunden istUeberwachungsstelle istPruefberechtigt : Bool) : Bool :=
  istPruefberechtigt && (!neuFanggebunden || istUeberwachungsstelle)

/-- § 27 Abs 1 Schlussteil: wiederkehrende einfache Überprüfung von drei Monaten vor bis einem Monat nach dem Zeitpunkt.
@key 20001217/p27@LBG40023953/abs1/s1/satz1 -/
def einfachImFenster (zeitpunkt tag : Datum) : Wertung :=
  if Datum.lt zeitpunkt stichtag2021 || Datum.lt tag stichtag2021 then .offen
  else AustrianLawLean.BgldHKV.Ueberpruefung.wiederkehrendeImFenster zeitpunkt tag

/-- Der Tag `k` Monate vor `e` in beiden Zählweisen am Monatsletzten (früherer und späterer Tag). -/
def monateVor (k : Nat) (e : Datum) : Datum × Datum :=
  let gm := e.jahr * 12 + (e.monat - 1) - k
  let j := gm / 12
  let m := gm % 12 + 1
  let a : Datum := ⟨j, m, min e.tag (Datum.tageImMonat j m)⟩
  (a, if e.tag == Datum.tageImMonat e.jahr e.monat then ⟨j, m, Datum.tageImMonat j m⟩ else a)

/-- Der Tag `k` Monate nach `e` in beiden Zählweisen. -/
def monateNach (k : Nat) (e : Datum) : Datum × Datum :=
  let a := e.plusMonate k
  (a, if e.tag == Datum.tageImMonat e.jahr e.monat then ⟨a.jahr, a.monat, Datum.tageImMonat a.jahr a.monat⟩ else a)

/-- § 28 Abs 1 Schlussteil: wiederkehrende umfassende Überprüfung. Der Satz ist sprachlich gestört (Kopf). Sicher im Fenster: ein
Monat vor bis ein Monat nach dem Zeitpunkt; sicher draußen: mehr als drei Monate davor oder danach; sonst `offen`.
@key 20001217/p28@LBG40023954/abs1/s1 -/
def umfassendImFenster (zeitpunkt tag : Datum) : Wertung :=
  if Datum.lt zeitpunkt stichtag2021 || Datum.lt tag stichtag2021 then .offen
  else if Datum.lt tag (monateVor 3 zeitpunkt).1 then .nein
  else if Datum.lt tag (monateVor 1 zeitpunkt).2 then .offen
  else if Datum.le tag (monateNach 1 zeitpunkt).1 then .ja
  else if rechtzeitigMitOderOhneVerschiebung (monateNach 3 zeitpunkt).2 tag = .nein then .nein
  else .offen

/-- Die vier Gründe des § 25 Abs 2. -/
structure Ausnahmegrund where
  /-- Z 1: Anlage oder BHKW mit dieser Brennstoffwärmeleistung in Watt. -/
  brennW : Nat
  /-- Z 1: die Anlage dient nur als Ausfallreserve. -/
  nurAusfallreserve : Bool
  /-- Z 1: Betriebsstunden pro Jahr. -/
  stundenProJahr : Nat
  /-- Z 2: keine öffentliche Stromversorgung, Anschluss nur mit unverhältnismäßig hohem Aufwand. -/
  isolierteLage : Bool
  /-- Z 3: Warmwasserbereiter. -/
  warmwasserbereiter : Bool
  /-- Z 4: bestehende Anlage, Messöffnung nur mit unverhältnismäßig großem Aufwand einbaubar. -/
  messoeffnungUnverhaeltnismaessig : Bool
  deriving DecidableEq, Repr

/-- § 25 Abs 2 Z 1 bis 4: Liegt ein Grund vor? Z 1 verlangt unter 1 MW, nur Ausfallreserve **und** höchstens 250 Stunden.
@key 20001217/p25@LBG40023951/abs2/satz1
@key 20001217/p25@LBG40023951/abs2/z1/satz1
@key 20001217/p25@LBG40023951/abs2/z2
@key 20001217/p25@LBG40023951/abs2/z3
@key 20001217/p25@LBG40023951/abs2/z4 -/
def grundLiegtVor (g : Ausnahmegrund) : Bool :=
  (decide (g.brennW < 1000000) && g.nurAusfallreserve && decide (g.stundenProJahr ≤ 250))
    || g.isolierteLage || g.warmwasserbereiter || g.messoeffnungUnverhaeltnismaessig

/-- § 25 Abs 2 mit Schlussteil: Ist die Anlage ausgenommen? Ohne Grund `nein`; mit Grund `ja` nur, wenn er nachgewiesen ist,
sonst `offen`. Vor dem 29. September 2021 `offen`.
@key 20001217/p25@LBG40023951/abs2/s1 -/
def ausgenommen (g : Ausnahmegrund) (nachgewiesen : Wertung) (am : Datum) : Wertung :=
  if Datum.lt am stichtag2021 then .offen
  else if grundLiegtVor g then (if nachgewiesen = .ja then .ja else .offen)
  else .nein

/-- § 30 Abs 2: Die Behörde setzt für die außerordentliche Überprüfung eine Frist von höchstens acht Wochen. Bei Gefahr in Verzug
gilt ‚unverzüglich‘ (§ 30 Abs 1); eine längere Frist ist dann unzulässig, eine kürzere nicht schon deshalb zulässig (`offen`).
@key 20001217/p30@LBG40023956/abs1/satz1
@key 20001217/p30@LBG40023956/abs2/satz1 -/
def fristZurUeberpruefungZulaessig (fristTage : Nat) (gefahrInVerzug : Bool) : Wertung :=
  if 56 < fristTage then .nein
  else if gefahrInVerzug then (if fristTage = 0 then .ja else .offen)
  else .ja

/-- § 25 Abs 6 Satz 3: Den Prüfbericht hat die Betreiberin oder der Betreiber bei der Anlage im Prüfbuch für die Dauer des
Betriebs aufzubewahren. Nach dem Ende des Betriebs sagt das Gesetz nichts: `offen`, nicht „darf weg“.
@key 20001217/p25@LBG40023951/abs6/satz3 -/
def pruefberichtAufbewahren (anlageInBetrieb : Bool) : Wertung :=
  if anlageInBetrieb then .ja else .offen

/-! ## Sätze -/

/-- Gasfeuerung unter 26 kW: vier Jahre; ab 26 000 W zwei; ab 50 000 W ein Jahr; BHKW immer jährlich. -/
theorem einfach_vier_jahre_grenze :
    einfachIntervall .gasfeuerung 25999 ⟨2027, 1, 1⟩ = .jahre 4 ∧
    einfachIntervall .gasfeuerung 26000 ⟨2027, 1, 1⟩ = .jahre 2 ∧
    einfachIntervall .feuerung 25999 ⟨2027, 1, 1⟩ = .jahre 2 ∧
    einfachIntervall .feuerung 49999 ⟨2027, 1, 1⟩ = .jahre 2 ∧
    einfachIntervall .feuerung 50000 ⟨2027, 1, 1⟩ = .jahre 1 ∧
    einfachIntervall .bhkw 10000 ⟨2027, 1, 1⟩ = .jahre 1 ∧
    einfachIntervall .einzelraum 8000 ⟨2027, 1, 1⟩ = .keiner ∧
    einfachIntervall .gasfeuerung 25999 ⟨2021, 9, 28⟩ = .offen ∧
    einfachIntervall .gasfeuerung 25999 ⟨2021, 9, 29⟩ = .jahre 4 := by
  decide

/-- Seit dem 29. September 2021 liegt der Abstand zwischen einem und vier Jahren. -/
theorem einfach_zwischen_eins_und_vier (a : Anlage) (w n : Nat) (am : Datum) (h : einfachIntervall a w am = .jahre n) :
    1 ≤ n ∧ n ≤ 4 := by
  unfold einfachIntervall at h
  split at h
  · cases h
  · split at h
    · cases h
    · injection h with h
      subst h
      split
      · omega
      · split
        · omega
        · split <;> omega

/-- Anwendung: eine Gastherme mit 20 kW im Jahr 2027. -/
example : 1 ≤ 4 ∧ 4 ≤ 4 :=
  einfach_zwischen_eins_und_vier .gasfeuerung 20000 4 ⟨2027, 1, 1⟩ (by decide)

/-- Grenzen der umfassenden Überprüfung: unter 1 MW keine, 1 MW bis einschließlich 20 MW alle drei Jahre, darüber jährlich. -/
theorem umfassend_grenzen :
    umfassendIntervall 999999 ⟨2027, 1, 1⟩ = some none ∧
    umfassendIntervall 1000000 ⟨2027, 1, 1⟩ = some (some 3) ∧
    umfassendIntervall 20000000 ⟨2027, 1, 1⟩ = some (some 3) ∧
    umfassendIntervall 20000001 ⟨2027, 1, 1⟩ = some (some 1) ∧
    umfassendIntervall 20000001 ⟨2021, 9, 28⟩ = none := by
  decide

/-- Umfassende Erstprüfung: BHKW, über 400 kW oder nicht standardisierte biogene Brennstoffe; genau 400 kW allein genügt nicht. -/
theorem erst_umfassend_grenzen :
    erstUmfassend .feuerung 400000 false ⟨2027, 1, 1⟩ = some false ∧
    erstUmfassend .feuerung 400001 false ⟨2027, 1, 1⟩ = some true ∧
    erstUmfassend .bhkw 5000 false ⟨2027, 1, 1⟩ = some true ∧
    erstUmfassend .feuerung 30000 true ⟨2027, 1, 1⟩ = some true ∧
    erstUmfassend .feuerung 30000 true ⟨2021, 9, 28⟩ = none ∧
    erstUmfassend .einzelraum 8000 true ⟨2027, 1, 1⟩ = none := by
  decide

/-- In einem Jahr mit umfassender Überprüfung ist nie eine einfache fällig. -/
theorem keine_einfache_im_umfassenden_jahr (b : Bool) : einfacheFaellig true b = false := by
  simp [einfacheFaellig]

example : einfacheFaellig true true = false := keine_einfache_im_umfassenden_jahr true
example : einfacheFaellig false true = true ∧ einfacheFaellig false false = false := by decide

/-- Inbetriebnahme am 8. März 2027: 28 Tage später ist Montag, der 5. April. -/
theorem bgldhkg_erstpruefung_grenze :
    erstpruefungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 5⟩ = .ja ∧
    erstpruefungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 4, 6⟩ = .nein ∧
    erstpruefungRechtzeitig ⟨2027, 3, 8⟩ ⟨2027, 3, 7⟩ = .offen ∧
    erstpruefungRechtzeitig ⟨2021, 9, 28⟩ ⟨2021, 10, 1⟩ = .offen ∧
    erstpruefungRechtzeitig ⟨2021, 9, 29⟩ ⟨2021, 9, 29⟩ = .ja := by
  decide +kernel

/-- Endet die Frist an einem Sonntag (Inbetriebnahme 4. April 2027, 28. Tag 2. Mai), ist der Montag danach `offen`. -/
example : erstpruefungRechtzeitig ⟨2027, 4, 4⟩ ⟨2027, 5, 2⟩ = .ja ∧ erstpruefungRechtzeitig ⟨2027, 4, 4⟩ ⟨2027, 5, 3⟩ = .offen ∧
    erstpruefungRechtzeitig ⟨2027, 4, 4⟩ ⟨2027, 5, 4⟩ = .nein := by decide +kernel

theorem erstpruefer_fanggebunden :
    erstPrueferStehtNichtImWeg true false true = false ∧
    erstPrueferStehtNichtImWeg true true true = true ∧
    erstPrueferStehtNichtImWeg false false true = true ∧
    erstPrueferStehtNichtImWeg false true false = false := by
  decide

/-- § 28: Zeitpunkt 15. Juni 2027. Innerhalb eines Monats sicher, außerhalb von drei Monaten sicher nicht, dazwischen offen. -/
theorem fenster_umfassend :
    umfassendImFenster ⟨2027, 6, 15⟩ ⟨2027, 3, 14⟩ = .nein ∧
    umfassendImFenster ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = .offen ∧
    umfassendImFenster ⟨2027, 6, 15⟩ ⟨2027, 5, 14⟩ = .offen ∧
    umfassendImFenster ⟨2027, 6, 15⟩ ⟨2027, 5, 15⟩ = .ja ∧
    umfassendImFenster ⟨2027, 6, 15⟩ ⟨2027, 7, 15⟩ = .ja ∧
    umfassendImFenster ⟨2027, 6, 15⟩ ⟨2027, 7, 16⟩ = .offen ∧
    umfassendImFenster ⟨2027, 6, 15⟩ ⟨2027, 9, 15⟩ = .offen ∧
    umfassendImFenster ⟨2027, 6, 15⟩ ⟨2027, 9, 16⟩ = .nein ∧
    umfassendImFenster ⟨2021, 9, 28⟩ ⟨2021, 9, 28⟩ = .offen := by
  decide +kernel

/-- § 27: dasselbe Datum, aber das Fenster ist klar (drei Monate davor, ein Monat danach). -/
theorem fenster_einfach :
    einfachImFenster ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    einfachImFenster ⟨2027, 6, 15⟩ ⟨2027, 3, 14⟩ = .nein ∧
    einfachImFenster ⟨2027, 6, 15⟩ ⟨2027, 7, 15⟩ = .ja ∧
    einfachImFenster ⟨2027, 6, 15⟩ ⟨2027, 7, 16⟩ = .nein ∧
    einfachImFenster ⟨2021, 9, 28⟩ ⟨2021, 9, 28⟩ = .offen ∧
    einfachImFenster ⟨2021, 11, 15⟩ ⟨2021, 8, 20⟩ = .offen ∧
    umfassendImFenster ⟨2021, 11, 15⟩ ⟨2021, 9, 28⟩ = .offen := by
  decide +kernel

/-- Ausfallreserve unter 1 MW mit 250 Stunden. -/
def musterReserve : Ausnahmegrund := ⟨999999, true, 250, false, false, false⟩

/-- Die Grenzen der Z 1: 251 Stunden, 1 MW oder keine reine Reserve schaden; Nachweis fehlt: `offen`. -/
theorem bgldhkg_ausnahme_grenzen :
    ausgenommen musterReserve .ja ⟨2027, 1, 1⟩ = .ja ∧
    ausgenommen musterReserve .offen ⟨2027, 1, 1⟩ = .offen ∧
    ausgenommen musterReserve .nein ⟨2027, 1, 1⟩ = .offen ∧
    ausgenommen { musterReserve with stundenProJahr := 251 } .ja ⟨2027, 1, 1⟩ = .nein ∧
    ausgenommen { musterReserve with brennW := 1000000 } .ja ⟨2027, 1, 1⟩ = .nein ∧
    ausgenommen { musterReserve with nurAusfallreserve := false } .ja ⟨2027, 1, 1⟩ = .nein ∧
    ausgenommen ⟨2000000, false, 8000, true, false, false⟩ .ja ⟨2027, 1, 1⟩ = .ja ∧
    ausgenommen ⟨2000000, false, 8000, false, true, false⟩ .ja ⟨2027, 1, 1⟩ = .ja ∧
    ausgenommen ⟨2000000, false, 8000, false, false, true⟩ .ja ⟨2027, 1, 1⟩ = .ja ∧
    ausgenommen musterReserve .ja ⟨2021, 9, 28⟩ = .offen := by
  decide

/-- Solange die Anlage in Betrieb ist, ist der Prüfbericht aufzubewahren; danach sagt das Gesetz nichts. -/
theorem pruefbericht_solange_betrieb : pruefberichtAufbewahren true = .ja ∧ pruefberichtAufbewahren false = .offen := by
  decide

/-- Die Frist zur außerordentlichen Überprüfung: höchstens 56 Tage. -/
theorem ausserordentlich_grenze :
    fristZurUeberpruefungZulaessig 56 false = .ja ∧ fristZurUeberpruefungZulaessig 57 false = .nein ∧
    fristZurUeberpruefungZulaessig 0 true = .ja ∧ fristZurUeberpruefungZulaessig 14 true = .offen ∧
    fristZurUeberpruefungZulaessig 57 true = .nein := by
  decide

end AustrianLawLean.BgldHKG.Ueberpruefung
