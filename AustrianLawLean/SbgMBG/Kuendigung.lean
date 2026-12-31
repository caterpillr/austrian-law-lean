import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Kuendigungstermin
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SbgGVBG.Dienstverhaeltnis

/-!
# Magistrats-Bedienstetengesetz Salzburg: Kündigung und Kündigungsfristen (§§ 26, 27, 86, 174 Abs 10)

Keine Rechtsauskunft. Siehe README.

Fassung: § 26 (`LSB40026503`), § 27 (`LSB40028275`), § 86 (`LSB40026515`), § 174 (`LSB40023373`), Gesetzesnummer `20000806` (Landesrecht Salzburg).

§ 1 Abs 1 erfasst alle Bediensteten der Stadt; § 1 Abs 3 nimmt Vertragsbedienstete nach dem Theaterarbeitsgesetz, dem Hausbesorgergesetz,
dem BUAG sowie Lehrlinge und Praktikanten aus (nicht im Modell geprüft). §§ 26 und 27 stehen im Unterabschnitt ‚Bestimmungen für
Vertragsbedienstete‘ (§ 21 bis § 29); die Lesart ist, dass sie nur für Vertragsbedienstete gelten.

Wortlaut und frühere Fassungen (RIS, Abruf 31. Dezember 2026):
* § 26 Abs 1 „ein Dienstverhältnis, das ununterbrochen zwei Jahre gedauert hat, nur schriftlich und mit Angabe des Grundes
  kündigen“, Fassung ab 1. Jänner 2023 (`LSB40026503`). Vom 1. September 2012 bis 31. Dezember 2022 (`LSB40013794`) stand dort „ein Jahr“.
* § 27 „Die Kündigungsfrist beträgt für beide Teile nach einer Dauer des Dienstverhältnisses von weniger als 6 Monaten 1 Woche, 6 Monaten
  2 Wochen, 1 Jahr 1 Monat, 2 Jahren 2 Monate, 5 Jahren 3 Monate, 10 Jahren 4 Monate, 15 Jahren 5 Monate“, Fassung ab 1. August 2024
  (`LSB40028275`). Das Ende: „mit dem Ablauf einer Kalenderwoche“ (Wochen) bzw. „eines Kalendermonats“ (Monate). Bis 31. Juli 2024
  (`LSB40013795`) dieselben Stufen; das Ende der Wochenfrist hieß dort „mit dem Ablauf einer Woche“.
  „Bei der Berechnung der Kündigungsfrist ist § 174 Abs 10 sinngemäß anzuwenden.“
* § 174 Abs 10: „Dienstzeiten in Dienstverhältnissen zu einer Gebietskörperschaft sind, wenn zwischen Beendigung eines solchen
  Dienstverhältnisses und der Aufnahme jeweils nicht mehr als sechs Wochen verstrichen sind und das jeweilige Dienstverhältnis durch
  Kündigung seitens des Dienstgebers oder durch Zeitablauf aufgelöst wurde, der Dauer des Dienstverhältnisses im Sinn der Abs 1 und 7
  zuzurechnen.“ Gleich in der Fassung vom 31. Dezember 2022 (`LSB40023373`).
* § 86 Abs 1: „Die Zeit eines Karenzurlaubs ist, soweit im Abs 2 bis 4 nicht anderes bestimmt wird, für Rechte, die von der Dauer des
  Dienstverhältnisses abhängen, nicht zu berücksichtigen.“ Fassung ab 1. Jänner 2023 (`LSB40026515`); die frühere (`LSB40013854`) ist
  nicht gelesen. Ausnahmen: Karenz nach dem MSchG oder VKG ‚bleibt für alle Rechte wirksam‘ (Abs 2); bestimmte Karenzurlaube zählen
  (Abs 3, bei Z 2 nur auf Antrag nach Abs 4 und mit Anrechnung früherer Zeiten nach Abs 5).

## Geltungsbeginn

Welche Fassung von § 26 Abs 1 gilt, entscheidet der Tag des Zugangs der Kündigung (Lesart: die Rechtslage zur Zeit der Erklärung).
Vor dem 1. September 2012 ist nichts gelesen; dort antwortet `formOk` `offen`, Frist und Ende sind `none`. Die Stufen des § 27 sind
nach dem Text seit 2012 gleich. Das Ende der Wochenfrist rechnet das Modell ab dem 1. August 2024 nach der Fassung ‚Kalenderwoche‘,
davor nach der Fassung ‚Woche‘.
§ 86 ist in der Fassung ab 1. Jänner 2023 gelesen. Das Modell prüft dafür kein Datum: für Zugänge davor ist ein Ergebnis mit nicht
zu berücksichtigender Zeit nicht verlässlich.
Die Vorzeit-Regel des § 174 Abs 10 ist in der Fassung ab 1. März 2020 (`LSB40023373`) gelesen. Das Modell prüft dafür kein Datum: für
Dienstverhältnisse vor dem 1. März 2020 (`LSB40013942`) ist das Ergebnis mit einer Vorzeit nicht gelesen und nicht verlässlich.

