import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeVKG.Karenzurlaub

/-!
# NÖ Mutterschutz-Landesgesetz (NÖ MSchLG, Gesetzesnummer 20000554): Beschäftigungsverbote, Kündigungsschutz, Karenzurlaub der Bediensteten

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Mutterschutz-Landesgesetz, Gesetzesnummer 20000554, Abruf am 28. Dezember 2026,
Fassung am 29. Dezember 2026 (Stand der Gesamtfassung). Die gerechneten Bestimmungen haben folgende Dokumentnummern (RIS):
§ 2 `LNO40057622` (seit 18. August 2021), § 4 `LNO40003717` (seit 1. Jänner 2015), § 9 `LNO40003724` (seit 1. Jänner 2015),
§ 15 `LNO40003731` (seit 1. Jänner 2015), § 15b `LNO40003733` (seit 1. Jänner 2015), § 15f `LNO40057644` (seit 18. August 2021).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (Wortlaut der Fassung, Auslassungen mit „[…]“):
* **§ 2 Abs 1**: „Werdende Mütter dürfen in den letzten acht Wochen vor der voraussichtlichen Entbindung (Achtwochenfrist) nicht
  beschäftigt werden.“
* **§ 2 Abs 2**: „Erfolgt die Entbindung zu einem früheren oder späteren als dem im Zeugnis angegebenen Zeitpunkt, so verkürzt oder
  verlängert sich diese Frist entsprechend.“
* **§ 4 Abs 1**: „Weibliche Bedienstete dürfen bis zum Ablauf von acht Wochen nach ihrer Entbindung nicht beschäftigt werden. Bei
  Frühgeburten, Mehrlingsgeburten oder Kaiserschnittentbindungen beträgt diese Frist mindestens zwölf Wochen. Ist eine Verkürzung der
  Achtwochenfrist (§ 12 Abs. 1) vor der Entbindung eingetreten, so verlängert sich die Schutzfrist nach der Entbindung im Ausmaß dieser
  Verkürzung, höchstens jedoch auf 16 Wochen.“
* **§ 9 Abs 1**: „Weibliche Bedienstete können während der Schwangerschaft und bis zum Ablauf von vier Monaten nach der Entbindung
  rechtswirksam nicht gekündigt werden, es sei denn, daß dem Dienstgeber die Schwangerschaft beziehungsweise Entbindung nicht bekannt
  ist.“
* **§ 15 Abs 2**: „Der Karenzurlaub beginnt frühestens 1. im Anschluss an die Frist des § 4 Abs. 1 und 2 oder 2. soferne anschließend
  an die Frist nach § 4 Abs. 1 und 2 ein Gebührenurlaub verbraucht wurde […] nach Beendigung des Urlaubes […]“
* **§ 15 Abs 3**: „Der Karenzurlaub endet spätestens mit Ablauf des zweiten Lebensjahres des Kindes.“
* **§ 15 Abs 4**: „Der Karenzurlaub muss mindestens zwei Monate betragen.“
* **§ 15 Abs 6**: „Wird Karenzurlaub nach Abs. 1 und 5 in Anspruch genommen, so erstreckt sich der Kündigungs- und Entlassungsschutz nach
  den §§ 9 und 13 bis zum Ablauf von vier Wochen nach Beendigung des Karenzurlaubes.“
* **§ 15b Abs 1**: „Drei Monate des Karenzurlaubes können aufgeschoben und bis zum Ablauf des siebten Lebensjahres des Kindes verbraucht
  werden. Aufgeschobener Karenzurlaub kann jedoch nur in Anspruch genommen werden, wenn der Karenzurlaub nach den §§ 15 oder 15a
  spätestens 1. mit Ablauf des 21. Lebensmonats des Kindes, 2. mit Ablauf des 18. Lebensmonats des Kindes, wenn auch der Vater
  aufgeschobenen Karenzurlaub in Anspruch nimmt, geendet hat.“
* **§ 15f Abs 2**: „Der Mutter ist auf ihr Verlangen die Arbeitszeit um mindestens zwei Fünftel ihrer gesetzlich festgelegten
  wöchentlichen Normalarbeitszeit oder der vereinbarten wöchentlichen Arbeitszeit herabzusetzen.“
