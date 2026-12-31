import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Gemeinde-Personalvertretungsgesetz 1994: Dienststellenausschuss, Wahlrecht, Wahltermine, Wahlzahl

@nicht-modelliert p1/abs1: Geltungsbereich; ob jemand erfasst ist, ist Eingabe `erfasst`
@nicht-modelliert p1/abs2: Begriff der Bediensteten; Eingabe `erfasst`
@nicht-modelliert p1/abs3: Ausnahmen; Eingabe `erfasst`, nicht geprüft
@nicht-modelliert p1/abs4: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Personalvertretung ab fünf Bediensteten
@nicht-modelliert p1/abs5: Rechtspersönlichkeit und Vertretung nach außen
@nicht-modelliert p9/abs1/satz1: Aufgabe der Personalvertreter
@nicht-modelliert p9/abs2: Stichtag der Bedienstetenzahl und keine Änderung während der Funktionsperiode: Eingabe `n`
@nicht-modelliert p9/abs3: Wirkungsbereich
@nicht-modelliert p26/abs1/satz2: Kundmachung an der Anschlagtafel
@nicht-modelliert p26/abs3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Wahl unter Maßnahmen
@nicht-modelliert p26/abs4: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Verlängerung der Wahlperiode
@nicht-modelliert p28/abs2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Prüfung innerhalb von drei Tagen
@nicht-modelliert p28/abs3: hier nicht; die Kundmachungsfrist steht in `StmkGPVG.Wahlverfahren`
@nicht-modelliert p28/abs4: Mängel nach der Kundmachung: nicht gerechnet, offen (siehe Bericht der Nacharbeit)
@nicht-modelliert p31/abs3: Kundmachung der Mandate
@nicht-modelliert p31/abs4: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Öffnen der Wahlkuverts durch Wahlkommissionen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gemeinde-Personalvertretungsgesetz 1994 (Steiermark, Gesetzesnummer `20000442`), geltende Fassung am 30. Dezember 2026.
Abgerufen über den Zwischenspeicher des Projekts (Sammelabruf der Gruppe „Personalvertretung“, 29. Dezember 2026). Dokumentnummern der
modellierten Paragraphen: § 1 (`LST40034339`), § 9 (`LST40007179`, seit 18. 6. 1994), § 23 (`LST40007193`, seit 18. 6. 1994), § 26 (`LST40025965`, seit 8. 4. 2020),
§ 28 (`LST40020332`, seit 11. 8. 2016), § 31 (`LST40007201`, seit 18. 6. 1994).

## Geltungsbeginn

* **§ 26** gilt in der Fassung ab 8. April 2020 (Abs 3: Wahlen unter COVID-19-Maßnahmen, LGBl. Nr. 35/2020). **§ 28** gilt in der Fassung ab
  11. August 2016 (LGBl. Nr. 102/2016). Für Wahltage davor geben `ausschreibungSpaetestens` und `wahlvorschlagSpaetestens` `offen` aus: die
  frühere Fassung ist nicht abgeglichen, und ob sich die gerechneten Sätze geändert haben, ist nicht geprüft. Die Wahlen unter Maßnahmen nach
  § 26 Abs 3 steuert die Eingabe `massnahmen`: `ja` oder `offen` ergibt `offen`. Abs 3 selbst (Ausschreibung nach Wegfall der Maßnahmen) ist
  nicht gerechnet.
* **§ 9, § 23, § 31** stehen seit 18. Juni 1994 unverändert im Index. Das Modul prüft kein Datum vor 1994; für Wahlen davor ist es nicht anzuwenden.
* Die Änderungen des Index, die nach dem 30. Dezember 2026 gelten, sind nicht in diesem Modul.

## Zitate

