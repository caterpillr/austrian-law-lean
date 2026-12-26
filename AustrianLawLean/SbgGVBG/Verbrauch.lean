import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Verbrauch, Erkrankung und Pflichten bei Dienstverhinderung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
26. Dezember 2026.

**§ 27 Abs 3 Gem-VBG (LSB40026937, in Kraft seit 1. Jänner 2023):** „Kommen Vertragsbedienstete den Verpflichtungen gemäß
Abs 1 und 1a nicht nach, verlieren sie für die Dauer der Säumnis den Anspruch auf ihre Bezüge, es sei denn, sie machen
glaubhaft, dass der Erfüllung dieser Verpflichtung unabwendbare Hindernisse entgegen gestanden sind.“

**§ 41 Gem-VBG (LSB40017940, in Kraft seit 1. Jänner 2016).** Abs 2: „Die Stundenanzahl nach Abs 1vermindert sich
entsprechend, wenn die Vertragsbediensteten nicht vollbeschäftigt sind.“ Abs 4: „Ergeben sich bei der Umrechnung des
Urlaubsausmaßes Bruchteile von Stunden, sind diese auf ganze Stunden aufzurunden.“

**§ 42 Gem-VBG (LSB40026944, in Kraft seit 1. Jänner 2023).** Abs 1 Satz 2: „Vertragsbedienstete haben Anspruch, soweit nicht
zwingende dienstliche Gründe entgegenstehen, die Hälfte des Erholungsurlaubs ungeteilt zu verbrauchen.“ Satz 3: Kommt keine
Einigung zustande, ist der Dienstgeber „nach einer erfolgten schriftlichen Aufforderung, den Urlaub innerhalb einer angemessen
zu setzenden Frist zu verbrauchen, berechtigt, den Verbrauch von nicht verfallenem Erholungsurlaub aus vorangegangenen
Kalenderjahren im Umfang von maximal zwei Wochen bzw 80 Stunden (bei Teilzeit gemäß § 41 aliquot) durch kalendermäßige
Festsetzung anzuordnen.“ Abs 2: Ein Urlaubstag je Kalenderjahr kann einseitig bestimmt werden; der Zeitpunkt ist dem
Dienstgeber „spätestens drei Monate im Vorhinein schriftlich bekannt zu geben.“ Satz 3: „Kann die oder der
Vertragsbedienstete den Urlaubstag auf Grund einer Verfügung gemäß § 46 nicht antreten, sind Dienstleistungen an diesem Tag
besoldungsrechtlich wie Dienstleistungen an einem Sonn- oder Feiertag zu behandeln.“ Satz 4: „In diesem Fall besteht für das
laufende Kalenderjahr kein Recht auf die neuerliche einseitige Bestimmung eines Urlaubstages.“

**§ 44 Gem-VBG (LSB40003612, in Kraft seit 1. Jänner 2002):** Vertragsbediensteten „kann bei Vorliegen besonders
berücksichtigungswürdiger Umstände auf ihren Antrag der Verbrauch des ganzen oder eines Teils des im nächsten Kalenderjahr
gebührenden Erholungsurlaubs gestattet werden.“

**§ 45 Gem-VBG (LSB40026945, in Kraft seit 1. Jänner 2023).** Abs 1: Bei Erkrankung im Urlaub „sind auf Werktage (Arbeitstage)
fallende Tage der Erkrankung“ nicht anzurechnen, wenn die Krankheit weder vorsätzlich noch grob fahrlässig herbeigeführt ist
und „länger als drei Kalendertage gedauert“ hat; nur Tage der Dienstunfähigkeit zählen. Abs 3: Mitteilung nach dreitägiger
Krankheitsdauer unverzüglich (oder nachgeholt); ärztliches Zeugnis beim Wiederantritt, im Ausland mit behördlicher
Bestätigung, außer bei Behandlung in einer Krankenanstalt mit deren Bestätigung; sonst ist Abs 1 nicht anzuwenden. Abs 4: Für
Bedienstete, die im Ausland verwendet werden und dort wohnen, gilt dieser Staat als Inland. Abs 5: keine Anwendung bei
dem Erholungszweck widersprechender Erwerbstätigkeit in ursächlichem Zusammenhang. Abs 6: Abs 1 bis 5 gelten auch bei
Unfall und bei Anspruch auf Pflegefreistellung.

