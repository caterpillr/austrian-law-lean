import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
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
  Frist endet mit dem Jahrestag (Monatstag) selbst; verjährt ist erst der Tag danach. Bei der Verjährung ist eine Verschiebung des
  Endes auf einen Werktag nicht gerechnet.
* **Die drei Monate (§ 7 Satz 3 und 4).** Ihr frühestes Ende ist der Monatstag, an freien Tagen nach Art 5 EuFrÜb auf den nächsten
  Werktag verschoben (`Regel.zivilrecht`). Ihr spätestes Ende zählt zusätzlich die Tage vom 22. März bis 30. April 2020 nicht mit
  (§ 2 1. COVID-19-JuBG). Ob diese Hemmung auch die Erklärungsfrist des Organs erfasst, ist nicht entschieden; deshalb ist dazwischen
  offen, danach darf geklagt werden.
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
  schon ab dieser (§ 7 Satz 3).** Das gilt ebenso, wenn das Organ nur der Aufrechnung widerspricht (Satz 4: „frühestens nach Ablauf
  von drei Monaten“). Verfahrensvoraussetzungen wie der Rechtsweg stehen nicht darin.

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
* **Entscheidung noch nicht rechtskräftig** (dann endet die Dreijahresfrist nach Satz 1 nicht; die Eingabe `rechtskraft` kennt
  nur ‚keine Entscheidung‘ oder den Tag der Rechtskraft), **Geldleistungen aus der Organstellung** und **Schriftform** der Aufrechnung (§ 6 Abs 1) sind nicht modelliert.
* **Schriftlichkeit der Aufforderung** (§ 7 Satz 1): Die Eingabe `aufforderung` ist der Tag der Zustellung einer
  schriftlichen Aufforderung; ob sie schriftlich war, wird nicht geprüft.
* **Anerkennung des Anspruchs** durch das Organ (kein Klagerecht nach § 7) ist kein eigener Fall des Modells.
* **§ 1 (Haftungsgrund)** und **§ 2** (Ausschluss bei Rechtsmittel-Möglichkeit, Weisung, Rechtsprechungsentscheid):
  Tatbestandsfragen, keine Frist.
* **§ 3 (Billigkeit, Mäßigung oder Erlass)**: eine Wertung des Gerichts. Im Modell nicht entschieden.
* **§ 4 (Kollegialorgan)**: Haftung der Stimmführer, eine Zurechnungsfrage.
* **§ 5 und das Ende am Feiertag oder Samstag**: der Wortlaut verschiebt das Ende nicht ausdrücklich; die Verjährungsfunktion
  rechnet keine Verschiebung und liefert deshalb nach dem Jahrestag „offen“.
* **Hemmung 2020 in der Verjährung** (§ 2 1. COVID-19-JuBG, 22. März bis 30. April 2020: nicht in die Frist eingerechnet): in § 5 nicht
  gerechnet. Sie kann eine Frist nur verlängern; die Funktion sagt vor dem rechnerischen Ende „nein“ und danach „offen“.
* **Hemmung und Unterbrechung** (§ 1497 ABGB und Ähnliches) über den Wortlaut der §§ 5 bis 7 hinaus.
* **§ 6 Abs 2**: nur der Verweis auf die Rechtskraft wird als Ausnahme gelesen; die Aufrechnung selbst ist nicht
  modelliert.
* **§§ 8 bis 11** (Verfahren, Zuständigkeit, Geheimhaltung).



-/

-- Modultabelle: §§ 5, 6, 7 OrgHG, Verjährung, Aufrechnung, Aufforderung und Klage | `verjaehrung_grenze_organhaftung`, `aufrechnung_frist`, `klage_nach_dreimonatsfrist`

set_option autoImplicit false

namespace AustrianLawLean.OrgHG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Regel Fristkalender Ende argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der geltenden Fassung des § 5 (§ 13 Abs 2 Z 1). Für frühere Schäden ist die Fassung nicht geprüft. -/
def fassungStichtag : Datum := ⟨2013, 3, 1⟩

/-- Zehn-Jahres-Frist nach § 5 Satz 2 (unbekannt oder vorsätzliche Straftat mit mehr als einjähriger Freiheitsstrafe). -/
def zehnJahresFall (unbekannt strafbar : Bool) : Bool := unbekannt || strafbar

/-- Ende der Dreijahresfrist nach § 5 Satz 1. Lesart: der Jahrestag des Tages der Kenntnis; nicht früher als der Jahrestag
    der Rechtskraft (ein Jahr). `rechtskraft = none`: Es gibt keine rechtsverletzende Entscheidung oder Verfügung. -/
def kurzesEnde (kenntnis : Datum) (rechtskraft : Option Datum) : Datum :=
  let a := kenntnis.plusJahre 3
  match rechtskraft with
  | none => a
  | some r => if a.lt (r.plusJahre 1) then r.plusJahre 1 else a

/-- Ende der Zehnjahresfrist nach § 5 Satz 2. -/
def langesEnde (entstehung : Datum) : Datum := entstehung.plusJahre 10

