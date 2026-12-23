import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Aufzugsordnung 2016: Prüffristen nach Verordnung (Verordnungsvorbehalt)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Niederösterreichisches Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 20001147, „NÖ Aufzugsordnung 2016“, StF LGBl. Nr. 9/2017). § 7 (`LNO40022146`), Fassung gültig ab 1. März 2017, CC BY 4.0.

Zitat (wörtlich, gekürzt):
* **Verordnungsvorbehalt** (NÖ Aufzugsordnung 2016, § 7 Abs 1 Satz 2): „Die Landesregierung hat durch Verordnung die Zeitabstände zwischen den einzelnen Überprüfungen und deren Inhalt festzulegen.“

## Annahmen und Lesarten

1. **Frist als Eingabe.** Der Zeitabstand steht nicht im Gesetz. Das Modell nimmt als Eingabe die längste Frist in Monaten, die
   die Verordnung erlaubt (samt einer etwa zulässigen Überschreitung). Ohne diese Eingabe ist das Ergebnis „offen“.
2. **Ende an einem freien Tag.** Ob das Ende auf einen freien Tag rückt, ordnet der Text nicht an (offene Lesart,
   `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`): „ja“ bis zum rechnerischen Ende, „nein“ erst nach dem
   verschobenen Ende (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember), dazwischen „offen“.
3. **Anwendungsbereich.** Die Anlage ist eine überwachungsbedürftige Hebeanlage nach § 1 Abs 1; für Treppenschrägaufzüge
   innerhalb von Wohnungen gilt nur § 3 (§ 1 Abs 2). Das ist vorausgesetzt.

## Geltungsbeginn

§ 7 gilt in der gelesenen Fassung seit dem Inkrafttreten des Gesetzes am 1. März 2017 (§ 21 Abs 1); davor ist das Ergebnis
„offen“. § 20 führt anhängige Verfahren nach der bisherigen Rechtslage zu Ende und lässt die bisher bestellten Prüfer und
Wärter gelten; Prüfabstände nennt er nicht.

## Rechtsprechung

Abfrage im RIS (Lvwg, Vwgh, Justiz, Stichwort „Aufzugsgesetz“ bzw. Gesetzesname): keine Entscheidung zu den Zeitabständen dieses
Gesetzes gelesen. Ob es eine gibt, ist damit nicht gesagt.

## Befunde

Die Aufzugsordnung nennt selbst keinen Zeitabstand. Die Fristen hängen nach dem Wortlaut an einer Verordnung, die nicht gelesen ist. Das Modell nimmt sie als Eingabe.

## Nicht modelliert

* Eine Fristenhemmung oder Fristverlängerung im Frühjahr 2020 (COVID-19): nicht geprüft; für Fristen in dieser Zeit ist „nein“ nur
  ohne sie gemeint.
* Die Fristen für die sicherheitstechnische Prüfung nach Baujahr (§ 9 Abs 2, Verordnung) und die Prüfbereiche, die ebenfalls an einer Verordnung hängen.
* Inspektionsstellen (Verzeichnis, Akkreditierung), Gebrechen und Maßnahmefristen (§ 7 Abs 5, § 9 Abs 4).
* Übergangsbestimmungen (§ 20) und die Sperre (§ 11).
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: NÖ Aufzugsordnung 2016 (Verordnungsvorbehalt) | `rechtzeitig`

namespace AustrianLawLean.NOeAufzO.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten (§ 21 Abs 1). -/
def inkrafttreten : Datum := ⟨2017, 3, 1⟩

/-- Ist eine Überprüfung am Tag `tag` rechtzeitig, wenn die Verordnungsfrist von `verordnungsMonate` am Tag `beginn` zu laufen
    begann? `offen` ohne Verordnungsfrist, vor dem Inkrafttreten und zwischen rechnerischem und verschobenem Ende. -/
def rechtzeitig (verordnungsMonate : Option Nat) (beginn tag : Datum) : Wertung :=
  if beginn.lt inkrafttreten then .offen
  else match verordnungsMonate with
    | none => .offen
    | some m => rechtzeitigMitOderOhneVerschiebung (beginn.plusMonate m) tag

/-! ## Beispiele -/

/-- Ohne Verordnungsfrist kein Urteil (‚nicht geregelt‘ ist nicht ‚rechtzeitig‘). -/
example : rechtzeitig none ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = .offen := by decide +kernel

/-- Mit 12 Monaten: am 15. Jänner 2027 (Freitag) rechtzeitig, am 16. Jänner nicht. -/
example : rechtzeitig (some 12) ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ = .ja := by decide +kernel
example : rechtzeitig (some 12) ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ = .nein := by decide +kernel

/-- Vor dem Inkrafttreten kein Urteil; am Tag des Inkrafttretens schon. -/
example : rechtzeitig (some 12) ⟨2017, 2, 28⟩ ⟨2018, 2, 28⟩ = .offen := by decide +kernel
example : rechtzeitig (some 12) inkrafttreten ⟨2018, 3, 1⟩ = .ja := by decide +kernel

/-- Ende am Samstag (10. April 2027): der Montag danach ist offen, der Dienstag zu spät. -/
example : rechtzeitig (some 12) ⟨2026, 4, 10⟩ ⟨2027, 4, 12⟩ = .offen := by decide +kernel
example : rechtzeitig (some 12) ⟨2026, 4, 10⟩ ⟨2027, 4, 13⟩ = .nein := by decide +kernel

end AustrianLawLean.NOeAufzO.Pruefung
