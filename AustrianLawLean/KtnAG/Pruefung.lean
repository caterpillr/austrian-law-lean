import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Kärntner Aufzugsgesetz (K-AG): regelmäßige Überprüfung und Prüfintervalle (§ 8 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 20000019, „Kärntner Aufzugsgesetz - K-AG“,
Gesetz vom 13. April 2000, StF LGBl. Nr. 43/2000). § 8 (`LKT40009165`), Fassung gültig ab
1. Jänner 2014 (LGBl. Nr. 85/2013), CC BY 4.0.

Zitat (wörtlich, § 8 Abs 3):
* **§ 8 Abs 3**: „Bei Aufzügen, Hebeeinrichtungen für Personen, Treppenschrägaufzügen und Hubtischen für die Beförderung von
  Personen, Güteraufzügen, Fahrtreppen und Fahrsteigen ist die regelmäßige Überprüfung zumindest einmal jährlich durchzuführen.
  Bei Kleingüteraufzügen ist die regelmäßige Überprüfung zumindest einmal alle zwei Jahre, wenn es sich jedoch um einen
  Kleingüteraufzug bis zu einer maximalen Nutzmasse von 100 kg handelt zumindest einmal alle drei Jahre durchzuführen. Die
  genannten Fristen dürfen höchstens um drei Monate überschritten werden, wobei jedoch der Stichtag für die regelmäßige
  Überprüfung, der sich nach der Abnahmeprüfung richtet, unberührt bleibt.“

Die Abstände stehen im Gesetz selbst (Abs 3).

## Annahmen und Lesarten

1. **Lesart Stichtag.** Der Stichtag, „der sich nach der Abnahmeprüfung richtet“, ist eine Eingabe. Alle weiteren Stichtage werden vom ersten aus
   gerechnet (Lesart, damit eine Klemmung am Monatsende nicht weiterwirkt).
2. **Lesart Toleranz.** Eine Überprüfung ist rechtzeitig, wenn sie spätestens an dem Tag liegt, der drei Monate nach dem
   Stichtag kalendarisch entspricht (`Datum.plusMonate`, Klemmregel). Ob das Ende auf einen freien Tag rückt, ordnet der Text nicht an: offen. Art 5 EuFrÜb und VwGH 96/08/0261, 95/18/0786 legen
   eine Verlängerung nahe, betreffen aber andere Fristen (**Analogie**, siehe `Grundlagen/Pruefabstand`); darauf stützt das
   Modell keine Antwort.
3. **Lesart „zumindest“.** Die Angabe „zumindest einmal jährlich“ wird als Höchstabstand von 12 Monaten ab Stichtag gelesen; das Modell zählt nicht nach Kalenderjahren.
4. **Anwendungsbereich.** Die Anlage ist eine überwachungsbedürftige Hebeanlage nach § 1 (dauerhaft mit einem Bauwerk
   verbunden) und fällt nicht unter die Ausnahmen des § 1 Abs 5 (etwa gewerbliche Betriebsanlagen) oder des § 2 (Hubtische zur
   ausschließlichen Güterbeförderung). Das ist vorausgesetzt. Für Treppenschrägaufzüge in nicht allgemein zugänglichen
   Bereichen gilt § 8 nach § 1 Abs 4 nicht: eigener Fall ohne Abstand.
5. **Kleingüteraufzug.** Die Nutzmasse ist eine Tatfrage (bis 100 kg oder darüber); das Modell nimmt sie als Eingabe.
   Der Begriff steht in § 2 Abs 1 lit e (nicht betretbarer Güteraufzug); die Einordnung bleibt Eingabe.

## Geltungsbeginn

§ 8 gilt in der gelesenen Fassung ab 1. Jänner 2014 (LGBl. Nr. 85/2013). Die früheren Fassungen (1. August 2000 bis
30. Juni 2011, 1. Juli 2011 bis 31. Dezember 2013) sind nicht gelesen; für einen Stichtag vor dem 1. Jänner 2014 gibt das
Modell kein Urteil. Das Stammgesetz trat mit dem der Kundmachung folgenden Monatsersten in Kraft (§ 19 Abs 1). § 18 und die
Übergangsbestimmungen der Novellen betreffen Bewilligungen, Nachrüstung, Prüfer, Wärter und anhängige Verfahren, keine
Prüfabstände.

## Rechtsprechung

