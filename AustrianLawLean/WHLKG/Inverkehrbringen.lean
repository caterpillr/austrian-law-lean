import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Inverkehrbringen von Kleinfeuerungen

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000505): § 4 (`LWI40010905`), § 5 (`LWI40010906`),
§ 6 (`LWI40010907`), § 7 (`LWI40012084`, seit 19. Dezember 2017), § 10 (`LWI40010911`), § 11 (`LWI40012086`), § 11d
(`LWI40012099`), § 11f (`LWI40012101`).

Zitate (wörtlich, gekürzt mit […]):
* **§ 4** (`LWI40010905`): „Kleinfeuerungen dürfen unter den Prüfbedingungen des § 6 bei bestimmungsgemäßem Betrieb folgende
  Emissionsgrenzwerte nicht überschreiten“
* **§ 4 Z 2, Fußnote** (`LWI40010905`): „Bei Teillastbetrieb mit 30 % der Nennwärmeleistung kann der Grenzwert um 50 %
  überschritten werden.“
* **§ 4 Z 4, Fußnote zum NOx-Grenzwert** (`LWI40010905`, gekürzt): „[…] für Durchlauferhitzer, Vorratswasserheizer und
  Raumheizgeräte mit atmosphärischem Brenner um höchstens 100 % überschritten werden.“
* **§ 5** (`LWI40010906`): „Kleinfeuerungen dürfen unter den Prüfbedingungen des § 6 bei bestimmungsgemäßem Betrieb sowohl mit
  Nennlast als auch unter Teillast folgende Wirkungsgrade nicht unterschreiten“
* **§ 6 Abs 2** (`LWI40010907`): „Das Einhalten der Emissionsgrenzwerte für feste und flüssige Brennstoffe muss bei Nennlast und
  bei kleinster vom Hersteller angegebener Teillast des Wärmeleistungsbereiches nachgewiesen werden. Bei handbeschickten
  Kleinfeuerungen mit einer Nennwärmeleistung unter 8 kW ist der Nachweis nur bei Nennlast zu erbringen.“
* **§ 6 Abs 4** (`LWI40010907`, gekürzt): „[…] um 0,06 mg/MJ höher anzusetzen, jedoch höchstens mit 130 mg/MJ. […]“
* **§ 7 Abs 2** (`LWI40012084`): „Für Zentralheizgeräte, Niedertemperatur-Zentralheizgeräte und Brennwertgeräte mit flüssigen und
  gasförmigen Brennstoffen und einer Nennwärmeleistung von 4 bis 400 kW ist der Nachweis der Einhaltung der Wirkungsgrade durch
  einen Konformitätsnachweis (§ 9) und das CE-Kennzeichen (§ 11c) zu erbringen.“
* **§ 11f Abs 2** (`LWI40012101`, gekürzt): „Lieferantinnen bzw. Lieferanten haben die technische Dokumentation im Sinne des
  Abs. 1 über eine Zeitspanne von fünf Jahren nach der Herstellung der letzten Kleinfeuerung für eine Überprüfung zur Einsicht
  bereit zu halten. […]“
* **§ 11d Abs 4** (`LWI40012099`, gekürzt): „[…] zehn Jahre nach Herstellung des letzten Exemplars dieses Produkts für die
  Behörde zur Einsicht bereithalten. Die Unterlagen sind innerhalb von zehn Tagen nach Aufforderung durch die Behörde
  vorzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Unionsrecht (Ökodesign)

Für viele der Geräte, für die die §§ 4 und 5 Werte nennen, gibt es Durchführungsmaßnahmen zur Richtlinie 2009/125/EG, die nach § 11b
ergänzende Rechtsvorschriften zum Gesetz sind (am Text der EU-Fassung in CELLAR gelesen, 31. Dezember 2026):

* Verordnung (EU) 2015/1185: Festbrennstoff-Einzelraumheizgeräte bis 50 kW (nicht für nicht-holzartige Biomasse); Anforderungen ab
  1. Jänner 2022 (Art 1 und 3).
* Verordnung (EU) 2015/1189: Festbrennstoffkessel bis 500 kW; Anforderungen ab 1. Jänner 2020 (Art 1 und 3).
* Verordnung (EU) Nr. 813/2013: Raum- und Kombiheizgeräte bis 400 kW, ohne Festbrennstoffe; Zeitplan ab 26. September 2015 (Art 1
  und 3).
* Verordnung (EU) Nr. 814/2013: Warmwasserbereiter und Warmwasserspeicher; Zeitplan ab 26. September 2015 (Art 1 und 3).

Art 6 der Richtlinie 2009/125/EG: Die Mitgliedstaaten dürfen das Inverkehrbringen eines Produkts, das der Durchführungsmaßnahme
entspricht und die CE-Kennzeichnung trägt, nicht unter Berufung auf Ökodesign-Anforderungen zu Parametern behindern, die die Maßnahme
erfasst. Ob die Werte der §§ 4 und 5 für solche Geräte daneben gelten, prüft das Modell nicht.

## Geltungsbeginn

§§ 4 bis 6 und 10 gelten in der modellierten Fassung seit dem 5. Juni 2016, §§ 7, 11, 11d und 11f seit dem 19. Dezember 2017. Die
Funktionen mit einem `stichtag` (Tag des Inverkehrbringens) geben für frühere Tage `offen`.

## Annahmen und Lesarten

* Die Wassertemperaturen der Tabelle zu § 5 Z 5 sind Prüfbedingungen und nicht Eingabe. Ein Brennwertgerät für flüssige
  Brennstoffe ist nach der Fußnote als `niedertemperatur` einzugeben.
* Die Vorlagefrist des § 11d Abs 4 wird nach § 33 Abs 2 AVG und Art 5 EuFrÜb verschoben (`antragsfristAnhaengig`).

* Nennwärmeleistungen in Zehntel kW (`p`), Wirkungsgrade in Zehntel Prozent, Messwerte in Zehntel mg/MJ.
* Ein Wirkungsgrad mit Logarithmus wird ohne Rundung verglichen: `a + b · log10(Pn) ≤ η` gilt genau dann, wenn
  `p^b ≤ 10^(η + b − a)` (alle Größen in Zehnteln); die Rechnung ist damit exakt.
* **Lesart:** Bei Zentralheizgeräten für flüssige und gasförmige Brennstoffe steht in der Tabelle „>“, im Einleitungssatz
  „nicht unterschreiten“. Trifft der Wirkungsgrad den Grenzwert genau, ist das Ergebnis offen.
* **Lesart:** „höchstens mit 130 mg/MJ“ (§ 6 Abs 4) deckelt den angehobenen Grenzwert, nicht nur die Anhebung.
* **Lesart:** Die 50 % Überschreitung bei Teillast (§ 4 Z 2) gilt für den Teillastnachweis; bei Holzpellets unter 8 kW, deren
  Nachweis bei 2,5 kW erfolgt (§ 6 Abs 3 Z 1), ist sie nicht eigens geprüft.
* Erfasst eine unionsrechtliche Durchführungsmaßnahme nach § 11b das Gerät, entscheidet das Modell die Werte der §§ 4 und 5
  nicht (`unionsrecht`): Wie diese zu den §§ 4 und 5 stehen, ist hier nicht geprüft.

## Rechtsprechung

