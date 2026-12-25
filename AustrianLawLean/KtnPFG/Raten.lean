import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Parteienförderungsgesetz (K-PFG): Antragsjahr, Ruhen, Kürzung, Wahljahr, Rechenschaft (§§ 2, 3, 4)

Fassung: RIS, Landesrecht Kärnten, Kärntner Parteienförderungsgesetz - K-PFG (Gesetzesnummer `10000130`), konsolidierte Fassung vom
25. Dezember 2026. Dokumentnummern: § 2 (`LKT40008806`), § 3 (`LKT40011626`, seit 1. Jänner 2019), § 4 (`LKT40008808`), Anlage
(Übergangsbestimmungen, `LKT40005609`).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 2 Abs 2 Satz 2:** „Der Antrag einer auf Grund einer Landtagswahl im Landtag neu vertretenen Partei gilt auch dann als im Wahljahr
  gestellt, wenn er binnen drei Monaten ab dem Wahltag bei der Landesregierung einlangt.“
* **§ 2 Abs 4 (Auszug):** „ruhen Überweisungen der Landesregierung (Abs. 3) für die Dauer der Nichterfüllung dieser Verpflichtungen.“
* **§ 3 Abs 6a (Auszug):** „sind die errechneten Förderungssummen der einzelnen Landtagsparteien (Abs. 3 bis 6) im Verhältnis zur
  errechneten Gesamtsumme der Landesförderungen in der Höhe des Überschreitungsbetrages aliquot zu kürzen.“
* **§ 3 Abs 7 (Auszug):** „für die Berechnung der Vierteljahresraten, die vor dem Wahltag fällig werden, die Zahl der Mitglieder der
  Landtagspartei im Zeitpunkt der Landtagswahl und für die Berechnung der übrigen Vierteljahresraten die Zahl der Mitglieder der
  Landtagsparteien nach dem Wahltag zugrunde zu legen.“
* **§ 3 Abs 8:** „Ist eine Landtagspartei nach einer Landtagswahl nicht mehr im Landtag vertreten, so sind die nach der Landtagswahl
  fällig werdenden Vierteljahresraten nicht mehr auszuzahlen.“
* **§ 4 Abs 3 Satz 2:** „Derselbe Wirtschaftsprüfer darf eine Landtagspartei höchstens fünfmal hintereinander prüfen.“
* **§ 4 Abs 5:** „Kommt eine Landtagspartei ihren Verpflichtungen nach Abs. 4 bis zum Ende des der Förderung folgenden
  Kalenderjahres nicht nach oder hat das Ergebnis der Überprüfung zu schwerwiegenden Beanstandungen geführt, so erlischt für das der
  Überprüfung folgende Kalenderjahr der Anspruch auf die Landesförderung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 3 Abs 6a gilt seit dem 1. Juli 2013 (Art III Abs 1 LGBl Nr 57/2013). § 3 Abs 7 und 8 gelten in der modellierten Fassung seit dem 1. Jänner 2019 (frühere Fassung `LKT40010429`: maßgeblich waren die
Mitglieder, ‚die sich zu ihr bekennen‘); für Wahltage davor antwortet das Modell nicht. § 2 Abs 4 und § 4 (`LKT40008806`, `LKT40008808`,
seit 1. September 2013) gelten für Förderjahre ab 2012; für 2012 war nach Art III Abs 2 LGBl Nr 57/2013 die Frist der 31. Dezember 2013.

**Lesarten und Annahmen:**
* § 3 Abs 6a: Der Höchstrahmenbetrag (nach § 3 PartG) ist eine Eingabe. Gekürzt wird jede Summe auf den Anteil Rahmen durch
  Gesamtsumme; das Gesetz regelt keine Rundung, das Modell rundet auf ganze Cent ab (die Summe überschreitet den Rahmen dann nie).
* § 3 Abs 7: Eine am Wahltag selbst fällige Rate ist keine, die „vor dem Wahltag“ fällig wird, also eine „übrige“. Bei Abs 8
  („nach der Landtagswahl“) lässt das Modell den Wahltag selbst offen.
* § 2 Abs 4: ‚bis zum 15. Juni nicht nachgekommen‘ wird am Tag des Einlangens gemessen, ohne Verschiebung auf einen Werktag; ob ein
  freier Tag verschiebt, bleibt für den 16. Juni bis zum nächsten Werktag offen.
* § 4 Abs 5: Welches Jahr ‚das der Überprüfung folgende‘ ist, wenn gar nicht überprüft wurde, sagt das Gesetz nicht; das Jahr der
  Überprüfung rechnet das Modell nicht; `anspruchErlischt` sagt nur, ob ein Verlustgrund vorliegt.

