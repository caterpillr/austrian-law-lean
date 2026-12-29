import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeVKG.Karenzurlaub

/-!
# Oö. Väter-Karenzgesetz (Oö. VKG, Gesetzesnummer 20000108): Karenz des Beamten, Beginn, Teilung, Aufschub, Kündigungsschutz

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Väter-Karenzgesetz, Gesetzesnummer 20000108, Abruf am 28. Dezember 2026,
Fassung am 29. Dezember 2026 (Stand der Gesamtfassung). Die gerechneten Bestimmungen §§ 2, 3, 4 und 12 haben die Fassung
LGBl. Nr. 79/2024, in Kraft seit 1. Oktober 2024 (Dokumentnummern `LOO40025391` für § 2, `LOO40025392` für § 3,
`LOO40025393` für § 4; § 12: `LOO40025395`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (Wortlaut der Fassung, Auslassungen mit „[…]“):
* **§ 2 Abs 1**: „Dem männlichen Beamten […] ist auf sein Verlangen Karenz gegen Entfall der Bezüge bis zum Ablauf des 22. Lebensmonats
  seines Kindes […] zu gewähren, wenn er mit dem Kind im gemeinsamen Haushalt lebt […]“
* **§ 2 Abs 1a**: „Abweichend von Abs. 1 hat der Beamte Anspruch auf Karenz bis zur Vollendung des 24. Lebensmonats des Kindes, wenn er im
  Zeitpunkt der Meldung alleinerziehend ist. […] 1. kein anderer Elternteil vorhanden ist oder 2. der andere Elternteil nicht im
  gemeinsamen Haushalt lebt.“
* **§ 2 Abs 2**: „Hat die Mutter einen Anspruch auf Karenz, beginnt die Karenz frühestens mit dem Ablauf eines Beschäftigungsverbots der
  Mutter nach Geburt eines Kindes (§ 4 Abs. 1 Oö. MSchG […]).“
* **§ 2 Abs 3**: „Hat die Mutter keinen Anspruch auf Karenz, beginnt die Karenz frühestens mit dem Ablauf von acht bzw. bei Früh-,
  Mehrlings- oder Kaiserschnittgeburten zwölf Wochen nach der Geburt.“
* **§ 2 Abs 4**: „Die Karenz muss mindestens zwei Monate betragen.“
* **§ 2 Abs 5 Satz 1**: „[…] hat er der Dienstbehörde spätestens acht Wochen nach der Geburt Beginn und Dauer der Karenz bekanntzugeben
  und die anspruchsbegründenden Umstände nachzuweisen.“ Satz 3: „Unbeschadet des Ablaufs dieser Fristen kann eine Karenz nach Abs. 1
  gewährt werden, sofern nicht zwingende dienstliche Gründe entgegenstehen.“
* **§ 3 Abs 1**: „Die Karenz nach § 2 kann zweimal geteilt und abwechselnd mit der Mutter in Anspruch genommen werden. Teilen die Eltern die
  Karenz, so verlängert sich der Karenzanspruch bis zum Ablauf des 24. Lebensmonats des Kindes. Ein Karenzteil muss mindestens zwei Monate
  betragen […]“
* **§ 4 Abs 1**: „Dem Beamten kann auf sein Verlangen gewährt werden, dass er drei Monate seiner Karenz aufschiebt und bis zum Ablauf des
  siebenten Lebensjahres des Kindes verbraucht, sofern nicht wichtige dienstliche Erfordernisse entgegenstehen. […] Aufgeschobene Karenz
  kann jedoch nur dann genommen werden, wenn die Karenz 1. nach § 2 Abs. 1 spätestens mit Ablauf des 19. Lebensmonats des Kindes, 2. nach
  § 2 Abs. 1a und 5a sowie § 3 Abs. 1 spätestens mit Ablauf des 21. Lebensmonats des Kindes, oder 3. sofern auch die Mutter aufgeschobene
  Karenz in Anspruch nimmt, spätestens mit Ablauf des 18. Lebensmonats des Kindes geendet hat.“
* **§ 12 Abs 1 (Einleitung)**: „Dem Beamten, der eine Karenz in Anspruch nimmt, darf ab der Bekanntgabe einer Karenz […] bis vier Wochen in
  folgenden Fällen nicht gekündigt werden: […]“
* **§ 14 Abs 2**: „Ansprüche, die durch dieses Landesgesetz neu geschaffen werden, haben nur Beamte (Väter, Adoptiv- und Pflegeväter), wenn
  das Kind nach dem 31. Dezember 2000 geboren wurde.“

Zählweise (Annahmen, nicht im Wortlaut): Eine Frist in Tagen zählt ab dem Tag nach dem Ereignis; der Tag der Geburt zählt nicht mit,
„Ablauf“ einer Frist ist ihr letzter Tag. Ein Lebensmonat ist vollendet am Tag vor dem Tag, an dem das Kind die Monatszahl erreicht
(`NOeVKG.Karenzurlaub.fristEnde`, mit der Klemmregel des Kalenders). Die Karenz beginnt nach dem Ablauf eines Verbots am Tag danach
(Lesart: wie beim NÖ Vater-Karenzurlaub). Die Verschiebung von Fristen auf den nächsten Werktag ist nicht gerechnet: Der Rahmen (AVG,
Landesrecht) ist eine offene Lesart. Die Frist der Meldung nach § 2 Abs 5 wird daher rechnerisch ausgegeben.

## Geltungsbeginn

Geboren bis 31. Dezember 2000: `gilt_fuer_geburt` gibt `offen` (§ 14 Abs 2 schließt nur neu geschaffene Ansprüche aus). Für eine Karenz, die vor dem 1. Oktober 2024 beginnt,
ist die Vorfassung der §§ 2 bis 4 und 12 nicht verglichen: `fassungAb` gibt dort `offen`. Die Vorfassung, die bis 30. September 2024 galt
(RIS `LOO40011759` für § 2, `LOO40011760` für § 3, `LOO40002685` für § 4), ist nicht verglichen; die Monatsgrenzen sind in der Fassung seit
1. Oktober 2024 gerechnet.

## Befunde

* **Die Karenz eines Vaters ohne Mutter-Anspruch beginnt am 57. Tag nach der Geburt, bei Früh-, Mehrlings- oder Kaiserschnittgeburt am
  85. Tag** (`fruehesterBeginn`, Beispiel `frueheste_beispiele`). Die Betriebshilfe-Fälle des § 2 Abs 3 Satz 2 (Verkürzung der
  Achtwochenfrist vor der Entbindung) sind nicht gerechnet.
* **Die Karenz bis zum 22. Lebensmonat endet für ein Kind vom 1. März 2027 am 31. Dezember 2028**, bis zum 24. Lebensmonat am 28. Februar 2029
  (`karenzEnde_beispiele`). Die Teilung verlängert nur den Anspruch auf 24 Monate, sie verkürzt ihn nicht.
* **Aufschub: Die Grenze liegt je nach Art der Karenz und nach dem Aufschub der Mutter an einem anderen Monat.** Für ein Kind vom 1. März
  2027 ist eine Karenz am 30. September 2028 ein `ja` nach Z 1 (19. Monat), am 1. Oktober 2028 ein `nein`. Schiebt auch die Mutter auf,
  ist eine Karenz zwischen dem 18. und dem 19. Monat `offen`, weil das Gesetz nicht sagt, ob Z 3 die Grenze nach Z 1 ersetzt
  (`aufschubZulaessig`, Beispiele).
* **Mindestdauer zwei Monate** (§ 2 Abs 4): Der Karenzurlaub bis zum 30. April 2027 reicht für einen Beginn am 1. März 2027, der bis zum
  29. April 2027 nicht (`dauerZweiMonateReicht`, aus dem NÖ Vater-Karenzurlaub übernommen).
* **Kündigungsschutz nach § 12 Abs 1** endet vier Wochen nach der Karenz (`kuendigungsschutzEnde`), nur bei provisorischem Dienstverhältnis.

## Nicht modelliert

* § 2 Abs 2 und 3 mit Betriebshilfe (§ 102a GSVG, § 98 BSVG) und der verkürzten Achtwochenfrist: nicht gerechnet, es gibt dafür keine Eingabe.
* § 1 (Landeslehrer ausgenommen) und § 2 Abs 1 (gemeinsamer Haushalt, kein gleichzeitiger Karenzanspruch der Mutter): nicht gerechnet.
* § 2 Abs 5 Satz 2 (Verlängerung ankündigen) und § 3 Abs 2 (gleichzeitige Karenz eines Monats): der Monat wird nicht abgezogen, so dass die
  Ergebnisse von `karenzEnde`, `karenzEndeGeteilt` und `aufschubZulaessig` nur ohne einen solchen gemeinsamen Monat gelten.
* § 2 Abs 1a Z 1 und 2 (Alleinerziehung zum Zeitpunkt der Meldung): Die Voraussetzung ist eine Eingabe, die schriftliche Bestätigung nicht geprüft.
* § 2 Abs 5a (Verlängerung bei später Meldung der Karenz ohne Mutter-Anspruch): nicht gerechnet.
* § 2 Abs 6 und 7 (Bestätigung, Ende bei Aufhebung des Haushalts oder Tod des Kindes): nicht als Rechnung; § 2 Abs 7 ist eine Eingabe.
* § 3 Abs 2 (gleichzeitige Karenz von einem Monat beim Wechsel der Betreuungsperson) und § 3 Abs 3 (Bekanntgabe im Anschluss an die Mutter):
  nicht gerechnet. Der Verlauf der Monate ist eine Eingabe.
* § 4 Abs 2 (Verbrauch aus Anlass des Schuleintritts), § 4 Abs 3 (drei Monate Vorlauf), § 4 Abs 4 (Lehrer): nicht gerechnet.
* § 5 (Adoptiv- und Pflegevater; Karenz von sechs Monaten bei Annahme nach dem zweiten Lebensjahr): nicht modelliert.
* § 6 (Verhinderung der Mutter, § 12 Abs 5 Verweis): nicht modelliert.
* § 7 (Recht auf Information), § 8 und § 8a (Bezüge, Urlaub nach dem Oö. MSchG, geringfügige Beschäftigung): nicht modelliert.
* § 9 und § 10 (Teilzeitbeschäftigung in Höhe von bis zu einer Hälfte; Vater-Teilzeit mit Verlängerung): nicht gerechnet.
* § 11 (spätere Geltendmachung): nicht gerechnet.
* § 12 Abs 1 Z 1 bis 3 (welche Fälle des Kündigungsschutzes gelten; Z 1 nennt „nach dem Ende einer Karenz (teils)“, der Wortlaut lässt
  die Reichweite offen): die Frist ist für alle Fälle gleich gerechnet.
* § 12 Abs 3 und 4 (Definitivstellung): nicht modelliert.
* § 14 Abs 1 (rückwirkendes Inkrafttreten zum 1. Jänner 2001) und § 15 (Übergangsbestimmungen für Geburten 2000 bis 2002): nur § 14 Abs 2 ist in
  `gilt_fuer_geburt`; § 15 Abs 1 (Erklärung bis 30. Juni 2002) nicht.
* Das Oö. Mutterschutzgesetz (Beschäftigungsverbot der Mutter, § 4 Abs 1): Dessen Ende ist eine Eingabe (`mutterVerbotEnde`).
-/

-- Modultabelle: §§ 2, 3, 4 Abs 1, 12 Abs 1 Oö. VKG (Väter-Karenz), keine Entscheidung | `frueheste_beispiele`, `karenzEnde_beispiele`, `aufschubZulaessig`

namespace AustrianLawLean.OoeVaeKG.Karenz

open AustrianLawLean.Grundlagen

/-! ## Geltungsbeginn -/

/-- Gilt das Gesetz für ein Kind, das am `geburt` geboren wurde? § 14 Abs 2: neu geschaffene Ansprüche nur für Kinder, die nach dem
31. Dezember 2000 geboren wurden. Davor `offen`: ob das frühere Landesgesetz (§ 14 Abs 1) gilt, ist nicht gerechnet. -/
def gilt_fuer_geburt (geburt : Datum) : Wertung.Wertung :=
  if Datum.le geburt ⟨2000, 12, 31⟩ then .offen else .ja

/-- Ist die Fassung der §§ 2 bis 4 und 12 (seit 1. Oktober 2024) für eine Karenz mit diesem Beginn gerechnet? Davor `offen`: die
Vorfassung ist nicht verglichen. -/
def fassungAb (stichtag : Datum) : Wertung.Wertung :=
  if Datum.le ⟨2024, 10, 1⟩ stichtag then .ja else .offen

example : gilt_fuer_geburt ⟨2000, 12, 31⟩ = .offen ∧ gilt_fuer_geburt ⟨2001, 1, 1⟩ = .ja := by decide +kernel
example : fassungAb ⟨2024, 9, 30⟩ = .offen ∧ fassungAb ⟨2024, 10, 1⟩ = .ja := by decide +kernel

/-! ## Frühester Beginn und Dauer (§ 2 Abs 2 bis 4) -/

/-- Tatsachen zur Geburt. Keine Voreinstellungen: jede Angabe ist Pflicht. -/
structure Geburt where
  /-- Tag der Geburt. -/
  geburt : Datum
  /-- § 2 Abs 3: Früh-, Mehrlings- oder Kaiserschnittgeburt (zwölf statt acht Wochen). -/
  zwoelfWochen : Bool
  /-- § 2 Abs 2: Ablauf des Beschäftigungsverbots der Mutter (§ 4 Abs 1 Oö. MSchG), `none`, wenn die Mutter keinen Anspruch hat. -/
  mutterVerbotEnde : Option Datum

/-- § 2 Abs 2 und 3: frühester Beginn der Karenz. Lesart: Der Tag nach dem Ablauf des Verbots oder der Frist. -/
def fruehesterBeginn (g : Geburt) : Datum :=
  match g.mutterVerbotEnde with
  | some e => e.plusTage 1
  | none => g.geburt.plusTage (if g.zwoelfWochen then 85 else 57)

/-- Beispiel: Geburt am 1. März 2027, Mutter ohne Anspruch, Vater ohne Frühgeburt: 27. April 2027 (acht Wochen).
Früh- oder Mehrlingsgeburt: 25. Mai 2027 (zwölf Wochen). Mutter mit Verbotsende am 12. Mai 2027: 13. Mai 2027. -/
def geburtBeispiel : Geburt := ⟨⟨2027, 3, 1⟩, false, none⟩
def fruehgeburtBeispiel : Geburt := ⟨⟨2027, 3, 1⟩, true, none⟩
def mutterBeispiel : Geburt := ⟨⟨2027, 3, 1⟩, false, some ⟨2027, 5, 12⟩⟩

theorem frueheste_beispiele :
    fruehesterBeginn geburtBeispiel = ⟨2027, 4, 27⟩ ∧
    fruehesterBeginn fruehgeburtBeispiel = ⟨2027, 5, 25⟩ ∧
    fruehesterBeginn mutterBeispiel = ⟨2027, 5, 13⟩ := by
  decide +kernel

/-- § 2 Abs 1 und 1a: Ende der Karenz ohne Teilung. Bis zum Ablauf des 22. Lebensmonats; für einen Alleinerziehenden bis zum 24. Monat. -/
def karenzEnde (geburt : Datum) (alleinerziehend : Bool) : Datum :=
  NOeVKG.Karenzurlaub.fristEnde geburt (if alleinerziehend then 24 else 22)

/-- § 3 Abs 1 Satz 2: bei Teilung verlängert sich der Anspruch bis zum Ablauf des 24. Lebensmonats. -/
def karenzEndeGeteilt (geburt : Datum) : Datum := NOeVKG.Karenzurlaub.fristEnde geburt 24

theorem karenzEnde_beispiele :
    karenzEnde ⟨2027, 3, 1⟩ false = ⟨2028, 12, 31⟩ ∧
    karenzEnde ⟨2027, 3, 1⟩ true = ⟨2029, 2, 28⟩ ∧
    karenzEndeGeteilt ⟨2027, 3, 1⟩ = ⟨2029, 2, 28⟩ := by
  decide +kernel

/-- § 2 Abs 4: mindestens zwei Monate (aus dem NÖ Vater-Karenzurlaub, dieselbe Lesart). -/
def mindestdauerErfuellt (beginn ende : Datum) : Bool :=
  NOeVKG.Karenzurlaub.dauerZweiMonateReicht beginn ende

/-- Der Karenzurlaub bis zum 30. April 2027 reicht für einen Beginn am 1. März 2027; bis zum 29. April 2027 nicht. -/
theorem mindestdauer_grenze :
    mindestdauerErfuellt ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = true ∧
    mindestdauerErfuellt ⟨2027, 3, 1⟩ ⟨2027, 4, 29⟩ = false := by
  decide +kernel

/-- § 2 Abs 5 Satz 1: Meldung spätestens acht Wochen nach der Geburt. Rechnerisch der letzte Tag der Frist; die Verschiebung nach
dem Rahmen (offen, siehe Dateikopf) ist nicht gerechnet. -/
def meldefristRechnerisch (geburt : Datum) : Datum := geburt.plusTage 56

/-! ## Teilung (§ 3 Abs 1) -/

/-- § 3 Abs 1 Satz 1: „zweimal geteilt“. Lesart: zwei Teile des Vaters (drei Teile insgesamt, abwechselnd mit der Mutter); mehr als
zwei Teile sind nicht zulässig (`nein`). Die Zahl der Teile ist eine Eingabe. Nicht geprüft: der Wechsel mit der Mutter und die
Mindestdauer je Teil (§ 3 Abs 1 Satz 3); der Wert gilt nur für die Zahl der Teile. -/
def teileZulaessig (vaterTeile : Nat) : Wertung.Wertung :=
  if vaterTeile ≤ 2 then .ja else .nein

example : teileZulaessig 2 = .ja ∧ teileZulaessig 3 = .nein := by decide +kernel

/-! ## Aufschub (§ 4 Abs 1) -/

/-- § 4 Abs 1: Der aufgeschobene Teil ist bis zum Ablauf des siebenten Lebensjahres verbrauchbar (84 Monate). -/
def aufschubBis (geburt : Datum) : Datum := NOeVKG.Karenzurlaub.fristEnde geburt 84

/-- § 4 Abs 1 Z 1 bis 3, zusammen mit der Lesart: Die Grenze ist der 19. Monat (Z 1), der 21. Monat (Z 2: Alleinerziehende,
§ 2 Abs 1a und 5a, Teilung nach § 3 Abs 1) oder der 18. Monat, wenn auch die Mutter aufschiebt (Z 3).
Ist die Mutter Aufschubnehmerin, ist eine Karenz bis zum 18. Monat `ja`; bis zur Grenze der Z 1 oder Z 2 ist es `offen`
(Lesart: Z 3 ist eine Verschärfung oder eine Alternative), danach `nein`. Ohne Aufschub der Mutter gilt die Grenze nach Z 1 oder Z 2. -/
def aufschubZulaessig (geburt karenzEndeTag : Datum) (alleinOderGeteilt mutterAuch : Bool) : Wertung.Wertung :=
  let grenze := NOeVKG.Karenzurlaub.fristEnde geburt (if alleinOderGeteilt then 21 else 19)
  if mutterAuch then
    (if Datum.le karenzEndeTag (NOeVKG.Karenzurlaub.fristEnde geburt 18) then .ja
     else if Datum.le karenzEndeTag grenze then .offen else .nein)
  else if Datum.le karenzEndeTag grenze then .ja else .nein

example : aufschubZulaessig ⟨2027, 3, 1⟩ ⟨2028, 9, 30⟩ false false = .ja ∧
    aufschubZulaessig ⟨2027, 3, 1⟩ ⟨2028, 10, 1⟩ false false = .nein := by decide +kernel

example : aufschubZulaessig ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ false true = .ja ∧
    aufschubZulaessig ⟨2027, 3, 1⟩ ⟨2028, 9, 30⟩ false true = .offen ∧
    aufschubZulaessig ⟨2027, 3, 1⟩ ⟨2028, 10, 1⟩ false true = .nein := by decide +kernel

/-! ## Kündigungsschutz (§ 12 Abs 1) -/

/-- § 12 Abs 1: der Kündigungsschutz endet vier Wochen nach der Karenz (nur bei provisorischem Dienstverhältnis; Eingabe). Lesart:
Die vier Wochen sind 28 Tage ab dem letzten Tag der Karenz. Die Bedingungen der Z 2 (Meldung des zweiten Teils) und Z 3 (nicht vor der
Geburt) sowie Abs 2 sind nicht geprüft. -/
def kuendigungsschutzEnde (karenzEndeTag : Datum) : Datum := karenzEndeTag.plusTage 28

example : kuendigungsschutzEnde ⟨2028, 12, 31⟩ = ⟨2029, 1, 28⟩ := by decide +kernel

end AustrianLawLean.OoeVaeKG.Karenz