* **§ 15f Abs 3**: „Die Teilzeitbeschäftigung endet 1. wenn von keinem Elternteil gesetzlicher Karenzurlaub in Anspruch genommen wird, mit
  Ablauf des vierten Lebensjahres des Kindes 2. wenn gesetzlicher Karenzurlaub in Anspruch genommen wird, mit Ablauf des dritten
  Lebensjahres des Kindes.“

Zählweise (Annahmen, nicht im Wortlaut): Eine Frist in Tagen zählt ab dem Tag nach dem Ereignis; der Tag der Entbindung zählt nicht mit,
„Ablauf“ einer Frist ist ihr letzter Tag. Monatsfristen und Lebensmonate: `NOeVKG.Karenzurlaub.fristEnde` (Klemmregel des Kalenders).
Die Verschiebung von Fristen auf den nächsten Werktag ist nicht gerechnet: der Rahmen ist eine offene Lesart.

Die Verkürzung der Achtwochenfrist in § 4 Abs 1 Satz 3 verweist auf „§ 12 Abs. 1“. Dort steht die Umwandlung in ein
unkündbares Dienstverhältnis; die Verkürzung ist in § 2 Abs 2 geregelt. Der Verweis zielt also auf die falsche Bestimmung. Gerechnet wird die
Verkürzung in Tagen, die eine Eingabe ist (`verkuerzungTage`), ohne Lesart des Verweises.

## Geltungsbeginn

§ 2 steht in der gerechneten Fassung seit 18. August 2021 (ebenso § 15f), §§ 4, 9, 15 und 15b seit 1. Jänner 2015. Die Vorfassungen sind
nicht verglichen: Die Funktionen über das Ende von Kündigungsschutz, Karenz, Aufschub und Teilzeit geben für Geburten vor diesem Tag
`none` bzw. `offen`. `achtwochenfristBeginn` und `schutzEnde` rechnen ohne diesen Vorbehalt und gelten nur für Geburten ab diesen Tagen;
die Übergangsfälle selbst sind nicht modelliert.

## Befunde

* **Schutzfrist nach der Entbindung (§ 4 Abs 1):** Bei Geburt am 1. März 2027 ohne Verkürzung endet die Schutzfrist am 26. April 2027, bei
  Frühgeburt, Mehrlings- oder Kaiserschnittgeburt am 24. Mai 2027. Eine Verkürzung der Achtwochenfrist um 14 Tage verlängert die Schutzfrist
  nach der Geburt um 14 Tage, aber höchstens auf 16 Wochen (`schutzEnde_beispiele`).
* **Kündigungsschutz bis vier Monate nach der Entbindung (§ 9 Abs 1):** Für eine Geburt am 1. März 2027 endet er am 1. Juli 2027
  (`kuendigungsschutzEnde`, § 902 Abs 2 ABGB). Er gilt nur, wenn dem Dienstgeber die Schwangerschaft oder Entbindung bekannt ist oder rechtzeitig
  bekanntgegeben wird (Eingabe).
* **Karenzurlaub endet spätestens mit dem zweiten Lebensjahr (§ 15 Abs 3):** Für ein Kind vom 1. März 2027 am 28. Februar 2029
  (`karenzEndeSpaetestens`). Die Grenzen des § 15b gelten für den Karenzurlaub vor dem Aufschub, nicht für den aufgeschobenen Teil selbst.
* **Aufschub (§ 15b Abs 1): Die Grenze hängt daran, ob auch der Vater aufschiebt.** Für ein Kind vom 1. März 2027 erlaubt eine Karenz, die am
  30. November 2028 (21. Monat) endet, den aufgeschobenen Teil. Schiebt auch der Vater auf, ist eine Karenz bis zum 31. August 2028
  (18. Monat) `ja`, danach `nein` (`aufschubZeitlichMoeglich`, Beispiele). Die Lesart ist dieselbe wie beim
  Oö. Väter-Karenzgesetz.
* **Teilzeit (§ 15f Abs 2 und 3):** Eine Herabsetzung um zwei Fünftel (16 von 40 Stunden) reicht; 15 Stunden nicht. Die Teilzeit endet am
  Ende des dritten Lebensjahres, wenn ein Karenzurlaub genommen wird (`teilzeitEnde`), sonst am Ende des vierten, jeweils ohne die
  Verlängerungen und Verkürzungen nach § 15f Abs 4 und 5.

## Nicht modelliert