## Lesarten

* **Dauer am Zugang:** „nach einer Dauer des Dienstverhältnisses von …“ (§ 27) und „das … zwei Jahre gedauert hat“ (§ 26 Abs 1) prüfen
  die Dauer am Tag des Zugangs der Kündigung. Der Text sagt nicht ausdrücklich, ob der Zugang oder das Ende der Frist maßgeblich ist.
* **Volle Monate:** Sechs Monate sind vollendet, wenn der Beginn um sechs Kalendermonate fortgeschritten ist (`Datum.plusMonate`). Ein
  Beginn am 31. August endet im Februar am letzten Tag des Monats.
* **Vorzeit (§ 174 Abs 10 über § 27):** Die Dienstzeiten zählen zusammen (Lesart: die vollen Monate der Vorzeit und die des laufenden
  Dienstverhältnisses werden addiert); die Lücke zählt nicht. Die vollen Monate der Vorzeit werden aus ihrem Beginn und Ende gerechnet
  (`vorzeitMonate`; der Endtag zählt mit), eine Vorzeit, die vor ihrem Beginn endet, zählt nicht. Nur eine
  Vorzeit je Dienstverhältnis wird berücksichtigt. Folge: Resttage beider Zeiten gehen verloren (zweimal elfeinhalb Monate ergeben
  22 statt 23 Monate).
* **Karenzurlaub (§ 86 Abs 1):** Die Dauer ‚ununterbrochen‘ nach § 26 Abs 1 und die Stufen des § 27 sind Rechte, die von der Dauer des
  Dienstverhältnisses abhängen. Die nicht zu berücksichtigende Zeit bis zum Zugang ist eine Eingabe in Kalendertagen
  (`ohneAnrechnungTage`); sie verschiebt den Beginn (`dauerBeginn`), danach zählen volle Monate. Was nach § 86 Abs 2 bis 5 doch zählt,
  gehört nicht in die Eingabe. Die Lücke der Vorzeit misst weiter am wirklichen Tag der Aufnahme.
* **Lücke:** „nicht mehr als sechs Wochen verstrichen“ zählt die Tage zwischen dem Ende der Vorzeit und der Aufnahme (Tag des Endes
  und Tag der Aufnahme nicht mitgezählt): höchstens 42 Tage. Das Modell prüft eine Differenz der Tage von höchstens 43.
* **§ 26 Abs 1 nennt keine Vorzeit:** Die Dauer „ununterbrochen“ zählt das eine Dienstverhältnis. Der Verweis des § 27 auf § 174 Abs 10
  gilt für die Frist; eine Übertragung auf § 26 ist Analogie und wird nicht gezogen.
* **Probe und Befristung:** Das Modell setzt ein unbefristetes Dienstverhältnis außerhalb der Probezeit voraus (§ 24 Abs 1 Z 8, Abs 2).
* **Staffel:** Die Stufen des § 27 sind wortgleich mit § 117 Gem-VBG; das Modell nutzt dieselbe Funktion
  (`SbgGVBG.Dienstverhaeltnis.kuendigungsfrist`) mit den vollen Monaten.
* **Anfechtungsfrist (§ 26 Abs 6):** sechs Monate ab Zugang, das Ende auf einem Samstag, Sonntag oder Feiertag rückt nach Art 5 EuFrÜb
  auf den nächsten Werktag (Lesart). Sie gilt nur, wenn das Magistrats-Personalvertretungsgesetz anzuwenden ist.
* **Ende der Frist:** Ab dem 1. August 2024 („mit dem Ablauf einer Kalenderwoche“) endet die Wochenfrist am Sonntag der Kalenderwoche,
  in die der Tag ‚Zugang plus n Wochen‘ fällt. Davor („mit dem Ablauf einer Woche“) übernimmt das Modell `Kuendigungstermin.endeWochen`
  mit beiden Lesarten (Spanne zwischen zwei Tagen). Monate: `Kuendigungstermin.endeMonate`.

## Befunde

* **Schriftform und Grund gelten erst nach zwei Jahren** (`formOk_nein_nach_zwei_jahren`): Kündigt die Stadt, nachdem die Dauer vollendet
  ist, ist eine nicht schriftliche Kündigung nicht zulässig (`nein`). Davor verlangt § 26 Abs 1 nichts; das Modell antwortet `offen`,
  nicht `ja`, denn aus Schweigen folgt kein „ja“. Das Gesetz bindet nur die Stadt.
* **Karenzurlaub verkürzt die Dauer** (`karenzurlaub_beispiel`): Wer am 1. März 2021 begonnen und 365 Tage nicht zu berücksichtigenden
  Karenzurlaub hatte, hat am 1. Juni 2023 eine Frist von einem statt zwei Monaten.
