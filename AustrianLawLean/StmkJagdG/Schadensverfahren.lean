import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.StmkJagdG.Wildschaden

/-!
# Steiermärkisches Jagdgesetz 1986: Besichtigung, Bezahlung, Kosten und ausgebrochenes Schalenwild (§§ 66, 68, 71, 73)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (CC BY 4.0). Steiermärkisches Jagdgesetz 1986 (Gesetzesnummer 20000850):
§ 65 (`LST40018219`), § 66 (`LST40036285`, ab 7. Juli 2026), § 67 (`LST40036286`, ab 7. Juli 2026), § 68 (`LST40018222`, ab
6. Februar 2015), § 71 (`LST40034291`, ab 14. Mai 2025), § 73 (`LST40032053`, ab 6. Februar 2024). Frühere Fassungen: § 66
`LST40018220` (bis 6. Juli 2026: Schäden aus Wildgattern ausgebrochener Tiere ersetzte der Jagdausübungsberechtigte, Abschuss nur
mit Genehmigung), § 67 `LST40018221` (dazu Abs 2: Rückgriff gegen den Tierbesitzer), § 73 `LST40018224` (ohne Kostensatz).

Zitate:
* **§ 66 Satz 1:** „Der landwirtschaftliche Wildhalter oder Tiergartenbetreiber hat den Ausbruch von Schalenwild unverzüglich den
  Jagdausübungsberechtigten der angrenzenden Jagdgebiete sowie der Behörde mitzuteilen.“
* **§ 66 Satz 2:** „Nachweislich aus diesen Tierhaltungen ausgebrochenes Schalenwild, ausgenommen Stein- und Gamswild, ist vom
  Jagdausübungsberechtigten nach Ablauf der Frist von 42 Tagen ohne besondere Bewilligung oder Auftrag, ganzjährig, jedoch unter
  Schonung innehabender und führender Stücke, zu erlegen.“
* **§ 66 Satz 3:** „Der erfolgte Abschuss ist binnen sieben Werktagen dem Bezirksjägermeister zu melden.“
* **§ 68 Abs 1:** „Der Ermittlung von Jagd- und Wildschäden ist der ortsübliche Marktpreis der beschädigten oder vernichteten
  Erzeugnisse zugrundezulegen.“
* **§ 71 Abs 2 Satz 2:** „Der Schiedsrichter hat notfalls sofort, spätestens aber binnen weiterer 2 Wochen ab Zugehen der
  Verständigung den Schaden zu besichtigen und nach Feststellung, dass ein Jagd- oder Wildschaden vorliegt, die Höhe des
  Schadensausmaßes festzusetzen.“
* **§ 71 Abs 2 Satz 5:** „Dazu hat die/der Geschädigte den Schiedsrichtiger rechtzeitig, spätestens 1 Woche vor dem
  voraussichtlichen Erntezeitpunkt, nachweislich zu verständigen.“
* **§ 71 Abs 4 Satz 1:** „Wird die von der Schiedsrichterin/vom Schiedsrichter festgesetzte Schadenshöhe sowohl von der/dem
  Jagdausübungsberechtigten als auch von der/dem Geschädigten binnen 14 Tagen schriftlich anerkannt, so ist der festgesetzte
  Schadensbetrag binnen weiteren 14 Tagen zu bezahlen.“
* **§ 71 Abs 4 Satz 4:** „Die Kosten für das Tätigwerden der Schiedsrichterin/des Schiedsrichters sind, sofern ein Jagd- oder
  Wildschaden festgestellt wurde, von der Jagdausübungsberechtigten/vom Jagdausübungsberechtigten, andernfalls von der
  Antragstellerin/vom Antragsteller zu tragen.“
* **§ 73 Satz 1:** „Die Bezirksverwaltungsbehörde kann auf Begehren einer Partei oder von Amts wegen einstweilige Verfügungen dann
  treffen, wenn die Durchführung dieses Gesetzes vorübergehende Maßnahmen zur Sicherung einer geregelten Ausübung und Verwaltung der
  Jagd notwendig macht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 66 (ausgebrochenes Schalenwild) gilt in der modellierten Fassung erst ab 7. Juli 2026 (LGBl Nr 61/2026, § 84 Abs 26), § 71 ab
