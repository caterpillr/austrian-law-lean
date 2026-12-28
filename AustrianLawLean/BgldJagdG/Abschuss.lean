import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Jagdgesetz 2017: Abschussplan, Abschussliste und Strafen (§§ 82, 84, 85, 162)

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Jagdgesetz 2017, Gesetzesnummer 20001124, abgefragt am 27. Dezember 2026:
§ 82 (`LBG40026689`), § 84 (`LBG40026690`), § 85 (`LBG40023400`), § 162 (`LBG40026696`), § 170 (`LBG40026698`), § 171 (`LBG40026699`).

Zitate:
* **§ 82 Abs 1:** „Die Wildstandregulierung von Schalenwild (mit Ausnahme des Schwarzwildes) sowie von Auer-, Birk-, Hasel- und Trapphahnen
  ist nur auf Grund eines von der Bezirksverwaltungsbehörde genehmigten oder verfügten Abschussplanes oder einer Abschussverfügung gemäß
  § 102 zulässig“
* **§ 82 Abs 2:** „hat den Abschussplan für Rehwild bis spätestens 1. Februar im ersten, vierten und siebenten Jagdjahr der Jagdperiode
  der Bezirksverwaltungsbehörde vorzulegen.“
* **§ 82 Abs 4:** „Der so vorgelegte Abschussplan ist bei Rehwild zu erfüllen, sofern nach Zustimmung der Bezirksjägermeisterin oder des
  Bezirksjägermeisters die Bezirksverwaltungsbehörde den Parteien des Verfahrens nicht bis längstens 1. April eine Entscheidung über die
  Abschussverfügung zustellt.“
* **§ 84 Abs 3:** „Die Erlegung ist unverzüglich nach dem Abschuss unter Darlegung der hiefür maßgebenden Gründe der
  Bezirksverwaltungsbehörde bekannt zu geben“
* **§ 85 Abs 1:** „in einer für jedes Jagdgebiet gesondert geführten Abschussliste unverzüglich zu verzeichnen.“
* **§ 84 Abs 1:** „eine Übererfüllung des Mindestabschusses von 20% zulässig ist, wobei auf ganze Stücke aufzurunden ist. Jede
  Unterschreitung des Abschusses ist in der Abschussliste zu begründen.“
* **§ 85 Abs 3:** „Die Eintragungen gemäß Abs. 1 sind unverzüglich vorzunehmen, können aber binnen 14 Tagen noch von der Jagdleiterin oder
  dem Jagdleiter verändert werden“
* **§ 85 Abs 4:** „bis spätestens 1. Februar jeden Jahres der Bezirksverwaltungsbehörde im Wege der Datenbank gemäß § 158 Abs. 4 zu
  übermitteln.“
* **§ 162 Abs 2:** „mit einer Geldstrafe von 36 Euro bis 1 800 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe von 24 Stunden
  bis zu vier Wochen zu bestrafen“
* **§ 162 Abs 2 Z 14:** „den bewilligten oder verfügten Abschussplan oder den Abschussplan gemäß § 82 Abs. 4 ohne triftigen Grund in Zahl
  und Gliederung nicht einhält (§ 84 Abs. 1);“
* **§ 162 Abs 6:** „ist unzulässig, wenn gegen sie binnen einem Jahr von der Behörde keine Verfolgungshandlung vorgenommen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 26. 6. 2019, Ro 2019/03/0019 (ECLI:AT:VWGH:2019:RO2019030019.J01): »Es ist grundsätzlich für jedes Jagdgebiet ein gesonderter
Abschussplan zu erlassen«. J04 behandelt den gemeinsamen Plan für mehrere Jagdgebiete (§ 82 Abs 8), J06 die Auflagen nach Abs 13;
beides ist nicht modelliert. Abgefragt am 27. Dezember 2026 (VwGH, ‚JagdG Bgld 2017 §82‘): 11 Treffer.

## Befunde

