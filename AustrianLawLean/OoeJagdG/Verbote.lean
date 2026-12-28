import AustrianLawLean.NOeJagdG.Verbote

/-!
# Oö. Jagdgesetz 2024: Sachliche und örtliche Verbote, Fallen (§§ 56, 60, 61, 89)

Fassung: RIS, Landesrecht Oberösterreich, Oö. Jagdgesetz 2024, Gesetzesnummer 20001285, abgefragt am 27. Dezember 2026:
§ 56 (`LOO40024780`), § 57 (`LOO40024781`), § 60 (`LOO40024784`), § 61 (`LOO40024785`), § 89 (`LOO40024813`).

Zitate:
* **§ 56 Abs 1:** „Das Legen von Selbstschüssen und Schlingen und die Verwendung von Tellereisen (Tritteisen), Fangeisen (Abzugeisen) und
  von tierquälerischen Fanggeräten ist verboten.“
* **§ 56 Abs 4:** „mindestens einmal täglich zu überprüfen.“
* **§ 60 Abs 1 Z 1:** „der Schrot- und Postenschuss - ausgenommen der Fangschuss - auf Schalenwild; das Verbot erfasst nicht den
  Postenschuss auf Schwarzwild;“
* **§ 60 Abs 1 Z 2:** „mit Patronen, bei denen die Auftreffenergie auf 100 m Entfernung weniger als 2.000 Joule, bei Rehwild weniger als
  1.000 Joule beträgt;“
* **§ 60 Abs 1 Z 5:** „als Nachtzeit gilt die Zeit von einer Stunde nach Sonnenuntergang bis eine Stunde vor Sonnenaufgang; das Verbot
  erfasst nicht die Jagd auf Wild im Sinn des § 57, Wildgänse, Wildenten und Schnepfen sowie auf den Auer- und Birkhahn;“
* **§ 60 Abs 1 Z 11:** „das Erlegen von Schalenwild bei Futterplätzen in einem Umkreis von 100 m rund um die Fütterung und in Ruhezonen
  gemäß § 52;“
* **§ 61 Abs 1:** „An Sonntagen und gesetzlichen Feiertagen sind Bewegungsjagden vor Beendigung des örtlichen
  Vormittagsgottesdienstes untersagt, es sei denn, dass die Bejagung so erfolgt, dass der Gottesdienst dadurch nicht gestört wird.“
* **§ 60 Abs 2:** „wenn diese 1. in den letzten drei Jahren durchgehend im Besitz einer gültigen Jagdkarte waren oder 2. einen vom Oö.
  Landesjagdverband abzuhaltenden Ausbildungskurs betreffend die Handhabung von Waffen mit künstlichen Nachtzielhilfen besucht haben.“
* **§ 61 Abs 4:** „spätestens drei Stunden vor Beginn der Bewegungsjagd das betroffene Gebiet an öffentlichen Wegen und Straßen durch
  Hinweistafeln entsprechend kenntlich zu machen.“
* **§ 89 Abs 5:** „Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine zitiert. Abgefragt am 27. Dezember 2026 (VwGH, Rechtssätze): ‚JagdG OÖ 2024 § 60‘ kein Treffer; ‚JagdG OÖ 2024‘ 11 Treffer
(10 gelesen: §§ 9, 43, 45, 84), keiner zu den §§ 56, 60 oder 61. ‚JagdG OÖ 1964 § 61‘ 2 Treffer, beide zum Verfahren.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Bleischrot auf dem Weg zur Jagd: § 60 Abs 1 Z 15 beginnt mit ‚in oder im Umkreis von 100 m von Feuchtgebieten‘, lit b nennt dann
  den Weg zur Jagd in Feuchtgebieten. Ob der Abstand auch für den Weg gilt, sagt der Wortlaut nicht: Weiter als 100 m weg ist das
  Ergebnis `offen`.

## Befunde

* **Schrot auf Schwarzwild (`posten_auf_schwarzwild`):** Der Postenschuss auf Schwarzwild ist frei, der Schrotschuss nicht.
* **Nachtzielhilfen für Schwarzwild (`schwarzwild_nachtzielhilfe_ohne_seuche`):** Mit Jagdkarte, drei Jahren Besitz oder Kurs und
  schriftlicher Zustimmung ist die Verwendung auch ohne festgestellten Ausbruch der Afrikanischen Schweinepest erlaubt.

