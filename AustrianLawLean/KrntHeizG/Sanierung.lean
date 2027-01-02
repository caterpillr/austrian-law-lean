import AustrianLawLean.KrntHeizG.Verordnung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Heizungsanlagenverordnung (K-HeizVO): Sanierungsfristen (§ 21)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Heizungsanlagenverordnung – K-HeizVO (Gesetzesnummer 20000402), Fassung vom
2. Jänner 2027: § 21 (`LKT40016453`), seit 1. Dezember 2019. Abgerufen am 2. Jänner 2027.

Zitate (wörtlich, Auszug):
* Abs 1: „Werden die Grenzwerte gemäß Abschnitt 3 nicht eingehalten, ist die Feuerungsanlage oder das Blockheizkraftwerk innerhalb von längstens acht Wochen ab dem Zeitpunkt der Feststellung dieses Mangels zu sanieren.“
* Abs 1a: „die erforderlichen Maßnahmen so rasch zu setzen, dass die Grenzwerte ohne vermeidbare Verzögerungen wieder eingehalten werden.“
* Abs 2: „verlängert sich die in Abs. 1 festgesetzte Frist, falls die Behebung des Mangels nicht durch eine Wartung oder Reparatur erfolgen kann“
* Abs 3: „Für Anlagen und Bauteile von Anlagen, die vor Inkrafttreten der gegenständliche Verordnung bereits rechtmäßig errichtet oder eingebaut wurden (Altanlagen) verlängert sich die in Abs. 1 genannte Frist“
* Abs 6: „Nach Abschluss der Sanierung der Anlage ist diese innerhalb von vier Wochen einer neuerlichen Überprüfung durch die Behörde zu unterziehen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 21 gilt in der gelesenen Fassung seit 1. Dezember 2019. Die Fassung davor (`LKT40016420`) ließ die Verlängerung nicht nur unter 1 MW zu
und zog die Stufen für Altanlagen anders; für einen Mangel, der vor dem 1. Dezember 2019 festgestellt wurde, antwortet das Modell `none`.

## Betriebsvorschriften des Bundes

§ 5a nimmt Anlagen unter Gewerbe-, Abfallwirtschafts- und Elektrizitätsrecht des Bundes aus, § 2 Abs 3 K-HeizG für seinen
6. Abschnitt auch solche unter Kesselrecht. Die Eingabe `bundesrecht` erfasst alle vier.

## Kundmachung nach dem gelesenen Text

LGBl Nr. 72/2026 (19. November 2026) ändert unter anderem das Kärntner Heizungsanlagengesetz, nach seinem Titel nicht die K-HeizVO. Sein
Text wurde nicht gelesen. Die am 2. Jänner 2027 abgerufene konsolidierte Fassung des Gesetzes weist noch keine Fassung daraus aus.

## Lesarten

* **Überschreitung in Prozent:** „um mehr als 100 %“ wird relativ zum Grenzwert gelesen (doppelter Wert). Beim Abgasverlust, der selbst in
  Prozent gemessen wird, ist auch die Zählung in Prozentpunkten möglich. Das Modell rechnet beide; stimmen sie nicht überein, ist die
  Höchstfrist `offen`.
* **Altanlage:** Errichtet oder eingebaut vor dem 1. April 2015, dem Inkrafttreten der Verordnung (nicht der Novelle 2019), und
  rechtmäßig.
* **Zwei Stufen zugleich (Abs 3):** Z 1 („400 %“ bei CO oder „100 %“ beim Abgasverlust) und Z 2 (über 100 % CO oder über 20 % Verlust)
  verbinden die Merkmale mit „oder“. Treffen beide zu, sagt der Text nicht, welche Höchstfrist gilt: `offen`.
* **Abs 2 und Abs 3 zugleich:** Beide verlängern die Frist des Abs 1; eine Altanlage verliert durch Abs 2 nichts. Es gilt die längste
  Verlängerung, die zutrifft.
