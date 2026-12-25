import AustrianLawLean.BBG.Beirat

/-!
# Monitoringausschuss: Zusammensetzung, Funktionsperiode, Sitzungen, Vergütung, Mittel (§§ 13g bis 13l BBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Bundesbehindertengesetz (BBG), Gesetzesnummer `10008713`:
§ 13g (`NOR40271111`), § 13j (`NOR40263941`), § 13k (`NOR40198318`), § 13l (`NOR40263942`). Zum Vergleich gelesen: die Fassung am
18. Juli 2024 (§ 13j `NOR40198317`, seit 1. 1. 2018; § 13k unverändert).

Zitate:
* **§ 13g Abs 1 BBG:** „Dem Ausschuss gehören an: […] vier Vertreter der organisierten Menschen mit Behinderung, […] als
  stimmberechtigte Mitglieder, darüber hinaus je ein Vertreter des Bundesministeriums für Arbeit, Soziales und Konsumentenschutz
  sowie themenbezogen des jeweils betroffenen Ressorts oder obersten Organs der Vollziehung mit beratender Stimme.“
* **§ 13j Abs 4 BBG:** „Die stimmberechtigten Mitglieder wählen für die Dauer der Funktionsperiode mit einfacher Mehrheit aus
  ihrer Mitte einen Vorsitzenden und mindestens einen Stellvertreter. Der Vorsitzende und dessen Stellvertreter können jeweils
  mit Zweidrittelmehrheit abgewählt werden.“
* **§ 13j Abs 5 BBG:** „Als Vergütung gebührt für jede, wenn auch nur begonnene Stunde, ein Zehntel der Entschädigung eines
  Ersatzmitgliedes des Verfassungsgerichtshofes für einen Sitzungstag (§ 4 Abs. 3 des Verfassungsgerichtshofgesetzes, BGBl.
  Nr. 85/1953). Die monatliche Gesamtvergütung darf 70% des Ausgangsbetrags gemäß § 2 des Bundesgesetzes über die Bezüge der
  obersten Organe des Bundes, der Mitglieder des Nationalrates und des Bundesrates und die von Österreich entsandten Mitglieder
  des Europäischen Parlaments (Bundesbezügegesetz – BbezG), BGBl. I Nr. 64/1997, nicht übersteigen.“
* **§ 13j Abs 7 BBG:** „Die Funktionsperiode des Ausschusses beträgt vier Jahre. Nach Ablauf der Funktionsperiode hat der alte
  Ausschuss die Geschäfte so lange weiterzuführen, bis der neue Ausschuss zusammentritt. Die Zeit der Weiterführung der
  Geschäfte durch den alten Ausschuss zählt auf die vierjährige Funktionsperiode des neuen Ausschusses.“
* **§ 13k Abs 1 BBG:** „Die Sitzungen des Ausschusses werden vom Vorsitzenden nach Bedarf einberufen, mindestens aber achtmal
  im Jahr. Der Ausschuss ist auch dann einzuberufen, wenn mindestens ein Drittel seiner Mitglieder dies unter schriftlicher
  Bekanntgabe des Verhandlungsgegenstandes beantragt.“