* **§ 1 Abs 3 Z 2:** „Bedienstete, mit denen ein Dienstverhältnis auf weniger als drei Monate eingegangen worden ist“ (auf sie findet das Gesetz keine Anwendung).
* **§ 9 Abs 1:** „Die Anzahl beträgt für: 5 – 15 Bedienstete 1 16 – 50 Bedienstete 3 51 – 100 Bedienstete 5“, dazu „Bruchteile von hundert werden voll gerechnet.“
* **§ 23 Abs 1:** „Wahlberechtigt sind alle Bediensteten, die am Stichtag seit mindestens einem Monat Bedienstete der Gemeinde sind.“
* **§ 23 Abs 3:** „Wählbar sind die wahlberechtigten Bediensteten, die am Stichtag das 19.Lebensjahr vollendet haben und seit mindestens sechs Monaten Bedienstete der Gemeinde sind.“
* **§ 26 Abs 1 und 2:** „Stichtag ist der Tag, der sieben Wochen vor dem Wahltag liegt.“ Die Ausschreibung ist „spätestens sieben Wochen vor dem Wahltag“ auszuschreiben.
* **§ 28 Abs 1:** Die Wahlvorschläge müssen „bis spätestens drei Wochen vor dem Wahltag“ eingebracht werden und „von doppelt so vielen wahlberechtigten Bediensteten unterfertigt sein, wie Mitglieder in den jeweiligen Ausschuß zu wählen sind.“
* **§ 31 Abs 1 Z 2:** „Als Wahlzahl gilt, wenn ein Personalvertreter zu wählen ist, die größte, wenn zwei Personalvertreter zu wählen sind, die zweitgrößte, wenn drei Personalvertreter zu wählen sind, die drittgrößte Zahl der so angeschriebenen Zahlen und so weiter.“
* **§ 31 Abs 1 Z 3:** „Die Wahlzahl ist auf zwei Dezimalen zu berechnen.“
* **§ 31 Abs 2:** „Jede Wählergruppe erhält so viele Mandate, wie die Wahlzahl in der Zahl der für sie gültig abgegebenen Stimmen enthalten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Monat und Jahr (§ 23 Abs 1 und 3):** Ein Zeitraum „seit mindestens einem Monat“ oder „sechs Monaten“ und das Erreichen eines Alters
  werden mit `Datum.plusMonate` bzw. `Datum.plusJahre` gerechnet. Hat der Zieltag den Tag des Beginns nicht (31. Jänner, 29. Februar), ist der
  Klemmtag selbst `offen` und der Tag danach `ja` (wie im Salzburger Modul; der Text sagt dazu nichts). Die Vollendung des Lebensjahres am
  Geburtstag selbst zählt als vollendet (`ja`). Bei den Dienstzeiten (nicht beim Alter) ist außerdem der Tag vor dem
  rechnerischen Tag `offen`: Der Text sagt nicht, ob der erste Diensttag mitzählt (Dienstbeginn 1. März, Stichtag 31. März).
* **Lesart Stichtag (§ 26 Abs 2):** ‚sieben Wochen‘ sind 49 Kalendertage. Der Stichtag ist der Tag `Wahltag − 49`. Der Text verschiebt
  Rückwärtsfristen nicht; fällt der Tag auf einen Sonntag oder Feiertag, ist die Frist zwischen dem vorangehenden Werktag (§ 903 Satz 3 ABGB
  spiegelbildlich, `vorangehenderWerktag`) und dem rechnerischen Tag `offen` (Lesart, siehe Befunde).
* **Lesart Unterschriften (§ 28 Abs 1):** Unterschriften von Wahlwerbern zählen auf die Zahl (zweiter Satz von Abs 1); ob jede Unterschrift
  von einer wahlberechtigten Person stammt, ist eine Eingabe des Aufrufers (`unterschriften`). Dass das Doppelte auch beim
  Dienststellenpersonalvertreter gilt (ein Mandat, kein Ausschuss, § 9 Abs 1), ist eine Lesart: Der Text nennt den „Ausschuß“.
* **Lesart Wahlzahl (§ 31 Abs 1 Z 2 und 3):** Die Wahlzahl ist die `n`-größte der Quotienten `v / k` (`k = 1 … n`). Sie „ist auf
  zwei Dezimalen zu berechnen“, der Text sagt aber nicht, wie gerundet wird. `mandateW` rechnet exakt, mit abgerundeter und mit
  aufgerundeter Wahlzahl und gibt `none`, wenn die Ergebnisse verschieden sind. `mandate` und `istWahlzahl` sind die exakten
  Hilfsrechnungen.
* **Gleichstand (§ 31 Abs 2):** Das Los nach § 31 Abs 2 Satz 2 ist nicht modelliert. `mandateAlle` gibt den am Gleichstand
  beteiligten Gruppen `none`, wenn die exakte Rechnung mehr Mandate als Sitze ergibt.

## Rechtsprechung

Suche im RIS nach dem Gesetz (‚GdPVG Stmk 1994;‘, Vwgh: 5 Treffer; Lvwg, Vfgh, Justiz: 0 Treffer; Stand 29. Dezember 2026). Die Treffer betreffen
das Benachteiligungsverbot (§ 38), die Verschwiegenheit (§ 40) und eine Dienstbeschreibungsregel, nicht die Paragraphen dieses Moduls. Es gibt daher keinen Rechtssatz zu den Lesarten oben: die
Lesarten sind Lesarten des Textes.

## Befunde

* **Bei 5 bis 15 Bediensteten wählt die Dienststellenversammlung einen Personalvertreter**, der die Funktion des Dienststellenpersonalvertreters ausübt; ein Ausschuss entsteht erst ab drei (`stmkgpvg_anzahl_grenzen`). Unter 5 Bediensteten nennt § 9
  keine Zahl (`none`: § 5 Abs 6 ordnet solche Dienststellen anderen zu), nie 0.