* **Die Fassung 2012 bis 2022 verlangte schon nach einem Jahr Schriftform und Grund** (`formOk_fassung_ein_jahr`): Eine Kündigung nach
  14 Monaten im Jahr 2022 war nach dem damaligen Wortlaut an Schriftform gebunden; nach dem geltenden Wortlaut wäre sie es noch nicht.
* **Die Stufen schließen nach oben nicht ab:** Nach 15 Jahren nennt der Text keine weitere Stufe; das Modell bleibt bei 5 Monaten.
* **Genau sechs Monate:** Ein Dienstverhältnis von genau sechs Monaten am Zugang hat zwei Wochen (`sbgmbg_frist_grenzen`).

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS: `Magistrats-Bedienstetengesetz Kündigungsfrist` und `Kündigung zwei Jahre Grund` (Justiz und
Landesverwaltungsgericht, Rechtssätze). Keine Treffer. Keine Entscheidung zu § 26 Abs 1 oder § 27 MBG gefunden.

## Nicht modelliert

* § 26 Abs 2 (Gründe: gröbliche Verletzung, Arbeitserfolg, Anfallsalter, Ruhegenuss) sind Wertungen und Tatsachen, die eigene
  Eingaben verlangen; sie stehen im Modell nicht.
* § 26 Abs 3 (Bildungskarenz ist kein Grund), Abs 4 (Anfallsalter der Frauen: Wirksamwerden erst mit dem Leistungsbeginn), Abs 5
  (Schutzfristen nach dem MSchG über § 211).
* § 174 Abs 1 bis 9 (Dienstverhinderung und Fortzahlung, Zusammenrechnung, Zuschuss, Ende des Anspruchs): eigener Baustein.
* Mehrere Vorzeiten; eine Gebietskörperschaft außerhalb der Stadt (Eingabe, keine Rechenregel).
* § 24 Abs 2 (Probe, jederzeit lösbar) und § 24 Abs 1 Z 8 (Befristung): nicht umgesetzt; die Fragen setzen ein unbefristetes Dienstverhältnis außerhalb der Probe voraus.
* Die Kündigung der Beamtinnen und Beamten (§§ 18 bis 20 MBG).

-/
-- Modultabelle: §§ 26, 27, 86, 174 Abs 10 MBG (Kündigung, Frist, Karenzurlaub, Vorzeit) | `formOk_nein_nach_zwei_jahren`, `sbgmbg_frist_grenzen`, `vorzeit_sechs_wochen`

namespace AustrianLawLean.SbgMBG.Kuendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.GemVBG (Frist)

/-- Fassung von § 26 Abs 1 „zwei Jahre“ gilt ab dem 1. Jänner 2023 (`LSB40026503`).
@key 20000806/p26/abs1 -/
def fassungZweiJahre : Datum := ⟨2023, 1, 1⟩

/-- Fassung von § 26 Abs 1 „ein Jahr“ (`LSB40013794`), vom 1. September 2012 an.
@key 20000806/p26/abs1 -/
def fassungEinJahr : Datum := ⟨2012, 9, 1⟩

/-- Die Fassung ab 1. August 2024 nennt beim Ende „Kalenderwoche“ (`LSB40028275`).
@key 20000806/p27 -/
def fassungEnde : Datum := ⟨2024, 8, 1⟩

/-- `n` volle Monate sind mit dem Tag `d` vollendet: der Beginn, um `n` Monate fortgeschritten, liegt nicht nach `d`.
@key 20000806/p27 -/
def vollendet (beginn d : Datum) (n : Nat) : Bool :=
  Datum.le (beginn.plusMonate n) d

/-- Der für die Dauer maßgebliche Beginn: der Beginn, verschoben um die Kalendertage, die nach § 86 Abs 1 nicht zu berücksichtigen sind
(Eingabe `ohneAnrechnungTage`: Zeiten eines Karenzurlaubs, die nicht nach Abs 2 bis 5 doch zählen).
@key 20000806/p86/abs1
@nicht-modelliert 20000806/p86/abs2: Karenz nach MSchG oder VKG zählt; sie gehört nicht in die Eingabe.
@nicht-modelliert 20000806/p86/abs3: Anrechenbare Karenzurlaube mit Höchstmaß von drei Jahren; in der Eingabe vom Aufrufer abgezogen.
@nicht-modelliert 20000806/p86/abs4: Antrag für die Fälle des Abs 3 Z 2; Tatsache, in der Eingabe berücksichtigt.
@nicht-modelliert 20000806/p86/abs5: Anrechnung früherer Zeiten auf die Höchstdauer; nicht gerechnet. -/
def dauerBeginn (beginn : Datum) (ohneAnrechnungTage : Nat) : Datum :=
  Datum.plusTage beginn ohneAnrechnungTage

