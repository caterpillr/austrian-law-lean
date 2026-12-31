import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZDG.Verlaengerung

/-!
# Freiwilligenorganisationen, Freiwilligenpass, Berichte und Förderbeträge (§§ 2 bis 4b, 21, 27a FreiwG)

Freiwilligengesetz (FreiwG), BGBl. I Nr. 17/2012, Gesetzesnummer 20007753. Fassung: RIS, geltende Fassung am
25. Dezember 2026 (§§ 21 und 27a zusätzlich die Fassung ab 1. Jänner 2027, BGBl. I Nr. 126/2026: § 21 `NOR40282478`, § 27a
`NOR40282480`, gelesen am 30. Dezember 2026), CC BY 4.0. § 2 (`NOR40254758`), § 3 (`NOR40254759`), § 4 (`NOR40280199`, ab 1. 10. 2026),
§ 4a (`NOR40254796`), § 4b (`NOR40254797`), § 21 (`NOR40254775`), § 27a (`NOR40254800`). Frühere Fassungen,
ebenfalls im RIS gelesen: § 3 (`NOR40137434`, bis 31. 8. 2023), § 4 (`NOR40137435`, bis 31. 8. 2023; `NOR40254760`, 1. 9. 2023 bis
30. 9. 2026), § 21 (`NOR40137452`), § 27a (`NOR40176582`, 2016 und 2017; `NOR40198301`, ab 2018;
`NOR40254780`).

Zitate:
* **§ 2 Abs 3 FreiwG:** „Förderungen können auf Antrag in Form von Zuschüssen gewährt werden. Ein Anspruch auf
  Förderung besteht nicht.“
* **§ 3 Abs 1 FreiwG:** „Freiwilligenorganisationen im Sinne dieses Abschnittes sind gemeinnützige juristische
  Personen öffentlichen oder privaten Rechts, deren Tätigkeit in hohem Ausmaß von Personen im Rahmen des
  freiwilligen Engagements gemäß § 2 Abs. 2 erfolgt, die nicht auf Gewinn ausgerichtet sind und deren Sitz sich im
  Inland befindet.“
* **§ 3 Abs 3 Z 2 FreiwG:** „wenn sie den Freiwilligen zur Nutzbarmachung der durch das freiwillige Engagement
  erworbenen Kompetenzen und Qualifikationen auf deren Verlangen binnen sechs Monaten nach Beendigung ihrer
  Tätigkeit den Österreichischen Freiwilligenpass ausstellen.“
* **§ 4a Abs 2 FreiwG:** „stellt der Bund jährliche Zuwendungen in der Höhe von 300.000 € zur Verfügung.“
* **§ 4b Abs 2 FreiwG:** „Zur Projektförderung stellt der Bund jährliche Zuwendungen in der Höhe von einer Million
  Euro zur Verfügung.“
* **§ 21 Satz 2 FreiwG:** „Der Bund stellt zur Unterstützung in der Durchführung, insbesondere bei der Leistung des
  Taschengeldes gemäß § 8 Abs. 4 Z 6, jährliche Zuwendungen in der Höhe von 4.500.000 € zur Verfügung.“
* **§ 21 Satz 2 FreiwG ab 1. Jänner 2027:** „jährliche Zuwendungen in der Höhe von 4.500.000 € bis einschließlich 2028 sowie ab Inkrafttreten
  der Verlängerung des Zivildienstes aufgrund § 1 Abs. 5 ZDG jährliche Zuwendungen in der Höhe von 6.750.000 € zur Verfügung.“
* **§ 27a Abs 1 FreiwG ab 1. Jänner 2027:** „stellt der Bund für die Jahre 2027 und 2028 Zuwendungen in der Höhe von jeweils 3.450.000 € zur
  Verfügung. Für das Jahr 2029 und die darauffolgenden Jahre stellt der Bund jährliche Zuwendungen in der Höhe von 3.900.000 € zur Verfügung.“
