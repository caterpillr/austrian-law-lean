import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Veranstaltungsgesetz 2003: Begriffe (§ 2), Fahrdienst (§ 16 Abs 6, § 33 Abs 8)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000208; § 2 LTI40035853 (in Kraft seit 31. Jänner 2014), § 16
LTI40049212 (seit 6. Mai 2023), § 33 LTI40049218 (seit 6. Mai 2023); abgerufen am 26. Dezember 2026. CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 2 Abs 2 Satz 1: „Eine Veranstaltung gilt als öffentlich, wenn sie a) entweder Personen zugänglich ist, die vom Veranstalter nicht
persönlich geladen wurden, oder b) gegen Entgelt zugänglich ist oder zur Erzielung eines sonstigen wirtschaftlichen Vorteiles
durchgeführt wird, gleichgültig für welchen Zweck dieser bestimmt ist.“

§ 2 Abs 7 Satz 2: „Hinweise oder Ankündigungen, wonach die Erzielung eines Gewinnes ausgeschlossen wird, hindern die Einstufung
eines Gerätes als Glücksspielautomat nicht, wenn dieses Gerät nach seiner Art und Beschaffenheit eine Gewinnerzielung erwarten
lässt.“

§ 2 Abs 10: „Hobbyzug ist eine Kombination von einer Zugmaschine mit einer Bauartgeschwindigkeit von nicht mehr als 10 km/h und
einem oder mehreren Anhängewagen für Zwecke der Personenbeförderung.“

§ 16 Abs 6 Satz 1: „Der zur Ausübung eines Fiaker- oder Pferdemietwagenunternehmens oder zum Betrieb eines Hobbyzuges Berechtigte
darf im Fahrdienst nur Personen verwenden, die volljährig, im Hinblick auf ihre Tätigkeit entscheidungsfähig und im Besitz einer
Berechtigung zum Lenken von Personenkraftwagen sind.“

§ 33 Abs 8: „Der zur Ausübung eines Fiaker- oder Pferdemietwagenunternehmens oder zum Betrieb eines Hobbyzuges Berechtigte darf im
Fahrdienst weiterhin Personen verwenden, die nicht im Besitz einer Berechtigung zum Lenken von Personenkraftwagen sind, sofern sie
vor dem Inkrafttreten dieses Gesetzes bereits mehr als 180 Tage im Fahrdienst verwendet worden sind.“

## Geltungsbeginn

Jede Funktion nimmt den Tag (`stichtag`) und gibt vor dem Inkrafttreten der modellierten Fassung `none`. Die frühere Fassung des
§ 16 (bis 5. Mai 2023) nennt in Abs 4 einen anderen Verweis; der Fahrdienst (Abs 6) ist darin wortgleich, wird aber nicht vor dem
6. Mai 2023 beantwortet. § 2 ist seit 31. Jänner 2014 unverändert. Das Gesetz selbst gilt seit 1. Dezember 2003 (§ 34 Abs 1).

## Rechtsprechung

Gesucht am 26. Dezember 2026 im RIS nach der Norm ‚VeranstaltungsG Tir 2003‘ (VwGH 15, LVwG 31 Treffer; die Rechtssätze des VwGH zu
§§ 2, 16 und 32 gelesen). Zu § 2 Abs 4: Als Täter kommt nur der gesetzlich definierte Veranstalter in Betracht
»und nicht etwa ein "tatsächlicher" Veranstalter sein kann« (VwGH 2005/05/0150, ECLI:AT:VWGH:2007:2005050150.X01; zu § 32 Abs 1
lit d der damaligen Fassung). Zu § 2 Abs 7 in der damaligen Fassung (Geldspielautomat, nicht der heutige Glücksspielautomat): Ob ein Geldspielautomat vorliegt, ist nach § 2 Abs 7 und § 19 Abs 1 lit b zu
beurteilen; »diese Gesetzesbestimmungen räumen keinerlei Ermessen ein.« (VwGH 2005/05/0062, ECLI:AT:VWGH:2007:2005050062.X02).

## Annahmen und Lesarten

0. **Geltung:** Vorausgesetzt ist eine öffentliche Veranstaltung, für die das Gesetz gilt; die Ausnahmen des § 1 Abs 2 und 3
   sind nicht modelliert.
1. **Öffentlichkeit:** Abs 2 lit a und b werden als abschließende Liste gelesen (*Lesart*: „gilt als öffentlich, wenn“ nennt
   hinreichende Fälle; der Gegenschluss ist eine Lesart). Satz 2 (Vereinigung für ihre Mitglieder) ist ein eigener Fall.
