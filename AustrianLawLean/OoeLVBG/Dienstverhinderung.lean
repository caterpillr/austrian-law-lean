import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Ansprüche bei Dienstverhinderung (§ 29, Verweis des § 69)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 29 (`LOO40015970`, in Kraft seit
1. Jänner 2015), § 69 (`LOO40011668`).

Zitate:
* **§ 29 Abs 1**: „so behält er den Anspruch auf den Monatsbezug (§ 4 Abs. 1 Oö. GG 2001) bzw. das Monatsentgelt und die
  Kinderbeihilfe bis zur Dauer von 42 Kalendertagen, wenn aber das Dienstverhältnis fünf Jahre gedauert hat, bis zur Dauer von 91
  Kalendertagen und wenn es zehn Jahre gedauert hat, bis zur Dauer von 182 Kalendertagen.“
* **§ 29 Abs 2**: „derart, daß das Ausmaß der auf solche Schädigungen zurückzuführenden Dienstverhinderungen nur zu zwei Drittel auf
  die im Abs. 1 angeführten Zeiträume angerechnet wird, wenn jedoch der Grad der Behinderung mindestens 70% beträgt, derart, daß das
  Ausmaß der auf solche Schädigungen zurückzuführenden Dienstverhinderungen nur zur Hälfte auf die im Abs. 1 angeführten Zeiträume
  angerechnet wird.“ (bei Rente nach dem Kriegsopferversorgungsgesetz 1957 oder dem Opferfürsorgegesetz und mindestens 50%)
* **§ 29 Abs 3**: „so gebühren dem Vertragsbediensteten für die gleichen Zeiträume 25% des Monatsbezugs“
* **§ 29 Abs 5**: „Tritt innerhalb von sechs Monaten nach Wiederantritt des Dienstes abermals eine Dienstverhinderung durch Krankheit
  oder infolge desselben Unfalles ein, so gilt sie als Fortsetzung der Dienstverhinderung.“
* **§ 29 Abs 6**: „hat der Dienstgeber Leistungen gemäß Abs. 1 und 3 über die in den Abs. 1 bis 3 angegebenen Zeiträume hinaus zu
  leisten.“ (Dienstunfall, nicht selbst vorsätzlich oder grob fahrlässig herbeigeführt)
* **§ 29 Abs 7**: „so gebühren ihm der Monatsbezug (§ 4 Abs. 1 Oö. GG 2001) bzw. das Monatsentgelt und die Kinderbeihilfe für die
  ersten 15 Kalendertage in voller Höhe, für weitere 15 Kalendertage in halber Höhe.“
* **§ 29 Abs 8**: „Die Zeit, während der weibliche Vertragsbedienstete nach dem MSchG nicht beschäftigt werden dürfen
  (Beschäftigungsverbot), gilt nicht als Dienstverhinderung im Sinn des Abs. 1.“
* **§ 29 Abs 9**: „Haben Dienstverhinderungen wegen Unfall oder Krankheit oder aus den Gründen des Abs. 7 ein Jahr gedauert, endet das
  Dienstverhältnis mit Ablauf dieser Frist“ und: „Erfolgt die nachweisliche Verständigung später, so endet das Dienstverhältnis drei
  Monate nach dieser Verständigung“
* **§ 69 Abs 1**: „Für die Vertragslehrer der Entlohnungsschemata II L gelten anstelle des § 29 die Bestimmungen nachstehender
  Absätze.“

## Geltungsbeginn

`anspruch` nimmt den Tag, an dem die Verhinderung beginnt, und gibt vor dem 1. Jänner 2015 `none`: Die frühere Fassung lässt beim
Dienstunfall nur eine Ermessensleistung zu (Abs 6). Für das Ende durch einjährige Verhinderung ist eine Übergangsregel zu Abs 9
nicht gefunden (§§ 79 bis 88 gelesen).

## Rechtsprechung

Abgefragt am 26. 12. 2026 (‚Oö. LVBG §29‘ bei Justiz, VwGH und LVwG; Suchworte ‚Oö. LVBG‘ auch in den Entscheidungstexten).
Zu § 29 Abs 9 liegen zwei Beschlüsse vor, mit denen der OGH eine Revision zurückwies; sie betreffen
nicht die Berechnung der Jahresfrist:

* **OGH 25. 10. 2016, 8 ObA 12/16x** (ECLI:AT:OGH0002:2016:008OBA00012.16X.1025.000): Ob der Dienstgeber genug getan hat, um
  einen Ersatzarbeitsplatz zu finden, ist eine Frage des Einzelfalls. »Er ist nicht verpflichtet, seine Arbeitsorganisation
  umzustrukturieren, um einen nicht existierenden Arbeitsplatz erst neu zu schaffen, um der eingeschränkten Leistungsfähigkeit
  des Bediensteten gerecht zu werden«.
