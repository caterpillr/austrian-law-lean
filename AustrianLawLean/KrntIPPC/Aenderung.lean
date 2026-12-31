import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner IPPC-Anlagengesetz: Änderungen, Stilllegung, Anpassung an BVT (§§ 2, 3, 5, 6, 6b und 7)

Kärntner IPPC-Anlagengesetz (Ktn. IPPC-AnlG), Gesetzesnummer 20000115, RIS, Landesrecht Kärnten, Fassung vom
29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Fassung: § 2 (`LKT40015706`), § 3 (`LKT40015709`), § 5 (`LKT40015711`), § 6 (`LKT40015712`) und § 7 (`LKT40015713`), seit
1. August 2021; § 6b (`LKT40009740`), seit 11. Jänner 2014.

Zitate:
* § 2 Abs 6: „wenn die Änderung oder Erweiterung für sich genommen die im § 1 Abs. 1 festgelegten Schwellenwerte erreicht oder überschreitet“;
  „wobei die beantragte Änderung eine Kapazitätsausweitung von mindestens 25 vH des Schwellenwertes erreichen muss“
* § 3 Abs 4: „sind der Behörde spätestens vier Wochen vor ihrer Ausführung anzuzeigen.“
* § 5 Abs 3 lit b: „der Sanierungsplan hat die Einhaltung der Anforderungen nach lit. a binnen sechs Monaten sicherzustellen“
* § 6 Abs 6: „für einen Gesamtzeitraum von höchstens neun Monaten“
* § 6b Abs 1: „ist der Behörde längstens innerhalb von vier Wochen anzuzeigen.“
* § 7 Abs 3: „Der Betreiber hat innerhalb von vier Jahren nach Veröffentlichung von BVT-Schlussfolgerungen zur Haupttätigkeit der Anlage“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Funktionen mit Stichtag antworten vor dem 1. August 2021 mit `none` (§ 6b vor dem 11. Jänner 2014). Frühere Fassungen sind nicht gelesen.

## Frühjahr 2020

Die COVID-19-Sondergesetze (Fristen zwischen 22. März und 30. April 2020) sind nicht berücksichtigt: Die Anzeige der Stilllegung (§ 6b, seit 2014) ist
eine materiellrechtliche Anzeigepflicht, keine Frist in einem anhängigen Verfahren (Lesart, nicht geprüft). Die übrigen Funktionen beginnen 2021.

## Lesarten

* Die Funktionen setzen voraus, dass die Anlage unter das Gesetz fällt (`KrntIPPC.Geltung.anlageErfasst`).
* § 2 Abs 6 Satz 2: Die Summe der innerhalb von fünf Jahren genehmigten und beantragten Kapazitäten wird am Schwellenwert gemessen (erreicht oder
  überschreitet, wie in Satz 1).
* Eine Änderung, die keine der beiden Zahlenregeln erfüllt, ist nur dann wesentlich, wenn sie erhebliche nachteilige Auswirkungen haben kann
  (Wertung). „Insbesondere“ nennt Beispiele, die Zahlenregeln schließen nichts aus.
* Endet eine Frist, vorwärts oder rückwärts gerechnet, an einem freien Tag, sagt das Gesetz nicht, ob § 33 Abs 2 AVG den Tag auf den nächsten
  Werktag verschiebt; dazwischen `offen`.

## Rechtsprechung

Keine Entscheidung zu diesen Bestimmungen gefunden.

## Befunde

* Eine Erweiterung um weniger als ein Viertel des Schwellenwerts macht die Summenregel nicht anwendbar, auch wenn die Summe den Schwellenwert
  erreicht (`unter_einem_viertel_zaehlt_die_summe_nicht`).
* Anders als § 7 Abs 4 Bgld. IAG nennt § 5 Abs 4 für die Kenntnisnahme einer Änderungsanzeige keine Frist und keine Fiktion; das Modell hat dafür
  keine Funktion.

## Nicht modelliert

* Antragsunterlagen (§ 3 Abs 2 und 3), Beteiligung der Öffentlichkeit (§§ 4, 4a), BVT-Schlussfolgerungen (§ 4b), Bewilligungsvoraussetzungen (§ 5).
* Die Übergangsbestimmungen der Änderungsgesetze (anhängige Verfahren nach altem Recht, Anpassung vor 2013 genehmigter Anlagen).
* Die Emissionsgrenzwerte (§ 6 Abs 1 bis 5), Unterlagen zur Stilllegung (§ 6b Abs 2 bis 5), Unfälle und Nichteinhaltung (§ 6c, „unverzüglich“).