* **20 % über dem Mindestabschuss, aufgerundet (`toleranz_aufgerundet`):** Bei 1 Stück Mindestabschuss dürfen es 2 sein, bei 5 Stück 6,
  bei 6 Stück 8.
* **Schweigen der Behörde nur beim Rehwild (`plan_gilt_nur_rehwild`):** Nur der Rehwildplan gilt ohne Entscheidung bis 1. April.

## Spannungen

### Die Ausnahme für umfriedete Eigenjagdgebiete steht noch im Text, hat aber keinen Anwendungsfall
**Art:** Höchstgericht

**Wortlaut:** § 82 Abs 1 nimmt das in umfriedeten Eigenjagdgebieten gehaltene Schalenwild aus; § 170 Abs 3a ordnet an, dass solche
Gebiete „mit 1. Februar 2023 aufzulassen“ sind (RIS, `LBG40026698`).

**Rechtsprechung:** VwGH 25. 6. 2025, Ra 2025/03/0050: Die Auflassung trat ex lege ein, und die nicht aufgehobenen Sonderbestimmungen
begründen für faktisch weiter umfriedete Gebiete keine Sonderbehandlung bei der Abschussplanung.

**Modell:** `planNoetig` folgt der Entscheidung und hat keine Eingabe für die Einfriedung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ob die Zustimmung der Bezirksjägermeisterin oder des Bezirksjägermeisters (§ 82 Abs 4) Bedingung dafür ist, dass der
  Rehwildplan gilt. Nach der einen Lesart ist sie das; nach der Gegenlesart beschreibt ‚nach Zustimmung‘ nur, wann die Behörde
  entscheidet. Ohne Zustimmung ist das Ergebnis `offen`, außer die Behörde hat rechtzeitig zugestellt.
* Ob die Toleranz von 20 % je Gliederung (Klasse, Geschlecht) oder auf die Summe gerechnet wird; das Modell rechnet die Zahl, die
  man ihm gibt (§ 84 Abs 1 sagt „in Zahl und Gliederung“).

## Geltungsbeginn

Gerechnet wird die seit 4. Juli 2024 geltende Fassung der §§ 82, 84 und 162 (LGBl. Nr. 37/2024). `vorlageRechtzeitig`,
`verfuegung`, `listeRechtzeitig` und die Formen `…Am` geben für frühere Tage `none`; `verfolgbar` nimmt den Fristbeginn als
Eingabe. Vorher verfügte Abschusspläne nach § 82 Abs 6 behalten ihre Gültigkeit (§ 171 Abs 16, nicht gerechnet).

## Nicht modelliert

* § 82 Abs 3 und 5 (Inhalt, Genehmigung), Abs 7 bis 14 (Ermessen, gemeinsamer Plan, Auflagen, Änderung), § 84 Abs 2 bis 4
  (Anrechnung; krankes Wild nur als `nachAbs3` in `erfuellung`, ohne die Voraussetzungen; Jagdjahreswechsel), § 85 Abs 1 und 2 (Inhalt), Abs 5, § 102, § 162 Abs 1 Z 10 und 11 (Erlegen einer im Plan nicht genehmigten Art, Fallen), Abs 3 bis 5.
* Verschulden, Strafbemessung; Verjährung außer dem Jahr des § 162 Abs 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82, 84, 85, 162 Burgenländisches Jagdgesetz 2017: Rehwildplan bis 1. Februar, Schweigen bis 1. April, 20 % Toleranz, Strafen | `toleranz_aufgerundet`, `plan_gilt_nur_rehwild`

namespace AustrianLawLean.BgldJagdG.Abschuss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Tag, seit dem die verwendete Fassung gilt. -/
def geltungAb : Datum := ⟨2024, 7, 4⟩