* **Mittelgroße Feuerungsanlagen:** (nicht Blockheizkraftwerke) Abs 1a weicht von Abs 1 ab; die Verlängerungen knüpfen an die Frist des Abs 1. Eine mittelgroße Altanlage, auf
  die eine Stufe des Abs 3 passt, ist daher `offen`.
* **Samstag, Sonntag, Feiertag:** § 21 sagt nicht, ob das Fristende verschoben wird. Fällt der rechnerische Tag auf einen freien Tag,
  ist bis zum rechnerischen Tag rechtzeitig, nach dem verschobenen verspätet, dazwischen `offen`.
* **Frühjahr 2020:** Ob die COVID-19-Gesetze diese Fristen hemmen, entscheidet das Modell nicht: Lief eine Frist in die Zeit vom
  22. März bis 30. April 2020, ist ein Überschreiten um höchstens 40 Tage `offen` (`krntheizg_fruehjahr_2020`).
* **Höchstfrist:** Die verlängerte Frist ist eine Obergrenze („höchstens“); die Frist im Einzelfall steht im Prüfbericht (Abs 7 Z 5). Bis zum
  Ende der acht Wochen ist jedenfalls rechtzeitig, dazwischen hängt es vom Bericht ab (`offen`).

## Rechtsprechung

Keine Entscheidung gefunden (abgefragt am 2. Jänner 2027): Die Suchen nach ‚K-HeizVO‘ und ‚Heizungsanlagenverordnung‘ in den Rechtssätzen
und Entscheidungstexten von VwGH, LVwG und VfGH ergaben nichts; beim OGH wurden nur die Rechtssätze abgefragt, ebenfalls ohne Treffer.

## Befunde

* **Abgasverlust und CO aus verschiedenen Stufen** (`alt_zwei_stufen_offen`): Überschreitet eine Altanlage bei CO die Werte um 500 % und
  beim Abgasverlust um 50 %, passen die Zwei-Jahres- und die Fünf-Jahres-Stufe.
* **Kleine Überschreitung, lange Frist** (`alt_kleine_ueberschreitung`): Eine Altanlage unter 1 MW mit geringer Überschreitung, die erneuert werden
  muss, bekommt bis zu acht Jahre, eine neuere Anlage unter 1 MW höchstens fünf.

## Nicht modelliert

* Abs 4: andere Mängel sind binnen einer im Prüfbericht festgesetzten Frist zu beheben.
* Abs 5 und 7: Übermittlung des Prüfberichts an Bürgermeister und Daten an die Landesregierung.
* Der Beseitigungsauftrag der Behörde (§ 26 K-HeizG) und die Strafbestimmungen.
* Ob eine Behebung durch Wartung oder Reparatur möglich ist, ob eine Erneuerung nötig ist und ob eine Anlage rechtmäßig errichtet wurde,
  sind Eingaben.

@nicht-modelliert 20000402/p21/abs4: Frist setzt das Prüforgan im Einzelfall fest.
@nicht-modelliert 20000402/p21/abs5: Übermittlung an den Bürgermeister; Verfahren.
@nicht-modelliert 20000402/p21/abs7: Datenübermittlung an die Landesregierung; Verfahren.
-/

-- Modultabelle: § 21 K-HeizVO (Sanierungsfrist bei überschrittenen Grenzwerten: acht Wochen, Verlängerung auf zwei, fünf oder acht Jahre, Nachprüfung) | `acht_wochen_frist`, `alt_zwei_stufen_offen`, `neuere_anlage_fristen`

namespace AustrianLawLean.KrntHeizG.Sanierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KrntHeizG.Begriffe

/-- Inkrafttreten der Verordnung (Stammfassung): Davor errichtete Anlagen sind Altanlagen (§ 21 Abs 3). -/
def voInKraft : Datum := ⟨2015, 4, 1⟩

