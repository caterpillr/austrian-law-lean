import AustrianLawLean.LandesDLG.Fristen

/-!
# Steiermark: Fristen im Steiermärkischen Dienstleistungsgesetz (Gesetzesnummer 20000333)

Keine Rechtsauskunft. Siehe README.

* **§ 5 Abs 4 letzter Satz:** „Behördliche Entscheidungsfristen beginnen erst mit dem dritten Werktag nach der Einbringung.“
* **§ 18 Abs 1:** „Das in Abs. 2 bis 5 geregelte Verfahren kommt nur zur Anwendung, soweit die Verwaltungsvorschriften dies vorsehen.“
  Abs 4: „frühestens fünfzehn Werktage nach Absendung“; Abs 5: in dringenden Fällen abweichend.

Fassungen (Wortlaut in Kraft am 1. 1. 2027): § 5 LST40022725 (seit 10. 7. 2018), § 13 LST40005658 und § 18 LST40005663 (seit 21. 12. 2011). Rechenregeln und
Lesarten: `LandesDLG.Fristen`.

## Geltungsbeginn

Ergebnisse gibt es für Ereignisse ab dem 1. Jänner 2021 (`LandesDLG.Fristen.stichtag`). Ältere Fassungen sind nicht gelesen; die
Fristenhemmung im Frühjahr 2020 liegt vor dem Stichtag.

## Rechtsprechung

Eine Suche im RIS nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh) ergab am 31. 12. 2026 keinen Rechtssatz; je Bestimmung wurde nicht gesucht.

## Befunde

* Das Gesetz selbst setzt keine Dauer der Entscheidungsfrist; der Satz über den dritten Werktag ist nur eine untere Grenze für ihren
  Beginn (`nicht_vor_dem_dritten_werktag`).
* Wo das Verfahren nach § 18 gilt und die Sache nicht dringend ist, vergehen vor der Maßnahme mindestens fünfzehn Kalendertage
  (`stmk_wartefrist_mindestens_15_tage`).

## Nicht modelliert

* §§ 1 bis 4 (auch die Ausnahmen des § 2; der Anwendungsbereich wird vorausgesetzt), § 5 Abs 1 bis 3, 5 und 6, §§ 6 bis 10.
* § 11 Abs 1 Z 3 (Angaben der Empfangsbestätigung, darunter vier Wochen für einen Bescheid, sofern die Verwaltungsvorschriften die
  Genehmigungsfiktion vorsehen): Die Frist setzt nicht dieses Gesetz.
* §§ 12 bis 17, § 18 Abs 2, 3 und 6, §§ 19 bis 23.

## Stellen

* @nicht-modelliert 20000333/p5/abs1/satz1: Einrichtung und Einbringung beim Ansprechpartner: keine Frist; vorausgesetzt.
* @nicht-modelliert 20000333/p5/abs1/satz2: Einrichtung und Einbringung beim Ansprechpartner: keine Frist; vorausgesetzt.
* @nicht-modelliert 20000333/p5/abs2: Verweis auf das AVG für Anbringen; Folgen für Form und Postlauf rechnet das Modell nicht.
* @nicht-modelliert 20000333/p5/abs3/satz1: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000333/p5/abs3/z1: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000333/p5/abs3/z2/satz1: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000333/p5/abs3/z2/satz2: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000333/p5/abs4/satz1: Einrichtung und Einbringung beim Ansprechpartner: keine Frist; vorausgesetzt.
* @nicht-modelliert 20000333/p5/abs4/satz2: Hinweispflicht der Behörde; ihre Verletzung ändert kein Ergebnis hier.
* @key 20000333/p5/abs4/satz3
* @nicht-modelliert 20000333/p5/abs5: Andere Anbringen: Weiterleitung auf Gefahr der Person; ihre Frist wird dafür nicht gerechnet.
* @nicht-modelliert 20000333/p5/abs6/satz1: Datenschutzrechtliche Rolle des Ansprechpartners.
* @nicht-modelliert 20000333/p5/abs6/satz2: Datenschutzrechtliche Rolle des Ansprechpartners.
* @nicht-modelliert 20000333/p5/abs6/satz3: Datenschutzrechtliche Rolle des Ansprechpartners.
* @key 20000333/p13/t1
* @key 20000333/p18/abs1
* @nicht-modelliert 20000333/p18/abs2: Ersuchen an den Niederlassungsstaat: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @nicht-modelliert 20000333/p18/abs3/satz1: Inhalt der Mitteilung: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @nicht-modelliert 20000333/p18/abs3/z1: Inhalt der Mitteilung: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @nicht-modelliert 20000333/p18/abs3/z2: Inhalt der Mitteilung: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @key 20000333/p18/abs4
* @key 20000333/p18/abs5
* @nicht-modelliert 20000333/p18/abs6: Prüfpflicht auf Ersuchen eines anderen Staates: keine Zahl.
-/