Die Verbote des § 60 Abs 1 sind ohne die Ausnahmen gerechnet, die ein Bescheid (§ 60 Abs 3; Verordnung oder Bescheid nach §§ 43 und
44, Abs 4) zulassen kann, und das Nachtverbot ohne die Bewilligung für Rotwild (Abs 1 Z 5). `false` oder `nein` heißt nur: nicht
nach dieser Ziffer verboten, nicht erlaubt (Schonzeit, Abschussplan, §§ 42 und 61, § 56 Abs 5 und anderes bleiben).

## Geltungsbeginn

Das Gesetz gilt seit 1. April 2024 (§ 91 Abs 1). Die Formen `…Am` geben für frühere Tage `none`; die Funktionen ohne Tag geben
nur die Regel dieser Fassung wieder.

## Nicht modelliert

* § 56 Abs 2, 3 und 5 (Ausnahmebewilligung, Aufstellungsorte, Verordnung), § 60 Abs 1 Z 3 außer Magazin und Nachtzielhilfe
  (Waffen für Dauerfeuer, Luftdruckwaffen, abschraubbare Stutzen, Faustfeuerwaffen außer zum Fangschuss, Militärwaffen,
  unkenntlich gemachte Gewehre, Armbrust, Pfeil und Bogen und sonst ‚nicht üblich‘ sind nicht gerechnet), Z 4, 6 bis 10, 13 bis 14,
  § 60 Abs 3 und 4 (Bewilligungen), § 61 Abs 1 Satz 1 (Gefährdung, öffentliche Ruhe und Ordnung), Abs 2 und 3 (ruhende Jagd, Felder),
  § 57 Abs 3 (Besitzer).
* Welche Tiere Wild im Sinn des § 57 sind (die Art ist Eingabe: `Wild.beutegreiferSonst`), Verschulden, Strafbemessung, Verfall.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56, 60, 61, 89 Oö. Jagdgesetz 2024: Nachtjagd, Schrot- und Kugelschuss auf Schalenwild, Fütterung 100 m, Fallen, Bewegungsjagd | `posten_auf_schwarzwild`, `schwarzwild_nachtzielhilfe_ohne_seuche`

namespace AustrianLawLean.OoeJagdG.Verbote

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NOeJagdG.Verbote (nachtzeitAb)

/-- Inkrafttreten (§ 91 Abs 1). -/
def geltungAb : Datum := ⟨2024, 4, 1⟩

/-- Wird für den Tattag gerechnet? -/
def modelliert (tattag : Datum) : Bool := Datum.le geltungAb tattag

/-- Wildarten, soweit §§ 60 und 57 sie hier unterscheiden. -/
inductive Wild where
  | rehwild
  | rotwild
  /-- Anderes Schalenwild als Reh- und Schwarzwild. -/
  | sonstSchalenwild
  | schwarzwild
  | fuchsSteinBaummarder
  /-- Sonstiger Beutegreifer oder für Menschen gefährliches Wild im Sinn des § 57. -/
  | beutegreiferSonst
  /-- Auer- und Birkhahn, Wildgänse, Wildenten, Schnepfen. -/
  | federwildAusgenommen
  | sonstiges
  deriving DecidableEq, Repr

/-- Schalenwild. -/
def schalenwild : Wild → Bool
  | .rehwild | .rotwild | .sonstSchalenwild | .schwarzwild => true
  | _ => false

/-- § 60 Abs 1 Z 5: Das Nachtjagdverbot erfasst diese Arten nicht (Wild des § 57, Federwild der Aufzählung). -/
def nachtAusgenommen : Wild → Bool
  | .schwarzwild | .fuchsSteinBaummarder | .beutegreiferSonst | .federwildAusgenommen => true
  | _ => false

/-- § 60 Abs 1 Z 5: Greift das Nachtjagdverbot? Eine Stunde nach Sonnenuntergang bis eine Stunde vor Sonnenaufgang; am
    Grenzzeitpunkt offen. -/
def nachtverbot (w : Wild) (seitUntergang bisAufgang : Nat) : Wertung :=
  if nachtAusgenommen w then .nein else nachtzeitAb 60 seitUntergang bisAufgang

/-- § 60 Abs 1 Z 1: Schrot (`posten := false`) oder Posten auf Schalenwild. -/
def schrotVerbot (w : Wild) (posten fangschuss : Bool) : Bool :=
  schalenwild w && !fangschuss && !(posten && w == .schwarzwild)