* **OGH 25. 7. 2017, 9 ObA 85/17s** (ECLI:AT:OGH0002:2017:009OBA00085.17S.0725.000): »Die Verständigungspflichten des § 8a
  BEinstG und des § 29 Abs 9 S 3 Oö LVBG knüpfen auch nur an eine Beendigung des Dienstverhältnisses kraft Gesetzes an«.

## Befunde

* **Die Anspruchsdauer springt** mit fünf und zehn Dienstjahren (`ooe_anspruchstage_grenzen`).
* **Renten verlängern**: Bei einem Grad der Behinderung ab 70% zählt ein Tag der Schädigung nur halb (`ooe_gewicht_grenzen`).
* **Beim Dienstunfall ist nach den vollen Tagen offen, was weiter gebührt** (`dienstunfall_nie_nichts`): Abs 6 ordnet Leistungen nach
  Abs 1 und 3 über die Zeiträume hinaus an, ohne zu sagen, in welcher Höhe.
* **Die späte Verständigung verschiebt das Ende** (`ende_bei_spaeter_verstaendigung`).

## Lesarten

* „Fünf Jahre gedauert“: 60 vollendete Monate am Beginn der Verhinderung, „zehn Jahre“: 120 (Zeiten nach Abs 10 eingerechnet).
* „innerhalb von sechs Monaten nach Wiederantritt“: Beginn spätestens am selben Monatstag sechs Monate später.
* „ein Jahr gedauert“: Ob der letzte Tag der Frist der Vortag des Jahrestags oder der Jahrestag ist, sagt der Text nicht;
  `jahresfrist` gibt beide Tage.
* § 29 Abs 1 setzt eine Verhinderung „nach Antritt des Dienstes“ voraus; das Modell nimmt das an.
* Abs 3 „für die gleichen Zeiträume“: nach den vollen Tagen noch einmal ebenso viele Tage mit 25%.

## Nicht modelliert

* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Fristen) sind nicht berücksichtigt.
* § 2 (Anwendungsbereich): Das Gesetz gilt für privatrechtlich Bedienstete des Landes, aber etwa nicht für
  Landesvertragslehrpersonen, Land- und Forstarbeiter, Bedienstete mit vereinbartem Kollektivvertrag, Lehrlinge, Ferialkräfte
  und Praktikum (Abs 2 und 3); Beamtinnen und Beamte fallen nicht darunter. Die Funktionen setzen voraus, dass es gilt.
* § 30 Abs 3: Eine Dienstfreistellung zur Kur gilt als krankheitsbedingte Abwesenheit; sie ist hier als Krankheit einzugeben.
* § 29 Abs 9 Satz 2 (Zusammenrechnung unterbrochener Verhinderungen in der Jahresfrist).
* Die Nebengebühren und ihr Ruhen (§ 28); welche Bezüge die Leistungen sind (Oö. GG 2001 oder Monatsentgelt).
* § 29 Abs 4 (Ende mit dem Dienstverhältnis): Die Tage sind solche eines aufrechten Dienstverhältnisses.
* § 29 Abs 9: die Fortsetzung durch ein befristetes Dienstverhältnis und die Zustellung der Verständigung (Eingabe: der Tag).
* § 29 Abs 10 (Anrechnung früherer Dienstzeiten beim Land): Die Monate sind Eingabe.
* Vertragslehrer II L (§ 69): `anspruch` und `jahresfrist` geben `none`, `ende` setzt ein solches Fristende voraus; ihre Regeln sind nicht modelliert.

Zuordnung der übrigen Stellen:

* @nicht-modelliert 10000420/p29/abs4: Ende mit dem Dienstverhältnis; die gerechneten Tage setzen ein aufrechtes voraus.
* @nicht-modelliert 10000420/p29/abs10: Anrechnung früherer Dienstzeiten; die Monate sind Eingabe.

-/

-- Modultabelle: § 29 Oö. LVBG (Entgelt bei Dienstverhinderung, Ende nach einem Jahr) | `ooe_anspruchstage_grenzen`, `ooe_gewicht_grenzen`, `dienstunfall_nie_nichts`, `ende_bei_spaeter_verstaendigung`

namespace AustrianLawLean.OoeLVBG.Dienstverhinderung

open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der Fassung des § 29, die modelliert ist. -/
def fassungsbeginn : Datum := ⟨2015, 1, 1⟩