Abfrage im RIS (Lvwg, Stichwort „Aufzugsgesetz“, Rechtssatz und Text): 24 Treffer, die zehn neuesten (LVwG Kärnten, 2021 bis
2026) gespeichert und nach dem Kürzel des Gesetzes und nach Wörtern zum Prüfabstand durchsucht: kein Fund. Die vierzehn
älteren sind nicht gelesen. Zu § 8 Abs 3 ist daher keine Entscheidung eingeführt; das sagt nichts darüber, ob es eine gibt.

## Befunde

* `intervall`: ein, zwei und drei Jahre; die Nutzmasse von 100 kg trennt die beiden Kleingüter-Gruppen.
* `rechtzeitig`: Die Toleranz von drei Monaten gilt für alle Gruppen, für die `intervall` einen Abstand kennt; fällt ihr Ende auf einen freien Tag, ist die
  Verschiebung offen.
* `naechsterStichtag`: `naechsterStichtag` nimmt den Prüfungstag nicht als Eingabe (‚bleibt unberührt‘).

## Nicht modelliert

* Eine Fristenhemmung oder Fristverlängerung im Frühjahr 2020 (COVID-19): nicht geprüft; für Fristen in dieser Zeit ist „nein“ nur
  ohne sie gemeint.
* § 8 Abs 1, 2 und 4 (Auftrag an Aufzugsprüfer, Anzeige des Wechsels, Mängelfrist).
* § 8 Abs 5 bis 7 (außerordentliche Überprüfung, Zutritt, Wärter), § 9 (Mängel), § 12 (Hebeanlagenwärter), § 13
  (Betreuungsunternehmen), § 14 (Aufzugsbuch), § 15 (Aufzugsprüfer).
* § 17 Abs 2 (Verweisungsliste der Bundesverordnungen mit ihren Fassungen): nur als Titel gelesen, nicht modelliert.
* § 10 (Sperre), § 11a (Betriebskontrolle), § 15a (sicherheitstechnische Prüfung).
* Übergangsbestimmungen (§ 18 und Artikel der Novellen).
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 Abs 3 Kärntner Aufzugsgesetz (Intervalle, Toleranz, Stichtag) | `intervall`, `rechtzeitig`

namespace AustrianLawLean.KtnAG.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Pruefabstand

/-- Anlagengruppen des § 8 Abs 3 (Wortlaut-Aufzählung). -/
inductive Anlage where
  /-- Aufzüge, Hebeeinrichtungen für Personen, Treppenschrägaufzüge, Hubtische für Personen, Güteraufzüge, Fahrtreppen und
      Fahrsteige. -/
  | aufzugOderHebeeinrichtung
  /-- Kleingüteraufzug mit mehr als 100 kg Nutzmasse. -/
  | kleinGueterUeber100kg
  /-- Kleingüteraufzug bis zu einer maximalen Nutzmasse von 100 kg. -/
  | kleinGueterBis100kg
  /-- Treppenschrägaufzug in einem nicht allgemein zugänglichen Bereich: § 8 gilt dort nach § 1 Abs 4 nicht. -/
  | treppenschraegaufzugNichtAllgemein
  deriving DecidableEq, Repr

/-- Beginn der gelesenen Fassung des § 8 (LGBl. Nr. 85/2013). -/
def fassungAb : Datum := ⟨2014, 1, 1⟩

/-- Prüfintervall in Monaten nach § 8 Abs 3 bei einem Stichtag ab `fassungAb`. `none` davor und für den Treppenschrägaufzug
    im nicht allgemein zugänglichen Bereich (§ 8 gilt dort nicht). -/
def intervall (stichtag : Datum) (anlage : Anlage) : Option Nat :=
  if stichtag.lt fassungAb then none
  else match anlage with
    | .aufzugOderHebeeinrichtung => some 12
    | .kleinGueterUeber100kg => some 24
    | .kleinGueterBis100kg => some 36
    | .treppenschraegaufzugNichtAllgemein => none

/-- Die Gruppe eines Kleingüteraufzugs nach seiner maximalen Nutzmasse in kg (Grenze: bis 100 kg). -/
def kleinGueterGruppe (kg : Nat) : Anlage :=
  if kg ≤ 100 then .kleinGueterBis100kg else .kleinGueterUeber100kg

/-- Ist eine Überprüfung am Tag `tag` bei diesem Stichtag noch rechtzeitig (Lesart 2)? `offen` vor `fassungAb` und zwischen dem
    rechnerischen und dem auf den nächsten Werktag verschobenen Ende; `offen` auch dort, wo `intervall` keinen Abstand kennt. -/
