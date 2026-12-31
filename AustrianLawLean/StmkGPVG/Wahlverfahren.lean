import AustrianLawLean.StmkGPVG.Wahl

/-!
# Steiermärkisches Gemeinde-Personalvertretungsgesetz 1994: Wählerlisten, Kundmachungen, Annahme und Anfechtung der Wahl

@nicht-modelliert p27/abs4/satz2-3: Entscheidungsfrist des Gerichts ohne Rechtsfolge; Fassungsvermerk
@nicht-modelliert p34/abs2/satz1: unverzügliche Verständigung
@nicht-modelliert p27/abs2: Auflage an mindestens sieben Arbeitstagen; nur die Zahl in `auflageLangGenug`, Ort und Verfassen nicht
@nicht-modelliert p32/abs2-4: Zuweisung der Mandate des Zentralausschusses (§§ 31 und 34 sinngemäß), Anfechtung
@nicht-modelliert p34/abs1: Zuweisung an die Bewerber in der Reihenfolge des Vorschlags
@nicht-modelliert p36/t1/satz2-3: Wiederholung nur, soweit für ungültig erklärt; Fassungsvermerk

Keine Rechtsauskunft. Siehe README.

Fassung: § 27 (`LST40020331`), § 28 (`LST40020332`), § 36 (`LST40020333`), jeweils seit 11. 8. 2016; § 29 (`LST40016679`, seit 3. 6. 2014);
§ 32 (`LST40007202`), § 34 (`LST40007204`), seit 18. 6. 1994; RIS, Gesetzesnummer `20000442`, abgefragt am 31. Dezember 2026. CC BY 4.0.

## Geltungsbeginn

* **§ 27 Abs 3 und 4, § 28 Abs 3, § 36** stehen in der Fassung seit 11. August 2016 (LGBl. Nr. 102/2016, § 54 Abs 4); für frühere Ereignisse
  antwortet das Modell `offen`. **§ 29** ebenso vor dem 3. Juni 2014 (§ 54 Abs 3). Sonst vor dem 1. Jänner 2000 (ab dann rechnet
  das Modul Kalendertage; das Gesetz steht seit 1994 im Index).
* **Frühjahr 2020:** Für die Beschwerde an das Landesverwaltungsgericht und die Wahlanfechtung (§ 36a: AVG) können Fristen zwischen dem
  22. März und dem 30. April 2020 gehemmt oder unterbrochen gewesen sein (COVID-19-VwBG, COVID-19-VfVG). Ein Fristlauf, der diese Zeit
  berührt, ergibt `offen`.

## Zitate

* **§ 27 Abs 1:** „spätestens sechs Wochen vor der Wahl zur Verfügung zu stellen.“
* **§ 27 Abs 3 und 4:** „über die der jeweilige Wahlausschuss binnen drei Arbeitstagen zu entscheiden hat.“
  „binnen zwei Arbeitstagen nach Zustellung der Entscheidung Beschwerde an das Landesverwaltungsgericht erheben“.
* **§ 28 Abs 3:** „spätestens am siebenten Arbeitstag vor dem Wahltag“.
* **§ 29:** „haben spätestens am siebenten Arbeitstag vor dem Wahltag Zeit und Ort der Wahl“.
* **§ 32 Abs 1:** „binnen zwei Wochen nach der Kundmachung des Wahlergebnisses schriftlich beim Zentralwahlausschuß eingebracht werden. Die Vorschläge dürfen nicht mehr Bewerber als die dreifache Anzahl der zu vergebenden Mandate enthalten“.
* **§ 34 Abs 2 und 3:** „Erklärt der Gewählte nicht binnen drei Arbeitstagen, daß er die Wahl ablehnt, so gilt sie als angenommen.“
  „so hat er über Aufforderung des Wahlausschusses binnen einer Woche zu erklären“.
* **§ 36:** „Die Gültigkeit der Wahl kann binnen zwei Wochen nach Kundmachung des Wahlergebnisses von jeder Wählergruppe, die sich an der Wahl beteiligt hat, sowie von jenen Bediensteten, die Wahlvorschläge eingebracht haben“.
  „wenn wesentliche Bestimmungen des Wahlverfahrens oder leitende Grundsätze des Wahlrechtes verletzt wurden und hierdurch das Wahlergebnis beeinflusst werden könnte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Arbeitstag:** Das Gesetz sagt nicht, ob der Samstag mitzählt. Jede Arbeitstagsfrist wird zweimal gerechnet: ohne Sonn- und Feiertage
  (Samstag zählt) und ohne Samstage, Sonntage, Feiertage, Karfreitag und 24. Dezember; dazwischen `offen`. Der Tag des Ereignisses zählt
  nicht mit.