/-- Wildarten in der Einteilung des § 82. -/
inductive Wild where
  | rehwild
  /-- Schalenwild außer Reh- und Schwarzwild. -/
  | sonstSchalenwild
  | schwarzwild
  /-- Auer-, Birk-, Hasel- und Trapphahnen. -/
  | hahnen
  | sonstiges
  deriving DecidableEq, Repr

/-- § 82 Abs 1 Satz 1: Braucht der Abschuss einen Plan oder eine Verfügung? Die Ausnahme des Satzes 2 für umfriedete
    Eigenjagdgebiete hat keinen Anwendungsfall mehr (§ 170 Abs 3a, VwGH Ra 2025/03/0050). -/
def planNoetig (w : Wild) : Bool :=
  match w with
  | .rehwild | .sonstSchalenwild | .hahnen => true
  | _ => false

/-- § 82 Abs 2: Ist im Jagdjahr `jahrDerPeriode` der Rehwildplan vorzulegen? -/
def rehwildVorlage (jahrDerPeriode : Nat) : Bool := jahrDerPeriode == 1 || jahrDerPeriode == 4 || jahrDerPeriode == 7

/-- § 82 Abs 2: Vorlage bis 1. Februar; `jahr` ist das Kalenderjahr des Fristtags. -/
def vorlageRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  if Datum.le geltungAb tag && Datum.le geltungAb ⟨jahr, 2, 1⟩ then some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 2, 1⟩ tag) else none

/-- Ausgang des § 82 Abs 4. -/
inductive Verfuegung where
  /-- Der Rehwildplan ist zu erfüllen. -/
  | planGilt
  /-- Die Behörde verfügt. -/
  | behoerde
  | nochOffen
  /-- § 82 Abs 4 gilt nur für Rehwild. -/
  | nichtGeregelt
  /-- Ohne Zustimmung: Die Lesarten zum Gewicht der Zustimmung gehen auseinander. -/
  | offen
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 82 Abs 4. -/
structure Vorlage where
  wild : Wild
  /-- Kalenderjahr. -/
  jahr : Nat
  /-- Rechtzeitig, mängelfrei und dem Abs 5 entsprechend. -/
  ordnungsgemaess : Bool
  /-- Unterschriften des Jagdausübungsberechtigten und des Verpächters bzw. Obmanns. -/
  beideUnterschrieben : Bool
  /-- Die Bezirksjägermeisterin oder der Bezirksjägermeister hat zugestimmt. -/
  zustimmungBjm : Bool
  /-- Tag der Zustellung einer Entscheidung an die Parteien (`none`: keine). -/
  zugestellt : Option Datum
  heute : Datum

/-- § 82 Abs 4: Gilt der Rehwildplan? Fehlt die Unterschrift oder ist die Vorlage mangelhaft, verfügt die Behörde. Ohne Zustimmung
    des Bezirksjägermeisters ist es `offen`, außer die Behörde hat rechtzeitig zugestellt (**Lesart** und Gegenlesart, siehe
    Spannungen). `none`, wenn das Ende am 1. April an der Verschiebung hängt, vor der modellierten Fassung oder wenn die Zustellung
    nach `heute` liegt (unmöglich). -/
def verfuegung (v : Vorlage) : Option Verfuegung :=
  if !Datum.le geltungAb v.heute || !Datum.le geltungAb ⟨v.jahr, 4, 1⟩ then none
  else if (match v.zugestellt with | some z => Datum.lt v.heute z | none => false) then none
  else if v.wild ≠ .rehwild then some .nichtGeregelt
  else if !(v.ordnungsgemaess && v.beideUnterschrieben) then some .behoerde
  else match v.zugestellt with
    | some z =>
        match rechtzeitigMitOderOhneVerschiebung ⟨v.jahr, 4, 1⟩ z with
        | .ja => some .behoerde
        | .nein => if v.zustimmungBjm then some .planGilt else some .offen
        | .offen => none
    | none =>
        if !v.zustimmungBjm then some .offen
        else match rechtzeitigMitOderOhneVerschiebung ⟨v.jahr, 4, 1⟩ v.heute with
          | .ja => some .nochOffen
          | .nein => some .planGilt
          | .offen => none