/-- § 60 Abs 1 Z 2: Kugelschuss auf Schalenwild mit Randfeuer oder zu wenig Energie auf 100 m. -/
def kugelVerbot (w : Wild) (randfeuer fangschuss : Bool) (e100Joule : Nat) : Bool :=
  schalenwild w && !fangschuss && (randfeuer || decide (e100Joule < (if w == .rehwild then 1000 else 2000)))

/-- § 60 Abs 1 Z 3: Halbautomatische Waffe mit Magazin für mehr als zwei Patronen; nur gegenüber den Wildarten des § 43 Abs 5. -/
def halbautomatVerboten (artDes43Abs5 : Bool) (magazin : Nat) : Bool := artDes43Abs5 && decide (2 < magazin)

/-- Wer eine Nachtzielhilfe verwenden will (§ 60 Abs 2). -/
structure Schuetze where
  /-- Gültige Jagdkarte. -/
  jagdkarte : Bool
  /-- Vollendete Jahre durchgehenden Besitzes. -/
  jahreDurchgehend : Nat
  /-- Ausbildungskurs des Oö. Landesjagdverbandes. -/
  kurs : Bool
  /-- Schriftliche Zustimmung des Jagdausübungsberechtigten bzw. Jagdleiters. -/
  zustimmung : Bool

/-- § 60 Abs 2: Voraussetzungen der Person. -/
def nachtzielhilfePerson (p : Schuetze) : Bool :=
  p.jagdkarte && (decide (3 ≤ p.jahreDurchgehend) || p.kurs) && p.zustimmung

/-- § 60 Abs 1 Z 3 und Z 5, Abs 2: Ist eine Waffe mit künstlicher Nachtzielhilfe erlaubt? Bei Schwarzwild bei festgestelltem
    Ausbruch der Afrikanischen Schweinepest oder nach Abs 2; bei Füchsen und Stein- und Baummardern im Jänner und Februar; sonst nur
    bei Rotwild mit einer Bewilligung nach Z 5. `bewilligungFuerDiesesStueck`: Die Bewilligung erlaubt die Nachtzielhilfe und
    erfasst dieses Stück; nach Z 5 ist sie auf Kahlwild einzuschränken, außer der Zweck wird so nicht erreicht. Der
    Nachtabschuss nur durch Jagdausübungsberechtigte oder Jagdschutzorgan ist Voraussetzung. Gerechnet sind nur Z 3 und 5: `true`
    heißt nicht, dass künstliche Lichtquellen (Z 6, bei Wild aller Art) oder eine Zielbeleuchtung (Z 7, außer Lampen beim Schwarzwild)
    erlaubt sind. -/
def nachtzielhilfeErlaubt (w : Wild) (monat : Nat) (aspAusbruch bewilligungFuerDiesesStueck : Bool) (p : Schuetze) : Bool :=
  (bewilligungFuerDiesesStueck && w == .rotwild) || (w == .schwarzwild && (aspAusbruch || nachtzielhilfePerson p)) ||
    (w == .fuchsSteinBaummarder && (monat == 1 || monat == 2))

/-- § 60 Abs 1 Z 11: Schalenwild in 100 m um die Fütterung oder in einer Ruhezone. -/
def futterplatzVerbot (w : Wild) (meter : Nat) (ruhezone : Bool) : Bool :=
  schalenwild w && (decide (meter ≤ 100) || ruhezone)

/-- § 60 Abs 1 Z 12: Jagd von Kraftfahrzeugen (auch stehenden) und sich bewegenden anderen Fahrzeugen aus. -/
def fahrzeugVerbot (kraftfahrzeug anderesFahrzeugInBewegung : Bool) : Bool := kraftfahrzeug || anderesFahrzeugInBewegung

/-- § 60 Abs 1 Z 15: Bleischrot (mindestens 1 % Blei): Verschießen (lit a) und Mitführen während der Jagd (`jagdDort`) oder auf dem
    Weg zur Jagd in Feuchtgebieten (`wegDorthin`, lit b) in oder bis 100 m um Feuchtgebiete. Das Mitführen ist nicht verboten, wenn
    dargelegt werden kann, dass die Munition nur außerhalb verwendet wird. Auf dem Weg weiter als 100 m weg ist offen, ob der Abstand
    des Einleitungssatzes gilt (siehe Spannungen). `meter` ist der Abstand, 0 darin. -/
