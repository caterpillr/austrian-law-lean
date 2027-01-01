import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenland: Krähenvögelgesetz 2024 (Aaskrähen und Elstern): Eingriffszeitraum, Höchstzahlen, Methoden, Berechtigte, Strafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20001469, Gesamttext in Kraft am 1. Jänner 2027 (Abruf 31. Dezember 2026,
Zwischenspeicher `.ris-cache/GF_LrBgld_20001469_2027-01-01.html`). Dokumentnummern je Paragraph: § 1 `LBG40026730`, § 2 `LBG40026731`,
§ 3 `LBG40026732`, § 4 `LBG40026733`, § 5 `LBG40026734`, § 6 `LBG40026735`, § 7 `LBG40026736`, § 8 `LBG40026737`, § 9 `LBG40026738`,
§ 10 `LBG40026739`. Alle Bestimmungen gelten seit 4. Juli 2024 (RIS-Index); ältere Fassungen gibt es nicht.

## Annahmen (Lesarten)

* § 2 Abs 1 bis 3: Gezählt werden jedenfalls alle seit dem 1. August des laufenden Zeitraums erlegten Stücke; Abs 1 und 2 erlauben
  in der Zeit bis 15. März „insgesamt maximal“ die Höchstzahl, der Jahreswechsel beginnt die Zählung nicht neu. Was Abs 3 mit
  „dem Jahr zuzuordnen, in dem die Erlegungen erfolgt sind“ darüber hinaus anordnet (etwa eine Zählung je Kalenderjahr), bleibt
  offen und wird nicht gerechnet.
* § 8 Abs 2 nennt die Höchstzahl „gemäß § 2 Abs. 1 und 2“; dass der Rahmen auch bei einer nach § 7 herabgesetzten Zahl gilt, ist
  eine Lesart.
* § 4 Abs 2: §§ 60 und 95 Abs 1 und 2 Bgld. JagdG 2017 sind anzuwenden; sie sind nicht gelesen und kommen als eine Eingabe herein.
  Das übrige Jagd-, Artenschutz- und Unionsrecht ist nicht geprüft.
* Eine Erlegung ist nur zulässig (`ja`), wenn Zeitraum, Methode, Berechtigung, Höchstzahl und § 4 Abs 2 zusammen erfüllt sind
  (`erlegungZulaessig`); die Höchstzahl allein sagt nur, dass das Kontingent offen ist (`kontingentOffen`).
* § 3 Abs 3: Eine Ausnahme für Lebendfallen (kleiner Elsterfang, nordische Krähenfalle) setzt einen Bescheid voraus. Andere
  Fallen sind ausnahmslos verboten (Lesart: „grundsätzlich verboten“ hat keine weitere Ausnahme im Wortlaut).
* § 8 Abs 1 und Abs 2 treffen dieselbe Handlung, wenn eine Erlegung bei erfüllter Höchstzahl ohne Eintrag geschieht. Der Text
  sagt nicht, welche Strafnorm vorgeht; das Modell gibt beide Rahmen an, ohne einen zu wählen (`strafenBeiErfuellterHoechstzahl`).

## Rechtsprechung

Suche nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh, Justiz): kein Rechtssatz gefunden. Ein Verfahren nach § 3 Abs 3 (Bescheid
über Lebendfallen) ist nicht bekannt, das Modell stützt sich nur auf den Wortlaut.

## Befunde

* Eine Aaskrähe, die am 31. Juli erlegt wird, liegt außerhalb des Eingriffszeitraums; am 1. August liegt sie innerhalb
  (`eingriff_31_juli`, `eingriff_1_august`). Am 15. März ja, am 16. März nein (`eingriff_15_maerz`, `eingriff_16_maerz`).