/-- Gemessene Werte und Grenzwerte. CO und Abgasverlust in einer beliebigen gemeinsamen Einheit; beim Abgasverlust Zehntelprozent
(200 sind 20 %), damit die Zählung in Prozentpunkten möglich ist. -/
structure Messwerte where
  co : Nat
  coGrenze : Nat
  /-- Abgasverlust in Zehntelprozent. -/
  verlust : Nat
  /-- Grenzwert des Abgasverlusts in Zehntelprozent. -/
  verlustGrenze : Nat
  /-- Größte Überschreitung der übrigen Emissionsgrenzwerte (außer CO) in Prozent des Grenzwerts; 0, wenn keiner überschritten ist. -/
  sonstigeUeberschreitung : Nat
  deriving DecidableEq, Repr

/-- `gemessen` überschreitet `grenze` um mehr als `p` Prozent des Grenzwerts. -/
def umMehrAls (gemessen grenze p : Nat) : Bool := decide (grenze * (100 + p) < gemessen * 100)

/-- Der Abgasverlust überschreitet den Grenzwert um mehr als `p`: relativ (`relativ`) oder in Prozentpunkten. -/
def verlustMehrAls (relativ : Bool) (m : Messwerte) (p : Nat) : Bool :=
  if relativ then umMehrAls m.verlust m.verlustGrenze p else decide (m.verlustGrenze + 10 * p < m.verlust)

/-- Ist überhaupt ein Grenzwert überschritten (Abs 1)? -/
def ueberschritten (m : Messwerte) : Bool :=
  decide (m.coGrenze < m.co) || decide (m.verlustGrenze < m.verlust) || decide (0 < m.sonstigeUeberschreitung)

/-- Höchstfrist der Sanierung. -/
inductive Hoechstfrist where
  /-- Abs 1: acht Wochen ab der Feststellung. -/
  | achtWochen
  /-- Abs 1a: ohne vermeidbare Verzögerungen (keine feste Zahl). -/
  | ohneVermeidbareVerzoegerung
  /-- Abs 2 und 3: höchstens `n` Jahre. -/
  | jahre (n : Nat)
  /-- Der Wortlaut lässt mehrere Antworten zu. -/
  | offen
  deriving DecidableEq, Repr

/-- Tatsachen zum Mangel und zur Anlage. -/
structure Fall where
  /-- Tag der Feststellung des Mangels. -/
  festgestellt : Datum
  /-- Brennstoffwärmeleistung in kW. -/
  brennstoffwaerme : Nat
  /-- Blockheizkraftwerk statt Feuerungsanlage. Abs 1a gilt nur für mittelgroße Feuerungsanlagen (§ 3 Z 22 und 38a K-HeizG nehmen
  stationäre Verbrennungskraftmaschinen aus). -/
  bhkw : Bool
  /-- Die Behebung ist durch Wartung oder Reparatur möglich. -/
  wartungGenuegt : Bool
  /-- Für die Sanierung muss die Anlage ganz oder ein wesentlicher Bauteil erneuert werden. -/
  erneuerungNoetig : Bool
  /-- Errichtet oder eingebaut am. -/
  errichtet : Datum
  /-- Die Errichtung war rechtmäßig. -/
  rechtmaessig : Bool
  /-- Die Messwerte. -/
  mess : Messwerte
  /-- Betriebsvorschriften des Bundes (Gewerbe-, Abfallwirtschafts- oder Elektrizitätsrecht, § 5a): § 21 gilt dann nicht. -/
  bundesrecht : Bool
  deriving DecidableEq, Repr

/-- § 21 Abs 3: Altanlage.
@key 20000402/p21/abs3 -/
def altanlage (f : Fall) : Bool := Datum.lt f.errichtet voInKraft && f.rechtmaessig

/-- § 21 Abs 2: Verlängerung für Anlagen unter 1 MW in Jahren (`none`: keine).
@key 20000402/p21/abs2 -/
def jahreAbs2 (relativ : Bool) (f : Fall) : Option Nat :=
  if !decide (f.brennstoffwaerme < 1000) || f.wartungGenuegt || !f.erneuerungNoetig then none
  else if !umMehrAls f.mess.co f.mess.coGrenze 100 && decide (f.mess.sonstigeUeberschreitung ≤ 100)
      && !verlustMehrAls relativ f.mess 20 then some 5
  else some 2