/-- Die Frist nach § 26 Abs 1 in Monaten, wie sie am Zugang gilt: `some 24` ab 1. Jänner 2023 („zwei Jahre“), `some 12` vom
1. September 2012 bis 31. Dezember 2022 („ein Jahr“), `none` davor (nicht gelesen).
@key 20000806/p26/abs1 -/
def fristMonate (zugang : Datum) : Option Nat :=
  if Datum.le fassungZweiJahre zugang then some 24
  else if Datum.le fassungEinJahr zugang then some 12
  else none

/-- Ist die Dauer nach § 26 Abs 1 bei Zugang vollendet, greift die Form- und Grundbindung. -/
inductive Beschraenkung where
  /-- Die Dauer ist vollendet: nur schriftlich und mit Angabe des Grundes. -/
  | greift
  /-- Die Dauer ist noch nicht vollendet: § 26 Abs 1 verlangt weder Schriftform noch Grund. -/
  | greiftNicht
  /-- Vor September 2012: nicht gelesen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Ob die Beschränkung des § 26 Abs 1 bei Zugang der Kündigung gilt. Lesart: Dauer am Tag des Zugangs.
@key 20000806/p26/abs1 -/
def beschraenkung (beginn zugang : Datum) (ohneAnrechnungTage : Nat) : Beschraenkung :=
  match fristMonate zugang with
  | none => .nichtGeregelt
  | some n => if vollendet (dauerBeginn beginn ohneAnrechnungTage) zugang n then .greift else .greiftNicht

/-- Form und Grund nach § 26 Abs 1, bei Schriftform `schriftlich` und Angabe des Grundes `grundAngegeben` (Tatsachen).
`ja`: die Beschränkung greift und ist erfüllt. `nein`: sie greift und ist nicht erfüllt. `offen` sonst: ohne Beschränkung schweigt
§ 26 Abs 1 (kein `ja` aus Schweigen), oder die Fassung ist nicht gelesen. Ob der Grund nach § 26 Abs 2 trägt, ist eine Wertung und
hier nicht entschieden.
@key 20000806/p26/abs1
@nicht-modelliert 20000806/p26/abs2: Gründe nach Abs 2 sind Wertungen (gröbliche Verletzung, angemessener Arbeitserfolg) und Eingaben.
@nicht-modelliert 20000806/p26/abs3: Bildungskarenz als Kündigungsgrund ausgeschlossen; keine eigene Rechenregel.
@nicht-modelliert 20000806/p26/abs4: Anfallsalter der Frauen; Wirksamwerden erst mit dem Leistungsbeginn, eigene Tatsache.
@nicht-modelliert 20000806/p26/abs5: Schutzfristen nach dem MSchG über § 211; anderes Gesetz.
-/
def formOk (beginn zugang : Datum) (ohneAnrechnungTage : Nat) (schriftlich grundAngegeben : Bool) : Wertung :=
  match beschraenkung beginn zugang ohneAnrechnungTage with
  | .nichtGeregelt => .offen
  | .greiftNicht => .offen
  | .greift => if schriftlich && grundAngegeben then .ja else .nein

/-- Eine Vorzeit bei einer Gebietskörperschaft (§ 174 Abs 10). Alle Felder sind Tatsachen; eine Vorzeit je Dienstverhältnis. -/
structure Vorzeit where
  /-- Beginn der Vorzeit. -/
  beginn : Datum
  /-- Ende der Vorzeit. -/
  ende : Datum
  /-- Das frühere Dienstverhältnis steht zu einer Gebietskörperschaft. -/
  gebietskoerperschaft : Bool
  /-- Das frühere Dienstverhältnis wurde durch Kündigung seitens des Dienstgebers oder durch Zeitablauf aufgelöst. -/
  durchDienstgeberOderZeitablauf : Bool

/-- Die vollen Kalendermonate der Vorzeit, aus Beginn und Ende gerechnet (der Endtag zählt mit: vom 1. bis zum 31. Jänner ist ein
Monat). Endet die Vorzeit vor ihrem Beginn, sind es null.
@key 20000806/p174/abs10 -/
def vorzeitMonate (v : Vorzeit) : Nat :=
  let bis := Datum.folgetag v.ende
  let diff := (bis.jahr * 12 + bis.monat) - (v.beginn.jahr * 12 + v.beginn.monat)
  if Datum.le (v.beginn.plusMonate diff) bis then diff else diff - 1