**§ 46 Abs 2 Gem-VBG (LSB40017941, in Kraft seit 1. Jänner 2016):** Bei abändernder dienstlicher Verfügung oder Rückberufung
sind die unvermeidlichen Mehrauslagen zu ersetzen, auch jene für im gemeinsamen Haushalt lebende nahe Angehörige, „wenn ihnen
ein Urlaubsantritt oder eine Fortsetzung des Urlaubs ohne die oder den Vertragsbediensteten nicht zumutbar ist.“

## Geltungsbeginn

Die Funktionen nehmen einen `stichtag` und geben vor der gelesenen Fassung `none`: §§ 27, 42 und 45 seit dem 1. Jänner 2023,
§§ 41 und 46 seit dem 1. Jänner 2016, § 44 seit dem 1. Jänner 2002. Ältere Fassungen sind nicht gelesen.

## Lesarten

* **Anordnung (§ 42 Abs 1):** Zwei Wochen „bzw“ 80 Stunden, bei Teilzeit aliquot. Liegt die Stundenzahl zwischen dem genauen
  Anteil und dem auf ganze Stunden aufgerundeten, ist `offen` (§ 41 Abs 4 ordnet das Aufrunden nur für die Umrechnung an). Liegt
  erst die Summe mit früheren Anordnungen darüber, ist `offen` (je Anordnung oder insgesamt). Dass die gesetzte Frist abgelaufen sein muss, ist eine *Lesart* des Satzes „nach einer
  erfolgten schriftlichen Aufforderung“.
* **Drei Monate vorher (§ 42 Abs 2):** Vorwärts (drei Monate nach der Bekanntgabe) und rückwärts (drei Monate vor dem
  Urlaubstag) gerechnet; an Monatsenden können beide abweichen, dann `offen`. Ebenso am rechnerisch letzten Tag selbst
  (ob er noch drei Monate „im Vorhinein“ liegt) und, wenn er auf einen freien Tag fällt, bis zum nächsten Werktag: Der Text
  ordnet eine Verschiebung weder an noch schließt er sie aus (`sbg_bekanntgabe_grenze`).
* **Erkrankung:** Feststehende Ausschlüsse (höchstens drei Kalendertage, Vorsatz, Erwerbstätigkeit, fehlende Pflichten) gehen
  offenen Wertungen vor. Nach Abs 6 gelten die Abs 1 bis 5 auch bei Unfall und Pflegefreistellung, samt Vorsatz und
  Erwerbstätigkeit; die Werktage sind dabei die der Dienstunfähigkeit oder der Pflege.

## Befunde

* **Alter Urlaub kann angeordnet werden, höchstens zwei Wochen (`sbg_anordnung_grenze`):** Bei Vollzeit 80 Stunden, bei halber
  Zeit 40.

## Rechtsprechung

Abfragen (RIS, 26. 12. 2026), Entscheidungstexte der Justiz: ‚Gemeinde-Vertragsbedienstetengesetz Entlassung‘ (18 Treffer),
‚… Kündigung Salzburg‘ (3), ‚… Urlaub Erkrankung‘ (0), ‚Gemeindevertragsbedienstetengesetz Ausbildungskosten‘ (1, anderes Land);
Rechtssätze zu ‚Stmk GVBG §35‘, ‚Sbg Gem-VBG §116‘ und ‚§119‘: keine Treffer. Die Treffer wurden nur auf Fundstellen zu den
modellierten Bestimmungen durchsucht. Zu §§ 27, 41 bis 46 wurde nichts gefunden.

## Nicht modelliert