* Sind 3 500 Aaskrähen erlegt, ist die nächste Erlegung unzulässig; bei 3 499 ist die 3 500. noch zulässig
  (`erlegung_3499`, `erlegung_3500`). Für Elstern gilt 500 (`elster_500`). Bei Gefährdung des Bestands oder wenn die Schäden
  ausbleiben, hat die Landesregierung die Höchstzahlen herabzusetzen oder die Erlegung einzustellen (§ 7, Pflicht); die Prüfung
  liest die herabgesetzte Grenze (`verordnung_senkt`). Zeitraum, Methode, Berechtigung und Kontingent müssen zusammen passen
  (`erlegung_gesamt`).
* Ist das Kontingent einmal erfüllt, bleibt jede weitere Erlegung desselben Zeitraums unzulässig (`kontingent_erfuellt_bleibt`).
* Eine Lebendfalle ohne Bescheid ist nicht zulässig; mit Bescheid ist sie es nur für die beiden genannten Fallenarten
  (`falle_ohne_bescheid`, `falle_andere`).
* Strafrahmen: Verstoß gegen § 5 Abs 1 oder 2 bis 1 100 Euro (`strafe_abs1_maximum`), bei erfüllter Höchstzahl 360 bis 3 600 Euro
  (`strafe_abs2`); der Text setzt keine Untergrenze für den Verstoß nach Abs 1.
* Eine Verordnung nach § 7 kann die Höchstzahl nur herabsetzen, nie erhöhen (`hoechstzahlAktuell_le`).

## Nicht modelliert

* § 1 (Ziel, Ausnahme von Art. 5 der VS-Richtlinie): Zweckbestimmung; die Ausnahmebedingungen der Richtlinie sind nicht gelesen.
* § 3 Abs 3 Satz 2 bis 4 und Abs 4, 5 (Bescheidinhalt, Kundmachung auf dem Informationssystem, sechs Wochen Bereitstellung,
  zwei Wochen Zustellfiktion, Rechtsmittel der Umweltorganisationen): Verfahrens- und Fristenrecht, nicht gerechnet.
* § 4 Abs 2 (Inhalt der §§ 60 und 95 Abs 1, 2 Bgld. JagdG 2017): nicht gelesen; ob eingehalten, ist die Eingabe `jagdrecht`.
* § 5 Abs 1 (unverzügliche Eintragung in die Abschussliste): Verwaltungspflicht ohne Frist; nicht gerechnet. Die eingetragene Zahl ist Eingabe `erlegtBisher`.
* § 6 (Monitoring, Schadenserkundung, Evaluierung alle sechs Jahre): Aufgaben der Landesregierung ohne Rechtsfolge für Jäger.
* § 7 (Pflicht zur Verordnung, wenn die Voraussetzungen vorliegen): nur die Wirkung der Verordnung als Eingabe der Höchstzahl
  (`hoechstzahlAktuell`); ob die Voraussetzungen vorliegen, entscheidet das Modell nicht.
* § 9 Abs 1 (Verweis auf die jeweils geltenden Landesgesetze): kein eigener Tatbestand.

## Geltungsbeginn

Das Gesetz gilt seit dem 4. Juli 2024. Für Tage davor gibt `geltend` den Wert `false`.

## Stellen

@nicht-modelliert 20001469/p1: Zweck und Bezug zur Vogelschutzrichtlinie, ohne Tatbestand
@nicht-modelliert 20001469/p2/abs3: Zuordnung der Zahlen zum Jagdjahr; die Zählung ist als Lesart in der Eingabe `erlegtBisher`, eine Zählung je Kalenderjahr bleibt offen
@nicht-modelliert 20001469/p3/abs3/satz3: Inhalt des Bescheids; der Bescheid ist Eingabe in `methodeZulaessig`
@nicht-modelliert 20001469/p3/abs3/satz4-5: Bewilligung je Jagdrevier; Teil des Bescheids, Eingabe
@nicht-modelliert 20001469/p3/abs3/satz6-8: Beteiligung der Umweltorganisationen mit Frist von vier Wochen, Verfahrensrecht ohne Folge für Jäger
@nicht-modelliert 20001469/p3/abs4: Bereitstellung sechs Wochen, Zustellfiktion zwei Wochen, Verfahrensrecht der Umweltorganisationen
@nicht-modelliert 20001469/p3/abs5: Rechtsmittelbefugnis der Umweltorganisationen
@nicht-modelliert 20001469/p5/abs1: unverzügliche Eintragung; die Zahl ist Eingabe `erlegtBisher`, die Strafe steht in § 8 Abs 1
@nicht-modelliert 20001469/p6: Monitoring und Evaluierung durch die Landesregierung
@nicht-modelliert 20001469/p9: Verweise auf Landesgesetze und Umsetzung der Richtlinie
@nicht-modelliert 20001469/p10: Inkrafttreten, als `gesetzBeginn`

