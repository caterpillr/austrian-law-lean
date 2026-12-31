import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Kinder- und Jugendhilfegesetz (K-KJHG): Ferienlager, Jugenderholungsheime und Aberkennung (§§ 36 Abs 10, 38)

Fassung: RIS, abgerufen am 28. Dezember 2026. § 36: LKT40008922 (ab 31. 12. 2013, der Abruf zum 1. 1. 2014 gibt dieselbe
Dokumentnummer). § 38: LKT40011306 (ab 4. 2. 2017); frühere Fassung: LKT40008924. Gesetzesnummer 20000255.
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 36 Abs 10 (Wortlaut): „Die Bewilligung ist von der Landesregierung mit Bescheid abzuerkennen, wenn 1. die
sozialpädagogische Einrichtung mehr als drei Jahre nicht betrieben wird; 2. der Bewilligungsinhaber die sozialpädagogische
Einrichtung nicht selbst weiterbetreibt; 3. eine der Bewilligungsvoraussetzungen gemäß Abs. 4 nicht mehr vorliegt;
4. schwerwiegende Mängel trotz Aufforderung nicht behoben werden; 5. im Rahmen der Aufsicht wiederholt gegen Abs. 9 iVm
§ 20 verstoßen wurde.“

§ 38 (Wortlaut):
„4. Abschnitt Jugenderholungsheime und Ferienlager § 38 Anzeigepflicht für Jugenderholungsheime und Ferienlager (1)
Jugenderholungsheime sind ortsfeste Einrichtungen, die regelmäßig insgesamt mindestens vier Wochen im Jahr für die
Unterbringung Minderjähriger zu Erholungszwecken bestimmt sind und nicht als Beherbergungsbetrieb geführt werden.
Ferienlager sind mobile Einrichtungen, die der Unterbringung von Minderjährigen zu Erholungszwecken dienen, wie
beispielsweise Zeltlager. (2) In einem Jugenderholungsheim oder einem Ferienlager dürfen vom Betreiber des
Jugenderholungsheimes oder Organisator des Ferienlagers nur Personen zur Mitarbeit herangezogen werden, deren
persönliche Eignung im Sinne des § 11 Abs. 3 gegeben ist. Der fachliche Leiter des Jugenderholungsheimes oder
Ferienlagers hat älter als 21 Jahre zu sein. (3) Jugenderholungsheime oder Ferienlager sind acht Wochen vor Aufnahme
des Betriebes oder vor Beginn der Bezirksverwaltungsbehörde anzuzeigen. Der Anzeige sind der Name und Geburts- sowie
Kontaktdaten des fachlichen Leiters anzuschließen. (4) Die Bezirksverwaltungsbehörde hat den Betrieb des
Jugenderholungsheimes oder des Ferienlagers binnen sechs Wochen zu untersagen, wenn der fachliche Leiter das 21.
Lebensjahr noch nicht vollendet hat. (5) Die Bezirksverwaltungsbehörde darf im Einzelfall die Erfüllung der
Voraussetzungen nach Abs. 2 und die Richtigkeit der Anzeige gemäß Abs. 3 vor Ort überprüfen. Werden Hinweise beim
Betrieb eines Jugenderholungsheimes oder der Durchführung eines Ferienlagers auf eine Kindeswohlgefährdung bekannt,
hat die Bezirksverwaltungsbehörde eine Überprüfung vorzunehmen. Im Rahmen der Überprüfung kann im Einzelfall von
Mitarbeitern im Jugenderholungsheim oder Ferienlager eine aktuelle Strafregisterbescheinigung verlangt werden. § 11
Abs. 3 des Kärntner Berufsqualifikationen-Anerkennungsgesetzes, LGBl. Nr. 10/2009, ist anzuwenden. (6) Ergibt die
Überprüfung, dass die persönlichen Voraussetzungen eines Mitarbeiters oder des fachlichen Leiters gemäß Abs. 2 nicht
erfüllt sind, hat die Bezirksverwaltungsbehörde eine sofortige Herstellung der Voraussetzungen mit Bescheid
aufzutragen. Wird diesem Auftrag nicht entsprochen oder ergibt die Überprüfung, dass durch den weiteren Betrieb des
Jugenderholungsheimes oder Ferienlagers das Kindeswohl gefährdet wäre, hat die Bezirksverwaltungsbehörde den weiteren
Betrieb des Jugenderholungsheimes oder Ferienlagers mit Bescheid zu untersagen. Der Bescheid ist aufzuheben, wenn die
Voraussetzungen gemäß Abs. 2 erfüllt werden. (7) Die Anzeigepflicht gemäß Abs. 3 gilt nicht für Träger, die gemäß § 15
für die Erbringung dieser Leistung als geeignet festgestellt wurden, und für Schulbehörden.“