## Rechtsprechung

Abfrage vom 25. Dezember 2026 (RIS, VfGH, VwGH, LVwG; ‚Parteienförderung Wahlwerbung‘, ‚Parteienförderungsgesetz Rückzahlung‘,
‚Fraktionsförderung Klubförderung Parteienförderung‘): zu §§ 2 bis 4 K-PFG in den modellierten Teilen nichts gefunden.

## Befunde

* **Die aliquote Kürzung hält den Rahmen auch nach dem Abrunden ein (`ktnKuerzung_haelt_rahmen`).**
* **Bei einer vor und nach der Wahl vertretenen Partei zählt die am Wahltag fällige Rate mit den neuen Mitgliedern, im Beispiel
  `ktnRate_am_wahltag`.**
* **Die Prüferrotation erlaubt die fünfte Prüfung, die sechste nicht (`ktnPruefer_grenze`).**

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4 K-PFG: Antrag neu vertretener Parteien, Ruhen, Kürzung, Wahljahr, Prüfer | `ktnKuerzung_haelt_rahmen`, `ktnRate_am_wahltag`

namespace AustrianLawLean.KtnPFG.Raten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## § 2 Antrag und Ruhen -/

/-- § 2 Abs 2 Satz 2: gilt der Antrag einer auf Grund der Landtagswahl vom `wahltag` neu vertretenen Partei, der am `einlangen`
einlangt, als im Wahljahr gestellt? Ein im Wahljahr einlangender Antrag ist schon nach Satz 1 im Wahljahr gestellt; Satz 2
erstreckt das („auch dann“) auf Anträge binnen drei Monaten ab dem Wahltag. Ob ein freier Tag das Ende verschiebt, ist offen. -/
def giltImWahljahr (wahltag einlangen : Datum) : Wertung :=
  if einlangen.jahr = wahltag.jahr then .ja
  else if einlangen.jahr < wahltag.jahr then .nein
  else rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate wahltag 3) einlangen

/-- § 2 Abs 4: letzter Tag, bis zu dem die Pflichten nach § 4 Abs 4 erfüllt sein müssen. `none`: vor dem Förderjahr 2012.
Für 2012 gilt Art III Abs 2 LGBl Nr 57/2013. -/
def pflichtFrist (foerderJahr : Nat) : Option Datum :=
  if foerderJahr < 2012 then none
  else if foerderJahr = 2012 then some ⟨2013, 12, 31⟩
  else some ⟨foerderJahr + 1, 6, 15⟩

/-- § 2 Abs 4: ruhen die Überweisungen am `tag`? `erfuellt`: Tag, an dem die Pflichten nach § 4 Abs 4 erfüllt wurden (`none`: noch
nicht). Sie ruhen, wenn die Frist versäumt ist, solange die Pflichten nicht erfüllt sind. `none`: für dieses Förderjahr nicht
geregelt. -/
def ueberweisungenRuhen (foerderJahr : Nat) (tag : Datum) (erfuellt : Option Datum) : Option Wertung :=
  (pflichtFrist foerderJahr).map fun frist =>
    match erfuellt with
    | some e =>
      if Datum.le e frist then .nein
      else if Datum.le e tag then .nein
      else (rechtzeitigMitOderOhneVerschiebung frist tag).nicht
    | none => (rechtzeitigMitOderOhneVerschiebung frist tag).nicht

/-! ## § 3 Abs 6a Kürzung -/

/-- Summe einer Liste von Beträgen. -/
def summe : List Nat → Nat
  | [] => 0
  | x :: xs => x + summe xs

/-- § 3 Abs 6a gilt seit dem 1. Juli 2013 (Art III Abs 1 LGBl Nr 57/2013). -/
def geltungsbeginn : Datum := ⟨2013, 7, 1⟩

/-- § 3 Abs 6a: die errechneten Förderungssummen (in Cent) werden gekürzt, wenn ihre Gesamtsumme den Höchstrahmenbetrag `rahmen`
überschreitet: jede im Verhältnis zur Gesamtsumme, abgerundet auf Cent. -/
def kuerzeBetraege (rahmen : Nat) (summen : List Nat) : List Nat :=
  if summe summen ≤ rahmen then summen else summen.map (fun b => b * rahmen / summe summen)

/-- § 3 Abs 6a für eine am `stichtag` fällige Zahlung; `none` vor dem Geltungsbeginn. -/
def kuerze (stichtag : Datum) (rahmen : Nat) (summen : List Nat) : Option (List Nat) :=
  if Datum.lt stichtag geltungsbeginn then none else some (kuerzeBetraege rahmen summen)

