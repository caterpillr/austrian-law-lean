import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.Wertung

/-!
# Atomhaftungsgesetz 1999: Deckung, Höchstbetrag, Verjährung und Strafen (§§ 6, 7, 10, 11, 20, 25 AtomHG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 10003613, CC BY 4.0. Dokumentnummern:
§ 6 `NOR40021346` (seit 1. Jänner 2002), § 7 `NOR40021347` (seit 1. Jänner 2002),
§ 10 `NOR40041918` (seit 12. Juni 2003), § 11 `NOR40021349` (seit 1. Jänner 2002), § 20 `NOR12040244` (seit 1. Jänner 1999, unverändert), § 25 `NOR40021350` (seit 1. Jänner 2002), § 29 `NOR40021351` (Anwendungsbereich der Fassung 2001).

Zitate (Wortlaut des RIS):
* **§ 6 Abs 2 Satz 1:** „Die Haftpflichtversicherung muß mindestens den Betrag von 406 000 000 Euro je Versicherungsfall zuzüglich
  40 600 000 Euro für Zinsen und Kosten, für Versuchs- oder Forschungsreaktoren aber den Betrag von 40 600 000 Euro je
  Versicherungsfall zuzüglich 4 060 000 Euro für Zinsen und Kosten, abdecken.“
* **§ 7 Abs 2:** „Die Haftpflichtversicherung muß mindestens den Betrag von 40 600 000 Euro je Versicherungsfall zuzüglich
  4 060 000 Euro für Zinsen und Kosten, für Ausgangsmaterial aber den Betrag von 4 060 000 Euro je Versicherungsfall zuzüglich
  406 000 Euro für Zinsen und Kosten, abdecken.“
* **§ 10 Abs 2 Satz 1:** „Für Radionuklide mit einer Aktivität von mehr als 370 Gigabecquerel muß diese Vorsorge jedenfalls in
  einer Haftpflichtversicherung mit einer Versicherungssumme von mindestens 4 060 000 Euro je Versicherungsfall bestehen.“
* **§ 10 Abs 4:** „Eine Verpflichtung zur Deckungsvorsorge besteht nicht, wenn der Bund, ein Land, ein Gemeindeverband oder eine
  Ortsgemeinde mit mehr als 50 000 Einwohnern Halter des Radionuklides ist.“
* **§ 11 Abs 4 Satz 2:** „Diese Ansprüche sind der Höhe nach mit dem Betrag von höchstens 40 600 Euro je Person begrenzt.“
* **§ 20 Satz 1 (Auszug):** „Ersatzansprüche nach diesem Bundesgesetz verjähren in drei Jahren von dem Tag an, an dem der
  Ersatzberechtigte vom Schaden und vom Haftpflichtigen Kenntnis erlangt hat, … aber in 30 Jahren seit dem Eintritt des Schadens.“
* **§ 20 Satz 2:** „Für den Ersatz der Kosten von Vorbeugemaßnahmen beginnen diese Fristen frühestens in dem Zeitpunkt, in dem der
  Geschädigte die Kosten getragen hat.“
* **§ 25 Abs 1 (Auszug):** „… ist mit Geldstrafe bis zu 36 000 Euro zu bestrafen.“
* **§ 25 Abs 2 (Auszug, Schlussteil):** „… ist mit Geldstrafe bis zu 3 600 Euro zu bestrafen.“
* **§ 29 Abs 1 Satz 2:** „Es ist auf Schäden anzuwenden, die nach diesem Zeitpunkt verursacht werden.“
* **§ 29 Abs 4:** „§ 11 in der in Abs. 3 genannten Fassung ist auf Schadensereignisse anzuwenden, die sich nach dem 31. Dezember
  2001 ereignet haben. § 25 in der in Abs. 3 genannten Fassung ist auf strafbare Handlungen anzuwenden, die nach dem 31. Dezember
  2001 begangen worden sind.“

