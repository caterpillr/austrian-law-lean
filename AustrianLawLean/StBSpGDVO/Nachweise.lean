import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Bergsportgesetz-Durchführungsverordnung: Mindestversicherungssumme und Nachweise bei Aufnahme der Tätigkeit (§§ 2, 42, 43, 45)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Stand 29. Dezember 2026 (Gesetzesnummer 20001769, Zitat „StBSpG-DVO“), in Kraft seit der
Kundmachung am 13. November 2023 (§ 45, `LST40031441`). Die Paragraphen dieses Moduls: § 2 (`LST40031398`), § 42 (`LST40031438`),
§ 43 (`LST40031439`). § 44 Abs 2 verweist auf Bundesrecht in festen Fassungen (BGBl. I Nr. 19/2021 und BGBl. II Nr. 90/2017); das
Modell übernimmt diese Verweise nicht.

Zitate (wörtlich):
* **§ 2**: „Die Mindestversicherungssumme für Bergführer- und Schiführerinnen/Berg- und Schiführer, […] wird mit 10 Millionen Euro je
  Schadensfall bestimmt.“
* **§ 42 Abs 1** (Eingang): „Der Anzeige einer Person eines anderen Bundeslandes oder eines anderen Staates, die zum ersten Mal in der
  Steiermark ihre/seine Tätigkeit als Berg- und Schiführerin/Berg- und Schiführer, Canyoningführerin/Canyoningführer oder
  Sportkletterlehrerin/Sportkletterlehrer aufnehmen will, sind folgende Nachweise anzuschließen:“ (Z 1 bis 6, darunter Z 6:
  „Nachweis über den Versicherungsschutz.“)
* **§ 42 Abs 2**: „Die Nachweise nach Abs. 1 müssen von einer einschlägigen Stelle, wie etwa einer Behörde des jeweiligen Landes oder
  dem Berufsverband, formell als gültig anerkannt worden sein.“
* **§ 42 Abs 4**: „Inhaberinnen/Inhaber eines gültigen Europäischen Berufsausweises unterliegen keiner Nachweispflicht.“
* **§ 42 Abs 5**: „Einer neuerlichen Anzeige sind die in Abs. 1 genannten erforderlichen Nachweise nur dann anzuschließen, wenn sich
  hinsichtlich der nachzuweisenden Umstände eine wesentliche Änderung ergeben hat. Jedenfalls nachzuweisen ist, dass eine
  entsprechende Haftpflichtversicherung besteht.“
* **§ 43 Abs 1** betrifft Bergwanderführerinnen und Bergwanderführer mit denselben sechs Nachweisen; die Absätze 2 bis 5 sind gleich
  gefasst (Wortlaut geprüft, nicht gesondert modelliert).

RIS-Judikatur: Keine eigene Abfrage; eine Suche nach dem Titel im Topic-Index ergab keinen Rechtssatz (Vwgh, Lvwg, Vfgh).

## Geltungsbeginn

Gelesen: § 45 (Inkrafttreten mit dem Tag der Kundmachung, 13. November 2023). Eine frühere Fassung gibt es nicht; vor diesem Tag
gibt `nachweisAm` `none`. Übergangsbestimmungen gibt es nicht.

## Annahmen und Lesarten

1. **Mindestversicherungssumme (§ 2)** ist eine Untergrenze „je Schadensfall“: eine Versicherung mit weniger ist nicht ausreichend.
   Die Summe ist in Cent als Eingabe, damit kein Euro-Betrag gerundet wird. Ob eine Versicherung die Summe „je Schadensfall“
   tatsächlich deckt (Jahreshöchstgrenze, Selbstbehalt), sagt der Text nicht; das Modell prüft nur die Summe.
2. **Europäischer Berufsausweis (§ 42 Abs 4)**: Der Text sagt, Inhaber eines gültigen Europäischen Berufsausweises „unterliegen keiner
   Nachweispflicht“. Ob die Haftpflicht nach
   Abs 5 Satz 2 („Jedenfalls nachzuweisen …“) trotzdem gilt, sagt er nicht. Das Modell gibt in diesem Fall `offen`, wenn die
   Versicherung fehlt; mit Versicherung ist es `keinePflicht`. Kein Satz entscheidet die offene Frage.