-/

namespace AustrianLawLean.BgldKraehenG

-- Modultabelle: §§ 2 bis 8 Burgenländisches Krähenvögelgesetz 2024 (Gesetzesnummer 20001469) | `imEingriffszeitraum`, `kontingent_erfuellt_bleibt`, `strafe_abs2`


open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der geltenden Fassung (Tag nach der Kundmachung, RIS-Index): 4. Juli 2024. -/
def gesetzBeginn : Datum := ⟨2024, 7, 4⟩

/-- Gilt das Gesetz am Stichtag? Vor dem 4. Juli 2024 gab es diese Fassung nicht. -/
def geltend (stichtag : Datum) : Bool := Datum.le gesetzBeginn stichtag

/-- Die geschützten Arten nach § 1 und § 2. -/
inductive Art where
  /-- Aaskrähen (Nebelkrähe, Rabenkrähe und Hybriden), § 2 Abs 1. -/
  | aaskraehe
  /-- Elstern, § 2 Abs 2. -/
  | elster
  deriving DecidableEq, Repr

/-- § 2 Abs 1 (Aaskrähen: 3 500 Stück) und Abs 2 (Elstern: 500 Stück), ohne Verordnung nach § 7. -/
def hoechstzahl : Art → Nat
  | .aaskraehe => 3500
  | .elster => 500

/-- § 2 Abs 1 und 2: Eingriffszeitraum vom 1. August bis 15. März, beide Tage eingeschlossen. Lesart: Monate 8 bis 12 sowie
    1 und 2 ganz, März bis zum 15. Tag.
    @key 20001469/p2/abs1
    @key 20001469/p2/abs2 -/
def imEingriffszeitraum (d : Datum) : Bool :=
  decide (8 ≤ d.monat) || decide (d.monat ≤ 2) || (decide (d.monat = 3) && decide (d.tag ≤ 15))

/-- § 7: Liegen die Voraussetzungen vor, hat die Landesregierung die Höchstzahlen herabzusetzen oder die Erlegung einzustellen;
    die Verordnung kann die Zahl nicht erhöhen. Ohne Verordnung gilt § 2.
    @key 20001469/p7/t1/satz1
    @nicht-modelliert 20001469/p7/t1/satz2: jährliche Evaluierung der Verordnung, Aufgabe der Landesregierung -/
def hoechstzahlAktuell (art : Art) (verordnung : Option Nat) : Nat :=
  match verordnung with
  | none => hoechstzahl art
  | some z => min z (hoechstzahl art)

/-- § 2 Abs 1 und 2, § 5 Abs 2 Satz 2: Ist das Kontingent noch nicht erfüllt? Die Zahl ist die seit dem 1. August des laufenden
    Zeitraums eingetragene Anzahl. `true` sagt nur, dass die Höchstzahl nicht entgegensteht (siehe `erlegungZulaessig`).
    @key 20001469/p5/abs2/satz2
    @key 20001469/p5/abs2/satz1 -/
def kontingentOffen (art : Art) (verordnung : Option Nat) (erlegtBisher : Nat) : Bool :=
  decide (erlegtBisher < hoechstzahlAktuell art verordnung)

/-- Eine Erlegung bei erfüllter Höchstzahl (§ 8 Abs 2 Tatbestand). -/
def erfuelltBeiErlegung (art : Art) (verordnung : Option Nat) (erlegtBisher : Nat) : Bool :=
  !kontingentOffen art verordnung erlegtBisher