/-- Das maßgebliche Ende nach § 5. -/
def verjaehrungsEnde (unbekannt strafbar : Bool) (kenntnis : Datum) (rechtskraft : Option Datum) (entstehung : Datum) : Datum :=
  if zehnJahresFall unbekannt strafbar then langesEnde entstehung else kurzesEnde kenntnis rechtskraft

/-- Verjährung nach § 5. Bis zum Jahrestag des Endes „nein“ (nicht verjährt; dieser Schluss hängt nicht von einer
    Verschiebung ab, denn eine Verschiebung kann das Ende nur hinausschieben). Danach „offen“, bis die Verschiebung
    geklärt ist. Ebenso „offen“ nach den zehn Jahren ab Entstehung, auch wenn die Dreijahresfrist wegen später Kenntnis
    noch liefe: Ob Satz 2 sie dann abschneidet, sagt der Wortlaut nicht (Lesart). Für Schäden vor dem
    `fassungStichtag` „offen“. -/
def verjaehrungsWertung (unbekannt strafbar : Bool) (kenntnis : Datum) (rechtskraft : Option Datum) (entstehung t : Datum) : Wertung :=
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

/-- Die drei Monate ab der Zustellung der Aufforderung (§ 7 Satz 3, 4): frühestes und spätestes mögliches Ende (Kopf, Lesarten). -/
def dreiMonate (kal : Fristkalender) (aufforderung : Datum) : Ende :=
  Ende.aus (Regel.zivilrecht.ende kal (aufforderung.plusMonate 3).toTag).frueh
    (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht kal aufforderung (·.plusMonate 3)).spaet

/-- Ist am Tag `t` die Dreimonatsfrist abgelaufen? Nach dem spätesten Ende `ja`, bis zum frühesten `nein`, dazwischen `offen`. -/
def abgelaufen (e : Ende) (t : Datum) : Wertung :=
  if e.spaet < t.toTag then .ja else if t.toTag ≤ e.frueh then .nein else .offen

/-- Die Klage nach § 7 Satz 3 und 4. Eine Verweigerung innerhalb der Frist gibt die Klage ab dem Tag der Verweigerung. Ohne
    Erklärung oder bei bloßem Widerspruch gegen die Aufrechnung darf nach Ablauf der drei Monate geklagt werden; zwischen
    frühestem und spätestem Ende ist offen. Verfahrensvoraussetzungen (Rechtsweg) stehen nicht darin. -/
def klageWertung (kal : Fristkalender) (aufforderung t : Datum) : Antwort → Wertung
  | .keineErklaerung => abgelaufen (dreiMonate kal aufforderung) t
  | .verweigert am =>
      if am.lt aufforderung then .offen
      else if am.toTag ≤ (dreiMonate kal aufforderung).frueh then (if t.lt am then .nein else .ja)
      else if t.lt am then (if abgelaufen (dreiMonate kal aufforderung) t = .nein then .nein else .offen)
      else abgelaufen (dreiMonate kal aufforderung) t
  | .nurWiderspruchAufrechnung _ => abgelaufen (dreiMonate kal aufforderung) t

end AustrianLawLean.OrgHG.Haftung

namespace AustrianLawLean.OrgHG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Beispiele und Sätze -/

/-- Kenntnis am 10. Jänner 2020, Entstehung und Rechtskraft am 1. Juni 2019: das Ende ist der 10. Jänner 2023. -/
example : kurzesEnde ⟨2020, 1, 10⟩ (some ⟨2019, 6, 1⟩) = ⟨2023, 1, 10⟩ := by decide

/-- Ist die Rechtskraft spät, liegt das Ende später (Mindestfrist ein Jahr nach der Rechtskraft). -/
example : kurzesEnde ⟨2020, 1, 10⟩ (some ⟨2023, 6, 1⟩) = ⟨2024, 6, 1⟩ := by decide

/-- Ohne Entscheidung gibt es keine Mindestfrist. -/
example : kurzesEnde ⟨2020, 1, 10⟩ none = ⟨2023, 1, 10⟩ := by decide

/-- Am Jahrestag des Endes ist der Anspruch nicht verjährt, am Tag danach „offen“. -/
theorem verjaehrung_grenze_organhaftung :
    verjaehrungsWertung false false ⟨2020, 1, 10⟩ (some ⟨2019, 6, 1⟩) ⟨2019, 6, 1⟩ ⟨2023, 1, 10⟩ = .nein ∧
    verjaehrungsWertung false false ⟨2020, 1, 10⟩ (some ⟨2019, 6, 1⟩) ⟨2019, 6, 1⟩ ⟨2023, 1, 11⟩ = .offen := by
  decide

/-- Späte Kenntnis: Nach den zehn Jahren ab Entstehung sagt das Modell nicht mehr „nicht verjährt“. -/
theorem spaete_kenntnis_nach_zehn_jahren :
    verjaehrungsWertung false false ⟨2030, 1, 1⟩ (some ⟨2015, 1, 1⟩) ⟨2015, 1, 1⟩ ⟨2025, 1, 1⟩ = .nein ∧
    verjaehrungsWertung false false ⟨2030, 1, 1⟩ (some ⟨2015, 1, 1⟩) ⟨2015, 1, 1⟩ ⟨2025, 1, 2⟩ = .offen := by
  decide