14. Mai 2025, § 73 ab 6. Februar 2024, § 68 ab 6. Februar 2015. §§ 82g bis 82j enthalten keine Übergangsregel zu diesen
Bestimmungen. Vor dem jeweiligen Beginn: `none`; auch für Ausbrüche vor dem 7. Juli 2026 gibt `abschussPflicht` `none`.

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Stmk §66"`: Justiz 0, Vwgh 1 Treffer (82/03/0252, zum Gesetz 1954, nicht
verwendet); `"§71"`: Justiz 0, Vwgh 0 Treffer; `"§70"`: Justiz 1 Treffer), 28. Dezember 2026.
* OGH 4Ob52/84 vom 8. Mai 1984, RS0063099 (`ECLI:AT:OGH0002:1984:RS0063099`), zum Jagdgesetz 1954: Das Schiedsgericht und dessen
  Verfahren erstrecken sich nur auf die Ersatzansprüche gegen den zur Jagdausübung Berechtigten.

## Befunde

* **Keine eigene Ersatzregel mehr in § 66:** Seit dem 7. Juli 2026 regelt § 66 nur Mitteilung, Abschuss und Meldung. Ob
  ausgebrochenes Wild unter die allgemeine Ersatzpflicht des § 64 Abs 1 lit b fällt, ist offen und hier nicht gerechnet; ein
  anderer Anspruch (ABGB) ist nicht geprüft.
* **42 Tage ohne genannten Beginn:** Satz 2 sagt „nach Ablauf der Frist von 42 Tagen“, ohne zu sagen, wann sie beginnt. Das Modell
  rechnet ab Ausbruch und ab Mitteilung und gibt dazwischen `offen` (`abschusspflicht_offen_zwischen_beginnen`).

## Nicht modelliert

* § 65 (Wechselwild ersetzt, wo der Schaden entstand: keine Rechnung), § 67 (Rückgriff gegen den unmittelbar Schuldtragenden),
  § 69 (Bewertungsgrundsätze im Wald), § 70 (Bestellung der Schiedsrichter), § 71 Abs 2 Satz 1 (Verständigung: in
  `StmkJagdG.Wildschaden`), Abs 3, Abs 4 Satz 2 und 3 (Exekutionstitel, Gebühren des Schiedsrichters), § 73 Satz 2 (Kosten der einstweiligen
  Verfügung), § 68 Abs 1 (ortsüblicher Marktpreis: keine Rechnung).
* Ob dem Schiedsrichter das Einhalten der Frist „nicht zumutbar“ war, ob ein Ausbruch „nachweislich“ ist, ob eine einstweilige
  Verfügung „notwendig“ ist: Wertungen, als Eingaben.
* Die Fristenunterbrechungen des Jahres 2020 wegen COVID-19: nicht gelesen und nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66, 68, 71, 73 Steiermärkisches Jagdgesetz 1986 | `zahlung_nur_mit_anerkennung`, `abschusspflicht_offen_zwischen_beginnen`

namespace AustrianLawLean.StmkJagdG.Schadensverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StmkJagdG.Wildschaden (bis vergleich)

/-- § 66 in der Fassung LGBl Nr 61/2026. -/
def beginn66 : Datum := ⟨2026, 7, 7⟩
/-- § 71 in der Fassung LGBl Nr 31/2025. -/
def beginn71 : Datum := ⟨2025, 5, 14⟩
/-- § 73 in der Fassung LGBl Nr 21/2024. -/
def beginn73 : Datum := ⟨2024, 2, 6⟩

/-! ## Ausgebrochenes Schalenwild (§ 66) -/