/-- Die Fallenart nach § 3 Abs 3: Lebendfallen mit Ausnahmebescheid oder andere. -/
inductive Fallenart where
  /-- Kleiner Elsterfang (Lebendfalle). -/
  | kleinerElsterfang
  /-- Nordische Krähenfalle (Lebendfalle). -/
  | nordischeKraehenfalle
  /-- Jede andere Falle: grundsätzlich verboten. -/
  | andere
  deriving DecidableEq, Repr

/-- Methoden der Erlegung nach § 3. Die Eingaben sind Tatsachen oder Wertungen, die der Fall festlegt. -/
inductive Methode where
  /-- § 3 Abs 1: mit zugelassener Jagdwaffe und geeigneter Munition (Wertung). -/
  | schusswaffe (zugelassen : Wertung)
  /-- § 3 Abs 2: Beschuss von Nestern, verboten. -/
  | nestBeschuss
  /-- § 3 Abs 2: Einsatz von Netzen, verboten. -/
  | netz
  /-- § 3 Abs 2: lebende Lockvögel, verboten. -/
  | lebenderLockvogel
  /-- § 3 Abs 3: Falle; Lebendfallen nur mit Bescheid (Wertung: der Bescheid mit den Auflagen liegt vor). -/
  | falle (art : Fallenart) (bescheid : Wertung)
  deriving Repr

/-- § 3 Abs 1 bis 3: Ist die Methode zulässig?
    @key 20001469/p3/abs1
    @key 20001469/p3/abs2
    @key 20001469/p3/abs3/satz1
    @key 20001469/p3/abs3/satz2 -/
def methodeZulaessig : Methode → Wertung
  | .schusswaffe z => z
  | .nestBeschuss => nein
  | .netz => nein
  | .lebenderLockvogel => nein
  | .falle .andere _ => nein
  | .falle _ b => b

/-- Berechtigte nach § 4 Abs 1: Jagdausübungsberechtigte nach § 2 Bgld. JagdG 2017 und Inhaber von Jagderlaubnisscheinen,
    die sie ermächtigt haben. -/
inductive Stellung where
  /-- Jagdausübungsberechtigte (§ 2 Bgld. JagdG 2017, nicht gelesen: Eingabe in der Form des Falls). -/
  | jagdausuebungsberechtigt
  /-- Inhaber eines Jagderlaubnisscheins; die Ermächtigung ist Wertung. -/
  | jagderlaubnisschein (ermaechtigt : Wertung)
  /-- Alle anderen Personen. -/
  | sonstige
  deriving Repr

/-- § 4 Abs 1: Berechtigung zur Erlegung.
    @key 20001469/p4/abs1 -/
def berechtigt : Stellung → Wertung
  | .jagdausuebungsberechtigt => ja
  | .jagderlaubnisschein e => e
  | .sonstige => nein

/-- § 2 bis § 5: Ist die Erlegung am Tag `tag` zulässig? Alle Voraussetzungen zusammen: Eingriffszeitraum, Methode, Berechtigung,
    § 4 Abs 2 (`jagdrecht`: §§ 60 und 95 Abs 1, 2 Bgld. JagdG 2017 eingehalten) und offenes Kontingent. Vor dem 4. Juli 2024
    `offen`. `ja` heißt: nach diesem Gesetz zulässig; übriges Jagd- und Artenschutzrecht ist nicht geprüft.
    @key 20001469/p4/abs2 -/
def erlegungZulaessig (tag : Datum) (art : Art) (methode : Methode) (stellung : Stellung) (jagdrecht : Wertung)
    (verordnung : Option Nat) (erlegtBisher : Nat) : Wertung :=
  if !geltend tag then offen
  else und (ofBool (imEingriffszeitraum tag))
    (und (methodeZulaessig methode)
      (und (berechtigt stellung) (und jagdrecht (ofBool (kontingentOffen art verordnung erlegtBisher)))))

