import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Aufzugsgesetz 1998: Zeitabstände der regelmäßigen Überprüfung (§ 8 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Oberösterreichisches Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 10000612, „Oö. Aufzugsgesetz 1998“, StF LGBl. Nr. 69/1998). § 8 (`LOO12009080`), Fassung gültig ab 1. Jänner 1999, CC BY 4.0.

Zitat (wörtlich, gekürzt):
* **§ 8 Abs 1** (Oö. Aufzugsgesetz 1998, Satz 3 und 4): „Die Zeitabstände zwischen den einzelnen Überprüfungen und deren Umfang kann die Landesregierung unter Berücksichtigung der technischen Anforderungen gemäß § 3 durch Verordnung näher regeln. Die Behörde kann im Einzelfall Überprüfungen in kürzeren Zeiträumen anordnen, wenn dies aus Sicherheitsgründen erforderlich ist.“

## Annahmen und Lesarten

1. **Frist als Eingabe.** Der Zeitabstand steht nicht im Gesetz. Das Modell nimmt als Eingabe die längste Frist in Monaten, die
   die Verordnung erlaubt (samt einer etwa zulässigen Überschreitung). Ohne Verordnungsfrist und ohne Anordnung ist das Ergebnis „offen“.
2. **Ende an einem freien Tag.** Ob das Ende auf einen freien Tag rückt, ordnet der Text nicht an (offene Lesart,
   `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`): „ja“ bis zum rechnerischen Ende, „nein“ erst nach dem
   verschobenen Ende (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember), dazwischen „offen“.
3. **Kürzere Zeiträume.** Ordnet die Behörde im Einzelfall kürzere Zeiträume an (§ 8 Abs 1 letzter Satz), gilt der kürzere
   (Eingabe `anordnungMonate`). Ohne Verordnungsfrist trägt die Anordnung allein ebenfalls ein Ergebnis.
4. **Anwendungsbereich.** Die Anlage fällt unter § 1 (nicht unter die Ausnahmen des § 1 Abs 2, etwa Betriebsstätten unter
   gewerblichem Betriebsanlagenrecht oder Treppenschrägaufzüge in Kleinhausbauten bis 0,15 m/s). Für Fahrtreppen und
   Fahrsteige gilt § 8 sinngemäß (§ 17).

## Geltungsbeginn

§ 8 gilt in der gelesenen Fassung seit dem Inkrafttreten des Gesetzes am 1. Jänner 1999 (§ 19 Abs 1); davor ist das Ergebnis
„offen“. § 16 Abs 1 lässt für früher bewilligte Aufzüge die Bewilligung gelten und nennt keine Prüfabstände; § 16 Abs 3 führt
die bisherigen Prüfer weiter.

## Rechtsprechung

Abfrage im RIS (Lvwg, Vwgh, Justiz, Stichwort „Aufzugsgesetz“ bzw. Gesetzesname): keine Entscheidung zu den Zeitabständen dieses
Gesetzes gelesen. Ob es eine gibt, ist damit nicht gesagt.

## Befunde

Das Gesetz selbst nennt keinen Zeitabstand. Ob und welche Verordnung der Landesregierung besteht, ist nicht gelesen (nicht im RIS-Abruf enthalten).

## Nicht modelliert

* Eine Fristenhemmung oder Fristverlängerung im Frühjahr 2020 (COVID-19): nicht geprüft; für Fristen in dieser Zeit ist „nein“ nur
  ohne sie gemeint.
* § 8 Abs 2 bis 4 (Anzeige des Aufzugsprüfers, Befund, Mängelfrist), § 9 (außerordentliche Überprüfung), § 5 Abs 1 (Erledigung einer Anzeige binnen längstens acht Wochen ab Einlangen; nicht als Fristrechnung modelliert, das Fristende nach § 33 AVG wäre ein eigener Parameter).
* Übergangsbestimmungen (§ 16) und die Sperre bei unterbliebener Überprüfung (§ 10 Abs 4).
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 Abs 1 Oö. Aufzugsgesetz 1998 (Verordnungsvorbehalt) | `rechtzeitig`, `frist`

namespace AustrianLawLean.OoeAufzG.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Inkrafttreten (§ 19 Abs 1). -/
def inkrafttreten : Datum := ⟨1999, 1, 1⟩

/-- Die maßgebliche Frist in Monaten: die Verordnungsfrist, oder die kürzere im Einzelfall angeordnete (§ 8 Abs 1 Satz 3
    und 4). `none`: weder das eine noch das andere ist angegeben. -/
def frist : Option Nat → Option Nat → Option Nat
  | some v, some a => some (min v a)
  | some v, none => some v
  | none, a => a

/-- Ist eine Überprüfung am Tag `tag` rechtzeitig, wenn die Frist am Tag `beginn` zu laufen begann? `offen` ohne Frist, vor dem
    Inkrafttreten und zwischen rechnerischem und verschobenem Ende. -/
def rechtzeitig (verordnungsMonate anordnungMonate : Option Nat) (beginn tag : Datum) : Wertung :=
  if beginn.lt inkrafttreten then .offen
  else match frist verordnungsMonate anordnungMonate with
    | none => .offen
    | some m => rechtzeitigMitOderOhneVerschiebung (beginn.plusMonate m) tag

/-! ## Sätze und Beispiele -/

/-- Ausgewiesen (folgt aus der Definition von `frist`): Eine Anordnung verlängert die Frist nie. -/
theorem anordnung_nur_strenger (v a : Nat) : ∃ m, frist (some v) (some a) = some m ∧ m ≤ v ∧ m ≤ a :=
  ⟨min v a, rfl, Nat.min_le_left v a, Nat.min_le_right v a⟩

example : ∃ m, frist (some 12) (some 6) = some m ∧ m ≤ 12 ∧ m ≤ 6 := anordnung_nur_strenger 12 6

/-- Ohne Frist kein Urteil. -/
example : rechtzeitig none none ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = .offen := by decide +kernel

/-- Mit 12 Monaten: am 15. Jänner 2027 (Freitag) rechtzeitig, am 16. Jänner nicht. -/
example : rechtzeitig (some 12) none ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ = .ja := by decide +kernel
example : rechtzeitig (some 12) none ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ = .nein := by decide +kernel

/-- Eine Anordnung von 6 Monaten geht vor: am selben Tag zu spät. -/
example : rechtzeitig (some 12) (some 6) ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ = .nein := by decide +kernel

/-- Vor dem Inkrafttreten kein Urteil. -/
example : rechtzeitig (some 12) none ⟨1998, 12, 31⟩ ⟨1999, 1, 31⟩ = .offen := by decide +kernel

/-- Ende am Samstag (10. April 2027): der Montag danach ist offen, der Dienstag zu spät. -/
example : rechtzeitig (some 12) none ⟨2026, 4, 10⟩ ⟨2027, 4, 12⟩ = .offen := by decide +kernel
example : rechtzeitig (some 12) none ⟨2026, 4, 10⟩ ⟨2027, 4, 13⟩ = .nein := by decide +kernel

/-- Die Anordnung allein trägt ein Ergebnis. -/
example : rechtzeitig none (some 6) ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = .ja := by decide +kernel
example : rechtzeitig none (some 6) ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = .nein := by decide +kernel

end AustrianLawLean.OoeAufzG.Pruefung