Beträge sind in Cent (ganze Zahlen), Zeiten als Datum. Wo eine Fassung nicht modelliert ist, steht `none` bzw. das Ergebnis
`nichtGeregelt`; für die älteren Fassungen liegt der Wortlaut hier nicht vor.

## Geltungsbeginn

Das Gesetz gilt für Schäden, die nach dem 1. Jänner 1999 verursacht werden (§ 29 Abs 1). Die Fassung von 2002 gilt für Ereignisse
und Taten ab dem 1. Jänner 2002 (§ 29 Abs 4) und die von 2003 für § 10 ab dem 12. Juni 2003. Die Stichtage stehen als
`stichtag2002` und `stichtag2003` im Modul; vor dem jeweiligen Stichtag liefern die Funktionen `none`, `nichtGeregelt` oder `offen`,
weil die älteren Beträge und Fristen hier nicht vorliegen.

## Lesarten (nicht im Wortlaut entschieden)

* **Zwei Teile der Deckung (§§ 6 Abs 2, 7 Abs 2).** Hauptbetrag und Zinsen und Kosten sind je für sich mindestens zu decken; das
  Modell prüft beide Teile getrennt. Dass der Mindestbetrag je Versicherungsfall genau so zu verstehen ist, ist eine Lesart.
* **Verjährung (§ 20 Satz 1).** Der Wortlaut ist für den Fall einer strafbaren Handlung mehrdeutig („ohne Rücksicht auf diese
  Kenntnis … aber in 30 Jahren“). Das Modell sagt deshalb nur „nein“ (noch nicht verjährt) bis zum Ende der drei Jahre ab der
  Kenntnis; das ist in jeder Lesart richtig. Nach dem Ende der drei Jahren steht „offen“, denn Hemmung und Unterbrechung nach dem
  ABGB werden nicht geprüft. Das Modell sagt nie „verjährt“.
* **Ende der Frist (§ 20 Satz 1 mit dem Kalender).** Die Verschiebung an Samstagen, Sonntagen und Feiertagen folgt Art 5 EuFrÜb
  (`Regel.zivilrecht`), wie bei den anderen Haftungsgesetzen des Kalenders. Die Hemmung im Frühjahr 2020 (§§ 1, 2 1. COVID-19-JuBG)
  wirkt über `HemmungFruehjahr2020`.
* **Höchstbetrag je Person (§ 11 Abs 4).** „Diese Ansprüche“ nimmt sowohl den Verdienstentgang als auch die angemessene
  Entschädigung der Beeinträchtigungen auf; die Begrenzung gilt je Person insgesamt (Lesart).
* **Öffentliche Halter (§ 10 Abs 4).** Die Befreiung gilt für den Halter selbst, nicht für Dritte, denen er das Radionuklid überlässt.

## Nicht modelliert

* **§ 6 Abs 1 und § 7 Abs 1, Versicherungspflicht und Sicherstellung (Art und Umfang der Versicherung, Kriegsklausel).** Die
  Zehn-Jahres-Frist nach Betriebsende ist unten als Ende gerechnet; die Versicherungsbedingungen, der Versicherer und die
  Kriegsklausel sind Tatsachen ohne Rechenregel und werden nicht geprüft.
* **§ 6 Abs 3 und § 7 Abs 4 (Haftungserklärung von Bund und Land).** Die Befreiung von der Versicherungspflicht ist nur als Tatsache
  bekannt, nicht als Wertung; Ermächtigung des Bundesministers für Finanzen nicht geprüft.
* **§ 8 (Versicherer, Mitteilung an die Finanzmarktaufsicht).** Zuständigkeiten, keine Rechtsfolge für Betroffene.
* **§ 9 Abs 2 (Sorgfaltsbeweis des Halters).** Ein Beweis der Sorgfalt ist eine Tatfrage ohne Rechenregel.
* **§ 11 Abs 1 bis 3 (Wiederherstellung, Rettungskosten).** Wert- und Gefahrfragen; keine Rechenregel im Wortlaut.
* **§ 12 (Verursachungsvermutung), § 13 (Auskunftspflichten), § 15, § 16, § 17, § 18, § 19 (Rückgriff).** Zurechnungs- und
  Beweisregeln, keine Beträge und keine Fristen.