* **Sieben und sechs Wochen vor der Wahl:** wie `Wahl.spaetestensVor`.
* **Tag der Anfechtung und der Beschwerde:** Der Tag, an dem das Schreiben übergeben wird; wird es mit der Post geschickt, der Tag der
  Aufgabe (§ 33 Abs 3 AVG).
* **Zustellung, Verständigung, Aufforderung:** Die Fristen der §§ 27 Abs 4 und 34 beginnen mit dem Zugang; sein Tag ist Eingabe.

## Rechtsprechung

Die Suche beim VwGH nach ‚GdPVG Stmk 1994‘ (31. Dezember 2026) ergab fünf Rechtssätze; keiner betrifft die §§ 27 bis 36.

## Nicht modelliert

* § 27 Abs 4 letzter Satz (Entscheidung des Gerichts binnen vier Tagen): Entscheidungsfrist des Gerichts ohne genannte Folge.
* § 28 Abs 2 (Prüfung innerhalb von drei Tagen) und Abs 4 (Mängel nach der Kundmachung berühren die Gültigkeit nicht).
* § 30 und § 31 Abs 3 und 4 (Wahlhandlung, Kommissionen, briefliche Stimmabgabe), § 33, § 35, § 36a, § 37.
-/

-- Modultabelle: §§ 27 bis 29, 32, 34, 36 Gemeinde-Personalvertretungsgesetz 1994, Steiermark (Wählerlisten, Kundmachung, Annahme, Anfechtung) | `stmkgpvg_arbeitstage_samstag`, `stmkgpvg_anfechtung_voraussetzungen`

namespace AustrianLawLean.StmkGPVG.Wahlverfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StmkGPVG.Wahl

/-- Ab diesem Tag rechnet das Modul Kalendertage (`Datum.toTag`; das Gesetz steht seit 1994 im Index). -/
def inkraft : Datum := ⟨2000, 1, 1⟩

/-- Fassung seit 11. August 2016. -/
def fassungSeit2016 : Datum := ⟨2016, 8, 11⟩

/-- Fassung des § 29 seit 3. Juni 2014. -/
def fassungSeit2014 : Datum := ⟨2014, 6, 3⟩

/-! ## Arbeitstage -/

/-- Ist der Tag kein Arbeitstag? `samstagFrei = false`: nur Sonn- und Feiertage; `true`: auch Samstag, Karfreitag und 24. Dezember. -/
def keinArbeitstag (samstagFrei : Bool) (t : AustrianLawLean.AVG.Fristen.Tag) : Bool :=
  if samstagFrei then Regel.avg33.frei argKalender true t else Regel.abgb903.frei argKalender false t

/-- Der `n`-te Arbeitstag nach dem Tag `t`. -/
def arbeitstagNach (samstagFrei : Bool) (t : AustrianLawLean.AVG.Fristen.Tag) : Nat → AustrianLawLean.AVG.Fristen.Tag
  | 0 => t
  | n + 1 => verschiebeP (keinArbeitstag samstagFrei) 30 (arbeitstagNach samstagFrei t n + 1)

/-- Der `n`-te Arbeitstag vor dem Tag `t`. -/
def arbeitstagVor (samstagFrei : Bool) (t : AustrianLawLean.AVG.Fristen.Tag) : Nat → AustrianLawLean.AVG.Fristen.Tag
  | 0 => t
  | n + 1 => rueckVerschiebeP (keinArbeitstag samstagFrei) 30 (arbeitstagVor samstagFrei t n - 1)

/-- ‚binnen `n` Arbeitstagen‘ nach `ereignis`: `ja` bis zum `n`-ten Arbeitstag mit Samstag, `nein` nach dem ohne Samstag, dazwischen
    `offen`. -/
def binnenArbeitstagen (ereignis handlung : Datum) (n : Nat) : Wertung :=
  if Datum.lt ereignis inkraft then .offen else
  (Ende.aus (arbeitstagNach false ereignis.toTag n) (arbeitstagNach true ereignis.toTag n)).rechtzeitig handlung.toTag