/-- @key 20000850/p66/t1/satz2 Muss die oder der Jagdausübungsberechtigte das Stück am Tag `am` erlegen? Ausbruch und Mitteilung
    sind Daten; **Lesart**: die 42 Tage beginnen nach dem Ausbruch, Gegenlesart: erst mit der Mitteilung. Bis zum 42. Tag nach dem
    Ausbruch `nein` (beide Lesarten), nach dem 42. Tag nach der Mitteilung `ja`, dazwischen `offen`. `innehabendOderFuehrend`:
    die Schonung gilt „jedoch“, also `nein` für solche Stücke (**Lesart**). Stein- und Gamswild ist ausgenommen; nicht nachweislich
    ausgebrochenes Wild: `nein` nach diesem Satz. Wurde nicht mitgeteilt (`mitteilung = none`), bleibt es nach dem 42. Tag
    `offen`. `none` vor dem 7. Juli 2026 oder bei einer Mitteilung vor dem Ausbruch. -/
def abschussPflicht (ausbruch : Datum) (mitteilung : Option Datum) (am : Datum)
    (nachweislich steinOderGams innehabendOderFuehrend : Bool) : Option Wertung :=
  if Datum.lt am beginn66 || Datum.lt ausbruch beginn66 || mitteilung.any (fun m => Datum.lt m ausbruch) then none
  else some <|
    if !nachweislich || steinOderGams || innehabendOderFuehrend then .nein
    else if Datum.le am (ausbruch.plusTage 42) then .nein
    else if mitteilung.any (fun m => Datum.lt (m.plusTage 42) am) then .ja
    else .offen

/-- Ist ein Tag ein Sonntag oder gesetzlicher Feiertag nach dem ARG, oder (nach `samstagFrei`) ein Samstag? -/
def arbeitsfrei (samstagFrei : Bool) (d : Datum) : Bool :=
  decide (d.wochentag = 6) || ARG.Feiertage.istFeiertag d || (samstagFrei && decide (d.wochentag = 5))

/-- Der `n`-te Werktag nach dem Tag `t` (höchstens `fuel` Schritte). -/
def werktagNach (samstagFrei : Bool) : Nat → Nat → Datum → Datum
  | 0, _, t => t
  | fuel + 1, n, t =>
    if n = 0 then t
    else
      let m := t.plusTage 1
      if arbeitsfrei samstagFrei m then werktagNach samstagFrei fuel n m
      else werktagNach samstagFrei fuel (n - 1) m

/-- @key 20000850/p66/t1/satz3 Ist die Meldung des Abschusses an den Bezirksjägermeister binnen sieben Werktagen erfolgt? Ob der
    Samstag ein Werktag ist, sagt das Gesetz nicht: `ja` bis zum siebenten Werktag, wenn der Samstag mitzählt (früheres Ende),
    `nein` nach dem siebenten Werktag ohne Samstage, dazwischen `offen`. -/
def abschussMeldungRechtzeitig (abschuss gemeldet : Datum) : Option Wertung :=
  if Datum.lt abschuss beginn66 || Datum.lt gemeldet abschuss then none
  else some <|
    let frueh := werktagNach false 30 7 abschuss
    let spaet := werktagNach true 30 7 abschuss
    if Datum.le gemeldet frueh then .ja else if Datum.lt spaet gemeldet then .nein else .offen

/-- @key 20000850/p66/t1/satz1
    @nicht-modelliert 20000850/p66/t1/satz4: Anmerkung des RIS zur Fassung, keine Norm.
    Muss der Ausbruch mitgeteilt werden? Von Wildhaltern und Tiergartenbetreibern, an die
    Jagdausübungsberechtigten der angrenzenden Jagdgebiete **und** an die Behörde, „unverzüglich“ (Wertung, keine Zahl). -/
def mitteilungErfuellt (am : Datum) (angrenzendeVerstaendigt behoerdeVerstaendigt : Bool) (unverzueglich : Wertung) :
    Option Wertung :=
  if Datum.lt am beginn66 then none
  else some ((Wertung.ofBool (angrenzendeVerstaendigt && behoerdeVerstaendigt)).und unverzueglich)

/-! ## Schadensermittlung (§ 68) -/