2. **Spielautomat und Glücksspielautomat:** Die Entscheidung über das Ergebnis „ausschließlich oder überwiegend vom Zufall“ ist eine
   Wertung. Ein Gerät mit Zufallsentscheidung und zentraler Entscheidung nennt Abs 7 nicht (lit b „nicht zentralseitig“) und Abs 6
   lit b auch nicht (Gewinn oder Verlust nicht überwiegend zufallsabhängig): Das Ergebnis ist `keiner` (*Lesart* aus den beiden
   Definitionen; die Einordnung nach dem Glücksspielgesetz ist nicht modelliert).
3. **Gewinnerwartung (Abs 7 Satz 2):** Sie ersetzt für den Glücksspielautomaten das Ausfolgen oder In-Aussicht-Stellen, nicht für
   Abs 6 lit b (der Satz spricht nur vom Glücksspielautomaten). Lässt ein Gerät ohne Leistung eine Gewinnerzielung erwarten und
   ist es nicht danach Glücksspielautomat, ist das Ergebnis `offen`.
4. **Abs 6 lit a:** Ohne Leistung ist ein Gerät gegen Entgelt nur dann Spielautomat, wenn es der Unterhaltung dient (Eingabe).

## Befunde

* Ein Gerät, das Gewinne in Aussicht stellt, deren Verlust und Gewinn vom Zufall abhängen, ist nach dem Wortlaut
  Glücksspielautomat nur, wenn die Entscheidung im Gerät selbst fällt; bei zentraler Entscheidung nennt § 2 weder Spiel- noch
  Glücksspielautomat (`zentrale_entscheidung_keiner`).

## Nicht modelliert