/-- ‚spätestens am `n`-ten Arbeitstag vor dem Wahltag‘: `ja` bis zum früheren der beiden Tage, `nein` nach dem späteren. -/
def spaetestensArbeitstagVor (wahltag handlung : Datum) (n : Nat) : Wertung :=
  if Datum.lt wahltag inkraft then .offen
  else if handlung.toTag ≤ min (arbeitstagVor true wahltag.toTag n) (arbeitstagVor false wahltag.toTag n) then .ja
  else if handlung.toTag ≤ max (arbeitstagVor true wahltag.toTag n) (arbeitstagVor false wahltag.toTag n) then .offen
  else .nein

/-! ## §§ 27 bis 29: vor der Wahl -/

/-- § 27 Abs 1: die Verzeichnisse spätestens sechs Wochen vor der Wahl. @key p27/abs1 -/
def verzeichnisseRechtzeitig (wahltag uebergabe : Datum) : Wertung :=
  if Datum.lt wahltag inkraft then .offen else spaetestensVor wahltag uebergabe 42

/-- § 27 Abs 2: Auflage „an mindestens sieben Arbeitstagen“; die Zahl der Arbeitstage ist Eingabe. @key p27/abs2 -/
def auflageLangGenug (arbeitstage : Nat) : Bool := decide (7 ≤ arbeitstage)

/-- § 27 Abs 3 Satz 2: Entscheidung des Wahlausschusses über Einwendungen binnen drei Arbeitstagen. `einwendung` ist der Tag der
    Einwendung (Lesart: Beginn der Frist). @key p27/abs3 -/
def entscheidungRechtzeitig (einwendung entscheidung : Datum) : Wertung :=
  if Datum.lt einwendung fassungSeit2016 then .offen else binnenArbeitstagen einwendung entscheidung 3

/-- Berührt ein Fristlauf von `von` bis `bis` die Zeit vom 22. März bis 30. April 2020? -/
def beruehrtFruehjahr2020 (von bis : Datum) : Bool :=
  Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ bis

/-- § 27 Abs 4: wer Beschwerde erheben darf und binnen zwei Arbeitstagen nach Zustellung. `beschwerdeberechtigt` fasst den Kreis des
    Satzes 1 zusammen (Wahlberechtigte und Wählergruppen, die Einwendungen erhoben haben, oder Betroffene). @key p27/abs4/satz1 -/
def beschwerdeRechtzeitig (zustellung beschwerde : Datum) (beschwerdeberechtigt : Wertung) : Wertung :=
  if Datum.lt zustellung fassungSeit2016 then .offen
  else if beruehrtFruehjahr2020 zustellung (zustellung.plusTage 6) then .offen
  else Wertung.und beschwerdeberechtigt (binnenArbeitstagen zustellung beschwerde 2)

/-- § 28 Abs 3: Kundmachung der gültigen Wahlvorschläge spätestens am siebenten Arbeitstag vor dem Wahltag. @key p28/abs3/satz1 -/
def vorschlaegeKundgemacht (wahltag kundmachung : Datum) : Wertung :=
  if Datum.lt wahltag fassungSeit2016 then .offen else spaetestensArbeitstagVor wahltag kundmachung 7

/-- § 29: Zeit und Ort der Wahl spätestens am siebenten Arbeitstag vor dem Wahltag bestimmen und kundmachen. @key p29 -/
def zeitUndOrtKundgemacht (wahltag kundmachung : Datum) : Wertung :=
  if Datum.lt wahltag fassungSeit2014 then .offen else spaetestensArbeitstagVor wahltag kundmachung 7

/-! ## §§ 32 und 34: nach der Wahl -/

/-- § 32 Abs 1: Vorschläge für den Zentralausschuss (Gemeinden bis 2 000 Bedienstete) binnen zwei Wochen nach der Kundmachung des
    Wahlergebnisses, nur von Wählergruppen mit mindestens einem Mandat in den Dienststellenausschüssen. Für Gemeinden mit mehr als
    2 000 Bediensteten gilt die Regel nicht (`offen`). @key p32/abs1/satz1 -/
def zentralvorschlagZulaessig (kundmachung einbringung : Datum) (mandate bedienstete : Nat) : Wertung :=
  if Datum.lt kundmachung inkraft ∨ 2000 < bedienstete then .offen
  else Wertung.und (Wertung.ofBool (decide (0 < mandate)))
    (rechtzeitigMitOderOhneVerschiebung (kundmachung.plusTage 14) einbringung)

/-- § 32 Abs 1 Satz 2: Von den Bewerbern eines Vorschlags zählen höchstens die ersten dreimal so vielen wie Mandate; die übrigen gelten
    als nicht angeführt. `mandate` ist hier die Zahl aller zu vergebenden Mandate, nicht die der Wählergruppe. @key p32/abs1/satz2 -/