@nicht-modelliert 20000115/p6/abs1, 20000115/p6/abs1a, 20000115/p6/abs2, 20000115/p6/abs3, 20000115/p6/abs4, 20000115/p6/abs5: Emissionsgrenzwerte, technische Wertungen und Bescheidinhalt.
@nicht-modelliert 20000115/p5/abs3/satz1, 20000115/p5/abs3/lita/satz1, 20000115/p5/abs3/lita/satz2, 20000115/p5/abs3/litc, 20000115/p5/abs3/litd, 20000115/p5/abs3/lite, 20000115/p5/abs3/litf, 20000115/p5/abs3/litg: Inhalt des Bewilligungsbescheids (Grenzwerte, Überwachung, Auflagen), ohne eigene Zahl oder Frist in diesen Gliedern; die Behörde legt ihn fest.
@nicht-modelliert 20000115/p5/abs4: Kenntnisnahme der Anzeige mit Auflagen: ohne Frist und ohne Fiktion.
@nicht-modelliert 20000115/p5/abs1, 20000115/p5/abs2, 20000115/p5/abs2a, 20000115/p5/abs2b, 20000115/p5/abs2c, 20000115/p5/abs5: Bewilligungsvoraussetzungen und Stand der Technik: Wertungen; Abs 5 Tierschutz.
@nicht-modelliert 20000115/p2/abs1, 20000115/p2/abs2, 20000115/p2/abs3, 20000115/p2/abs4, 20000115/p2/abs5, 20000115/p2/abs7, 20000115/p2/abs8, 20000115/p2/abs9, 20000115/p2/abs10, 20000115/p2/abs11, 20000115/p2/abs12, 20000115/p2/abs13, 20000115/p2/abs14, 20000115/p2/abs15, 20000115/p2/abs16, 20000115/p2/abs17, 20000115/p2/abs18, 20000115/p2/abs19, 20000115/p2/abs20, 20000115/p2/abs21: Begriffsbestimmungen ohne berechenbare Voraussetzung.
@nicht-modelliert 20000115/p3/abs1, 20000115/p3/abs2, 20000115/p3/abs3: Bewilligungspflicht und Antragsunterlagen.
@nicht-modelliert 20000115/p6b/abs2, 20000115/p6b/abs3, 20000115/p6b/abs4, 20000115/p6b/abs5: Bewertung und Sanierung bei Stilllegung: Wertungen.
@nicht-modelliert 20000115/p7/abs4, 20000115/p7/abs5, 20000115/p7/abs6, 20000115/p7/abs7, 20000115/p7/abs8: Anordnungen und Informationen ohne berechenbare Frist.
-/
-- Modultabelle: §§ 2, 3, 5, 6, 6b, 7 Ktn. IPPC-Anlagengesetz (wesentliche Änderung, Anzeige vier Wochen vorher, Stilllegung binnen vier Wochen, vier Jahre nach BVT-Schlussfolgerungen) | `KrntIPPC.Aenderung.unter_einem_viertel_zaehlt_die_summe_nicht`

namespace AustrianLawLean.KrntIPPC.Aenderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Fassung seit 1. August 2021. -/
def geltungsbeginn : Datum := ⟨2021, 8, 1⟩

/-- Fassung des § 6b seit 11. Jänner 2014. -/
def stilllegungSeit : Datum := ⟨2014, 1, 11⟩

/-- Ist die Änderung wesentlich? Alle Mengen in derselben Einheit wie der Schwellenwert des § 1 Abs 1 (Plätze oder Leistung, etwa kW oder kg je Tag). `aenderung` ist die
beantragte Kapazitätsausweitung, `frueher` die Summe der in den letzten fünf Jahren genehmigten.

    @key 20000115/p2/abs6 -/