/-- Die Vorzeit wird der Dauer zugerechnet: Gebietskörperschaft, Auflösung durch den Dienstgeber oder Zeitablauf, und höchstens
sechs Wochen (42 Tage) Lücke zwischen Ende und Aufnahme (Tage zwischen beiden nicht mitgezählt; Differenz der Tage höchstens 43).
@key 20000806/p174/abs10
@nicht-modelliert 20000806/p174/abs1: Dienstverhinderung und Fortzahlung des Monatsbezugs; eigener Baustein.
@nicht-modelliert 20000806/p174/abs2: Verlängerung wegen Kriegsopferrente; Tatsache, nicht gerechnet.
@nicht-modelliert 20000806/p174/abs3: Zuschuss zum Krankengeld; Geldrechnung außerhalb dieses Moduls.
@nicht-modelliert 20000806/p174/abs4: Ende des Anspruchs mit dem Dienstverhältnis; kein eigener Rechenschritt.
@nicht-modelliert 20000806/p174/abs5: Zusammenrechnung von Verhinderungen innerhalb von 36 Monaten; eigener Baustein.
@nicht-modelliert 20000806/p174/abs6: Unfall im Dienst; Ermessen nach dem Text, Eingabe.
@nicht-modelliert 20000806/p174/abs7: Dienstverhinderung aus wichtigem Grund; Geldrechnung außerhalb dieses Moduls.
@nicht-modelliert 20000806/p174/abs8: Beschäftigungsverbot nach dem MSchG; anderes Gesetz.
@nicht-modelliert 20000806/p174/abs9: 365-Tage-Grenze und Verständigung; eigener Baustein. -/
def zurechenbar (v : Vorzeit) (aufnahme : Datum) : Bool :=
  v.gebietskoerperschaft && v.durchDienstgeberOderZeitablauf && Datum.le v.beginn v.ende && Datum.le v.ende aufnahme
    && (Datum.toTag aufnahme - Datum.toTag v.ende ≤ 43)

/-- Ist die Dauer mit `n` Monaten vollendet, mit einer zurechenbaren Vorzeit (§ 174 Abs 10; Lesart: die vollen Monate beider Zeiten
addieren sich). Die Vorzeit zählt `vorzeitMonate` Monate, es fehlen dann `n - vorzeitMonate` Monate im laufenden Dienstverhältnis, gezählt
ab `dauerBeginn` (§ 86 Abs 1). Die Lücke zur Vorzeit misst am wirklichen Beginn.
@key 20000806/p27 -/
def vollendetMit (beginn d : Datum) (ohneAnrechnungTage : Nat) (vorzeit : Option Vorzeit) (n : Nat) : Bool :=
  let ab := dauerBeginn beginn ohneAnrechnungTage
  match vorzeit with
  | some v => if zurechenbar v beginn then vollendet ab d (n - vorzeitMonate v) else vollendet ab d n
  | none => vollendet ab d n

/-- Die Stufen des § 27: „weniger als 6 Monaten 1 Woche“, „6 Monaten 2 Wochen“, „1 Jahr 1 Monat“, „2 Jahren 2 Monate“,
„5 Jahren 3 Monate“, „10 Jahren 4 Monate“, „15 Jahren 5 Monate“. Nach 15 Jahren keine weitere Stufe (Lesart: es bleibt bei 5 Monaten).
Die Staffel ist die des § 117 Gem-VBG (`SbgGVBG.Dienstverhaeltnis.kuendigungsfrist`), gerechnet mit der höchsten erreichten Schwelle.
`none`: Zugang vor dem 1. September 2012 (nicht gelesen).
@key 20000806/p27 -/
def kuendigungsfristMit (beginn zugang : Datum) (ohneAnrechnungTage : Nat) (vorzeit : Option Vorzeit) : Option Frist :=
  let voll := vollendetMit beginn zugang ohneAnrechnungTage vorzeit
  if !Datum.le fassungEinJahr zugang then none
  else some <| AustrianLawLean.SbgGVBG.Dienstverhaeltnis.kuendigungsfrist <|
    if voll 180 then 180
    else if voll 120 then 120
    else if voll 60 then 60
    else if voll 24 then 24
    else if voll 12 then 12
    else if voll 6 then 6
    else 0

/-- Die Stufen des § 27 ohne Vorzeit. -/
def kuendigungsfrist (beginn zugang : Datum) (ohneAnrechnungTage : Nat) : Option Frist :=
  kuendigungsfristMit beginn zugang ohneAnrechnungTage none

/-- Der Sonntag der Kalenderwoche, in die der Tag `n` Wochen nach dem Zugang fällt: Ende „mit dem Ablauf einer Kalenderwoche“.
@key 20000806/p27 -/
def endeKalenderwoche (zugang : Datum) (n : Nat) : Ende :=
  let t := Datum.toTag zugang + 7 * n
  Ende.am (t + (6 - Datum.wochentag (Datum.ofTag t)))

/-- Das Ende der Kündigungsfrist nach § 27, mit der Vorzeit (sinngemäß nach § 174 Abs 10). Wochen: ab 1. August 2024 mit der
Kalenderwoche, davor „mit dem Ablauf einer Woche“ (beide Lesarten). Monate: mit dem Kalendermonat. `none` vor dem 1. September 2012.
@key 20000806/p27 -/
def kuendigungsende (beginn zugang : Datum) (ohneAnrechnungTage : Nat) (vorzeit : Option Vorzeit) : Option Ende :=
  (kuendigungsfristMit beginn zugang ohneAnrechnungTage vorzeit).map fun
    | .wochen n =>
      if Datum.le fassungEnde zugang then endeKalenderwoche zugang n
      else AustrianLawLean.Grundlagen.Kuendigungstermin.endeWochen zugang n
    | .monate n => Ende.am (Datum.toTag (AustrianLawLean.Grundlagen.Kuendigungstermin.endeMonate zugang n))