def zaehlendeBewerber {α : Type} (bewerber : List α) (mandate : Nat) : List α := bewerber.take (3 * mandate)

/-- § 34 Abs 2: Die Wahl gilt als angenommen, wenn der Gewählte nicht binnen drei Arbeitstagen nach der Verständigung erklärt, sie
    abzulehnen. `ablehnung` ist der Tag der Ablehnung (`none`: keine); `heute` der Tag der Frage. @key p34/abs2/satz2 @key p34/abs2/satz3 -/
def wahlAngenommen (verstaendigung heute : Datum) (ablehnung : Option Datum) : Wertung :=
  if Datum.lt verstaendigung inkraft then .offen
  else match ablehnung with
    | some a => Wertung.nicht (binnenArbeitstagen verstaendigung a 3)
    | none => Wertung.nicht (binnenArbeitstagen verstaendigung heute 3)

/-- § 34 Abs 3: Wer in mehreren Vorschlägen zum selben Organ gewählt ist, erklärt binnen einer Woche nach Aufforderung, für welchen er sich
    entscheidet; sonst wird er auf allen gestrichen. `erklaerung = none`: keine Erklärung bis `heute`. @key p34/abs3 -/
def aufAllenGestrichen (aufforderung heute : Datum) (erklaerung : Option Datum) : Wertung :=
  if Datum.lt aufforderung inkraft then .offen
  else
    Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (aufforderung.plusTage 7) (erklaerung.getD heute))

/-! ## § 36: Anfechtung -/

/-- Die Voraussetzungen der Anfechtung. -/
structure Anfechtung where
  /-- Wählergruppe, die sich an der Wahl beteiligt hat, oder Bedienstete, die Wahlvorschläge eingebracht haben. -/
  berechtigt : Wertung
  /-- Wesentliche Bestimmungen des Wahlverfahrens oder leitende Grundsätze des Wahlrechtes verletzt. -/
  wesentlicheVerletzung : Wertung
  /-- Das Wahlergebnis könnte hierdurch beeinflusst werden. -/
  ergebnisBeeinflussbar : Wertung

/-- § 36: Ist die Anfechtung rechtzeitig und hat sie Aussicht? Zwei Wochen ab der Kundmachung; beide Sachvoraussetzungen zusammen.
    @key p36/t1/satz1 -/
def anfechtungBegruendet (kundmachung anfechtung : Datum) (a : Anfechtung) : Wertung :=
  if Datum.lt kundmachung fassungSeit2016 then .offen
  else if beruehrtFruehjahr2020 kundmachung (kundmachung.plusTage 16) then .offen
  else
    Wertung.und a.berechtigt (Wertung.und a.wesentlicheVerletzung (Wertung.und a.ergebnisBeeinflussbar
      (rechtzeitigMitOderOhneVerschiebung (kundmachung.plusTage 14) anfechtung)))

/-- **Eine Verletzung allein genügt nicht:** Kann das Ergebnis nicht beeinflusst sein, ist die Anfechtung nie begründet (ab der Fassung
    2016 und außerhalb des Frühjahrs 2020). -/
theorem stmkgpvg_anfechtung_ohne_einfluss (k t : Datum) (b v : Wertung)
    (h : Datum.lt k fassungSeit2016 = false) (hc : beruehrtFruehjahr2020 k (k.plusTage 16) = false) :
    anfechtungBegruendet k t ⟨b, v, .nein⟩ = .nein := by
  unfold anfechtungBegruendet
  simp only [h, hc, Bool.false_eq_true, ite_false]
  cases b <;> cases v <;> cases rechtzeitigMitOderOhneVerschiebung (k.plusTage 14) t <;> rfl

set_option maxRecDepth 100000 in
/-- Anfechtung nach Kundmachung am 7. Juni 2027: am 21. Juni rechtzeitig, am 22. nicht; vor 2016 und im Frühjahr 2020 `offen`. -/
theorem stmkgpvg_anfechtung_voraussetzungen :
    anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ ⟨.ja, .ja, .ja⟩ = .ja ∧
    anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ ⟨.ja, .ja, .ja⟩ = .nein ∧
    anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ ⟨.ja, .offen, .ja⟩ = .offen ∧
    anfechtungBegruendet ⟨2016, 8, 10⟩ ⟨2016, 8, 11⟩ ⟨.ja, .ja, .ja⟩ = .offen ∧
    anfechtungBegruendet ⟨2020, 3, 10⟩ ⟨2020, 6, 1⟩ ⟨.ja, .ja, .ja⟩ = .offen := by
  decide