3. **Wesentliche Änderung (§ 42 Abs 5)** ist eine Wertung (Eingabe), keine Tatsache.
4. **Formelle Anerkennung (§ 42 Abs 2)** ist eine Wertung je Nachweis; das Modell fasst sie zu einer Eingabe zusammen.
   Das ist eine Vereinfachung: jede Anerkennung einzeln würde sich nicht anders verhalten, weil eine fehlende oder offene
   Anerkennung nur ein `offen` oder `unvollstaendig` ergibt.

## Nicht modelliert

* § 42 Abs 3 (Originale, Kopien, Beglaubigung, Übersetzungen): Form der Vorlage, keine Rechtsfolge außer dem Verlangen der Behörde.
* § 1 bis 41 außer den in `StBSpGDVO/Ausbildung.lean` modellierten §§ 7, 8 und 12 (Ausbildung, Prüfung, Lehrpläne, Anerkennung).
* §§ 42 Abs 1 Z 2 bis 5 als Ausweis des Berufsrechts im Herkunftsland: die Inhalte dieser Nachweise sind Fachfragen (Befähigung,
  Berufspraxis), nur das Vorliegen wird geprüft.
* § 44 Abs 1 (Verweise auf Landesrecht in der jeweils geltenden Fassung), § 45 (Inkrafttreten, nur als Geltungsbeginn).

## Sätze
-/

namespace AustrianLawLean.StBSpGDVO.Nachweise

open AustrianLawLean.Grundlagen

/-- Inkrafttreten am 13. November 2023 (§ 45). -/
def fassungAb : Datum := ⟨2023, 11, 13⟩

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 2: Mindestversicherungssumme je Schadensfall, 10 Millionen Euro in Cent. -/
def mindestversicherungssummeCent : Nat := 1000000000

/-- § 2 (Lesart, siehe Kopf Nr. 1): Die Versicherung erreicht die Mindestsumme, wenn ihre Summe in Cent nicht kleiner ist. -/
def summeAusreichend (summeCent : Nat) : Bool :=
  mindestversicherungssummeCent ≤ summeCent

/-- Die Nachweise, die § 42 Abs 1 verlangt, als Tatsachen (vorgelegt, ja oder nein) und eine Wertung (formell anerkannt). -/
structure Anzeige where
  /-- § 42 Abs 1 Eingang: Person aus einem anderen Bundesland oder Staat (sonst gilt § 42 nicht). -/
  anderesLandOderStaat : Bool
  /-- § 42 Abs 1 Eingang: erstmalige Aufnahme der Tätigkeit in der Steiermark. -/
  erstmalig : Bool
  /-- § 42 Abs 4: gültiger Europäischer Berufsausweis. -/
  europaeischerBerufsausweis : Bool
  /-- § 42 Abs 1 Z 1: Staatsangehörigkeit. -/
  staatsangehoerigkeit : Bool
  /-- § 42 Abs 1 Z 2: fachliche Befähigung. -/
  befaehigung : Bool
  /-- § 42 Abs 1 Z 3: Inhalt und Umfang der Ausbildungen und Prüfungen. -/
  ausbildungsnachweis : Bool
  /-- § 42 Abs 1 Z 4: rechtmäßige Niederlassung im Herkunftsstaat. -/
  niederlassung : Bool
  /-- § 42 Abs 1 Z 5: Berufspraxis. -/
  berufspraxis : Bool
  /-- § 42 Abs 1 Z 6 und Abs 5 Satz 2: Versicherungsschutz (Haftpflicht), „entsprechend“ im Sinne des § 2 (Mindestsumme; Eingabe ist
  die Tatsache, dass die Summe ausreicht, siehe `summeAusreichend`). -/
  versicherung : Bool
  /-- § 42 Abs 2: formelle Anerkennung der Nachweise (Wertung). -/
  anerkannt : Wertung
  /-- § 42 Abs 5 Satz 1: wesentliche Änderung bei einer neuerlichen Anzeige (Wertung). -/
  wesentlicheAenderung : Wertung

