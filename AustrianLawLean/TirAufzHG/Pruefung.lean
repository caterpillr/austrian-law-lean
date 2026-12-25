import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Tiroler Aufzugs- und Hebeanlagengesetz 2012: Prüfintervalle der regelmäßigen Überprüfung (§ 10 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 20000528, „Aufzugs- und Hebeanlagengesetz 2012, Tiroler“,
StF LGBl. Nr. 153/2012). § 10 (`LTI40034404`, gültig ab 22. Dezember 2012), § 8 (`LTI40055116`, gültig ab 7. Juli 2026)
(CC BY 4.0).

Zitat (wörtlich, § 10 Abs 3):
* **§ 10 Abs 3**: „Aufzüge, Hebeeinrichtungen für Personen, Treppenschrägaufzüge, Hubtische für die Beförderung von Personen, Güteraufzüge
  sowie Fahrtreppen und Fahrsteige sind zumindest einmal jährlich zu überprüfen. Kleingüteraufzüge sind zumindest einmal alle zwei Jahre,
  wenn es sich jedoch um einen Kleingüteraufzug bis zu einer maximalen Nutzmasse von 100 kg handelt, zumindest alle drei Jahre, zu überprüfen.
  Die genannten Fristen dürfen höchstens um drei Monate überschritten werden, wobei der Stichtag für diese Überprüfung, der sich nach der
  Abnahmeprüfung richtet, unberührt bleibt.“
* **Verweis** (§ 8 Abs 3, Betriebskontrolle der Hebeanlagen): „Für die Prüfungsintervalle der Betriebskontrollen gilt § 7 der
  Hebeanlagen-Betriebsverordnung 2009.“ Dieser Verweis betrifft die Betriebskontrolle, nicht die regelmäßige Überprüfung nach § 10 Abs 3.

## Annahmen und Lesarten

1. **Lesart Stichtag.** Der Stichtag, „der sich nach der Abnahmeprüfung richtet“, ist eine Eingabe. Alle weiteren Stichtage werden vom ersten aus
   gerechnet (Lesart, damit eine Klemmung am Monatsende nicht weiterwirkt).
2. **Lesart Toleranz.** Rechtzeitig ist, wer spätestens am Tag drei Monate nach dem Stichtag prüft (`Datum.plusMonate`,
   Klemmregel). Ob das Ende auf einen freien Tag rückt, ordnet der Text nicht an: offen. Art 5 EuFrÜb und VwGH 96/08/0261, 95/18/0786 legen
   eine Verlängerung nahe, betreffen aber andere Fristen (**Analogie**, siehe `Grundlagen/Pruefabstand`); darauf stützt das
   Modell keine Antwort.
3. **Lesart „zumindest“.** Die Angabe „zumindest einmal jährlich“ wird als Höchstabstand von 12 Monaten ab Stichtag gelesen; das Modell
   zählt nicht nach Kalenderjahren.
4. **Kleingüteraufzug.** Die Nutzmasse ist eine Tatfrage und Eingabe.
5. **Anwendungsbereich.** Die Anlage ist eine Hebeanlage nach § 1 und fällt nicht unter die Ausnahmen des § 1 Abs 2.
6. **Betriebskontrolle.** Die Abstände nach § 8 Abs 3 (Betriebskontrolle) hängen an § 7 HBV 2009. Die Verordnung ist nicht gelesen; das
   Modell rechnet dafür nicht.

## Geltungsbeginn

§ 10 steht laut RIS seit 22. Dezember 2012, dem Inkrafttreten des Stammgesetzes (§ 24 Abs 1: mit dem Ablauf des Tages der
Kundmachung), in dieser Fassung; eine spätere Fassung weist das RIS nicht aus. Für einen Stichtag vor dem 22. Dezember 2012 gibt
das Modell kein Urteil: davor galt das Tiroler Aufzugsgesetz 1998 (§ 24 Abs 2), das nicht gelesen ist. § 23 lässt Bewilligungen
und Prüfzeugnisse unberührt und führt Aufzugsprüfer und Aufzugswärter weiter; er nennt keine Prüfabstände.

## Rechtsprechung

Abfrage im RIS (Lvwg, „Hebeanlagengesetz“): zwei Treffer des Landesverwaltungsgerichts Tirol (2018 und 2023), die das Gesetz zitieren;
nicht auf Prüfintervalle gelesen. Abfrage „Aufzugsprüfer“ (Lvwg, Vwgh, Justiz): Liste ohne Texte, keine Entscheidung zu § 10 Abs 3 gelesen.

## Befunde

* `intervall`: ein, zwei und drei Jahre; die Nutzmasse von 100 kg trennt die beiden Kleingüter-Gruppen.
* `rechtzeitig`: Die Toleranz von drei Monaten gilt für alle Gruppen gleich; fällt ihr Ende auf einen freien Tag, ist die
  Verschiebung offen.

## Nicht modelliert

* Eine Fristenhemmung oder Fristverlängerung im Frühjahr 2020 (COVID-19): nicht geprüft; für Fristen in dieser Zeit ist „nein“ nur
  ohne sie gemeint.
* § 8 Abs 1, 2 und 4 (Betriebskontrolle; Abs 3 verweist auf die HBV 2009).
* § 10 Abs 2, 4, 6 und 7 (Prüfer, Befund). Teile von § 10 Abs 1 und 5, §§ 9, 11 Abs 2, 12, 14 Abs 1 und 20 stehen in
  `TirAufzHG/Betrieb.lean`, die
  sicherheitstechnische Prüfung in `TirAufzHG/Sicherheitspruefung.lean`.