Zum Gesetz ist im RIS kein Rechtssatz verzeichnet (Suche des Titels bei VwGH, LVwG und VfGH, Stand 29. Dezember 2026). Dieses
Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Ein größerer Kessel darf schlechter sein.** Ein handbeschickter Festbrennstoffkessel mit 200 kW braucht mehr als 89,0 %
  (die Formel gibt rund 89,02 %), ein Kessel mit 200,1 kW nur 89,0 % (`sprung_bei_200kw`).
* **Bei 12 kW springt der Grenzwert beim Durchlauferhitzer.** Bis 12 kW genügen 83,0 %, knapp darüber nicht mehr
  (`durchlauf_sprung_bei_12kw`).
* **Bei ortsfest gesetzten Öfen verlangt § 11 Abs 2 den Pufferspeicherhinweis auf dem Typenschild nicht**, § 6 Abs 3 Z 2
  schreibt ihn aber auf dem Typenschild vor, wenn der Teillastnachweis nicht gelingt. In diesem Fall ist das Typenschild offen
  (`ofen_typenschild_offen`).

## Nicht modelliert

* §§ 1 und 2 (Gegenstand, Begriffe; die Einordnung des Geräts ist Eingabe), insbesondere § 1 Abs 2: am 5. Juni 2016 schon
  gesetzte Kachelöfen sind ausgenommen und vom Aufrufer auszuscheiden, § 3 Abs 2 (Unterlagen und Auskünfte), § 6 Abs 1, 3
  Z 2 und 3 (Prüfverfahren, Messzeiten) und Abs 5 (Prüfgase), § 8 (Gleichhaltung fremder Prüfberichte), § 9 (Verfahren der
  Baumusterprüfung), § 10 Abs 1 Z 1 bis 5 und Abs 2, § 11 Abs 1 Z 1 bis 9 (Angaben).