def bleischrotVerbot (bleiProzent meter : Nat) (verschiessen jagdDort wegDorthin nurAusserhalbDargelegt : Bool) : Wertung :=
  if bleiProzent < 1 then .nein
  else if decide (meter ≤ 100) && (verschiessen || ((jagdDort || wegDorthin) && !nurAusserhalbDargelegt)) then .ja
  else if wegDorthin && !nurAusserhalbDargelegt then .offen
  else .nein

/-- Fanggeräte nach § 56 Abs 1. -/
inductive Geraet where
  | selbstschuss
  | schlinge
  | tellereisen
  | fangeisen
  | tierquaelerisch
  | lebendfangfalle
  deriving DecidableEq, Repr

/-- § 56 Abs 1 und 2: Ist das Gerät verboten? `bewilligt` ist die Ausnahme der Landesregierung nach Abs 2 (nur Fangeisen und
    Schlingen), `ausnahme4344` eine Ausnahme in einem Bescheid oder einer Verordnung nach §§ 43 und 44 (Abs 1 Satz 2). -/
def fangVerboten (g : Geraet) (bewilligt ausnahme4344 : Bool) : Bool :=
  match g with
  | .selbstschuss | .tellereisen | .tierquaelerisch => !ausnahme4344
  | .schlinge | .fangeisen => !(bewilligt || ausnahme4344)
  | .lebendfangfalle => false

/-- § 56 Abs 4: Tägliche Kontrolle vor Ort; sie entfällt, wenn ein elektronisches System die Funktion nachweislich gewährleistet. -/
def taeglicheKontrolleNoetig (elektronischGewaehrleistet : Bool) : Bool := !elektronischGewaehrleistet

/-- § 61 Abs 4: Wurde das Gebiet spätestens drei Stunden vor Beginn der Bewegungsjagd kenntlich gemacht? -/
def warnungRechtzeitig (stundenVorher : Nat) : Bool := decide (3 ≤ stundenVorher)

/-- § 61 Abs 1 Satz 2: Bewegungsjagd an einem Sonntag oder gesetzlichen Feiertag vor Ende des örtlichen Vormittagsgottesdienstes.
    Verboten, außer die Jagd stört den Gottesdienst nicht (`gestoert`). `nein` heißt nur: nicht nach diesem Satz. -/
def bewegungsjagdVerboten (sonnOderFeiertag vorEndeGottesdienst : Bool) (gestoert : Wertung) : Wertung :=
  if sonnOderFeiertag && vorEndeGottesdienst then gestoert else .nein

/-- § 89 Abs 2: Geldstrafe bis 20 000 Euro (Z 16 und 19), Ersatzfreiheitsstrafe bis zwei Wochen. -/
def strafrahmen : Nat × Nat := (20000, 14)

/-- § 60 Abs 1 Z 1: Das Verbot erfasst den Postenschuss auf Schwarzwild nicht, den Schrotschuss schon. -/
theorem posten_auf_schwarzwild :
    schrotVerbot .schwarzwild true false = false ∧ schrotVerbot .schwarzwild false false = true ∧
    schrotVerbot .rehwild true false = true := by
  decide

/-- § 60 Abs 2: Ohne Seuchenfall genügen für Schwarzwild die Voraussetzungen der Person. -/
theorem schwarzwild_nachtzielhilfe_ohne_seuche (m : Nat) (p : Schuetze) (h : nachtzielhilfePerson p = true) :
    nachtzielhilfeErlaubt .schwarzwild m false false p = true := by
  simp [nachtzielhilfeErlaubt, h]

/-- § 60 Abs 1 Z 2: Ein Fangschuss unterliegt nicht den Energiegrenzen. -/
theorem fangschuss_ohne_energiegrenze (w : Wild) (r : Bool) (e : Nat) : kugelVerbot w r true e = false := by
  simp [kugelVerbot]

/-- § 60 Abs 1 Z 5: Für die ausgenommenen Arten greift das Nachtverbot nicht. -/
theorem ausgenommene_ohne_nachtverbot_ooe (w : Wild) (h : nachtAusgenommen w = true) (a b : Nat) : nachtverbot w a b = .nein := by
  simp [nachtverbot, h]

