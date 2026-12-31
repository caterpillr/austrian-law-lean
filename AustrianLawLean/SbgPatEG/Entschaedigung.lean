import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger PatientInnenentschädigungsgesetz: Entschädigung, Sperre, Frist mit Hemmung, Schadenstag (§§ 3, 13 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20000195`): § 2 (`LSB40018538`, seit 1. Juni 2016), § 3
(`LSB40018539`, seit 1. Juni 2016), § 5 (`LSB40015870`, seit 1. Jänner 2014), § 11 (`LSB40003964`, seit 1. Juni 2002), § 13 (`LSB40021763`, seit 23. November 2018). Die
Vorfassung des § 3 (bis 31. Mai 2016) ist gelesen, aber nicht modelliert (sie enthält nur die Ausschlüsse bei anhängigem
Verfahren und nach drei Jahren), die übrigen Vorfassungen sind nicht gelesen. Für Tage davor antworten die Funktionen mit Stichtag `offen`. Quelle: Rechtsinformationssystem des Bundes (RIS) bzw. Landesrecht Salzburg, CC BY 4.0.

**Kein Höchstbetrag im Gesetz.** Die Höchstleistung setzen die Richtlinien der Kommission (§ 4 Z 2) fest. Das Modell hat deshalb
keine Grenze; die Höhe ist nicht modelliert.

**Zählweise (Annahmen).** Das Modell nimmt höchstens ein Verfahren je Schadensfall an; mehrere sind nicht eingebbar. Die Frist „drei Jahren ab Kenntnis des Schadens“ endet am Jahrestag des Kenntnistages (`Datum.plusJahre`).
Die Hemmung nach § 3 Abs 2 Z 2 Satz 2 („Die Zeit eines zivilgerichtlichen Schadenersatzverfahrens ist in diese Frist nicht
einzurechnen“) wird in ganzen Tagen gerechnet (Lesart; der Text nennt keine Einheit). Ob der Tag der Anhängigkeit und der Tag der
Beendigung mitzählen, sagt der Text nicht: Das Modell rechnet eine untere und eine obere Tageszahl (`hemmungsspanne`); dazwischen
steht `offen`. Die Zeit des Verfahrens zählt auch dann ganz, wenn es über das Ende der ungehemmten Frist hinaus dauert, denn die
Resttage laufen danach weiter. Ein Verfahren, das erst nach dem spätesten möglichen Fristende beginnt, hemmt nichts. Ob ein
Fristende auf einen Samstag, Sonntag oder Feiertag rückt, ist offen (`rechtzeitigMitOderOhneVerschiebung`, dazwischen `offen`).
Der Antrag ist rechtzeitig, wenn er bei der Geschäftsstelle (§ 6 Abs 3) einlangt (§ 3 Abs 2 Z 2 Satz 1); das Modell rechnet mit
dem Eingangstag.

## Geltungsbeginn

Das Gesetz tritt mit 1. Juni 2002 in Kraft (§ 13 Abs 1). Die Fassung der §§ 2 und 3 gilt laut RIS seit 1. Juni 2016, die des § 13
seit 23. November 2018, die des § 11 seit 1. Juni 2002. Davor antworten die Funktionen mit Stichtag `offen`. Übergangsregeln: § 13
Abs 3 bestimmt den Schadenstag (`schadenNachStichtag`), § 13 Abs 2 nur die vorläufigen Richtlinien (ohne Belang für die
Entscheidung). Gelesen: § 13 samt Anmerkungen (ein § 14 steht nicht in der Gesamtfassung).

**Frühjahr 2020 (Lesart).** Ob die Nichteinrechnung vom 22. März bis 30. April 2020 (§ 2 Abs 1 Z 1 COVID-19-VwBG, § 2
1. COVID-19-JuBG) für diesen Antrag gilt, ist offen: Die Kommission entscheidet ohne Rechtsanspruch, § 5 Abs 2 nennt das AVG nur
für die Rückerstattung. Berührt die Frist den Zeitraum, antwortet das Modell bis zum so verlängerten Ende `offen`, danach wie
ohne das Gesetz (`fristende2020`).

## Überweisung und Bericht

§ 2 Abs 2: Die Träger überweisen die eingehobenen Beträge „bis spätestens zum 30. Mai des jeweiligen Folgejahres“; ab diesem Tag
sind Verzugszinsen von 4 % zu entrichten (die Tageszählung der Zinsen nennt der Text nicht, die Zinsen werden nicht gerechnet).
§ 11 Abs 2: Der Fonds berichtet „bis spätestens sechs Monate nach dem Ablauf eines Kalenderjahres“.

**Überweisungs- und Berichtsfristen im Frühjahr 2020.** Das sind Fälligkeiten aus dem materiellen Recht zwischen Trägern, Fonds und
Landesregierung, keine Fristen in einem Verfahren vor Behörde oder Gericht: Die COVID-19-Regeln zu Verfahrensfristen sind darauf
nicht angewendet.

## Rechtsprechung

Suche nach dem Titel ‚Salzburger Patientinnen- und Patientenentschädigungs-Gesetz‘ im RIS ergab keinen Rechtssatz (Stand 29. Dezember
2026). Auch die Suche mit den Wörtern ‚PatientInnenentschädigungsfonds‘ und ‚Patientenentschädigungsfonds‘ fand keine Entscheidung zu diesem
Gesetz. Die Ergebnisse des Modells sind nicht an einer Entscheidung geprüft.

## Befunde

* **Das Verfahren sperrt den Antrag, es hemmt nicht nur die Frist** (`zivilverfahrenFrei`, `sperre_schlaegt_frist`): Z 1 verbietet die
  Antragstellung während eines anhängigen Zivilverfahrens; Z 2 verlängert die Frist um die Zeit des Verfahrens. Beides sind zwei
  Regeln, und die Sperre schlägt die Frist.
* **Ein Verfahren verkürzt die Frist nie** (`verfahren_schadet_nie`): Was ohne Verfahren rechtzeitig ist, ist es mit Verfahren auch.
* **Lesart: Die Hemmung wird in Tagen gerechnet** (`hemmungsspanne`): Mit einem Verfahren vom 1. Jänner 2021 bis 1. Jänner 2022
  ist für Kenntnis am 15. Juni 2020 der 13. Juni 2024 sicher rechtzeitig und der 18. Juni 2024 verspätet; ohne Verfahren endet die
  Frist am 15. Juni 2023.

## Nicht modelliert

* § 1: Ziel, Fondsgründung, Rechtsform, Name des Fonds (Abs 2); kein Rechtsanspruch nach Abs 3 ist eine Aussage über die Zuerkennung, kein Tatbestand.
* § 2 Abs 1, 3: Zusammensetzung der Fondsmittel, Unterlagen für die Nachprüfung; die Verzugszinsen von 4 % (Abs 2 Satz 2) sind nicht gerechnet, weil der Text keine Tageszählung nennt.
* § 4: Richtlinien der Kommission (Voraussetzungen, Höchstausmaß, Verfahren).
* § 5 Abs 2: Bescheid über die Rückerstattung nach AVG; Abs 3: außergewöhnliche soziale Härte. Die Höhe der Rückerstattung nach Abs 1 ist als Minimum in `rueckzahlungCent` gerechnet (Lesart).
* § 5 Abs 4: Verständigung des Fonds durch die Rechtsträger.
* § 6: Organe, Geheimhaltung, Geschäftsstelle.
* § 7: Zusammensetzung der Kommission.
* § 8: Aufgaben und Geschäftsgang der Kommission.
* § 9: Aufgaben des Vorsitzes, Prüfung der Begehren.
* § 10: Mitwirkungspflicht der Krankenanstalten (Auskünfte, Unterlagen, kostenlos).
* § 12: Abgabenbefreiung.
* § 11 Abs 1: Aufsicht, Einsicht und Auskünfte.
* § 13 Abs 1: Inkrafttreten 1. Juni 2002, Vorbestellung der Mitglieder.
* § 13 Abs 2: vorläufige Richtlinien der Patientenvertretung.
* § 13 Abs 4: Verfassungsbestimmung zu § 7 Abs 4 und 5 (Gesetz 2011).
* § 13 Abs 5: Inkrafttreten § 5 Abs 2 (1. Jänner 2014) und § 13 Abs 6 f (Novellen).


## Stellen ohne Rechenregel

@nicht-modelliert 20000195/p13@LSB40021763/abs1: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20000195/p13@LSB40021763/abs2: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20000195/p13@LSB40021763/abs4: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20000195/p13@LSB40021763/abs5: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20000195/p13@LSB40021763/abs6: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20000195/p13@LSB40021763/abs7: Übergangs- und Schlussregel, nicht gerechnet
@nicht-modelliert 20000195/p2@LSB40018538/abs1: Beiträge und Mittel: gerechnet wird die Frist des Abs 2
@nicht-modelliert 20000195/p2@LSB40018538/abs3: Beiträge und Mittel: gerechnet wird die Frist des Abs 2
@nicht-modelliert 20000195/p3@LSB40018539/abs1: Zuständigkeit: gerechnet wird Abs 2
@nicht-modelliert 20000195/p5@LSB40015870/abs1: Verfahren der Kommission
@nicht-modelliert 20000195/p5@LSB40015870/abs2: Verfahren der Kommission
@nicht-modelliert 20000195/p5@LSB40015870/abs3: Verfahren der Kommission
-/

-- Modultabelle: §§ 2, 3, 11, 13 Abs 3 Salzburger PatientInnenentschädigungsgesetz (Entschädigung, Sperre, Frist mit Hemmung, Schadenstag, Fristen des Fonds) | `verfahren_schadet_nie`

namespace AustrianLawLean.SbgPatEG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassung des § 3 gilt ab dem 1. Juni 2016 (`LSB40018539`); davor `offen`. -/
def fassungStichtag : Datum := ⟨2016, 6, 1⟩

/-- Die Fassung des § 13 gilt ab dem 23. November 2018 (`LSB40021763`). -/
def fassungStichtag13 : Datum := ⟨2018, 11, 23⟩

/-- Träger der Krankenanstalt (§ 1 Abs 1: ‚öffentlichen oder privaten gemeinnützigen Krankenanstalten‘). Tatsache. -/
inductive Traeger where
  | oeffentlich
  | privatGemeinnuetzig
  | privatAndere
  deriving DecidableEq, Repr

/-- Die Krankenanstalt ist öffentlich oder privat gemeinnützig. Bei `privatAndere`: `nein`. -/
def traegerTatbestand (t : Traeger) : Wertung :=
  match t with
  | .privatAndere => .nein
  | _ => .ja

/-- § 1 Abs 1 und § 3 Abs 1: Der Schaden ist in der Krankenanstalt entstanden (`inAnstaltEntstanden`, § 1 Abs 1: ‚in … Krankenanstalten
entstanden‘), und entweder ist die Haftung des Rechtsträgers nicht eindeutig gegeben (Z 1) oder sie ist nicht gegeben bei einer
seltenen, schwerwiegenden Komplikation mit erheblicher Schädigung (Z 2). Wertungen als Eingaben. Vor dem 1. Juni 2016 `offen`.
Stelle: § 3 Abs 1.
@key 20000195/p3@LSB40018539/abs1 -/
def voraussetzung (stichtag : Datum) (t : Traeger)
    (inAnstaltEntstanden haftungUnklar haftungNichtGegeben seltenSchwerErheblich : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else Wertung.und (Wertung.und (traegerTatbestand t) inAnstaltEntstanden)
    (Wertung.oder haftungUnklar (Wertung.und haftungNichtGegeben seltenSchwerErheblich))

/-- Ein Zivilgerichtsverfahren zum selben Schadensfall. `von`: Tag der Anhängigkeit; `bis`: Tag der Beendigung, `none`: noch
anhängig. -/
structure Verfahren where
  /-- Tag der Anhängigkeit (Klage). -/
  von : Datum
  /-- Tag der Beendigung; `none`: noch nicht beendet. -/
  bis : Option Datum

/-- Ist das Verfahren am `tag` anhängig? `nein` vor `von` und nach `bis`, `ja` dazwischen; am Tag der Anhängigkeit und am Tag der
Beendigung `offen`, weil der Text die Randtage nicht nennt. -/
def Verfahren.anhaengigAm (v : Verfahren) (tag : Datum) : Wertung :=
  if v.bis.any (Datum.lt · v.von) then .offen
  else if Datum.lt tag v.von then .nein
  else if Datum.le tag v.von then .offen
  else match v.bis with
    | none => .ja
    | some b => if Datum.lt tag b then .ja else if Datum.le tag b then .offen else .nein

/-- § 3 Abs 2 Z 1: Begehren können nicht gestellt werden während eines anhängigen zivilgerichtlichen Schadenersatzverfahrens
zum selben Schadensfall. `ja`: der Eingang fällt in keine Anhängigkeit. `nein`: er fällt in das Verfahren. Am ersten und letzten
Tag des Verfahrens `offen`. Ohne Verfahren (`none`) `ja`. Vor dem 1. Juni 2016 `offen`.
Stelle: § 3 Abs 2.
@key 20000195/p3@LSB40018539/abs2/satz1 @key 20000195/p3@LSB40018539/abs2/z1 -/
def zivilverfahrenFrei (stichtag : Datum) (verfahren : Option Verfahren) (eingang : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else match verfahren with
    | none => .ja
    | some v => Wertung.nicht (v.anhaengigAm eingang)

/-- Das spätest mögliche Ende bei Anwendung der Nichteinrechnung im Frühjahr 2020 (Lesart). -/
def fristende2020 (kenntnis ende : Datum) : Datum :=
  GrundverkehrFrist.verlaengertAntrag kenntnis ende

/-- Berührt die Frist vom Kenntnistag bis zum spätestens verschobenen Ende den Zeitraum vom 22. März bis 30. April 2020? -/
def beruehrtFrist2020 (kenntnis ende : Datum) : Bool :=
  GrundverkehrFrist.beruehrt2020 kenntnis (GrundverkehrFrist.spaetestesEnde ende)

/-- Ist der Eingang in der Frist mit dem rechnerischen Ende `ende`? Ein Ende am freien Tag rückt vielleicht (`offen`); im Frühjahr
2020 bleibt es bis zum verlängerten Ende `offen`. -/
def bisEnde (kenntnis ende eingang : Datum) (doppelt : Nat := 0) : Wertung :=
  GrundverkehrFrist.offenBis (Fristende.rechtzeitigMitOderOhneVerschiebung ende eingang) (beruehrtFrist2020 kenntnis ende)
    (GrundverkehrFrist.endeMitOderOhne (Datum.ofTag ((fristende2020 kenntnis ende).toTag - doppelt))) eingang

/-- Die Tage vom 22. März bis 30. April 2020, an denen auch das Verfahren lief: Sie sind schon mit der Verfahrenszeit nicht
eingerechnet und dürfen nicht ein zweites Mal dazukommen. -/
def doppelt2020 (kenntnis : Datum) (v : Verfahren) : Nat :=
  match v.bis with
  | none => 0
  | some b =>
    let von := if Datum.lt kenntnis v.von then v.von.toTag else kenntnis.toTag + 1
    let lo := max von GrundverkehrFrist.covidBeginn.toTag
    let hi := min b.toTag GrundverkehrFrist.covidEnde.toTag
    if lo ≤ hi then hi - lo + 1 else 0

/-- Der späteste Tag, an dem die ungehemmte Frist noch enden könnte (Verschiebung, Frühjahr 2020). -/
def spaetestesFristende (kenntnis : Datum) : Datum :=
  let j := kenntnis.plusJahre 3
  if beruehrtFrist2020 kenntnis j then GrundverkehrFrist.spaetestesEnde (fristende2020 kenntnis j)
  else GrundverkehrFrist.spaetestesEnde j

/-- Die Tage des Verfahrens, die nicht in die Frist zählen (§ 3 Abs 2 Z 2 letzter Satz), als untere und obere Zahl: die Randtage
zählen oder zählen nicht. Gezählt wird ab dem späteren von Kenntnistag und Anhängigkeit bis zur Beendigung, auch über den Jahrestag
hinaus. Beginnt das Verfahren erst nach `spaetestesFristende`, ist beides 0, beginnt es zwischen Jahrestag und diesem Tag, ist die
untere Zahl 0. `none`: noch anhängig oder ein Datum vor 2000. -/
def hemmungsspanne (kenntnis : Datum) (v : Verfahren) : Option (Nat × Nat) :=
  match v.bis with
  | none => none
  | some b =>
    if Datum.lt kenntnis ⟨2000, 1, 1⟩ || Datum.lt v.von ⟨2000, 1, 1⟩ || Datum.lt b v.von then none else
    if Datum.lt (spaetestesFristende kenntnis) v.von then some (0, 0) else
    let start := max kenntnis.toTag v.von.toTag
    let tage := b.toTag - start
    let oben := if Datum.lt kenntnis v.von then tage + (if Datum.le v.von b then 1 else 0) else tage
    some (if Datum.lt (kenntnis.plusJahre 3) v.von then 0 else tage - 1, oben)

/-- § 3 Abs 2 Z 2: „nach Ablauf eines Zeitraums von drei Jahren ab Kenntnis des Schadens“, die Zeit eines Verfahrens nicht
eingerechnet. Die Hemmung verlängert nur: Ist der Eingang schon ohne Verfahren rechtzeitig, ist er es (`ja`). Sonst zählt das
Ende mit der unteren Tageszahl für `ja` und das mit der oberen für `nein`; dazwischen `offen`. Läuft das Verfahren noch, ist die
Zahl der Tage unbekannt (`offen`), außer es begann nach dem spätesten möglichen Fristende. Vor dem 1. Juni 2016 `offen`, ebenso bei einem Eingang vor der Kenntnis des Schadens.
Stelle: § 3 Abs 2.
@key 20000195/p3@LSB40018539/abs2/z2 -/
def fristZ2 (stichtag kenntnis eingang : Datum) (verfahren : Option Verfahren) : Wertung :=
  if Datum.lt stichtag fassungStichtag || Datum.lt eingang kenntnis then .offen
  else
    let j := kenntnis.plusJahre 3
    let ohne := bisEnde kenntnis j eingang
    match ohne with
    | .ja => .ja
    | _ => match verfahren with
      | none => ohne
      | some v => match hemmungsspanne kenntnis v with
        | none => if v.bis.isNone && Datum.lt (spaetestesFristende kenntnis) v.von then ohne else .offen
        | some (unten, oben) =>
          if bisEnde kenntnis (j.plusTage unten) eingang == .ja then .ja
          else if bisEnde kenntnis (j.plusTage oben) eingang (doppelt2020 kenntnis v) == .nein then .nein
          else .offen

/-- § 3 Abs 2 insgesamt: Z 1 und Z 2 müssen beide gelten (`und`). -/
def begehrenRechtzeitig (stichtag kenntnis eingang : Datum) (verfahren : Option Verfahren) : Wertung :=
  Wertung.und (zivilverfahrenFrei stichtag verfahren eingang) (fristZ2 stichtag kenntnis eingang verfahren)

/-- § 2 Abs 2: Die Beträge des Jahres `jahr` sind „bis spätestens zum 30. Mai des jeweiligen Folgejahres“ zu überweisen.
`ja` bis zum 30. Mai, `nein` nach dem auf einen Werktag verschobenen Tag, dazwischen `offen`. Vor dem 1. Juni 2016 `offen`.
@key 20000195/p2@LSB40018538/abs2 -/
def ueberweisungRechtzeitig (stichtag : Datum) (jahr : Nat) (ueberwiesen : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag || jahr < 2002 then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 5, 30⟩ ueberwiesen

/-- § 11 Abs 2: Der Bericht über das Jahr `jahr` ist „bis spätestens sechs Monate nach dem Ablauf eines Kalenderjahres“ zu
erstatten, also bis 30. Juni des Folgejahres (Lesart). Vor dem 1. Juni 2002 und für Jahre davor `offen`.
@key 20000195/p11@LSB40003964/t1 -/
def berichtRechtzeitig (stichtag : Datum) (jahr : Nat) (berichtet : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2002, 6, 1⟩ || jahr < 2002 then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 6, 30⟩ berichtet

/-- § 5 Abs 1: Die Rückerstattung ist höchstens der erhaltene Betrag und höchstens der zuerkannte oder geleistete Schadenersatz (Lesart: Minimum, Cent).
Stelle: § 5 Abs 1.
@key 20000195/p5@LSB40015870/abs4 -/
def rueckzahlungCent (erhaltenCent schadenersatzCent : Nat) : Nat := min erhaltenCent schadenersatzCent

/-- § 13 Abs 3: „Entschädigungsleistungen … dürfen nur für Schäden gewährt werden, die nach dem 31. Dezember 2000 eingetreten
sind.“ `ja` heißt: der Schadenstag steht der Gewährung nicht entgegen; `nein` heißt: am oder vor dem 31. Dezember 2000 eingetreten.
Vor dem 23. November 2018 (Fassung des § 13) `offen`.
@key 20000195/p13@LSB40021763/abs3 -/
def schadenNachStichtag (stichtag schaden : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag13 then .offen
  else if Datum.lt ⟨2000, 12, 31⟩ schaden then .ja else .nein

/-! ## Beispiele und Sätze -/

/-- Verfahren 1. Jänner 2021 bis 1. Jänner 2022: 364 bis 366 Tage, je nach Zählung der Randtage. -/
example : hemmungsspanne ⟨2020, 6, 15⟩ ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩ = some (364, 366) := by decide +kernel

/-- Mit dem Verfahren ist der 13. Juni 2024 (Donnerstag) sicher rechtzeitig, der 14. Juni offen, der 18. Juni verspätet. -/
example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2024, 6, 13⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) = .ja
    ∧ fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2024, 6, 14⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) = .offen
    ∧ fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2024, 6, 18⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) = .nein := by
  decide +kernel

/-- Ein Verfahren über das Jahrestagsende hinaus (1. Juni 2023 bis 1. Juni 2025): die 14 Resttage laufen danach, der 2. Juni
2025 ist rechtzeitig. -/
example : fristZ2 ⟨2026, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2025, 6, 2⟩ (some ⟨⟨2023, 6, 1⟩, some ⟨2025, 6, 1⟩⟩) = .ja
    ∧ fristZ2 ⟨2026, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2025, 6, 18⟩ (some ⟨⟨2023, 6, 1⟩, some ⟨2025, 6, 1⟩⟩) = .nein := by
  decide +kernel

/-- Ohne Verfahren endet die Frist am Jahrestag (15. Juni 2023, Donnerstag); am 16. Juni ist der Antrag verspätet. -/
example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 15⟩ none = .ja
    ∧ fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 16⟩ none = .nein := by decide +kernel

/-- Ein Verfahren, das erst nach Ablauf der Frist beginnt, hemmt nichts. -/
example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 7, 1⟩ (some ⟨⟨2024, 1, 1⟩, some ⟨2024, 1, 31⟩⟩) = .nein
    ∧ fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 7, 1⟩ (some ⟨⟨2024, 1, 1⟩, none⟩) = .nein := by decide +kernel

/-- Läuft ein Verfahren noch: bis zum Jahrestag `ja`, danach `offen`. -/
example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2021, 1, 4⟩ (some ⟨⟨2022, 1, 1⟩, none⟩) = .ja
    ∧ fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2024, 1, 1⟩ (some ⟨⟨2022, 1, 1⟩, none⟩) = .offen := by decide +kernel

/-- Frühjahr 2020: Kenntnis am 15. Juni 2005 war 2008 abgelaufen, ein Verfahren 2006 ändert daran nichts. -/
example : fristZ2 ⟨2026, 12, 29⟩ ⟨2005, 6, 15⟩ ⟨2026, 6, 15⟩ (some ⟨⟨2006, 1, 9⟩, some ⟨2006, 1, 31⟩⟩) = .nein := by
  decide +kernel

/-- Frühjahr 2020: Kenntnis am 10. April 2018 ergibt das Ende 10. April 2021, mit der Nichteinrechnung bis in den Mai 2021
`offen`, 2026 `nein`. -/
example : fristZ2 ⟨2026, 12, 29⟩ ⟨2018, 4, 10⟩ ⟨2021, 4, 9⟩ none = .ja
    ∧ fristZ2 ⟨2026, 12, 29⟩ ⟨2018, 4, 10⟩ ⟨2021, 5, 10⟩ none = .offen
    ∧ fristZ2 ⟨2026, 12, 29⟩ ⟨2018, 4, 10⟩ ⟨2026, 12, 29⟩ none = .nein := by decide +kernel

/-- Die Sperre des Z 1 mit den Randtagen. -/
example : zivilverfahrenFrei ⟨2024, 1, 1⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) ⟨2021, 6, 1⟩ = .nein
    ∧ zivilverfahrenFrei ⟨2024, 1, 1⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) ⟨2022, 1, 1⟩ = .offen
    ∧ zivilverfahrenFrei ⟨2024, 1, 1⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) ⟨2022, 1, 2⟩ = .ja
    ∧ zivilverfahrenFrei ⟨2016, 5, 31⟩ none ⟨2016, 5, 31⟩ = .offen := by decide +kernel

/-- Der Schadenstag: 31. Dezember 2000 ist nicht danach, 1. Jänner 2001 schon. -/
example : schadenNachStichtag ⟨2024, 1, 1⟩ ⟨2000, 12, 31⟩ = .nein
    ∧ schadenNachStichtag ⟨2024, 1, 1⟩ ⟨2001, 1, 1⟩ = .ja
    ∧ schadenNachStichtag ⟨2018, 1, 1⟩ ⟨2001, 1, 1⟩ = .offen := by decide +kernel

/-- Ohne Schaden in der Anstalt keine Entschädigung, auch bei unklarer Haftung. -/
example : voraussetzung ⟨2024, 1, 1⟩ .oeffentlich .nein .ja .ja .ja = .nein
    ∧ voraussetzung ⟨2024, 1, 1⟩ .oeffentlich .ja .ja .nein .nein = .ja := by decide +kernel

/-- § 2 Abs 2: Beträge für 2025 bis 30. Mai 2026 (Samstag); am Montag, 1. Juni, offen. -/
example : ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2025 ⟨2026, 5, 30⟩ = .ja
    ∧ ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2025 ⟨2026, 6, 1⟩ = .offen
    ∧ ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2025 ⟨2026, 6, 2⟩ = .nein := by decide +kernel

/-- § 11 Abs 2: Bericht über 2025 bis 30. Juni 2026. -/
example : berichtRechtzeitig ⟨2026, 12, 29⟩ 2025 ⟨2026, 6, 30⟩ = .ja
    ∧ berichtRechtzeitig ⟨2026, 12, 29⟩ 2025 ⟨2026, 7, 1⟩ = .nein
    ∧ berichtRechtzeitig ⟨2026, 12, 29⟩ 1990 ⟨1991, 6, 30⟩ = .offen := by decide +kernel

/-- Antrag vor Kenntnis des Schadens: nicht entschieden. -/
example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2020, 6, 14⟩ none = .offen := by decide +kernel

/-- Was ohne Verfahren rechtzeitig ist, ist es mit jedem Verfahren auch: die Hemmung verlängert nur. -/
theorem verfahren_schadet_nie (s k e : Datum) (v : Option Verfahren) (h : fristZ2 s k e none = .ja) :
    fristZ2 s k e v = .ja := by
  unfold fristZ2 at h ⊢
  cases hs : (Datum.lt s fassungStichtag || Datum.lt e k)
  · cases ho : bisEnde k (k.plusJahre 3) e <;> simp_all
  · simp_all

example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 15⟩ (some ⟨⟨2021, 1, 1⟩, none⟩) = .ja :=
  verfahren_schadet_nie _ _ _ _ (by decide +kernel)

/-- Ein Begehren strikt während eines Verfahrens ist ausgeschlossen (Z 1), auch wenn die Frist des Z 2 gewahrt ist. -/
theorem sperre_schlaegt_frist (s kenntnis eingang : Datum) (v : Verfahren) (hs : Datum.lt s fassungStichtag = false)
    (h : v.anhaengigAm eingang = .ja) :
    begehrenRechtzeitig s kenntnis eingang (some v) = .nein := by
  unfold begehrenRechtzeitig zivilverfahrenFrei
  simp [hs, h, Wertung.nicht, Wertung.und]

example : begehrenRechtzeitig ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 1, 2⟩ (some ⟨⟨2021, 1, 1⟩, none⟩) = .nein :=
  sperre_schlaegt_frist _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- Das Verfahren deckt den 22. März bis 30. April 2020: die Tage zählen nur einmal, das Ende ist spätestens der 4. April 2022. -/
example : fristZ2 ⟨2026, 12, 29⟩ ⟨2019, 1, 1⟩ ⟨2022, 4, 11⟩ (some ⟨⟨2020, 3, 1⟩, some ⟨2020, 6, 1⟩⟩) = .nein
    ∧ fristZ2 ⟨2026, 12, 29⟩ ⟨2019, 6, 3⟩ ⟨2023, 6, 20⟩ (some ⟨⟨2020, 1, 7⟩, some ⟨2020, 12, 31⟩⟩) = .nein := by
  decide +kernel

/-- Ein Verfahrensende vor seinem Beginn ist keine Tatsache, die etwas entscheidet. -/
example : zivilverfahrenFrei ⟨2024, 12, 1⟩ (some ⟨⟨2024, 6, 1⟩, some ⟨2024, 2, 1⟩⟩) ⟨2024, 3, 1⟩ = .offen := by
  decide +kernel

end AustrianLawLean.SbgPatEG.Entschaedigung