* **§ 27a Abs 2 FreiwG:** „kann jährlich zusätzlich Mittel in der Höhe von maximal 100.000 € an anerkannte Träger
  für Aufwendungen für Informationsarbeit und für Bewusstseins- und Aufklärungsarbeit zur Aufarbeitung der
  Verbrechen des Nationalsozialismus gewähren.“

## Geltungsbeginn

Das Gesetz gilt seit 1. 6. 2012 (§ 46 Abs 1); §§ 2 bis 4b, 21 und 27a in der geltenden Fassung seit 1. 9. 2023
(§ 46 Abs 16), § 4 Abs 4 ohne „jährlich“ seit 1. 10. 2026 (Abs 18). Frühere Tage: eigene alte Fassung, wo gelesen
(`foerderbedingungenAm`, `zuwendungCent`), sonst `none` (`passErfuellt`, `berichtRechtzeitig`).

## Lesarten

* **Beide Ziffern des § 3 Abs 3 (seit 1. 9. 2023):** Die alte Fassung sagte zweimal „nur dann“ (Abs 3 und 4, beide
  notwendig); die geltende zählt „1. wenn …, 2. wenn …“ auf, ohne „und“ oder „nur“. Das Modell verlangt weiterhin
  beide, gestützt auf die Materialien (ErläutRV 2085 BlgNR XXVII. GP, zu Z 11): Der Text werde ‚legistisch
  umformuliert, um klarzustellen, dass der bestehende österreichische Freiwilligenpass der Tätigkeitsnachweis über
  Dauer und Art der Tätigkeit ist‘. Die Regierungsvorlage (Z 11) fasste die alten Abs 3 und 4 in Abs 3 mit zwei
  Ziffern zusammen; eine Änderung der Voraussetzungen nennen die Erläuterungen nicht. Materialien sind ein
  Auslegungsbehelf, keine Rechtsprechung.
* **Sechs Monate für den Freiwilligenpass:** Das Modell bezieht „binnen sechs Monaten nach Beendigung ihrer
  Tätigkeit“ auf das Ausstellen (**Lesart**; möglich wäre auch, dass nur das Verlangen in die sechs Monate fallen
  muss). Beide Lesarten sind sich einig, wenn rechtzeitig oder nie ausgestellt wird; eine verspätete Ausstellung
  nach rechtzeitigem Verlangen und ein Verlangen nach Ablauf sind `offen`. Das Fristende rechnet nach der Regel des
  Zivilrechts in `Grundlagen.Fristende` (Art 5 EuFrÜb; ob eine Förderbedingung so zu rechnen ist, ist **Analogie**).
* **Jahresbericht nach § 4a Abs 3:** „spätestens bis Ende September“ ist der 30. September; fällt er auf einen
  freien Tag, verschiebt die Regel des Zivilrechts das Ende (**Analogie**, wie oben).
* **Beträge:** `zuwendungCent` nennt den im Text festgelegten Jahresbetrag der am Tag geltenden Fassung. `none`
  heißt: Diese Fassung nennt keinen jährlichen Betrag (oder es gab die Bestimmung nicht); die einmalige Zuwendung
  von 600 000 Euro an den Fonds nach § 41 Z 3 alt (`NOR40222976`) ist kein Jahresbetrag und nicht geführt. Ob der Betrag in einem Jahr mit
  Wechsel der Fassung anteilig zu rechnen ist, sagt der Text nicht.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FreiwG §3"`, `"FreiwG §27a"` bei Justiz, VwGH und BVwG (je 0 Treffer); siehe auch die
Abfragen in `FreiwG/Dienste.lean`. Keine Rechtsprechung gefunden.

## Befunde