/-- § 21 Abs 3: Stufen für Altanlagen, die erneuert werden müssen. Liefert die passenden Höchstfristen in Jahren.
@key 20000402/p21/abs3 -/
def jahreAbs3 (relativ : Bool) (f : Fall) : List Nat :=
  if !altanlage f || !f.erneuerungNoetig then [] else
  let z1 := umMehrAls f.mess.co f.mess.coGrenze 400 || verlustMehrAls relativ f.mess 100
  let z2 := (umMehrAls f.mess.co f.mess.coGrenze 100 && !umMehrAls f.mess.co f.mess.coGrenze 400)
    || (verlustMehrAls relativ f.mess 20 && !verlustMehrAls relativ f.mess 100)
  let z3 := !umMehrAls f.mess.co f.mess.coGrenze 100 && !verlustMehrAls relativ f.mess 20
  (if z1 then [2] else []) ++ (if z2 then [5] else []) ++ (if z3 then [8] else [])

/-- § 21 Abs 1a: mittelgroße Feuerungsanlage (kein Blockheizkraftwerk). -/
def mittelgrossFeuerung (f : Fall) : Bool := !f.bhkw && mittelgross f.brennstoffwaerme

/-- Die in Betracht kommenden Höchstfristen unter einer Lesart der Verlustzählung. -/
def kandidaten (relativ : Bool) (f : Fall) : List Hoechstfrist :=
  match jahreAbs3 relativ f with
  | [] =>
    [if mittelgrossFeuerung f then .ohneVermeidbareVerzoegerung
     else match jahreAbs2 relativ f with
       | some n => .jahre n
       | none => .achtWochen]
  | l =>
    (if mittelgrossFeuerung f then [.ohneVermeidbareVerzoegerung] else [])
      ++ l.map fun n => .jahre (max n ((jahreAbs2 relativ f).getD 0))

/-- Höchstfrist unter einer Lesart der Verlustzählung; bei mehreren Kandidaten `offen`. -/
def hoechstfristBei (relativ : Bool) (f : Fall) : Hoechstfrist :=
  match kandidaten relativ f with
  | [h] => h
  | _ => .offen

/-- §§ 21 Abs 1 bis 3: die Höchstfrist. `none`: Betriebsvorschriften des Bundes (§ 5a), Mangel vor dem 1. Dezember 2019 festgestellt, oder kein Grenzwert überschritten (dann
greift § 21 Abs 1 nicht). Weichen die beiden Lesarten zur Verlustzählung ab, ist die Antwort `offen`.
@key 20000402/p21/abs1
@key 20000402/p21/abs1a
@key 20000402/p21/abs2
@key 20000402/p21/abs3 -/
def hoechstfrist (f : Fall) : Option Hoechstfrist :=
  if f.bundesrecht || Datum.lt f.festgestellt Verordnung.giltAb || !ueberschritten f.mess then none else
  some (if hoechstfristBei true f = hoechstfristBei false f then hoechstfristBei true f else .offen)

/-- Das Ende einer Frist, die am rechnerischen Tag `d` endet: rechnerisch oder, auf einem freien Tag, verschoben (Lesart offen). -/
def endeOffen (d : Datum) : Ende :=
  Ende.aus d.toTag (endeAvgOderArt5 d).spaet

/-- § 21 Abs 1: Ende der acht Wochen (56 Tage ab der Feststellung).
@key 20000402/p21/abs1 -/
def achtWochenEnde (festgestellt : Datum) : Ende := endeOffen (Datum.plusTage festgestellt 56)

/-- Frühjahr 2020: Lief die Frist (Beginn `beginn`, rechnerisches Ende höchstens `e`) in die Zeit vom 22. März bis 30. April 2020, ist ein
`nein` für 40 Tage nach dem Ende `offen` (ob die COVID-19-Gesetze diese Frist hemmen, wird nicht entschieden). -/
def covidOffen (beginn : Datum) (e : Ende) (tag : Datum) (w : Wertung) : Wertung :=
  if w = .nein ∧ Datum.le beginn ⟨2020, 4, 30⟩ = true ∧ (⟨2020, 3, 22⟩ : Datum).toTag ≤ e.spaet ∧ tag.toTag ≤ e.spaet + 40
  then .offen else w