/-! ## Beispiele und Sätze -/

/-- Die Grenzen der Stufen: sechs Monate sind vollendet am Tag des sechsten Monatstags, nicht einen Tag früher.
@key 20000806/p27 -/
theorem sbgmbg_frist_grenzen :
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2020, 8, 31⟩ 0 = some (.wochen 1) ∧
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2020, 9, 1⟩ 0 = some (.wochen 2) ∧
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2021, 3, 1⟩ 0 = some (.monate 1) ∧
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2022, 2, 28⟩ 0 = some (.monate 1) ∧
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2022, 3, 1⟩ 0 = some (.monate 2) ∧
    kuendigungsfrist ⟨2010, 3, 1⟩ ⟨2012, 8, 31⟩ 0 = none := by decide +kernel

/-- § 86 Abs 1: Beginn 1. März 2021, Zugang 1. Juni 2023. Ohne Karenzurlaub zwei Monate und Schriftform; mit 365 nicht zu
berücksichtigenden Tagen nur 15 Monate, also ein Monat und keine Bindung nach § 26 Abs 1 (`offen`).
@key 20000806/p86/abs1 -/
theorem karenzurlaub_beispiel :
    kuendigungsfrist ⟨2021, 3, 1⟩ ⟨2023, 6, 1⟩ 0 = some (.monate 2) ∧
    formOk ⟨2021, 3, 1⟩ ⟨2023, 6, 1⟩ 0 false false = .nein ∧
    kuendigungsfrist ⟨2021, 3, 1⟩ ⟨2023, 6, 1⟩ 365 = some (.monate 1) ∧
    formOk ⟨2021, 3, 1⟩ ⟨2023, 6, 1⟩ 365 false false = .offen := by decide +kernel

/-- Volle Monate der Vorzeit: der Endtag zählt mit; eine Vorzeit mit Ende vor dem Beginn zählt nicht.
@key 20000806/p174/abs10 -/
theorem vorzeit_monate :
    vorzeitMonate ⟨⟨2020, 1, 1⟩, ⟨2020, 1, 31⟩, true, true⟩ = 1 ∧ vorzeitMonate ⟨⟨2020, 1, 1⟩, ⟨2020, 1, 30⟩, true, true⟩ = 0 ∧
    vorzeitMonate ⟨⟨2020, 1, 1⟩, ⟨2021, 11, 30⟩, true, true⟩ = 23 ∧ vorzeitMonate ⟨⟨2021, 1, 15⟩, ⟨2021, 3, 14⟩, true, true⟩ = 2 ∧
    vorzeitMonate ⟨⟨2021, 1, 15⟩, ⟨2021, 3, 13⟩, true, true⟩ = 1 ∧ vorzeitMonate ⟨⟨2021, 3, 1⟩, ⟨2020, 1, 1⟩, true, true⟩ = 0 ∧
    zurechenbar ⟨⟨2021, 3, 1⟩, ⟨2020, 1, 1⟩, true, true⟩ ⟨2020, 1, 2⟩ = false := by decide +kernel

/-- Die Lücke der Vorzeit: Ende 1. März 2020, Aufnahme 12. April 2020 (41 Tage dazwischen) und 13. April 2020 (42) zählen,
14. April 2020 (43) nicht.
@key 20000806/p174/abs10 -/
theorem vorzeit_sechs_wochen :
    zurechenbar ⟨⟨2010, 1, 1⟩, ⟨2020, 3, 1⟩, true, true⟩ ⟨2020, 4, 12⟩ = true ∧
    zurechenbar ⟨⟨2010, 1, 1⟩, ⟨2020, 3, 1⟩, true, true⟩ ⟨2020, 4, 13⟩ = true ∧
    zurechenbar ⟨⟨2010, 1, 1⟩, ⟨2020, 3, 1⟩, true, true⟩ ⟨2020, 4, 14⟩ = false := by decide

/-- Eine Vorzeit, die der Dienstnehmer selbst gekündigt hat, zählt nicht (§ 174 Abs 10: Kündigung seitens des Dienstgebers oder
Zeitablauf).
@key 20000806/p174/abs10 -/
theorem vorzeit_nur_dienstgeber :
    zurechenbar ⟨⟨2010, 1, 1⟩, ⟨2020, 3, 1⟩, true, false⟩ ⟨2020, 3, 2⟩ = false := by decide