def wesentlich (stichtag : Datum) (schwelle aenderung frueher : Nat) (erheblicheAuswirkungen : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <|
    erheblicheAuswirkungen.oder
      (Wertung.ofBool (decide (schwelle ≤ aenderung) ||
        (decide (schwelle ≤ 4 * aenderung) && decide (schwelle ≤ frueher + aenderung))))

/-- Unter einem Viertel des Schwellenwerts entscheidet nur die Wertung der Auswirkungen, wie groß die Summe auch ist. -/
theorem unter_einem_viertel_zaehlt_die_summe_nicht (t : Datum) (s a f : Nat) (w : Wertung) (ht : Datum.lt t geltungsbeginn = false)
    (h : 4 * a < s) : wesentlich t s a f w = some w := by
  unfold wesentlich
  have h1 : decide (s ≤ a) = false := decide_eq_false (by omega)
  have h2 : decide (s ≤ 4 * a) = false := decide_eq_false (by omega)
  cases w <;> simp [ht, h1, h2, Wertung.oder, Wertung.ofBool]

/-- 28 Tage rückwärts vom Tag `ausfuehrung`. -/
def rueckwaertsVierWochen (ausfuehrung : Datum) : Datum := (List.range 28).foldl (fun d _ => Datum.vortag d) ausfuehrung

/-- Anzeige einer nicht wesentlichen Änderung, die auf die Umwelt wirken kann: spätestens vier Wochen (28 Tage) vor der Ausführung.

    @key 20000115/p3/abs4 -/
def anzeigeRechtzeitig (ausfuehrung anzeige : Datum) : Option Wertung :=
  if Datum.lt ausfuehrung geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (rueckwaertsVierWochen ausfuehrung) anzeige)

/-- Anzeige der endgültigen Stilllegung: längstens innerhalb von vier Wochen nach der Einstellung.

    @key 20000115/p6b/abs1 -/
def stilllegungRechtzeitig (einstellung anzeige : Datum) : Option Wertung :=
  if Datum.lt einstellung stilllegungSeit then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage einstellung 28) anzeige)

/-- Sind die Anpassungsmaßnahmen des Betreibers am Tag `tag` noch rechtzeitig? Vier Jahre nach Veröffentlichung der BVT-Schlussfolgerungen, oder
innerhalb des längeren Zeitraums, den die Behörde in der Genehmigung festlegt, wenn die Voraussetzungen des § 6 Abs 5 erfüllt sind. Ein nicht
längerer Zeitraum ändert nichts; sind die Voraussetzungen offen, ist zwischen beiden Enden `offen`. Ein freies Fristende ist offen.

    @key 20000115/p7/abs2, 20000115/p7/abs3 -/
def anpassungRechtzeitig (veroeffentlichung : Datum) (festgelegt : Option Datum) (voraussetzungen6Abs5 : Wertung) (tag : Datum) :
    Option Wertung :=
  if Datum.lt veroeffentlichung geltungsbeginn then none
  else
    let regel := rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre veroeffentlichung 4) tag
    some <| match festgelegt with
    | none => regel
    | some d =>
      let anders := rechtzeitigMitOderOhneVerschiebung d tag
      if Datum.le d (Datum.plusJahre veroeffentlichung 4) then regel
      else match voraussetzungen6Abs5 with
        | .ja => anders
        | .nein => regel
        | .offen => regel.oder (anders.und .offen)

/-- Ist die Überprüfung der Genehmigung durch die Behörde am Tag `tag` noch rechtzeitig (innerhalb derselben vier Jahre)?

    @key 20000115/p7/abs1 -/
def pruefungRechtzeitig (veroeffentlichung tag : Datum) : Option Wertung :=
  if Datum.lt veroeffentlichung geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre veroeffentlichung 4) tag)

/-- Ein Sanierungsplan darf die Einhaltung der Emissionsgrenzwerte höchstens sechs Monate später sicherstellen: `beginn` ist der Tag, ab dem die
Frist läuft (Lesart: die Bewilligung), `eingehalten` der Tag, bis zu dem der Plan die Einhaltung sicherstellt. Geprüft wird nur diese Grenze; dass der Plan vorliegt und insgesamt weniger verschmutzt wird, ist Wertung.

    @key 20000115/p5/abs3/litb -/
def sanierungsplanZulaessig (beginn eingehalten : Datum) (planLiegtVor verminderung : Wertung) : Option Wertung :=
  if Datum.lt beginn geltungsbeginn then none
  else some ((rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate beginn 6) eingehalten).und (planLiegtVor.und verminderung))

/-- Vorübergehende Abweichung zur Erprobung einer Zukunftstechnik von `von` bis `bis`: Gesamtzeitraum höchstens neun Monate (`fruehereAbweichung`: gab es schon eine, ist offen, was übrig ist; am gleichzahligen Tag neun Monate
nach `von` offen), und danach wird die Technik beendet oder mindestens die
BVT-Emissionswerte erreicht. Die Behörde „kann“ genehmigen.

    @key 20000115/p6/abs6 -/