* **Wahlrecht und Wählbarkeit hängen am Stichtag, nicht am Wahltag.** Wer am Stichtag nicht mindestens einen Monat im Dienst ist, ist nicht
  wahlberechtigt, auch wenn er am Wahltag schon einen Monat dabei ist (`dienstzeitEinMonat` rechnet mit dem Stichtag).
* **Fällt eine Rückwärtsfrist auf einen Sonntag oder Feiertag, sagt der Text nichts.** Die Ausschreibung am Sonntag 18. April 2027 (der
  rechnerische Tag) ist im Modell `offen` (`ausschreibung_sonntag`); es gibt keinen Schluss, dass sie verspätet ist.
* **Die Rundung der Wahlzahl kann ein Mandat ändern** (`stmkgpvg_rundung_offen`: Stimmen 200 und 50, drei Sitze, die erste
  Gruppe erhält exakt 3, mit 66,67 nur 2). Offen ist, wie gerundet wird; dann antwortet das Modell `none`.
* **Bei Gleichstand entscheidet das Los** (`stmkgpvg_gleichstand_los`); für die beteiligten Gruppen antwortet das Modell `none`.

## Nicht modelliert

* § 1 Abs 2 und 3 (wer Bediensteter im Sinne des Gesetzes ist, Ausnahmen wie Dienstverhältnisse auf weniger als drei Monate): Eingabe
  `erfasst` in `aktivesWahlrecht`, nicht geprüft.
* § 9 Abs 2 (Stichtag der Bediensteten zählt; Eingabe), § 9 Abs 3.
* § 24 (Wahlausschüsse, Zusammensetzung nach dem Stärkeverhältnis), § 25 (Ruhen der Mitgliedschaft zu einem Wahlausschuss).
* § 28 Abs 2 (drei Tage Prüfung). Wählerlisten, Kundmachungen, Annahme und Anfechtung (§§ 27 bis 29, 32, 34, 36) stehen in
  `StmkGPVG.Wahlverfahren`, die Wahlperiode (§ 22) in `StmkGPVG.Ausschuss`.
* § 23 Abs 2 Z 2 und Abs 4 (Disziplinarstrafen, Dienstenthebung, Wählbarkeitsausschluss nach § 40 Abs 4) sind Eingaben (`ausgeschlossen`), nicht
  geprüft. § 23 Abs 4 Z 1 (leitende Bedienstete mit Einfluss) ist ebenfalls Eingabe.
* § 26 Abs 3 (Wahlen unter Maßnahmen nach dem Epidemiegesetz 1950 oder den COVID-19-Gesetzen): nicht modelliert, siehe Geltungsbeginn.
-/

-- Modultabelle: §§ 9 Abs 1, 23, 26, 28, 31 Gemeinde-Personalvertretungsgesetz 1994, Steiermark (Personalvertreter, Wahlrecht, Wahltermine, Wahlzahl) | `stmkgpvg_anzahl_grenzen`, `ausschreibung_sonntag`, `wahlzahl_beispiel`

namespace AustrianLawLean.StmkGPVG.Wahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassung von § 28 (11. August 2016). -/
def fassungSeit2016 : Datum := ⟨2016, 8, 11⟩

/-- Beginn der Fassung von § 26 (8. April 2020). -/
def fassungSeit2020 : Datum := ⟨2020, 4, 8⟩

/-! ## § 9 Abs 1: Zahl der Personalvertreter -/

/-- Zahl der Personalvertreter eines Dienststellenausschusses nach § 9 Abs 1 bei `n` Bediensteten am Stichtag (§ 9 Abs 2). `none` unter fünf
    Bediensteten (§ 5 Abs 6 ordnet solche Dienststellen zu; nicht geregelt, nie 0). Über 100 Bedienstete kommt je angefangene hundert ein
    Personalvertreter dazu („Bruchteile von hundert werden voll gerechnet“). Ein Personalvertreter bedeutet: Er übt die Funktion des
    Dienststellenpersonalvertreters aus.
    @key p9/abs1/satz2 @key p9/abs1/satz3 @key p9/abs1/satz4 @key p9/abs1/satz5 -/
def anzahlPersonalvertreter (n : Nat) : Option Nat :=
  if n < 5 then none
  else if n ≤ 15 then some 1
  else if n ≤ 50 then some 3
  else if n ≤ 100 then some 5
  else some (5 + (n - 100 + 99) / 100)

