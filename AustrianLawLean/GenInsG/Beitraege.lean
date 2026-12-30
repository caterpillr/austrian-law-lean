import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Genossenschaftsinsolvenz: Beitragsberechnung, Nachschüsse, Erinnerung und Vollstreckbarkeit (GenInsG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Genossenschaftsinsolvenzgesetz (Gesetzesnummer `10001739`), geltende Fassung am 30. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 3 (`NOR40263715`, seit 1. Jänner 2025; Abs 2 mit dem Verweis auf § 76 GenG, vorher `NOR40120709` mit §§ 2, 53 und 79 GenG; die Regel
ist dieselbe), § 6 (`NOR40120710`, seit 1. August 2010), § 8 (`NOR40120712`, seit 1. August 2010), § 15 (`NOR40120714`, seit 1. August 2010).
Die Fassung von 2010 gilt nach § 18 Abs 3 seit 1. August 2010; davor gibt das Modell kein Ergebnis (`offen`).

## Geltungsbeginn

* Die heutige Fassung gilt seit 1. August 2010 (§ 18 Abs 3, BGBl. I Nr. 58/2010); davor gibt das Modell `offen`. § 1 Abs 1 und 2 sowie § 3 Abs 2 und 4 gelten seit 1. Jänner 2025 (BGBl. I Nr. 133/2024). Für § 3 Abs 2 ist die Regel der Fassung von 2010 dieselbe.
* **COVID-Hemmung 2020 (22. März bis 30. April 2020):** Die Erinnerungsfrist des § 6 Abs 1 ist eine Verfahrensfrist vor einem Gericht; fällt sie in diesen Zeitraum, ist das Ergebnis `offen`, weil die Verlängerung nicht geprüft ist (Hemmung nach den COVID-19-Justiz-Begleitgesetz-Vorschriften, nicht modelliert). Die Vollstreckbarkeit folgt der Erinnerungsfrist.

## Lesarten (nicht vom Gesetz angeordnet)

* **Fristen: der Rahmen ist ein Parameter** (Erinnerung nach § 6 Abs 1, Vollstreckbarkeit nach § 8 Abs 3). Das Gesetz nennt keinen Rahmen für
  Verschiebungen; der Rahmen ist ein Parameter `r`, die Aufrufer setzen ihn (hier beispielhaft `Regel.zivilrecht`). Fällt das Ende auf einen freien Tag,
  rückt es nach `r`. Bei § 8 Abs 3 („nach Ablauf des 14. Tages“) sagt der Text nicht, ob ein freier Tag das Ende hinausschiebt: Zwischen dem 14. Tag und dem
  verschobenen Ende ist die Vollstreckbarkeit `offen`.
* **Haftung bei Auflösung** (§ 3 Abs 3): Angenommen ist, dass die Haftung bei der Auflösung nicht erloschen war und kein Ausscheiden durch Übertragung
  vorliegt. Das Ergebnis steht vor der Anrechnung nach Abs 4.
* **Der Tag der öffentlichen Bekanntmachung** ist der Tag, an dem die Insolvenzdatei die Berechnung zeigt. Die Erinnerungsfrist des § 6 Abs 1 und die
  Vollstreckbarkeit des § 8 Abs 3 rechnen vom Tag der jeweiligen Bekanntmachung (die Berechnung selbst oder der Genehmigungsbeschluss des § 8 Abs 2).
* **Anteil nach dem Verhältnis** (§ 3 Abs 2): Gleiche Verteilung nach den Geschäftsanteilen, wenn das Statut nichts anderes bestimmt. Ein Statut mit
  anderer Verteilung ist nicht modelliert. Das Ergebnis in ganzen Cent: Lässt sich der Anteil nicht ohne Rest berechnen und gibt das Gesetz keine Rundung
  an, ist das Ergebnis `none`.

## Befunde

* **Die Nachschusspflicht endet bei der Haftungsgrenze** (`nachschussNachVerhaeltnis`): Keiner zahlt mehr als seine Haftung, auch wenn der
  anteilige Betrag höher wäre. Das gilt nur für den Verteilungsschlüssel der Geschäftsanteile.
* **Das Unterbleiben des Verfahrens ist nur eine notwendige Bedingung** (`unterbleibenMoeglich`, § 15 Abs 2): Das Verfahren darf nur dann unterbleiben,
  wenn die Nachschüsse die Kosten nicht decken. Ist das erfüllt, ist das Ergebnis trotzdem `offen`, weil die Bedingungen der §§ 71 und
  123a IO nicht geprüft sind. Gedeckte Kosten sind `nein`.
* **Die Erinnerung und die Vollstreckbarkeit zählen beide 14 Tage, aber ab verschiedenen Tagen** (`erinnerungRechtzeitig`, `vollstreckbarAb`): Die Erinnerungsfrist
  hängt an der Bekanntmachung der Berechnung, die Vollstreckbarkeit an der des Genehmigungsbeschlusses; beide Daten sind Eingaben. Eine Erinnerung oder eine Beschwerde hemmt die Vollstreckbarkeit nach dem Text nicht; § 9 Abs 2 gibt dafür
  nur die Möglichkeit eines Aufschubs durch das Gericht, und das ist eine Eingabe, nicht modelliert.

## Rechtsprechung

Abfrage im RIS nach ‚Genossenschaftsinsolvenzgesetz‘ (Justiz: Rechtssätze und Entscheidungstexte) und ‚Genossenschafter UND Nachschuss‘ (Justiz):
keine Treffer. Zu den modellierten Sätzen gibt es keine Rechtsprechung im RIS. Die Lesarten oben sind Annahmen des Modells.

## Nicht modelliert

* @nicht-modelliert p1/abs1: Der Anspruch gegen die Genossenschafter auf Deckung des Abganges (kein unmittelbarer Anspruch der Gläubiger): Rechtsfolge ohne Zahl.
* @nicht-modelliert p1/abs2: Forderungen ausgeschiedener Genossenschafter auf das Guthaben (§ 79 GenG) sind keine Insolvenzforderungen: Eine
  Rechtsfolge ohne Frist oder Zahl; die Einordnung des einzelnen Anspruchs ist eine Tatsachenfrage.
* @nicht-modelliert p2: Aufstellung der Beitragsberechnung: Verfahrenspflicht des Masseverwalters, ohne Frist.
* @nicht-modelliert p3/abs1: Volleinzahlung der Geschäftsanteile vor den Nachschüssen: Eingabe (noch nicht fällige Beträge), keine Rechnung im Modell; der Abgang des Modells ist der Restabgang danach. Ein Statut mit anderer Verteilung des Verlustes (Abs 2) ist Eingabe, das Modell rechnet nur den Schlüssel der Geschäftsanteile.
* @nicht-modelliert p3/abs4: Anrechnung eines Beitrags eines früher ausgeschiedenen Genossenschafters auf den Nachschuss: nicht gerechnet, das Ergebnis steht vor der Anrechnung.
* @nicht-modelliert p8/abs1: Ausfertigungen der genehmigten Berechnung an den Masseverwalter und den Vorstand (Zustellung): keine Frist.
* @nicht-modelliert p8/abs2: Beschluss über die Genehmigung und seine Bekanntmachung: Eingabe des Datums (`genehmigungBekanntmachung`), Hinweis an die Beteiligten ohne Frist.
* @nicht-modelliert p15/abs1: Sinngemäße Anwendung bei fehlendem Vermögen: Zuständigkeit der Liquidatoren oder des Vorstands, keine Frist.
* @nicht-modelliert p3/abs3/satz1: Nur nachschusspflichtig, wessen Haftung bei der Auflösung noch nicht erloschen war: Voraussetzung des Aufrufers (Annahme im Kopf).
* @nicht-modelliert p3/abs3/satz2: Ausgeschiedene Genossenschafter sind nur subsidiär nachschusspflichtig, wenn der Erwerber nicht zahlt: nicht gerechnet (Annahme im Kopf).
* @nicht-modelliert p4: Uneinbringliche Beiträge und das Verteilen auf die übrigen: Ermessen des Masseverwalters (Anhörung des Gläubigerausschusses).
* @nicht-modelliert p5: Namen in der Beitragsberechnung und Begründung bei nicht berücksichtigten Genossenschaftern: Form.
* @nicht-modelliert p6/abs2: Unmittelbare Benachrichtigung der Beteiligten: Pflicht ohne Frist.
* @nicht-modelliert p7: Genehmigung der Beitragsberechnung und Ausschluss der Rechtswege: Die Wertungen (kein Bedenken, keine Erinnerungen)
  sind Eingaben; Ausschluss von Erinnerungen wegen Zahlungsunfähigkeit (Abs 3) ist eine Rechtsfolge ohne Zahl.
* @nicht-modelliert p9: Rekurs gegen die genehmigte Beitragsberechnung und Aufschub der Exekution: Gerichtsermessen.
* @nicht-modelliert p10: Einbringung und Zurückbehalt der Beiträge: Pflichten des Masseverwalters ohne Frist.
* @nicht-modelliert p11: Zusatzberechnung: wiederholt die §§ 3 bis 10, Rechnung nicht getrennt modelliert.
* @nicht-modelliert p12: Rückzahlung überzahlter Beiträge nach dem Schlussergebnis: Verhältnisrechnung mit Beträgen, keine Frist.
* @nicht-modelliert p13: Aufrechnung nur bis zum Betrag des rechtskräftig genehmigten Verteilungsentwurfs: Eingabe.
* @nicht-modelliert p14: Kein Rückgriff gegen andere Genossenschafter: Rechtsfolge ohne Zahl.
* @nicht-modelliert p16: Generalversammlung durch den Masseverwalter: Befugnis, keine Frist.
* @nicht-modelliert p17: Sanierungsverfahren bei Erwerbs- und Wirtschaftsgenossenschaften und Vermögensverzeichnis: Verweise, keine Frist.
* @nicht-modelliert p18: Inkrafttreten und Fassungen (Geltungsbeginn oben, `inkrafttreten`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Abs 2, 6 Abs 1, 8 Abs 2 und 3, 15 Abs 2 Genossenschaftsinsolvenzgesetz (Nachschuss, Erinnerung, Vollstreckbarkeit, Unterbleiben) | `nachschussNachVerhaeltnis`, `erinnerungRechtzeitig`, `vollstreckbarAb`, `unterbleibenMoeglich`

namespace AustrianLawLean.GenInsG.Beitraege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Tag, ab dem die heutige Fassung der hier modellierten Sätze gilt (§ 18 Abs 3, BGBl. I Nr. 58/2010). -/
def inkrafttretenFassung : Datum := ⟨2010, 8, 1⟩

/-- **§ 6 Abs 1 (Erinnerung gegen die Beitragsberechnung):** Die Erinnerung ist binnen 14 Tagen anzubringen. Ereignis ist die öffentliche Bekanntmachung
    (`bekanntmachung`); der Ereignistag zählt nicht mit. Ein Ende auf einen freien Tag rückt nach `r` (Lesart oben). Vor 2010 `offen`.
    Berührt die Frist den Zeitraum der COVID-Hemmung 2020, ist sie bis zum ungehemmten Ende jedenfalls gewahrt (`ja`), danach `offen`.
    * @key p6/abs1 -/
def erinnerungRechtzeitig (r : Regel) (bekanntmachung t : Datum) : Wertung :=
  let ende := bekanntmachung.plusTage 14
  if Datum.lt bekanntmachung inkrafttretenFassung then .offen
  else if Datum.le bekanntmachung ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 21⟩ ende then
    if Datum.le t ende then .ja else .offen
  else (r.ende (argKalender .offen) ende.toTag).rechtzeitig t.toTag

/-- **§ 8 Abs 3 (Vollstreckbarkeit der genehmigten Beitragsberechnung):** „nach Ablauf des 14. Tages, von der öffentlichen Bekanntmachung an“. Das
    Datum ist die Bekanntmachung des Genehmigungsbeschlusses (§ 8 Abs 2), nicht die Bekanntmachung der Berechnung nach § 6 Abs 1, auch wenn beide
    Fristen gleich lang sind. Bis zum 14. Tag `nein`, nach dem Ende samt Verschiebung nach `r` `ja`. Dazwischen `offen`: ob ein freier Tag den bloßen
    Zeitablauf verlängert, sagt das Gesetz nicht. Ebenso `offen` bei einem offenen Ende.
    * @key p8/abs3 -/
def vollstreckbarAb (r : Regel) (genehmigungBekanntmachung t : Datum) : Wertung :=
  match erinnerungRechtzeitig r genehmigungBekanntmachung t with
  | .nein => .ja
  | .offen => .offen
  | .ja => if Datum.le t (genehmigungBekanntmachung.plusTage 14) then .nein else .offen

/-- **§ 3 Abs 2 (Nachschuss nach dem Verhältnis der Geschäftsanteile):** Der Anteil eines Genossenschafters am Restabgang (der Abgang nach der
    Volleinzahlung des § 3 Abs 1, Eingabe `abgang`) ist `abgang · anteil / summe`. Er wird auf die Haftung begrenzt („bis zur vollen Höhe ihrer Haftung“).
    Ist der abgerundete Anteil schon höher als die Haftung, ist das Ergebnis die Haftung, ganz gleich, wie der Rest gerundet wird. Sonst muss der
    Anteil ohne Rest aufgehen; sonst `none`, denn das Gesetz sagt nicht, wie zu runden ist. Ohne Summe der Anteile oder bei einem Anteil über der Summe
    gibt es kein Ergebnis. Annahme zur Haftung bei Auflösung und zur Anrechnung nach Abs 4: siehe Kopf.
    * @key p3/abs2 -/
def nachschussNachVerhaeltnis (abgang anteil summe haftung : Nat) : Option Nat :=
  if summe = 0 ∨ summe < anteil then none
  else if haftung ≤ (abgang * anteil) / summe then some haftung
  else if (abgang * anteil) % summe ≠ 0 then none
  else some ((abgang * anteil) / summe)

/-- **§ 15 Abs 2 (Unterbleiben des Verfahrens wegen fehlender Kostendeckung):** Das ist nur dann zulässig, wenn die Kosten auch in den Nachschüssen
    keine Deckung finden. Die Eingabe `nachschuesseDeckenKosten` sagt, ob sie das tun. Ist die Bedingung nicht erfüllt, ist es `nein`. Ist sie erfüllt,
    ist es `offen`: Das Gesetz ist eine notwendige Bedingung, die anderen Voraussetzungen der §§ 71 und 123a IO sind nicht geprüft. Ist die Eingabe
    `offen`, bleibt es `offen`.
    * @key p15/abs2 -/
def unterbleibenMoeglich : Wertung → Wertung
  | .ja => .nein
  | .nein => .offen
  | .offen => .offen

/-! ## Beispiele und Sätze -/

/-- Beispiele für die Erinnerungsfrist: Bekanntmachung am Montag 2. März 2026, das Ende am Montag 16. März 2026; vor dem 1. August 2010 `offen`.
    Die Vollstreckbarkeit rechnet ab der Bekanntmachung der Genehmigung: am Montag 9. März 2026 bekanntgemacht, ist sie ab dem 24. März `ja`. -/
theorem erinnerung_beispiel :
    erinnerungRechtzeitig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧
    erinnerungRechtzeitig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    erinnerungRechtzeitig Regel.zivilrecht ⟨2010, 7, 1⟩ ⟨2010, 7, 2⟩ = .offen ∧
    vollstreckbarAb Regel.zivilrecht ⟨2026, 3, 9⟩ ⟨2026, 3, 23⟩ = .nein ∧
    vollstreckbarAb Regel.zivilrecht ⟨2026, 3, 9⟩ ⟨2026, 3, 24⟩ = .ja := by
  decide

/-- Der 14. Tag ist der 25. Dezember 2026: An diesem Tag ist die Berechnung noch nicht vollstreckbar, am 28. Dezember (Montag, das verschobene Ende) ist es
    `offen`, ab dem 29. Dezember `ja`. -/
theorem vollstreckbar_feiertag_offen :
    vollstreckbarAb Regel.zivilrecht ⟨2026, 12, 11⟩ ⟨2026, 12, 25⟩ = .nein ∧
    vollstreckbarAb Regel.zivilrecht ⟨2026, 12, 11⟩ ⟨2026, 12, 28⟩ = .offen ∧
    vollstreckbarAb Regel.zivilrecht ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩ = .ja := by
  decide

/-- Beispiele für den Nachschuss: ein Drittel von 900 Cent sind 300 Cent; die Haftung von 200 Cent begrenzt den Betrag, auch bei einem Rest
    (1000 · 1/3 ist mehr als 200); ohne Rest und unter der Haftung gibt es ein Ergebnis, mit Rest keines, und ohne Summe ebenfalls keines. -/
theorem nachschuss_beispiel :
    nachschussNachVerhaeltnis 900 1 3 500 = some 300 ∧
    nachschussNachVerhaeltnis 900 1 3 200 = some 200 ∧
    nachschussNachVerhaeltnis 1000 1 3 200 = some 200 ∧
    nachschussNachVerhaeltnis 1000 1 3 500 = none ∧
    nachschussNachVerhaeltnis 900 1 0 500 = none ∧
    nachschussNachVerhaeltnis 900 5 3 2000 = none := by
  decide

/-- Beispiele für das Unterbleiben: gedeckte Kosten schließen es aus (`nein`), offene Deckung lässt es offen, und das Ergebnis `ja` gibt es nie. -/
theorem unterbleiben_beispiel :
    unterbleibenMoeglich .ja = .nein ∧
    unterbleibenMoeglich .nein = .offen ∧
    unterbleibenMoeglich .offen = .offen := by
  decide

/-- Der Nachschuss überschreitet nie die Haftung: Gibt `nachschussNachVerhaeltnis` einen Betrag zurück, ist er höchstens die Haftung. -/
theorem nachschuss_hoechstens_haftung (abgang anteil summe haftung x : Nat)
    (h : nachschussNachVerhaeltnis abgang anteil summe haftung = some x) : x ≤ haftung := by
  unfold nachschussNachVerhaeltnis at h
  split at h
  · simp at h
  · split at h
    · simp only [Option.some.injEq] at h
      subst h
      exact Nat.le_refl _
    · split at h
      · simp at h
      · simp only [Option.some.injEq] at h
        subst h
        generalize abgang * anteil / summe = q at *
        omega

/-- Das Unterbleiben ist nie ein gesichertes `ja`: Es verlangt außer der Kostenfrage noch die Voraussetzungen der §§ 71 und 123a IO. -/
theorem unterbleiben_nie_ja (w : Wertung) : unterbleibenMoeglich w ≠ .ja := by
  cases w <;> decide

/-- Bei demselben Bekanntmachungsdatum schließt ein `ja` bei `vollstreckbarAb` ein `ja` bei der Erinnerung aus. -/
theorem vollstreckbar_schliesst_erinnerung_aus (r : Regel) (b t : Datum) :
    vollstreckbarAb r b t = .ja → erinnerungRechtzeitig r b t ≠ .ja := by
  intro h hj
  unfold vollstreckbarAb at h
  rw [hj] at h
  dsimp only at h
  split at h <;> cases h

end AustrianLawLean.GenInsG.Beitraege