/-- Rechtzeitigkeit unter einer in Betracht kommenden Höchstfrist. -/
def beurteile (f : Fall) (fertig : Datum) (h : Hoechstfrist) : Wertung :=
  let acht := achtWochenEnde f.festgestellt
  match h with
  | .achtWochen => covidOffen f.festgestellt acht fertig (acht.rechtzeitig fertig.toTag)
  | .jahre n =>
    let ende := endeOffen (Datum.plusJahre f.festgestellt n)
    if acht.rechtzeitig fertig.toTag = .ja then .ja
    else if ende.rechtzeitig fertig.toTag = .nein then covidOffen f.festgestellt ende fertig .nein
    else .offen
  | .ohneVermeidbareVerzoegerung => .offen
  | .offen => .offen

/-- § 21 Abs 1 bis 3: Ist die Sanierung, abgeschlossen am `fertig`, rechtzeitig? Beurteilt wird unter jeder in Betracht kommenden
Höchstfrist beider Lesarten: Sagen alle `ja` oder alle `nein`, steht die Antwort fest, sonst ist sie `offen`.
@key 20000402/p21/abs1
@key 20000402/p21/abs2
@key 20000402/p21/abs3 -/
def rechtzeitig (f : Fall) (fertig : Datum) : Option Wertung :=
  if Datum.lt fertig f.festgestellt then none else
  (hoechstfrist f).map fun _ =>
    let ws := (kandidaten true f ++ kandidaten false f).map (beurteile f fertig)
    if ws.all (· = .ja) then .ja else if ws.all (· = .nein) then .nein else .offen

/-- § 21 Abs 6: Ende der vier Wochen für die neuerliche Überprüfung durch die Behörde nach Abschluss der Sanierung.
@key 20000402/p21/abs6 -/
def nachpruefungEnde (bundesrecht : Bool) (abschluss : Datum) : Option Ende :=
  if bundesrecht || Datum.lt abschluss Verordnung.giltAb then none else some (endeOffen (Datum.plusTage abschluss 28))

/-! ## Sätze -/

/-- Muster: CO 500 % und Abgasverlust 50 % über dem Grenzwert. -/
def musterZweiStufen : Messwerte :=
  { co := 10800, coGrenze := 1800, verlust := 300, verlustGrenze := 200, sonstigeUeberschreitung := 0 }

/-- Muster: Pelletkessel mit 30 kW, errichtet 2020, Mangel am 3. März 2027, erneuerbar nur durch Tausch; CO 2000 bei Grenze 1800,
Abgasverlust 20 % bei Grenze 19 %. -/
def musterFall : Fall :=
  { festgestellt := ⟨2027, 3, 3⟩, brennstoffwaerme := 30, bhkw := false, wartungGenuegt := false, erneuerungNoetig := true
    errichtet := ⟨2020, 6, 1⟩, rechtmaessig := true
    mess := { co := 2000, coGrenze := 1800, verlust := 200, verlustGrenze := 190, sonstigeUeberschreitung := 0 }
    bundesrecht := false }

/-- Acht Wochen ab Mittwoch, 3. März 2027, enden Mittwoch, 28. April. Bei Wartung oder ohne Erneuerung bleibt es bei acht Wochen:
am 28. April rechtzeitig, am 29. verspätet. -/
theorem acht_wochen_frist :
    hoechstfrist { musterFall with wartungGenuegt := true, erneuerungNoetig := false } = some .achtWochen ∧
      rechtzeitig { musterFall with wartungGenuegt := true, erneuerungNoetig := false } ⟨2027, 4, 28⟩ = some .ja ∧
      rechtzeitig { musterFall with wartungGenuegt := true, erneuerungNoetig := false } ⟨2027, 4, 29⟩ = some .nein := by
  decide +kernel