/-- Grenzen der Staffel: 15 und 16 Bedienstete, 50 und 51, 100 und 101, 200 und 201; unter fünf nicht geregelt. -/
theorem stmkgpvg_anzahl_grenzen :
    anzahlPersonalvertreter 4 = none ∧ anzahlPersonalvertreter 5 = some 1 ∧ anzahlPersonalvertreter 15 = some 1 ∧
    anzahlPersonalvertreter 16 = some 3 ∧ anzahlPersonalvertreter 50 = some 3 ∧ anzahlPersonalvertreter 51 = some 5 ∧
    anzahlPersonalvertreter 100 = some 5 ∧ anzahlPersonalvertreter 101 = some 6 ∧ anzahlPersonalvertreter 200 = some 6 ∧
    anzahlPersonalvertreter 201 = some 7 := by
  decide

/-- Beispiel: 1 200 Bedienstete ergeben 5 + 1 100 / 100 = 16 Personalvertreter (11 weitere Hunderter über 100); 1 201 ergibt 17, weil der
    Bruchteil voll zählt. -/
theorem anzahl_beispiel_1200 : anzahlPersonalvertreter 1200 = some 16 ∧ anzahlPersonalvertreter 1201 = some 17 := by
  decide

/-! ## Fristen und Zeiträume: eine Klemmregel für alle Zeiträume dieses Moduls -/

/-- Ist ein Zeitraum, der am Tag `start` beginnt und mit dem Tag `frueh` (ohne Klemmung) endet, am Stichtag `stichtag` vollendet? `frueh` ist
    `start.plusMonate n` bzw. `start.plusJahre n`. Hat der Zieltag den Tag des Beginns nicht (Klemmung, etwa 31. Jänner → 28. Februar), ist der
    Klemmtag `offen` und der Tag danach `ja` (Lesart, siehe Kopf). Ohne Klemmung: `ja` ab dem Tag, sonst `nein`. -/
def klemmfrist (start frueh stichtag : Datum) : Wertung :=
  let spaet := if frueh.tag < start.tag then frueh.folgetag else frueh
  if Datum.le spaet stichtag then .ja
  else if Datum.le frueh stichtag then .offen
  else .nein

/-! ## § 23: Wahlrecht und Wählbarkeit -/

/-- Eine Dienstzeit: wie `klemmfrist`, aber der Tag vor dem rechnerischen Tag ist `offen` (zählt der erste Diensttag mit, ist
    die Zeit mit Ablauf dieses Tages voll; der Text sagt nicht, wie zu zählen ist). -/
def dienstfrist (start frueh stichtag : Datum) : Wertung :=
  if klemmfrist start frueh stichtag = .nein ∧ Datum.le frueh stichtag.folgetag = true then .offen
  else klemmfrist start frueh stichtag

/-- § 23 Abs 1: aktives Wahlrecht nach der Dienstzeit (‚seit mindestens einem Monat am Stichtag‘).
    @key p23/abs1 -/
def dienstzeitEinMonat (dienstBeginn stichtag : Datum) : Wertung :=
  dienstfrist dienstBeginn (dienstBeginn.plusMonate 1) stichtag

/-- § 23 Abs 3: „seit mindestens sechs Monaten“ Bedienstete der Gemeinde. -/
def dienstzeitSechsMonate (dienstBeginn stichtag : Datum) : Wertung :=
  dienstfrist dienstBeginn (dienstBeginn.plusMonate 6) stichtag

/-- § 23 Abs 3: das 19. Lebensjahr am Stichtag vollendet (der Geburtstag selbst zählt). -/
def neunzehnJahre (geburt stichtag : Datum) : Wertung :=
  klemmfrist geburt (geburt.plusJahre 19) stichtag

/-- § 23 Abs 1 und 2: Aktives Wahlrecht. `erfasst` ist die Eingabe, ob die Person Bedienstete im Sinne des § 1 Abs 2 ist und
    keine Ausnahme des § 1 Abs 3 greift (etwa ein Dienstverhältnis auf weniger als drei Monate). `ausgeschlossen` ist die
    Eingabe, ob der Ausschluss nach Abs 2 Z 1 (vom Wahlrecht in den Gemeinderat ausgeschlossen) oder Z 2 (über den Verweis
    hinausgehende Disziplinarstrafe während der Dauer) vorliegt. Nach Z 1 sind Staatsbürgerschaft, Wohnsitz außerhalb der
    Gemeinde und Alter unerheblich; sie sind keine Ausschlussgründe.
    @key p23/abs2 -/
def aktivesWahlrecht (dienstBeginn stichtag : Datum) (erfasst ausgeschlossen : Wertung) : Wertung :=
  Wertung.und (Wertung.und erfasst (dienstzeitEinMonat dienstBeginn stichtag)) (Wertung.nicht ausgeschlossen)