/-- Ergebnis der Nachweispflicht. -/
inductive Nachweis where
  /-- Die Nachweispflicht entfällt (§ 42 Abs 4, mit Versicherung). -/
  | keinePflicht
  /-- § 42 Abs 1 gilt nicht: die Person kommt nicht aus einem anderen Bundesland oder Staat. -/
  | nichtAnwendbar
  /-- Alle erforderlichen Nachweise liegen vor. -/
  | vollstaendig
  /-- Ein erforderlicher Nachweis fehlt, oder die Versicherung fehlt. -/
  | unvollstaendig
  /-- Eine Wertung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 42 Abs 1, 2, 4 und 5 (Lesart, siehe Kopf). Die Reihenfolge: Europäischer Berufsausweis, dann die Versicherung (Satz 2 gilt
bei jeder Anzeige), dann bei der ersten Aufnahme alle Nachweise und die Anerkennung; bei einer neuerlichen Anzeige ohne
wesentliche Änderung genügt die Versicherung, mit wesentlicher Änderung gilt dasselbe wie bei der ersten Aufnahme. -/
def nachweis (a : Anzeige) : Nachweis :=
  if !a.anderesLandOderStaat then .nichtAnwendbar
  else if a.europaeischerBerufsausweis then (if a.versicherung then .keinePflicht else .offen)
  else if !a.versicherung then .unvollstaendig
  else
    match (if a.erstmalig then ja else a.wesentlicheAenderung) with
    | nein => .vollstaendig
    | ja =>
      if !(a.staatsangehoerigkeit && a.befaehigung && a.ausbildungsnachweis && a.niederlassung && a.berufspraxis) then
        .unvollstaendig
      else
        match a.anerkannt with
        | ja => .vollstaendig
        | nein => .unvollstaendig
        | offen => .offen
    | offen =>
      if !(a.staatsangehoerigkeit && a.befaehigung && a.ausbildungsnachweis && a.niederlassung && a.berufspraxis) then
        .offen
      else
        match a.anerkannt with
        | ja => .vollstaendig
        | _ => .offen

/-- § 42 mit Stichtag: vor dem Inkrafttreten keine Aussage (`none`). -/
def nachweisAm (stichtag : Datum) (a : Anzeige) : Option Nachweis :=
  if Datum.lt stichtag fassungAb then none else some (nachweis a)

/-! ## Sätze -/

/-- **Satz (Mindestsumme):** Eine Versicherung unter 10 Millionen Euro (1.000.000.000 Cent) erfüllt § 2 nicht; genau diese Summe
erfüllt ihn. -/
theorem stmk_mindestsumme_grenze : summeAusreichend 999999999 = false ∧ summeAusreichend 1000000000 = true := by
  decide

/-- **Satz (Haftpflicht gilt bei jeder Anzeige):** Ohne Versicherungsschutz ist der Nachweis `unvollstaendig`, wenn kein gültiger
Europäischer Berufsausweis vorliegt und § 42 anwendbar ist. -/
theorem ohne_versicherung_unvollstaendig (a : Anzeige) (hw : a.anderesLandOderStaat = true)
    (h : a.europaeischerBerufsausweis = false) (hv : a.versicherung = false) :
    nachweis a = .unvollstaendig := by
  unfold nachweis
  simp [hw, h, hv]

/-- **Satz (Europäischer Berufsausweis befreit mit Versicherung):** Wer einen gültigen Europäischen Berufsausweis hat und
versichert ist, unterliegt keiner Nachweispflicht (§ 42 Abs 4). Ohne Versicherung entscheidet der Text nicht (Kopf, Nr. 2). -/
theorem ebA_befreit (a : Anzeige) (hw : a.anderesLandOderStaat = true) (h : a.europaeischerBerufsausweis = true)
    (hv : a.versicherung = true) : nachweis a = .keinePflicht := by
  unfold nachweis
  simp [hw, h, hv]