/-- § 8 Abs 1: Verstoß gegen § 5 Abs 1 oder 2, Geldstrafe bis zu 1 100 Euro (in Cent). Eine Untergrenze nennt der Text nicht.
    Der Rahmen sagt nicht, ob jemand strafbar ist (Alter ab 14, Verschulden, §§ 4, 5 VStG).
    @key 20001469/p8/abs1 -/
def strafe_abs1_maximum : Nat := 110000

/-- § 8 Abs 2: Erlegung bei erfüllter Höchstzahl, Geldstrafe von 360 Euro bis 3 600 Euro (in Cent).
    @key 20001469/p8/abs2 -/
def strafe_abs2 : Nat × Nat := (36000, 360000)

/-- Die beiden Strafrahmen, wenn eine Erlegung bei erfüllter Höchstzahl ohne Eintrag geschieht (Lesart: der Text sagt nicht,
    welche Norm vorgeht). Die Rahmen werden nebeneinander genannt, nicht gewählt. -/
def strafenBeiErfuellterHoechstzahl (art : Art) (verordnung : Option Nat) (erlegtBisher : Nat) : Option (Nat × Nat × Nat) :=
  if erfuelltBeiErlegung art verordnung erlegtBisher then some (strafe_abs2.1, strafe_abs2.2, strafe_abs1_maximum) else none

/-! ## Sätze -/

/-- 1. August ist der erste Tag des Eingriffszeitraums. -/
theorem eingriff_1_august : imEingriffszeitraum ⟨2026, 8, 1⟩ = true := by decide

/-- 31. Juli liegt vor dem Eingriffszeitraum. -/
theorem eingriff_31_juli : imEingriffszeitraum ⟨2026, 7, 31⟩ = false := by decide

/-- 15. März ist noch im Eingriffszeitraum (eingeschlossen). -/
theorem eingriff_15_maerz : imEingriffszeitraum ⟨2027, 3, 15⟩ = true := by decide

/-- 16. März liegt nach dem Eingriffszeitraum. -/
theorem eingriff_16_maerz : imEingriffszeitraum ⟨2027, 3, 16⟩ = false := by decide

/-- Der Jahreswechsel gehört zum Eingriffszeitraum (Erlegung am 1. Jänner 2027). -/
theorem eingriff_jahreswechsel : imEingriffszeitraum ⟨2027, 1, 1⟩ = true := by decide

/-- Bei 3 499 bisher erlegten Aaskrähen darf noch eine erlegt werden (die 3 500.). -/
theorem erlegung_3499 : kontingentOffen .aaskraehe none 3499 = true := by decide

/-- Bei 3 500 bisher erlegten Aaskrähen ist die nächste Erlegung unzulässig: das Kontingent ist erfüllt. -/
theorem erlegung_3500 : kontingentOffen .aaskraehe none 3500 = false := by decide

/-- § 7: Eine Verordnung auf 3 000 setzt die Grenze herab; ab 3 000 bisher erlegten ist die nächste Erlegung unzulässig. -/
theorem verordnung_senkt : kontingentOffen .aaskraehe (some 3000) 3000 = false := by decide

/-- Elstern: bei 500 bisher erlegten ist das Kontingent erfüllt. -/
theorem elster_500 : kontingentOffen .elster none 500 = false := by decide

/-- Ist das Kontingent erfüllt, bleibt jede weitere Erlegung unzulässig. -/
theorem kontingent_erfuellt_bleibt (art : Art) (v : Option Nat) (n m : Nat) (h : hoechstzahlAktuell art v ≤ n) (hm : n ≤ m) :
    kontingentOffen art v m = false := by
  unfold kontingentOffen
  have hn : ¬ (m < hoechstzahlAktuell art v) := by omega
  simp [hn]

/-- Alle Voraussetzungen zusammen ergeben `ja`; jede einzelne fehlende ergibt `nein`, eine offene bleibt offen, vor dem Gesetz
    ist es offen. -/