/-- § 23 Abs 3 und 4: passives Wahlrecht. `wahlberechtigt` ist das aktive Wahlrecht (Abs 3 verlangt „die wahlberechtigten Bediensteten“, Eingabe
    etwa über `aktivesWahlrecht`). `ausgeschlossen` fasst die Ausschlüsse des Abs 4 Z 1 bis 4 zusammen (Eingabe, nicht geprüft).
    @key p23/abs3 @key p23/abs4 -/
def passivesWahlrecht (geburt dienstBeginn stichtag : Datum) (wahlberechtigt ausgeschlossen : Wertung) : Wertung :=
  Wertung.und (Wertung.und (Wertung.und (neunzehnJahre geburt stichtag) (dienstzeitSechsMonate dienstBeginn stichtag)) wahlberechtigt)
    (Wertung.nicht ausgeschlossen)

/-- Die Klemmung und die Grenze des § 23: bei Dienstbeginn am 31. Jänner 2027 ist am 26. Februar `nein`, am 27. und 28. Februar
    `offen`, am 1. März `ja`. -/
theorem dienstzeit_klemme :
    dienstzeitEinMonat ⟨2027, 1, 31⟩ ⟨2027, 2, 26⟩ = .nein ∧ dienstzeitEinMonat ⟨2027, 1, 31⟩ ⟨2027, 2, 27⟩ = .offen ∧
    dienstzeitEinMonat ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = .offen ∧ dienstzeitEinMonat ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ = .ja := by
  decide

/-- Sechs Monate ab dem 1. März 2027: am 30. August `nein`, am 31. August `offen`, am 1. September `ja`. -/
theorem stmkgpvg_sechs_monate_grenze :
    dienstzeitSechsMonate ⟨2027, 3, 1⟩ ⟨2027, 8, 30⟩ = .nein ∧ dienstzeitSechsMonate ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = .offen ∧
    dienstzeitSechsMonate ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .ja := by
  decide

/-- Ein Ausschluss oder die fehlende Erfassung nach § 1 nimmt das aktive Wahlrecht, auch bei langer Dienstzeit. -/
theorem stmkgpvg_aktiv_ausschluss :
    aktivesWahlrecht ⟨2020, 1, 1⟩ ⟨2026, 12, 30⟩ .ja .nein = .ja ∧
    aktivesWahlrecht ⟨2020, 1, 1⟩ ⟨2026, 12, 30⟩ .ja .ja = .nein ∧
    aktivesWahlrecht ⟨2020, 1, 1⟩ ⟨2026, 12, 30⟩ .nein .nein = .nein ∧
    aktivesWahlrecht ⟨2020, 1, 1⟩ ⟨2026, 12, 30⟩ .offen .nein = .offen := by
  decide

/-- Das 19. Lebensjahr: geboren am 15. Juni 2008 ist man am 15. Juni 2027 volljährig im Sinne des Abs 3 (`ja`), am Tag davor nicht (`nein`). -/
theorem neunzehn_grenze :
    neunzehnJahre ⟨2008, 6, 15⟩ ⟨2027, 6, 15⟩ = .ja ∧ neunzehnJahre ⟨2008, 6, 15⟩ ⟨2027, 6, 14⟩ = .nein := by
  decide

/-- Ein feststehender Ausschluss (`ja`) macht die Wählbarkeit unmöglich; ein offener (`offen`) lässt sie offen, wenn die übrigen Voraussetzungen
    erfüllt sind. Fehlt die Wahlberechtigung (`nein`), ist man nicht wählbar. -/
theorem passiv_ausschluss_fest :
    passivesWahlrecht ⟨2000, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2026, 12, 30⟩ .ja .ja = .nein ∧
    passivesWahlrecht ⟨2000, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2026, 12, 30⟩ .ja .offen = .offen ∧
    passivesWahlrecht ⟨2000, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2026, 12, 30⟩ .nein .nein = .nein := by
  decide

/-! ## § 26 und § 28: Wahltermine -/

/-- Die Frist ‚sieben Wochen‘ aus § 26 Abs 1 und 2 als Kalendertage. -/
def siebenWochen : Nat := 49

/-- Die Frist ‚drei Wochen‘ aus § 28 Abs 1 als Kalendertage. -/
def dreiWochen : Nat := 21

/-- Stichtag (§ 26 Abs 2): der Tag, der sieben Wochen (49 Kalendertage) vor dem Wahltag liegt. Der Stichtag selbst verschiebt sich nicht (der
    Text sagt es nicht). `none` für Wahltage vor der Fassung von 2020 (nicht abgeglichen).
    @key p26/abs2 -/
def stichtag (wahltag : Datum) : Option Datum :=
  if Datum.lt wahltag fassungSeit2020 then none
  else some (Datum.ofTag (Datum.toTag wahltag - siebenWochen))