* **§ 13l Abs 1 BBG:** „Das Bundesministerium für Arbeit, Soziales und Konsumentenschutz stellt diesem Rechtsträger
  insbesondere für dem Ausschuss zuzurechnende Gehalts- und Bürokosten jährlich einen Betrag von 520 000 Euro zur Verfügung.
  Dieser Betrag ist ausgehend vom Basisjahr 2024 jährlich gemäß § 108f des Bundesgesetzes vom 9. September 1955 über die
  Allgemeine Sozialversicherung (Allgemeines Sozialversicherungsgesetz – ASVG), BGBl. Nr. 189/1955, in der jeweils geltenden
  Fassung festgesetzten Anpassungsfaktor zu vervielfachen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur` für §§ 13g, 13j, 13k und 13l (Justiz und Vwgh), je 0 Treffer. Gesucht nur in den
Rechtssätzen.

## Befunde

* **Eine späte Neubestellung verschiebt das Ende der neuen Periode nicht (`neue_periode_ab_altem_ende`):** Die Zeit der
  Weiterführung zählt auf die vier Jahre.
* **Die Vergütung des Vorsitzes hängt an der Rundung je Tätigkeit oder auf die Monatssumme (`rundung_je_taetigkeit`);** das
  Gesetz sagt nur „für jede, wenn auch nur begonnene Stunde“. Der Deckel liegt bei 70 vH des Ausgangsbetrages (`verguetung_gedeckelt`).
* **Ob die Abwahl zwei Drittel der abgegebenen Stimmen oder der Mitglieder braucht, sagt § 13j Abs 4 nicht
  (`abwahl_offen_band`).**

## Geltungsbeginn

§ 13j seit 19. Juli 2024 in dieser Fassung (frühere Fassung seit 1. 1. 2018, vier Jahre ebenso); § 13l seit 1. Jänner 2024
rückwirkend (§ 54 Abs 26 BBG). § 13g in dieser Fassung seit 1. 9. 2025 (Geheimhaltung in Abs 5); Zahlen und Besetzung wie vorher.
Für Perioden vor dem 1. 1. 2018 und Beträge vor 2024 antwortet das Modell `none`.

## Nicht modelliert

* @nicht-modelliert p13g/abs2: Aufgaben des Ausschusses (Stellungnahmen, Empfehlungen, Dialog, Bericht).
* @nicht-modelliert p13g/abs3: Weisungsfreiheit.
* @nicht-modelliert p13g/abs4: Unterstützung durch die Organe und Einbeziehung in Begutachtungen.
* @nicht-modelliert p13g/abs5: Geheimhaltungspflicht im Ausmaß des Organs (Verweis ohne eigene Regel).
* @nicht-modelliert p13j/abs1: Bestellung und Vorschlagsrecht des Behindertenrats.
* @nicht-modelliert p13j/abs2: Konsultationen und pluralistische Auswahl.
* @nicht-modelliert p13j/abs6: Reisekosten und freie Zeit im Bundesdienst.
* @nicht-modelliert p13j/abs5/satz1: Anspruch des Vorsitzes auf Vergütung neben dem Reisekostenersatz (die Höhe steht in Satz 2 und 3).
* @nicht-modelliert p13j/abs5/satz4: freie Zeit im aktiven Bundesdienst.
* @nicht-modelliert p13j/abs5/satz5: Ersatz der Reisegebühren.
* @nicht-modelliert p13k/abs4: Schriftführung und Protokoll.
* @nicht-modelliert p13k/abs5: Geschäftsordnung.
* @nicht-modelliert p13k/abs6: Beiziehung von Fachleuten.
* @nicht-modelliert p13l/abs1/satz1: Einrichtung eines gemeinnützigen Rechtsträgers.
* @nicht-modelliert p13l/abs1/satz4: Die Vergütungen und Reisegebühren sind im Betrag enthalten (keine eigene Rechnung).
* @nicht-modelliert p13l/abs2: Unterstützung durch das Bundesamt.
* § 13f (Anlaufstelle), §§ 13h und 13i (Grundsatzbestimmung für die Länder).

## Annahmen

Die Tage sind gültige Kalendertage; eine Sitzung dauert Minuten, je begonnene Stunde wird aufgerundet. Der Anpassungsfaktor nach
§ 108f ASVG ist eine Eingabe je Jahr in Tausendsteln (1046 für 1,046); Rundung des Betrages sagt das Gesetz nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13g bis 13l BBG: Monitoringausschuss | `neue_periode_ab_altem_ende`, `rundung_je_taetigkeit`

namespace AustrianLawLean.BBG.Monitoring

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- § 13g Abs 1 Z 1 bis 4: stimmberechtigte Mitglieder (4 + 1 + 1 + 1). @key p13g/abs1 -/
def stimmberechtigt : Nat := 4 + 1 + 1 + 1

/-- § 13g Abs 1: Vertreter mit beratender Stimme: das Ministerium und je betroffenes Ressort oder Organ. @key p13g/abs1 -/
def beratend (betroffeneRessorts : Nat) : Nat := 1 + betroffeneRessorts

example : stimmberechtigt = 7 ∧ beratend 0 = 1 ∧ beratend 2 = 3 := by decide

/-- § 13j Abs 3: Mitglied kann nur sein, wer die Voraussetzungen des § 11 erfüllt. @key p13j/abs3 -/
def mitgliedsfaehig (s : Beirat.Staatsangehoerigkeit) (sonstWaehlbar : Wertung) : Wertung := Beirat.beiratsfaehig s sonstWaehlbar

theorem mitgliedsfaehig_wie_beirat (s : Beirat.Staatsangehoerigkeit) (w : Wertung) :
    mitgliedsfaehig s w = Beirat.beiratsfaehig s w := rfl

/-- § 13j Abs 4 Satz 1: Wahl mit einfacher Mehrheit; „einfache Mehrheit“ hier mehr Stimmen als Gegenstimmen (*Lesart*).
    @key p13j/abs4/satz1 -/
def gewaehlt (dafuer dagegen : Nat) : Bool := decide (dagegen < dafuer)

/-- § 13j Abs 4 Satz 1: mindestens ein Stellvertreter. @key p13j/abs4/satz1 -/
def stellvertreterGenug (n : Nat) : Bool := decide (1 ≤ n)

example : gewaehlt 4 3 = true ∧ gewaehlt 3 3 = false ∧ stellvertreterGenug 0 = false ∧ stellvertreterGenug 1 = true := by decide

/-- § 13j Abs 4 Satz 2: Abwahl mit Zweidrittelmehrheit. Ob der Anteil von den abgegebenen Stimmen oder allen stimmberechtigten
    Mitgliedern zählt, sagt der Text nicht: `ja`, wenn beide Zählweisen erreicht sind, `nein`, wenn keine oder gar keine Stimme dafür
    ist, sonst `offen`. `none` bei unmöglichen Zahlen. @key p13j/abs4/satz2 -/
def abgewaehlt (dafuer abgegeben mitglieder : Nat) : Option Wertung :=
  if abgegeben < dafuer ∨ mitglieder < abgegeben then none
  else some (if dafuer = 0 then .nein
    else if 2 * mitglieder ≤ 3 * dafuer then .ja else if 2 * abgegeben ≤ 3 * dafuer then .offen else .nein)

theorem abwahl_offen_band : abgewaehlt 4 6 7 = some .offen ∧ abgewaehlt 5 6 7 = some .ja ∧ abgewaehlt 3 6 7 = some .nein ∧
    abgewaehlt 0 0 7 = some .nein ∧ abgewaehlt 5 4 7 = none := by decide

/-- Wer zwei Drittel aller Mitglieder hat, hat auch zwei Drittel der abgegebenen. -/
theorem abwahl_ja_auch_abgegeben (d a m : Nat) (h : 2 * m ≤ 3 * d) (h0 : 0 < d) (hd : d ≤ a) (ha : a ≤ m) :
    abgewaehlt d a m = some .ja ∧ 2 * a ≤ 3 * d := by
  have h1 : ¬ (a < d ∨ m < a) := by omega
  have h2 : d ≠ 0 := by omega
  refine ⟨by simp [abgewaehlt, h1, h2, h], by omega⟩

example : abgewaehlt 5 7 7 = some .ja := (abwahl_ja_auch_abgegeben 5 7 7 (by omega) (by omega) (by omega) (by omega)).1

/-- § 13j Abs 7 Satz 1 und 3: Ende der neuen Periode: vier Jahre ab dem Ende der alten, wann immer der neue Ausschuss zusammentritt;
    `none` für Perioden vor dem 1. 1. 2018. @key p13j/abs7/satz1 p13j/abs7/satz3 -/
def neuePeriodeEnde (alteEnde : Datum) : Option Datum :=
  if Datum.lt alteEnde ⟨2018, 1, 1⟩ then none else some (Datum.plusJahre alteEnde 4)

theorem neue_periode_ab_altem_ende :
    neuePeriodeEnde ⟨2026, 3, 1⟩ = some ⟨2030, 3, 1⟩ ∧ neuePeriodeEnde ⟨2017, 3, 1⟩ = none := by decide +kernel

/-- § 13j Abs 7 Satz 2: Der alte Ausschuss führt die Geschäfte bis zum Zusammentritt des neuen. @key p13j/abs7/satz2 -/
def geschaeftsfuehrung (abgelaufen neuerZusammengetreten : Bool) : Bool := !abgelaufen || !neuerZusammengetreten

example : geschaeftsfuehrung true false = true ∧ geschaeftsfuehrung true true = false ∧ geschaeftsfuehrung false true = true := by
  decide

/-- § 13j Abs 8 lit a bis c: Enthebung bei Antrag, längerer Verhinderung oder Vernachlässigung der Pflichten; der Ausschuss ist
    vorher anzuhören. @key p13j/abs8 -/
def mussEnthoben (antrag : Bool) (laengerVerhindert vernachlaessigt : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool antrag) (Wertung.oder laengerVerhindert vernachlaessigt)

/-- § 13j Abs 8 Schlussteil: Vor der Enthebung ist der Ausschuss anzuhören. Die Folge eines Verstoßes nennt der Text nicht: ohne
    Anhörung höchstens `offen`. @key p13j/abs8/s1 -/
def enthebungZulaessig (grund : Wertung) (angehoert : Bool) : Wertung :=
  Wertung.und grund (if angehoert then .ja else .offen)

theorem ohne_anhoerung_nicht_gesichert (g : Wertung) : enthebungZulaessig g false ≠ .ja := by cases g <;> decide

example : enthebungZulaessig (mussEnthoben true .nein .nein) true = .ja ∧ mussEnthoben false .nein .offen = .offen ∧
    mussEnthoben false .ja .nein = .ja ∧ mussEnthoben false .nein .nein = .nein := by decide

/-- Begonnene Stunden einer Tätigkeit von `min` Minuten. -/
def begonneneStunden (min : Nat) : Nat := (min + 59) / 60

/-- § 13j Abs 5 Satz 2 und 3: Vergütung des Vorsitzes in Cent je Monat bei `stunden` begonnenen Stunden, `sitzungstag` die Entschädigung eines
    Ersatzmitgliedes des VfGH je Sitzungstag, `ausgang` der Ausgangsbetrag nach § 2 BBezG. Ein Zehntel und der Deckel werden
    abgerundet (*Lesart*). @key p13j/abs5/satz2-3 -/
def verguetung (stunden sitzungstag ausgang : Nat) : Nat := min (stunden * sitzungstag / 10) (ausgang * 70 / 100)

theorem verguetung_gedeckelt (h s a : Nat) : verguetung h s a ≤ a * 70 / 100 := Nat.min_le_right _ _

theorem bbg_verguetung_monoton (h h' s a : Nat) (hh : h ≤ h') : verguetung h s a ≤ verguetung h' s a := by
  unfold verguetung
  have : h * s / 10 ≤ h' * s / 10 := Nat.div_le_div_right (Nat.mul_le_mul_right s hh)
  omega

/-- Zählweise je Tätigkeit: jede begonnene Stunde jeder Tätigkeit. -/
def stundenJeTaetigkeit (minuten : List Nat) : Nat := (minuten.map begonneneStunden).sum

/-- Zählweise auf die Summe. -/
def stundenGesamt (minuten : List Nat) : Nat := begonneneStunden minuten.sum

/-- Die Rundung je Tätigkeit ergibt nie weniger als die auf die Summe; im Beispiel mehr. -/
theorem rundung_je_taetigkeit : stundenJeTaetigkeit [20, 20, 20] = 3 ∧ stundenGesamt [20, 20, 20] = 1 ∧
    ∀ l : List Nat, stundenGesamt l ≤ stundenJeTaetigkeit l := by
  refine ⟨by decide, by decide, fun l => ?_⟩
  induction l with
  | nil => decide
  | cons a l ih =>
    simp only [stundenGesamt, stundenJeTaetigkeit, List.sum_cons, List.map_cons] at ih ⊢
    unfold begonneneStunden at ih ⊢
    omega

example : begonneneStunden 0 = 0 ∧ begonneneStunden 1 = 1 ∧ begonneneStunden 60 = 1 ∧ begonneneStunden 61 = 2 := by decide
example : verguetung 10 36000 1000000 = 36000 ∧ verguetung 1000 36000 1000000 = 700000 := by decide

/-- § 13k Abs 1 Satz 1: mindestens acht Sitzungen im Jahr. @key p13k/abs1/satz1 -/
def genugSitzungen (n : Nat) : Bool := decide (8 ≤ n)

/-- § 13k Abs 1 Satz 2: Einberufung auf Antrag eines Drittels. @key p13k/abs1/satz2 -/
def einzuberufen (mitglieder antragsteller : Nat) (schriftlichMitGegenstand : Bool) : Bool :=
  Beirat.einzuberufen mitglieder antragsteller schriftlichMitGegenstand

/-- § 13k Abs 2: Einladung „nach Möglichkeit“ eine Woche vorher (Sollvorschrift ohne Rechtsfolge). @key p13k/abs2 -/
def einladungEineWocheVorher (tage : Nat) : Bool := decide (7 ≤ tage)

/-- § 13k Abs 3 Satz 1 bis 4: Beschlussfähigkeit und Mehrheit wie beim Beirat (gleicher Wortlaut). @key p13k/abs3 -/
def beschlussfaehig (ordnungsgemaessGeladen : Bool) (mitglieder anwesend minuten : Nat) : Wertung :=
  Beirat.beschlussfaehig ordnungsgemaessGeladen mitglieder anwesend minuten

/-- § 13k Abs 3 Satz 3 und 4. @key p13k/abs3/satz3-4 -/
def angenommen (dafuer dagegen : Nat) (vorsitzDafuer : Bool) : Bool := Beirat.angenommen dafuer dagegen vorsitzDafuer

example : genugSitzungen 7 = false ∧ genugSitzungen 8 = true ∧ einladungEineWocheVorher 6 = false ∧
    einladungEineWocheVorher 7 = true := by decide
example : beschlussfaehig true 7 4 0 = .ja ∧ beschlussfaehig true 7 3 0 = .nein ∧ beschlussfaehig true 7 3 30 = .ja := by decide
example : einzuberufen 7 3 true = true ∧ einzuberufen 7 2 true = false := by decide
example : angenommen 3 3 true = true ∧ angenommen 3 3 false = false := by decide

/-- Ein Betrag des Basisjahres 2024 in Cent, mit den Anpassungsfaktoren der Jahre danach (in Tausendsteln, je Jahr ein Eintrag) als
    Bruch (Zähler, Nenner); `none` vor 2024 oder bei falscher Zahl von Faktoren. -/
def valorisiert (basis jahr : Nat) (faktoren : List Nat) : Option (Nat × Nat) :=
  if jahr < 2024 ∨ faktoren.length ≠ jahr - 2024 then none
  else some (basis * faktoren.prod, 1000 ^ faktoren.length)

theorem valorisiert_basisjahr (b : Nat) : valorisiert b 2024 [] = some (b, 1) := by simp [valorisiert]

example : valorisiert 87000000 2024 [] = some (87000000, 1) := valorisiert_basisjahr _

/-- § 13l Abs 1 Satz 2 und 3: Betrag in Cent im Jahr als Bruch (Zähler, Nenner): 520 000 Euro mal dem Produkt der Faktoren der
    Jahre nach 2024 (in Tausendsteln, je Jahr ein Eintrag); `none` vor 2024. @key p13l/abs1/satz2-3 -/
def mittelBruch (jahr : Nat) (faktoren : List Nat) : Option (Nat × Nat) := valorisiert 52000000 jahr faktoren

theorem mittel_2024 : mittelBruch 2024 [] = some (52000000, 1) := by decide
example : mittelBruch 2025 [1046] = some (54392000000, 1000) := by decide
example : mittelBruch 2025 [] = none ∧ mittelBruch 2023 [] = none := by decide

end AustrianLawLean.BBG.Monitoring
