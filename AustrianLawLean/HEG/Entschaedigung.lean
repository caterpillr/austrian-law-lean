import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heeresentschädigungsgesetz: Mindestbemessungsgrundlage, Besitzstand, Erhöhungsbetrag, Rentenbeginn und Anzeige (§§ 1, 3, 18, 26, 37 HEG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 20009440, CC BY 4.0. Dokumentnummern (alle seit dem
Inkrafttreten am 1. Juli 2016, § 46 Abs 1): § 1 `NOR40190437`, § 3 `NOR40178391`,
§ 18 `NOR40178406`, § 26 `NOR40178414`, § 37 `NOR40178425`.

Zitate (Wortlaut des RIS):
* **§ 1 Abs 7 Satz 4:** „Ein Anspruch auf Versehrtenrente fällt abweichend von § 204 ASVG frühestens mit Beginn des Kalendermonats nach
  dem Eintritt der Schädigung an, sofern der Antrag innerhalb von zwei Jahren nach deren Eintritt gestellt wurde, sonst mit Beginn
  des Kalendermonats nach der Antragstellung.“
* **§ 3 Abs 1:** „Liegt die Bemessungsgrundlage für die Rente nach den Bestimmungen der gesetzlichen Unfallversicherung unter der zum
  Zeitpunkt des Rentenanfalles geltenden Mindestbemessungsgrundlage, so ist der Rentenbemessung die Mindestbemessungsgrundlage
  zugrunde zu legen.“
* **§ 3 Abs 2:** „Die Mindestbemessungsgrundlage für das Kalenderjahr 2016 beträgt 10 206,00 €. An die Stelle dieses Betrages treten
  ab 1. Jänner eines jeden Jahres die unter Bedachtnahme auf § 108 Abs. 6 ASVG mit dem jeweiligen Anpassungsfaktor (§ 108f ASVG)
  vervielfachten Beträge.“
* **§ 18 Abs 1 (Satz 1 und 2):** „Bei einer Neufeststellung einer von der Allgemeinen Unfallversicherungsanstalt übernommenen
  Beschädigtenrente (§ 15) besteht der Anspruch jedenfalls in der Höhe der zuletzt bestehenden rechtskräftig zuerkannten Leistung
  weiter, sofern die neu festgestellte Rente samt Zusatzrente geringer ist als der aktuelle Betrag der aus dem HVG übergeleiteten
  Versehrtenrente (§ 15 Abs. 1 Z 1) zusammen mit der Schwerstbeschädigtenzulage. Ist sie höher oder gleich hoch gebührt die neue
  Rente samt Zusatzrente anstelle der bisherigen Rente und Schwerstbeschädigtenzulage.“
* **§ 18 Abs 2:** „Abs. 1 gilt nicht, wenn der Neufeststellung eine Besserung des Gesundheitszustandes zugrunde liegt.“
* **§ 26 Abs 2:** „Der Erhöhungsbetrag gemäß § 23 Abs. 5 HVG ist einzustellen, sofern die Minderung der Erwerbsfähigkeit unter
  50 vH sinkt.“
* **§ 37 Satz 1:** „Die Bezieher von einkommensabhängigen Leistungen sind verpflichtet, jede ihnen bekannte Veränderung in den
  Einkommensverhältnissen binnen zwei Wochen der Allgemeinen Unfallversicherungsanstalt anzuzeigen.“

Beträge sind in Cent, Anteile in Prozent (ganze Zahlen). Die Anpassung nach § 3 Abs 2 (Anpassungsfaktor) steht nicht im Gesetz:
für andere Jahre als 2016 ist die Mindestbemessungsgrundlage `none`.

## Geltungsbeginn

Das Gesetz gilt ab dem 1. Juli 2016 (§ 46 Abs 1, `inkrafttreten`). Für Rentenanfälle, Neufeststellungen, Rentenbeginne und Anzeigen
davor liefern die Funktionen `none`, `nichtGeregelt` oder `offen`: es gilt das HVG, dessen Fassung hier nicht modelliert ist. Der
Rentenbeginn ist auch für Schädigungen vor diesem Tag `none` (§ 13: Anfall nach dem HVG, solange dessen Frist noch offen ist). Die
Fassung des § 3 ist die von 2016; der Anpassungsfaktor ab 2017 steht nicht im Gesetz. Zeiträume vor dem Jahr 2000 rechnet das Modell
nicht.

## Lesarten (nicht im Wortlaut entschieden)

* **Rentenanfall im Jahr (§ 3 Abs 1).** Maßgeblich ist das Kalenderjahr des Rentenanfalls; die Mindestbemessungsgrundlage 2016 gilt
  nur für Anfälle im Jahr 2016.
* **Besitzstand bei Neufeststellung (§ 18 Abs 1).** Der Vergleich ist der Betrag der neu festgestellten Rente samt Zusatzrente gegen
  den aktuellen Betrag der übergeleiteten Versehrtenrente samt Schwerstbeschädigtenzulage, beide in Cent. Die Rente muss nach § 15
  übergeleitet sein (Eingabe); die „der zuletzt bestehenden rechtskräftig zuerkannten Leistung“ ist eine Eingabe.
* **‚Sinkt unter 50 vH‘ (§ 26 Abs 2).** Das Wort „sinkt“ setzt eine frühere Minderung von mindestens 50 vH voraus. War sie schon vorher
  darunter, ist es offen, ob die Vorschrift greift (Lesart; kein Fall des Wortlauts).
* **Zählweise der zwei Wochen (§ 37).** Die Frist beginnt mit dem Tag, an dem die Veränderung bekannt wird. Der Tag der Kenntnis zählt
  nicht mit (Annahme). Die Verschiebung ist eine Eingabe (`Regel`), weil der Text keine Verschiebungsregel nennt.
* **Frühjahr 2020 bei § 37.** Die Anzeige ist keine Klage- oder Antragsfrist vor einem Gericht. Liegt die Frist im Zeitraum vom
  22. März bis 30. April 2020, ist das Ergebnis `offen`; das Modell rechnet die Hemmung nicht (Lesart, ob sie hier gilt).
* **Rentenbeginn (§ 1 Abs 7 Satz 4).** Der Text sagt „frühestens mit Beginn des Kalendermonats nach dem Eintritt der Schädigung“. Das
  Modell gibt deshalb bei rechtzeitigem Antrag nur den frühesten Monat an; ob die Rente nach § 204 ASVG später anfällt, rechnet es nicht. Ob sich das Ende der zwei Jahre an einem Samstag, Sonntag oder Feiertag verschiebt, sagt der
  Text nicht: Ein Antrag zwischen dem rechnerischen und dem verschobenen Tag ergibt `none`. Eine Hemmung im Frühjahr 2020 wird nicht
  angesetzt, weil die zwei Jahre nur den Beginn der Leistung bestimmen (Lesart).

## Nicht modelliert

* @nicht-modelliert 20009440/p3/abs2/satz2: Anpassungsfaktor nach § 108f ASVG steht nicht im Gesetz; für andere Jahre als 2016 gibt es `none`.
* @nicht-modelliert 20009440/p18/abs3: Gerechnet in HEG.Ueberleitung.
* @nicht-modelliert 20009440/p18/abs4/satz1: Berufskundliche Einschätzung; bei ihr gelten Abs 1 bis 3, gesondert zu prüfen.
* @nicht-modelliert 20009440/p18/abs4/satz2: Wegfall der berufskundlichen Einschätzung; das Modell führt sie nicht.
* @nicht-modelliert 20009440/p18/abs4/satz3: Keine Nachprüfungen; das Modell sieht keine vor.
* @nicht-modelliert 20009440/p26/abs1: Gerechnet in HEG.Ueberleitung.
* @nicht-modelliert 20009440/p37/t1/satz3: Wer die Anzeige unterlässt, haftet für den Schaden; die Höhe ist Tatfrage.
* @nicht-modelliert 20009440/p37/t1/satz4: Auch Bezieher einer Pflege- oder Blindenzulage müssen Ruhensgründe anzeigen (etwa eine Heilbehandlung mit voller Verpflegung); Frist und Folge sind hier nicht gerechnet.
* **§ 1 Abs 1 bis 6, Abs 7 Satz 1 bis 3 und Abs 8 (Anspruchsberechtigte, Dienstbeschädigung, Wege, Ausschlüsse,
  Heilbehandlung):** siehe `AustrianLawLean.HEG.Dienstbeschaedigung`. Hier gerechnet ist der Rentenbeginn nach § 1 Abs 7
  Satz 4 (`rentenbeginnMonat`). § 1 Abs 7 Satz 5 und 6 (Gesamtrenten, Stützungen) und Abs 9 (Verweise ins ASVG) fehlen.
* **§ 3 für Rentenanfälle außerhalb des Jahres 2016.** Die Anpassungsfaktoren des § 108f ASVG stehen nicht im Gesetz; siehe `none`.
* **§§ 11, 13, 14, 16, 18 Abs 3, 19, 22 bis 25, 26 Abs 1, 28 bis 30, 38, 39 und 43a:** siehe
  `AustrianLawLean.HEG.Ueberleitung`; die Richtsätze und die Valorisierung bleiben Eingaben.
* **§ 37 Satz 3 und 4 (Ersatzpflicht für den Schaden aus der Unterlassung).** Der Entfall der Anzeigepflicht nach Satz 2 ist
  die Eingabe `nachErsterPensionsmeldung`. Ersatztatbestände sind Tatsachen; das Modell rechnet sie nicht.
* **§ 4 bis § 6 (Kostenersatz, Datenschutz).** Verfahrensregeln ohne Rechenregel im Modell; § 2 steht in
  `AustrianLawLean.HEG.Dienstbeschaedigung`.
* **§ 7, § 8 (Steuerfreiheit), § 9 (Zusammentreffen).** Rechtsfolgen, noch nicht modelliert.
* **§ 10, § 12, § 15, § 17, § 20, § 21, § 27, § 31 bis § 36, § 40 bis § 43 (Übergangsrecht).** Wahrung bestehender Rechte,
  Zuständigkeit für Altfälle, Regress und Verfahren.
* **§ 44 bis § 46 (Außerkrafttreten des HVG, Vollziehung, Inkrafttreten).** Keine Rechtsfolge für die Entscheidung im Einzelfall.

## Spannungen

Keine Spannung festgestellt; nicht vollständig geprüft.

## Rechtsprechung

Nach dem Titel gibt es Treffer bei Justiz, VwGH, VfGH und BVwG; gelesen sind nur ausgewählte Entscheidungstexte. OGH 1 Ob 25/22s
vom 23. März 2022 hält fest, dass nach § 1 Abs 7 HEG weitergehende Ansprüche aus anderen Rechtsvorschriften unberührt bleiben (ein
nicht modellierter Satz). Keine der gelesenen Entscheidungen betrifft die Paragraphen dieses Moduls (§§ 3, 18, 26, 37). Sie nennen das Gesetz
meist als Zitat in anderen Gesetzen. Zwei VwGH-Entscheidungen (2018/09/0079 und 2021/11/0187) wenden für ältere Fälle das
Heeresversorgungsgesetz an, und zwar über § 44 Abs 2 bzw. § 11 HEG; das bestätigt die Übergangsregel, ist aber kein Rechtssatz zu den
modellierten Stellen. Ein Rechtssatz ist daher nicht belegt.

## Befunde

* Die Mindestbemessungsgrundlage ist nur für den Rentenanfall im Jahr 2016 gerechnet; für andere Jahre steht sie nicht im Gesetz
  (`mindest_2016`).
* Eine nach § 15 übergeleitete Rente bleibt bei einer Neufeststellung mit der bisherigen Leistung, wenn die neue Rente samt Zusatzrente
  unter dem übergeleiteten Betrag liegt und keine Besserung der Grund ist (`besitzstand_grenze`).
* Der Erhöhungsbetrag ist nach § 26 Abs 2 einzustellen, wenn die Minderung unter 50 vH sinkt; liegt sie schon darunter, ist es offen
  (`erhoehung_grenze_heg`).
* Die Anzeigefrist von zwei Wochen ist mit dem Kalender gerechnet; liegt sie in der Frühjahrszeit 2020, ist es offen
  (`anzeige_frist_heg`).
* Die Versehrtenrente fällt nach § 1 Abs 7 Satz 4 frühestens mit dem Kalendermonat nach der Schädigung an, wenn der Antrag innerhalb von
  zwei Jahren kam, sonst mit dem Monat nach dem Antrag (`rentenbeginn_monat`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 3, 18, 26, 37 HEG, Mindestbemessung, Rentenbeginn, Besitzstand, Erhöhungsbetrag, Anzeige | `mindest_2016`, `rentenbeginn_monat`, `besitzstand_grenze`, `erhoehung_grenze_heg`, `anzeige_frist_heg`

namespace AustrianLawLean.HEG.Entschaedigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Inkrafttreten des Gesetzes (§ 46 Abs 1): 1. Juli 2016. Davor gilt das HVG, nicht geregelt. -/
def inkrafttreten : Datum := ⟨2016, 7, 1⟩

/-- Mindestbemessungsgrundlage nach § 3 Abs 2 für das Kalenderjahr: 10 206,00 Euro (1 020 600 Cent) für 2016. Für andere Jahre
    steht im Gesetz nur der Vervielfältigungsweg über den Anpassungsfaktor: `none`.
    @key 20009440/p3/abs2/satz1 -/
def mindestBemessung (jahr : Nat) : Option Nat :=
  if jahr = 2016 then some 1020600 else none

/-- Rentenbemessung nach § 3 Abs 1 (in Cent): liegt die Bemessungsgrundlage unter der Mindestbemessungsgrundlage des Jahres des
    Rentenanfalls, zählt die Mindestbemessungsgrundlage. Vor dem 1. Juli 2016 oder ohne Mindestbetrag: `none`.
    @key 20009440/p3/abs1 -/
def rentenBemessung (anfall : Datum) (grundlage : Nat) : Option Nat :=
  if anfall.lt inkrafttreten then none
  else match mindestBemessung anfall.jahr with
    | none => none
    | some m => some (max grundlage m)

/-- Der Kalendermonat nach dem Monat von `d`, als (Jahr, Monat). -/
def monatNach (d : Datum) : Nat × Nat :=
  if decide (d.monat = 12) then (d.jahr + 1, 1) else (d.jahr, d.monat + 1)

/-- Frühester Beginn der Versehrtenrente nach § 1 Abs 7 Satz 4 (als Jahr und Monat): der Kalendermonat nach der Schädigung, wenn der
    Antrag innerhalb von zwei Jahren nach der Schädigung gestellt ist („frühestens“, ein späterer Anfall ist nicht gerechnet); sonst der Kalendermonat nach der Antragstellung. `none`: Schädigung
    vor dem 1. Juli 2016 (§ 13, HVG), oder der Antrag liegt nach dem rechnerischen Ende der zwei Jahre, aber nicht nach dem nach
    der Regel `r` verschobenen (Lesart, siehe Kopf).
    @key 20009440/p1/abs7/satz4 -/
def rentenbeginnMonat (r : Regel) (kal : Fristkalender) (schaedigung antrag : Datum) : Option (Nat × Nat) :=
  let ende := schaedigung.plusJahre 2
  if schaedigung.lt inkrafttreten then none
  else if antrag.le ende then some (monatNach schaedigung)
  else if (r.ende kal ende.toTag).rechtzeitig antrag.toTag = .nein then some (monatNach antrag)
  else none

/-- Ergebnis der Neufeststellung nach § 18 Abs 1 und 2. -/
inductive Neufeststellung where
  /-- Die zuletzt rechtskräftig zuerkannte Leistung bleibt (in Cent). -/
  | bisherige (cent : Nat)
  /-- Die neu festgestellte Rente samt Zusatzrente gilt (in Cent). -/
  | neue (cent : Nat)
  /-- Nicht geregelt: vor dem 1. Juli 2016, keine nach § 15 übergeleitete Rente, oder bei Besserung des Gesundheitszustandes
      (§ 18 Abs 2: Abs 1 gilt nicht). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 18 Abs 1 bis 2: Ist die neue Rente samt Zusatzrente (`neu`) geringer als der aktuelle Betrag der übergeleiteten Versehrtenrente
    samt Schwerstbeschädigtenzulage (`aktuell`), bleibt die bisherige Leistung (`bisher`). Ist sie höher oder gleich hoch, gilt die
    neue. Bei Besserung (Abs 2), vor dem Inkrafttreten oder für eine Rente, die nicht nach § 15 übergeleitet ist: `nichtGeregelt`.
    Alle Beträge in Cent.
    @key 20009440/p18/abs1/satz1
    @key 20009440/p18/abs1/satz2
    @key 20009440/p18/abs2 -/
def neufeststellungRente (tag : Datum) (uebergeleitet : Bool) (bisher neu aktuell : Nat) (besserung : Bool) : Neufeststellung :=
  if tag.lt inkrafttreten || !uebergeleitet then .nichtGeregelt
  else if besserung then .nichtGeregelt
  else if decide (neu < aktuell) then .bisherige bisher
  else .neue neu

/-- § 26 Abs 2: Der Erhöhungsbetrag „ist einzustellen, sofern die Minderung der Erwerbsfähigkeit unter 50 vH sinkt“. Vorher
    mindestens 50 vH und jetzt unter 50 vH: „ja“. Jetzt mindestens 50 vH: „nein“, diese Vorschrift verlangt keine Einstellung.
    War schon vorher unter 50 vH: „offen“ (Lesart, siehe Kopf). Prozent als ganze Zahlen.
    @key 20009440/p26/abs2 -/
def erhoehungVerlangtEinstellung (vorher jetzt : Nat) : Wertung :=
  if decide (50 ≤ jetzt) then .nein
  else if decide (50 ≤ vorher) then .ja
  else .offen

/-- Die Anzeige nach § 37: die Frist von zwei Wochen ab dem Tag der Kenntnis, mit dem Kalender gerechnet. Die Regel für Samstage,
    Sonntage und Feiertage ist eine Eingabe (`Regel`). Vor 2000 oder vor dem Inkrafttreten: `none`. -/
def anzeigeEnde (r : Regel) (kal : Fristkalender) (kenntnis : Datum) : Option Ende :=
  if kenntnis.lt ⟨2000, 1, 1⟩ || kenntnis.lt inkrafttreten then none
  else some (r.ende kal (kenntnis.toTag + 14))

/-- Rechtzeitig nach § 37: die Anzeige am Tag `anzeige` ist vor dem Ende der Frist (Ende.rechtzeitig). Nach der ersten Meldung einer aus
    Altersgründen gewährten Pension (`nachErsterPensionsmeldung`, Satz 2) entfällt die Anzeigepflicht: dann `none`. Liegt die Frist ganz oder
    teilweise im Zeitraum vom 22. März bis 30. April 2020, ist es `offen` (Lesart, siehe Kopf), außer die Anzeige kommt ohnehin
    spätestens am rechnerisch letzten Tag.
    @key 20009440/p37/t1/satz1
    @key 20009440/p37/t1/satz2 -/
def anzeigeRechtzeitig (r : Regel) (kal : Fristkalender) (nachErsterPensionsmeldung : Bool) (kenntnis anzeige : Datum) :
    Option Wertung :=
  if nachErsterPensionsmeldung then none else some <|
  match anzeigeEnde r kal kenntnis with
  | none => .offen
  | some e =>
    if decide (anzeige.toTag ≤ kenntnis.toTag + 14) then .ja
    else if decide (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.von ≤ kenntnis.toTag + 14)
        && decide (kenntnis.toTag ≤ AustrianLawLean.Grundlagen.HemmungFruehjahr2020.bis) then .offen
    else e.rechtzeitig anzeige.toTag

end AustrianLawLean.HEG.Entschaedigung

namespace AustrianLawLean.HEG.Entschaedigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Mindestbemessungsgrundlage 2016: 10 206,00 Euro. Ein Rentenanfall am 1. Juli 2016 mit 10 000 Euro Grundlage zählt 10 206,00 Euro;
    mit 10 206,01 Euro die Grundlage selbst. Ein Anfall 2017 ist nicht gerechnet. -/
theorem mindest_2016 :
    rentenBemessung ⟨2016, 7, 1⟩ 1000000 = some 1020600 ∧
    rentenBemessung ⟨2016, 7, 1⟩ 1020601 = some 1020601 ∧
    rentenBemessung ⟨2017, 1, 1⟩ 1000000 = none := by
  decide

/-- Rentenbeginn: Schädigung am 10. März 2017, Antrag am Freitag, 8. März 2019: Beginn frühestens im April 2017. Die zwei Jahre enden
    rechnerisch am Sonntag, 10. März 2019; ein Antrag am Montag, 11. März, ist offen (`none`), einer am 12. März führt zum Beginn im
    April 2019. Schädigung am 5. Dezember 2017, Antrag am 5. Dezember 2019: Beginn frühestens im Jänner 2018. Schädigung vor dem 1. Juli 2016:
    `none`. -/
theorem rentenbeginn_monat :
    rentenbeginnMonat Regel.zivilrecht argKalender ⟨2017, 3, 10⟩ ⟨2019, 3, 8⟩ = some (2017, 4) ∧
    rentenbeginnMonat Regel.zivilrecht argKalender ⟨2017, 3, 10⟩ ⟨2019, 3, 11⟩ = none ∧
    rentenbeginnMonat Regel.zivilrecht argKalender ⟨2017, 3, 10⟩ ⟨2019, 3, 12⟩ = some (2019, 4) ∧
    rentenbeginnMonat Regel.zivilrecht argKalender ⟨2017, 12, 5⟩ ⟨2019, 12, 5⟩ = some (2018, 1) ∧
    rentenbeginnMonat Regel.zivilrecht argKalender ⟨2016, 5, 1⟩ ⟨2016, 8, 1⟩ = none := by
  decide

/-- Besitzstand: Die neue Rente von 500 Euro liegt unter den übergeleiteten 520 Euro, also bleiben 540 Euro. Bei 520 Euro gilt die neue
    Rente (gleich hoch). Bei Besserung gilt die Regel nicht. Eine Rente, die nicht nach § 15 übergeleitet ist, ist nicht geregelt. -/
theorem besitzstand_grenze :
    neufeststellungRente ⟨2017, 3, 1⟩ true 54000 50000 52000 false = .bisherige 54000 ∧
    neufeststellungRente ⟨2017, 3, 1⟩ true 54000 52000 52000 false = .neue 52000 ∧
    neufeststellungRente ⟨2017, 3, 1⟩ true 54000 50000 52000 true = .nichtGeregelt ∧
    neufeststellungRente ⟨2017, 3, 1⟩ false 54000 50000 52000 false = .nichtGeregelt := by
  decide

/-- Erhöhungsbetrag: Sinkt die Minderung von 60 vH auf 49 vH, ist er einzustellen; von 60 auf 50 vH nicht. Ist die Minderung schon
    unter 50 vH, ist es offen (Lesart). -/
theorem erhoehung_grenze_heg :
    erhoehungVerlangtEinstellung 60 49 = .ja ∧
    erhoehungVerlangtEinstellung 60 50 = .nein ∧
    erhoehungVerlangtEinstellung 40 45 = .offen := by
  decide

/-- Anzeigefrist: Kenntnis am 3. März 2017 (ein Freitag), vierzehn Tage später der 17. März 2017 (ein Freitag). Die Anzeige am
    17. März ist rechtzeitig, am 18. März nicht. Kenntnis am 13. März 2020 (Frist fällt in die Frühjahrszeit): offen. Kenntnis
    im Jahr 2010 (vor dem Inkrafttreten): offen. -/
theorem anzeige_frist_heg :
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2017, 3, 3⟩ ⟨2017, 3, 17⟩ = some .ja ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2017, 3, 3⟩ ⟨2017, 3, 18⟩ = some .nein ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2020, 3, 13⟩ ⟨2020, 4, 30⟩ = some .offen ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2020, 4, 1⟩ ⟨2020, 4, 2⟩ = some .ja ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2010, 5, 1⟩ ⟨2010, 5, 10⟩ = some .offen ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender true ⟨2017, 3, 3⟩ ⟨2017, 3, 18⟩ = none := by
  decide

/-! ## Grenzen (Mutationsprüfung)

Andere Tage in der Schranke 1. 1. 2000 von `anzeigeEnde` sind gleichwertig: Vor dem 1. 7. 2016 gibt es ohnehin `none`. -/

theorem heg_grenzen :
    erhoehungVerlangtEinstellung 50 49 = .ja ∧ erhoehungVerlangtEinstellung 49 45 = .offen ∧
    anzeigeEnde Regel.zivilrecht argKalender ⟨2016, 6, 30⟩ = none ∧
    anzeigeEnde Regel.zivilrecht argKalender ⟨2017, 3, 3⟩ =
      some (Regel.zivilrecht.ende argKalender (Datum.toTag ⟨2017, 3, 17⟩)) ∧
    anzeigeEnde Regel.zivilrecht argKalender ⟨2016, 7, 1⟩ =
      some (Regel.zivilrecht.ende argKalender (Datum.toTag ⟨2016, 7, 15⟩)) ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2020, 4, 1⟩ ⟨2020, 4, 15⟩ = some .ja ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2020, 3, 8⟩ ⟨2020, 4, 30⟩ = some .offen ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2020, 3, 7⟩ ⟨2020, 4, 30⟩ = some .nein ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2020, 4, 30⟩ ⟨2020, 5, 20⟩ = some .offen := by decide +kernel

end AustrianLawLean.HEG.Entschaedigung