/-- Eine Rückwärtsfrist ohne Verschiebungsregel (§ 26 Abs 1, § 28 Abs 1): `ereignis` ist rechtzeitig, wenn es bis zum rechnerischen Tag `tage`
    Kalendertage vor dem Wahltag liegt. Fällt der rechnerische Tag auf einen Sonntag oder Feiertag, sagt der Text nichts: bis zum vorangehenden
    Werktag (`vorangehenderWerktag`, § 903 Satz 3 ABGB spiegelbildlich, der Samstag zählt als Werktag) `ja`, bis zum rechnerischen Tag `offen`,
    danach `nein` (Lesart, siehe Kopf). -/
def spaetestensVor (wahltag ereignis : Datum) (tage : Nat) : Wertung :=
  let rechnerisch := Datum.toTag wahltag - tage
  let frueh := vorangehenderWerktag argKalender rechnerisch
  let e := Datum.toTag ereignis
  if e ≤ frueh then .ja
  else if e ≤ rechnerisch then .offen
  else .nein

/-- § 26 Abs 1: die Ausschreibung spätestens sieben Wochen vor dem Wahltag. `massnahmen` ist die Eingabe, ob die Wahl unter Maßnahmen nach § 26
    Abs 3 steht (`nein`: nicht; `ja` oder `offen`: die Frist ist `offen`). `offen` für Wahltage vor 8. April 2020 (Fassung).
    @key p26/abs1/satz1 -/
def ausschreibungSpaetestens (wahltag ausschreibung : Datum) (massnahmen : Wertung) : Wertung :=
  match massnahmen with
  | .nein => if Datum.lt wahltag fassungSeit2020 then .offen else spaetestensVor wahltag ausschreibung siebenWochen
  | _ => .offen

/-- Gemeinde-Personalvertretungs-Wahlordnung 1994 § 9 Abs 1: am letzten Tag „bis 13 Uhr“ (780 Minuten nach Mitternacht). `minute` ist
    die Uhrzeit der Einbringung; ohne sie ist der letzte Tag `offen`. -/
def amLetztenTag (letzter einbringung : AustrianLawLean.AVG.Fristen.Tag) (minute : Option Nat) : Wertung :=
  if einbringung < letzter then .ja
  else if letzter < einbringung then .nein
  else match minute with
    | some m => Wertung.ofBool (decide (m ≤ 780))
    | none => .offen

/-- § 28 Abs 1 mit § 9 Abs 1 und § 33 Abs 4 der Wahlordnung: der Wahlvorschlag spätestens drei Wochen vor dem Wahltag bis 13 Uhr. Fällt
    der rechnerische Tag auf einen freien Tag, sind drei Lesarten möglich: der vorangehende Werktag, der Tag selbst, oder (§ 33 Abs 4
    Wahlordnung: Samstag, Sonntag, Feiertag, Karfreitag) der nächste Werktag; weichen die Ergebnisse ab, `offen`. `offen` für Wahltage vor
    11. August 2016 (Fassung). @key p28/abs1/satz1 -/
def wahlvorschlagSpaetestens (wahltag einbringung : Datum) (minute : Option Nat) : Wertung :=
  if Datum.lt wahltag fassungSeit2016 then .offen
  else
    let rechnerisch := Datum.toTag wahltag - dreiWochen
    let frueh := vorangehenderWerktag argKalender rechnerisch
    let spaet := verschiebeP (Regel.zpo126.frei argKalender true) 30 rechnerisch
    let e := Datum.toTag einbringung
    let a := amLetztenTag frueh e minute
    if a = amLetztenTag rechnerisch e minute ∧ a = amLetztenTag spaet e minute then a else .offen

/-- § 28 Abs 1: Unterschriften. `unterschriften` zählt auch die Unterschriften von Wahlwerbern (§ 28 Abs 1 zweiter Satz); `k` ist die Zahl der
    zu wählenden Mitglieder. Die Eingabe, ob jede Unterschrift von einer wahlberechtigten Person stammt, liegt beim Aufrufer.
    @key p28/abs1/satz1 @key p28/abs1/satz2 -/
def unterschriftenReichen (k unterschriften : Nat) : Bool :=
  decide (2 * k ≤ unterschriften)

set_option maxRecDepth 100000 in
/-- Beispiel: Wahltag Sonntag 6. Juni 2027 (`stichtag` 18. April 2027, ein Sonntag). Die Ausschreibung am Freitag 16. April ist rechtzeitig;
    am Montag 19. April ist sie nach dem rechnerischen Tag zu spät; am Samstag 17. April ist sie rechtzeitig, am Sonntag 18. April `offen`. -/