* § 18 (Umbau und Modernisierung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 3 Tiroler Aufzugs- und Hebeanlagengesetz 2012 (Intervalle, Toleranz, Stichtag) | `intervall`, `rechtzeitig`

namespace AustrianLawLean.TirAufzHG.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Pruefabstand

/-- Anlagengruppen des § 10 Abs 3 (Wortlaut-Aufzählung). -/
inductive Anlage where
  /-- Aufzüge, Hebeeinrichtungen für Personen, Treppenschrägaufzüge, Hubtische für Personen, Güteraufzüge, Fahrtreppen und
      Fahrsteige. -/
  | aufzugOderHebeeinrichtung
  /-- Kleingüteraufzug mit mehr als 100 kg Nutzmasse. -/
  | kleinGueterUeber100kg
  /-- Kleingüteraufzug bis zu einer maximalen Nutzmasse von 100 kg. -/
  | kleinGueterBis100kg
  deriving DecidableEq, Repr

/-- Beginn der Geltung des § 10 (Stammfassung, LGBl. Nr. 153/2012); davor rechnet das Modell nicht. -/
def fassungAb : Datum := ⟨2012, 12, 22⟩

/-- Prüfintervall in Monaten nach § 10 Abs 3 bei einem Stichtag ab `fassungAb`; davor `none`. -/
def intervall (stichtag : Datum) (anlage : Anlage) : Option Nat :=
  if stichtag.lt fassungAb then none
  else match anlage with
    | .aufzugOderHebeeinrichtung => some 12
    | .kleinGueterUeber100kg => some 24
    | .kleinGueterBis100kg => some 36

/-- Die Gruppe eines Kleingüteraufzugs nach seiner maximalen Nutzmasse in kg (Grenze: bis 100 kg). -/
def kleinGueterGruppe (kg : Nat) : Anlage :=
  if kg ≤ 100 then .kleinGueterBis100kg else .kleinGueterUeber100kg

/-- Ist eine Überprüfung am Tag `tag` bei diesem Stichtag noch rechtzeitig (Lesart 2)? `offen` vor `fassungAb` und zwischen dem
    rechnerischen und dem auf den nächsten Werktag verschobenen Ende. -/
def rechtzeitig (stichtag tag : Datum) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else rechtzeitigZumStichtag stichtag tag

/-! ## Beispiele -/

example : intervall ⟨2027, 1, 15⟩ .aufzugOderHebeeinrichtung = some 12 := by decide
example : intervall ⟨2027, 1, 15⟩ .kleinGueterUeber100kg = some 24 := by decide
example : intervall ⟨2027, 1, 15⟩ .kleinGueterBis100kg = some 36 := by decide

/-- Ab `fassungAb`, dem ersten Tag, ein Urteil, davor keines. -/
example : intervall ⟨2012, 12, 22⟩ .kleinGueterBis100kg = some 36 := by decide
example : rechtzeitig ⟨2012, 12, 22⟩ ⟨2012, 12, 22⟩ = .ja := by decide +kernel
example : intervall ⟨2007, 1, 15⟩ .kleinGueterBis100kg = none := by decide
example : rechtzeitig ⟨2007, 1, 15⟩ ⟨2007, 1, 15⟩ = .offen := by decide +kernel

/-- Grenze an einem Werktag: Stichtag 15. Jänner 2027, der 15. April 2027 (Donnerstag) ist rechtzeitig, der 16. April nicht:
    dieser Tag liegt nach dem Ende, das nicht auf einen freien Tag fällt. -/
example : rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = .ja := by decide +kernel
example : rechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .nein := by decide +kernel

/-- Ende am Samstag (Stichtag 10. Jänner 2027, Ende 10. April 2027, ein Samstag): der Montag 12. April ist offen, der Dienstag
    zu spät. -/
example : rechtzeitig ⟨2027, 1, 10⟩ ⟨2027, 4, 12⟩ = .offen := by decide +kernel
example : rechtzeitig ⟨2027, 1, 10⟩ ⟨2027, 4, 13⟩ = .nein := by decide +kernel

/-- Folgestichtag eines Kleingüteraufzugs bis 100 kg vom 15. Jänner 2027: 15. Jänner 2030. -/
example : naechsterStichtag ⟨2027, 1, 15⟩ 36 1 = ⟨2030, 1, 15⟩ := by decide

/-- Die Grenze liegt bei 100 kg. -/
example : kleinGueterGruppe 100 = .kleinGueterBis100kg := by decide
example : kleinGueterGruppe 101 = .kleinGueterUeber100kg := by decide

/-- Der Vortag von `fassungAb`. -/
example : intervall ⟨2012, 12, 21⟩ .aufzugOderHebeeinrichtung = none := by decide
example : rechtzeitig ⟨2012, 12, 21⟩ ⟨2013, 1, 15⟩ = .offen := by decide +kernel


/-! ### Grenztage: Monatsende, 29. Februar, 24. Dezember -/

/-- Stichtag 31. August 2026: Ende 30. November 2026 (Montag). -/
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 11, 30⟩ = .ja := by decide +kernel
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 12, 1⟩ = .nein := by decide +kernel

/-- Vom 29. Februar 2028: nach einem Jahr der 28. Februar 2029, nach vier Jahren wieder ein 29. Februar. -/
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 1 = ⟨2029, 2, 28⟩ := by decide
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 4 = ⟨2032, 2, 29⟩ := by decide

/-- Ende am 24. Dezember 2026 (Donnerstag): an dem Tag rechtzeitig; bis zum Montag, 28. Dezember, offen; danach zu spät. -/
example : rechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 24⟩ = .ja := by decide +kernel
example : rechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ = .offen := by decide +kernel
example : rechtzeitig ⟨2026, 9, 24⟩ ⟨2026, 12, 29⟩ = .nein := by decide +kernel

end AustrianLawLean.TirAufzHG.Pruefung