/-- § 84 Abs 1: Höchste zulässige Zahl bei einem Mindestabschuss: 20 % darüber, auf ganze Stücke aufgerundet. -/
def obergrenze (mindest : Nat) : Nat := mindest + (mindest * 20 + 99) / 100

/-- Art der festgesetzten Zahl. -/
inductive Art where
  | mindestabschuss
  | hoechstabschuss
  deriving DecidableEq, Repr

/-- Ergebnis für die erlegte Zahl. -/
inductive Erfuellung where
  | eingehalten
  /-- Über der festgesetzten Zahl (§ 162 Abs 2 Z 13). -/
  | ueberschritten
  /-- Unter der Zahl; strafbar ohne triftigen Grund (§ 162 Abs 2 Z 14). -/
  | unterschritten
  /-- Mehr Stücke nach Abs 3 als erlegte: unmögliche Eingabe. -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 84 Abs 1 bis 3 und § 162 Abs 2 Z 13 und 14: Beim Mindestabschuss ist die Übererfüllung bis zur `obergrenze` zulässig,
    beim Höchstabschuss nichts darüber und keine Untererfüllung zu rechnen. `erlegt` sind alle anzurechnenden Stücke (Abs 2),
    `nachAbs3` die darunter enthaltenen kümmernden, kranken oder verletzten, die nach Abs 3 über den Plan erlegt werden durften:
    Sie zählen für die Erfüllung, nicht für die Überschreitung (**Lesart** zum Zusammenspiel der Abs 2 und 3). Beim Höchstabschuss
    heißt `eingehalten` nur: nicht strafbar; zu begründen ist auch dort jede Unterschreitung (`begruendungNoetig`). -/
def erfuellung (art : Art) (festgesetzt erlegt nachAbs3 : Nat) : Erfuellung :=
  if erlegt < nachAbs3 then .unmoeglich
  else match art with
  | .mindestabschuss =>
      if erlegt < festgesetzt then .unterschritten
      else if obergrenze festgesetzt < erlegt - nachAbs3 then .ueberschritten else .eingehalten
  | .hoechstabschuss => if festgesetzt < erlegt - nachAbs3 then .ueberschritten else .eingehalten

/-- § 84 Abs 1 Satz 2: „Jede Unterschreitung des Abschusses“ ist in der Abschussliste zu begründen. -/
def begruendungNoetig (festgesetzt erlegt : Nat) : Bool := decide (erlegt < festgesetzt)

/-- § 162 Abs 2 Z 14: Die Unterschreitung eines Mindestabschusses ist nur ohne triftigen Grund strafbar. Gerechnet wird die Zahl,
    nicht die Gliederung; `nein` heißt: keine Unterschreitung der Zahl. -/
def unterschreitungStrafbar (art : Art) (festgesetzt erlegt : Nat) (triftigerGrund : Wertung) : Wertung :=
  match art with
  | .mindestabschuss => if erlegt < festgesetzt then triftigerGrund.nicht else .nein
  | .hoechstabschuss => .nein

/-- Wohin unverzüglich zu melden oder einzutragen ist. -/
inductive Meldestelle where
  /-- Verzeichnen in der Abschussliste (§ 85 Abs 1). -/
  | abschussliste
  /-- Bekanntgabe mit Gründen (§ 84 Abs 3). -/
  | bezirksverwaltungsbehoerde
  deriving DecidableEq, Repr

/-- § 84 Abs 3 und § 85 Abs 1: Jedes erlegte, verendete oder gefallene Wild ist unverzüglich zu verzeichnen; `ausnahme`: ein krankes
    oder verletztes Stück wurde nach § 84 Abs 3 über den Abschussplan hinaus oder in der Schonzeit erlegt, dann ist es auch der
    Behörde bekannt zu geben. Das tierärztliche Gutachten bei Verletzung ist nicht gerechnet. -/