set_option maxRecDepth 100000 in
/-- **Der Samstag entscheidet:** Verständigung am Donnerstag, 10. Juni 2027: die Ablehnung am Montag, 14. Juni, ist sicher rechtzeitig (mit
    Samstag der dritte Arbeitstag), am 15. `offen`, am 16. zu spät. -/
theorem stmkgpvg_arbeitstage_samstag :
    binnenArbeitstagen ⟨2027, 6, 10⟩ ⟨2027, 6, 14⟩ 3 = .ja ∧ binnenArbeitstagen ⟨2027, 6, 10⟩ ⟨2027, 6, 15⟩ 3 = .offen ∧
    binnenArbeitstagen ⟨2027, 6, 10⟩ ⟨2027, 6, 16⟩ 3 = .nein ∧
    wahlAngenommen ⟨2027, 6, 10⟩ ⟨2027, 6, 16⟩ none = .ja ∧ wahlAngenommen ⟨2027, 6, 10⟩ ⟨2027, 6, 14⟩ none = .nein ∧
    wahlAngenommen ⟨2027, 6, 10⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 6, 14⟩) = .nein := by
  decide

set_option maxRecDepth 100000 in
/-- Sieben Arbeitstage vor Sonntag, 6. Juni 2027: bis 26. Mai sicher rechtzeitig, am 28. und 29. `offen`, am 30. zu spät. (27. Mai ist Fronleichnam.) -/
theorem stmkgpvg_siebter_arbeitstag :
    vorschlaegeKundgemacht ⟨2027, 6, 6⟩ ⟨2027, 5, 26⟩ = .ja ∧ vorschlaegeKundgemacht ⟨2027, 6, 6⟩ ⟨2027, 5, 28⟩ = .offen ∧
    vorschlaegeKundgemacht ⟨2027, 6, 6⟩ ⟨2027, 5, 29⟩ = .offen ∧ vorschlaegeKundgemacht ⟨2027, 6, 6⟩ ⟨2027, 5, 30⟩ = .nein ∧
    zeitUndOrtKundgemacht ⟨2027, 6, 6⟩ ⟨2027, 5, 26⟩ = .ja ∧
    verzeichnisseRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 4, 23⟩ = .ja ∧ verzeichnisseRechtzeitig ⟨2027, 6, 6⟩ ⟨2027, 4, 26⟩ = .nein ∧
    auflageLangGenug 7 = true ∧ auflageLangGenug 6 = false := by
  decide

set_option maxRecDepth 100000 in
/-- Zentralausschuss und Doppelwahl: Vorschlag nach Kundmachung am 7. Juni 2027 bis 21. Juni, nur mit Mandat; bei zwei Mandaten zählen
    sechs Bewerber; wer in einer Woche nicht wählt, wird gestrichen. Beschwerde zwei Arbeitstage nach Zustellung am 10. Juni 2027. -/
theorem stmkgpvg_nach_der_wahl :
    zentralvorschlagZulaessig ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ 1 500 = .ja ∧ zentralvorschlagZulaessig ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ 0 500 = .nein ∧
    zaehlendeBewerber [1, 2, 3, 4, 5, 6, 7] 2 = [1, 2, 3, 4, 5, 6] ∧
    aufAllenGestrichen ⟨2027, 6, 7⟩ ⟨2027, 6, 30⟩ none = .ja ∧ aufAllenGestrichen ⟨2027, 6, 7⟩ ⟨2027, 6, 30⟩ (some ⟨2027, 6, 14⟩) = .nein ∧
    beschwerdeRechtzeitig ⟨2027, 6, 10⟩ ⟨2027, 6, 12⟩ .ja = .ja ∧ beschwerdeRechtzeitig ⟨2027, 6, 10⟩ ⟨2027, 6, 14⟩ .ja = .offen ∧
    beschwerdeRechtzeitig ⟨2027, 6, 10⟩ ⟨2027, 6, 15⟩ .ja = .nein ∧ beschwerdeRechtzeitig ⟨2027, 6, 10⟩ ⟨2027, 6, 11⟩ .nein = .nein ∧
    entscheidungRechtzeitig ⟨2027, 6, 10⟩ ⟨2027, 6, 14⟩ = .ja := by
  decide

end AustrianLawLean.StmkGPVG.Wahlverfahren