/-- § 29 Abs 1: Anspruchsdauer in Kalendertagen nach vollendeten Monaten des Dienstverhältnisses (Lesart, siehe Kopf).
@key 10000420/p29/abs1 -/
def anspruchstage (dienstMonate : Nat) : Nat :=
  if dienstMonate < 60 then 42 else if dienstMonate < 120 then 91 else 182

/-- Grenzen der Staffel. -/
theorem ooe_anspruchstage_grenzen :
    anspruchstage 59 = 42 ∧ anspruchstage 60 = 91 ∧ anspruchstage 119 = 91 ∧ anspruchstage 120 = 182 := by decide

/-- Längere Dienstzeit verkürzt die Anspruchsdauer nie. -/
theorem ooe_anspruchstage_monoton (a b : Nat) (h : a ≤ b) : anspruchstage a ≤ anspruchstage b := by
  unfold anspruchstage
  repeat' split
  all_goals omega

example : anspruchstage 30 ≤ anspruchstage 200 := ooe_anspruchstage_monoton 30 200 (by omega)

/-- § 29 Abs 2: Gewicht eines Tages der auf die Schädigung zurückzuführenden Verhinderung in Sechsteln: ganz (6), bei Rente nach
KOVG oder OFG und Grad der Behinderung ab 50% zwei Drittel (4), ab 70% die Hälfte (3).
@key 10000420/p29/abs2 -/
def gewichtSechstel (renteKovgOderOfg : Bool) (gradProzent : Nat) : Nat :=
  if renteKovgOderOfg = false ∨ gradProzent < 50 then 6 else if gradProzent < 70 then 4 else 3

/-- Grenzen der Gewichte bei 50% und 70%; ohne Rente keine Verlängerung. -/
theorem ooe_gewicht_grenzen :
    gewichtSechstel true 49 = 6 ∧ gewichtSechstel true 50 = 4 ∧ gewichtSechstel true 69 = 4 ∧ gewichtSechstel true 70 = 3 ∧
    gewichtSechstel false 100 = 6 := by decide

/-- § 29 Abs 5: Gilt eine neue Verhinderung als Fortsetzung der früheren? Nötig ist Krankheit oder derselbe Unfall und ein Beginn
spätestens sechs Monate nach dem Wiederantritt (Lesart, siehe Kopf). `none` für einen Beginn vor dem Wiederantritt.
@key 10000420/p29/abs5 -/
def istFortsetzung (krankheit selberUnfall : Bool) (wiederantritt neuerBeginn : Datum) : Option Bool :=
  if Datum.lt neuerBeginn wiederantritt then none
  else some ((krankheit || selberUnfall) && Datum.le neuerBeginn (Datum.plusMonate wiederantritt 6))

/-- Der Tag sechs Monate nach dem Wiederantritt gehört noch dazu, der folgende nicht; ein anderer Unfall setzt nichts fort. -/
theorem fortsetzung_grenze :
    istFortsetzung true false ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = some true ∧
    istFortsetzung true false ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = some false ∧
    istFortsetzung false true ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ = some true ∧
    istFortsetzung false false ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ = some false ∧
    istFortsetzung true false ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = some true ∧
    istFortsetzung true false ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = some true ∧
    istFortsetzung true false ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = none := by decide

/-- Art der Verhinderung. -/
inductive Grund where
  /-- Unfall außerhalb des Dienstes oder Krankheit (Abs 1 bis 3). -/
  | unfallOderKrankheit
  /-- Dienstunfall, nicht selbst vorsätzlich oder grob fahrlässig herbeigeführt (Abs 6). -/
  | dienstunfall
  /-- Anderer wichtiger, die Person betreffender Grund ohne Verschulden (Abs 7). -/
  | sonstiger
  /-- Beschäftigungsverbot nach dem MSchG (Abs 8). -/
  | beschaeftigungsverbot
  deriving DecidableEq, Repr

/-- Was an einem Tag der Verhinderung gebührt. -/
inductive Hoehe where
  /-- Volle Leistungen. -/
  | voll
  /-- 25% (Abs 3). -/
  | viertel
  /-- Halbe Höhe (Abs 7). -/
  | haelfte
  /-- Kein Anspruch. -/
  | nichts
  /-- Nach dem Text nicht bestimmt, ob voll oder 25% (Abs 6). -/
  | offen
  /-- Aus § 29 nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Lage der Verhinderung. Alle Angaben sind Tatsachen. -/