/-- Was als Ausmaß zu ersetzen ist. -/
inductive Zeitpunkt where
  /-- Das Ausmaß steht sofort fest. -/
  | sofort
  /-- Abs 2: der tatsächliche Ernteverlust. -/
  | ernteverlust
  /-- Abs 3: das zum späteren Feststellungszeitpunkt ermittelte Ausmaß. -/
  | spaetereFeststellung
  deriving DecidableEq, Repr

/-- @key 20000850/p68/abs2 @key 20000850/p68/abs3
    @nicht-modelliert 20000850/p68/abs1: Bewertung zum ortsüblichen Marktpreis, keine Rechnung.
    § 68 Abs 2 und 3: Lässt sich das Ausmaß in der Landwirtschaft erst zur Ernte
    ermitteln, ist der tatsächliche Ernteverlust zu ersetzen; bei Dauerkulturen, deren Ausmaß sich erst später feststellen lässt,
    das dann ermittelte. Treffen beide Sätze zu, gibt Abs 3 den späteren Zeitpunkt (**Lesart**: Sonderregel für Dauerkulturen).
    `none` vor dem 6. Februar 2015. -/
def massgebend (am : Datum) (erstZurErnte dauerkulturSpaeter : Bool) : Option Zeitpunkt :=
  if Datum.lt am ⟨2015, 2, 6⟩ then none
  else some <|
    if dauerkulturSpaeter then .spaetereFeststellung
    else if erstZurErnte then .ernteverlust
    else .sofort

/-! ## Besichtigung (§ 71 Abs 2) -/

/-- @key 20000850/p71/abs2/satz2 @key 20000850/p71/abs2/satz3
    @nicht-modelliert 20000850/p71/abs2/satz1: Verständigung durch die Geschädigten, in `StmkJagdG.Wildschaden`.
    @nicht-modelliert 20000850/p71/abs1: in `StmkJagdG.Wildschaden` (`gewahrt`).
    @nicht-modelliert 20000850/p71/abs3: Einladung und Verständigung durch den Schiedsrichter, ohne genannte Rechtsfolge.
    @nicht-modelliert 20000850/p71/abs5: in `StmkJagdG.Wildschaden` (`rechtsweg`).
    Hat der Schiedsrichter rechtzeitig besichtigt? Binnen 2 Wochen ab
    Zugehen der Verständigung; war das Einhalten nicht zumutbar (`hindernisWeg` ist der Tag, an dem der Hinderungsgrund wegfiel), läuft
    die Frist von 2 Wochen ab diesem Tag. `none` vor dem 14. Mai 2025 oder bei einem Wegfall vor dem Zugang. -/
def besichtigungRechtzeitig (zugang : Datum) (hindernisWeg : Option Datum) (besichtigt : Datum) : Option Wertung :=
  if Datum.lt zugang beginn71 then none
  else match hindernisWeg with
    | none => some (bis (zugang.plusTage 14) besichtigt)
    | some w => if Datum.lt w zugang then none else some (bis (w.plusTage 14) besichtigt)

/-- @key 20000850/p71/abs2/satz4 Wird die Schadenshöhe erst unmittelbar vor der Ernte festgesetzt? Im Fall des § 68, wenn bei
    der Erstbesichtigung ein Jagd- oder Wildschaden festgestellt wurde; wurde keiner festgestellt, sagt der Satz nichts
    (`offen`). Außerhalb des § 68 `nein` (Satz 2: Festsetzung bei der Besichtigung). `none` vor dem 14. Mai 2025. -/
def festsetzungErstVorErnte (am : Datum) (fallDes68 schadenBeiErstbesichtigung : Bool) : Option Wertung :=
  if Datum.lt am beginn71 then none
  else some (if fallDes68 then (if schadenBeiErstbesichtigung then .ja else .offen) else .nein)

/-- @key 20000850/p71/abs2/satz5 Im Fall des Satzes 4: Ist die Verständigung des Schiedsrichters vor der Ernte rechtzeitig?
    Spätestens eine Woche vor dem voraussichtlichen Erntetag (rückwärts berechnet: das Ende an einem freien Tag ist offen).
    Eine Rechtsfolge der Verspätung nennt der Satz nicht; `none` vor dem 14. Mai 2025. -/
