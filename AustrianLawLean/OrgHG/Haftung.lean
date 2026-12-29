import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Organhaftpflichtgesetz: Verjährung, Aufrechnung, Aufforderungsverfahren (§§ 5, 6, 7 OrgHG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 10000442, CC BY 4.0. Dokumentnummern:
§ 5 `NOR40147757` (seit 1. März 2013), § 6 `NOR12006799` (seit 1. Jänner 1968), § 7 `NOR12006800`
(seit 1. Jänner 1968), § 13 `NOR40270765` (Inkrafttreten der Fassungen).

Zitate (Wortlaut des RIS):
* **§ 5 Satz 1:** „Ersatzansprüche nach § 1 Abs. 1 verjähren in drei Jahren nach Ablauf des Tages, an dem der
  Schaden dem Rechtsträger bekanntgeworden ist, keinesfalls aber vor einem Jahr nach Eintritt der Rechtskraft einer
  rechtsverletzenden Entscheidung oder Verfügung.“
* **§ 5 Satz 2:** „Ist dem Rechtsträger der Schaden nicht bekanntgeworden oder ist der Schaden aus einer gerichtlich
  strafbaren Handlung, die nur vorsätzlich begangen werden kann und mit mehr als einjähriger Freiheitsstrafe bedroht
  ist, entstanden, so verjährt der Ersatzanspruch erst nach zehn Jahren nach der Entstehung des Schadens.“
* **§ 6 Abs 1:** „Die Aufrechnung von Ansprüchen des Rechtsträgers nach diesem Bundesgesetz gegen Ansprüche auf
  Geldleistungen, die dem Haftpflichtigen aus seiner Eigenschaft als Organ des Rechtsträgers diesem gegenüber
  zustehen, ist nur zulässig, wenn innerhalb von zwei Wochen ab Zustellung einer schriftlichen Aufrechnungserklärung
  dieser vom Organ nicht widersprochen wird. Die Aufrechnungserklärung hat eine Belehrung über das Widerspruchsrecht
  zu enthalten.“
* **§ 6 Abs 2:** „Abs. 1 gilt nicht für die Aufrechnung auf Grund einer rechtskräftigen gerichtlichen Entscheidung.“
* **§ 7 Satz 1:** „Der Rechtsträger hat das Organ, gegen das er den Ersatzanspruch geltend machen will, zunächst zur
  Anerkennung des Anspruches schriftlich aufzufordern.“
* **§ 7 Satz 3 (Auszug):** „Kommt dem Rechtsträger binnen drei Monaten nach Zustellung der Aufforderung zur
  Anerkennung des Ersatzanspruches an das Organ eine Erklärung über sein Begehren nicht zu, wird der Ersatz innerhalb
  dieser Frist ganz oder zum Teil verweigert oder wird der Aufrechnungserklärung fristgerecht (§ 6 Abs. 1)
  widersprochen, so kann der Rechtsträger den Ersatzanspruch durch Klage gegen das Organ geltend machen.“
* **§ 7 Satz 4:** „Enthält die fristgerecht abgegebene Erklärung des haftpflichtigen Organs lediglich den Widerspruch
  gegen die Aufrechnungserklärung, so kann der Ersatzanspruch frühestens nach Ablauf von drei Monaten ab Zustellung
  der Aufforderung zur Anerkennung gerichtlich geltend gemacht werden.“

## Lesarten (nicht im Wortlaut entschieden)

* **Zählweise.** „Nach Ablauf des Tages“ und „binnen drei Monaten“ werden als Jahrestag bzw. Monatstag gezählt: Die
  Frist endet mit dem Jahrestag (Monatstag) selbst; verjährt ist erst der Tag danach. Eine Verschiebung des Endes auf
  einen Werktag ist nicht entschieden (siehe „Nicht modelliert“).
* **Zwei Wochen (§ 6 Abs 1).** Gerechnet ab dem Tag der Zustellung: Der 14. Tag danach ist der letzte Tag.
* **Notwendige Bedingung.** § 6 Abs 1 sagt „nur zulässig, wenn …“: Die Nichtwiderspruch-Bedingung ist notwendig,
  nicht hinreichend. Ist sie erfüllt, bleibt das Ergebnis „offen“. Andere Voraussetzungen einer Aufrechnung (etwa
  eine Gegenforderung oder deren Fälligkeit) stehen nicht in § 6 Abs 1 und sind nicht modelliert.
* **Belehrung (§ 6 Abs 1 Satz 2).** Der Wortlaut sagt, dass die Erklärung die Belehrung „zu enthalten hat“, nennt
  aber keine Rechtsfolge einer fehlenden Belehrung. Sie ändert das Ergebnis nicht: Ein fristgerechter Widerspruch
  macht die Aufrechnung nach dem Wortlaut unzulässig, ohne Widerspruch bleibt es offen.

## Befunde

* **Die Zehnjahresfrist ist bei § 5 Satz 2 die maßgebliche (Lesart).** Fällt der Schaden unter Satz 2 (unbekannt oder
  vorsätzlich strafbar), gilt die Zehnjahresfrist ab Entstehung; die Dreijahresfrist ab Kenntnis wird nicht angesetzt.
* **Die Mindestfrist nach der Rechtskraft wirkt nur auf die Dreijahresfrist (Lesart).** Der Satz „keinesfalls aber vor
  einem Jahr nach Eintritt der Rechtskraft“ steht in Satz 1; ob er auch für Satz 2 gilt, ist nicht angesetzt.
* **Der Widerspruch nach den zwei Wochen hat keine Wirkung auf die Zulässigkeit der Aufrechnung.** Das Modell sagt dann
  „offen“, nicht „ja“, weil die übrigen Voraussetzungen nicht geprüft sind.
* **Ohne Erklärung binnen drei Monaten kann nach deren Ablauf geklagt werden, bei einer Verweigerung innerhalb der Frist
  schon ab dieser (§ 7 Satz 3).** Das Modell sagt für den Fall ohne Erklärung nach dem Ablauf stets „offen“ und bejaht das
  Klagerecht dort nie: Die Verschiebung eines Fristendes am freien Tag rechnet es nicht.

## Rechtsprechung

* OGH 9 ObA 29/91 (Rechtssatz RS0071046, 10. April 1991, ECLI:AT:OGH0002:1991:RS0071046) zu § 7: Das
  Aufforderungsverfahren ist keine zwingend angeordnete Vergleichsverhandlung, sondern nur ein dem
  Rechtsstreit vorgeschaltetes Mahnverfahren. Es hat weder Einfluss auf Beginn noch auf Ablauf der
  Verjährungsfrist. Das Modell folgt dem: § 7 ist in den Verjährungsfunktionen nicht als Hemmung angesetzt.
* OGH 9 ObA 29/91 (Rechtssatz RS0050312, ECLI:AT:OGH0002:1991:RS0050312) zu § 5 und § 7: Das Aufforderungsverfahren
  hemmt nicht den Lauf der Verjährungsfrist; eine analoge Anwendung des § 6 AHG ist nicht geboten. Eine Analogie auf
  das AHG wird im Modell nicht gezogen.
* OGH 9 ObA 2300/96t (Rechtssatz RS0108014, ECLI:AT:OGH0002:1997:RS0108014) zu § 7: Die Nichteinhaltung des
  Aufforderungsverfahrens begründet die Unzulässigkeit des Rechtsweges. Eine Prozessvoraussetzung, die das Modell
  nicht abbildet (siehe „Nicht modelliert“).
* OGH 9 ObA 2300/96t (Rechtssatz RS0108017, ECLI:AT:OGH0002:1997:RS0108017) zu § 1 und § 5, für Kosten, die dem Bund
  aus notstandspolizeilichen Maßnahmen nach § 31 WRG entstehen und uneinbringlich erscheinen: Er ist dann unmittelbar
  Geschädigter; der Schaden ist mit dem Kostenaufwand eingetreten, ab dann beginnt auch die Verjährung. Das Modell
  nimmt Entstehung und Kenntnis als Eingaben.
* OGH 9 ObA 29/91 (Rechtssatz RS0050301, ECLI:AT:OGH0002:1991:RS0050301) zu § 5: Die Anforderungen an den Beginn der
  Verjährung nach AHG und OrgHG sind eher geringer als im allgemeinen Schadenersatzrecht; der Lauf beginnt nicht erst
  mit Eintritt aller Schadensfolgen. Das Modell übernimmt den Tag der Kenntnis als Eingabe.

* OGH 9 ObA 29/91 (Rechtssatz RS0071041, ECLI:AT:OGH0002:1991:RS0071041) zu § 5: Kenntnis des Schädigers ist nicht
  gefordert. Die Eingabe `kenntnis` ist deshalb der Tag, an dem der Schaden bekannt wurde.

Zusammenfassende Wiedergabe der Rechtssätze, keine wörtliche Übernahme. Suche (Justiz, 29. Dezember 2026): „OrgHG §5“
und „OrgHG §7“ je vier Rechtssätze, „OrgHG §6“ keiner.

## Geltungsbeginn

* Die Fassung des § 5 gilt seit 1. März 2013 (§ 13 Abs 2 Z 1: „mit Ablauf des Monats der Kundmachung dieses
  Bundesgesetzes“). Für Schäden, die davor entstanden sind, ist die Frage, welche Fassung gilt, nicht geprüft. Das
  Modell gibt dort `offen`. Die frühere Fassung (`NOR12006798`, 1968 bis Februar 2013) ist nicht modelliert; ihr
  Satz 2 verlangte für die Zehnjahresfrist wegen einer Straftat ein Verbrechen statt einer nur vorsätzlich
  begehbaren Tat mit mehr als einjähriger Strafdrohung. Das RIS merkt zur alten Fassung an, dass seit dem Strafrechtsanpassungsgesetz
  (BGBl. Nr. 422/1974) die heutige Umschreibung an die Stelle des Verbrechens getreten ist.

## Nicht modelliert

* **Die Verjährung ist nie „ja“.** Nach dem Jahrestag bleibt die Antwort „offen“, bis Verschiebung und Hemmung geklärt
  sind; das Modell sagt nicht, dass der Anspruch verjährt ist.
* **Rechtskraft noch nicht eingetreten** (dann kein Lauf nach Satz 1; die Eingabe `rechtskraft` steht dafür, ohne
  Sonderfall), **Geldleistungen aus der Organstellung** und **Schriftform** der Aufrechnung (§ 6 Abs 1) sind nicht modelliert.
* **Schriftlichkeit der Aufforderung** (§ 7 Satz 1): Die Eingabe `aufforderung` ist der Tag der Zustellung einer
  schriftlichen Aufforderung; ob sie schriftlich war, wird nicht geprüft.
* **Anerkennung des Anspruchs** durch das Organ (kein Klagerecht nach § 7) ist kein eigener Fall des Modells.
* **§ 1 (Haftungsgrund)** und **§ 2** (Ausschluss bei Rechtsmittel-Möglichkeit, Weisung, Rechtsprechungsentscheid):
  Tatbestandsfragen, keine Frist.
* **§ 3 (Billigkeit, Mäßigung oder Erlass)**: eine Wertung des Gerichts. Im Modell nicht entschieden.
* **§ 4 (Kollegialorgan)**: Haftung der Stimmführer, eine Zurechnungsfrage.
* **§ 5 und das Ende am Feiertag oder Samstag**: der Wortlaut verschiebt das Ende nicht ausdrücklich; ob das
  allgemeine Verfahrensrecht (§ 33 AVG bzw. § 903 ABGB) ein Ende auf den nächsten Werktag verschiebt, ist nicht
  entschieden. Wegen dieser Frage liefert das Modell nach dem Jahrestag „offen“.
* **COVID-19-Unterbrechung 2020** (22. März bis 30. April 2020): nicht gerechnet. Sie kann eine Frist nur verlängern; die
  Funktionen sagen vor dem rechnerischen Ende „nein“ und danach „offen“, keines davon wird durch eine Verlängerung falsch.
* **Hemmung und Unterbrechung** (§ 1497 ABGB und Ähnliches) über den Wortlaut der §§ 5 bis 7 hinaus.
* **§ 6 Abs 2**: nur der Verweis auf die Rechtskraft wird als Ausnahme gelesen; die Aufrechnung selbst ist nicht
  modelliert.
* **§§ 8 bis 11** (Verfahren, Zuständigkeit, Geheimhaltung).



-/

-- Modultabelle: §§ 5, 6, 7 OrgHG, Verjährung, Aufrechnung, Aufforderung und Klage | `verjaehrung_grenze_organhaftung`, `aufrechnung_frist`, `klage_nach_dreimonatsfrist`

set_option autoImplicit false

namespace AustrianLawLean.OrgHG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der geltenden Fassung des § 5 (§ 13 Abs 2 Z 1). Für frühere Schäden ist die Fassung nicht geprüft. -/
def fassungStichtag : Datum := ⟨2013, 3, 1⟩

/-- Zehn-Jahres-Frist nach § 5 Satz 2 (unbekannt oder vorsätzliche Straftat mit mehr als einjähriger Freiheitsstrafe). -/
def zehnJahresFall (unbekannt strafbar : Bool) : Bool := unbekannt || strafbar

/-- Ende der Dreijahresfrist nach § 5 Satz 1. Lesart: der Jahrestag des Tages der Kenntnis; nicht früher als der Jahrestag
    der Rechtskraft (ein Jahr). -/
def kurzesEnde (kenntnis rechtskraft : Datum) : Datum :=
  let a := kenntnis.plusJahre 3
  let b := rechtskraft.plusJahre 1
  if a.lt b then b else a

/-- Ende der Zehnjahresfrist nach § 5 Satz 2. -/
def langesEnde (entstehung : Datum) : Datum := entstehung.plusJahre 10

/-- Das maßgebliche Ende nach § 5. -/
def verjaehrungsEnde (unbekannt strafbar : Bool) (kenntnis rechtskraft entstehung : Datum) : Datum :=
  if zehnJahresFall unbekannt strafbar then langesEnde entstehung else kurzesEnde kenntnis rechtskraft

/-- Verjährung nach § 5. Bis zum Jahrestag des Endes „nein“ (nicht verjährt; dieser Schluss hängt nicht von einer
    Verschiebung ab, denn eine Verschiebung kann das Ende nur hinausschieben). Danach „offen“, bis die Verschiebung
    geklärt ist. Ebenso „offen“ nach den zehn Jahren ab Entstehung, auch wenn die Dreijahresfrist wegen später Kenntnis
    noch liefe: Ob Satz 2 sie dann abschneidet, sagt der Wortlaut nicht (Lesart). Für Schäden vor dem
    `fassungStichtag` „offen“. -/
def verjaehrungsWertung (unbekannt strafbar : Bool) (kenntnis rechtskraft entstehung t : Datum) : Wertung :=
  if entstehung.lt fassungStichtag then .offen
  else if (verjaehrungsEnde unbekannt strafbar kenntnis rechtskraft entstehung).lt t then .offen
  else if (langesEnde entstehung).lt t then .offen
  else .nein

/-- Die Frist des § 6 Abs 1: zwei Wochen ab Zustellung. Lesart: der 14. Tag danach ist der letzte Tag. -/
def aufrechnungFristEnde (zustellung : Datum) : Datum := zustellung.plusTage 14

/-- Die Aufrechnung auf Grund des Abs 1 oder des Abs 2. -/
inductive Aufrechnung where
  /-- Abs 2: auf Grund einer rechtskräftigen gerichtlichen Entscheidung. Abs 1 gilt nicht. -/
  | rechtskraeftig
  /-- Abs 1: Erklärung zugestellt am `zustellung`; `belehrt` gibt an, ob die Belehrung enthalten ist; `widerspruch`
      ist der Tag eines Widerspruchs des Organs, `none` für keinen. -/
  | erklaerung (zustellung : Datum) (belehrt : Bool) (widerspruch : Option Datum)

/-- Ergebnis der Prüfung nach § 6. Ein fristgerechter Widerspruch macht die Aufrechnung nicht zulässig („nein“); ohne
    ihn ist die notwendige Bedingung erfüllt, aber nicht hinreichend („offen“). Die Belehrung ändert das Ergebnis nicht
    (keine genannte Rechtsfolge). -/
def aufrechnungWertung : Aufrechnung → Wertung
  | .rechtskraeftig => .offen
  | .erklaerung _ _ none => .offen
  | .erklaerung zustellung _ (some d) =>
      if d.lt zustellung then .offen
      else if (aufrechnungFristEnde zustellung).lt d then .offen else .nein

/-- Die Antwort des Organs auf die Aufforderung nach § 7. -/
inductive Antwort where
  /-- Dem Rechtsträger kommt binnen drei Monaten keine Erklärung des Organs über sein Begehren zu. -/
  | keineErklaerung
  /-- Ersatz ganz oder zum Teil verweigert am `am` (innerhalb der Frist). -/
  | verweigert (am : Datum)
  /-- Nur Widerspruch gegen die Aufrechnung am `am`. -/
  | nurWiderspruchAufrechnung (am : Datum)

/-- Die Klage nach § 7 (Lesart: Befugnis nach Satz 3 oder 4). Eine Verweigerung innerhalb der Frist gibt die Klage ab
    dem Tag der Verweigerung („ja“). Nach dem Ablauf der Dreimonatsfrist ist die Antwort „offen“, weil ein verschobenes
    Ende nicht geklärt ist; vorher „nein“. Verfahrensvoraussetzungen (Rechtsweg) stehen nicht darin. -/
def klageWertung (aufforderung t : Datum) : Antwort → Wertung
  | .keineErklaerung => if (aufforderung.plusMonate 3).lt t then .offen else .nein
  | .verweigert am =>
      if am.lt aufforderung then .offen
      else if (aufforderung.plusMonate 3).lt am then
        (if (aufforderung.plusMonate 3).lt t then .offen else .nein)
      else if t.lt am then .nein else .ja
  | .nurWiderspruchAufrechnung _ => if (aufforderung.plusMonate 3).lt t then .offen else .nein

end AustrianLawLean.OrgHG.Haftung

namespace AustrianLawLean.OrgHG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Beispiele und Sätze -/

/-- Kenntnis am 10. Jänner 2020, Entstehung und Rechtskraft am 1. Juni 2019: das Ende ist der 10. Jänner 2023. -/
example : kurzesEnde ⟨2020, 1, 10⟩ ⟨2019, 6, 1⟩ = ⟨2023, 1, 10⟩ := by decide

/-- Ist die Rechtskraft spät, liegt das Ende später (Mindestfrist ein Jahr nach der Rechtskraft). -/
example : kurzesEnde ⟨2020, 1, 10⟩ ⟨2023, 6, 1⟩ = ⟨2024, 6, 1⟩ := by decide

/-- Am Jahrestag des Endes ist der Anspruch nicht verjährt, am Tag danach „offen“. -/
theorem verjaehrung_grenze_organhaftung :
    verjaehrungsWertung false false ⟨2020, 1, 10⟩ ⟨2019, 6, 1⟩ ⟨2019, 6, 1⟩ ⟨2023, 1, 10⟩ = .nein ∧
    verjaehrungsWertung false false ⟨2020, 1, 10⟩ ⟨2019, 6, 1⟩ ⟨2019, 6, 1⟩ ⟨2023, 1, 11⟩ = .offen := by
  decide

/-- Späte Kenntnis: Nach den zehn Jahren ab Entstehung sagt das Modell nicht mehr „nicht verjährt“. -/
theorem spaete_kenntnis_nach_zehn_jahren :
    verjaehrungsWertung false false ⟨2030, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2025, 1, 1⟩ = .nein ∧
    verjaehrungsWertung false false ⟨2030, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2025, 1, 2⟩ = .offen := by
  decide

/-- Die Belehrung ändert das Ergebnis der Aufrechnung nicht (keine genannte Rechtsfolge). -/
theorem belehrung_unerheblich (z : Datum) (w : Option Datum) :
    aufrechnungWertung (.erklaerung z true w) = aufrechnungWertung (.erklaerung z false w) := by
  cases w <;> rfl

/-- Der Tag des bloßen Widerspruchs ändert die Antwort zur Klage nicht (§ 7 Satz 4). -/
theorem widerspruchstag_unerheblich (a t x y : Datum) :
    klageWertung a t (.nurWiderspruchAufrechnung x) = klageWertung a t (.nurWiderspruchAufrechnung y) := rfl

/-- Bei unbekanntem Schaden gilt die Zehnjahresfrist ab Entstehung, nicht die Dreijahresfrist ab Kenntnis. -/
theorem zehn_jahre_statt_drei :
    verjaehrungsEnde true false ⟨2020, 1, 10⟩ ⟨2019, 6, 1⟩ ⟨2015, 3, 2⟩ = ⟨2025, 3, 2⟩ := by
  decide

/-- Die Zehnjahresfrist gilt auch bei einer vorsätzlichen Straftat, die bekannt geworden ist. -/
theorem zehn_jahre_bei_straftat :
    verjaehrungsEnde false true ⟨2020, 1, 10⟩ ⟨2019, 6, 1⟩ ⟨2015, 3, 2⟩ = ⟨2025, 3, 2⟩ := by
  decide

/-- Schaden vor dem Stichtag der Fassung: „offen“. -/
example : verjaehrungsWertung false false ⟨2020, 1, 10⟩ ⟨2019, 6, 1⟩ ⟨2012, 12, 31⟩ ⟨2013, 1, 1⟩ = .offen := by
  decide

/-- Eine Aufrechnung mit Belehrung: ein Widerspruch am 14. Tag nach der Zustellung ist fristgerecht („nein“), am
    15. Tag nicht („offen“). Ohne Widerspruch bleibt es „offen“. -/
theorem aufrechnung_frist :
    aufrechnungWertung (.erklaerung ⟨2024, 3, 1⟩ true (some ⟨2024, 3, 15⟩)) = .nein ∧
    aufrechnungWertung (.erklaerung ⟨2024, 3, 1⟩ true (some ⟨2024, 3, 16⟩)) = .offen ∧
    aufrechnungWertung (.erklaerung ⟨2024, 3, 1⟩ true none) = .offen := by
  decide

/-- Fehlt die Belehrung, ist das Ergebnis „offen“, weil der Wortlaut keine Rechtsfolge nennt. -/
theorem belehrung_ohne_rechtsfolge :
    aufrechnungWertung (.erklaerung ⟨2024, 3, 1⟩ false none) = .offen := by
  decide

/-- Der § 7-Fall: vor dem Ablauf der drei Monate ohne Erklärung „nein“, danach „offen“ (Verschiebung offen). -/
theorem klage_nach_dreimonatsfrist :
    klageWertung ⟨2024, 3, 1⟩ ⟨2024, 6, 1⟩ .keineErklaerung = .nein ∧
    klageWertung ⟨2024, 3, 1⟩ ⟨2024, 6, 2⟩ .keineErklaerung = .offen := by
  decide

/-- Eine Verweigerung nach den drei Monaten zählt wie keine Erklärung. -/
example : klageWertung ⟨2024, 3, 1⟩ ⟨2024, 6, 3⟩ (.verweigert ⟨2024, 6, 2⟩) = .offen := by
  decide

/-- Eine Verweigerung innerhalb der Frist gibt die Klage ab dem Tag der Verweigerung. -/
example : klageWertung ⟨2024, 3, 1⟩ ⟨2024, 3, 20⟩ (.verweigert ⟨2024, 3, 10⟩) = .ja := by
  decide

/-- Nur ein Widerspruch gegen die Aufrechnung: auch hier erst nach den drei Monaten. -/
example : klageWertung ⟨2024, 3, 1⟩ ⟨2024, 5, 1⟩ (.nurWiderspruchAufrechnung ⟨2024, 4, 1⟩) = .nein := by
  decide

end AustrianLawLean.OrgHG.Haftung