/-! ## § 3 Abs 7 und 8 Wahljahr -/

/-- Lage einer Landtagspartei in einem Jahr mit Landtagswahl. -/
structure Wahljahr where
  /-- Tag der Landtagswahl. -/
  wahltag : Datum
  /-- Die Partei war vor der Wahl im Landtag vertreten. -/
  vorherVertreten : Bool
  /-- Die Partei ist nach der Wahl im Landtag vertreten. -/
  nachherVertreten : Bool
  /-- § 3 Abs 7: Mitglieder der Landtagspartei im Zeitpunkt der Landtagswahl. -/
  mitgliederBisher : Nat
  /-- § 3 Abs 7: Mitglieder nach dem Wahltag. -/
  mitgliederNeu : Nat

/-- § 3 Abs 7 und 8: Zahl der Mitglieder, die der am `faellig` fälligen Vierteljahresrate zugrunde liegt; `some 0` heißt, die Rate
wird nicht ausgezahlt. `none`: für diesen Wahltag (vor 2019) oder diese Rate nicht geregelt (die Partei ist weder vorher noch
nachher vertreten, oder die Rate ist am Wahltag fällig und die Partei scheidet aus). Ebenso `none`: eine neu einziehende Partei bei einer vor dem Wahltag fälligen Rate (§ 3 Abs 7 und 8 regeln sie nicht). -/
def mitgliederFuerRate (w : Wahljahr) (faellig : Datum) : Option Nat :=
  if Datum.lt w.wahltag ⟨2019, 1, 1⟩ then none
  else if w.vorherVertreten then
    if Datum.lt faellig w.wahltag then some w.mitgliederBisher
    else if w.nachherVertreten then some w.mitgliederNeu
    else if Datum.lt w.wahltag faellig then some 0 else none
  else if w.nachherVertreten && Datum.le w.wahltag faellig then some w.mitgliederNeu
  else none

/-! ## § 4 Rechenschaft -/

/-- § 4 gilt in der gerechneten Fassung seit dem 1. September 2013. -/
def beginnRechenschaft : Datum := ⟨2013, 9, 1⟩

/-- § 4 Abs 3: darf derselbe Wirtschaftsprüfer prüfen, wenn er die Partei bisher `bisher` mal hintereinander geprüft hat?
`unvereinbar`: Satz 1 mit den Unvereinbarkeitsbestimmungen des § 9 PartG („sinngemäß“), eine Wertung. -/
def prueferZulaessig (stichtag : Datum) (unvereinbar : Wertung) (bisher : Nat) : Option Wertung :=
  if Datum.lt stichtag beginnRechenschaft then none else some (unvereinbar.nicht.und (.ofBool (decide (bisher < 5))))

/-- § 4 Abs 2 lit b Z 10: „sonstige Aufwandsarten, wobei solche über 10.000 Euro gesondert auszuweisen sind“ (Betrag in Cent). -/
def sonstigeGesondert (stichtag : Datum) (betragCent : Nat) : Option Bool :=
  if Datum.lt stichtag beginnRechenschaft then none else some (decide (1000000 < betragCent))

/-- § 4 Abs 5: erlischt für das der Überprüfung folgende Kalenderjahr der Anspruch? `erfuellt`: Tag der Erfüllung der Pflichten
nach Abs 4 (`none`: nicht erfüllt); `stand`: Tag der Beurteilung. Vor dem Ende des Folgejahres ist eine noch offene Pflicht kein
Verlustgrund. `none`: Förderjahr vor 2013 (Übergang, siehe Geltungsbeginn). -/
def anspruchErlischt (foerderJahr : Nat) (erfuellt : Option Datum) (stand : Datum) (schwerwiegendeBeanstandungen : Bool) :
    Option Wertung :=
  if Datum.lt ⟨foerderJahr, 12, 31⟩ geltungsbeginn then none else
  let ende : Datum := ⟨foerderJahr + 1, 12, 31⟩
  some (if schwerwiegendeBeanstandungen then .ja else
    match erfuellt with
    | some e => if Datum.le e ende then .nein else (rechtzeitigMitOderOhneVerschiebung ende e).nicht
    | none => if Datum.le stand ende then .nein else (rechtzeitigMitOderOhneVerschiebung ende stand).nicht)

/-! ## Sätze -/