def unverzueglicheMeldungen (ausnahme : Bool) : List Meldestelle :=
  .abschussliste :: (if ausnahme then [.bezirksverwaltungsbehoerde] else [])

/-- Die Liste immer, die Behörde bei der Ausnahme. -/
theorem unverzuegliche_meldungen_bgld :
    unverzueglicheMeldungen false = [.abschussliste] ∧
    unverzueglicheMeldungen true = [.abschussliste, .bezirksverwaltungsbehoerde] := by
  decide

/-- § 162 Abs 2: Geldstrafe von 36 bis 1 800 Euro, Ersatzfreiheitsstrafe von 24 Stunden bis vier Wochen (hier in Tagen). -/
def strafrahmenEuro : Nat × Nat := (36, 1800)
def ersatzTage : Nat × Nat := (1, 28)

/-- § 162 Abs 6: Wurde die Verfolgungshandlung binnen einem Jahr gesetzt? Woran der Beginn anknüpft, sagt der Absatz nicht:
    Eingabe `fristbeginn`. Ob sich ein freies Fristende verschiebt (der VwGH tut das bei § 31 VStG), ist für diesen Absatz nicht
    entschieden: dazwischen `offen`. Die Jahresfrist des Abs 6 gilt nur für die dort genannten Übertretungen (§§ 78 bis 80, § 81
    Abs 1 und 2, § 82 Abs 1, § 84 Abs 1, § 87). -/
def verfolgbar (fristbeginn handlung : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre fristbeginn 1) handlung

/-- § 85 Abs 3: Ändern darf die Jagdleitung nur binnen 14 Tagen ab der Eintragung; danach nur die Behörde. -/
def jagdleiterAendert (tageSeitEintragung : Nat) : Bool := decide (tageSeitEintragung ≤ 14)

/-- § 85 Abs 4: Übermittlung bis 1. Februar; `jahr` ist das Kalenderjahr des Fristtags, die Liste betrifft das Jagdjahr davor. -/
def listeRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  if Datum.le geltungAb tag && Datum.le geltungAb ⟨jahr, 2, 1⟩ then some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 2, 1⟩ tag) else none

/-- § 84 Abs 1: 20 % Toleranz, aufgerundet. -/
theorem toleranz_aufgerundet : obergrenze 1 = 2 ∧ obergrenze 5 = 6 ∧ obergrenze 6 = 8 ∧ obergrenze 10 = 12 ∧ obergrenze 0 = 0 := by
  decide

/-- § 84 Abs 1: Die Obergrenze liegt nie unter dem Mindestabschuss und wächst mit ihm. -/
theorem obergrenze_monoton (a b : Nat) (h : a ≤ b) : a ≤ obergrenze a ∧ obergrenze a ≤ obergrenze b := by
  unfold obergrenze
  omega

/-- § 82 Abs 4: Die Fiktion gibt es nur für Rehwild. -/
theorem plan_gilt_nur_rehwild (v : Vorlage) (h : verfuegung v = some .planGilt) : v.wild = .rehwild := by
  unfold verfuegung at h
  repeat' split at h
  all_goals simp_all

/-- § 82 Abs 4: Donnerstag, 1. April 2027, ist der letzte Tag der Zustellung; vor der Fassung (Plan 2024) `none`. -/
example :
    verfuegung ⟨.rehwild, 2027, true, true, true, none, ⟨2027, 4, 1⟩⟩ = some .nochOffen ∧
    verfuegung ⟨.rehwild, 2027, true, true, true, some ⟨2027, 4, 1⟩, ⟨2027, 4, 1⟩⟩ = some .behoerde ∧
    verfuegung ⟨.rehwild, 2027, true, true, true, some ⟨2027, 4, 2⟩, ⟨2027, 5, 1⟩⟩ = some .planGilt ∧
    verfuegung ⟨.rehwild, 2025, true, true, true, none, ⟨2024, 7, 4⟩⟩ = some .nochOffen ∧
    verfuegung ⟨.rehwild, 2024, true, true, true, none, ⟨2024, 8, 1⟩⟩ = none := by decide +kernel