/-- Nicht-Leerheit: eine zurechenbare Vorzeit verlängert die Dauer. Ohne Vorzeit ergibt der 1. Jänner 2022 bis 1. Juni 2023
(17 Monate) einen Monat. Mit einer Vorzeit von 23 vollen Monaten (1. Jänner 2020 bis 30. November 2021, Lücke 31 Tage) sind es
40 Monate, und die Stufe ist zwei Monate.
@key 20000806/p27 -/
theorem vorzeit_verlaengert_stufe :
    kuendigungsfristMit ⟨2022, 1, 1⟩ ⟨2023, 6, 1⟩ 0 none = some (.monate 1) ∧
    kuendigungsfristMit ⟨2022, 1, 1⟩ ⟨2023, 6, 1⟩ 0
        (some ⟨⟨2020, 1, 1⟩, ⟨2021, 11, 30⟩, true, true⟩) = some (.monate 2) := by decide +kernel

/-- Wer nach zwei anrechenbaren Jahren nicht schriftlich kündigt, für den ist die Form nicht gewahrt.
@key 20000806/p26/abs1 -/
theorem formOk_nein_nach_zwei_jahren (beginn zugang : Datum) (ohne : Nat) (grund : Bool)
    (hf : Datum.le fassungZweiJahre zugang = true) (hd : vollendet (dauerBeginn beginn ohne) zugang 24 = true) :
    formOk beginn zugang ohne false grund = .nein := by
  unfold formOk beschraenkung fristMonate
  simp [hf, hd]

example : formOk ⟨2020, 1, 1⟩ ⟨2024, 1, 1⟩ 0 false true = .nein :=
  formOk_nein_nach_zwei_jahren _ _ _ _ (by decide) (by decide +kernel)

/-- Nicht-Leerheit: nach zwei Jahren schriftlich mit Grund ist `ja`, ohne Schriftform `nein`; vor zwei Jahren `offen`.
@key 20000806/p26/abs1 -/
theorem formOk_beispiele :
    formOk ⟨2020, 1, 1⟩ ⟨2024, 1, 1⟩ 0 true true = .ja ∧
    formOk ⟨2020, 1, 1⟩ ⟨2024, 1, 1⟩ 0 true false = .nein ∧
    formOk ⟨2020, 1, 1⟩ ⟨2020, 6, 1⟩ 0 false false = .offen := by decide +kernel

/-- Die Fassung bis 2022: „ein Jahr“. Eine Kündigung nach 14 Monaten im Jahr 2022 war nach dem damaligen Wortlaut an Schriftform
und Grund gebunden (`nein` ohne Schriftform); nach dem geltenden Wortlaut, der zwei Jahre verlangt, wäre sie es noch nicht (`offen`).
@key 20000806/p26/abs1 -/
theorem formOk_fassung_ein_jahr :
    formOk ⟨2021, 6, 1⟩ ⟨2022, 8, 1⟩ 0 false false = .nein ∧
    formOk ⟨2021, 6, 1⟩ ⟨2023, 5, 1⟩ 0 false false = .offen := by decide +kernel

/-- Vor September 2012 ist die Fassung nicht gelesen: `offen`.
@key 20000806/p26/abs1 -/
theorem formOk_vor_2012 :
    formOk ⟨2000, 1, 1⟩ ⟨2010, 1, 1⟩ 0 false false = .offen := by decide +kernel

/-- Ende nach der Fassung ab 1. August 2024: Zugang Montag, 2. September 2024, eine Woche; die Frist endet mit der Kalenderwoche
am Sonntag, dem 15. September (nicht am Montag, dem 9.). Zugang Sonntag, 8. September: ebenfalls 15. September.
@key 20000806/p27 -/
theorem kuendigungsende_beispiel :
    kuendigungsende ⟨2024, 8, 1⟩ ⟨2024, 9, 2⟩ 0 none = some (Ende.am (Datum.toTag ⟨2024, 9, 15⟩)) ∧
    kuendigungsende ⟨2024, 8, 1⟩ ⟨2024, 9, 8⟩ 0 none = some (Ende.am (Datum.toTag ⟨2024, 9, 15⟩)) := by
  decide +kernel

/-- Die Monatsfrist endet auch vor 2024 am Monatsende (Wortlaut „eines Kalendermonats“ unverändert): Zugang 15. Juni 2021 bei
Beginn 1. Mai 2020 (über ein Jahr, unter zwei Jahren: eine Frist von einem Monat), Ende 31. Juli 2021.
@key 20000806/p27 -/
theorem kuendigungsende_monat_vor_2024 :
    kuendigungsende ⟨2020, 5, 1⟩ ⟨2021, 6, 15⟩ 0 none = some (Ende.am (Datum.toTag ⟨2021, 7, 31⟩)) := by
  decide +kernel

/-- Vor dem 1. August 2024 („Ablauf einer Woche“): zwei Wochen ab Montag, 1. Juli 2024, enden zwischen dem 15. und dem 21. Juli.
Vor September 2012 `none`.
@key 20000806/p27 -/
theorem kuendigungsende_vor_2024 :
    kuendigungsende ⟨2024, 1, 1⟩ ⟨2024, 7, 1⟩ 0 none
      = some (Ende.offen (Datum.toTag ⟨2024, 7, 15⟩) (Datum.toTag ⟨2024, 7, 21⟩)) ∧
    kuendigungsende ⟨2010, 1, 1⟩ ⟨2012, 8, 31⟩ 0 none = none := by decide +kernel