§ 69 Abs 6 (Auszug): „Jugenderholungsheime oder Ferienlager, die im Zeitpunkt des Inkrafttretens dieses Gesetzes den Betrieb
oder die Durchführung gemäß § 25 des Kärntner Jugendwohlfahrtsgesetzes“ angezeigt haben und innerhalb der Frist nicht
untersagt wurden, „bedürfen keiner neuerlichen Anzeige gemäß § 38.“ (LKT40008955)

## Lesarten

* **Alte Anzeigen** (§ 69 Abs 6): Ob eine Anzeige nach dem K-JWG vorlag und nicht untersagt wurde, ist die Eingabe
  `altAngezeigt`. Für welche späteren Durchführungen eines Ferienlagers sie wirkt, sagt der Text nicht; das Modell nimmt die
  Eingabe so, wie sie gestellt wird.
* **„acht Wochen vor“** (Abs 3): Die Anzeige ist rechtzeitig, wenn sie spätestens 56 Tage vor dem Beginn einlangt. Fällt
  dieser Tag auf ein Wochenende oder einen Feiertag, ist offen, ob die rückwärts gerechnete Frist schon am letzten Werktag
  davor endet (§ 33 Abs 2 AVG spiegelbildlich, `Fristfunktion.rueckwaertsBehoerde`); dazwischen gibt das Modell `offen`.
* **„älter als 21 Jahre“** (Abs 2) und „das 21. Lebensjahr noch nicht vollendet“ (Abs 4): Vor dem 21. Geburtstag ist beides
  klar verfehlt, ab dem 22. Geburtstag beides klar erfüllt. Dazwischen ist `leiterAlt` offen, weil „älter als 21“ auch
  „mindestens 22“ heißen kann; der Untersagungsgrund des Abs 4 liegt aber ab dem 21. Geburtstag jedenfalls nicht vor.
* **Stichtag des Alters für Abs 4.** Der Text nennt keinen. Ist die Person bei Beginn noch nicht 21, liegt der Grund vor; ist
  sie es schon beim Einlangen der Anzeige, liegt er nicht vor; dazwischen `offen`.
* **§ 36 Abs 10 Z 1** („mehr als drei Jahre nicht betrieben“): Gezählt wird vom ersten Tag ohne Betrieb; am dritten
  Jahrestag sind die drei Jahre erreicht, „mehr“ sind sie erst am Tag danach. Ob eine Unterbrechung den Lauf neu beginnt,
  ist nicht modelliert.

## Rechtsprechung

Abgefragt am 28. 12. 2026: `ris.py judikatur --suchworte "Jugenderholungsheim" --gericht Lvwg` und `--gericht Vwgh`
(je 0 Treffer), `ris.py judikatur "KJHG Krnt" --gericht Lvwg` (4 Treffer: §§ 1 bis 3, 39, 41, 50 bis 53, 36 Abs 9 und 17,
27; keiner zu § 36 Abs 10 oder § 38) und `--gericht Vwgh` (0 Treffer). Keine Rechtsprechung zu diesen Bestimmungen im Modell.

## Geltungsbeginn

§ 38 in dieser Fassung gilt ab 4. 2. 2017; davor (Anzeige mit Strafregisterbescheinigungen, Aufnahme erst nach Ablauf der
Frist) geben die Funktionen `none`. § 36 Abs 10 gilt ab 31. 12. 2013.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 38 Abs 2 verlangt „älter als 21 Jahre“, Abs 4 untersagt nur bei noch nicht vollendetem 21. Lebensjahr. Eine Person mit
  21 Jahren erfüllt nach der engeren Lesart Abs 2 nicht, ohne dass Abs 4 eine Untersagung verlangt.
* § 38 Abs 4 nennt „binnen sechs Wochen“, ohne den Beginn der Frist zu nennen; das Ende rechnet das Modell nicht.

## Befunde

* **Acht Wochen Anzeigefrist**, kein Anzeigeerfordernis für nach § 15 geeignete Träger
  (`traeger_ohne_anzeige`) und für Schulbehörden.
* **Eine unter 21 Jahre alte fachliche Leitung** führt zwingend zur Untersagung (`unter_21_untersagen`).

## Nicht modelliert