-- Modultabelle: § 5 Abs 4, § 18 Abs 1, 4 und 5 Steiermärkisches Dienstleistungsgesetz | `stmk_wartefrist_mindestens_15_tage`

namespace AustrianLawLean.StmkDLG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesDLG

/-- § 5 Abs 4 letzter Satz: Läuft die Entscheidungsfrist am Tag `t` schon? `nein` vor dem dritten Werktag nach dem Einlangen beim
einheitlichen Ansprechpartner; sonst `offen`, denn wann die Frist beginnt, sagen die Verwaltungsvorschriften. Die frühere der beiden
Lesarten des Samstags entscheidet das `nein`. -/
def fristLaeuft (ansprechpartner : Bool) (einlangen t : Datum) : Option Wertung :=
  if Datum.lt einlangen Fristen.stichtag || Datum.lt t einlangen then none else
  some (if ansprechpartner && Datum.lt t (Fristen.werktagNach true einlangen 3) then .nein else .offen)

/-- § 18 Abs 1, 4 und 5: Steht die Wartefrist der Maßnahme am Tag `m` nicht entgegen? Das Verfahren gilt nur, soweit die
Verwaltungsvorschriften es vorsehen (`vorgesehen`), und nach § 13 nicht bei einer anderen Verwaltungszusammenarbeit nach Unionsrecht;
sonst gibt dieses Gesetz keine Antwort. -/
def wartefristGewahrt (vorgesehen andereZusammenarbeit dringend : Wertung) (absendung m : Datum) : Option Wertung :=
  match vorgesehen with
  | .nein => none
  | .ja => Fristen.wartefrist andereZusammenarbeit dringend absendung m
  | .offen => (Fristen.wartefrist andereZusammenarbeit dringend absendung m).map (fun _ => .offen)

/-- Ausgewiesen (folgt unmittelbar aus der Definition): Nach einem Einlangen beim Ansprechpartner läuft die Frist an keinem Tag vor dem
dritten Werktag. -/
theorem nicht_vor_dem_dritten_werktag (einlangen t : Datum) (h1 : Datum.lt einlangen Fristen.stichtag = false)
    (h2 : Datum.lt t einlangen = false) (h3 : Datum.lt t (Fristen.werktagNach true einlangen 3) = true) :
    fristLaeuft true einlangen t = some .nein := by
  simp [fristLaeuft, h1, h2, h3]

/-- Beispiel: Einlangen am Freitag, 5. 3. 2027, am Montag, 8. 3., noch nicht; am Dienstag, 9. 3., offen. -/
example : fristLaeuft true ⟨2027, 3, 5⟩ ⟨2027, 3, 8⟩ = some .nein ∧ fristLaeuft true ⟨2027, 3, 5⟩ ⟨2027, 3, 9⟩ = some .offen :=
  ⟨nicht_vor_dem_dritten_werktag _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel), by decide +kernel⟩

/-- Wo das Verfahren gilt und die Sache nicht dringend ist, steht die Wartefrist jeder Maßnahme vor dem fünfzehnten Kalendertag
entgegen. -/
theorem stmk_wartefrist_mindestens_15_tage (a m : Datum) (h1 : Datum.lt a Fristen.stichtag = false) (h2 : Datum.lt m a = false)
    (h : m.toTag < a.toTag + 15) : wartefristGewahrt .ja .nein .nein a m = some .nein :=
  Fristen.wartefrist_mindestens_15_tage a m h1 h2 h

/-- Beispiel zum Satz: Absendung 1. 3. 2027, Maßnahme am 15. 3. 2027. -/
example : wartefristGewahrt .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .nein :=
  stmk_wartefrist_mindestens_15_tage _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Beispiel: Ohne Ansprechpartner sagt das Gesetz nichts; ohne Vorsehung kein Verfahren nach § 18. -/
example : fristLaeuft false ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ = some .offen ∧
    wartefristGewahrt .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .nein ∧
    wartefristGewahrt .ja .nein .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    wartefristGewahrt .offen .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .offen ∧
    wartefristGewahrt .nein .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = none ∧
    wartefristGewahrt .ja .ja .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = none := by
  decide +kernel

end AustrianLawLean.StmkDLG