/-- § 2 Abs 2: Wahl am 12. November 2023; die drei Monate enden am 12. Februar 2024. Ein Antrag noch 2023 zählt jedenfalls. -/
theorem ktnWahljahrAntrag_grenze :
    giltImWahljahr ⟨2023, 11, 12⟩ ⟨2023, 12, 31⟩ = .ja ∧ giltImWahljahr ⟨2023, 11, 12⟩ ⟨2024, 2, 12⟩ = .ja ∧
    giltImWahljahr ⟨2023, 11, 12⟩ ⟨2024, 2, 13⟩ = .nein := by
  decide +kernel

/-- § 2 Abs 4: für 2026 ist die Frist der 15. Juni 2027: am 15. Juni ruht nichts, am 16. Juni ruhen die Überweisungen, wenn die
Pflichten noch offen sind, und nach der Erfüllung nicht mehr. -/
theorem ktnRuhen_grenze :
    ueberweisungenRuhen 2026 ⟨2027, 6, 15⟩ none = some .nein ∧
    ueberweisungenRuhen 2026 ⟨2027, 6, 16⟩ none = some .ja ∧
    ueberweisungenRuhen 2026 ⟨2027, 7, 1⟩ (some ⟨2027, 6, 30⟩) = some .nein ∧
    ueberweisungenRuhen 2026 ⟨2027, 6, 29⟩ (some ⟨2027, 6, 30⟩) = some .ja := by
  decide +kernel

/-- § 2 Abs 4: wurde fristgerecht erfüllt, ruht an keinem Tag etwas. -/
theorem ktnRuhen_nie_bei_fristgerecht (j : Nat) (tag e frist : Datum) (hf : pflichtFrist j = some frist)
    (h : Datum.le e frist = true) : ueberweisungenRuhen j tag (some e) = some .nein := by
  simp [ueberweisungenRuhen, hf, h]

example : ueberweisungenRuhen 2026 ⟨2028, 1, 1⟩ (some ⟨2027, 6, 1⟩) = some .nein :=
  ktnRuhen_nie_bei_fristgerecht 2026 _ _ ⟨2027, 6, 15⟩ (by decide) (by decide +kernel)

/-- Übergang: für das Förderjahr 2012 ruht erst ab 1. Jänner 2014; davor ist nichts geregelt. -/
theorem ktnRuhen_uebergang2012 :
    ueberweisungenRuhen 2012 ⟨2013, 12, 31⟩ none = some .nein ∧ ueberweisungenRuhen 2011 ⟨2013, 1, 1⟩ none = none := by
  decide +kernel

private theorem summe_anteile (r s : Nat) (l : List Nat) :
    summe (l.map fun b => b * r / s) * s ≤ summe l * r := by
  induction l with
  | nil => simp [summe]
  | cons x xs ih =>
    simp only [List.map_cons, summe, Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self _ _) ih

/-- § 3 Abs 6a: nach der Kürzung überschreitet die Gesamtsumme den Höchstrahmenbetrag nie, gleich wie viele Parteien. -/
theorem ktnKuerzung_haelt_rahmen (r : Nat) (l : List Nat) : summe (kuerzeBetraege r l) ≤ r := by
  unfold kuerzeBetraege
  split
  · assumption
  · rename_i h
    have hs : 0 < summe l := by omega
    have hb : summe (l.map fun b => b * r / summe l) * summe l ≤ r * summe l := by
      rw [Nat.mul_comm r]
      exact summe_anteile r (summe l) l
    exact Nat.le_of_mul_le_mul_right hb hs

example : kuerzeBetraege 100 [100, 100, 100] = [33, 33, 33] ∧ summe (kuerzeBetraege 100 [100, 100, 100]) = 99 := by decide

/-- Vor dem 1. Juli 2013 antwortet `kuerze` nicht, am 1. Juli 2013 schon. -/
theorem ktnKuerzung_geltungsbeginn :
    kuerze ⟨2013, 6, 30⟩ 100 [200] = none ∧ kuerze ⟨2013, 7, 1⟩ 100 [200] = some [100] := by
  decide +kernel

/-- § 3 Abs 6a: ohne Überschreitung wird nicht gekürzt. -/
theorem ktnKuerzung_ohne_ueberschreitung (r : Nat) (l : List Nat) (h : summe l ≤ r) : kuerzeBetraege r l = l := by
  simp [kuerzeBetraege, h]

example : kuerzeBetraege 300 [100, 200] = [100, 200] := ktnKuerzung_ohne_ueberschreitung _ _ (by decide)

/-- § 3 Abs 6a: die Kürzung erhöht keine Förderungssumme. -/
theorem ktnKuerzung_je_partei_nie_hoeher (r : Nat) (l : List Nat) (x : Nat) (h : ¬ summe l ≤ r) :
    x * r / summe l ≤ x := by
  have hs : 0 < summe l := by omega
  have : x * r ≤ x * summe l := Nat.mul_le_mul_left _ (by omega)
  exact Nat.le_trans (Nat.div_le_div_right this) (Nat.le_of_eq (Nat.mul_div_cancel _ hs))