* Die persönliche Eignung der Mitarbeiter (§ 11 Abs 3), die Überprüfung und der Auftrag nach Abs 5 und 6, § 36 Abs 1 bis 9.
* Ob ein Heim oder Lager überhaupt vorliegt, soweit es an Wertungen hängt (Erholungszweck, Beherbergungsbetrieb).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 Abs 10, 38 K-KJHG | `unter_21_untersagen`, `traeger_ohne_anzeige`, `drei_jahre_sind_nicht_mehr`

namespace AustrianLawLean.KKJHG.Einrichtungen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Fristende

/-- § 38 in der Fassung ab 4. 2. 2017. -/
def giltAb38 : Datum := ⟨2017, 2, 4⟩

/-- § 36 Abs 10: ab Inkrafttreten des K-KJHG. -/
def giltAb36 : Datum := ⟨2013, 12, 31⟩

/-- § 38 Abs 1: Ist die ortsfeste Einrichtung ein Jugenderholungsheim? `wochen` sind die Wochen im Jahr, für die sie zur
Unterbringung Minderjähriger zu Erholungszwecken bestimmt ist. -/
def jugenderholungsheim (ortsfest regelmaessig beherbergungsbetrieb : Bool) (wochen : Nat) : Bool :=
  ortsfest && regelmaessig && !beherbergungsbetrieb && decide (4 ≤ wochen)

/-- § 38 Abs 3 und 7, § 69 Abs 6: Muss angezeigt werden? -/
def anzeigepflichtig (traeger15Geeignet schulbehoerde altAngezeigt : Bool) (tag : Datum) : Option Bool :=
  if tag.lt giltAb38 then none else some (!traeger15Geeignet && !schulbehoerde && !altAngezeigt)

/-- § 38 Abs 3: Ist die Anzeige am Tag `anzeige` acht Wochen vor `beginn` erfolgt? -/
def anzeigeRechtzeitig (beginn anzeige : Datum) : Option Wertung :=
  if beginn.lt giltAb38 then none
  else some ((Fristfunktion.rueckwaertsBehoerde.ende argKalender (beginn.toTag - 56)).rechtzeitig anzeige.toTag)

/-- § 38 Abs 2: Ist die fachliche Leitung „älter als 21 Jahre“? -/
def leiterAlt (geburt tag : Datum) : Wertung :=
  if vollendetAmAnfang geburt tag 22 then .ja else if vollendetAmAnfang geburt tag 21 then .offen else .nein

/-- § 38 Abs 4: Muss die Bezirksverwaltungsbehörde untersagen, weil die Leitung das 21. Lebensjahr nicht vollendet hat?
`anzeige` ist der Tag des Einlangens, `beginn` der erste Betriebstag. -/
def untersagenWegenAlters (geburt anzeige beginn : Datum) : Option Wertung :=
  if beginn.lt giltAb38 then none
  else some
    (if !vollendetAmAnfang geburt beginn 21 then .ja
     else if vollendetAmAnfang geburt anzeige 21 then .nein
     else .offen)

/-- § 36 Abs 10 Z 1: Ist die Einrichtung „mehr als drei Jahre“ nicht betrieben worden? `seit` ist der erste Tag ohne
Betrieb. -/
def dreiJahreUeberschritten (seit tag : Datum) : Option Bool :=
  if tag.lt giltAb36 then none else some ((seit.plusJahre 3).lt tag)

/-- Die übrigen Gründe des § 36 Abs 10. -/
structure Aberkennung where
  /-- Z 2: Der Inhaber betreibt nicht selbst weiter. -/
  nichtSelbst : Bool
  /-- Z 3: Eine Voraussetzung des Abs 4 liegt nicht mehr vor. -/
  voraussetzungWeg : Wertung
  /-- Z 4: Schwerwiegende Mängel werden trotz Aufforderung nicht behoben. -/
  maengel : Wertung
  /-- Z 5: wiederholter Verstoß gegen Abs 9 iVm § 20. -/
  wiederholterVerstoss : Wertung

/-- § 36 Abs 10: Ist die Bewilligung abzuerkennen? -/
def abzuerkennen (seit : Option Datum) (a : Aberkennung) (tag : Datum) : Option Wertung :=
  if tag.lt giltAb36 then none
  else some
    (oder (ofBool (match seit with | some s => (s.plusJahre 3).lt tag | none => false))
      (oder (ofBool a.nichtSelbst) (oder a.voraussetzungWeg (oder a.maengel a.wiederholterVerstoss))))