structure Lage where
  /-- Art. -/
  grund : Grund
  /-- Vorsätzlich oder grob fahrlässig herbeigeführt (Abs 1) bzw. verschuldet (Abs 7)? -/
  verschuldet : Bool
  /-- Beginn der Verhinderung. -/
  beginn : Datum
  /-- Vollendete Monate des Dienstverhältnisses am Beginn (mit Zeiten nach Abs 10). -/
  dienstMonate : Nat
  /-- Schon angerechnete Sechsteltage früherer Verhinderungen (Fortsetzung nach Abs 5). -/
  angerechnet : Nat
  /-- Gewicht nach Abs 2 (`gewichtSechstel`). -/
  gewicht : Nat
  /-- Vertragslehrer des Entlohnungsschemas II L (§ 69)? -/
  lehrerIIL : Bool

/-- § 29 Abs 1 bis 3 und 6 bis 8: die Höhe am `tag` (1 ist der erste Kalendertag). `none` vor dem 1. Jänner 2015, für Vertragslehrer
II L (§ 69), wenn die Verhinderung verschuldet ist (Abs 1 und 7 setzen das Gegenteil voraus, das Gesetz nennt keine Folge),
für ein Gewicht, das Abs 2 nicht kennt, und für den Tag 0.
@key 10000420/p29/abs3
@key 10000420/p29/abs6
@key 10000420/p29/abs7
@key 10000420/p29/abs8 -/
def anspruch (l : Lage) (tag : Nat) : Option Hoehe :=
  if Datum.lt l.beginn fassungsbeginn || l.lehrerIIL || ![3, 4, 6].contains l.gewicht || tag = 0 then none
  else match l.grund with
    | .beschaeftigungsverbot => some .nichts
    | .sonstiger =>
      if l.verschuldet then none
      else if l.dienstMonate = 0 then some .nichtGeregelt
      else if tag ≤ 15 then some .voll else if tag ≤ 30 then some .haelfte else some .nichts
    | .unfallOderKrankheit =>
      if l.verschuldet then none
      else if tag * l.gewicht + l.angerechnet ≤ 6 * anspruchstage l.dienstMonate then some .voll
      else if tag * l.gewicht + l.angerechnet ≤ 12 * anspruchstage l.dienstMonate then some .viertel
      else some .nichts
    | .dienstunfall =>
      if l.verschuldet then none
      else if tag * l.gewicht + l.angerechnet ≤ 6 * anspruchstage l.dienstMonate then some .voll
      else some .offen

/-- Muster: Krankheit 2026 im zweiten Dienstjahr, ohne Vorzeiten. -/
def musterKrank : Lage :=
  { grund := .unfallOderKrankheit, verschuldet := false, beginn := ⟨2026, 3, 2⟩, dienstMonate := 18, angerechnet := 0,
    gewicht := 6, lehrerIIL := false }

/-- 42 Tage voll, 43 bis 84 mit 25%, ab dem 85. nichts; mit 40 angerechneten Tagen nur noch zwei volle; bei Rente mit 70% sind 84
Tage voll. -/
theorem abs1_und_abs3 :
    anspruch musterKrank 42 = some .voll ∧ anspruch musterKrank 43 = some .viertel ∧
    anspruch musterKrank 84 = some .viertel ∧ anspruch musterKrank 85 = some .nichts ∧
    anspruch { musterKrank with angerechnet := 240 } 2 = some .voll ∧
    anspruch { musterKrank with angerechnet := 240 } 3 = some .viertel ∧
    anspruch { musterKrank with gewicht := 3 } 84 = some .voll := by decide

/-- Vor 2015, für Lehrer II L und bei Verschulden antwortet das Modell nicht. -/
theorem ohne_antwort :
    anspruch { musterKrank with beginn := ⟨2014, 12, 31⟩ } 1 = none ∧
    anspruch { musterKrank with beginn := ⟨2015, 1, 1⟩ } 1 = some .voll ∧
    anspruch { musterKrank with lehrerIIL := true } 1 = none ∧
    anspruch { musterKrank with verschuldet := true } 1 = none ∧
    anspruch { musterKrank with gewicht := 0 } 1 = none ∧ anspruch musterKrank 0 = none := by decide

/-- Sonstige Gründe: 15 Tage voll, 15 Tage halb, davor nichts Geregeltes ohne einmonatige Dienstleistung. -/
theorem ooe_abs7_grenzen :
    anspruch { musterKrank with grund := .sonstiger } 15 = some .voll ∧
    anspruch { musterKrank with grund := .sonstiger } 16 = some .haelfte ∧
    anspruch { musterKrank with grund := .sonstiger } 30 = some .haelfte ∧
    anspruch { musterKrank with grund := .sonstiger } 31 = some .nichts ∧
    anspruch { musterKrank with grund := .sonstiger, dienstMonate := 0 } 1 = some .nichtGeregelt := by decide