theorem erlegung_gesamt :
    erlegungZulaessig ⟨2026, 9, 1⟩ .aaskraehe (.schusswaffe ja) .jagdausuebungsberechtigt ja none 0 = ja ∧
    erlegungZulaessig ⟨2027, 3, 16⟩ .aaskraehe (.schusswaffe ja) .jagdausuebungsberechtigt ja none 0 = nein ∧
    erlegungZulaessig ⟨2026, 9, 1⟩ .aaskraehe .netz .jagdausuebungsberechtigt ja none 0 = nein ∧
    erlegungZulaessig ⟨2026, 9, 1⟩ .aaskraehe (.schusswaffe ja) .sonstige ja none 0 = nein ∧
    erlegungZulaessig ⟨2026, 9, 1⟩ .aaskraehe (.schusswaffe ja) .jagdausuebungsberechtigt nein none 0 = nein ∧
    erlegungZulaessig ⟨2026, 9, 1⟩ .aaskraehe (.schusswaffe ja) .jagdausuebungsberechtigt ja none 3500 = nein ∧
    erlegungZulaessig ⟨2026, 9, 1⟩ .aaskraehe (.schusswaffe ja) (.jagderlaubnisschein offen) ja none 0 = offen ∧
    erlegungZulaessig ⟨2024, 1, 1⟩ .aaskraehe (.schusswaffe ja) .jagdausuebungsberechtigt ja none 0 = offen := by
  decide

/-- Eine Verordnung nach § 7 kann die Höchstzahl nicht über die gesetzliche setzen. -/
theorem hoechstzahlAktuell_le (art : Art) (v : Option Nat) : hoechstzahlAktuell art v ≤ hoechstzahl art := by
  unfold hoechstzahlAktuell
  cases v with
  | none => exact Nat.le_refl _
  | some z => exact Nat.min_le_right _ _

/-- **Ausgewiesen (nur Definition).** Eine Falle, die nicht Lebendfalle nach § 3 Abs 3 ist, bleibt verboten, auch mit einem Bescheid. -/
theorem falle_andere (b : Wertung) : methodeZulaessig (.falle .andere b) = nein := rfl

/-- **Ausgewiesen (nur Definition).** Eine Lebendfalle ohne Bescheid ist nicht zulässig. -/
theorem falle_ohne_bescheid : methodeZulaessig (.falle .kleinerElsterfang nein) = nein := rfl

/-- **Ausgewiesen (nur Definition).** Netze sind nach § 3 Abs 2 verboten, unabhängig von allen anderen Angaben. -/
theorem netz_verboten : methodeZulaessig .netz = nein := rfl

/-- **Ausgewiesen (nur Definition).** § 8 Abs 2: der Rahmen von 360 bis 3 600 Euro in Cent. -/
theorem strafe_abs2_rahmen : strafe_abs2 = (36000, 360000) := rfl

/-- Für eine Erlegung bei erfüllter Höchstzahl nennt das Modell beide Rahmen, und zwar beide. -/
theorem strafen_beide_genannt (art : Art) (v : Option Nat) (n : Nat) (h : hoechstzahlAktuell art v ≤ n) :
    strafenBeiErfuellterHoechstzahl art v n = some (strafe_abs2.1, strafe_abs2.2, strafe_abs1_maximum) := by
  unfold strafenBeiErfuellterHoechstzahl erfuelltBeiErlegung kontingentOffen
  have hn : ¬ (n < hoechstzahlAktuell art v) := by omega
  simp [hn]

/-! ## Grenzfälle (Mutationsprüfung)

Gleichwertige Überlebende: keine bekannt.
-/

/-- Geltungsbeginn, Höchstzahl der Elstern, Februar, verbotene Methoden, Strafrahmen. -/
example : geltend ⟨2024, 7, 4⟩ = true ∧
    geltend ⟨2024, 7, 3⟩ = false ∧
    kontingentOffen .elster none 499 = true ∧
    kontingentOffen .elster none 500 = false ∧
    imEingriffszeitraum ⟨2027, 2, 20⟩ = true ∧
    methodeZulaessig .nestBeschuss = nein ∧
    methodeZulaessig .lebenderLockvogel = nein ∧
    strafe_abs1_maximum = 110000 := by
  decide +kernel

end AustrianLawLean.BgldKraehenG