/-- Die Belehrung ändert das Ergebnis der Aufrechnung nicht (keine genannte Rechtsfolge). -/
theorem belehrung_unerheblich (z : Datum) (w : Option Datum) :
    aufrechnungWertung (.erklaerung z true w) = aufrechnungWertung (.erklaerung z false w) := by
  cases w <;> rfl

/-- Der Tag des bloßen Widerspruchs ändert die Antwort zur Klage nicht (§ 7 Satz 4). -/
theorem widerspruchstag_unerheblich (k : AustrianLawLean.Grundlagen.Fristende.Fristkalender) (a t x y : Datum) :
    klageWertung k a t (.nurWiderspruchAufrechnung x) = klageWertung k a t (.nurWiderspruchAufrechnung y) := rfl

/-- Bei unbekanntem Schaden gilt die Zehnjahresfrist ab Entstehung, nicht die Dreijahresfrist ab Kenntnis. -/
theorem zehn_jahre_statt_drei :
    verjaehrungsEnde true false ⟨2020, 1, 10⟩ none ⟨2015, 3, 2⟩ = ⟨2025, 3, 2⟩ := by
  decide

/-- Die Zehnjahresfrist gilt auch bei einer vorsätzlichen Straftat, die bekannt geworden ist. -/
theorem zehn_jahre_bei_straftat :
    verjaehrungsEnde false true ⟨2020, 1, 10⟩ none ⟨2015, 3, 2⟩ = ⟨2025, 3, 2⟩ := by
  decide

/-- Schaden vor dem Stichtag der Fassung: „offen“. -/
example : verjaehrungsWertung false false ⟨2020, 1, 10⟩ (some ⟨2019, 6, 1⟩) ⟨2012, 12, 31⟩ ⟨2013, 1, 1⟩ = .offen := by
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

/-- Ohne Erklärung: Aufforderung am 1. März 2024, drei Monate bis Samstag, 1. Juni, verschoben auf Montag, 3. Juni. Bis dahin
    `nein`, ab 4. Juni darf geklagt werden. -/
theorem klage_nach_dreimonatsfrist :
    klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 6, 3⟩ .keineErklaerung = .nein ∧
    klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 6, 4⟩ .keineErklaerung = .ja ∧
    klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 6, 4⟩ (.nurWiderspruchAufrechnung ⟨2024, 4, 1⟩) = .ja := by
  decide

/-- Frühjahr 2020: zwischen dem normalen und dem um 40 Tage verlängerten Ende offen. -/
theorem klage_fruehjahr_2020 :
    klageWertung argKalender ⟨2020, 2, 3⟩ ⟨2020, 5, 10⟩ .keineErklaerung = .offen ∧
    klageWertung argKalender ⟨2020, 2, 3⟩ ⟨2020, 7, 1⟩ .keineErklaerung = .ja := by
  decide

/-- Eine Verweigerung nach den drei Monaten zählt wie keine Erklärung. -/
example : klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 6, 5⟩ (.verweigert ⟨2024, 6, 5⟩) = .ja := by
  decide

/-- Eine Verweigerung innerhalb der Frist gibt die Klage ab dem Tag der Verweigerung. -/
example : klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 3, 20⟩ (.verweigert ⟨2024, 3, 10⟩) = .ja ∧
    klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 3, 9⟩ (.verweigert ⟨2024, 3, 10⟩) = .nein := by
  decide

/-- Nur ein Widerspruch gegen die Aufrechnung: auch hier erst nach den drei Monaten. -/
example : klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 5, 1⟩ (.nurWiderspruchAufrechnung ⟨2024, 4, 1⟩) = .nein := by
  decide

/-- Ein Jahr nach der Rechtskraft gilt nur, wenn es später endet als die drei Jahre. -/
example : kurzesEnde ⟨2020, 1, 10⟩ (some ⟨2021, 6, 1⟩) = ⟨2023, 1, 10⟩ ∧
    kurzesEnde ⟨2020, 1, 10⟩ (some ⟨2022, 6, 1⟩) = ⟨2023, 6, 1⟩ := by decide

/-- Verweigerung: am frühesten Ende (3. Juni 2024) noch innerhalb der Frist; vor der Aufforderung nicht entschieden; nach der Frist
    erklärt, zählt vor der Erklärung der Fristablauf. -/
example : klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 6, 3⟩ (.verweigert ⟨2024, 6, 3⟩) = .ja ∧
    klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 6, 3⟩ (.verweigert ⟨2024, 2, 28⟩) = .offen ∧
    klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 5, 1⟩ (.verweigert ⟨2024, 6, 10⟩) = .nein ∧
    klageWertung argKalender ⟨2024, 3, 1⟩ ⟨2024, 6, 5⟩ (.verweigert ⟨2024, 6, 10⟩) = .offen := by decide

end AustrianLawLean.OrgHG.Haftung