* **Ab 2029 ohne Verlängerung des Zivildienstes nennt § 21 keinen Betrag (`sozialjahr_betraege`).** Die 4,5 Millionen Euro stehen nur „bis
  einschließlich 2028“, die 6,75 Millionen erst „ab Inkrafttreten der Verlängerung“; dazwischen schweigt der Text.
* **Staatspreis ohne „jährlich“ (`staatspreis_nicht_mehr_jaehrlich`).** Bis 30. 9. 2026 ordnete § 4 Abs 4 eine
  jährliche Verleihung an; die Fassung ab 1. 10. 2026 nennt keinen Abstand.
* **Auslandsdienste: 720 000, 1 200 000, 3 000 000 Euro (`auslandsdienst_betraege`).** 2016 und 2017 ging der
  Betrag an einen Förderverein, seit 2018 an die Träger selbst.

## Nicht modelliert

* Wie Förderungen vergeben werden, die Aufgaben der Freiwilligenzentren (§ 4b Abs 1), die Onlineplattform (§ 4a
  Abs 1), Freiwilligenweb und Inhalt des Freiwilligenpasses (§ 4 Abs 2, 3), die Berichterstattung der Träger (§ 27a
  Abs 3) und die Mitteilungen der Vertretungsbehörden (§ 27a Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 4b, 21, 27a FreiwG | `fassungen_einig`, `auslandsdienst_betraege`, `sozialjahr_betraege`, `pass_ende_am_nationalfeiertag`

namespace AustrianLawLean.FreiwG.Organisation

open Grundlagen Grundlagen.Wertung Grundlagen.Fristende

/-! ## Freiwilligenorganisation und Förderbedingungen (§ 3) -/

/-- Was § 3 Abs 1 und 2 von einer Freiwilligenorganisation verlangt. -/
structure Organisation where
  /-- Juristische Person öffentlichen oder privaten Rechts (Tatsache). -/
  juristischePerson : Bool
  /-- Gemeinnützig (Wertung). -/
  gemeinnuetzig : Wertung
  /-- Tätigkeit erfolgt in hohem Ausmaß durch freiwilliges Engagement (Wertung). -/
  engagementInHohemAusmass : Wertung
  /-- Auf Gewinn ausgerichtet (Tatsache). -/
  gewinnorientiert : Bool
  /-- Sitz im Inland. -/
  sitzImInland : Bool
  /-- Politische Partei im Sinne des Parteiengesetzes (§ 3 Abs 2). -/
  politischePartei : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2: Ist die Organisation eine Freiwilligenorganisation? Feststehende Tatsachen gehen den Wertungen
    vor. -/
def Organisation.istFreiwilligenorganisation (o : Organisation) : Wertung :=
  if !o.juristischePerson || o.gewinnorientiert || !o.sitzImInland || o.politischePartei then .nein
  else Wertung.und o.gemeinnuetzig o.engagementInHohemAusmass

/-- Ein Verein, bei dem alles vorliegt. -/
def musterVerein : Organisation :=
  { juristischePerson := true, gemeinnuetzig := .ja, engagementInHohemAusmass := .ja, gewinnorientiert := false,
    sitzImInland := true, politischePartei := false }

/-- § 3 Abs 2: Eine politische Partei ist keine Freiwilligenorganisation, gleich wie die Wertungen ausfallen. -/
theorem partei_nie (o : Organisation) (h : o.politischePartei = true) : o.istFreiwilligenorganisation = .nein := by
  simp [Organisation.istFreiwilligenorganisation, h]

example : musterVerein.istFreiwilligenorganisation = .ja ∧
    { musterVerein with politischePartei := true }.istFreiwilligenorganisation = .nein ∧
    { musterVerein with sitzImInland := false }.istFreiwilligenorganisation = .nein ∧
    { musterVerein with gewinnorientiert := true }.istFreiwilligenorganisation = .nein ∧
    { musterVerein with juristischePerson := false }.istFreiwilligenorganisation = .nein ∧
    { musterVerein with gemeinnuetzig := .offen }.istFreiwilligenorganisation = .offen ∧
    { musterVerein with engagementInHohemAusmass := .nein }.istFreiwilligenorganisation = .nein := by decide

/-- § 3 Abs 3 in der geltenden Fassung (seit 1. 9. 2023): die Bedingungen der Förderung nach § 2. `aufklaerung`:
    Z 1, nachweisliche Aufklärung über die Rahmenbedingungen; `pass`: Z 2, Ausstellung des Freiwilligenpasses auf
    Verlangen. Beide sind nötig (Lesart nach den Materialien, siehe Dateikopf). -/
def foerderbedingungen (aufklaerung pass : Bool) : Wertung :=
  if aufklaerung && pass then .ja else .nein

/-- § 3 Abs 3 und 4 in der Fassung bis 31. August 2023: beide Bedingungen „nur dann … wenn“, also notwendig.
    `nachweis`: der Tätigkeitsnachweis nach Abs 4 (den die geltende Fassung Freiwilligenpass nennt). -/
def foerderbedingungenBis2023 (aufklaerung nachweis : Bool) : Wertung :=
  if aufklaerung && nachweis then .ja else .nein

/-- § 3 Abs 3 nach dem Tag: vor dem 1. September 2023 die alte Fassung, danach die geltende; vor dem Inkrafttreten
    (1. 6. 2012) `none`. `pass` steht für die Zeit bis 31. August 2023 für den Tätigkeitsnachweis des alten Abs 4. -/
def foerderbedingungenAm (stichtag : Datum) (aufklaerung pass : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2012, 6, 1⟩ then none
  else if Datum.lt stichtag ⟨2023, 9, 1⟩ then some (foerderbedingungenBis2023 aufklaerung pass)
  else some (foerderbedingungen aufklaerung pass)

/-- **Satz (beide Fassungen gleich):** Die geltende Fassung verlangt dasselbe wie die alte (im Modell, Lesart
    nach den Materialien). -/
theorem fassungen_einig (a p : Bool) : foerderbedingungenBis2023 a p = foerderbedingungen a p := rfl

example : foerderbedingungenAm ⟨2023, 8, 31⟩ true false = some .nein ∧
    foerderbedingungenAm ⟨2023, 9, 1⟩ true false = some .nein ∧
    foerderbedingungenAm ⟨2023, 9, 1⟩ false true = some .nein ∧
    foerderbedingungenAm ⟨2012, 5, 31⟩ true true = none ∧
    foerderbedingungenAm ⟨2012, 6, 1⟩ true true = some .ja ∧
    foerderbedingungen false false = .nein := by decide

/-! ## Der Freiwilligenpass (§ 3 Abs 3 Z 2) -/

/-- Ab diesem Tag rechnet das Modell die Fristen der geltenden Fassung (§ 46 Abs 16: 1. 9. 2023). -/
def zaehlbar (tag : Datum) : Bool := Datum.le ⟨2023, 9, 1⟩ tag

/-- § 3 Abs 3 Z 2: das Ende der sechs Monate nach Beendigung der Tätigkeit (Lesart: Frist für das Ausstellen);
    `none` bei Beendigung vor dem 1. 9. 2023. -/
def passEnde (k : Fristkalender) (beendigung : Datum) : Option Ende :=
  if zaehlbar beendigung then
    some (Regel.zivilrecht.ende k (Datum.toTag (Datum.plusMonate beendigung 6)))
  else none

/-- § 3 Abs 3 Z 2: Ist die Bedingung bei einer freiwilligen Person erfüllt? Ohne Verlangen ist sie nicht berührt.
    Ein Verlangen nach Ablauf der sechs Monate: `offen`. Sonst: nie ausgestellt (`none`) nein, rechtzeitig ja,
    verspätet `offen` (Lesart, siehe Dateikopf). Stichtag ist das Ende der Tätigkeit: davor `none` (auch bei
    Verlangen oder Ausstellung vor dem 1. 9. 2023). -/
def passErfuellt (k : Fristkalender) (beendigung : Datum) (verlangt ausgestellt : Option Datum) : Option Wertung :=
  if !zaehlbar beendigung || !(verlangt.all zaehlbar) || !(ausgestellt.all zaehlbar) then none
  else
    match verlangt, passEnde k beendigung with
    | none, _ => some .ja
    | _, none => none
    | some v, some e =>
      if zaehlbar v then
        match e.rechtzeitig (Datum.toTag v) with
        | .ja =>
          match ausgestellt with
          | none => some .nein
          | some a => some (if zaehlbar a && e.rechtzeitig (Datum.toTag a) = .ja then .ja else .offen)
        | _ => some .offen
      else none

/-- Ohne Verlangen kommt es auf die Ausstellung nicht an. -/
theorem ohne_verlangen (k : Fristkalender) (b : Datum) (h : zaehlbar b = true) :
    passErfuellt k b none none = some .ja := by
  simp [passErfuellt, h]

/-- Verlangt und nie ausgestellt heißt, sobald das Verlangen rechtzeitig war: nicht erfüllt. -/
theorem verlangt_nie_ausgestellt (k : Fristkalender) (b v : Datum) (e : Ende) (hb : zaehlbar b = true)
    (hv : zaehlbar v = true) (he : passEnde k b = some e) (h : e.rechtzeitig (Datum.toTag v) = .ja) :
    passErfuellt k b (some v) none = some .nein := by
  simp [passErfuellt, hb, hv, he, h]

example : passErfuellt kalender2026 ⟨2026, 4, 1⟩ none none = some .ja := ohne_verlangen _ _ (by decide)

example : passErfuellt kalender2026 ⟨2026, 4, 1⟩ (some ⟨2026, 5, 1⟩) none = some .nein := by decide

example : passErfuellt kalender2026 ⟨2023, 8, 31⟩ none none = none ∧ passEnde kalender2026 ⟨2023, 8, 31⟩ = none ∧
    passErfuellt kalender2026 ⟨2023, 9, 1⟩ none none = some .ja := by decide

/-- Ende am Werktag: Tätigkeit beendet am 1. 4. 2026, Pass am 1. 10. 2026 rechtzeitig, am 2. 10. offen. -/
theorem pass_ende_werktag :
    passErfuellt kalender2026 ⟨2026, 4, 1⟩ (some ⟨2026, 5, 1⟩) (some ⟨2026, 10, 1⟩) = some .ja ∧
    passErfuellt kalender2026 ⟨2026, 4, 1⟩ (some ⟨2026, 5, 1⟩) (some ⟨2026, 10, 2⟩) = some .offen ∧
    passErfuellt kalender2026 ⟨2026, 4, 1⟩ (some ⟨2026, 10, 2⟩) (some ⟨2026, 10, 2⟩) = some .offen := by decide

/-- Ende am Nationalfeiertag: beendet am 26. 4. 2026, die sechs Monate enden am 26. 10., also am 27. 10. -/
theorem pass_ende_am_nationalfeiertag :
    passErfuellt kalender2026 ⟨2026, 4, 26⟩ (some ⟨2026, 6, 1⟩) (some ⟨2026, 10, 27⟩) = some .ja ∧
    passErfuellt kalender2026 ⟨2026, 4, 26⟩ (some ⟨2026, 6, 1⟩) (some ⟨2026, 10, 28⟩) = some .offen := by decide

/-! ## Berichte und Staatspreis (§ 4, § 4a Abs 3) -/

/-- § 4 Abs 1: Abstand der Freiwilligenberichte in Jahren. Seit 1. 9. 2023 fünf; davor „in periodischen Abständen“
    ohne Zahl (`none`). -/
def berichtsAbstandJahre (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2023, 9, 1⟩ then none else some 5

/-- § 4 Abs 4: Ordnet die am Tag geltende Fassung die Verleihung des Staatspreises „jährlich“ an? Vor dem
    1. 9. 2023 enthielt § 4 keinen Staatspreis (`none`). -/
def staatspreisJaehrlich (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 9, 1⟩ then none
  else some (Datum.lt stichtag ⟨2026, 10, 1⟩)

/-- **Satz:** Die Anordnung „jährlich“ endet mit dem 30. September 2026. -/
theorem staatspreis_nicht_mehr_jaehrlich :
    staatspreisJaehrlich ⟨2026, 9, 30⟩ = some true ∧ staatspreisJaehrlich ⟨2026, 10, 1⟩ = some false ∧
    staatspreisJaehrlich ⟨2023, 8, 31⟩ = none ∧ berichtsAbstandJahre ⟨2023, 8, 31⟩ = none ∧
    berichtsAbstandJahre ⟨2023, 9, 1⟩ = some 5 := by decide

/-- § 4a Abs 3: Sind Tätigkeitsbericht und Tätigkeitsprogramm für das Jahr am Tag `tag` rechtzeitig vorgelegt
    („spätestens bis Ende September“)? § 4a gilt seit 1. 9. 2023: für
    frühere Jahre `none`. -/
def berichtRechtzeitig (k : Fristkalender) (jahr : Nat) (tag : Datum) : Option Wertung :=
  if zaehlbar ⟨jahr, 9, 30⟩ && zaehlbar tag then
    some ((Regel.zivilrecht.ende k (Datum.toTag ⟨jahr, 9, 30⟩)).rechtzeitig (Datum.toTag tag))
  else none

/-- Grenzen 2026: der 30. 9. ist ein Mittwoch. -/
theorem bericht_grenzen_2026 :
    berichtRechtzeitig kalender2026 2026 ⟨2026, 9, 30⟩ = some .ja ∧
    berichtRechtzeitig kalender2026 2026 ⟨2026, 10, 1⟩ = some .nein ∧
    berichtRechtzeitig kalender2026 2022 ⟨2026, 9, 30⟩ = none := by decide

/-! ## Förderbeträge (§§ 4a, 4b, 21, 27a, 41 Z 3) -/

/-- Die im Gesetz mit einem Betrag genannten Zuwendungen. -/
inductive Posten where
  /-- § 4a Abs 2: Service- und Kompetenzstelle, jährlich. -/
  | kompetenzstelle
  /-- § 4b Abs 2: Freiwilligenzentren, jährlich. -/
  | freiwilligenzentren
  /-- § 21: Freiwilliges Sozialjahr, jährlich. -/
  | sozialjahr
  /-- § 27a Abs 1: Gedenk-, Friedens- und Sozialdienst im Ausland, jährlich (2016 und 2017: § 27a Abs 2 Z 1 der damaligen
      Fassung, an einen Förderverein). -/
  | auslandsdienst
  /-- § 27a Abs 2: Höchstbetrag für Informations- und Aufklärungsarbeit, jährlich zusätzlich. -/
  | aufklaerungHoechstens
  /-- § 41 Z 3: Zuwendung des Bundes an den Anerkennungsfonds, jährlich. -/
  | anerkennungsfonds
  deriving DecidableEq, Repr

/-- Der Betrag in Cent nach der am Tag geltenden Fassung; `none`: kein Betrag im Text. -/
def zuwendungCent (p : Posten) (stichtag : Datum) (verlaengerungAb : Option Datum) : Option Nat :=
  let ab2023 := Datum.le ⟨2023, 9, 1⟩ stichtag
  match p with
  | .kompetenzstelle => if ab2023 then some 30000000 else none
  | .freiwilligenzentren => if ab2023 then some 100000000 else none
  | .sozialjahr =>
    if !ab2023 then none
    else if Datum.lt stichtag ⟨2027, 1, 1⟩ then some 450000000
    else if ZDG.Verlaengerung.verlaengert verlaengerungAb stichtag then some 675000000
    else if stichtag.jahr ≤ 2028 then some 450000000 else none
  | .anerkennungsfonds => if ab2023 then some 50000000 else none
  | .auslandsdienst =>
    if Datum.le ⟨2029, 1, 1⟩ stichtag then some 390000000
    else if Datum.le ⟨2027, 1, 1⟩ stichtag then some 345000000
    else if ab2023 then some 300000000
    else if Datum.le ⟨2018, 1, 1⟩ stichtag then some 120000000
    else if Datum.le ⟨2016, 1, 1⟩ stichtag then some 72000000
    else none
  | .aufklaerungHoechstens => if Datum.le ⟨2018, 1, 1⟩ stichtag then some 10000000 else none

/-- **Satz (Auslandsdienste):** die drei Stufen an ihren Grenzen. -/
theorem auslandsdienst_betraege :
    zuwendungCent .auslandsdienst ⟨2015, 12, 31⟩ none = none ∧
    zuwendungCent .auslandsdienst ⟨2016, 1, 1⟩ none = some 72000000 ∧
    zuwendungCent .auslandsdienst ⟨2017, 12, 31⟩ none = some 72000000 ∧
    zuwendungCent .auslandsdienst ⟨2018, 1, 1⟩ none = some 120000000 ∧
    zuwendungCent .auslandsdienst ⟨2023, 8, 31⟩ none = some 120000000 ∧
    zuwendungCent .auslandsdienst ⟨2023, 9, 1⟩ none = some 300000000 ∧
    zuwendungCent .auslandsdienst ⟨2026, 12, 31⟩ none = some 300000000 ∧
    zuwendungCent .auslandsdienst ⟨2027, 1, 1⟩ none = some 345000000 ∧
    zuwendungCent .auslandsdienst ⟨2028, 12, 31⟩ none = some 345000000 ∧
    zuwendungCent .auslandsdienst ⟨2029, 1, 1⟩ none = some 390000000 := by decide

/-- Die übrigen Beträge heute und am Vortag der Novelle 2023. -/
theorem betraege_2023 :
    [Posten.kompetenzstelle, .freiwilligenzentren, .sozialjahr, .anerkennungsfonds].map
      (zuwendungCent · ⟨2023, 9, 1⟩ none) = [some 30000000, some 100000000, some 450000000, some 50000000] ∧
    [Posten.kompetenzstelle, .freiwilligenzentren, .sozialjahr, .anerkennungsfonds].map
      (zuwendungCent · ⟨2023, 8, 31⟩ none) = [none, none, none, none] ∧
    zuwendungCent .aufklaerungHoechstens ⟨2017, 12, 31⟩ none = none ∧
    zuwendungCent .aufklaerungHoechstens ⟨2018, 1, 1⟩ none = some 10000000 := by decide

/-- **Satz (Sozialjahr ab 2027):** 4,5 Millionen Euro bis 2028; mit Verlängerung des Zivildienstes 6,75 Millionen; ab 2029 ohne
    Verlängerung nennt das Gesetz keinen Betrag. -/
theorem sozialjahr_betraege :
    zuwendungCent .sozialjahr ⟨2027, 1, 1⟩ none = some 450000000 ∧
    zuwendungCent .sozialjahr ⟨2028, 12, 31⟩ none = some 450000000 ∧
    zuwendungCent .sozialjahr ⟨2029, 1, 1⟩ none = none ∧
    zuwendungCent .sozialjahr ⟨2029, 1, 1⟩ (some ⟨2029, 1, 1⟩) = some 675000000 ∧
    zuwendungCent .sozialjahr ⟨2028, 12, 31⟩ (some ⟨2029, 1, 1⟩) = some 450000000 := by decide

end AustrianLawLean.FreiwG.Organisation