* §§ 11a bis 11c, 11e, § 11f Abs 1 und 3 bis 9 und §§ 11g bis 11i (Unionsrecht: CE-Kennzeichnung, Etiketten, Marktaufsicht).
* § 11d Abs 1 bis 3 und 5.
* Die Strafen (§ 34) stehen in `AustrianLawLean.WHLKG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4 bis 7, 10, 11, 11d Abs 4 und 11f Abs 2 WHLKG 2015 | `sprung_bei_200kw`, `durchlauf_sprung_bei_12kw`, `wirkung_mehr_genuegt`

namespace AustrianLawLean.WHLKG.Inverkehrbringen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfristAnhaengig)

/-- Seit diesem Tag gelten §§ 4 bis 6 (Kundmachung des Gesetzes in der Fassung `LWI40010905`). -/
def beginnAnforderungen : Datum := ⟨2016, 6, 5⟩

/-- Seit diesem Tag gelten §§ 7, 11, 11d und 11f in der modellierten Fassung. -/
def beginnFassung2017 : Datum := ⟨2017, 12, 19⟩

/-- Art des Heizgeräts nach der Bauweise. -/
inductive Bauart where
  | raumheizgeraet
  | zentralheizgeraet
  deriving DecidableEq, Repr

/-- § 4: die Spalten der vier Tabellen der Emissionsgrenzwerte. -/
inductive Klasse where
  /-- Z 1, Holzbrennstoffe, händisch beschickt. -/
  | holzHand (b : Bauart)
  /-- Z 1, sonstige standardisierte biogene Brennstoffe; `ab50` = ab 50 kW Nennwärmeleistung. -/
  | biogenHand (ab50 : Bool)
  /-- Z 1, fossile Brennstoffe. -/
  | fossilHand (ab50 : Bool)
  /-- Z 2, Holzpellets, automatisch beschickt. -/
  | pellets (b : Bauart)
  /-- Z 2, sonstige Holzbrennstoffe. -/
  | holzAuto
  /-- Z 2, sonstige standardisierte biogene Brennstoffe. -/
  | biogenAuto
  /-- Z 3, flüssige standardisierte biogene Brennstoffe. -/
  | oelBiogen
  /-- Z 3, flüssige fossile Brennstoffe. -/
  | oelFossil
  /-- Z 4, Erdgas oder Flüssiggas; `geblaese` = Gebläsebrenner, sonst atmosphärischer Brenner. -/
  | gas (fluessig geblaese : Bool)
  deriving DecidableEq, Repr

/-- Emissionsgrößen der Tabellen. -/
inductive Parameter where
  | co | nox | ogc | staub | russzahl
  deriving DecidableEq, Repr

/-- Betriebspunkt des Nachweises. -/
inductive Last where
  | nenn
  | teil
  deriving DecidableEq, Repr

/-- § 4: der Grenzwert der Tabelle in mg/MJ (bei der Rußzahl als Zahl); `none` = die Tabelle nennt für diese Spalte keinen. -/
def tabelle (k : Klasse) (g : Parameter) : Option Nat :=
  match k, g with
  | .holzHand .raumheizgeraet, .co => some 1100
  | .holzHand .zentralheizgeraet, .co => some 500
  | .holzHand .raumheizgeraet, .nox => some 150
  | .holzHand .zentralheizgeraet, .nox => some 100
  | .holzHand .raumheizgeraet, .ogc => some 50
  | .holzHand .zentralheizgeraet, .ogc => some 30
  | .holzHand .raumheizgeraet, .staub => some 35
  | .holzHand .zentralheizgeraet, .staub => some 30
  | .biogenHand false, .co => some 1100
  | .biogenHand true, .co => some 500
  | .biogenHand _, .nox => some 300
  | .biogenHand false, .ogc => some 50
  | .biogenHand true, .ogc => some 30
  | .biogenHand _, .staub => some 35
  | .fossilHand false, .co => some 1100
  | .fossilHand true, .co => some 500
  | .fossilHand _, .nox => some 100
  | .fossilHand false, .ogc => some 80
  | .fossilHand true, .ogc => some 30
  | .fossilHand _, .staub => some 35
  | .pellets .raumheizgeraet, .co => some 500
  | .pellets .zentralheizgeraet, .co => some 250
  | .pellets _, .nox => some 100
  | .pellets .raumheizgeraet, .ogc => some 30
  | .pellets .zentralheizgeraet, .ogc => some 20
  | .pellets .raumheizgeraet, .staub => some 25
  | .pellets .zentralheizgeraet, .staub => some 20
  | .holzAuto, .co => some 250
  | .holzAuto, .nox => some 100
  | .holzAuto, .ogc => some 30
  | .holzAuto, .staub => some 30
  | .biogenAuto, .co => some 500
  | .biogenAuto, .nox => some 300
  | .biogenAuto, .ogc => some 20
  | .biogenAuto, .staub => some 35
  | .oelBiogen, .co => some 20
  | .oelFossil, .co => some 20
  | .oelBiogen, .nox => some 120
  | .oelFossil, .nox => some 35
  | .oelBiogen, .ogc => some 6
  | .oelFossil, .ogc => some 6
  | .oelBiogen, .russzahl => some 1
  | .oelFossil, .russzahl => some 1
  | .gas false _, .co => some 20
  | .gas true false, .co => some 35
  | .gas true true, .co => some 20
  | .gas false _, .nox => some 30
  | .gas true _, .nox => some 40
  | _, _ => none

/-- Geräte mit fester Brennstoffzufuhr von Hand. -/
def Klasse.handbeschickt : Klasse → Bool
  | .holzHand _ | .biogenHand _ | .fossilHand _ => true
  | _ => false

/-- Geräte mit automatischer Beschickung mit festen Brennstoffen (Z 2). -/
def Klasse.automatisch : Klasse → Bool
  | .pellets _ | .holzAuto | .biogenAuto => true
  | _ => false

/-- Passt die Spalte „unter/ab 50 kW“ zur Leistung `p` (Zehntel kW)? Für die übrigen Klassen immer. -/
def Klasse.passtZurLeistung (k : Klasse) (p : Nat) : Bool :=
  match k with
  | .biogenHand ab50 | .fossilHand ab50 => ab50 == decide (500 ≤ p)
  | _ => true

/-- § 6 Abs 3 Z 3 nennt nur Zentralheizgeräte: die Pufferspeicherausnahme gilt nicht für Pellets-Raumheizgeräte. -/
def Klasse.pufferAusnahmeMoeglich : Klasse → Bool
  | .pellets .zentralheizgeraet | .holzAuto | .biogenAuto => true
  | _ => false

/-- § 6 Abs 2 und 3: Muss dieser Wert an diesem Betriebspunkt nachgewiesen werden? `p` = Nennwärmeleistung in Zehntel kW. Bei
Nennlast immer; bei Teillast nie für Gas (Lesart: § 6 beschreibt dafür keinen Nachweis; §§ 4 und 5 gelten trotzdem), bei handbeschickten Geräten unter 8 kW nie, sonst bei festen Brennstoffen nur CO und OGC
(§ 6 Abs 3 Z 2 lit b und Z 3) und bei flüssigen alle Werte. Ein automatisch beschicktes Zentralheizgerät unter 10 kW in
Kombination mit einem Pufferspeicher (`mitPuffer`) ist nur bei Nennlast nachzuweisen (§ 6 Abs 3 Z 3). -/
def nachzuweisen (k : Klasse) (g : Parameter) (l : Last) (p : Nat) (mitPuffer : Bool) : Bool :=
  match l with
  | .nenn => true
  | .teil =>
    match k with
    | .gas _ _ => false
    | .oelBiogen | .oelFossil => true
    | _ => !(k.handbeschickt && p < 80) && !(k.pufferAusnahmeMoeglich && mitPuffer && decide (p < 100)) && (g == .co || g == .ogc)

/-- Die Zusätze zu einem Messwert: Gerät mit atmosphärischem Brenner, für das die Fußnote zu Z 4 gilt (Durchlauferhitzer,
Vorratswasserheizer, Raumheizgerät), und der Stickstoffgehalt des Heizöls in mg/kg (§ 6 Abs 4). -/
structure Zusatz where
  fussnoteNOx : Bool
  stickstoff : Nat
  /-- § 6 Abs 3 Z 3: Zentralheizgerät in Kombination mit einem Pufferspeicher. -/
  zentralMitPuffer : Bool
  deriving DecidableEq, Repr

/-- § 4 Z 3 mit § 6 Abs 4: der NOx-Grenzwert für Heizöl in Hundertstel mg/MJ. Der Tabellenwert bezieht sich auf 140 mg Stickstoff
je kg; je 1 mg mehr oder weniger ändert er sich um 0,06 mg/MJ, nach oben bis höchstens 130 mg/MJ.
@key 20000505/p6/abs4 -/
def noxOelHundertstel (tabellenwert stickstoff : Nat) : Nat :=
  min (tabellenwert * 100 + 6 * stickstoff - 840) 13000

/-- § 4: der für den Nachweis maßgebliche Grenzwert in Hundertstel mg/MJ (bei der Rußzahl Hundertstel); `none` = keiner.
Automatisch beschickte Festbrennstoffgeräte dürfen beim Teillastnachweis den CO-Wert um 50 % überschreiten, Durchlauferhitzer,
Vorratswasserheizer und Raumheizgeräte mit atmosphärischem Gasbrenner den NOx-Wert um 100 %.
@key 20000505/p4 -/
def grenzeHundertstel (k : Klasse) (g : Parameter) (l : Last) (z : Zusatz) : Option Nat :=
  (tabelle k g).map fun w =>
    match k, g, l with
    | .pellets .raumheizgeraet, .co, .teil => w * 150
    | .pellets .zentralheizgeraet, .co, .teil => w * 150
    | .holzAuto, .co, .teil => w * 150
    | .biogenAuto, .co, .teil => w * 150
    | .oelBiogen, .nox, _ => noxOelHundertstel w z.stickstoff
    | .oelFossil, .nox, _ => noxOelHundertstel w z.stickstoff
    | .gas _ false, .nox, _ => if z.fussnoteNOx then w * 200 else w * 100
    | _, _, _ => w * 100

/-- Ergebnis eines Emissionsnachweises. -/
inductive Urteil where
  | eingehalten
  | ueberschritten
  /-- Die Tabelle nennt keinen Wert, oder an diesem Betriebspunkt ist keiner nachzuweisen. -/
  | keinWert
  /-- Die Nennwärmeleistung liegt über 400 kW: keine Kleinfeuerung (§ 2 Abs 1 Z 33). -/
  | keineKleinfeuerung
  /-- Eine Durchführungsmaßnahme nach § 11b erfasst das Gerät; das Modell entscheidet nicht. -/
  | unionsrecht
  | offen
  deriving DecidableEq, Repr

/-- Holzpellets unter 8 kW werden bei 2,5 kW statt bei 30 % gemessen (§ 6 Abs 3 Z 1); ob dort der Zuschlag von 50 % gilt, ist
offen. -/
def zuschlagOffen (k : Klasse) (g : Parameter) (l : Last) (p : Nat) : Bool :=
  match k with
  | .pellets _ => l == .teil && g == .co && decide (p < 80)
  | _ => false

/-- § 3 Abs 1 mit § 4: ein Messwert (Zehntel mg/MJ) am Betriebspunkt `l` für ein Gerät mit `p` Zehntel kW, in Verkehr gebracht
am `stichtag`. `union` = eine Durchführungsmaßnahme nach § 11b erfasst das Gerät.
@key 20000505/p3/abs1
@nicht-modelliert 20000505/p3/abs2: Vorlage von Unterlagen und Auskünften auf Verlangen, ohne Frist und Betrag -/
def emission (stichtag : Datum) (union : Wertung) (k : Klasse) (g : Parameter) (l : Last) (p : Nat) (z : Zusatz)
    (messwert : Nat) : Urteil :=
  if 4000 < p then .keineKleinfeuerung
  else if !k.passtZurLeistung p then .offen
  else if Datum.lt stichtag beginnAnforderungen then .offen
  else match union with
    | .ja => .unionsrecht
    | .offen => .offen
    | .nein =>
      if !nachzuweisen k g l p z.zentralMitPuffer then .keinWert
      else match grenzeHundertstel k g l z with
        | none => .keinWert
        | some grenze =>
          if messwert * 10 ≤ grenze then
            (if zuschlagOffen k g l p && decide ((tabelle k g).getD 0 * 100 < messwert * 10) then .offen else .eingehalten)
          else .ueberschritten

/-- Vorgabe für Beispiele: kein atmosphärisches Gerät der Fußnote, 140 mg Stickstoff je kg. -/
def musterZusatz : Zusatz := ⟨false, 140, false⟩

/-- Die Fassung nach dem 5. Juni 2016. -/
def musterTag : Datum := ⟨2026, 12, 29⟩

/-- Holz-Raumheizgerät: CO 1100 mg/MJ sind eingehalten, 1100,1 nicht. -/
theorem co_grenze_holz_raum :
    emission musterTag .nein (.holzHand .raumheizgeraet) .co .nenn 90 musterZusatz 11000 = .eingehalten ∧
    emission musterTag .nein (.holzHand .raumheizgeraet) .co .nenn 90 musterZusatz 11001 = .ueberschritten := by
  decide

/-- Widerspricht die Spalte der Leistung, bleibt es offen; 49,9 kW gehören zur Spalte unter 50 kW, 50 kW nicht. -/
theorem spalte_50kw :
    emission musterTag .nein (.fossilHand false) .co .nenn 499 musterZusatz 11000 = .eingehalten ∧
    emission musterTag .nein (.fossilHand false) .co .nenn 500 musterZusatz 11000 = .offen ∧
    emission musterTag .nein (.fossilHand true) .co .nenn 500 musterZusatz 5000 = .eingehalten ∧
    emission musterTag .nein (.fossilHand true) .co .nenn 499 musterZusatz 5000 = .offen := by
  decide

/-- Pellets-Zentralheizgerät: bei Teillast 375 statt 250 mg/MJ CO, Staub ist bei Teillast nicht nachzuweisen. -/
theorem teillast_pellets :
    emission musterTag .nein (.pellets .zentralheizgeraet) .co .teil 150 musterZusatz 3750 = .eingehalten ∧
    emission musterTag .nein (.pellets .zentralheizgeraet) .co .teil 150 musterZusatz 3751 = .ueberschritten ∧
    emission musterTag .nein (.pellets .zentralheizgeraet) .co .nenn 150 musterZusatz 2501 = .ueberschritten ∧
    emission musterTag .nein (.pellets .zentralheizgeraet) .staub .teil 150 musterZusatz 9999 = .keinWert := by
  decide

/-- Handbeschickte Geräte unter 8 kW: kein Teillastnachweis; ab 8 kW schon. -/
theorem teillast_hand_8kw :
    emission musterTag .nein (.holzHand .zentralheizgeraet) .co .teil 79 musterZusatz 99999 = .keinWert ∧
    emission musterTag .nein (.holzHand .zentralheizgeraet) .co .teil 80 musterZusatz 99999 = .ueberschritten := by
  decide

/-- Atmosphärischer Brenner mit Fußnote: 60 mg/MJ NOx bei Erdgas, ohne sie 30. -/
theorem nox_atmosphaerisch :
    emission musterTag .nein (.gas false false) .nox .nenn 180 ⟨true, 140, false⟩ 600 = .eingehalten ∧
    emission musterTag .nein (.gas false false) .nox .nenn 180 ⟨true, 140, false⟩ 601 = .ueberschritten ∧
    emission musterTag .nein (.gas false false) .nox .nenn 180 musterZusatz 301 = .ueberschritten ∧
    emission musterTag .nein (.gas false true) .nox .nenn 180 ⟨true, 140, false⟩ 301 = .ueberschritten := by
  decide

/-- Heizöl mit 240 mg Stickstoff je kg: der fossile Grenzwert steigt von 35 auf 41 mg/MJ. -/
theorem nox_stickstoff :
    noxOelHundertstel 35 140 = 3500 ∧ noxOelHundertstel 35 240 = 4100 ∧ noxOelHundertstel 35 40 = 2900 := by
  decide

example : emission musterTag .nein .oelFossil .nox .nenn 180 ⟨false, 240, false⟩ 410 = .eingehalten := by decide

/-- Der Deckel von 130 mg/MJ: beim biogenen Heizöl ab rund 307 mg Stickstoff je kg. -/
theorem nox_deckel :
    noxOelHundertstel 120 306 = 12996 ∧ noxOelHundertstel 120 307 = 13000 ∧ noxOelHundertstel 120 5000 = 13000 := by
  decide

/-- Der Deckel gilt für jeden Stickstoffgehalt und jeden Tabellenwert. -/
theorem nox_hoechstens_130 (w n : Nat) : noxOelHundertstel w n ≤ 13000 := Nat.min_le_right _ _

/-- Nach der Gegenlesart (Deckel nur auf die Anhebung) wären es bei 2 000 mg Stickstoff 146,6 statt 130 mg/MJ. -/
example : noxOelHundertstel 35 2000 = 13000 ∧ 35 * 100 + min (6 * 2000 - 840) 13000 = 14660 := by decide

example : noxOelHundertstel 120 1000000 ≤ 13000 := nox_hoechstens_130 _ _

/-- Mehr Stickstoff senkt den Grenzwert nie. -/
theorem nox_monoton (w n m : Nat) (h : n ≤ m) : noxOelHundertstel w n ≤ noxOelHundertstel w m := by
  unfold noxOelHundertstel
  omega

example : noxOelHundertstel 35 140 ≤ noxOelHundertstel 35 200 := nox_monoton _ _ _ (by decide)

/-- Vor der Fassung, über 400 kW und mit Durchführungsmaßnahme. -/
theorem emission_ausnahmen :
    emission ⟨2016, 6, 4⟩ .nein .holzAuto .co .nenn 100 musterZusatz 1 = .offen ∧
    emission ⟨2016, 6, 5⟩ .nein .holzAuto .co .nenn 100 musterZusatz 1 = .eingehalten ∧
    emission musterTag .nein .holzAuto .co .nenn 4000 musterZusatz 1 = .eingehalten ∧
    emission musterTag .nein .holzAuto .co .nenn 4001 musterZusatz 1 = .keineKleinfeuerung ∧
    emission musterTag .ja .holzAuto .co .nenn 100 musterZusatz 99999 = .unionsrecht ∧
    emission musterTag .offen .holzAuto .co .nenn 100 musterZusatz 1 = .offen := by
  decide

/-- Zentralheizgerät unter 10 kW mit Pufferspeicher: kein Teillastnachweis; mit 10 kW schon. -/
theorem teillast_puffer_10kw :
    emission musterTag .nein (.pellets .zentralheizgeraet) .co .teil 99 ⟨false, 140, true⟩ 99999 = .keinWert ∧
    emission musterTag .nein (.pellets .zentralheizgeraet) .co .teil 100 ⟨false, 140, true⟩ 99999 = .ueberschritten := by
  decide

/-- Pellets unter 8 kW: zwischen Tabellenwert und dem Anderthalbfachen offen. -/
theorem pellets_klein_zuschlag_offen :
    emission musterTag .nein (.pellets .zentralheizgeraet) .co .teil 60 musterZusatz 2500 = .eingehalten ∧
    emission musterTag .nein (.pellets .zentralheizgeraet) .co .teil 60 musterZusatz 2501 = .offen ∧
    emission musterTag .nein (.pellets .zentralheizgeraet) .co .teil 60 musterZusatz 3751 = .ueberschritten := by
  decide

/-! ## Der Teillastnachweis (§ 6 Abs 3 Z 1) -/

/-- Die Wärmeleistung, bei der der Teillastnachweis zu erbringen ist, in Watt. -/
inductive Teillastpunkt where
  | hoechstens (watt : Nat)
  | genau (watt : Nat)
  | nichtNachzuweisen
  | herstellerangabe
  deriving DecidableEq, Repr

/-- § 6 Abs 3 Z 1 (nur feste Brennstoffe; sonst zählt die kleinste vom Hersteller angegebene Teillast): höchstens 50 % (von Hand)
oder 30 % (automatisch) der Nennwärmeleistung, bei Holzpellets unter 8 kW bei 2,5 kW. `p` in Zehntel kW. Für flüssige Brennstoffe
`herstellerangabe`, für Gas und handbeschickte Geräte unter 8 kW `nichtNachzuweisen`.
@key 20000505/p6/abs2
@key 20000505/p6/abs3/z1
@nicht-modelliert 20000505/p6/abs3/satz1: Einleitung der Aufzählung für feste Brennstoffe
@nicht-modelliert 20000505/p6/abs1: Prüfverfahren nach den Regeln der Technik
@nicht-modelliert 20000505/p6/abs3/z2: Ablauf der Abbrandperioden und Messzeiten (nur der Teillastnachweis in `nachzuweisen`)
@nicht-modelliert 20000505/p6/abs3/z3: Messzeiten und Staubmittel bei automatischer Beschickung; die Pufferspeicherausnahme für die Emissionen und der Teillastnachweis stehen in `nachzuweisen`; die Ausnahme für die Wirkungsgrade und die Angabe auf Typenschild und Dokumentation (letzter Satz) fehlen
@nicht-modelliert 20000505/p6/abs5: Prüfgase -/
def teillastpunkt (k : Klasse) (p : Nat) (mitPuffer : Bool) : Teillastpunkt :=
  if k.pufferAusnahmeMoeglich && mitPuffer && decide (p < 100) then .nichtNachzuweisen else
  match k with
  | .gas _ _ => .nichtNachzuweisen
  | .oelBiogen | .oelFossil => .herstellerangabe
  | .pellets _ => if p < 80 then .genau 2500 else .hoechstens (p * 30)
  | .holzAuto | .biogenAuto => .hoechstens (p * 30)
  | _ => if p < 80 then .nichtNachzuweisen else .hoechstens (p * 50)

/-- Pellets: unter 8 kW bei 2,5 kW, ab 8 kW bei höchstens 30 % der Nennwärmeleistung. -/
theorem teillastpunkt_pellets :
    teillastpunkt (.pellets .zentralheizgeraet) 79 false = .genau 2500 ∧
    teillastpunkt (.pellets .zentralheizgeraet) 80 false = .hoechstens 2400 ∧
    teillastpunkt (.holzHand .raumheizgeraet) 80 false = .hoechstens 4000 ∧
    teillastpunkt (.holzHand .raumheizgeraet) 79 false = .nichtNachzuweisen := by
  decide

/-- Holz-Raumheizgerät, CO: Der Teillastnachweis ist genau dann zu führen, wenn es einen Teillastpunkt gibt. -/
theorem nachweis_und_punkt (p : Nat) :
    nachzuweisen (.holzHand .raumheizgeraet) .co .teil p false = true ↔
      teillastpunkt (.holzHand .raumheizgeraet) p false ≠ .nichtNachzuweisen := by
  by_cases h : p < 80 <;> simp [nachzuweisen, teillastpunkt, Klasse.handbeschickt, Klasse.pufferAusnahmeMoeglich, h]

example : nachzuweisen (.holzHand .raumheizgeraet) .co .teil 80 false = true := by decide

/-! ## Wirkungsgrade (§ 5) -/

/-- § 5: die Zeilen der fünf Tabellen der Mindestwirkungsgrade. -/
inductive Geraet where
  | herdFossil
  | herdBiogen
  | raumFest
  | herdOelGas
  | raumOelGas
  | warmwasserFest
  | durchlauf
  | vorrat
  /-- Z 4: Zentralheizgerät für feste fossile und standardisierte biogene Brennstoffe. -/
  | zentralFest (automatisch : Bool)
  /-- Z 5: Zentralheizgerät für flüssige und gasförmige Brennstoffe. -/
  | zentral
  /-- Z 5 mit Fußnote: Niedertemperatur-Zentralheizgerät, auch Brennwertgerät für flüssige Brennstoffe. -/
  | niedertemperatur
  /-- Z 5: Brennwertgerät für gasförmige Brennstoffe (für flüssige siehe `niedertemperatur`). -/
  | brennwert
  deriving DecidableEq, Repr

/-- Die Anforderung: ein fester Wert in Zehntel Prozent oder `a + b · log10(Pn)` (in Zehnteln); `streng` = die Tabelle schreibt „>“. -/
inductive Anforderung where
  | fest (mindest : Nat)
  | log (a b : Nat) (streng : Bool)
  deriving DecidableEq, Repr

/-- § 5: die Anforderung für eine Zeile, die Nennwärmeleistung `p` in Zehntel kW und den Betriebspunkt. Bei Z 1 bis 4 gilt derselbe
Wert für Nennlast und Teillast, bei Z 5 gibt es eigene Werte bei Teillast von 30 %.
@key 20000505/p5 -/
def anforderung (g : Geraet) (p : Nat) (l : Last) : Anforderung :=
  match g with
  | .herdFossil => .fest 730
  | .herdBiogen => .fest 720
  | .raumFest => .fest 800
  | .herdOelGas => .fest 730
  | .raumOelGas => .fest (if p ≤ 40 then 780 else if p ≤ 100 then 810 else 840)
  | .warmwasserFest => .fest 750
  | .durchlauf => if p ≤ 120 then .fest 830 else .log 787 40 false
  | .vorrat => .fest 820
  | .zentralFest auto =>
    if p ≤ 100 then .fest (if auto then 800 else 790)
    else if p ≤ 2000 then .log (if auto then 723 else 713) 77 false
    else .fest (if auto then 900 else 890)
  | .zentral => match l with
    | .nenn => .log 840 20 true
    | .teil => .log 800 30 true
  | .niedertemperatur => .log 875 15 true
  | .brennwert => match l with
    | .nenn => .log 910 10 true
    | .teil => .log 970 10 true

/-- Ob der Wirkungsgrad `eta` (Zehntel Prozent) die Anforderung bei `p` Zehntel kW erfüllt. Mit Logarithmus exakt:
`a + b·log10(p/10) < eta` genau dann, wenn `p^b < 10^(eta + b − a)`. Trifft der Wert die Grenze genau und schreibt die Tabelle „>“,
ist es offen. -/
def erfuellt (x : Anforderung) (p eta : Nat) : Wertung :=
  match x with
  | .fest m => if m ≤ eta then .ja else .nein
  | .log a b streng =>
    if eta + b < a then .nein
    else if p ^ b < 10 ^ (eta + b - a) then .ja
    else if p ^ b = 10 ^ (eta + b - a) then (if streng then .offen else .ja)
    else .nein

/-- § 3 Abs 1 mit § 5: Wirkungsgrad eines Geräts, in Verkehr gebracht am `stichtag`. `offen` vor der Fassung, ohne Leistung, bei
erfasster Durchführungsmaßnahme (§ 11b) und über 400 kW (keine Kleinfeuerung). -/
def wirkungsgrad (stichtag : Datum) (union : Wertung) (g : Geraet) (l : Last) (p eta : Nat) : Wertung :=
  if Datum.lt stichtag beginnAnforderungen || p = 0 || 4000 < p then .offen
  else match union with
    | .nein => erfuellt (anforderung g p l) p eta
    | _ => .offen

/-- Ein festes Mindestmaß: Herd für fossile Brennstoffe 73 %. -/
theorem wirkung_fest :
    wirkungsgrad musterTag .nein .herdFossil .nenn 60 730 = .ja ∧
    wirkungsgrad musterTag .nein .herdFossil .nenn 60 729 = .nein ∧
    wirkungsgrad musterTag .nein .raumOelGas .nenn 40 780 = .ja ∧
    wirkungsgrad musterTag .nein .raumOelGas .nenn 41 809 = .nein ∧
    wirkungsgrad musterTag .nein .raumOelGas .nenn 101 839 = .nein := by
  decide

/-- Stetiger Übergang bei 10 kW: die Formel gibt dort genau 79,0 %. -/
theorem zentralfest_10kw :
    wirkungsgrad musterTag .nein (.zentralFest false) .nenn 100 790 = .ja ∧
    wirkungsgrad musterTag .nein (.zentralFest false) .nenn 101 790 = .nein ∧
    wirkungsgrad musterTag .nein (.zentralFest false) .nenn 101 791 = .ja := by
  decide +kernel

/-- Bei 200 kW verlangt die Formel rund 89,02 %, bei 200,1 kW genügen 89,0 %. -/
theorem sprung_bei_200kw :
    wirkungsgrad musterTag .nein (.zentralFest false) .nenn 2000 890 = .nein ∧
    wirkungsgrad musterTag .nein (.zentralFest false) .nenn 2000 891 = .ja ∧
    wirkungsgrad musterTag .nein (.zentralFest false) .nenn 2001 890 = .ja ∧
    wirkungsgrad musterTag .nein (.zentralFest true) .nenn 2000 900 = .nein ∧
    wirkungsgrad musterTag .nein (.zentralFest true) .nenn 2001 900 = .ja := by
  decide +kernel

/-- Durchlauferhitzer: bis 12 kW genügen 83,0 %, mit 12,1 kW nicht mehr. -/
theorem durchlauf_sprung_bei_12kw :
    wirkungsgrad musterTag .nein .durchlauf .nenn 120 830 = .ja ∧
    wirkungsgrad musterTag .nein .durchlauf .nenn 121 830 = .nein ∧
    wirkungsgrad musterTag .nein .durchlauf .nenn 121 831 = .ja := by
  decide +kernel

/-- „>“ gegen „nicht unterschreiten“: Ein Zentralheizgerät mit 100 kW und genau 88,0 % ist offen. -/
theorem genau_am_wert_offen :
    wirkungsgrad musterTag .nein .zentral .nenn 1000 879 = .nein ∧
    wirkungsgrad musterTag .nein .zentral .nenn 1000 880 = .offen ∧
    wirkungsgrad musterTag .nein .zentral .nenn 1000 881 = .ja := by
  decide +kernel

/-- Brennwertgerät mit 100 kW: Teillast verlangt mehr (> 99 %) als Nennlast (> 93 %). -/
theorem brennwert_teillast :
    wirkungsgrad musterTag .nein .brennwert .nenn 1000 931 = .ja ∧
    wirkungsgrad musterTag .nein .brennwert .teil 1000 931 = .nein ∧
    wirkungsgrad musterTag .nein .brennwert .teil 1000 991 = .ja := by
  decide +kernel

/-- Vor der Fassung, ohne Leistung, über 400 kW, mit Durchführungsmaßnahme: offen. -/
theorem whlkg_wirkung_offen :
    wirkungsgrad ⟨2016, 6, 4⟩ .nein .vorrat .nenn 100 990 = .offen ∧
    wirkungsgrad musterTag .nein .vorrat .nenn 0 990 = .offen ∧
    wirkungsgrad musterTag .nein .vorrat .nenn 4001 990 = .offen ∧
    wirkungsgrad musterTag .ja .vorrat .nenn 100 990 = .offen ∧
    wirkungsgrad musterTag .nein .vorrat .nenn 4000 820 = .ja := by
  decide +kernel

/-- Ein höherer Wirkungsgrad schadet nie: Ist eine Anforderung erfüllt, ist sie es auch mit jedem größeren Wert. -/
theorem wirkung_mehr_genuegt (x : Anforderung) (p eta eta' : Nat) (h : eta ≤ eta')
    (hj : erfuellt x p eta = .ja) : erfuellt x p eta' = .ja := by
  cases x with
  | fest m =>
    by_cases h1 : m ≤ eta
    · have h2 : m ≤ eta' := Nat.le_trans h1 h
      simp [erfuellt, h2]
    · simp [erfuellt, h1] at hj
  | log a b streng =>
    have h1 : ¬ eta + b < a := by
      intro hc; simp [erfuellt, hc] at hj
    have h1' : ¬ eta' + b < a := by omega
    have hpow : 10 ^ (eta + b - a) ≤ 10 ^ (eta' + b - a) := Nat.pow_le_pow_right (by decide) (by omega)
    have hle : p ^ b ≤ 10 ^ (eta + b - a) := by
      apply Classical.byContradiction
      intro hc
      have hlt : ¬ p ^ b < 10 ^ (eta + b - a) := by omega
      have hne : ¬ p ^ b = 10 ^ (eta + b - a) := by omega
      simp [erfuellt, h1, hlt, hne] at hj
    by_cases hlt' : p ^ b < 10 ^ (eta' + b - a)
    · simp [erfuellt, h1', hlt']
    · have heq' : p ^ b = 10 ^ (eta' + b - a) := by omega
      have heqExp : p ^ b = 10 ^ (eta + b - a) := by omega
      have hlt : ¬ p ^ b < 10 ^ (eta + b - a) := by omega
      have hs : streng = false := by
        cases streng with
        | false => rfl
        | true => simp [erfuellt, h1, heqExp] at hj
      simp [erfuellt, h1', heq', hs]

example : erfuellt (.log 840 20 true) 1000 990 = .ja :=
  wirkung_mehr_genuegt _ 1000 881 990 (by decide) (by decide +kernel)

/-! ## Nachweis (§ 7) -/

/-- Womit die Einhaltung nachzuweisen ist. -/
inductive Nachweis where
  | pruefbericht
  | konformitaetUndCe
  /-- § 7 Abs 3 und 4: Bestätigung in der technischen Dokumentation genügt (ortsfest gesetzte Öfen und Herde). -/
  | bestaetigungGenuegt
  /-- Über 400 kW: keine Kleinfeuerung, §§ 7 und 9 gelten nicht. -/
  | keineKleinfeuerung
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 1 bis 4: Nachweis der Wirkungsgrade. `zentralOelGas` = Zentralheizgerät, Niedertemperatur-Zentralheizgerät oder
Brennwertgerät für flüssige oder gasförmige Brennstoffe; `ofenBestaetigt` = ortsfest gesetzter Ofen oder Herd, für den eine
Bestätigung nach Abs 3 oder 4 vorliegt. `p` in Zehntel kW.
@key 20000505/p7/abs1
@key 20000505/p7/abs2
@key 20000505/p7/abs3
@key 20000505/p7/abs4 -/
def nachweisWirkung (stichtag : Datum) (zentralOelGas ofenBestaetigt : Bool) (p : Nat) : Nachweis :=
  if Datum.lt stichtag beginnFassung2017 then .offen
  else if 4000 < p then .keineKleinfeuerung
  else if zentralOelGas && decide (40 ≤ p) then .konformitaetUndCe
  else if ofenBestaetigt then .bestaetigungGenuegt
  else .pruefbericht

/-- Die Grenzen 4 und 400 kW gehören dazu. -/
theorem nachweis_grenzen :
    nachweisWirkung musterTag true false 39 = .pruefbericht ∧
    nachweisWirkung musterTag true false 40 = .konformitaetUndCe ∧
    nachweisWirkung musterTag true false 4000 = .konformitaetUndCe ∧
    nachweisWirkung musterTag true false 4001 = .keineKleinfeuerung ∧
    nachweisWirkung musterTag false true 80 = .bestaetigungGenuegt ∧
    nachweisWirkung ⟨2017, 12, 18⟩ true false 100 = .offen ∧
    nachweisWirkung ⟨2017, 12, 19⟩ true false 100 = .konformitaetUndCe := by
  decide

/-! ## Der Hinweis auf den Pufferspeicher (§§ 10, 11) -/

/-- Wo der Hinweis stehen muss. -/
inductive Ort where
  | dokumentation
  | typenschild
  deriving DecidableEq, Repr

/-- Angaben zum Gerät für den Hinweis, dass es nur mit Pufferspeicher betrieben werden darf. -/
structure Puffer where
  handbeschickt : Bool
  automatisch : Bool
  /-- Nennwärmeleistung in Zehntel kW. -/
  p : Nat
  ortsfesterOfen : Bool
  /-- Ist der Hinweis zur Einhaltung der Emissionsgrenzwerte erforderlich? -/
  erforderlich : Wertung
  /-- § 6 Abs 3 Z 2 lit b: der Teillastnachweis gelingt nicht. -/
  teillastGescheitert : Bool
  /-- § 11 Abs 1: Die Angabe steht schon auf dem Etikett nach § 11a Abs 1 Z 2. -/
  aufEtikett : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Z 6 und § 11 Abs 1 Z 10 samt Abs 2, dazu § 6 Abs 3 Z 2 lit b: Muss der Pufferspeicherhinweis an diesem Ort stehen?
Die Schranke „unter 50 kW“ liest das Modell nur auf automatisch beschickte Geräte.
@key 20000505/p10/abs1/z6
@key 20000505/p11/abs1/z10
@nicht-modelliert 20000505/p11/abs1/satz1: Anbringung des Typenschilds; welche Angaben neben dem Pufferhinweis darauf stehen, ist eine Liste
ohne Zahl und Frist
@nicht-modelliert 20000505/p11/abs1/z1: Angabe auf dem Typenschild (Name und Firmensitz)
@nicht-modelliert 20000505/p11/abs1/z2: Angabe auf dem Typenschild (Type und Handelsbezeichnung)
@nicht-modelliert 20000505/p11/abs1/z3: Angabe auf dem Typenschild (Herstellnummer und Baujahr)
@nicht-modelliert 20000505/p11/abs1/z4: Angabe auf dem Typenschild (Nennwärmeleistung und Wärmeleistungsbereich)
@nicht-modelliert 20000505/p11/abs1/z5: Angabe auf dem Typenschild (Brennstoffwärmeleistung bei Nennlast)
@nicht-modelliert 20000505/p11/abs1/z6: Angabe auf dem Typenschild (zulässige Brennstoffe)
@nicht-modelliert 20000505/p11/abs1/z7: Angabe auf dem Typenschild (Betriebsdruck)
@nicht-modelliert 20000505/p11/abs1/z8: Angabe auf dem Typenschild (Betriebstemperatur)
@nicht-modelliert 20000505/p11/abs1/z9: Angabe auf dem Typenschild (Elektroanschluss und Leistungsaufnahme)
@key 20000505/p11/abs2
@nicht-modelliert 20000505/p10/abs1/satz1: Pflicht, eine deutschsprachige technische Dokumentation beizufügen; Inhalt nach Z 1 bis 6
@nicht-modelliert 20000505/p10/abs1/z1: Inhalt der Dokumentation (Betriebs- und Wartungsanleitung), eine Vorgabe ohne Zahl und Frist
@nicht-modelliert 20000505/p10/abs1/z2: Inhalt der Dokumentation (Prüfstelle und Prüfbericht oder Bestätigung nach § 7 Abs 3 oder 4)
@nicht-modelliert 20000505/p10/abs1/z3: Inhalt der Dokumentation (benannte Stelle und Konformitätsnachweis nach § 7 Abs 2)
@nicht-modelliert 20000505/p10/abs1/z4: Inhalt der Dokumentation (Emissionswerte laut Prüfbericht); die Werte selbst rechnet `emission`
@nicht-modelliert 20000505/p10/abs1/z5: Inhalt der Dokumentation (Wirkungsgrade); die Anforderungen selbst rechnet `wirkungsgrad`
@nicht-modelliert 20000505/p10/abs2: Inhalt der Angaben bei wesentlichen Bauteilen
@nicht-modelliert 20000505/p11/abs3: entfallen
@nicht-modelliert 20000505/p11/abs4: entfallen
@nicht-modelliert 20000505/p11/abs5: entfallen -/
def hinweisPuffer (a : Puffer) (o : Ort) : Wertung :=
  let erfasst := a.handbeschickt || (a.automatisch && decide (a.p < 500))
  let grund : Wertung :=
    if a.teillastGescheitert && a.handbeschickt then .ja
    else if erfasst then a.erforderlich else .nein
  match o with
  | .dokumentation => grund
  | .typenschild =>
    if a.aufEtikett then (if a.teillastGescheitert && a.handbeschickt then .offen else .nein)
    else if a.ortsfesterOfen then
      (if a.teillastGescheitert && a.handbeschickt then .offen else .nein)
    else grund

/-- Vorgabe: handbeschickter Kessel, erforderlich. -/
def musterPuffer : Puffer := ⟨true, false, 600, false, .ja, false, false⟩

/-- Die 50-kW-Grenze betrifft nur automatisch beschickte Geräte. -/
theorem puffer_50kw :
    hinweisPuffer musterPuffer .typenschild = .ja ∧
    hinweisPuffer { musterPuffer with handbeschickt := false, automatisch := true, p := 499 } .typenschild = .ja ∧
    hinweisPuffer { musterPuffer with handbeschickt := false, automatisch := true, p := 500 } .typenschild = .nein ∧
    hinweisPuffer { musterPuffer with erforderlich := .offen } .dokumentation = .offen ∧
    hinweisPuffer { musterPuffer with aufEtikett := true } .typenschild = .nein ∧
    hinweisPuffer { musterPuffer with aufEtikett := true } .dokumentation = .ja ∧
    hinweisPuffer { musterPuffer with aufEtikett := true, teillastGescheitert := true } .typenschild = .offen := by
  decide

/-- Ortsfest gesetzter Ofen: ohne gescheiterten Teillastnachweis kein Hinweis auf dem Typenschild, mit ihm offen. -/
theorem ofen_typenschild_offen :
    hinweisPuffer { musterPuffer with ortsfesterOfen := true } .typenschild = .nein ∧
    hinweisPuffer { musterPuffer with ortsfesterOfen := true } .dokumentation = .ja ∧
    hinweisPuffer { musterPuffer with ortsfesterOfen := true, teillastGescheitert := true } .typenschild = .offen := by
  decide

/-! ## Konformitätsunterlagen (§ 11d Abs 4) -/

/-- Haltepflicht für die Konformitätsunterlagen. -/
inductive Haltepflicht where
  | besteht
  | endetNachDiesemAbsatz
  | offen
  deriving DecidableEq, Repr

/-- § 11d Abs 4 Satz 1: zehn Jahre nach Herstellung des letzten Exemplars zur Einsicht bereithalten. Am zehnten Jahrestag noch ja.
Vorausgesetzt ist, dass für das Gerät eine Durchführungsmaßnahme gilt (§ 11d Abs 1).
@key 20000505/p11d/abs4/satz1
@nicht-modelliert 20000505/p11d/abs1: Pflicht zur Konformitätsbewertung nach Unionsrecht
@nicht-modelliert 20000505/p11d/abs2: Veröffentlichung einer Bewertung durch die Behörde
@nicht-modelliert 20000505/p11d/abs3: Vermutung für Managementsysteme nach Unionsrecht
@nicht-modelliert 20000505/p11d/abs5: Amtssprache der Unterlagen -/
def bereithalten (letzteHerstellung tag : Datum) : Haltepflicht :=
  if Datum.lt tag beginnFassung2017 then .offen
  else if Datum.le tag (Datum.plusJahre letzteHerstellung 10) then .besteht
  else .endetNachDiesemAbsatz

/-- Der zehnte Jahrestag zählt noch; vom 29. Februar aus endet die Frist mit dem 28. Februar. -/
theorem whlkg_bereithalten_grenze :
    bereithalten ⟨2020, 5, 10⟩ ⟨2030, 5, 10⟩ = .besteht ∧
    bereithalten ⟨2020, 5, 10⟩ ⟨2030, 5, 11⟩ = .endetNachDiesemAbsatz ∧
    bereithalten ⟨2020, 2, 29⟩ ⟨2030, 2, 28⟩ = .besteht ∧
    bereithalten ⟨2020, 2, 29⟩ ⟨2030, 3, 1⟩ = .endetNachDiesemAbsatz := by
  decide

/-- § 11d Abs 4 Satz 2: Vorlage innerhalb von zehn Tagen nach Aufforderung. Ein Ende an einem freien Tag und die Unterbrechung
im Frühjahr 2020 (COVID-19-VwBG § 1) rechnet `antragsfristAnhaengig`.
@key 20000505/p11d/abs4/satz2 -/
def vorlageRechtzeitig (aufforderung tag : Datum) : Wertung :=
  if Datum.lt aufforderung beginnFassung2017 then .offen
  else antragsfristAnhaengig aufforderung (Datum.plusTage aufforderung 10) ⟨2020, 5, 11⟩ tag

/-- Aufforderung am 1. Juli 2026: zehn Tage enden am Samstag, 11. Juli; der Montag ist noch rechtzeitig, der Dienstag nicht. -/
theorem vorlage_wochenende :
    vorlageRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 13⟩ = .ja ∧
    vorlageRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 7, 14⟩ = .nein := by
  decide +kernel

/-- Aufforderung im April 2020: nach dem rechnerischen Ende offen, nach dem neu berechneten Ende nicht mehr. -/
theorem vorlage_fruehjahr_2020 :
    vorlageRechtzeitig ⟨2020, 4, 1⟩ ⟨2020, 4, 20⟩ = .offen ∧
    vorlageRechtzeitig ⟨2020, 4, 1⟩ ⟨2020, 5, 12⟩ = .nein := by
  decide +kernel

/-! ## Unterlagen zur Energiekennzeichnung (§ 11f Abs 2) -/

/-- Vorausgesetzt ist ein delegierter Rechtsakt für das Gerät (§ 11f Abs 1).

§ 11f Abs 2 Satz 1: Lieferantinnen und Lieferanten halten die technische Dokumentation fünf Jahre nach der Herstellung der
letzten Kleinfeuerung zur Einsicht bereit. Der Jahrestag zählt noch. Die Vorlagefrist des Satzes 2 (zehn Arbeitstage) ist nicht
modelliert.
@key 20000505/p11f/abs2/satz1
@nicht-modelliert 20000505/p11f/abs2/satz2: zehn Arbeitstage nach Eingang eines Antrags, Zählung der Arbeitstage nicht geregelt
@nicht-modelliert 20000505/p11f/abs1: Pflichten zur Energiekennzeichnung nach Unionsrecht
@nicht-modelliert 20000505/p11f/abs3: Pflichten zur Energiekennzeichnung nach Unionsrecht
@nicht-modelliert 20000505/p11f/abs4: Pflichten zur Energiekennzeichnung nach Unionsrecht
@nicht-modelliert 20000505/p11f/abs5: Pflichten zur Energiekennzeichnung nach Unionsrecht
@nicht-modelliert 20000505/p11f/abs6: Aufbewahrung und Vorlage des Datenblatts durch die Betreiberin oder den Betreiber, ohne Dauer und Frist;
die Pflicht steht in der Zeile der Seite Aufbewahrung
@nicht-modelliert 20000505/p11f/abs7: Pflichten zur Energiekennzeichnung nach Unionsrecht
@nicht-modelliert 20000505/p11f/abs8: Pflichten zur Energiekennzeichnung nach Unionsrecht
@nicht-modelliert 20000505/p11f/abs9: Pflichten zur Energiekennzeichnung nach Unionsrecht -/
def bereithaltenEtikett (letzteHerstellung tag : Datum) : Haltepflicht :=
  if Datum.lt tag beginnFassung2017 then .offen
  else if Datum.le tag (Datum.plusJahre letzteHerstellung 5) then .besteht
  else .endetNachDiesemAbsatz

/-- Fünf Jahre für die Energiekennzeichnung, zehn für die Ökodesign-Unterlagen: Am selben Tag kann die eine Pflicht geendet haben
und die andere noch bestehen. -/
theorem etikett_kuerzer :
    bereithaltenEtikett ⟨2020, 5, 10⟩ ⟨2025, 5, 10⟩ = .besteht ∧
    bereithaltenEtikett ⟨2020, 5, 10⟩ ⟨2025, 5, 11⟩ = .endetNachDiesemAbsatz ∧
    bereithalten ⟨2020, 5, 10⟩ ⟨2025, 5, 11⟩ = .besteht := by
  decide

/-! ## Aufbewahrung der technischen Dokumentation (§ 10 Abs 3) -/

/-- § 10 Abs 3: Die technische Dokumentation ist für die Dauer des Betriebs der Heizungsanlage aufzubewahren. `besteht`, solange
die Anlage am Tag `tag` betrieben wird (`betrieb`); eine Jahreszahl nennt das Gesetz nicht. Wen die Pflicht trifft, sagt der
Absatz nicht; dass es die Betreiberin oder der Betreiber ist, ist eine Lesart. Nach dem Ende des Betriebs sagt die Bestimmung
nichts mehr (`endetNachDiesemAbsatz`).
@key 20000505/p10/abs3 -/
def dokumentationAufbewahren (betrieb : Wertung) : Haltepflicht :=
  match betrieb with
  | .ja => .besteht
  | .nein => .endetNachDiesemAbsatz
  | .offen => .offen

/-- Im Betrieb besteht die Pflicht, danach nicht mehr aus dieser Bestimmung. -/
theorem dokumentation_dauer_des_betriebs :
    dokumentationAufbewahren .ja = .besteht ∧ dokumentationAufbewahren .nein = .endetNachDiesemAbsatz ∧
      dokumentationAufbewahren .offen = .offen := by decide

end AustrianLawLean.WHLKG.Inverkehrbringen