/-- § 29 Abs 8: Im Beschäftigungsverbot gebühren keine Bezüge. -/
theorem beschaeftigungsverbot_ohne_bezug :
    anspruch { musterKrank with grund := .beschaeftigungsverbot } 1 = some .nichts := by decide

/-- § 29 Abs 6: Beim Dienstunfall lautet die Antwort an keinem Tag „nichts“. -/
theorem dienstunfall_nie_nichts (l : Lage) (tag : Nat) (h : l.grund = .dienstunfall) : anspruch l tag ≠ some .nichts := by
  unfold anspruch
  simp only [h]
  repeat' split
  all_goals simp

example : anspruch { musterKrank with grund := .dienstunfall } 500 ≠ some .nichts :=
  dienstunfall_nie_nichts _ 500 rfl

/-- § 29 Abs 9: die Jahresfrist einer ununterbrochenen Verhinderung ab ihrem Beginn als früherer und späterer möglicher letzter
Tag (Lesarten). `none`, wenn sie unterbrochen war (dann rechnet Abs 9 Satz 2 die Zeiten zusammen, was nicht gerechnet ist), und
für Vertragslehrer II L (§ 69 Abs 1 und 6).
@key 10000420/p29/abs9 -/
def jahresfrist (lehrerIIL ununterbrochen : Bool) (beginn : Datum) : Option (Datum × Datum) :=
  if ununterbrochen && !lehrerIIL then some (Datum.vortag (Datum.plusJahre beginn 1), Datum.plusJahre beginn 1) else none

/-- § 29 Abs 9: letzter Tag des Dienstverhältnisses nach der Verständigung. Erfolgt sie spätestens drei Monate vor dem Fristende,
bleibt es beim Fristende, sonst sind es drei Monate ab der Verständigung. `none`, wenn die Fortsetzung vereinbart wurde oder der
Dienst rechtzeitig wieder angetreten ist. -/
def ende (fristende verstaendigung : Datum) (fortsetzungVereinbart dienstWiederAngetreten : Bool) : Option Datum :=
  if fortsetzungVereinbart || dienstWiederAngetreten then none
  else
    let spaet := Datum.plusMonate verstaendigung 3
    some (if Datum.le spaet fristende then fristende else spaet)

/-- Verständigung drei Monate vor dem Fristende lässt es stehen, ein Tag später verschiebt das Ende. -/
theorem ende_bei_spaeter_verstaendigung :
    ende ⟨2027, 3, 1⟩ ⟨2026, 12, 1⟩ false false = some ⟨2027, 3, 1⟩ ∧
    ende ⟨2027, 3, 1⟩ ⟨2026, 12, 2⟩ false false = some ⟨2027, 3, 2⟩ ∧
    ende ⟨2027, 3, 1⟩ ⟨2027, 2, 15⟩ false false = some ⟨2027, 5, 15⟩ ∧
    ende ⟨2027, 3, 1⟩ ⟨2026, 12, 2⟩ true false = none ∧
    ende ⟨2027, 3, 1⟩ ⟨2026, 12, 2⟩ false true = none := by decide

/-- Beginn am 2. März 2026: letzter Tag 1. oder 2. März 2027. -/
theorem jahresfrist_beispiel :
    jahresfrist false true ⟨2026, 3, 2⟩ = some (⟨2027, 3, 1⟩, ⟨2027, 3, 2⟩) ∧ jahresfrist false false ⟨2026, 3, 2⟩ = none ∧
    jahresfrist true true ⟨2026, 3, 2⟩ = none := by decide

-- Dienstunfall: bis zum Ende der vollen Bezüge (42 Tage) `voll`, danach `offen`, auch mit angerechneten Zeiten
example : anspruch { musterKrank with grund := .dienstunfall } 42 = some .voll ∧
    anspruch { musterKrank with grund := .dienstunfall } 43 = some .offen ∧
    anspruch { musterKrank with grund := .dienstunfall, angerechnet := 240 } 2 = some .voll ∧
    anspruch { musterKrank with grund := .dienstunfall, angerechnet := 240 } 3 = some .offen ∧
    anspruch { musterKrank with gewicht := 4 } 63 = some .voll := by decide
-- Krankheit mit 40 angerechneten Tagen: ein Viertel bis zum 44. Tag, dann nichts
example : anspruch { musterKrank with angerechnet := 240 } 44 = some .viertel ∧
    anspruch { musterKrank with angerechnet := 240 } 45 = some .nichts := by decide

end AustrianLawLean.OoeLVBG.Dienstverhinderung
