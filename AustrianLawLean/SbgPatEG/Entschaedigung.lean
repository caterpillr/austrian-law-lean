import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger PatientInnenentschädigungsgesetz: Entschädigung, Sperre, Frist mit Hemmung, Schadenstag (§§ 3, 13 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20000195`): § 3 (`LSB40018539`, seit 1. Juni 2016), § 13
(`LSB40021763`, seit 23. November 2018). Die Vorfassungen (die Vorfassungen bis 31. Mai 2016 und davor) sind nicht gelesen; für Tage davor
antwortet jede Funktion `offen`. Quelle: Rechtsinformationssystem des Bundes (RIS) bzw. Landesrecht Salzburg, CC BY 4.0.

**Kein Höchstbetrag im Gesetz.** Die Höchstleistung setzen die Richtlinien der Kommission (§ 4 Z 2) fest. Das Modell hat deshalb
keine Grenze; die Höhe ist nicht modelliert.

**Zählweise (Annahmen).** Die Frist „drei Jahren ab Kenntnis des Schadens“ endet am Jahrestag des Kenntnistages (`Datum.plusJahre`).
Die Hemmung nach § 3 Abs 2 Z 2 Satz 2 („Die Zeit eines zivilgerichtlichen Schadenersatzverfahrens ist in diese Frist nicht
einzurechnen“) wird als Zahl ganzer Tage gerechnet: vom Tag der Anhängigkeit bis zum Tag der Beendigung, nur soweit er nach dem
Kenntnistag liegt. Der Tag der Anhängigkeit zählt mit, der Tag der Beendigung nicht. Das Gesetz sagt nicht, ob die Hemmung in Tagen
oder in Monaten gilt; Tage sind eine Lesart. Ob ein Fristende auf einen Samstag, Sonntag oder Feiertag rückt, ist offen
(`rechtzeitigMitOderOhneVerschiebung`, dazwischen `offen`). Der Antrag ist rechtzeitig, wenn er bei der Geschäftsstelle (§ 6 Abs 3)
einlangt (§ 3 Abs 2 Z 2 Satz 2); das Modell rechnet mit dem Eingangstag.

## Geltungsbeginn

Das Gesetz tritt mit 1. Juni 2002 in Kraft (§ 13 Abs 1). Die Fassung des § 3 gilt laut RIS seit 1. Juni 2016 (`LSB40018539`), die des § 13
seit 23. November 2018 (`LSB40021763`); die Vorfassungen sind nicht gelesen. Davor antworten die Funktionen mit Stichtag `offen`. Übergangsregeln: § 13 Abs 3
bestimmt den Schadenstag (`schadenNachStichtag`), § 13 Abs 2 nur die vorläufigen Richtlinien vor dem Inkrafttreten der Richtlinien (ohne Belang
für die Entscheidung). Gelesen: § 13 samt Anmerkungen (ein § 14 gibt es in diesem Gesetz nicht).

**Zählweise der Frist in Zeiten von COVID-19.** Eine Frist, die zwischen 22. März und 30. April 2020 lief, ist `offen`, bis die Hemmung gelesen
ist (`covidBetroffen`, `beruehrtCovidFenster`). Mit einem Verfahren gilt das für jede Frist, die am 30. April 2020 schon lief.

Die Funktionen antworten ab dem 1. Juni 2016 (`fassungStichtag`), die zu § 13 Abs 3 ab dem 23. November 2018 (`fassungStichtag13`).

## Rechtsprechung

Suche nach dem Titel ‚Salzburger Patientinnen- und Patientenentschädigungs-Gesetz‘ im RIS ergab keinen Rechtssatz (Stand 29. Dezember
2026). Die Ergebnisse des Modells sind nicht an einer Entscheidung geprüft.

## Befunde

* **Das Verfahren sperrt den Antrag, es hemmt nicht nur die Frist** (`zivilverfahrenFrei`, `sperre_schlaegt_frist`): Z 1 verbietet die
  Antragstellung während eines anhängigen Zivilverfahrens; Z 2 verlängert die Frist um die Zeit des Verfahrens. Beides sind zwei
  Regeln, und die Sperre schlägt die Frist.
* **Lesart: Die Hemmung verlängert die Frist um Tage, nicht um Jahre** (`fristZ2`): Mit einem Verfahren von 365 Tagen endet die Frist für
  Kenntnis am 15. Juni 2020 am 14. Juni 2024, ohne Verfahren am 15. Juni 2023. Ein Antrag am 14. Juni 2024 ist so nur mit Verfahren rechtzeitig.

## Nicht modelliert

* § 1: Ziel, Fondsgründung, Rechtsform, Name des Fonds (Abs 2); kein Rechtsanspruch nach Abs 3 ist eine Aussage über die Zuerkennung, kein Tatbestand.
* § 2: Fondsmittel, Überweisung der Beträge durch die Krankenanstalten bis 30. Mai und Verzugszinsen von 4 % (Abs 2): Pflichten der Träger, nicht des Anspruchs.
* § 4: Richtlinien der Kommission (Voraussetzungen, Höchstausmaß, Verfahren).
* § 5 Abs 2: Bescheid über die Rückerstattung nach AVG; Abs 3: außergewöhnliche soziale Härte. Die Höhe der Rückerstattung nach Abs 1 ist als Minimum in `rueckzahlungCent` gerechnet (Lesart).
* § 6: Entscheidung über das Ansuchen und Verschwiegenheit (Kommission); Wortlaut ohne Frist.
* § 7: Zusammensetzung der Kommission, Ärztekammer-Vorschlag und Ersatzfristen (Abs 1a).
* § 8: Aufgaben und Geschäftsgang der Kommission (Beschlussfähigkeit, Stimmenmehrheit, Vorsitz-Stimme).
* § 9: Aufgaben des Vorsitzes, Prüfung der Begehren, Beschaffung der Unterlagen.
* § 10: Mitwirkungspflicht der Krankenanstalten (Auskünfte, Unterlagen, kostenlos).
* § 11: Aufsicht der Landesregierung und jährlicher Bericht (sechs Monate).
* § 13 Abs 1: Inkrafttreten 1. Juni 2002, Vorbestellung der Mitglieder.
* § 13 Abs 2: vorläufige Richtlinien der Patientenvertretung.
* § 13 Abs 4: Verfassungsbestimmung zu § 7 Abs 4 und 5 (Gesetz 2011).
* § 13 Abs 5: Inkrafttreten § 5 Abs 2 (1. Jänner 2014) und § 13 Abs 6 f (Novellen).

-/

-- Modultabelle: §§ 3, 13 Abs 3 Salzburger PatientInnenentschädigungsgesetz (Entschädigung, Sperre, Frist mit Hemmung, Schadenstag) | `sperre_schlaegt_frist`

namespace AustrianLawLean.SbgPatEG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassung des § 3 gilt ab dem 1. Juni 2016 (`LSB40018539`); davor `offen`. -/
def fassungStichtag : Datum := ⟨2016, 6, 1⟩

/-- Die Fassung des § 13 gilt ab dem 23. November 2018 (`LSB40021763`). -/
def fassungStichtag13 : Datum := ⟨2018, 11, 23⟩

/-- Die Zeit 22. März bis 30. April 2020 (COVID-19-Hemmung, COVID-19-VwBG §§ 1, 2, 6): Ob sie für diese Frist gilt, ist nicht gelesen.
Berührt die Frist diesen Zeitraum, antwortet das Modell `offen`. `von`, `bis`: Anfang und Ende der Frist. -/
def beruehrtCovidFenster (von bis : Datum) : Bool :=
  Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ bis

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

/-- § 3 Abs 1: Schaden durch Behandlung in einer Krankenanstalt und entweder Haftung nicht eindeutig gegeben (Z 1) oder Haftung
nicht gegeben bei einer seltenen, schwerwiegenden Komplikation mit erheblicher Schädigung (Z 2). Wertungen als Eingaben. Vor dem
1. Juni 2016 `offen`.
Stelle: § 3 Abs 1. -/
def voraussetzung (stichtag : Datum) (t : Traeger) (haftungUnklar haftungNichtGegeben seltenSchwerErheblich : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else Wertung.und (traegerTatbestand t)
    (Wertung.oder haftungUnklar (Wertung.und haftungNichtGegeben seltenSchwerErheblich))

/-- Ein Zivilgerichtsverfahren zum selben Schadensfall. `von`: Tag der Anhängigkeit (zählt mit); `bis`: Tag der Beendigung (zählt
nicht mit), `none`: noch anhängig. Annahme für die Zählung, der Text sagt es nicht. -/
structure Verfahren where
  /-- Tag der Anhängigkeit (Klage). -/
  von : Datum
  /-- Tag der Beendigung; `none`: noch nicht beendet. -/
  bis : Option Datum

/-- Ist das Verfahren am `tag` anhängig? Ab `von` (mit), bis `bis` (ohne); ohne Ende immer. -/
def Verfahren.anhaengigAm (v : Verfahren) (tag : Datum) : Bool :=
  !(Datum.lt tag v.von) && (match v.bis with
    | none => true
    | some b => Datum.lt tag b)

/-- Die Zeit des Verfahrens in ganzen Tagen, soweit sie in den Fristlauf fällt (§ 3 Abs 2 Z 2 Satz 2): Anfang ist der spätere von
Kenntnistag und Anhängigkeit, Ende der frühere von Beendigung und Jahrestag des Kenntnistages (ein Verfahren nach dem Fristende hemmt
nichts). Vor dem 1. Jänner 2000 `none`, weil `Datum.toTag` dort nicht gezählt wird; `none` auch, solange das Verfahren läuft.
Lesart (Tage, nicht Monate). -/
def hemmungstage (kenntnis : Datum) (v : Verfahren) : Option Nat :=
  match v.bis with
  | none => none
  | some b =>
    if Datum.lt kenntnis ⟨2000, 1, 1⟩ || Datum.lt v.von ⟨2000, 1, 1⟩ then none else
    let start := max kenntnis.toTag v.von.toTag
    let ende := min b.toTag (kenntnis.plusJahre 3).toTag
    some (ende - start)

/-- § 3 Abs 2 Z 1: Begehren können nicht gestellt werden während eines anhängigen zivilgerichtlichen Schadenersatzverfahrens
zum selben Schadensfall. `ja`: der Eingang fällt in keine Anhängigkeit. `nein`: der Eingang fällt in das Verfahren. Ohne
Verfahren (`none`) `ja`. Vor dem 1. Juni 2016 `offen`.
Stelle: § 3 Abs 2. -/
def zivilverfahrenFrei (stichtag : Datum) (verfahren : Option Verfahren) (eingang : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else match verfahren with
    | none => .ja
    | some v => if v.anhaengigAm eingang then .nein else .ja

/-- Ob die Frist in die COVID-Zeit fällt, sodass das Modell `offen` sagt: ohne Verfahren die Frist selbst, mit Verfahren ab dem
Kenntnistag bis zum 30. April 2020 (die Hemmungstage sind dann nicht gelesen). -/
def covidBetroffen (kenntnis : Datum) (verfahren : Option Verfahren) : Bool :=
  match verfahren with
  | none => beruehrtCovidFenster kenntnis (kenntnis.plusJahre 3)
  | some _ => Datum.le kenntnis ⟨2020, 4, 30⟩

/-- § 3 Abs 2 Z 2: „nach Ablauf eines Zeitraums von drei Jahren ab Kenntnis des Schadens“, die Zeit eines Verfahrens nicht
eingerechnet. Das Ende ist der Jahrestag des Kenntnistages, plus die Hemmungstage. Ohne Verfahren gilt nur die Frist. Ist das
Verfahren noch nicht beendet (`hemmungstage` = `none`), `offen`. Sonst `ja` bis zum rechnerischen Ende, `nein` nach dem
verschobenen, dazwischen `offen` (Lesart über `rechtzeitigMitOderOhneVerschiebung`).
Stelle: § 3 Abs 2. -/
def fristZ2 (stichtag kenntnis eingang : Datum) (verfahren : Option Verfahren) : Wertung :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if covidBetroffen kenntnis verfahren then
    (if Datum.le eingang (kenntnis.plusJahre 3) then .ja else .offen)
  else match verfahren with
    | none => Fristende.rechtzeitigMitOderOhneVerschiebung (kenntnis.plusJahre 3) eingang
    | some v => match hemmungstage kenntnis v with
      | none => .offen
      | some h => Fristende.rechtzeitigMitOderOhneVerschiebung ((kenntnis.plusJahre 3).plusTage h) eingang

/-- § 3 Abs 2 insgesamt: Z 1 und Z 2 müssen beide gelten (`und`). -/
def begehrenRechtzeitig (stichtag kenntnis eingang : Datum) (verfahren : Option Verfahren) : Wertung :=
  Wertung.und (zivilverfahrenFrei stichtag verfahren eingang) (fristZ2 stichtag kenntnis eingang verfahren)

/-- § 5 Abs 1: Die Rückerstattung ist höchstens der erhaltene Betrag und höchstens der zuerkannte oder geleistete Schadenersatz (Lesart: Minimum, Cent).
Stelle: § 5 Abs 1. -/
def rueckzahlungCent (erhaltenCent schadenersatzCent : Nat) : Nat := min erhaltenCent schadenersatzCent

/-- § 13 Abs 3: „Entschädigungsleistungen … dürfen nur für Schäden gewährt werden, die nach dem 31. Dezember 2000 eingetreten
sind.“ `ja` heißt: der Schadenstag steht der Gewährung nicht entgegen; `nein` heißt: am oder vor dem 31. Dezember 2000 eingetreten.
Vor dem 23. November 2018 (Fassung des § 13) `offen`. -/
def schadenNachStichtag (stichtag schaden : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag13 then .offen
  else if Datum.lt ⟨2000, 12, 31⟩ schaden then .ja else .nein

/-! ## Beispiele und Sätze -/

/-- Ein Verfahren vom 1. Jänner 2021 bis 1. Jänner 2022 (365 Tage) verlängert die Frist für Kenntnis am 15. Juni 2020 um 365 Tage:
das Ende ist der 14. Juni 2024 (Freitag). -/
example : (hemmungstage ⟨2020, 6, 15⟩ ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) = some 365 := by decide +kernel

example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2024, 6, 14⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) = .ja := by decide +kernel

example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2024, 6, 15⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) = .nein := by decide +kernel

/-- Ohne Verfahren endet die Frist am Jahrestag (15. Juni 2023, Donnerstag); am 16. Juni ist der Antrag verspätet. -/
example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 15⟩ none = .ja := by decide +kernel

example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 6, 16⟩ none = .nein := by decide +kernel

/-- Die Sperre des Z 1: Ein Antrag während des Verfahrens ist nicht zulässig, auch wenn die Frist noch läuft. -/
example : zivilverfahrenFrei ⟨2024, 1, 1⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) ⟨2021, 6, 1⟩ = .nein := by decide +kernel

example : zivilverfahrenFrei ⟨2024, 1, 1⟩ (some ⟨⟨2021, 1, 1⟩, some ⟨2022, 1, 1⟩⟩) ⟨2022, 1, 1⟩ = .ja := by decide +kernel

/-- Ein Verfahren, das noch läuft, lässt die Frist offen (Ende der Hemmung unbekannt). -/
example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2024, 1, 1⟩ (some ⟨⟨2021, 1, 1⟩, none⟩) = .offen := by decide +kernel

/-- Der Schadenstag: 31. Dezember 2000 ist nicht danach, 1. Jänner 2001 schon. -/
example : schadenNachStichtag ⟨2024, 1, 1⟩ ⟨2000, 12, 31⟩ = .nein := by decide +kernel

example : schadenNachStichtag ⟨2024, 1, 1⟩ ⟨2001, 1, 1⟩ = .ja := by decide +kernel

example : schadenNachStichtag ⟨2018, 1, 1⟩ ⟨2001, 1, 1⟩ = .offen := by decide +kernel

/-- Vor dem 1. Juni 2016 antwortet das Modell nicht (`offen`), auch wenn Z 1 ein Verfahren nennt. -/
example : zivilverfahrenFrei ⟨2016, 5, 31⟩ none ⟨2016, 5, 31⟩ = .offen := by decide +kernel

/-- Ein Antrag während eines anhängigen Verfahrens ist ausgeschlossen (Z 1), und dieser Satz gilt unabhängig von der Frist. -/
theorem sperre_schlaegt_frist (s eingang : Datum) (v : Verfahren) (hs : Datum.lt s fassungStichtag = false)
    (h : v.anhaengigAm eingang = true) :
    zivilverfahrenFrei s (some v) eingang = .nein := by
  unfold zivilverfahrenFrei
  simp [hs, h]

/-- Dieselbe Eingabe, zwei Ergebnisse: ein Antrag am 14. Juni 2024 ist mit dem Verfahren von 365 Tagen rechtzeitig, ohne Verfahren nicht. -/
example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2024, 6, 14⟩ none = .nein := by decide +kernel

/-- Ein Verfahren, das erst nach Ablauf der Frist beginnt, hemmt nichts: Kenntnis am 15. Juni 2020, Verfahren 1. bis 31. Jänner 2024, Antrag am 1. Juli 2023: nein. -/
example : fristZ2 ⟨2024, 1, 1⟩ ⟨2020, 6, 15⟩ ⟨2023, 7, 1⟩ (some ⟨⟨2024, 1, 1⟩, some ⟨2024, 1, 31⟩⟩) = .nein := by decide +kernel

end AustrianLawLean.SbgPatEG.Entschaedigung