/-- Grenzfälle: 1. April 2029 ist der Ostersonntag, 2. April Ostermontag. -/
example :
    verfuegung ⟨.rehwild, 2027, true, true, true, none, ⟨2027, 3, 31⟩⟩ = some .nochOffen ∧
    verfuegung ⟨.rehwild, 2027, true, true, true, none, ⟨2027, 4, 2⟩⟩ = some .planGilt ∧
    verfuegung ⟨.rehwild, 2027, true, true, true, some ⟨2027, 3, 1⟩, ⟨2027, 5, 1⟩⟩ = some .behoerde ∧
    verfuegung ⟨.rehwild, 2027, true, false, true, none, ⟨2027, 5, 1⟩⟩ = some .behoerde ∧
    verfuegung ⟨.rehwild, 2027, false, true, true, none, ⟨2027, 5, 1⟩⟩ = some .behoerde ∧
    verfuegung ⟨.rehwild, 2027, true, true, false, none, ⟨2027, 5, 1⟩⟩ = some .offen ∧
    verfuegung ⟨.rehwild, 2027, true, true, false, none, ⟨2027, 3, 1⟩⟩ = some .offen ∧
    verfuegung ⟨.rehwild, 2027, true, true, false, some ⟨2027, 3, 1⟩, ⟨2027, 5, 1⟩⟩ = some .behoerde ∧
    verfuegung ⟨.rehwild, 2027, true, true, false, some ⟨2027, 4, 20⟩, ⟨2027, 5, 1⟩⟩ = some .offen ∧
    verfuegung ⟨.rehwild, 2027, true, true, true, some ⟨2027, 3, 2⟩, ⟨2027, 3, 1⟩⟩ = none ∧
    verfuegung ⟨.sonstSchalenwild, 2027, true, true, true, none, ⟨2027, 5, 1⟩⟩ = some .nichtGeregelt ∧
    verfuegung ⟨.rehwild, 2029, true, true, true, some ⟨2029, 4, 3⟩, ⟨2029, 5, 1⟩⟩ = none ∧
    verfuegung ⟨.rehwild, 2024, true, true, true, none, ⟨2024, 7, 3⟩⟩ = none ∧
    vorlageRechtzeitig 2028 ⟨2028, 2, 1⟩ = some .ja ∧ vorlageRechtzeitig 2028 ⟨2028, 2, 2⟩ = some .nein ∧
    listeRechtzeitig 2028 ⟨2028, 2, 1⟩ = some .ja ∧ listeRechtzeitig 2024 ⟨2024, 2, 1⟩ = none ∧ listeRechtzeitig 2024 ⟨2024, 7, 10⟩ = none ∧ vorlageRechtzeitig 2024 ⟨2024, 7, 10⟩ = none := by
  decide +kernel