* **§ 21 (Unwirksamkeit: Schäden an der Person).** Nur als Verbot eines Ausschlusses zu lesen; ein Vertrag wird nicht geprüft.
* **§ 22 bis § 24 (Gerichtsstand, anzuwendendes Recht, Direktklage).** Verfahren und Kollisionsrecht.
* **§ 25 (Verfolgungsverjährung und Strafbemessung nach dem VStG).** Das Modell gibt nur den Höchstbetrag, nicht die Verfolgung oder die Bemessung; `Strafe` sagt nichts über den Tatbestand des Halters oder Beförderers, der nicht Verwaltungsübertreter ist.
* **§ 30 (Bericht an den Nationalrat), § 31 (Außerkrafttreten), § 28 (Vollziehung).** Keine Rechtsfolge für Betroffene.

## Spannungen

Keine. Für die Anwendung auf Betroffene ist die Rechtsprechung abzufragen (siehe Abschnitt Rechtsprechung).

## Rechtsprechung

Abfragen (Stichwort „Atomhaftungsgesetz“ und Kürzel „AtomHG“, alle Gerichte) sind in `RIS-WANT.md` angefordert; die Antworten
stehen im Prüfblatt. Bis dahin ist kein Rechtssatz zu einem Paragraphen dieses Moduls belegt.

## Befunde

* Die Deckungssumme einer Betriebsbewilligung ist mit den Beträgen des Gesetzes genau dann ausreichend, wenn beide Teile erreicht
  sind (`betrieb_deckung_grenze`).
* Der Halter eines Radionuklids mit mehr als 370 Gigabecquerel hat die Pflicht zur Haftpflichtversicherung ausdrücklich
  (`radionuklid_schwelle`); Bund, Länder, Gemeindeverbände und Ortsgemeinden über 50 000 Einwohnern haben sie nicht
  (`radionuklid_befreit`).
* Der Höchstbetrag je Person gilt nur für Ereignisse ab dem 1. Jänner 2002; für frühere Ereignisse ist das Ergebnis `nichtGeregelt`
  (`hoechstbetrag_stichtag`).