/-- Grenzfälle. -/
example :
    nachtverbot .rehwild 59 500 = .nein ∧ nachtverbot .rehwild 60 500 = .offen ∧ nachtverbot .rehwild 61 500 = .ja ∧
    nachtverbot .schwarzwild 500 500 = .nein ∧ nachtverbot .federwildAusgenommen 500 500 = .nein ∧
    kugelVerbot .rehwild false false 999 = true ∧ kugelVerbot .rehwild false false 1000 = false ∧
    kugelVerbot .sonstSchalenwild false false 1999 = true ∧ kugelVerbot .sonstSchalenwild false false 2000 = false ∧
    kugelVerbot .rehwild true false 5000 = true ∧ kugelVerbot .sonstiges true false 0 = false ∧
    halbautomatVerboten true 2 = false ∧ halbautomatVerboten true 3 = true ∧ halbautomatVerboten false 9 = false ∧
    futterplatzVerbot .rehwild 100 false = true ∧ futterplatzVerbot .rehwild 101 false = false ∧
    futterplatzVerbot .rehwild 500 true = true ∧ futterplatzVerbot .sonstiges 0 true = false := by
  decide

/-- Nachtzielhilfen, Fahrzeuge, Bleischrot, Fallen. -/
example :
    nachtzielhilfePerson ⟨true, 3, false, true⟩ = true ∧ nachtzielhilfePerson ⟨true, 2, false, true⟩ = false ∧
    nachtzielhilfePerson ⟨true, 0, true, true⟩ = true ∧ nachtzielhilfePerson ⟨true, 9, true, false⟩ = false ∧
    nachtzielhilfePerson ⟨false, 9, true, true⟩ = false ∧
    nachtzielhilfeErlaubt .fuchsSteinBaummarder 2 false false ⟨false, 0, false, false⟩ = true ∧
    nachtzielhilfeErlaubt .fuchsSteinBaummarder 3 false false ⟨false, 0, false, false⟩ = false ∧
    nachtzielhilfeErlaubt .rehwild 1 true false ⟨true, 9, true, true⟩ = false ∧
    nachtzielhilfeErlaubt .rotwild 5 false true ⟨false, 0, false, false⟩ = true ∧
    nachtzielhilfeErlaubt .rehwild 5 false true ⟨false, 0, false, false⟩ = false ∧
    nachtzielhilfeErlaubt .schwarzwild 5 true false ⟨false, 0, false, false⟩ = true ∧
    fahrzeugVerbot true false = true ∧ fahrzeugVerbot false true = true ∧ fahrzeugVerbot false false = false ∧
    bleischrotVerbot 1 100 true true false true = .ja ∧ bleischrotVerbot 1 101 true true false false = .nein ∧ bleischrotVerbot 0 0 true true true false = .nein ∧
    bleischrotVerbot 1 0 false true false true = .nein ∧ bleischrotVerbot 1 0 false true false false = .ja ∧ bleischrotVerbot 1 0 false false false false = .nein ∧
    bleischrotVerbot 1 100 false false true false = .ja ∧ bleischrotVerbot 1 101 false false true false = .offen ∧
    bleischrotVerbot 1 1000 false false true true = .nein ∧ bleischrotVerbot 1 1000 false true false false = .nein ∧
    fangVerboten .tellereisen true false = true ∧ fangVerboten .tellereisen false true = false ∧ fangVerboten .schlinge false false = true ∧ fangVerboten .schlinge true false = false ∧
    fangVerboten .fangeisen true false = false ∧ fangVerboten .lebendfangfalle false false = false ∧
    taeglicheKontrolleNoetig false = true ∧ taeglicheKontrolleNoetig true = false ∧
    warnungRechtzeitig 3 = true ∧ warnungRechtzeitig 2 = false ∧ strafrahmen = (20000, 14) ∧
    modelliert ⟨2024, 4, 1⟩ = true ∧ modelliert ⟨2024, 3, 31⟩ = false := by
  decide

/-- § 61 Abs 1 Satz 2: am Sonntag vor Ende des Gottesdienstes nach der Störung, sonst nicht nach diesem Satz. -/
theorem bewegungsjagd_am_sonntag :
    bewegungsjagdVerboten true true .ja = .ja ∧ bewegungsjagdVerboten true true .nein = .nein ∧
    bewegungsjagdVerboten true true .offen = .offen ∧ bewegungsjagdVerboten true false .ja = .nein ∧
    bewegungsjagdVerboten false true .ja = .nein := by
  decide