example : 100 * 100 / summe [100, 100, 100] ≤ 100 := ktnKuerzung_je_partei_nie_hoeher 100 _ _ (by decide)

/-- § 3 Abs 7: am Tag vor dem Wahltag gilt die bisherige Zahl, am Wahltag selbst die neue (5. März 2023 als Wahltag). -/
theorem ktnRate_am_wahltag :
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, true, true, 4, 6⟩ ⟨2023, 3, 4⟩ = some 4 ∧
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, true, true, 4, 6⟩ ⟨2023, 3, 5⟩ = some 6 := by
  decide +kernel

/-- § 3 Abs 8: wer ausscheidet, bekommt die vor der Wahl fällige Rate und danach keine; am Wahltag selbst ist es nicht geregelt.
Für eine neu einziehende Partei vor der Wahl ist es nicht geregelt. -/
theorem ktnRate_ausscheiden :
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, true, false, 2, 0⟩ ⟨2023, 1, 1⟩ = some 2 ∧
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, true, false, 2, 0⟩ ⟨2023, 4, 1⟩ = some 0 ∧
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, true, false, 2, 0⟩ ⟨2023, 3, 5⟩ = none ∧
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, false, true, 0, 3⟩ ⟨2023, 1, 1⟩ = none ∧
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, false, true, 0, 3⟩ ⟨2023, 4, 1⟩ = some 3 := by
  decide +kernel

/-- Vor dem Geltungsbeginn (1. Jänner 2019) antwortet das Modell nicht. -/
theorem ktnRate_vor_2019 : mitgliederFuerRate ⟨⟨2018, 3, 4⟩, true, true, 4, 6⟩ ⟨2018, 1, 1⟩ = none := by
  decide +kernel

/-- § 4 Abs 3: höchstens fünfmal hintereinander. -/
theorem ktnPruefer_grenze :
    prueferZulaessig ⟨2026, 1, 1⟩ .nein 4 = some .ja ∧ prueferZulaessig ⟨2026, 1, 1⟩ .nein 5 = some .nein ∧
    prueferZulaessig ⟨2026, 1, 1⟩ .ja 0 = some .nein ∧ prueferZulaessig ⟨2026, 1, 1⟩ .offen 4 = some .offen ∧
    prueferZulaessig ⟨2026, 1, 1⟩ .offen 5 = some .nein ∧ prueferZulaessig ⟨2013, 1, 1⟩ .nein 1 = none := by
  decide +kernel

/-- § 4 Abs 2 lit b Z 10: über 10 000 Euro gesondert, genau 10 000 Euro nicht. -/
theorem ktnSonstige_grenze :
    sonstigeGesondert ⟨2026, 1, 1⟩ 1000000 = some false ∧ sonstigeGesondert ⟨2026, 1, 1⟩ 1000001 = some true := by
  decide +kernel

/-- § 4 Abs 5: erfüllt am 31. Dezember des Folgejahres erhält den Anspruch, später nicht (ein Werktag danach kann noch offen
sein); schwerwiegende
Beanstandungen lassen ihn jedenfalls erlöschen. -/
theorem ktnErloeschen_grenze :
    anspruchErlischt 2026 (some ⟨2027, 12, 31⟩) ⟨2028, 3, 1⟩ false = some .nein ∧
    anspruchErlischt 2026 (some ⟨2028, 1, 4⟩) ⟨2028, 3, 1⟩ false = some .ja ∧
    anspruchErlischt 2026 none ⟨2027, 12, 31⟩ false = some .nein ∧
    anspruchErlischt 2026 none ⟨2028, 1, 4⟩ false = some .ja ∧
    anspruchErlischt 2022 (some ⟨2024, 1, 2⟩) ⟨2024, 3, 1⟩ false = some .offen ∧
    anspruchErlischt 2026 (some ⟨2027, 6, 1⟩) ⟨2027, 7, 1⟩ true = some .ja ∧
    anspruchErlischt 2012 none ⟨2015, 1, 1⟩ false = none := by
  decide +kernel

/-! Grenztage und Zweige. -/

example : prueferZulaessig ⟨2013, 9, 1⟩ .nein 0 = some .ja ∧ prueferZulaessig ⟨2013, 8, 31⟩ .nein 0 = none := by decide +kernel

end AustrianLawLean.KtnPFG.Raten