theorem ausschreibung_sonntag :
    stichtag ⟨2027, 6, 6⟩ = some ⟨2027, 4, 18⟩ ∧
    ausschreibungSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 4, 16⟩ .nein = .ja ∧
    ausschreibungSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 4, 17⟩ .nein = .ja ∧
    ausschreibungSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 4, 18⟩ .nein = .offen ∧
    ausschreibungSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 4, 19⟩ .nein = .nein ∧
    ausschreibungSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 4, 19⟩ .offen = .offen := by
  decide

set_option maxRecDepth 100000 in
/-- § 28 Abs 1: drei Wochen vor dem Wahltag bis 13 Uhr. Mittwoch 9. Juni 2027: der 19. Mai bis 13 Uhr ist rechtzeitig, um 13:01 und
    am 20. Mai nicht, ohne Uhrzeit `offen`. Sonntag 6. Juni 2027: der rechnerische Tag 16. Mai ist Pfingstsonntag, der 17.
    Pfingstmontag; bis zum 18. ist die Lage `offen`, am 19. zu spät. Die Fassungsgrenzen: vor dem 11. August 2016 `offen`
    (Wahlvorschlag), vor dem 8. April 2020 kein Stichtag. -/
theorem stmkgpvg_wahlvorschlag_grenzen :
    wahlvorschlagSpaetestens ⟨2027, 6, 9⟩ ⟨2027, 5, 19⟩ (some 780) = .ja ∧
    wahlvorschlagSpaetestens ⟨2027, 6, 9⟩ ⟨2027, 5, 19⟩ (some 781) = .nein ∧
    wahlvorschlagSpaetestens ⟨2027, 6, 9⟩ ⟨2027, 5, 19⟩ none = .offen ∧
    wahlvorschlagSpaetestens ⟨2027, 6, 9⟩ ⟨2027, 5, 18⟩ none = .ja ∧
    wahlvorschlagSpaetestens ⟨2027, 6, 9⟩ ⟨2027, 5, 20⟩ (some 0) = .nein ∧
    wahlvorschlagSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 5, 14⟩ none = .ja ∧
    wahlvorschlagSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 5, 17⟩ (some 600) = .offen ∧
    wahlvorschlagSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 5, 18⟩ (some 600) = .offen ∧
    wahlvorschlagSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 5, 19⟩ (some 600) = .nein ∧
    wahlvorschlagSpaetestens ⟨2016, 8, 10⟩ ⟨2016, 6, 1⟩ none = .offen ∧ wahlvorschlagSpaetestens ⟨2016, 8, 11⟩ ⟨2016, 6, 1⟩ none = .ja ∧
    stichtag ⟨2020, 4, 7⟩ = none ∧ stichtag ⟨2020, 4, 8⟩ = some ⟨2020, 2, 19⟩ := by
  decide

/-- Der Wahlvorschlag für drei Mitglieder braucht sechs Unterschriften: sechs reichen, fünf nicht. Gezählt werden nur Unterschriften
    wahlberechtigter Bediensteter; Schriftform und zuständiger Wahlausschuss (§ 28 Abs 1) sind nicht modelliert. -/
theorem unterschriften_drei :
    unterschriftenReichen 3 6 = true ∧ unterschriftenReichen 3 5 = false := by
  decide

/-! ## § 31: Wahlzahl und Mandate -/

/-- Zahl der Quotienten `v / k` mit `k = 1 … n` über alle Stimmenzahlen `stimmen`, die `≥ p/q` (`streng = false`) bzw. `> p/q` (`streng = true`)
    sind. Die Bedingung `v / k ≥ p / q` ist in ganzen Zahlen `p * k ≤ v * q`. -/
def anzahlQuotienten (stimmen : List Nat) (n p q : Nat) (streng : Bool) : Nat :=
  stimmen.foldl (fun acc v =>
    acc + ((List.range n).filter (fun j =>
      if streng then decide (p * (j + 1) < v * q) else decide (p * (j + 1) ≤ v * q))).length) 0

/-- `p/q` ist die Wahlzahl für `n` Mandate (§ 31 Abs 1 Z 2): Es gibt mindestens `n` Quotienten `≥ p/q`, aber weniger als `n` `> p/q`; also ist sie
    die `n`-größte der angeschriebenen Zahlen (mit ihrer Vielfachheit). `p` und `q` sind positiv (Rundung auf zwei Dezimalen nicht modelliert).
    @key p31/abs1/satz1 @key p31/abs1/satz2 @key p31/abs1/z1 @key p31/abs1/z2 -/
def istWahlzahl (stimmen : List Nat) (n p q : Nat) : Bool :=
  decide (0 < p) && decide (0 < q) && decide (n ≤ anzahlQuotienten stimmen n p q false) &&
    decide (anzahlQuotienten stimmen n p q true < n)

/-- Die Mandate einer Wählergruppe mit `v` Stimmen bei der Wahlzahl `p/q` (§ 31 Abs 2): `⌊v / (p/q)⌋ = ⌊v * q / p⌋`. -/
def mandate (v p q : Nat) : Nat := v * q / p