def ernteverstaendigungRechtzeitig (ernte verstaendigt : Datum) : Option Wertung :=
  if Datum.lt verstaendigt beginn71 then none
  else if ernte.jahr < 2000 then some .offen
  else some (((Fristfunktion.rueckwaerts).ende argKalender (ernte.toTag - 7)).rechtzeitig verstaendigt.toTag)

/-! ## Bezahlung und Kosten (§ 71 Abs 4) -/

/-- Ergebnis zur Zahlung nach Abs 4 Satz 1. -/
inductive Zahlung where
  /-- Die Zahlungsfrist läuft: rechtzeitig (`ja`), verspätet (`nein`) oder offen. -/
  | frist (rechtzeitig : Wertung)
  /-- Nicht beide haben binnen 14 Tagen anerkannt: Satz 1 ordnet keine Zahlungsfrist an (Abs 5: Rechtsweg). -/
  | satzGreiftNicht
  deriving DecidableEq, Repr

/-- @key 20000850/p71/abs4/satz1
    @nicht-modelliert 20000850/p71/abs4/satz2: Schriftform und Exekutionstitel, keine Rechnung.
    @nicht-modelliert 20000850/p71/abs4/satz3: Gebühren nach dem Gebührenanspruchsgesetz, nicht gerechnet.
    Ist der festgesetzte Betrag rechtzeitig bezahlt? Voraussetzung: Beide haben die Schadenshöhe
    binnen 14 Tagen schriftlich anerkannt (**Lesart**: ab der Verständigung `verstaendigt` nach Abs 3). Für die „weiteren 14
    Tage“ gibt es zwei Lesarten: ab der späteren Anerkennung oder anschließend an die ersten 14 Tage (Tag 28 nach der
    Verständigung). Rechtzeitig nach der ersten ist `ja`, verspätet auch nach der zweiten `nein`, dazwischen `offen`. `none` vor
    dem 14. Mai 2025 oder bei einer Anerkennung vor der Verständigung. -/
def zahlungRechtzeitig (verstaendigt jaegerAnerkannt geschaedigteAnerkannt bezahlt : Datum) : Option Zahlung :=
  if Datum.lt verstaendigt beginn71 || Datum.lt jaegerAnerkannt verstaendigt ||
      Datum.lt geschaedigteAnerkannt verstaendigt then none
  else some <|
    let anerkannt := vergleich verstaendigt (some jaegerAnerkannt) (some geschaedigteAnerkannt)
    let spaeter := if Datum.lt jaegerAnerkannt geschaedigteAnerkannt then geschaedigteAnerkannt else jaegerAnerkannt
    match anerkannt with
    | .nein => .satzGreiftNicht
    | .offen => .frist .offen
    | .ja => .frist <|
      if bis (spaeter.plusTage 14) bezahlt = .ja then .ja
      else if bis (verstaendigt.plusTage 28) bezahlt = .nein then .nein
      else .offen

/-- Wer die Kosten des Schiedsrichters trägt. -/
inductive Traeger where
  /-- Die oder der Jagdausübungsberechtigte. -/
  | jagdausuebungsberechtigte
  /-- Die Antragstellerin oder der Antragsteller. -/
  | antragsteller
  /-- Wer die Kosten trägt, ist einvernehmlich geregelt (Satz 5). -/
  | einvernehmlich
  deriving DecidableEq, Repr

/-- @key 20000850/p71/abs4/satz4 Kostentragung: Wurde ein Jagd- oder Wildschaden festgestellt, die oder der
    Jagdausübungsberechtigte, andernfalls wer den Antrag gestellt hat. **Lesart:** Eine einvernehmliche Regelung (`geregelt`,
    Satz 5) geht vor. `none` vor dem 14. Mai 2025. -/