/-- Pflichten, Erfüllung, Strafen. -/
example :
    planNoetig .rehwild = true ∧ planNoetig .hahnen = true ∧ planNoetig .schwarzwild = false ∧ planNoetig .sonstiges = false ∧
    rehwildVorlage 1 = true ∧ rehwildVorlage 4 = true ∧ rehwildVorlage 7 = true ∧ rehwildVorlage 2 = false ∧
    erfuellung .mindestabschuss 5 4 0 = .unterschritten ∧ erfuellung .mindestabschuss 5 6 0 = .eingehalten ∧
    erfuellung .mindestabschuss 5 7 0 = .ueberschritten ∧ erfuellung .mindestabschuss 5 5 0 = .eingehalten ∧
    erfuellung .hoechstabschuss 2 2 0 = .eingehalten ∧ erfuellung .hoechstabschuss 2 3 0 = .ueberschritten ∧
    erfuellung .hoechstabschuss 2 0 0 = .eingehalten ∧ erfuellung .hoechstabschuss 2 3 1 = .eingehalten ∧
    erfuellung .mindestabschuss 5 7 1 = .eingehalten ∧ erfuellung .mindestabschuss 5 8 1 = .ueberschritten ∧ erfuellung .hoechstabschuss 2 1 2 = .unmoeglich ∧
    begruendungNoetig 2 1 = true ∧ begruendungNoetig 2 2 = false ∧
    unterschreitungStrafbar .mindestabschuss 5 4 .ja = .nein ∧ unterschreitungStrafbar .mindestabschuss 5 4 .nein = .ja ∧
    unterschreitungStrafbar .mindestabschuss 5 4 .offen = .offen ∧ unterschreitungStrafbar .mindestabschuss 5 5 .nein = .nein ∧
    unterschreitungStrafbar .hoechstabschuss 5 4 .nein = .nein ∧
    strafrahmenEuro = (36, 1800) ∧ ersatzTage = (1, 28) ∧
    jagdleiterAendert 14 = true ∧ jagdleiterAendert 15 = false := by
  decide

/-- Ein Jahr (§ 162 Abs 6). -/
example : verfolgbar ⟨2027, 1, 31⟩ ⟨2028, 1, 31⟩ = .ja ∧ verfolgbar ⟨2027, 1, 31⟩ ⟨2028, 2, 1⟩ = .nein := by
  decide +kernel

/-! ## Antwort für einen bestimmten Tag

Die Funktionen oben geben die Regel der gerechneten Fassung wieder. Für einen Fall nimmt man die Form `…Am`. -/

/-- Ein Ergebnis gilt nur ab `geltungAb`; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le geltungAb stichtag then some x else none

/-- `planNoetig` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def planNoetigAm (stichtag : Datum) (w : Wild) : Option Bool :=
  amStichtag stichtag (planNoetig w)

/-- `rehwildVorlage` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def rehwildVorlageAm (stichtag : Datum) (jahrDerPeriode : Nat) : Option Bool :=
  amStichtag stichtag (rehwildVorlage jahrDerPeriode)

/-- `erfuellung` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def erfuellungAm (stichtag : Datum) (art : Art) (festgesetzt erlegt nachAbs3 : Nat) : Option Erfuellung :=
  amStichtag stichtag (erfuellung art festgesetzt erlegt nachAbs3)

/-- `begruendungNoetig` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def begruendungNoetigAm (stichtag : Datum) (festgesetzt erlegt : Nat) : Option Bool :=
  amStichtag stichtag (begruendungNoetig festgesetzt erlegt)

/-- `unterschreitungStrafbar` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def unterschreitungStrafbarAm (stichtag : Datum) (art : Art) (festgesetzt erlegt : Nat) (triftigerGrund : Wertung) : Option Wertung :=
  amStichtag stichtag (unterschreitungStrafbar art festgesetzt erlegt triftigerGrund)

/-- `unverzueglicheMeldungen` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def unverzueglicheMeldungenAm (stichtag : Datum) (ausnahme : Bool) : Option (List Meldestelle) :=
  amStichtag stichtag (unverzueglicheMeldungen ausnahme)

/-- `jagdleiterAendert` für den Tag `stichtag`; `none` vor `geltungAb`. -/
def jagdleiterAendertAm (stichtag : Datum) (tageSeitEintragung : Nat) : Option Bool :=
  amStichtag stichtag (jagdleiterAendert tageSeitEintragung)

/-- 3. und 4. Juli 2024. -/
theorem stichtag_grenze_bgld_abschuss :
    begruendungNoetigAm ⟨2024, 7, 3⟩ 5 4 = none ∧ begruendungNoetigAm ⟨2024, 7, 4⟩ 5 4 = some true := by decide

end AustrianLawLean.BgldJagdG.Abschuss