/-- **Satz (feststehend schlägt offen):** Fehlt bei der ersten Anzeige die Staatsangehörigkeit (ein Nachweis), ist das Ergebnis
`unvollstaendig`, auch wenn die Anerkennung offen ist. -/
theorem fehlender_nachweis_schlaegt_offen (a : Anzeige) (hw : a.anderesLandOderStaat = true)
    (h1 : a.europaeischerBerufsausweis = false) (h2 : a.versicherung = true)
    (h3 : a.erstmalig = true) (h4 : a.staatsangehoerigkeit = false) : nachweis a = .unvollstaendig := by
  unfold nachweis
  simp [hw, h1, h2, h3, h4]

/-! ## Beispiele -/

/-- Ein Musterfall: erstmalige Aufnahme, alle Nachweise vorgelegt und anerkannt, Versicherung besteht. -/
def musterAnzeige : Anzeige :=
  { anderesLandOderStaat := true, erstmalig := true, europaeischerBerufsausweis := false, staatsangehoerigkeit := true, befaehigung := true,
    ausbildungsnachweis := true, niederlassung := true, berufspraxis := true, versicherung := true,
    anerkannt := ja, wesentlicheAenderung := nein }

/-- Beispiel (vollständig): der Musterfall. -/
example : nachweis musterAnzeige = .vollstaendig := by decide

/-- Beispiel (fehlende Berufspraxis): ohne Nachweis der Berufspraxis ist die Anzeige unvollständig. -/
example : nachweis { musterAnzeige with berufspraxis := false } = .unvollstaendig := by decide

/-- Beispiel (offen): die formelle Anerkennung ist offen, alle Nachweise liegen vor. -/
example : nachweis { musterAnzeige with anerkannt := offen } = .offen := by decide

/-- Beispiel (Europäischer Berufsausweis): keine Nachweispflicht, auch ohne Nachweise. -/
example : nachweis { musterAnzeige with europaeischerBerufsausweis := true, berufspraxis := false } = .keinePflicht := by
  decide

/-- Beispiel (Europäischer Berufsausweis ohne Versicherung): offen, Lesart nicht entschieden. -/
example : nachweis { musterAnzeige with europaeischerBerufsausweis := true, versicherung := false } = .offen := by decide

/-- Beispiel (Steirer): § 42 gilt nicht für Personen aus der Steiermark selbst. -/
example : nachweis { musterAnzeige with anderesLandOderStaat := false, berufspraxis := false } = .nichtAnwendbar := by decide

/-- Beispiel (offene Änderung): mit fehlender Berufspraxis ist das Ergebnis offen; mit allen Nachweisen und Anerkennung vollständig. -/
example : nachweis { musterAnzeige with erstmalig := false, wesentlicheAenderung := offen, berufspraxis := false } = .offen := by decide

example : nachweis { musterAnzeige with erstmalig := false, wesentlicheAenderung := offen } = .vollstaendig := by decide

/-- Beispiel (neuerliche Anzeige ohne wesentliche Änderung): die Nachweise werden nicht erneut verlangt; die Versicherung bleibt Pflicht. -/
example : nachweis { musterAnzeige with erstmalig := false, berufspraxis := false, wesentlicheAenderung := nein } = .vollstaendig := by
  decide

/-- Beispiel (Stichtag): ein Stichtag vor der Kundmachung hat kein Ergebnis. -/
example : nachweisAm ⟨2023, 11, 12⟩ musterAnzeige = none := by decide

/-- Beispiel (Stichtag): am Tag der Kundmachung gilt die Regel. -/
example : nachweisAm ⟨2023, 11, 13⟩ musterAnzeige = some .vollstaendig := by decide

end AustrianLawLean.StBSpGDVO.Nachweise
