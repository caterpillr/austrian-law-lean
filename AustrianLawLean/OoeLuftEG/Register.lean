import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: Register für Anlagen ab 1 MW (§§ 18a, 52 Abs 12)

§ 18a Abs 1, 2, 3, 5 und 6, § 52 Abs 12, § 47 Abs 2 Z 5 und Abs 3 Z 1 und 4. Fassung: RIS, Gesamtfassung am
29. Dezember 2026 (Gesetzesnummer 20000208): § 18a `LOO40026793` (seit 1. Mai 2026), § 52 `LOO40019069` (seit
1. September 2018), § 47 `LOO40026803` (seit 1. Mai 2026).

Zitate (wörtlich, gekürzt mit […]):
* **§ 18a Abs 1** (`LOO40026793`): „Die Betreiberin bzw. der Betreiber einer Feuerungsanlage mit einer Brennstoffwärmeleistung von mindestens 1 MW hat sich vor der erstmaligen Inbetriebnahme mit folgenden Stammdaten im Onlineregister unter“ […] „zu registrieren“.
* **§ 18a Abs 2** (`LOO40026793`): „Eine Eintragung nach Abs. 1 ist nicht erforderlich, wenn die Anlage bereits auf Grund einer bundesrechtlichen Verpflichtung registriert worden ist.“
* **§ 18a Abs 3** (`LOO40026793`): „Änderungen der Daten sind unverzüglich über das Register zu melden. Die Einstellung der Tätigkeit ist innerhalb von einem Monat über das Register zu melden.“
* **§ 18a Abs 5** (`LOO40026793`): „Eine aus zwei oder mehreren Feuerungsanlagen mit einer Brennstoffwärmeleistung von mindestens 1 MW gebildete Kombination gilt als eine Feuerungsanlage“ […] „wenn“ […] „die Abgase dieser Feuerungsanlagen über einen gemeinsamen Fang abgeleitet werden oder“ […] „über einen gemeinsamen Fang abgeleitet werden können.“
* **§ 52 Abs 12** (`LOO40019069`): „dürfen nur dann weiterbetrieben werden, wenn dafür bei“ „Anlagen mit einer Brennstoffwärmeleistung von mehr als 5 MW bis zum 31. Dezember 2023,“ „Anlagen mit einer Brennstoffwärmeleistung von höchstens 5 MW bis zum 31. Dezember 2028“ […] „eine Anzeige nach diesem Landesgesetz eingebracht wurde.“
* **§ 47 Abs 2 und 3** (`LOO40026803`): „mit Geldstrafe bis zu 3.000 Euro zu bestrafen, wer“ bzw. „mit Geldstrafe bis zu 10.000 Euro zu bestrafen, wer“; Abs 3 Z 1 „als verfügungsberechtigte Person im Wiederholungsfall“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 52 Abs 11 und 12 gelten in dieser Fassung seit 1. September 2018. § 18a galt davor in der Fassung `LOO40019070`
(1. September 2018 bis 30. April 2026); die Funktionen zur Registrierungspflicht rechnen ab 1. September 2018. Die
Strafrahmen des § 47 werden für Taten ab dem 29. Mai 2024 genannt (Fassung `LOO40024990` bis 30. April 2026 mit
denselben Beträgen für diese beiden Ziffern), davor `none`. § 18a Abs 1 bis 3 und 5 lautet in der früheren Fassung gleich. Die Frist des
§ 52 Abs 11 (bis 20. Dezember 2018) ist abgelaufen. `vorInbetriebnahme`, `einstellungRechtzeitig`, `aufzubewahren`,
`kombinationLeistung` und `altanlageWeiterbetrieb` prüfen keinen Stichtag.

## Rechtsprechung