/-- § 38 Abs 7: Ein nach § 15 geeigneter Träger muss nicht anzeigen. -/
theorem traeger_ohne_anzeige (s a : Bool) (tag : Datum) (h : tag.lt giltAb38 = false) :
    anzeigepflichtig true s a tag = some false := by
  simp [anzeigepflichtig, h]

/-- Wer am ersten Betriebstag noch nicht 21 ist, führt zur Untersagung. -/
theorem unter_21_untersagen (geburt anzeige beginn : Datum) (h : beginn.lt giltAb38 = false)
    (hu : vollendetAmAnfang geburt beginn 21 = false) : untersagenWegenAlters geburt anzeige beginn = some .ja := by
  simp [untersagenWegenAlters, h, hu]

/-! ## Beispiele -/

/-- Muster: keine weiteren Gründe. -/
def musterAberkennung : Aberkennung :=
  { nichtSelbst := false, voraussetzungWeg := .nein, maengel := .nein, wiederholterVerstoss := .nein }

example : jugenderholungsheim true true false 4 = true := by decide
example : jugenderholungsheim true true false 3 = false := by decide
example : jugenderholungsheim true true true 12 = false := by decide
example : anzeigepflichtig false false false ⟨2027, 1, 4⟩ = some true := by decide
example : anzeigepflichtig false true false ⟨2027, 1, 4⟩ = some false := by decide
example : anzeigepflichtig true false false ⟨2027, 1, 4⟩ = some false := traeger_ohne_anzeige _ _ _ (by decide)
example : anzeigepflichtig false false true ⟨2027, 1, 4⟩ = some false := by decide
example : anzeigepflichtig false false false ⟨2017, 2, 3⟩ = none := by decide

/- Beginn Montag 12. 7. 2027: 56 Tage davor ist Pfingstmontag, der 17. 5.; sicher rechtzeitig bis Freitag, 14. 5. -/
example : anzeigeRechtzeitig ⟨2027, 7, 12⟩ ⟨2027, 5, 14⟩ = some .ja := by decide +kernel
example : anzeigeRechtzeitig ⟨2027, 7, 12⟩ ⟨2027, 5, 17⟩ = some .offen := by decide +kernel
example : anzeigeRechtzeitig ⟨2027, 7, 12⟩ ⟨2027, 5, 18⟩ = some .nein := by decide +kernel
/- Beginn Freitag 16. 7. 2027: 56 Tage davor ist Freitag, der 21. 5., ein Werktag. -/
example : anzeigeRechtzeitig ⟨2027, 7, 16⟩ ⟨2027, 5, 21⟩ = some .ja := by decide +kernel
example : anzeigeRechtzeitig ⟨2027, 7, 16⟩ ⟨2027, 5, 22⟩ = some .nein := by decide +kernel

example : leiterAlt ⟨2006, 7, 1⟩ ⟨2027, 6, 30⟩ = .nein := by decide +kernel
example : leiterAlt ⟨2006, 7, 1⟩ ⟨2027, 7, 1⟩ = .offen := by decide +kernel
example : leiterAlt ⟨2006, 7, 1⟩ ⟨2028, 7, 1⟩ = .ja := by decide +kernel
example : untersagenWegenAlters ⟨2006, 8, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 7, 12⟩ = some .ja :=
  unter_21_untersagen _ _ _ (by decide) (by decide +kernel)
example : untersagenWegenAlters ⟨2006, 6, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 7, 12⟩ = some .offen := by decide +kernel
example : untersagenWegenAlters ⟨2006, 5, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 7, 12⟩ = some .nein := by decide +kernel

/-- Am dritten Jahrestag sind es noch nicht „mehr als drei Jahre“. -/
theorem drei_jahre_sind_nicht_mehr : dreiJahreUeberschritten ⟨2024, 1, 4⟩ ⟨2027, 1, 4⟩ = some false
    ∧ dreiJahreUeberschritten ⟨2024, 1, 4⟩ ⟨2027, 1, 5⟩ = some true := by decide +kernel
example : abzuerkennen none musterAberkennung ⟨2027, 1, 4⟩ = some .nein := by decide
example : abzuerkennen (some ⟨2020, 1, 1⟩) musterAberkennung ⟨2027, 1, 4⟩ = some .ja := by decide +kernel
example : abzuerkennen none { musterAberkennung with maengel := .offen } ⟨2027, 1, 4⟩ = some .offen := by decide
example : abzuerkennen none { musterAberkennung with nichtSelbst := true, maengel := .offen } ⟨2027, 1, 4⟩ = some .ja := by
  decide

end AustrianLawLean.KKJHG.Einrichtungen