def rechtzeitig (anlage : Anlage) (stichtag tag : Datum) : Wertung :=
  if (intervall stichtag anlage).isNone then .offen
  else rechtzeitigZumStichtag stichtag tag

/-! ## Beispiele -/

example : intervall ⟨2027, 1, 15⟩ .aufzugOderHebeeinrichtung = some 12 := by decide
example : intervall ⟨2027, 1, 15⟩ .kleinGueterUeber100kg = some 24 := by decide
example : intervall ⟨2027, 1, 15⟩ .kleinGueterBis100kg = some 36 := by decide

/-- § 1 Abs 4: für den Treppenschrägaufzug im nicht allgemein zugänglichen Bereich gibt § 8 keinen Abstand. -/
example : intervall ⟨2027, 1, 15⟩ .treppenschraegaufzugNichtAllgemein = none := by decide

/-- Vor `fassungAb` kein Urteil. -/
example : intervall fassungAb .kleinGueterBis100kg = some 36 := by decide +kernel
example : intervall ⟨2007, 1, 15⟩ .kleinGueterBis100kg = none := by decide
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2007, 1, 15⟩ ⟨2007, 1, 15⟩ = .offen := by decide +kernel

/-- Grenze an einem Werktag: Stichtag 15. Jänner 2027, der 15. April 2027 (Donnerstag) ist rechtzeitig, der 16. April nicht:
    dieser Tag liegt nach dem Ende, das nicht auf einen freien Tag fällt. -/
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = .ja := by decide +kernel
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .nein := by decide +kernel

/-- Ende am Samstag (Stichtag 10. Jänner 2027, Ende 10. April 2027, ein Samstag): der Montag 12. April ist offen, der Dienstag
    zu spät. -/
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2027, 1, 10⟩ ⟨2027, 4, 12⟩ = .offen := by decide +kernel
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2027, 1, 10⟩ ⟨2027, 4, 13⟩ = .nein := by decide +kernel

/-- Folgestichtag eines Kleingüteraufzugs bis 100 kg vom 15. Jänner 2027: 15. Jänner 2030. -/
example : naechsterStichtag ⟨2027, 1, 15⟩ 36 1 = ⟨2030, 1, 15⟩ := by decide

/-- Die Grenze liegt bei 100 kg. -/
example : kleinGueterGruppe 100 = .kleinGueterBis100kg := by decide
example : kleinGueterGruppe 101 = .kleinGueterUeber100kg := by decide

/-- Der Vortag von `fassungAb`, und der nicht allgemein zugängliche Treppenschrägaufzug. -/
example : intervall ⟨2013, 12, 31⟩ .aufzugOderHebeeinrichtung = none := by decide
example : rechtzeitig .treppenschraegaufzugNichtAllgemein ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .offen := by decide +kernel


/-! ### Grenztage: Monatsende, 29. Februar, 24. Dezember -/

/-- Stichtag 31. August 2026: Ende 30. November 2026 (Montag). -/
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2026, 8, 31⟩ ⟨2026, 11, 30⟩ = .ja := by decide +kernel
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2026, 8, 31⟩ ⟨2026, 12, 1⟩ = .nein := by decide +kernel

/-- Vom 29. Februar 2028: nach einem Jahr der 28. Februar 2029, nach vier Jahren wieder ein 29. Februar. -/
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 1 = ⟨2029, 2, 28⟩ := by decide
example : naechsterStichtag ⟨2028, 2, 29⟩ 12 4 = ⟨2032, 2, 29⟩ := by decide

/-- Ende am 24. Dezember 2026 (Donnerstag): an dem Tag rechtzeitig; bis zum Montag, 28. Dezember, offen; danach zu spät. -/
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2026, 9, 24⟩ ⟨2026, 12, 24⟩ = .ja := by decide +kernel
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ = .offen := by decide +kernel
example : rechtzeitig .aufzugOderHebeeinrichtung ⟨2026, 9, 24⟩ ⟨2026, 12, 29⟩ = .nein := by decide +kernel

/-- Erster Tag, als festes Datum: 1. Jänner 2014. -/
example : intervall ⟨2014, 1, 1⟩ .kleinGueterBis100kg = some 36 := by decide

end AustrianLawLean.KtnAG.Pruefung