Am 28. Dezember 2026 nach dem Titel des Gesetzes abgefragt (Verwaltungsgerichtshof, Verfassungsgerichtshof,
Landesverwaltungsgerichte): kein Rechtssatz unter diesem Gesetz. Dieses Modul trifft keine Rechtsprechungsaussage.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 47 Abs 3 Z 4 hebt jede Übertretung nach Abs 2, die mit einer Anlage ab 1 MW zusammenhängt, auf 10.000 Euro. Die
  Pflicht zur Eintragung trifft nur solche Anlagen; dann bliebe für die 3.000 Euro des Abs 2 Z 5 und für das Merkmal
  ‚im Wiederholungsfall‘ in Abs 3 Z 1 kein Raum (`hoechststrafeCent` gibt beim ersten Mal `none`).

## Befunde

* **Altanlagen bis 5 MW haben noch bis Ende 2028 Zeit.** Eine Altanlage ab 1 MW, für die früher keine Bewilligungs- oder
  Anzeigepflicht bestand und die neu anzeigepflichtig wurde, darf nach der Frist nur weiterbetrieben werden, wenn die
  Anzeige eingebracht wurde. Die Frist endet für höchstens 5 MW mit dem 31. Dezember 2028, für mehr als 5 MW mit dem
  31. Dezember 2023 (`altanlage_ohne_anzeige`). Beide Tage sind Sonntage: Ob die Frist auf den 2. Jänner des Folgejahres
  rückt, ordnet das Gesetz nicht an; die Tage dazwischen sind `offen` (Lesart).
* **Die Kombination zählt nur Anlagen ab 1 MW.** Zwei Kessel mit je 600 kW an einem Fang werden nicht zu einer Anlage
  mit 1,2 MW (`kombination_kleine_anlagen`).

## Nicht modelliert

* Vorausgesetzt ist, dass die Anlage nicht der Richtlinie 2010/75/EU über Industrieemissionen unterliegt; für solche
  Anlagen gilt das Landesgesetz nicht (§ 2 Abs 5).
* § 52 Abs 11 (Registrierung schon bewilligter Anlagen bis 20. Dezember 2018, abgelaufen).
* § 18a Abs 1 Z 1 bis 6 (Inhalt der Eintragung), Abs 4 (Öffentlichkeit).
* Ob Änderungen unverzüglich gemeldet wurden (Wertung), ob die Abgase über einen gemeinsamen Fang abgeleitet werden
  können (Eingabe), ob eine Pflicht nach dem Landesgesetz LGBl. Nr. 65/2018 neu eingeführt wurde (Eingabe).