/-- Die Mandate einer Wählergruppe, soweit die nicht geregelte Rundung der Wahlzahl auf zwei Dezimalen (§ 31 Abs 1 Z 3) nichts
    ändert: exakt, mit abgerundeter und mit aufgerundeter Wahlzahl `p/q` gerechnet; `none`, wenn die drei nicht übereinstimmen.
    @key p31/abs1/z3 -/
def mandateW (v p q : Nat) : Option Nat :=
  if mandate v p q = v * 100 / (p * 100 / q) ∧ mandate v p q = v * 100 / ((p * 100 + q - 1) / q) then some (mandate v p q)
  else none

/-- Alle Wählergruppen bei `n` Sitzen und der Wahlzahl `p/q`: Ergibt die exakte Rechnung mehr Mandate als Sitze, entscheidet
    das Los (§ 31 Abs 2 Satz 2); die am Gleichstand beteiligten Gruppen (ein Quotient gleich der Wahlzahl) erhalten `none`.
    Sonst je Gruppe `mandateW`.
    @key p31/abs2 -/
def mandateAlle (stimmen : List Nat) (n p q : Nat) : List (Option Nat) :=
  stimmen.map fun v =>
    if n < (stimmen.map (mandate · p q)).sum ∧ p ≤ v * q ∧ v * q % p = 0 then none else mandateW v p q

/-- Stimmen 200 und 50, drei Sitze, Wahlzahl 200/3: exakt drei Mandate für die erste Gruppe, mit 66,67 nur zwei; daher offen.
    Bei Wahlzahl 300 stimmen alle Rechnungen überein. -/
theorem stmkgpvg_rundung_offen :
    istWahlzahl [200, 50] 3 200 3 = true ∧ mandate 200 200 3 = 3 ∧ mandateW 200 200 3 = none ∧
    mandateW 600 300 1 = some 2 := by
  decide

/-- Gleichstand: die beteiligten Gruppen bleiben offen; ohne Gleichstand stehen die Mandate fest. -/
theorem stmkgpvg_gleichstand_los :
    mandateAlle [400, 200, 200] 3 200 1 = [none, none, none] ∧ mandateAlle [100, 100] 1 100 1 = [none, none] ∧
    mandateAlle [600, 300, 100] 3 300 1 = [some 2, some 1, some 0] := by
  decide

/-- Beispiel: drei Personalvertreter, Stimmen 600, 300 und 100. Die drittgrößte angeschriebene Zahl ist 300 (600, 300, 300, 200, 150, …):
    Wahlzahl 300, Mandate 2, 1 und 0, zusammen 3. -/
theorem wahlzahl_beispiel :
    istWahlzahl [600, 300, 100] 3 300 1 = true ∧ mandate 600 300 1 = 2 ∧ mandate 300 300 1 = 1 ∧ mandate 100 300 1 = 0 := by
  decide

/-- Gleichstand an der Wahlzahl: Stimmen 400, 200 und 200 für drei Personalvertreter. Wahlzahl 200. Die Mandate 2, 1 und 1 ergeben zusammen 4
    statt 3 Sitzen: Dann entscheidet das Los (§ 31 Abs 2 Satz 2), das hier nicht modelliert ist. -/
theorem gleichstand_beispiel :
    istWahlzahl [400, 200, 200] 3 200 1 = true ∧
      mandate 400 200 1 + mandate 200 200 1 + mandate 200 200 1 = 4 := by
  decide

/-- Eine höhere Stimmenzahl bekommt nie weniger Mandate (bei gleicher Wahlzahl). -/
theorem mandate_mono (v w p q : Nat) (h : v ≤ w) : mandate v p q ≤ mandate w p q :=
  Nat.div_le_div_right (Nat.mul_le_mul_right q h)

set_option maxRecDepth 100000 in
/-- Fällt der rechnerische Tag auf den Samstag, 22. Mai 2027, ist der Sonntag danach offen (Verschiebung auf Montag möglich). -/
theorem stmkgpvg_wahlvorschlag_samstag :
    wahlvorschlagSpaetestens ⟨2027, 6, 12⟩ ⟨2027, 5, 23⟩ (some 600) = .offen := by
  decide +kernel

set_option maxRecDepth 100000 in
/-- Fällt der rechnerische Tag auf den Karfreitag, 26. März 2027, ist auch der Ostermontag offen. -/
theorem stmkgpvg_wahlvorschlag_karfreitag :
    wahlvorschlagSpaetestens ⟨2027, 4, 16⟩ ⟨2027, 3, 29⟩ (some 600) = .offen := by
  decide +kernel

end AustrianLawLean.StmkGPVG.Wahl