* § 1 (Geltungsbereich, Betriebe, Landarbeit, Bundesregelung): die Voraussetzungen sind Eingaben, nicht gerechnet.
* § 1a und § 1b (Gefährdungsbeurteilung, Maßnahmen): nicht modelliert.
* § 2 Abs 1 und 2 (Achtwochenfrist vor der Geburt): nur der Beginn in Tagen, `achtwochenfristBeginn`. Die Verkürzung oder Verlängerung nach
  dem tatsächlichen Termin ist eine Eingabe.
* § 2 Abs 3 und 3a (Amtsarzt, Freistellungszeugnis), § 3 (Beschäftigungsverbote, Arbeitsarten), § 4a (stillende Mütter), § 5 und § 6
  (Nacht- und Sonntagsarbeit), § 7 (Überstunden), § 7a bis § 8 (Ruhe, Stillzeit): nicht gerechnet.
* § 4 Abs 2 bis 4 (Arbeitsunfähigkeit nach der Entbindung, Landesregierung): nicht modelliert.
* § 9 Abs 2 (Bekanntgabe innerhalb von fünf Arbeitstagen): die Frist ist nicht gerechnet, weil sie Arbeitstage zählt.
* § 9a (befristete Dienstverhältnisse), § 10 (einvernehmliche Auflösung), § 11 (ausländische Bedienstete): nicht modelliert.
* § 12 Abs 1 bis 4 (Umwandlung in ein unkündbares Dienstverhältnis): nicht modelliert.
* § 13 (Entlassungsschutz, gerichtliche Zustimmung): nicht modelliert; § 13 Abs 5 nimmt Landes- und Gemeindebeamte aus.
* § 14 (Weiterzahlung des Entgelts, Durchschnittsverdienst, einmalige Bezüge): nicht modelliert.
* § 15 Abs 2 Z 2 (Gebührenurlaub, Krankheit vor dem Karenzbeginn) und § 15 Abs 5 (Verlängerung, Bekanntgabe): nicht gerechnet.
* § 15a Abs 2 (gemeinsamer Monat: der Anspruch endet einen Monat früher): keine Eingabe. `aufschubZeitlichMoeglich` und `karenzEndeSpaetestens`
  gelten nur ohne diesen Monat.
* § 15 Abs 1 und 5 (Verlangen, Bekanntgabe): die Bekanntgabe der Dauer bis zum Ende der Frist nach § 4 Abs 1 ist nicht gerechnet.
  Versäumte Fristen: Der Karenzurlaub kann gewährt werden, sofern nicht zwingende dienstliche Gründe entgegenstehen; wie der Dienstgeber
  entscheidet, ist nicht modelliert.
* § 15a Abs 1 (Teilung mit dem Vater): nicht modelliert.
* § 15b Abs 2 bis 4 (Schuleintritt, weitere Kinder, Ankündigung): nicht modelliert.
* § 15c bis § 15e (Adoptiv- und Pflegemutter, Verhinderung des anderen Elternteils, Vorschriften zu Bezügen und Dienstzeit): nicht modelliert.
* § 15f Abs 1 und 6 bis 10 (günstigere Regeln für Teilzeit, Teilung, Bezüge, Kündigungsschutz): nicht gerechnet.
* § 15f Abs 4 und 5 (Anrechnung von Monaten des anderen Elternteils und der Zeiten vor und nach dem ersten Lebensjahr): nicht gerechnet.
  Die Dauer der Teilzeit ist die Grenze nach Abs 3, ohne Verlängerung oder Verkürzung.
* § 15g bis § 15h (Adoptiv- und Pflegemutter, spätere Geltendmachung): nicht modelliert.
* § 17 (Zuwiderhandlungen), § 19 (eigener Wirkungsbereich der Gemeinde), § 20 (umgesetzte Richtlinien): keine Rechtsfolge für die Rechnung.
-/

-- Modultabelle: §§ 2, 4 Abs 1, 9 Abs 1, 15 Abs 3, 4, 6, 15b Abs 1, 15f Abs 2 und 3 NÖ MSchLG (Mutter, Karenz, Teilzeit), keine Entscheidung | `schutzEnde_beispiele`, `karenzEndeSpaetestens`, `aufschubZeitlichMoeglich`

namespace AustrianLawLean.NoeMSchLG.Mutterschutz

open AustrianLawLean.Grundlagen

/-! ## Beschäftigungsverbot vor und nach der Entbindung (§ 2 Abs 1, § 4 Abs 1) -/