* § 27 Abs 1 bis 2 (Anzeige und Untersuchung als Pflichten ohne eigene Rechenregel), § 41 Abs 1, 3 und 5 (Umrechnung als
  Ermessen), § 41 Abs 2 Satz 2 (Neuberechnung nach dem Durchschnitt bei Änderung im Jahr; `wochenstunden` ist ein fester Wert), § 42 Abs 3 (Bevorzugung betriebsfreier Zeiten), § 45 Abs 2 (Urlaub in Stunden),
  § 46 Abs 1, § 42 Abs 1 Satz 2 (Anspruch, die Hälfte des Urlaubs ungeteilt zu verbrauchen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 Abs 3, 41 Abs 2, 42, 44, 45, 46 Gem-VBG (Salzburg) | `sbg_anordnung_grenze`, `sbg_erkrankung_grenze`

namespace AustrianLawLean.SbgGVBG.Verbrauch

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 41 Abs 2 und 4: Jahresausmaß in Stunden bei Teilzeit, auf ganze Stunden aufgerundet. `wochenstunden` höchstens
`vollzeit`. `none` vor 2016. -/
def teilzeitAusmass (stichtag : Datum) (vollStunden wochenstunden vollzeit : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2016, 1, 1⟩ ∨ vollzeit = 0 then none
  else some ((vollStunden * min wochenstunden vollzeit + (vollzeit - 1)) / vollzeit)

/-- § 42 Abs 1 Satz 3: Darf der Dienstgeber den Verbrauch von `stunden` alten Urlaubs anordnen? Erfordert fehlende Einigung,
eine schriftliche Aufforderung mit angemessener Frist (Wertung) und den Ablauf der Frist; Grenze 80 Stunden aliquot. `none`
vor 2023. `frueherAngeordnet`: Stunden aus früheren Anordnungen; überschreiten erst sie zusammen die Grenze, ist offen (ob
sie je Anordnung oder insgesamt gilt, sagt der Text nicht). -/
def anordnungZulaessig (stichtag : Datum) (keineEinigung schriftlichAufgefordert fristAbgelaufen : Bool)
    (fristAngemessen : Wertung) (stunden wochenstunden vollzeit : Nat) (alterUrlaubNichtVerfallen : Bool)
    (frueherAngeordnet : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if keineEinigung = false ∨ schriftlichAufgefordert = false ∨ fristAbgelaufen = false ∨
      alterUrlaubNichtVerfallen = false ∨ vollzeit = 0 ∨
      (80 * min wochenstunden vollzeit + (vollzeit - 1)) / vollzeit < stunden then some .nein
  else if 80 * min wochenstunden vollzeit < stunden * vollzeit then
    some (match fristAngemessen with
      | .nein => .nein
      | _ => .offen)
  else if 80 * min wochenstunden vollzeit < (frueherAngeordnet + stunden) * vollzeit then
    some (match fristAngemessen with
      | .nein => .nein
      | _ => .offen)
  else some fristAngemessen

/-- § 42 Abs 2: Ist die Bekanntgabe des einseitig bestimmten Urlaubstags rechtzeitig (spätestens drei Monate vorher)? Vor dem
rechnerisch letzten Tag `ja`; an diesem Tag (Zählweise) offen; fällt er auf einen freien Tag, bis zum nächsten Werktag offen
(Verschiebung, Lesart); danach `nein`. -/
def bekanntgabeRechtzeitig (stichtag bekanntgabe urlaubstag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ || bekanntgabe.jahr < 2000 || urlaubstag.jahr < 2000 then none
  else
    let vorwaerts := Datum.le (Datum.plusMonate bekanntgabe 3) urlaubstag
    let letzter := Datum.plusMonate ⟨urlaubstag.jahr - 1, urlaubstag.monat, urlaubstag.tag⟩ 9
    some (if vorwaerts ∧ Datum.lt bekanntgabe letzter then .ja
      else if !vorwaerts ∧ !Datum.le bekanntgabe letzter ∧
          (Grundlagen.Fristende.endeAvgOderArt5 letzter).spaet < bekanntgabe.toTag then .nein
      else .offen)

/-- § 42 Abs 2 Satz 3: Ist eine Dienstleistung am einseitig bestimmten Urlaubstag besoldungsrechtlich wie an einem Sonn- oder
Feiertag zu behandeln? `some true`, wenn der bestimmte Tag (`bestimmt`) wegen einer Verfügung nach § 46
(`wegenVerfuegung`) nicht angetreten werden konnte und an ihm Dienst geleistet wurde. Sonst sagt der Satz nichts (`none`),
ebenso vor 2023. -/
def dienstWieSonntag (stichtag : Datum) (bestimmt wegenVerfuegung dienstGeleistet : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if bestimmt && wegenVerfuegung && dienstGeleistet then some true else none

/-- § 42 Abs 2: Kann in diesem Kalenderjahr (noch) ein Tag einseitig bestimmt werden? `bestimmt` sagt, ob schon einer
bestimmt wurde, auch einer, der wegen einer Verfügung nach § 46 nicht angetreten werden konnte. -/
def einseitigerTag (stichtag : Datum) (bestimmt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none else some (!bestimmt)

/-- § 44: Vorgriff auf den Urlaub des nächsten Kalenderjahres, Kann-Bestimmung. -/
def vorgriff (jetzt jahrDesUrlaubs : Nat) (antrag : Bool) (besondereUmstaende : Wertung) : Option Wertung :=
  if jetzt < 2002 ∨ jahrDesUrlaubs ≠ jetzt + 1 then none
  else if antrag = false then some .nein
  else some (match besondereUmstaende with
    | .nein => .nein
    | _ => .offen)

/-- § 45 Abs 1 und 6: Anlass. -/
inductive Anlass where
  | krankheit
  | unfall
  | pflegefreistellung
  deriving DecidableEq, Repr

/-- Eingaben zur Verhinderung während des Urlaubs. -/
structure Verhinderung where
  anlass : Anlass
  kalendertage : Nat
  /-- Werktage (Arbeitstage) der Dienstunfähigkeit. -/
  werktageDienstunfaehig : Nat
  vorsatzOderGrobeFahrlaessigkeit : Wertung
  erwerbstaetigkeitUrsaechlich : Wertung
  /-- Mitteilung und Zeugnis nach Abs 3 (ohne die Bestätigung bei Auslandserkrankung). -/
  meldungUndZeugnis : Wertung
  /-- Im Ausland erkrankt; nach Abs 4 ist der Dienstort der im Ausland Wohnenden kein Ausland. -/
  imAusland : Bool
  /-- Behördliche Bestätigung oder Behandlung in einer Krankenanstalt mit deren Bestätigung. -/
  auslandsNachweis : Bool

/-- § 45: Werden die Tage nicht auf den Urlaub angerechnet? -/
def nichtAnzurechnen (v : Verhinderung) : Wertung :=
  if v.kalendertage ≤ 3 then .nein
  else if v.imAusland = true ∧ v.auslandsNachweis = false then .nein
  else Wertung.und (Wertung.und (Wertung.nicht v.vorsatzOderGrobeFahrlaessigkeit)
    (Wertung.nicht v.erwerbstaetigkeitUrsaechlich)) v.meldungUndZeugnis

/-- § 45 Abs 1: nicht angerechnete Werktage; `none`, solange die Wertung offen ist, und vor 2023. -/
def freieTage (stichtag : Datum) (v : Verhinderung) : Option Nat :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else match nichtAnzurechnen v with
    | .ja => some v.werktageDienstunfaehig
    | .nein => some 0
    | .offen => none

/-- § 46 Abs 2: Ersatz der Mehrauslagen in Cent. -/
def mehrauslagenErsatz (stichtag : Datum) (eigeneCent angehoerigeCent : Nat) (verfuegungOderRueckberufung : Bool)
    (ohneNichtZumutbar : Wertung) : Option Nat :=
  if Datum.lt stichtag ⟨2016, 1, 1⟩ then none
  else if verfuegungOderRueckberufung = false then some 0
  else match ohneNichtZumutbar with
    | .ja => some (eigeneCent + angehoerigeCent)
    | .nein => some eigeneCent
    | .offen => if angehoerigeCent = 0 then some eigeneCent else none

/-- § 27 Abs 3: Verlust der Bezüge für die Dauer der Säumnis. `pflichtVerletzt` meint nur die Pflichten nach § 27 Abs 1 und 1a,
nicht die Untersuchung. -/
def bezugsverlust (stichtag : Datum) (pflichtVerletzt : Bool) (hindernisGlaubhaft : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 1, 1⟩ then none
  else if pflichtVerletzt then some (Wertung.nicht hindernisGlaubhaft)
  else some .nein

/-! ## Sätze -/

/-- § 41 Abs 2 und 4: halbe Zeit, 200 Stunden voll: 100; 240 Stunden bei 30 von 40: 180; Bruchteile aufgerundet. -/
theorem sbg_teilzeit :
    teilzeitAusmass ⟨2027, 1, 1⟩ 200 20 40 = some 100 ∧ teilzeitAusmass ⟨2027, 1, 1⟩ 240 30 40 = some 180 ∧
    teilzeitAusmass ⟨2027, 1, 1⟩ 200 33 40 = some 165 ∧ teilzeitAusmass ⟨2027, 1, 1⟩ 200 25 38 = some 132 ∧
    teilzeitAusmass ⟨2015, 12, 31⟩ 200 40 40 = none := by
  decide

/-- § 42 Abs 1, Grenze beidseitig: 80 Stunden bei Vollzeit, 40 bei halber Zeit; ohne Aufforderung oder Fristablauf nicht. -/
theorem sbg_anordnung_grenze :
    anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 80 40 40 true 0 = some .ja ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 70 33 38 true 0 = some .offen ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 71 33 38 true 0 = some .nein ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 81 40 40 true 0 = some .nein ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 40 20 40 true 0 = some .ja ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 41 20 40 true 0 = some .nein ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true false true .ja 8 40 40 true 0 = some .nein ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true true false .ja 8 40 40 true 0 = some .nein ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 8 40 40 false 0 = some .nein ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ false true true .ja 8 40 40 true 0 = some .nein ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true true true .offen 8 40 40 true 0 = some .offen ∧
    anordnungZulaessig ⟨2027, 1, 1⟩ true true true .ja 40 40 40 true 48 = some .offen ∧
    anordnungZulaessig ⟨2022, 12, 31⟩ true true true .ja 8 40 40 true 0 = none := by
  decide

/-- § 42 Abs 1 Satz 3: Eine zulässige Anordnung überschreitet nie 80 Stunden. -/
theorem sbg_anordnung_hoechstens (s : Datum) (a b c d : Bool) (f : Wertung) (h w v g : Nat)
    (hz : anordnungZulaessig s a b c f h w v d g = some .ja) : h ≤ 80 := by
  unfold anordnungZulaessig at hz
  split at hz
  · exact absurd hz (by simp)
  · split at hz
    · exact absurd hz (by decide)
    · rename_i hn
      split at hz
      · cases f <;> exact absurd hz (by decide)
      · rename_i hx
        have hv : 0 < v := by omega
        have h80 : h * v ≤ 80 * min w v := by omega
        have hm : 80 * min w v ≤ 80 * v := Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
        exact Nat.le_of_mul_le_mul_right (Nat.le_trans h80 hm) hv

/-- Beispiel: Anwendung bei Vollzeit und 80 Stunden. -/
example : (80 : Nat) ≤ 80 :=
  sbg_anordnung_hoechstens ⟨2027, 1, 1⟩ true true true true .ja 80 40 40 0 (by decide)

/-- § 42 Abs 2: vor dem rechnerisch letzten Tag rechtzeitig, an ihm offen, einen Tag später nicht; fällt er auf einen
Sonntag, ist der Montag offen; ebenso am Monatsende; ein Tag je Jahr. -/
theorem sbg_bekanntgabe_grenze :
    bekanntgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 14⟩ ⟨2027, 4, 15⟩ = some .ja ∧
    bekanntgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = some .offen ∧
    bekanntgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 18⟩ ⟨2027, 4, 17⟩ = some .offen ∧
    bekanntgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 19⟩ ⟨2027, 4, 17⟩ = some .nein ∧
    bekanntgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 1, 16⟩ ⟨2027, 4, 15⟩ = some .nein ∧
    bekanntgabeRechtzeitig ⟨2027, 1, 1⟩ ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = some .offen ∧
    einseitigerTag ⟨2027, 1, 1⟩ false = some true ∧ einseitigerTag ⟨2027, 1, 1⟩ true = some false := by
  decide

/-- § 42 Abs 2 Satz 3 und 4: Nach einer Verfügung wird der Dienst an diesem Tag wie an einem Sonntag behandelt, und ein neuer
Tag kann im Jahr nicht bestimmt werden. -/
theorem sbg_gvbg_verfuegung_urlaubstag :
    dienstWieSonntag ⟨2027, 1, 1⟩ true true true = some true ∧ einseitigerTag ⟨2027, 1, 1⟩ true = some false ∧
    dienstWieSonntag ⟨2027, 1, 1⟩ true false true = none ∧ dienstWieSonntag ⟨2027, 1, 1⟩ false true true = none ∧
    dienstWieSonntag ⟨2027, 1, 1⟩ true true false = none ∧ dienstWieSonntag ⟨2022, 12, 31⟩ true true true = none := by
  decide

/-- § 44: Ermessen nur mit Antrag und Umständen, nur auf das nächste Jahr. -/
theorem sbg_vorgriff :
    vorgriff 2027 2028 true .ja = some .offen ∧ vorgriff 2027 2028 false .ja = some .nein ∧
    vorgriff 2027 2028 true .nein = some .nein ∧ vorgriff 2027 2027 true .ja = none := by
  decide

/-- Vier Tage krank mit erfüllten Pflichten im Inland. -/
def beispielKrank : Verhinderung :=
  { anlass := .krankheit, kalendertage := 4, werktageDienstunfaehig := 3, vorsatzOderGrobeFahrlaessigkeit := .nein,
    erwerbstaetigkeitUrsaechlich := .nein, meldungUndZeugnis := .ja, imAusland := false, auslandsNachweis := false }

/-- § 45: vier Kalendertage ja, drei nein; Ausland nur mit Nachweis; Vorsatz, Erwerbstätigkeit und fehlende Meldung schließen
aus. -/
theorem sbg_erkrankung_grenze :
    freieTage ⟨2027, 7, 1⟩ beispielKrank = some 3 ∧
    freieTage ⟨2027, 7, 1⟩ { beispielKrank with kalendertage := 3 } = some 0 ∧
    freieTage ⟨2027, 7, 1⟩ { beispielKrank with imAusland := true } = some 0 ∧
    freieTage ⟨2027, 7, 1⟩ { beispielKrank with imAusland := true, auslandsNachweis := true } = some 3 ∧
    freieTage ⟨2027, 7, 1⟩ { beispielKrank with vorsatzOderGrobeFahrlaessigkeit := .ja } = some 0 ∧
    freieTage ⟨2027, 7, 1⟩ { beispielKrank with erwerbstaetigkeitUrsaechlich := .ja } = some 0 ∧
    freieTage ⟨2027, 7, 1⟩ { beispielKrank with meldungUndZeugnis := .nein } = some 0 ∧
    freieTage ⟨2027, 7, 1⟩ { beispielKrank with meldungUndZeugnis := .offen } = none ∧
    freieTage ⟨2027, 7, 1⟩ { beispielKrank with anlass := .pflegefreistellung } = some 3 ∧
    freieTage ⟨2022, 7, 1⟩ beispielKrank = none := by
  decide

/-- § 46 Abs 2: Angehörige nur bei Unzumutbarkeit. -/
theorem sbg_mehrauslagen :
    mehrauslagenErsatz ⟨2027, 1, 1⟩ 50000 30000 false .ja = some 0 ∧
    mehrauslagenErsatz ⟨2027, 1, 1⟩ 50000 30000 true .ja = some 80000 ∧
    mehrauslagenErsatz ⟨2027, 1, 1⟩ 50000 30000 true .nein = some 50000 ∧
    mehrauslagenErsatz ⟨2027, 1, 1⟩ 50000 30000 true .offen = none ∧
    mehrauslagenErsatz ⟨2015, 12, 31⟩ 50000 0 true .ja = none := by
  decide

/-- § 27 Abs 3: Verlust nur bei Verletzung ohne glaubhaftes Hindernis. -/
theorem sbg_bezugsverlust :
    bezugsverlust ⟨2027, 1, 1⟩ true .nein = some .ja ∧ bezugsverlust ⟨2027, 1, 1⟩ true .ja = some .nein ∧
    bezugsverlust ⟨2027, 1, 1⟩ false .nein = some .nein ∧ bezugsverlust ⟨2022, 12, 31⟩ true .nein = none := by
  decide

end AustrianLawLean.SbgGVBG.Verbrauch