def kosten (am : Datum) (geregelt schadenFestgestellt : Bool) : Option Traeger :=
  if Datum.lt am beginn71 then none
  else some <|
    if geregelt then .einvernehmlich
    else if schadenFestgestellt then .jagdausuebungsberechtigte else .antragsteller

/-- Wer die Kosten festsetzt. -/
inductive Festsetzung where
  /-- Einvernehmlich. -/
  | einvernehmlich
  /-- Die Bezirksverwaltungsbehörde setzt fest und schreibt vor. -/
  | behoerde
  deriving DecidableEq, Repr

/-- @key 20000850/p71/abs4/satz5 Ohne einvernehmliche Regelung setzt die Bezirksverwaltungsbehörde die Kosten fest. `none` vor
    dem 14. Mai 2025. -/
def kostenfestsetzung (am : Datum) (einig : Bool) : Option Festsetzung :=
  if Datum.lt am beginn71 then none else some (if einig then .einvernehmlich else .behoerde)

/-! ## Einstweilige Verfügung (§ 73) -/

/-- @key 20000850/p73/t1/satz1
    @nicht-modelliert 20000850/p73/t1/satz2: Tragung der Kosten der einstweiligen Verfügung, nicht gerechnet.
    @nicht-modelliert 20000850/p73/t1/satz3: Anmerkung des RIS zur Fassung, keine Norm.
    Darf die Bezirksverwaltungsbehörde eine einstweilige Verfügung treffen? Auf Begehren oder von Amts
    wegen, aber nur, wenn vorübergehende Maßnahmen zur Sicherung einer geregelten Ausübung und Verwaltung der Jagd notwendig sind
    (`kann`: `ja` sagt nur „zulässig“; ausgewiesen: Die Funktion gibt die Wertung ab dem Stichtag
    unverändert zurück). `none` vor dem 6. Februar 2024. -/
def einstweiligeVerfuegungZulaessig (am : Datum) (notwendig : Wertung) : Option Wertung :=
  if Datum.lt am beginn73 then none else some notwendig

/-! ## Sätze -/

/-- Haben nicht beide fristgerecht anerkannt, entsteht keine Zahlungsfrist, wann immer bezahlt wird. -/
theorem zahlung_nur_mit_anerkennung (v j g b : Datum) (h : (Datum.lt v beginn71 || Datum.lt j v || Datum.lt g v) = false)
    (hn : bis (v.plusTage 14) j = .nein ∨ bis (v.plusTage 14) g = .nein) :
    zahlungRechtzeitig v j g b = some .satzGreiftNicht := by
  have ha : vergleich v (some j) (some g) = .nein := by
    show (bis (v.plusTage 14) j).und (bis (v.plusTage 14) g) = .nein
    rcases hn with hn | hn
    · rw [hn]; cases bis (v.plusTage 14) g <;> rfl
    · rw [hn]; cases bis (v.plusTage 14) j <;> rfl
  simp [zahlungRechtzeitig, h, ha]

/-- Liegt die Mitteilung nach dem Ausbruch, ist der Zeitraum zwischen den beiden Lesarten des Beginns `offen`: hier 42 Tage nach
    dem Ausbruch `nein`, 43 `offen`, 53 (43 nach der Mitteilung) `ja`. -/
theorem abschusspflicht_offen_zwischen_beginnen :
    abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 11⟩) ⟨2026, 9, 12⟩ true false false = some .nein ∧
    abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 11⟩) ⟨2026, 9, 13⟩ true false false = some .offen ∧
    abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 11⟩) ⟨2026, 9, 22⟩ true false false = some .offen ∧
    abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 11⟩) ⟨2026, 9, 23⟩ true false false = some .ja := by
  decide +kernel

/-- Stein- und Gamswild sowie nicht nachweislich ausgebrochenes und schonbedürftiges Wild fallen nie unter die Pflicht des
    Satzes 2. -/