/-- Acht Wochen ab Samstag, 6. März 2027, enden rechnerisch am Samstag, 1. Mai: bis dahin rechtzeitig, am Montag, 3. Mai offen,
am 4. Mai verspätet. -/
theorem acht_wochen_samstag :
    rechtzeitig { musterFall with festgestellt := ⟨2027, 3, 6⟩, wartungGenuegt := true, erneuerungNoetig := false } ⟨2027, 5, 1⟩
        = some .ja ∧
      rechtzeitig { musterFall with festgestellt := ⟨2027, 3, 6⟩, wartungGenuegt := true, erneuerungNoetig := false } ⟨2027, 5, 3⟩
        = some .offen ∧
      rechtzeitig { musterFall with festgestellt := ⟨2027, 3, 6⟩, wartungGenuegt := true, erneuerungNoetig := false } ⟨2027, 5, 4⟩
        = some .nein := by
  decide +kernel

/-- Neuere Anlage unter 1 MW mit nötigem Tausch: bei geringer Überschreitung höchstens fünf Jahre, bei CO-Überschreitung über 100 %
höchstens zwei; ab 1 MW, mittelgroß, ohne feste Zahl. -/
theorem neuere_anlage_fristen :
    hoechstfrist musterFall = some (.jahre 5) ∧
      hoechstfrist { musterFall with mess := { musterFall.mess with co := 3600 } } = some (.jahre 5) ∧
      hoechstfrist { musterFall with mess := { musterFall.mess with co := 3601 } } = some (.jahre 2) ∧
      hoechstfrist { musterFall with mess := { musterFall.mess with sonstigeUeberschreitung := 101 } } = some (.jahre 2) ∧
      hoechstfrist { musterFall with brennstoffwaerme := 999 } = some (.jahre 5) ∧
      hoechstfrist { musterFall with brennstoffwaerme := 1000 } = some .ohneVermeidbareVerzoegerung ∧
      rechtzeitig { musterFall with brennstoffwaerme := 1000 } ⟨2027, 3, 4⟩ = some .offen := by
  decide +kernel

/-- Altanlage (errichtet vor dem 1. April 2015) mit geringer Überschreitung: höchstens acht Jahre; eine am 1. April 2015 oder nicht
rechtmäßig errichtete Anlage ist keine Altanlage. -/
theorem alt_kleine_ueberschreitung :
    hoechstfrist { musterFall with errichtet := ⟨2015, 3, 31⟩ } = some (.jahre 8) ∧
      hoechstfrist { musterFall with errichtet := ⟨2015, 4, 1⟩ } = some (.jahre 5) ∧
      hoechstfrist { musterFall with errichtet := ⟨2010, 1, 1⟩, rechtmaessig := false } = some (.jahre 5) := by
  decide +kernel

/-- Altanlage mit CO 200 % über dem Grenzwert: höchstens fünf Jahre; mit 500 % über dem Grenzwert und gleicher Verlustmessung
höchstens zwei. -/
theorem alt_co_stufen :
    hoechstfrist { musterFall with errichtet := ⟨2010, 1, 1⟩, mess := { musterFall.mess with co := 5400 } } = some (.jahre 5) ∧
      hoechstfrist { musterFall with errichtet := ⟨2010, 1, 1⟩, mess := { musterFall.mess with co := 10800 } }
        = some (.jahre 2) := by
  decide +kernel

/-- Altanlage mit CO 500 % und Abgasverlust 50 % über dem Grenzwert: Z 1 und Z 2 treffen zu, die Höchstfrist ist offen. -/
theorem alt_zwei_stufen_offen :
    hoechstfrist { musterFall with errichtet := ⟨2010, 1, 1⟩, mess := musterZweiStufen } = some .offen := by
  decide +kernel

/-- Steht die Antwort unter jeder Stufe fest, ist sie nicht offen: Bei zwei zutreffenden Stufen ist der Abschluss am Tag nach der
Feststellung rechtzeitig, der im Jahr 2040 verspätet. -/
theorem alt_zwei_stufen_sichere_antworten :
    rechtzeitig { musterFall with errichtet := ⟨2010, 1, 1⟩, mess := musterZweiStufen } ⟨2027, 3, 4⟩ = some .ja ∧
      rechtzeitig { musterFall with errichtet := ⟨2010, 1, 1⟩, mess := musterZweiStufen } ⟨2040, 1, 1⟩ = some .nein := by
  decide +kernel