* § 47 außer den genannten Ziffern, die Verwaltungsstrafe im Einzelfall (VStG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 18a, 52 Abs 12, 47 Oö. LuftEG 2002 (Anlagenregister ab 1 MW, Altanlagen) | `altanlage_ohne_anzeige`, `kombination_kleine_anlagen`, `registrierung_grenze`

namespace AustrianLawLean.OoeLuftEG.Register

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (endeMitOderOhne)

/-- Erster Tag der gerechneten Registrierungspflicht.
@key 20000208/p18a@LOO40026793/abs6/satz1
@nicht-modelliert 20000208/p18a@LOO40026793/abs1/z1: Angaben bei der Registrierung; Inhalt des Registers, ohne eigene Rechtsfolge.
@nicht-modelliert 20000208/p18a@LOO40026793/abs1/z2: Angaben bei der Registrierung; Inhalt des Registers, ohne eigene Rechtsfolge.
@nicht-modelliert 20000208/p18a@LOO40026793/abs1/z3: Angaben bei der Registrierung; Inhalt des Registers, ohne eigene Rechtsfolge.
@nicht-modelliert 20000208/p18a@LOO40026793/abs1/z4: Angaben bei der Registrierung; Inhalt des Registers, ohne eigene Rechtsfolge.
@nicht-modelliert 20000208/p18a@LOO40026793/abs1/z5: Angaben bei der Registrierung; Inhalt des Registers, ohne eigene Rechtsfolge.
@nicht-modelliert 20000208/p18a@LOO40026793/abs1/z6: Angaben bei der Registrierung; Inhalt des Registers, ohne eigene Rechtsfolge.
@nicht-modelliert 20000208/p18a@LOO40026793/abs1/s1: Angaben bei der Registrierung; Inhalt des Registers, ohne eigene Rechtsfolge.
@nicht-modelliert 20000208/p18a@LOO40026793/abs3/satz1: Laufende Aktualisierung der Daten; das Gesetz nennt dafür hier keine Frist in Tagen, die das Modell rechnen könnte.
@nicht-modelliert 20000208/p18a@LOO40026793/abs4: Öffentlicher Zugang zu den Daten.
@nicht-modelliert 20000208/p18a@LOO40026793/abs6/z1: Aufzählung der aufzubewahrenden Unterlagen; gerechnet ist die Dauer aus Satz 1.
@nicht-modelliert 20000208/p18a@LOO40026793/abs6/z2: Aufzählung der aufzubewahrenden Unterlagen; gerechnet ist die Dauer aus Satz 1.
@nicht-modelliert 20000208/p18a@LOO40026793/abs6/z3: Aufzählung der aufzubewahrenden Unterlagen; gerechnet ist die Dauer aus Satz 1.
@nicht-modelliert 20000208/p18a@LOO40026793/abs6/z4: Aufzählung der aufzubewahrenden Unterlagen; gerechnet ist die Dauer aus Satz 1.
@nicht-modelliert 20000208/p18a@LOO40026793/abs6/z5: Aufzählung der aufzubewahrenden Unterlagen; gerechnet ist die Dauer aus Satz 1.
@nicht-modelliert 20000208/p18a@LOO40026793/abs6/s1: Aufzählung der aufzubewahrenden Unterlagen; gerechnet ist die Dauer aus Satz 1.
@nicht-modelliert 20000208/p52@LOO40019069/abs1: Übergang für Lagerbestände an Brennstoffen und Kleinfeuerstätten beim Inkrafttreten 2003.
@nicht-modelliert 20000208/p52@LOO40019069/abs2: Übergang für Lagerbestände an Brennstoffen und Kleinfeuerstätten beim Inkrafttreten 2003.
@nicht-modelliert 20000208/p52@LOO40019069/abs3: Übergang anhängiger Verfahren und alter Bewilligungen und Anzeigen; ob eine Anlage daraus als bewilligt gilt, ist in Gasanlagen Eingabe.
@nicht-modelliert 20000208/p52@LOO40019069/abs4: Übergang anhängiger Verfahren und alter Bewilligungen und Anzeigen; ob eine Anlage daraus als bewilligt gilt, ist in Gasanlagen Eingabe.
@nicht-modelliert 20000208/p52@LOO40019069/abs10: Übergang anhängiger Verfahren und alter Bewilligungen und Anzeigen; ob eine Anlage daraus als bewilligt gilt, ist in Gasanlagen Eingabe.
@nicht-modelliert 20000208/p52@LOO40019069/abs5: Erstmalige Überprüfung bestehender Heizungsanlagen nach dem Inkrafttreten 2003; Fristen abgelaufen.
@nicht-modelliert 20000208/p52@LOO40019069/abs6: Erstmalige Überprüfung bestehender Heizungsanlagen nach dem Inkrafttreten 2003; Fristen abgelaufen.
@nicht-modelliert 20000208/p52@LOO40019069/abs7: Übergang aus dem Gasgesetz und der Kehrordnung (Bezeichnungen, Verfahren, Bescheide, Rechtsverhältnisse).
@nicht-modelliert 20000208/p52@LOO40019069/abs8: Übergang aus dem Gasgesetz und der Kehrordnung (Bezeichnungen, Verfahren, Bescheide, Rechtsverhältnisse).
@nicht-modelliert 20000208/p52@LOO40019069/abs9: Übergang aus dem Gasgesetz und der Kehrordnung (Bezeichnungen, Verfahren, Bescheide, Rechtsverhältnisse).
@nicht-modelliert 20000208/p52@LOO40019069/abs11: Registrierung bereits bewilligter Anlagen bis 20. Dezember 2018; abgelaufen. -/
def inkraft : Datum := ⟨2018, 9, 1⟩

/-- § 18a Abs 1 und 2: Registrierung im Onlineregister erforderlich: mindestens 1 MW (in kW) und nicht schon auf Grund einer bundesrechtlichen Verpflichtung registriert. `none` vor dem 1. September 2018.
@key 20000208/p18a@LOO40026793/abs1/satz1
@key 20000208/p18a@LOO40026793/abs2/satz1 -/
def registrierungspflichtig (tag : Datum) (leistungKW : Nat) (bundesrechtlichRegistriert : Bool) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (decide (1000 ≤ leistungKW) && !bundesrechtlichRegistriert)

/-- § 18a Abs 1: „vor der erstmaligen Inbetriebnahme“. Vor dem Tag der Inbetriebnahme registriert ist rechtzeitig, danach nicht; am Tag selbst kommt es auf die Stunde an (`offen`). -/
def vorInbetriebnahme (registriert inbetriebnahme : Datum) : Wertung :=
  if Datum.lt registriert inbetriebnahme then .ja
  else if registriert = inbetriebnahme then .offen
  else .nein

/-- § 18a Abs 3 Satz 2: Die Einstellung der Tätigkeit ist „innerhalb von einem Monat“ zu melden. Zwischen dem rechnerischen Ende und dem nächsten Werktag `offen` (§ 33 Abs 2 AVG, § 903 ABGB; das Gesetz ordnet nichts an).
@key 20000208/p18a@LOO40026793/abs3/satz2 -/
def einstellungRechtzeitig (einstellung meldung : Datum) : Wertung :=
  if Datum.lt meldung einstellung then .offen
  else (endeMitOderOhne (Datum.plusMonate einstellung 1)).rechtzeitig meldung.toTag

/-- § 18a Abs 5: Gilt die Kombination als eine Anlage? Ja bei zwei oder mehreren Anlagen mit je mindestens 1 MW, deren
Abgase über einen gemeinsamen Fang abgeleitet werden (`gemeinsamerFang`) oder abgeleitet werden können (`koennen`,
Wertung). Bei `ja` steht daneben die zusammengerechnete Leistung der
Anlagen ab 1 MW in kW; kleinere bleiben außer Betracht.
@key 20000208/p18a@LOO40026793/abs5 -/
def kombinationLeistung (leistungenKW : List Nat) (gemeinsamerFang : Bool) (koennen : Wertung) : Wertung × Option Nat :=
  let m := leistungenKW.filter (fun l => decide (1000 ≤ l))
  let gilt := Wertung.und (Wertung.ofBool (decide (2 ≤ m.length)))
    (Wertung.oder (Wertung.ofBool gemeinsamerFang) koennen)
  (gilt, if gilt = .ja then some m.sum else none)

/-- § 18a Abs 6: Daten sind „mindestens sechs Jahre lang“ aufzubewahren; wann die sechs Jahre beginnen, sagt das Gesetz nicht. Lesart: ab dem Entstehen der Unterlage. Bis zum sechsten Jahrestag besteht die Pflicht jedenfalls, danach ist das Ergebnis `offen` (kein sicheres Nein). -/
def aufzubewahren (entstanden heute : Datum) : Wertung :=
  if Datum.le heute (Datum.plusJahre entstanden 6) then .ja else .offen

/-- § 52 Abs 12 Z 1 und 2: der letzte Tag, an dem die Anzeige einer neu anzeigepflichtig gewordenen Altanlage eingebracht sein muss, nach der Brennstoffwärmeleistung in kW. `none` unter 1 MW. -/
def altanlageStichtag (leistungKW : Nat) : Option Datum :=
  if leistungKW < 1000 then none
  else if 5000 < leistungKW then some ⟨2023, 12, 31⟩
  else some ⟨2028, 12, 31⟩

/-- § 52 Abs 12: Darf eine Altanlage (vor dem 19. Dezember 2017 ohne Bewilligungs- oder Anzeigepflicht, neu anzeigepflichtig) am Tag `tag` weiterbetrieben werden? `anzeige` ist der Tag der Anzeige (`none`: nie eingebracht). Bis zum Stichtag ja. Danach ja, wenn die Anzeige bis zum Stichtag eingebracht war; zwischen Stichtag und nächstem Werktag eingebracht `offen`; später oder nie nein. `none` unter 1 MW.
@key 20000208/p52@LOO40019069/abs12 -/
def altanlageWeiterbetrieb (leistungKW : Nat) (anzeige : Option Datum) (tag : Datum) : Option Wertung :=
  (altanlageStichtag leistungKW).map fun s =>
    if Datum.le tag s then .ja
    else match anzeige with
      | none => (endeMitOderOhne s).rechtzeitig tag.toTag |> fun r => if r = .nein then .nein else .offen
      | some a => (endeMitOderOhne s).rechtzeitig a.toTag

/-- § 52 Abs 12 Schlusssatz: Die Altanlage ist bis zu denselben Tagen in das Register nach § 18a Abs 1 einzutragen (nicht
erst „vor der erstmaligen Inbetriebnahme“). `bundesrechtlich`: schon auf Grund einer bundesrechtlichen Verpflichtung registriert, dann
ist die Eintragung nach § 18a Abs 2 nicht erforderlich. `none` unter 1 MW.
@key 20000208/p52@LOO40019069/abs12 -/
def altanlageRegistrierungRechtzeitig (leistungKW : Nat) (eingetragen : Datum) (bundesrechtlich : Bool) : Option Wertung :=
  (altanlageStichtag leistungKW).map fun s => if bundesrechtlich then .ja else (endeMitOderOhne s).rechtzeitig eingetragen.toTag

example : altanlageRegistrierungRechtzeitig 2000 ⟨2027, 1, 4⟩ false = some .ja := by decide +kernel
example : altanlageRegistrierungRechtzeitig 6000 ⟨2027, 1, 4⟩ false = some .nein := by decide +kernel
example : altanlageRegistrierungRechtzeitig 6000 ⟨2027, 1, 4⟩ true = some .ja := by decide +kernel

/-- Strafrahmen des § 47 in Cent für eine nicht rechtzeitige Eintragung. Abs 3 Z 1 nennt im Wiederholungsfall bis
10.000 Euro. Beim ersten Mal nennt Abs 2 Z 5 bis 3.000 Euro, Abs 3 Z 4 aber bis 10.000 Euro für jede Übertretung nach
Abs 2, die mit einer Anlage ab 1 MW zusammenhängt, und nur solche Anlagen sind zu registrieren: dann `none` (offen).
`none` auch für Taten vor dem 29. Mai 2024.
@key 20000208/p47@LOO40026803/abs3/z4
@key 20000208/p47@LOO40026803/abs2/z5
@nicht-modelliert 20000208/p47@LOO40026803/abs1: Entfallen.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/satz1: Einleitungssatz mit dem Strafrahmen, bei den abgebildeten Ziffern berücksichtigt.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z1: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z2: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z3: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z4: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z4a: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z6: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z7: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z8: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z9: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z10: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z11: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z12: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z13: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z14: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z15: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z16: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z17: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z18: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z19: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z20: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z21: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z22: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z23: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z23a: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z23b: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z23c: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z23d: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z23e: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z24: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z25: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z26: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z26a: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z27: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z29: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z30: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z31: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z33: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z34: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/z35: Tatbestand knüpft an Pflichten anderer Bestimmungen an, die diese Module nicht abbilden.
@nicht-modelliert 20000208/p47@LOO40026803/abs2/s1: Fundstellenvermerk, keine Regelung.
@nicht-modelliert 20000208/p47@LOO40026803/abs3/satz1: Einleitungssatz mit dem Wiederholungsstrafrahmen, bei Z 1 berücksichtigt.
@nicht-modelliert 20000208/p47@LOO40026803/abs3/z2: Verletzung der Aufbewahrungspflicht im Wiederholungsstrafrahmen; diese Module bilden nur die Eintragung ab.
@nicht-modelliert 20000208/p47@LOO40026803/abs3/z3: Kontinuierliche Überwachung (§ 25a) ist nicht abgebildet.
@nicht-modelliert 20000208/p47@LOO40026803/abs3/s1: Fundstellenvermerk, keine Regelung.
@nicht-modelliert 20000208/p47@LOO40026803/abs4: Verfall steht im Ermessen der Behörde und ist nicht abgebildet.
@key 20000208/p47@LOO40026803/abs3/z1 -/
def hoechststrafeCent (tattag : Datum) (wiederholungsfall : Bool) : Option Nat :=
  if Datum.lt tattag ⟨2024, 5, 29⟩ || !wiederholungsfall then none
  else some 1000000

/-- § 18a Abs 1: Genau 1 MW ist registrierungspflichtig, 999 kW nicht. -/
theorem registrierung_grenze :
    registrierungspflichtig ⟨2027, 1, 4⟩ 1000 false = some true ∧
    registrierungspflichtig ⟨2027, 1, 4⟩ 999 false = some false := by decide

/-- § 18a Abs 5: Zwei Anlagen mit je 600 kW werden auch an einem gemeinsamen Fang nicht zu einer Anlage, weil jede mindestens 1 MW haben muss. -/
theorem kombination_kleine_anlagen : kombinationLeistung [600, 600] true .ja = (.nein, none) := by decide

/-- § 52 Abs 12: Ohne Anzeige endet der Weiterbetrieb bei einer Anlage mit 2 MW nach Ende 2028: am 31. Dezember 2028 noch erlaubt, am 1. Jänner 2029 `offen` (Sonntag, der nächste Werktag ist der 2. Jänner), ab dem 3. Jänner 2029 nicht mehr. -/
theorem altanlage_ohne_anzeige :
    altanlageWeiterbetrieb 2000 none ⟨2028, 12, 31⟩ = some .ja ∧
    altanlageWeiterbetrieb 2000 none ⟨2029, 1, 1⟩ = some .offen ∧
    altanlageWeiterbetrieb 2000 none ⟨2029, 1, 3⟩ = some .nein := by decide +kernel

example : altanlageWeiterbetrieb 5000 (some ⟨2028, 12, 31⟩) ⟨2030, 1, 1⟩ = some .ja := by decide +kernel
example : altanlageWeiterbetrieb 5001 none ⟨2027, 1, 4⟩ = some .nein := by decide +kernel
example : altanlageWeiterbetrieb 999 none ⟨2027, 1, 4⟩ = none := by decide
example : registrierungspflichtig ⟨2027, 1, 4⟩ 2000 true = some false := by decide
example : registrierungspflichtig ⟨2018, 8, 31⟩ 2000 false = none := by decide
example : vorInbetriebnahme ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ = .ja := by decide
example : vorInbetriebnahme ⟨2027, 1, 5⟩ ⟨2027, 1, 5⟩ = .offen := by decide
example : vorInbetriebnahme ⟨2027, 1, 6⟩ ⟨2027, 1, 5⟩ = .nein := by decide
example : einstellungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ = .ja := by decide +kernel
example : einstellungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ = .nein := by decide +kernel
example : kombinationLeistung [1000, 2000] false .ja = (.ja, some 3000) := by decide
example : kombinationLeistung [1000, 2000] false .nein = (.nein, none) := by decide
example : kombinationLeistung [1000, 2000] false .offen = (.offen, none) := by decide
example : kombinationLeistung [1000, 2000, 500] true .nein = (.ja, some 3000) := by decide
example : aufzubewahren ⟨2027, 1, 4⟩ ⟨2033, 1, 4⟩ = .ja := by decide
example : aufzubewahren ⟨2027, 1, 4⟩ ⟨2033, 1, 5⟩ = .offen := by decide
example : hoechststrafeCent ⟨2027, 1, 4⟩ false = none := by decide
example : hoechststrafeCent ⟨2027, 1, 4⟩ true = some 1000000 := by decide
example : hoechststrafeCent ⟨2024, 5, 29⟩ true = some 1000000 := by decide
example : hoechststrafeCent ⟨2024, 5, 28⟩ true = none := by decide

end AustrianLawLean.OoeLuftEG.Register