def zukunftstechnikMoeglich (von bis : Datum) (fruehereAbweichung : Wertung) (beendetOderBvtErreicht : Wertung) : Option Wertung :=
  if Datum.lt von geltungsbeginn || Datum.lt bis von then none
  else
    let grenze := Datum.plusMonate von 9
    let dauer : Wertung := if Datum.lt bis grenze then .ja else if Datum.le bis grenze then .offen else .nein
    some ((dauer.und (fruehereAbweichung.nicht.oder .offen)).und beendetOderBvtErreicht)

/- Säue, Schwellenwert 750: Ausweitung um 750 reicht allein. -/
example : wesentlich ⟨2027, 1, 1⟩ 750 750 0 .nein = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ 750 749 0 .nein = some .nein := by decide
/- Ein Viertel von 750 sind 187,5: 188 genügt, 187 nicht. -/
example : wesentlich ⟨2027, 1, 1⟩ 750 188 562 .nein = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ 750 188 561 .nein = some .nein := by decide
example : wesentlich ⟨2027, 1, 1⟩ 750 187 700 .nein = some .nein := by decide
example : wesentlich ⟨2027, 1, 1⟩ 750 10 0 .ja = some .ja := by decide
example : wesentlich ⟨2027, 1, 1⟩ 750 10 0 .offen = some .offen := by decide
example : wesentlich ⟨2021, 7, 31⟩ 750 800 0 .nein = none := by decide
example : anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = some .ja := by decide
example : anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 2⟩ = some .nein := by decide
/- Einstellung am 1. März 2027: vier Wochen später ist der 29. März (Ostermontag): der Dienstag ist offen. -/
example : stilllegungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some .offen := by decide
example : stilllegungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some .nein := by decide
example : stilllegungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ = some .ja := by decide
example : stilllegungRechtzeitig ⟨2014, 1, 10⟩ ⟨2014, 1, 20⟩ = none := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ none .offen ⟨2029, 3, 6⟩ = some .nein := by decide
/- Der 3. März 2029 ist ein Samstag: am Montag, 5. März, wäre er nach § 33 Abs 2 AVG noch offen. -/
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ none .offen ⟨2029, 3, 3⟩ = some .ja := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2031, 3, 3⟩) .ja ⟨2031, 3, 3⟩ = some .ja := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2031, 3, 3⟩) .nein ⟨2031, 3, 3⟩ = some .nein := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2031, 3, 3⟩) .offen ⟨2031, 3, 3⟩ = some .offen := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2031, 3, 3⟩) .offen ⟨2028, 3, 3⟩ = some .ja := by decide
example : anpassungRechtzeitig ⟨2025, 3, 3⟩ (some ⟨2027, 3, 1⟩) .ja ⟨2028, 3, 1⟩ = some .ja := by decide
example : pruefungRechtzeitig ⟨2025, 3, 3⟩ ⟨2029, 3, 6⟩ = some .nein := by decide
example : sanierungsplanZulaessig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ .ja .ja = some .ja := by decide
example : sanierungsplanZulaessig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ .ja .ja = some .nein := by decide
example : sanierungsplanZulaessig ⟨2021, 7, 31⟩ ⟨2021, 9, 3⟩ .ja .ja = none := by decide
example : zukunftstechnikMoeglich ⟨2026, 1, 1⟩ ⟨2026, 9, 30⟩ .nein .ja = some .ja := by decide
example : zukunftstechnikMoeglich ⟨2026, 1, 1⟩ ⟨2026, 10, 1⟩ .nein .ja = some .offen := by decide
example : zukunftstechnikMoeglich ⟨2026, 1, 1⟩ ⟨2026, 10, 2⟩ .nein .ja = some .nein := by decide
/- Gab es schon eine Abweichung, zählt sie zum Gesamtzeitraum; ihre Dauer kennt das Modell nicht. Ein Ende vor dem Beginn ist keine Eingabe. -/
example : zukunftstechnikMoeglich ⟨2026, 1, 1⟩ ⟨2026, 5, 1⟩ .ja .ja = some .offen := by decide
example : zukunftstechnikMoeglich ⟨2026, 5, 1⟩ ⟨2026, 1, 1⟩ .nein .ja = none := by decide

end AustrianLawLean.KrntIPPC.Aenderung