/-! ## Antwort für einen bestimmten Tag

Die Funktionen oben geben die Regel der gerechneten Fassung wieder. Für einen Fall nimmt man die Form `…Am`. -/

/-- Ein Ergebnis gilt nur ab `geltungAb`; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le geltungAb stichtag then some x else none

/-- `nachtverbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def nachtverbotAm (stichtag : Datum) (w : Wild) (seitUntergang bisAufgang : Nat) : Option Wertung :=
  amStichtag stichtag (nachtverbot w seitUntergang bisAufgang)

/-- `schrotVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def schrotVerbotAm (stichtag : Datum) (w : Wild) (posten fangschuss : Bool) : Option Bool :=
  amStichtag stichtag (schrotVerbot w posten fangschuss)

/-- `kugelVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def kugelVerbotAm (stichtag : Datum) (w : Wild) (randfeuer fangschuss : Bool) (e100Joule : Nat) : Option Bool :=
  amStichtag stichtag (kugelVerbot w randfeuer fangschuss e100Joule)

/-- `halbautomatVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def halbautomatVerbotenAm (stichtag : Datum) (artDes43Abs5 : Bool) (magazin : Nat) : Option Bool :=
  amStichtag stichtag (halbautomatVerboten artDes43Abs5 magazin)

/-- `nachtzielhilfeErlaubt` für den Tag `stichtag`; `none` vor `geltungAb`. Der Monat kommt aus dem Stichtag. -/
def nachtzielhilfeErlaubtAm (stichtag : Datum) (w : Wild) (aspAusbruch bewilligungFuerDiesesStueck : Bool) (p : Schuetze) : Option Bool :=
  amStichtag stichtag (nachtzielhilfeErlaubt w stichtag.monat aspAusbruch bewilligungFuerDiesesStueck p)

/-- `futterplatzVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def futterplatzVerbotAm (stichtag : Datum) (w : Wild) (meter : Nat) (ruhezone : Bool) : Option Bool :=
  amStichtag stichtag (futterplatzVerbot w meter ruhezone)

/-- `fahrzeugVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def fahrzeugVerbotAm (stichtag : Datum) (kraftfahrzeug anderesFahrzeugInBewegung : Bool) : Option Bool :=
  amStichtag stichtag (fahrzeugVerbot kraftfahrzeug anderesFahrzeugInBewegung)

/-- `bleischrotVerbot` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def bleischrotVerbotAm (stichtag : Datum) (bleiProzent meter : Nat) (verschiessen jagdDort wegDorthin nurAusserhalbDargelegt : Bool) : Option Wertung :=
  amStichtag stichtag (bleischrotVerbot bleiProzent meter verschiessen jagdDort wegDorthin nurAusserhalbDargelegt)

/-- `fangVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def fangVerbotenAm (stichtag : Datum) (g : Geraet) (bewilligt ausnahme4344 : Bool) : Option Bool :=
  amStichtag stichtag (fangVerboten g bewilligt ausnahme4344)

/-- `taeglicheKontrolleNoetig` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def taeglicheKontrolleNoetigAm (stichtag : Datum) (elektronischGewaehrleistet : Bool) : Option Bool :=
  amStichtag stichtag (taeglicheKontrolleNoetig elektronischGewaehrleistet)

/-- `warnungRechtzeitig` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def warnungRechtzeitigAm (stichtag : Datum) (stundenVorher : Nat) : Option Bool :=
  amStichtag stichtag (warnungRechtzeitig stundenVorher)

/-- `bewegungsjagdVerboten` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def bewegungsjagdVerbotenAm (stichtag : Datum) (sonnOderFeiertag vorEndeGottesdienst : Bool) (gestoert : Wertung) : Option Wertung :=
  amStichtag stichtag (bewegungsjagdVerboten sonnOderFeiertag vorEndeGottesdienst gestoert)

/-- `strafrahmen` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def strafrahmenAm (stichtag : Datum) : Option (Nat × Nat) :=
  amStichtag stichtag strafrahmen

/-- 31. März und 1. April 2024. -/
theorem stichtag_grenze_ooe_verbote :
    warnungRechtzeitigAm ⟨2024, 3, 31⟩ 3 = none ∧ warnungRechtzeitigAm ⟨2024, 4, 1⟩ 3 = some true := by decide

end AustrianLawLean.OoeJagdG.Verbote