/-- § 2 Abs 1: Beginn der Achtwochenfrist, 56 Tage vor dem Termin im Zeugnis (`termin`). Der tatsächliche Termin verschiebt sie nach
§ 2 Abs 2; das ist eine Eingabe, die hier nicht gerechnet wird. -/
def achtwochenfristBeginn (termin : Datum) : Datum :=
  Datum.ofTag (Datum.toTag termin - 56)

example : achtwochenfristBeginn ⟨2027, 3, 29⟩ = ⟨2027, 2, 1⟩ := by decide +kernel

/-- § 4 Abs 1: Letzter Tag der Schutzfrist nach der Entbindung. Acht Wochen (56 Tage), bei Früh-, Mehrlings- oder Kaiserschnittgeburt
mindestens zwölf Wochen (84 Tage). Eine Verkürzung der Achtwochenfrist vor der Entbindung in Tagen (`verkuerzungTage`) verlängert die
Frist um dieses Ausmaß, höchstens auf 16 Wochen (112 Tage). -/
def schutzEnde (geburt : Datum) (zwoelfWochen : Bool) (verkuerzungTage : Nat) : Datum :=
  let basis := if zwoelfWochen then 84 else 56
  geburt.plusTage (min 112 (basis + verkuerzungTage))

/-- Beispiele: Geburt am 1. März 2027. Ohne Verkürzung endet die Schutzfrist am 26. April 2027; bei Früh- oder Mehrlingsgeburt am
24. Mai 2027; eine Verkürzung um 14 Tage ergibt den 10. Mai 2027 (56 + 14 = 70 Tage), mit zwölf Wochen und 14 Tagen den 7. Juni 2027. -/
theorem schutzEnde_beispiele :
    schutzEnde ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 26⟩ ∧
    schutzEnde ⟨2027, 3, 1⟩ true 0 = ⟨2027, 5, 24⟩ ∧
    schutzEnde ⟨2027, 3, 1⟩ false 14 = ⟨2027, 5, 10⟩ ∧
    schutzEnde ⟨2027, 3, 1⟩ true 14 = ⟨2027, 6, 7⟩ ∧
    schutzEnde ⟨2027, 3, 1⟩ false 100 = ⟨2027, 6, 21⟩ := by
  decide +kernel

/-- Die Arbeit ist ab dem Tag nach der Schutzfrist wieder erlaubt (Lesart: Tag danach), soweit nicht Arbeitsunfähigkeit (§ 4 Abs 2) oder
ein Verbot nach § 4 Abs 3 besteht; diese Fälle sind nicht gerechnet. -/
def beschaeftigungErlaubtAb (geburt : Datum) (zwoelfWochen : Bool) (verkuerzungTage : Nat) : Datum :=
  (schutzEnde geburt zwoelfWochen verkuerzungTage).plusTage 1

/-! ## Kündigungsschutz (§ 9 Abs 1, § 15 Abs 6) -/

/-- § 9 Abs 1: Kündigungsschutz bis zum Ablauf von vier Monaten nach der Entbindung. Die Monatsfrist endet nach § 902 Abs 2 ABGB an
dem Tag, der dem Entbindungstag entspricht (wie `MSchG/Mutterschutz.lean`). `none` für Geburten vor dem 1. 1. 2015. -/
def kuendigungsschutzEnde (geburt : Datum) : Option Datum :=
  if Datum.lt geburt ⟨2015, 1, 1⟩ then none else some (geburt.plusMonate 4)

example : kuendigungsschutzEnde ⟨2027, 3, 1⟩ = some ⟨2027, 7, 1⟩ ∧
    kuendigungsschutzEnde ⟨2028, 2, 29⟩ = some ⟨2028, 6, 29⟩ ∧ kuendigungsschutzEnde ⟨2014, 12, 31⟩ = none := by decide +kernel

/-- § 15 Abs 6: Der Kündigungsschutz nach einem Karenzurlaub endet vier Wochen nach dessen Ende (28 Tage). -/
def kuendigungsschutzNachKarenz (karenzEndeTag : Datum) : Datum :=
  karenzEndeTag.plusTage 28

/-! ## Karenzurlaub (§ 15 Abs 2 bis 4, § 15b Abs 1) -/