* Die Verjährung nach § 20 gibt nie „verjährt“ aus; nach dem Ende der drei Jahre ist das Ergebnis „offen“
  (`verjaehrung_grenze_atomhg`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 6, 7, 10, 11, 20, 25 AtomHG, Versicherungsbeträge und Verjährung | `betrieb_deckung_grenze`, `radionuklid_schwelle`, `verjaehrung_grenze_atomhg`

namespace AustrianLawLean.AtomHG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 6 und § 7: Mindestdeckung (Beträge in Cent) -/

/-- Art des Reaktors nach § 6 Abs 2 (Kernanlage oder Versuchs- beziehungsweise Forschungsreaktor). -/
inductive Anlageart where
  | kernanlage
  | versuchsOderForschungsreaktor

/-- Stichtag der Fassung von 2002 der §§ 6, 7, 11 und 25 (Ereignisse und Taten ab dem 1. Jänner 2002, § 29 Abs 4). -/
def stichtag2002 : Datum := ⟨2002, 1, 1⟩

/-- Stichtag der Fassung von 2003 des § 10 (ab 12. Juni 2003, Dokument `NOR40041918`). -/
def stichtag2003 : Datum := ⟨2003, 6, 12⟩

/-- Stichtag des Inkrafttretens (§ 29 Abs 1): Schäden ab dem 1. Jänner 1999. -/
def stichtag1999 : Datum := ⟨1999, 1, 1⟩

/-- Hauptbetrag der Mindestdeckung eines Betriebsunternehmers je Versicherungsfall (§ 6 Abs 2): 406 000 000 Euro bzw.
    40 600 000 Euro für Versuchs- oder Forschungsreaktoren, in Cent. -/
def betriebHauptbetrag : Anlageart → Nat
  | .kernanlage => 40600000000
  | .versuchsOderForschungsreaktor => 4060000000

/-- Zinsen und Kosten der Mindestdeckung eines Betriebsunternehmers (§ 6 Abs 2): 40 600 000 Euro bzw. 4 060 000 Euro, in Cent. -/
def betriebZinsKosten : Anlageart → Nat
  | .kernanlage => 4060000000
  | .versuchsOderForschungsreaktor => 406000000

/-- Art des beförderten Materials nach § 7 Abs 2. -/
inductive Material where
  | kernmaterial
  | ausgangsmaterial

/-- Hauptbetrag der Mindestdeckung eines Beförderers je Versicherungsfall (§ 7 Abs 2), in Cent. -/
def befoerdererHauptbetrag : Material → Nat
  | .kernmaterial => 4060000000
  | .ausgangsmaterial => 406000000

/-- Zinsen und Kosten der Mindestdeckung eines Beförderers (§ 7 Abs 2), in Cent. -/
def befoerdererZinsKosten : Material → Nat
  | .kernmaterial => 406000000
  | .ausgangsmaterial => 40600000

/-- Die Versicherung deckt die Mindestbeträge (§§ 6 Abs 2, 7 Abs 2), Hauptbetrag und Zinsen und Kosten je für sich
    (Lesart, siehe Kopf). Die Versicherungssumme ist eine Tatsache, kein Ermessen. -/
def deckungAusreichend (hauptbetrag zinsKosten minHaupt minZins : Nat) : Bool :=
  decide (minHaupt ≤ hauptbetrag) && decide (minZins ≤ zinsKosten)

/-- Wie `deckungAusreichend`, aber nur für Verträge ab dem Stichtag 2002 (§§ 6 Abs 2, 7 Abs 2 in der Fassung von 2002). Davor `none`:
    die Beträge der älteren Fassung liegen hier nicht vor. -/
def deckungAusreichendAm (tag : Datum) (hauptbetrag zinsKosten minHaupt minZins : Nat) : Option Bool :=
  if tag.lt stichtag2002 then none else some (deckungAusreichend hauptbetrag zinsKosten minHaupt minZins)

/-! ## § 10: Radionuklide -/

/-- Halter eines Radionuklids (§ 2 Z 5), soweit das Gesetz nach § 10 Abs 4 unterscheidet. -/
inductive Halter where
  | bundOderLand
  | gemeindeverband
  | ortsgemeinde (einwohner : Nat)
  | andere

/-- § 10 Abs 4: keine Deckungspflicht für Bund, Land, Gemeindeverband und Ortsgemeinden mit mehr als 50 000 Einwohnern. -/
def befreit : Halter → Bool
  | .bundOderLand => true
  | .gemeindeverband => true
  | .ortsgemeinde n => decide (50000 < n)
  | .andere => false

/-- Die Schwelle des § 10 Abs 2 von 370 Gigabecquerel, in Megabecquerel (1 GBq = 1 000 MBq), damit sie ganzzahlig bleibt. -/
def radionuklidSchwelleMBq : Nat := 370000

/-- Deckungspflicht des Halters eines Radionuklids. Befreit (Abs 4): „nein“. Mehr als 370 Gigabecquerel (Abs 2): „ja“, eine
    Haftpflichtversicherung mit mindestens 4 060 000 Euro. Darunter: „offen“, denn Abs 1 verlangt nur eine Vorsorge „wie sie im redlichen Geschäftsverkehr üblich sind“, deren Ausmaß der Text nicht bestimmt. Die Befreiung steht zuerst. -/
def radionuklidDeckung (h : Halter) (aktivitaetMBq : Nat) : Wertung :=
  if befreit h then .nein
  else if decide (radionuklidSchwelleMBq < aktivitaetMBq) then .ja
  else .offen

/-- Mindestversicherungssumme des Halters nach § 10 Abs 2 je Versicherungsfall, in Cent. -/
def radionuklidVersicherungssumme : Nat := 406000000

/-- Wie `radionuklidDeckung`, aber für Halter ab dem Stichtag 2003 (§ 10 in der Fassung von 2003). Davor `offen`: die ältere
    Fassung ist hier nicht geprüft. -/
def radionuklidDeckungAm (tag : Datum) (h : Halter) (aktivitaetMBq : Nat) : Wertung :=
  if tag.lt stichtag2003 then .offen else radionuklidDeckung h aktivitaetMBq

/-! ## § 11 Abs 4: Höchstbetrag je Person -/

/-- Höchstbetrag je Person nach § 11 Abs 4 Satz 2: 40 600 Euro, in Cent. -/
def personenHoechstbetrag : Nat := 4060000

/-- Ergebnis der Begrenzung nach § 11 Abs 4: ein Betrag, oder nicht geregelt. -/
inductive Begrenzung where
  | betrag (cent : Nat)
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 11 Abs 4 Satz 2 gilt für Schadensereignisse nach dem 31. Dezember 2001 (§ 29 Abs 4). Für frühere Ereignisse steht die
    Fassung von 1999 im Gesetz, die hier nicht vorliegt: `nichtGeregelt`. Sonst wird der Anspruch auf den Höchstbetrag je Person
    gekürzt. -/
def ersatzBegrenzt (ereignis : Datum) (anspruch : Nat) : Begrenzung :=
  if ereignis.lt stichtag2002 then .nichtGeregelt
  else .betrag (min anspruch personenHoechstbetrag)

/-! ## § 6 Abs 1: Zehn Jahre nach Betriebsende -/

/-- § 6 Abs 1 Satz 1: Die Haftpflichtversicherung ist „zumindest bis zum Ablauf von zehn Jahren nach Beendigung des Betriebs“
    aufrechtzuerhalten. Das Ende rechnet der Kalender; die Verschiebungsregel ist ein Parameter (offene Lesart). -/
def nachhaftungEnde (r : Regel) (kal : Fristkalender) (betriebsEnde : Datum) : Option Ende :=
  if betriebsEnde.lt ⟨2000, 1, 1⟩ then none
  else some (r.ende kal (betriebsEnde.plusJahre 10).toTag)

/-! ## § 20: Verjährung -/

/-- Der Tag, mit dem die drei Jahre des § 20 Satz 1 beginnen. Für Vorbeugekosten (§ 20 Satz 2) beginnt die Frist frühestens mit der
    Zahlung: der spätere der beiden Tage zählt. `zahlung` ist `none`, wenn es keine Vorbeugekosten sind. -/
def verjaehrungsBeginn (kenntnis : Datum) (zahlung : Option Datum) : Datum :=
  match zahlung with
  | none => kenntnis
  | some z => if kenntnis.lt z then z else kenntnis

/-- Das Ende der drei Jahre nach § 20 Satz 1, mit Hemmung im Frühjahr 2020 und der Verschiebung nach der Regel. -/
def verjaehrungsEnde (kal : Fristkalender) (beginn : Datum) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht kal beginn (·.plusJahre 3)

/-- Verjährung nach § 20 Satz 1 (Lesart, siehe Kopf). „nein“ bis zum Ende der drei Jahre (das gilt in jeder Lesart); danach
    „offen“. Vor dem 1. Jänner 1999 verursacht, steht das Gesetz nicht (§ 29 Abs 1): „offen“. Kenntnis vor dem Schaden kann
    nicht stimmen: „offen“. -/
def verjaehrungsWertung (kal : Fristkalender) (schaden kenntnis : Datum) (zahlung : Option Datum) (t : Datum) : Wertung :=
  let beginn := verjaehrungsBeginn kenntnis zahlung
  if t.lt ⟨2000, 1, 1⟩ then .offen
  else if schaden.lt stichtag1999 then .offen
  else if beginn.lt schaden then .offen
  else if (verjaehrungsEnde kal beginn).frueh < t.toTag then .offen
  else .nein

/-! ## § 25: Strafen -/

/-- Die Übertretungen des § 25 mit ihrem Höchstbetrag. -/
inductive Verstoss where
  /-- § 25 Abs 1: Betrieb einer Kernanlage oder Beförderung ohne Versicherung oder Sicherstellung. -/
  | ohneSicherstellung
  /-- § 25 Abs 2 Z 1: Halten eines Radionuklids ohne Haftpflichtversicherung. -/
  | radionuklidOhneVersicherung
  /-- § 25 Abs 2 Z 2: Beförderung ohne Versicherungsnachweis. -/
  | befoerderungOhneNachweis

/-- Ergebnis des § 25: ein Höchstbetrag der Verwaltungsstrafe in Cent, die Zuständigkeit der Gerichte, oder nicht geregelt. -/
inductive Strafe where
  | hoechstens (cent : Nat)
  | gerichtlich
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Strafe nach § 25. Die Tat muss nach dem 31. Dezember 2001 begangen sein (§ 29 Abs 4); sonst `nichtGeregelt`. Fällt die Tat in die
    Zuständigkeit der Gerichte, ist es keine Verwaltungsübertretung: `gerichtlich`. Sonst: bis zu 36 000 Euro (Abs 1) bzw. bis zu
    3 600 Euro (Abs 2, auch für dessen Schlussteil zu allen Punkten), in Cent. -/
def strafe (v : Verstoss) (tat : Datum) (gerichtszustaendig : Bool) : Strafe :=
  if tat.lt stichtag2002 then .nichtGeregelt
  else if gerichtszustaendig then .gerichtlich
  else match v with
    | .ohneSicherstellung => .hoechstens 3600000
    | .radionuklidOhneVersicherung => .hoechstens 360000
    | .befoerderungOhneNachweis => .hoechstens 360000

end AustrianLawLean.AtomHG.Haftung

namespace AustrianLawLean.AtomHG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Wer eine Kernanlage betreibt, hat mit 406 000 000 Euro und 40 600 000 Euro Zinsen und Kosten zu decken, der Versuchsreaktor
    mit 40 600 000 Euro und 4 060 000 Euro: Die Mindestbeträge genau erreicht sind ausreichend, einen Cent weniger ist es nicht. -/
theorem betrieb_deckung_grenze :
    deckungAusreichend (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage)
      (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage) = true ∧
    deckungAusreichend (betriebHauptbetrag .kernanlage - 1) (betriebZinsKosten .kernanlage)
      (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage) = false ∧
    deckungAusreichend (betriebHauptbetrag .versuchsOderForschungsreaktor) (betriebZinsKosten .versuchsOderForschungsreaktor)
      (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage) = false := by
  decide

/-- Ein Halter mit 370 Gigabecquerel (370 000 MBq) hat noch keine Pflicht „jedenfalls“ nach Abs 2; mit 370 001 MBq schon. Der
    Bund ist befreit, auch bei größerer Aktivität. Eine Ortsgemeinde mit genau 50 000 Einwohnern ist nicht befreit. -/
theorem radionuklid_schwelle :
    radionuklidDeckung .andere 370000 = .offen ∧
    radionuklidDeckung .andere 370001 = .ja ∧
    radionuklidDeckung .bundOderLand 370001 = .nein ∧
    radionuklidDeckung (.ortsgemeinde 50000) 370001 = .ja ∧
    radionuklidDeckung (.ortsgemeinde 50001) 370001 = .nein := by
  decide

/-- Der Höchstbetrag von 40 600 Euro je Person gilt für Ereignisse ab dem 1. Jänner 2002. Ein Anspruch von 50 000 Euro wird auf
    40 600 Euro gekürzt; für ein Ereignis am 31. Dezember 2001 steht das Gesetz nicht (ältere Fassung, nicht modelliert). -/
theorem hoechstbetrag_stichtag :
    ersatzBegrenzt ⟨2002, 1, 1⟩ 5000000 = .betrag 4060000 ∧
    ersatzBegrenzt ⟨2002, 1, 1⟩ 4060000 = .betrag 4060000 ∧
    ersatzBegrenzt ⟨2001, 12, 31⟩ 5000000 = .nichtGeregelt ∧
    deckungAusreichendAm ⟨2001, 12, 31⟩ 1 1 1 1 = none ∧
    radionuklidDeckungAm ⟨2003, 6, 11⟩ .andere 370001 = .offen := by
  decide

/-- Verjährung: Bei Kenntnis am 1. Juni 2021 endet das Dreijahresende am Samstag, 1. Juni 2024, und rückt nach Art 5 EuFrÜb auf
    Montag, 3. Juni 2024. Bis dahin „nein“, danach „offen“. -/
theorem verjaehrung_grenze_atomhg :
    verjaehrungsWertung argKalender ⟨2019, 6, 1⟩ ⟨2021, 6, 1⟩ none ⟨2024, 6, 3⟩ = .nein ∧
    verjaehrungsWertung argKalender ⟨2019, 6, 1⟩ ⟨2021, 6, 1⟩ none ⟨2024, 6, 4⟩ = .offen := by
  decide

/-- Vorbeugekosten: Die Frist beginnt frühestens mit der Zahlung. Kenntnis am 1. Juni 2021, Zahlung am 10. Jänner 2022: die
    drei Jahre laufen ab dem 10. Jänner 2022. Am 1. Juni 2024 ist das noch „nein“. -/
theorem verjaehrung_vorbeugekosten :
    verjaehrungsWertung argKalender ⟨2019, 6, 1⟩ ⟨2021, 6, 1⟩ (some ⟨2022, 1, 10⟩) ⟨2024, 6, 1⟩ = .nein := by
  decide

/-- Vor dem Inkrafttreten des Gesetzes am 1. Jänner 1999 verursachte Schäden sind nicht geregelt: „offen“. -/
theorem verjaehrung_vor_1999 :
    verjaehrungsWertung argKalender ⟨1998, 6, 1⟩ ⟨1998, 6, 1⟩ none ⟨2000, 1, 1⟩ = .offen := by
  decide

/-- Strafen: Eine Tat am 1. Jänner 2002 steht unter § 25 Abs 1 (bis 36 000 Euro), eine am 31. Dezember 2001 ist nicht geregelt. -/
theorem strafe_stichtag_atomhg :
    strafe .ohneSicherstellung ⟨2002, 1, 1⟩ false = .hoechstens 3600000 ∧
    strafe .befoerderungOhneNachweis ⟨2002, 1, 1⟩ false = .hoechstens 360000 ∧
    strafe .ohneSicherstellung ⟨2001, 12, 31⟩ false = .nichtGeregelt ∧
    strafe .ohneSicherstellung ⟨2005, 3, 1⟩ true = .gerichtlich := by
  decide

/-- Nachhaftung: Ein Betrieb endet am 15. März 2015. Zehn Jahre später ist der 15. März 2025 ein Samstag; die Versicherung ist
    bis Montag, 17. März 2025, aufrechtzuerhalten (Art 5 EuFrÜb als Regel des Zivilrechts). -/
theorem nachhaftung_ende :
    nachhaftungEnde Regel.zivilrecht argKalender ⟨2015, 3, 15⟩ = some (.am (⟨2025, 3, 17⟩ : Datum).toTag) := by
  decide

end AustrianLawLean.AtomHG.Haftung