* § 2 Abs 1 (Aufzählung der Veranstaltungsarten), Abs 5 (Betriebsanlage), Abs 8 (Landesausspielungen), Abs 11 und 12 (Stand der
  Technik, historisch gewachsene Veranstaltungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 16 Abs 6, 33 Abs 8 Tiroler Veranstaltungsgesetz (Öffentlichkeit, Veranstalter, Automaten, Fahrdienst) | `zentrale_entscheidung_keiner`, `fahrdienst_altfall`

namespace AustrianLawLean.TirVAG.Begriffe

open AustrianLawLean.Grundlagen
open Grundlagen.Wertung
open Wertung (ja nein offen)

/-- Inkrafttreten der modellierten Fassung des § 2. -/
def fassung2 : Datum := { jahr := 2014, monat := 1, tag := 31 }

/-- Inkrafttreten der modellierten Fassung des § 16 und des § 33. -/
def fassung16 : Datum := { jahr := 2023, monat := 5, tag := 6 }

/-- Die Tatsachen des § 2 Abs 2. -/
structure Zugang where
  /-- lit a: Personen zugänglich, die der Veranstalter nicht persönlich geladen hat. -/
  nichtPersoenlichGeladene : Bool
  /-- lit b: gegen Entgelt zugänglich. -/
  entgelt : Bool
  /-- lit b: zur Erzielung eines sonstigen wirtschaftlichen Vorteils durchgeführt. -/
  vorteil : Bool
  /-- Satz 2: Vereinigung für Mitglieder, deren Mitgliedschaft nur zum Zweck der Teilnahme erworben wird. -/
  mitgliedschaftNurZurTeilnahme : Bool
  deriving Repr

/-- § 2 Abs 2: Ist die Veranstaltung öffentlich? -/
def oeffentlich (stichtag : Datum) (z : Zugang) : Option Bool :=
  if Datum.le fassung2 stichtag then
    some (z.nichtPersoenlichGeladene || z.entgelt || z.vorteil || z.mitgliedschaftNurZurTeilnahme)
  else none

/-- Die Personen, die § 2 Abs 4 als Veranstalter bestimmt. -/
inductive Veranstalter where
  /-- lit a: wer angemeldet hat und nicht untersagt worden ist. -/
  | anmelder
  /-- lit b: Eigentümer oder sonst Verfügungsberechtigter. -/
  | eigentuemer
  /-- lit b zweiter Satzteil: Inhaber der gewerberechtlichen Bewilligung. -/
  | gewerbeinhaber
  /-- lit c: wer als Veranstalter auftritt oder anzusehen ist. -/
  | auftretender
  /-- lit c im Zweifel: Inhaber der Betriebsanlage. -/
  | betriebsanlagenInhaber
  /-- Das Gesetz benennt niemanden. -/
  | nichtBestimmt
  deriving DecidableEq, Repr

/-- Die drei Fälle des § 2 Abs 4. -/
inductive Art where
  /-- lit a: anmeldepflichtig; `angemeldet`: die Person hat sie angemeldet; `untersagt`: sie wurde ihr untersagt. -/
  | anmeldepflichtig (angemeldet untersagt : Bool)
  /-- lit b: nicht anmeldepflichtig in Gebäuden (§ 4 Abs 2 lit a). -/
  | inGebaeuden (imGewerbebetrieb : Bool)
  /-- lit c: sonstige nicht anmeldepflichtige; `auftretenderKlar`: es steht fest, wer als Veranstalter auftritt oder anzusehen ist. -/
  | sonstige (auftretenderKlar : Bool)
  deriving Repr

/-- § 2 Abs 4: Wer ist Veranstalter? -/
def veranstalter (stichtag : Datum) : Art → Option Veranstalter
  | a =>
    if Datum.le fassung2 stichtag then
      some (match a with
        | .anmeldepflichtig true false => .anmelder
        | .anmeldepflichtig _ _ => .nichtBestimmt
        | .inGebaeuden true => .gewerbeinhaber
        | .inGebaeuden false => .eigentuemer
        | .sonstige true => .auftretender
        | .sonstige false => .betriebsanlagenInhaber)
    else none

/-- Die Art eines Geräts nach § 2 Abs 6 und 7. -/
inductive Geraet where
  | spielautomat
  | gluecksspielautomat
  /-- Keine der beiden Definitionen. -/
  | keiner
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Geräts mit mechanischen oder elektronischen Vorrichtungen. -/
structure Geraetelage where
  gegenEntgelt : Bool
  /-- Abs 6 lit a: das Gerät dient nur der Unterhaltung. -/
  dientNurUnterhaltung : Bool
  /-- Eine vermögenswerte Leistung wird ausgefolgt oder in Aussicht gestellt. -/
  leistung : Bool
  /-- Abs 7 Satz 2: Art und Beschaffenheit lassen eine Gewinnerzielung erwarten, obwohl Hinweise sie ausschließen. -/
  gewinnerwartung : Bool
  /-- Die Entscheidung bzw. Gewinn oder Verlust hängen ausschließlich oder überwiegend vom Zufall ab. -/
  zufall : Wertung
  /-- Die Entscheidung fällt zentralseitig, nicht durch eine Vorrichtung im Gerät. -/
  zentralseitig : Bool
  deriving Repr

/-- § 2 Abs 6 und 7. Ein Gerät ohne Entgelt ist keines von beiden. Ohne Leistung ist es nach Abs 6 lit a Spielautomat, wenn es
nur der Unterhaltung dient; lässt es nach seiner Art eine Gewinnerzielung erwarten, ohne Glücksspielautomat zu sein, ist `offen`
(*Lesart*: ob es dann noch „nicht der Erzielung einer vermögenswerten Leistung dient“, sagt § 2 nicht). -/
def einstufung (stichtag : Datum) (g : Geraetelage) : Option Geraet :=
  if Datum.le fassung2 stichtag then
    some (if !g.gegenEntgelt then .keiner
      else if g.leistung then
        match g.zufall with
        | .ja => if g.zentralseitig then .keiner else .gluecksspielautomat
        | .nein => .spielautomat
        | .offen => .offen
      else if g.gewinnerwartung then
        match g.zufall with
        | .ja => if g.zentralseitig then .offen else .gluecksspielautomat
        | _ => .offen
      else if g.dientNurUnterhaltung then .spielautomat else .keiner)
  else none

/-- § 2 Abs 9: Werden die Kutschen an öffentlichen Orten bereitgehalten, ist es ein Fiakerunternehmen, sonst ein
Pferdemietwagenunternehmen. -/
inductive Fuhrwerk where
  | fiaker
  | pferdemietwagen
  deriving DecidableEq, Repr

/-- § 2 Abs 9: für ein Unternehmen, das Personen mit Pferdekutschen oder -schlitten befördert. -/
def fuhrwerk (stichtag : Datum) (anOeffentlichenOrtenBereitgehalten : Bool) : Option Fuhrwerk :=
  if Datum.le fassung2 stichtag then
    some (if anOeffentlichenOrtenBereitgehalten then .fiaker else .pferdemietwagen)
  else none

/-- § 2 Abs 10: Zugmaschine mit höchstens 10 km/h Bauartgeschwindigkeit und mindestens ein Anhängewagen für Personen. -/
def hobbyzug (stichtag : Datum) (bauartKmh anhaengerFuerPersonen : Nat) : Option Bool :=
  if Datum.le fassung2 stichtag then some (decide (bauartKmh ≤ 10) && decide (1 ≤ anhaengerFuerPersonen)) else none

/-- Eine Person im Fahrdienst. -/
structure Fahrer where
  volljaehrig : Bool
  entscheidungsfaehig : Wertung
  lenkberechtigungPkw : Bool
  /-- § 16 Abs 6 Satz 2: mit Pferden vertraut. -/
  mitPferdenVertraut : Wertung
  /-- § 33 Abs 8: Tage im Fahrdienst vor dem Inkrafttreten (1. Dezember 2003). -/
  tageVorInkrafttreten : Nat
  deriving Repr

/-- § 33 Abs 8: Darf die Person auch ohne Lenkberechtigung verwendet werden? -/
def altfahrer (f : Fahrer) : Bool := decide (180 < f.tageVorInkrafttreten)

/-- § 16 Abs 6 mit § 33 Abs 8: Erfüllt die Person die Voraussetzungen für den Fahrdienst? „darf nur“: `nein` schließt die Verwendung
aus, `ja` heißt nur, dass diese Voraussetzungen vorliegen. `pferde`: Fiaker- oder Pferdemietwagenunternehmen. -/
def fahrdienstVoraussetzungen (stichtag : Datum) (pferde : Bool) (f : Fahrer) : Option Wertung :=
  if Datum.le fassung16 stichtag then
    some (Wertung.und (Wertung.und (Wertung.und (Wertung.ofBool f.volljaehrig) f.entscheidungsfaehig)
      (Wertung.ofBool (f.lenkberechtigungPkw || altfahrer f)))
      (if pferde then f.mitPferdenVertraut else .ja))
  else none

/-- § 2 Abs 6 und 7: Mit Zufallsentscheidung außerhalb des Geräts nennt das Gesetz weder Spiel- noch Glücksspielautomat
(ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem zentrale_entscheidung_keiner (s : Datum) (g : Geraetelage) (hs : Datum.le fassung2 s = true) (he : g.gegenEntgelt = true)
    (hl : g.leistung = true) (hz : g.zufall = .ja) (hc : g.zentralseitig = true) : einstufung s g = some .keiner := by
  simp [einstufung, hs, he, hl, hz, hc]

/-- § 33 Abs 8: Ein Altfahrer mit mehr als 180 Tagen braucht keine Lenkberechtigung; alles andere gilt (ausgewiesen: folgt
unmittelbar aus der Definition). -/
theorem fahrdienst_altfall (s : Datum) (pferde : Bool) (f : Fahrer) (hs : Datum.le fassung16 s = true)
    (ha : 180 < f.tageVorInkrafttreten) (hv : f.volljaehrig = true) (he : f.entscheidungsfaehig = .ja)
    (hp : f.mitPferdenVertraut = .ja) : fahrdienstVoraussetzungen s pferde f = some .ja := by
  cases pferde <;> simp [fahrdienstVoraussetzungen, altfahrer, hs, ha, hv, he, hp, Wertung.und, Wertung.ofBool]

/-- Ein Stichtag für die Beispiele. -/
def beispielTag : Datum := { jahr := 2027, monat := 7, tag := 10 }

/-- Vereinsfest, zu dem nur persönlich Geladene kommen, ohne Entgelt und Vorteil, mit Mitgliedschaft nicht nur zur Teilnahme. -/
def beispielVereinsfest : Zugang :=
  { nichtPersoenlichGeladene := false, entgelt := false, vorteil := false, mitgliedschaftNurZurTeilnahme := false }

example : oeffentlich beispielTag beispielVereinsfest = some false := by decide +kernel
example : oeffentlich beispielTag { beispielVereinsfest with mitgliedschaftNurZurTeilnahme := true } = some true := by decide +kernel
example : oeffentlich beispielTag { beispielVereinsfest with nichtPersoenlichGeladene := true } = some true := by decide +kernel
example : oeffentlich beispielTag { beispielVereinsfest with entgelt := true } = some true := by decide +kernel
example : oeffentlich beispielTag { beispielVereinsfest with vorteil := true } = some true := by decide +kernel
example : oeffentlich ⟨2014, 1, 30⟩ beispielVereinsfest = none := by decide +kernel
example : veranstalter beispielTag (.anmeldepflichtig true false) = some .anmelder := by decide +kernel
example : veranstalter beispielTag (.anmeldepflichtig true true) = some .nichtBestimmt := by decide +kernel
example : veranstalter beispielTag (.anmeldepflichtig false false) = some .nichtBestimmt := by decide +kernel
example : veranstalter beispielTag (.inGebaeuden true) = some .gewerbeinhaber := by decide +kernel
example : veranstalter beispielTag (.inGebaeuden false) = some .eigentuemer := by decide +kernel
example : veranstalter beispielTag (.sonstige true) = some .auftretender := by decide +kernel
example : veranstalter beispielTag (.sonstige false) = some .betriebsanlagenInhaber := by decide +kernel

/-- Ein Gerät mit Geldgewinn, dessen Ausgang im Gerät vom Zufall entschieden wird. -/
def beispielGeraet : Geraetelage :=
  { gegenEntgelt := true, dientNurUnterhaltung := false, leistung := true, gewinnerwartung := false, zufall := .ja, zentralseitig := false }

example : einstufung beispielTag beispielGeraet = some .gluecksspielautomat := by decide +kernel
example : einstufung beispielTag { beispielGeraet with zentralseitig := true } = some .keiner := by decide +kernel
example : einstufung beispielTag { beispielGeraet with zufall := .nein } = some .spielautomat := by decide +kernel
example : einstufung beispielTag { beispielGeraet with zufall := .offen } = some .offen := by decide +kernel
example : einstufung beispielTag { beispielGeraet with leistung := false, dientNurUnterhaltung := true } = some .spielautomat := by
  decide +kernel
/-- Ein Warenautomat: keine Leistung im Sinn der Spiele, dient nicht der Unterhaltung. -/
example : einstufung beispielTag { beispielGeraet with leistung := false } = some .keiner := by decide +kernel
example : einstufung beispielTag { beispielGeraet with leistung := false, gewinnerwartung := true, zufall := .nein } = some .offen := by
  decide +kernel
example : einstufung beispielTag { beispielGeraet with leistung := false, gewinnerwartung := true } = some .gluecksspielautomat := by
  decide +kernel
example : einstufung beispielTag { beispielGeraet with gegenEntgelt := false } = some .keiner := by decide +kernel
example : fuhrwerk beispielTag true = some .fiaker ∧ fuhrwerk beispielTag false = some .pferdemietwagen := by decide +kernel
example : hobbyzug beispielTag 10 1 = some true := by decide +kernel
example : hobbyzug beispielTag 11 1 = some false := by decide +kernel
example : hobbyzug beispielTag 10 0 = some false := by decide +kernel

/-- Fahrer ohne Lenkberechtigung, mit 181 Tagen vor 2003. -/
def beispielAltfahrer : Fahrer :=
  { volljaehrig := true, entscheidungsfaehig := .ja, lenkberechtigungPkw := false, mitPferdenVertraut := .ja,
    tageVorInkrafttreten := 181 }

example : fahrdienstVoraussetzungen beispielTag true beispielAltfahrer = some .ja := by decide +kernel
example : fahrdienstVoraussetzungen beispielTag true { beispielAltfahrer with tageVorInkrafttreten := 180 } = some .nein := by decide +kernel
example : fahrdienstVoraussetzungen beispielTag true { beispielAltfahrer with mitPferdenVertraut := .nein } = some .nein := by
  decide +kernel
example : fahrdienstVoraussetzungen beispielTag false { beispielAltfahrer with mitPferdenVertraut := .nein } = some .ja := by
  decide +kernel
example : fahrdienstVoraussetzungen beispielTag false { beispielAltfahrer with volljaehrig := false } = some .nein := by decide +kernel
example : fahrdienstVoraussetzungen ⟨2023, 5, 5⟩ false beispielAltfahrer = none := by decide +kernel

example : einstufung beispielTag { beispielGeraet with zentralseitig := true } = some .keiner :=
  zentrale_entscheidung_keiner _ _ (by decide +kernel) rfl rfl rfl rfl
example : fahrdienstVoraussetzungen beispielTag true beispielAltfahrer = some .ja :=
  fahrdienst_altfall _ _ _ (by decide +kernel) (by decide) rfl rfl rfl

end AustrianLawLean.TirVAG.Begriffe