theorem ausnahmen_ohne_pflicht (a : Datum) (m : Option Datum) (t : Datum) (n s i : Bool) (h : n = false ∨ s = true ∨ i = true)
    (w : Wertung) (hr : abschussPflicht a m t n s i = some w) : w = .nein := by
  unfold abschussPflicht at hr
  split at hr
  · exact absurd hr (by simp)
  · have hc : (!n || s || i) = true := by
      rcases h with h | h | h <;> simp [h]
    simp only [hc, ite_true] at hr
    exact (Option.some.inj hr).symm

/-! ## Beispiele -/

example : abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 1⟩) ⟨2026, 9, 13⟩ true false false = some .ja ∧
    abschussPflicht ⟨2026, 7, 6⟩ (some ⟨2026, 7, 6⟩) ⟨2026, 9, 13⟩ true false false = none ∧
    abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 7, 31⟩) ⟨2026, 9, 13⟩ true false false = none := by decide +kernel

example : abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 1⟩) ⟨2026, 9, 13⟩ true true false = some .nein := by decide +kernel
example : abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 1⟩) ⟨2026, 9, 13⟩ false false false = some .nein ∧
    abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 1⟩) ⟨2026, 9, 13⟩ true false true = some .nein := by decide +kernel
example (w : Wertung) (h : abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 1⟩) ⟨2026, 9, 13⟩ true true false = some w) : w = .nein :=
  ausnahmen_ohne_pflicht _ _ _ _ _ _ (.inr (.inl rfl)) w h

/-- Abschuss am Montag, 3. August 2026: Ohne Samstage ist der 7. Werktag Mittwoch, 12. August (Mariä Himmelfahrt am 15. fällt
    nicht hinein); mit Samstagen Dienstag, 11. August. -/
example :
    abschussMeldungRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 8, 11⟩ = some .ja ∧
    abschussMeldungRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 8, 12⟩ = some .offen ∧
    abschussMeldungRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 8, 13⟩ = some .nein ∧
    abschussMeldungRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 8, 2⟩ = none ∧
    abschussMeldungRechtzeitig ⟨2026, 7, 6⟩ ⟨2026, 7, 8⟩ = none := by decide +kernel

example : mitteilungErfuellt ⟨2026, 8, 1⟩ true true .ja = some .ja ∧ mitteilungErfuellt ⟨2026, 8, 1⟩ true true .nein = some .nein ∧
    mitteilungErfuellt ⟨2026, 8, 1⟩ true true .offen = some .offen ∧ mitteilungErfuellt ⟨2026, 8, 1⟩ true false .ja = some .nein ∧
    mitteilungErfuellt ⟨2026, 8, 1⟩ false true .ja = some .nein ∧ mitteilungErfuellt ⟨2026, 7, 6⟩ true true .ja = none ∧
    massgebend ⟨2026, 1, 1⟩ false false = some .sofort ∧ massgebend ⟨2026, 1, 1⟩ true false = some .ernteverlust ∧
    massgebend ⟨2026, 1, 1⟩ true true = some .spaetereFeststellung ∧ massgebend ⟨2015, 2, 5⟩ true true = none ∧
    kostenfestsetzung ⟨2026, 1, 1⟩ true = some .einvernehmlich ∧ kostenfestsetzung ⟨2026, 1, 1⟩ false = some .behoerde ∧
    kostenfestsetzung ⟨2025, 5, 13⟩ true = none ∧ kosten ⟨2026, 1, 1⟩ false true = some .jagdausuebungsberechtigte ∧
    kosten ⟨2026, 1, 1⟩ false false = some .antragsteller ∧ kosten ⟨2026, 1, 1⟩ true false = some .einvernehmlich ∧
    kosten ⟨2025, 5, 13⟩ false true = none ∧
    festsetzungErstVorErnte ⟨2026, 1, 1⟩ true true = some .ja ∧ festsetzungErstVorErnte ⟨2026, 1, 1⟩ true false = some .offen ∧
    festsetzungErstVorErnte ⟨2026, 1, 1⟩ false true = some .nein ∧ festsetzungErstVorErnte ⟨2025, 5, 13⟩ true true = none := by
  decide