/-- § 15 Abs 3: Der Karenzurlaub endet spätestens mit dem zweiten Lebensjahr (24 Monate; `fristEnde`). -/
def karenzEndeSpaetestens (geburt : Datum) : Option Datum :=
  if Datum.lt geburt ⟨2015, 1, 1⟩ then none else some (NOeVKG.Karenzurlaub.fristEnde geburt 24)

example : karenzEndeSpaetestens ⟨2027, 3, 1⟩ = some ⟨2029, 2, 28⟩ ∧ karenzEndeSpaetestens ⟨2014, 12, 31⟩ = none := by
  decide +kernel

/-- § 15 Abs 4: mindestens zwei Monate (dieselbe Lesart wie beim NÖ Vater-Karenzurlaub). -/
def mindestdauerErfuellt (beginn ende : Datum) : Bool :=
  NOeVKG.Karenzurlaub.dauerZweiMonateReicht beginn ende

example : mindestdauerErfuellt ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = true ∧
    mindestdauerErfuellt ⟨2027, 3, 1⟩ ⟨2027, 4, 29⟩ = false := by decide +kernel

/-- § 15b Abs 1, nur die zeitliche Voraussetzung („nur … wenn“: `ja` heißt nicht, dass der Aufschub schon zusteht):
Der aufgeschobene Teil ist nach dem Karenzurlaub möglich, der am `karenzEndeTag` endete, wenn dieser spätestens mit
dem 21. Monat endete (Z 1). Schiebt auch der Vater auf, gilt die Grenze des 18. Monats (Z 2). Lesart: Z 2 ersetzt für diesen Fall
die spätere Grenze der Z 1, obwohl der Wortlaut beide ohne Rangfolge nennt; als bloße Alternative hätte Z 2 keinen Anwendungsfall.
`offen` für Geburten vor dem 1. 1. 2015. -/
def aufschubZeitlichMoeglich (geburt karenzEndeTag : Datum) (vaterAuchAufschub : Bool) : Wertung.Wertung :=
  if Datum.lt geburt ⟨2015, 1, 1⟩ then .offen
  else if Datum.le karenzEndeTag (NOeVKG.Karenzurlaub.fristEnde geburt (if vaterAuchAufschub then 18 else 21)) then .ja
  else .nein

example : aufschubZeitlichMoeglich ⟨2027, 3, 1⟩ ⟨2028, 11, 30⟩ false = .ja ∧
    aufschubZeitlichMoeglich ⟨2027, 3, 1⟩ ⟨2028, 12, 1⟩ false = .nein := by decide +kernel

example : aufschubZeitlichMoeglich ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ true = .ja ∧
    aufschubZeitlichMoeglich ⟨2027, 3, 1⟩ ⟨2028, 9, 30⟩ true = .nein ∧
    aufschubZeitlichMoeglich ⟨2027, 3, 1⟩ ⟨2028, 12, 1⟩ true = .nein := by decide +kernel

/-! ## Teilzeit (§ 15f Abs 2 und 3) -/

/-- § 15f Abs 2: Die Herabsetzung um mindestens zwei Fünftel der Normalarbeitszeit. Beide Werte in Minuten je Woche (Eingaben). -/
def herabsetzungReicht (herabsetzung normalzeit : Nat) : Bool :=
  2 * normalzeit ≤ 5 * herabsetzung

example : herabsetzungReicht 960 2400 = true ∧ herabsetzungReicht 900 2400 = false := by decide +kernel

/-- § 15f Abs 3: Die Teilzeit endet mit dem dritten Lebensjahr, wenn gesetzlicher Karenzurlaub in Anspruch genommen wird (36 Monate), sonst
mit dem vierten Lebensjahr, wenn von keinem Elternteil Karenzurlaub genommen wird (48 Monate). Die Verlängerungen nach Abs 4 und 5 sind nicht gerechnet. -/
def teilzeitEnde (geburt : Datum) (karenzGenommen : Bool) : Option Datum :=
  if Datum.lt geburt ⟨2021, 8, 18⟩ then none
  else some (NOeVKG.Karenzurlaub.fristEnde geburt (if karenzGenommen then 36 else 48))

example : teilzeitEnde ⟨2027, 3, 1⟩ true = some ⟨2030, 2, 28⟩ ∧ teilzeitEnde ⟨2027, 3, 1⟩ false = some ⟨2031, 2, 28⟩ ∧
    teilzeitEnde ⟨2021, 8, 17⟩ true = none := by
  decide +kernel

end AustrianLawLean.NoeMSchLG.Mutterschutz