/-- Ende der Anfechtungsfrist (§ 26 Abs 6): sechs Monate ab dem Zugang der Kündigung; auf einem Samstag, Sonntag oder
Feiertag nach Art 5 EuFrÜb der nächste Werktag (Lesart).
@key 20000806/p26/abs6 -/
def anfechtungsEnde (zugang : Datum) : Ende :=
  let d := zugang.plusMonate 6
  Regel.zivilrecht.ende (argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr d.jahr d.monat d.tag)

/-- Ist die Anfechtung der Kündigung vor Gericht am Tag `klage` rechtzeitig (§ 26 Abs 6)? Die Frist gilt für Vertragsbedienstete, auf
die das Magistrats-Personalvertretungsgesetz anzuwenden ist (`personalvertretung`); sonst sagt § 26 Abs 6 nichts (`offen`).
@key 20000806/p26/abs6 -/
def anfechtungRechtzeitig (personalvertretung : Bool) (zugang klage : Datum) : Wertung :=
  if !personalvertretung then .offen
  else (anfechtungsEnde zugang).rechtzeitig (AustrianLawLean.AVG.Fristen.tagNr klage.jahr klage.monat klage.tag)

/-- Zugang 15. März 2027: rechtzeitig bis 15. September 2027 (Mittwoch), am 16. nicht mehr. Zugang 2. Juli 2026: das Ende fällt auf
Samstag, 2. Jänner 2027, und rückt auf Montag, 4. Jänner. Ohne Personalvertretung `offen`.
@key 20000806/p26/abs6 -/
theorem sbgmbg_anfechtung_beispiele :
    anfechtungRechtzeitig true ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = .ja ∧
      anfechtungRechtzeitig true ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = .nein ∧
      anfechtungRechtzeitig true ⟨2026, 7, 2⟩ ⟨2027, 1, 4⟩ = .ja ∧
      anfechtungRechtzeitig true ⟨2026, 7, 2⟩ ⟨2027, 1, 5⟩ = .nein ∧
      anfechtungRechtzeitig false ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ = .offen := by decide +kernel

/-- Nach einer anrechenbaren Dauer von mindestens zwei Jahren beträgt die Frist mindestens zwei Monate (Zugang ab September 2012).
@key 20000806/p27 -/
theorem frist_nach_zwei_jahren_mindestens_zwei_monate (beginn zugang : Datum) (ohne : Nat)
    (hf : Datum.le fassungEinJahr zugang = true) (hd : vollendet (dauerBeginn beginn ohne) zugang 24 = true) :
    ∃ n, kuendigungsfrist beginn zugang ohne = some (.monate n) ∧ 2 ≤ n := by
  unfold kuendigungsfrist kuendigungsfristMit vollendetMit
  unfold AustrianLawLean.SbgGVBG.Dienstverhaeltnis.kuendigungsfrist
  by_cases h180 : vollendet (dauerBeginn beginn ohne) zugang 180 = true
  · exact ⟨5, by simp [hf, h180], by decide⟩
  · by_cases h120 : vollendet (dauerBeginn beginn ohne) zugang 120 = true
    · exact ⟨4, by simp [hf, h180, h120], by decide⟩
    · by_cases h60 : vollendet (dauerBeginn beginn ohne) zugang 60 = true
      · exact ⟨3, by simp [hf, h180, h120, h60], by decide⟩
      · exact ⟨2, by simp [hf, h180, h120, h60, hd], by decide⟩

example : ∃ n, kuendigungsfrist ⟨2020, 1, 1⟩ ⟨2024, 1, 1⟩ 0 = some (.monate n) ∧ 2 ≤ n :=
  frist_nach_zwei_jahren_mindestens_zwei_monate _ _ _ (by decide) (by decide +kernel)

/-- Elf Monate sind noch zwei Wochen. Eine Vorzeit darf am Aufnahmetag enden und nur einen Tag dauern, aber nicht danach enden. Endet die
Anfechtungsfrist am Karfreitag (26. März 2027), ist offen, ob sie weiterläuft. -/
theorem sbgmbg_randfaelle :
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2021, 2, 1⟩ 0 = some (.wochen 2) ∧
    zurechenbar ⟨⟨2020, 3, 1⟩, ⟨2020, 3, 1⟩, true, true⟩ ⟨2020, 3, 1⟩ = true ∧
    zurechenbar ⟨⟨2020, 1, 1⟩, ⟨2020, 3, 2⟩, true, true⟩ ⟨2020, 3, 1⟩ = false ∧
    anfechtungRechtzeitig true ⟨2026, 9, 26⟩ ⟨2027, 3, 30⟩ = .offen := by decide +kernel

end AustrianLawLean.SbgMBG.Kuendigung