/-- Ohne Mitteilung: bis zum 42. Tag `nein`, danach `offen`. -/
example : abschussPflicht ⟨2026, 8, 1⟩ none ⟨2026, 9, 12⟩ true false false = some .nein ∧
    abschussPflicht ⟨2026, 8, 1⟩ none ⟨2027, 1, 1⟩ true false false = some .offen := by decide +kernel

/-- Zugang Montag, 1. Juni 2026: Ende Montag, 15. Juni. Mit einem Hinderungsgrund bis 10. Juni endet die Frist am 24. Juni. -/
example :
    besichtigungRechtzeitig ⟨2026, 6, 1⟩ none ⟨2026, 6, 15⟩ = some .ja ∧
    besichtigungRechtzeitig ⟨2026, 6, 1⟩ none ⟨2026, 6, 16⟩ = some .nein ∧
    besichtigungRechtzeitig ⟨2026, 6, 1⟩ (some ⟨2026, 6, 10⟩) ⟨2026, 6, 24⟩ = some .ja ∧
    besichtigungRechtzeitig ⟨2026, 6, 1⟩ (some ⟨2026, 6, 10⟩) ⟨2026, 6, 25⟩ = some .nein ∧
    besichtigungRechtzeitig ⟨2026, 6, 1⟩ (some ⟨2026, 5, 31⟩) ⟨2026, 6, 2⟩ = none ∧
    besichtigungRechtzeitig ⟨2025, 5, 13⟩ none ⟨2025, 5, 20⟩ = none := by decide +kernel

/-- Ernte Freitag, 28. August 2026: spätestens Freitag, 21. August. Ernte Sonntag, 30. August: rechnerisch Sonntag, 23. August,
    der vorangehende Werktag ist Samstag, 22. August: bis dahin `ja`, am 23. offen. -/
example :
    ernteverstaendigungRechtzeitig ⟨2026, 8, 28⟩ ⟨2026, 8, 21⟩ = some .ja ∧
    ernteverstaendigungRechtzeitig ⟨2026, 8, 28⟩ ⟨2026, 8, 22⟩ = some .nein ∧
    ernteverstaendigungRechtzeitig ⟨2026, 8, 30⟩ ⟨2026, 8, 22⟩ = some .ja ∧
    ernteverstaendigungRechtzeitig ⟨2026, 8, 30⟩ ⟨2026, 8, 23⟩ = some .offen ∧
    ernteverstaendigungRechtzeitig ⟨2026, 8, 30⟩ ⟨2026, 8, 24⟩ = some .nein := by decide +kernel

/-- Verständigung Montag, 1. Juni 2026, Anerkennungen am 1. und 5. Juni: nach der ersten Lesart endet die Zahlungsfrist am
    19. Juni, nach der zweiten am 29. Juni. Anerkennung erst am 16. Juni: Satz 1 greift nicht. -/
example :
    zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 19⟩ = some (.frist .ja) ∧
    zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 20⟩ = some (.frist .offen) ∧
    zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some (.frist .offen) ∧
    zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some (.frist .nein) ∧
    zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ ⟨2026, 6, 16⟩ ⟨2026, 6, 17⟩ = some .satzGreiftNicht ∧
    zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 19⟩ = none ∧
    zahlungRechtzeitig ⟨2025, 5, 13⟩ ⟨2025, 5, 14⟩ ⟨2025, 5, 14⟩ ⟨2025, 5, 20⟩ = none := by decide +kernel

example (b : Datum) : zahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ ⟨2026, 6, 1⟩ b = some .satzGreiftNicht :=
  zahlung_nur_mit_anerkennung _ _ _ _ (by decide) (.inl (by decide +kernel))

example : einstweiligeVerfuegungZulaessig ⟨2026, 1, 1⟩ .ja = some .ja ∧ einstweiligeVerfuegungZulaessig ⟨2026, 1, 1⟩ .nein = some .nein ∧
    einstweiligeVerfuegungZulaessig ⟨2024, 2, 5⟩ .ja = none := by decide

end AustrianLawLean.StmkJagdG.Schadensverfahren