/-- Ein Blockheizkraftwerk mit 2000 kW fällt nicht unter Abs 1a: ohne Verlängerung acht Wochen. -/
theorem bhkw_acht_wochen :
    hoechstfrist { musterFall with brennstoffwaerme := 2000, bhkw := true } = some .achtWochen ∧
      rechtzeitig { musterFall with brennstoffwaerme := 2000, bhkw := true } ⟨2028, 3, 3⟩ = some .nein := by
  decide +kernel

/-- Verlustzählung: 24,1 % bei Grenze 20 % ist relativ über 20 % (Faktor 1,2), in Prozentpunkten nicht; die Höchstfrist ist offen.
Bei 24,0 % sind sich beide einig. -/
theorem verlust_zaehlung_offen :
    hoechstfrist { musterFall with mess := { musterFall.mess with verlust := 241, verlustGrenze := 200 } } = some .offen ∧
      hoechstfrist { musterFall with mess := { musterFall.mess with verlust := 240, verlustGrenze := 200 } } = some (.jahre 5) := by
  decide +kernel

/-- Ohne Überschreitung und vor dem 1. Dezember 2019 keine Antwort. -/
theorem krntheizg_sanierung_grenzen :
    hoechstfrist { musterFall with mess := { musterFall.mess with co := 1800, verlust := 190 } } = none ∧
      hoechstfrist { musterFall with festgestellt := ⟨2019, 11, 30⟩ } = none ∧
      hoechstfrist { musterFall with festgestellt := ⟨2019, 12, 1⟩ } = some (.jahre 5) ∧
      hoechstfrist { musterFall with bundesrecht := true } = none := by
  decide +kernel

/-- Rechtzeitigkeit der verlängerten Frist: innerhalb der acht Wochen sicher, nach fünf Jahren sicher zu spät, dazwischen entscheidet
der Prüfbericht. -/
theorem verlaengert_rechtzeitig :
    rechtzeitig musterFall ⟨2027, 4, 28⟩ = some .ja ∧ rechtzeitig musterFall ⟨2027, 4, 29⟩ = some .offen ∧
      rechtzeitig musterFall ⟨2032, 3, 3⟩ = some .offen ∧ rechtzeitig musterFall ⟨2032, 3, 4⟩ = some .nein := by
  decide +kernel

/-- Mangel am 2. März 2020, Reparatur genügt: Die acht Wochen enden rechnerisch am 27. April 2020; ein Tag danach ist wegen des
Frühjahrs 2020 `offen`, nach 40 weiteren Tagen verspätet. Ein Abschluss vor der Feststellung ist unmöglich. -/
theorem krntheizg_fruehjahr_2020 :
    rechtzeitig { musterFall with festgestellt := ⟨2020, 3, 2⟩, wartungGenuegt := true, erneuerungNoetig := false } ⟨2020, 4, 28⟩
        = some .offen ∧
      rechtzeitig { musterFall with festgestellt := ⟨2020, 3, 2⟩, wartungGenuegt := true, erneuerungNoetig := false } ⟨2020, 6, 30⟩
        = some .nein ∧
      rechtzeitig musterFall ⟨2027, 3, 2⟩ = none := by
  decide +kernel

/-- Neuerliche Überprüfung: Abschluss am Freitag, 5. Februar 2027, Ende Freitag, 5. März. -/
theorem nachpruefung_frist :
    (nachpruefungEnde false ⟨2027, 2, 5⟩).map (fun e => (e.frueh, e.spaet)) = some ((⟨2027, 3, 5⟩ : Datum).toTag,
      (⟨2027, 3, 5⟩ : Datum).toTag) ∧ nachpruefungEnde false ⟨2019, 11, 30⟩ = none ∧ nachpruefungEnde true ⟨2027, 2, 5⟩ = none := by
  decide +kernel

end AustrianLawLean.KrntHeizG.Sanierung
