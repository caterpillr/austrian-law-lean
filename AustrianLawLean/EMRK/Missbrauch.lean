import AustrianLawLean.EMRK.Eingriff

/-!
# Verbot des Missbrauchs der Rechte (Art 17 EMRK)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. EMRK (BGBl. Nr. 210/1958, Gesetzesnummer 10000308): Art 17 (`NOR12016948`), § 0 (`NOR40233921`). Keine kundgemachte künftige Fassung.
**Rang:** Die EMRK ist nach ihrem § 0 mit Verfassungsrang ausgestattet (siehe `EMRK.Freiheit`).

Zitat:
* **Art 17 EMRK:** „Keine Bestimmung dieser Konvention darf dahin ausgelegt werden, daß sie für einen Staat, eine Gruppe oder eine Person das Recht begründet, eine Tätigkeit auszuüben oder eine Handlung zu begehen, die auf die Abschaffung der in der vorliegenden Konvention festgelegten Rechte und Freiheiten oder auf weitergehende Beschränkungen dieser Rechte und Freiheiten, als in der Konvention vorgesehen, hinzielt.“ (Überschrift: „Verbot des Mißbrauchs der Rechte“.)

## Rechtsprechung

* **Gesucht und nichts gefunden:** Die Norm-Suche im RIS nach „EMRK Art17“ ergab am 11. 12. 2026 bei den Gerichten der Justiz **keinen** Treffer; beim VfGH einen Rechtssatz (E3120/2021, 8. 3. 2022, ECLI:AT:VFGH:2022:E3120.2021), der Art 17 unter den Normen nennt, dessen Text aber Art 17 nicht erwähnt (er betrifft Art 10 und 11 EMRK und das Symbole-Gesetz). Daraus folgt keine Aussage des VfGH zu Art 17.
* Die Rechtsprechung des EGMR zu Art 17 (insbesondere zur Anwendung auf Hassrede und auf Leugnung geschichtlicher Tatsachen und zur Frage, ob Art 17 den Schutz des Art 10 vor jeder Prüfung ausschließt oder erst im Rahmen der Verhältnismäßigkeit wirkt) ist hier **nicht gelesen** und nicht modelliert.

## Modell

Zielt die Tätigkeit oder Handlung auf die Abschaffung der Konventionsrechte oder auf weitergehende Beschränkungen hin (Wertung `hinzielt`), begründet die Konvention für sie kein Recht (Wortlaut des Art 17).
**Lesart des Modells:** Art 17 wirkt als **Vorprüfung vor der Eingriffsprüfung** (`EMRK.Eingriff.pruefe`): Die Berufung auf Art 10 ist dann ausgeschlossen, und eine Abwägung nach Art 10 Abs 2 findet nicht statt. Das steht nicht im Wortlaut; ob die Gerichte Art 17 vor, in oder statt der Verhältnismäßigkeit anwenden, ist nicht gelesen (siehe oben und „Nicht modelliert“).
`mitArt17` verbindet die Wertung mit dem Ergebnis der Eingriffsprüfung.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* `hinzielt` ist eine `Wertung` ohne Voreinstellung: Der Aufrufer entscheidet und nennt die Annahme dort, wo der Leser das Ergebnis liest.
* **Offen heißt nicht „kein Missbrauch“:** Bei offenem `hinzielt` ist das Ergebnis `offen`, auch wenn die Eingriffsprüfung `verletzt` ergibt (denn ohne Recht keine Verletzung); nur wo die Eingriffsprüfung gar keine Verletzung kennt (`nichtBetroffen`, `keinEingriff`, `gerechtfertigt`), bleibt das Ergebnis eine Eingriffsprüfung (`mitArt17_offen`).
* `keinKonventionsrecht` sagt nur, dass sich der Äußernde nicht auf das Konventionsrecht berufen kann; es sagt nicht, dass die Äußerung strafbar ist (Tatbestand und Strafbarkeit sind eigene Fragen, etwa `StGB.Verhetzung`).

## Befunde

* **Art 17 schlägt die Eingriffsprüfung (`missbrauch_schlaegt_alles`):** Ist `hinzielt` `ja`, ist das Ergebnis `keinKonventionsrecht`, auch wenn die Eingriffsprüfung `verletzt` oder `gerechtfertigt` ergäbe. Das gilt per Definition von `mitArt17` (Beweis `rfl`): Es ist die Setzung der Lesart oben, keine aus dem Wortlaut abgeleitete Folgerung.
* **Ohne Missbrauch bleibt die Eingriffsprüfung maßgebend (`kein_missbrauch_eingriffspruefung`),** ebenfalls per Definition (`rfl`).

## Nicht modelliert

* Die Reichweite der Norm (nur gegenüber Personen und Gruppen, die sich auf die Konvention berufen) und die Verbindung zu den Katalogen der Ziele in Art 8 bis 11 Abs 2.
* Die Frage, ob und wann das Gericht Art 17 vor, in oder statt der Verhältnismäßigkeit anwendet (Rechtsprechung nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Missbrauch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.EMRK.Eingriff

/-- Gesamtergebnis: Art 17 als Vorprüfung vor der Eingriffsprüfung. -/
inductive Gesamt where
  /-- Die Tätigkeit zielt auf die Abschaffung oder weitergehende Beschränkung der Konventionsrechte hin: Die Konvention begründet dafür kein Recht (Art 17); keine Abwägung. -/
  | keinKonventionsrecht
  /-- Art 17 greift nicht oder ist unerheblich; maßgebend ist das Ergebnis der Eingriffsprüfung. -/
  | eingriffspruefung (e : Ergebnis)
  /-- Nicht entschieden: `hinzielt` ist offen und die Eingriffsprüfung stellt eine Verletzung fest oder ist selbst offen. Nie wie „erlaubt“ oder „missbräuchlich“ zu lesen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 17 vor der Eingriffsprüfung: `hinzielt` `ja` ergibt `keinKonventionsrecht`; `nein` lässt die Eingriffsprüfung gelten; bei `offen` bleibt die Eingriffsprüfung nur dort, wo sie keine Verletzung und nichts Offenes kennt. -/
def mitArt17 (hinzielt : Wertung) (e : Ergebnis) : Gesamt :=
  match hinzielt with
  | .ja => .keinKonventionsrecht
  | .nein => .eingriffspruefung e
  | .offen =>
    match e with
    | .nichtBetroffen => .eingriffspruefung .nichtBetroffen
    | .keinEingriff => .eingriffspruefung .keinEingriff
    | .gerechtfertigt => .eingriffspruefung .gerechtfertigt
    | _ => .offen

/-- **Satz (Missbrauch schlägt alles):** Ist `hinzielt` `ja`, ist das Ergebnis `keinKonventionsrecht`, gleich wie die Eingriffsprüfung ausgeht. Gilt per Definition von `mitArt17` (`rfl`): Setzung der Vorprüfungs-Lesart, keine Ableitung aus dem Wortlaut. -/
theorem missbrauch_schlaegt_alles (e : Ergebnis) : mitArt17 .ja e = .keinKonventionsrecht := rfl

/-- **Satz (ohne Missbrauch gilt die Eingriffsprüfung):** Ist `hinzielt` `nein`, ist das Ergebnis genau das der Eingriffsprüfung (per Definition, `rfl`). -/
theorem kein_missbrauch_eingriffspruefung (e : Ergebnis) : mitArt17 .nein e = .eingriffspruefung e := rfl

/-- **Satz (offen):** Ist `hinzielt` offen und die Eingriffsprüfung `verletzt` oder `offen`, ist das Ergebnis `offen`; bei offener Wertung kommt nie `keinKonventionsrecht` heraus. -/
theorem mitArt17_offen (m : Mangel) (st : Stufe) :
    mitArt17 .offen (.verletzt m) = .offen ∧ mitArt17 .offen (.offen st) = .offen ∧
    (∀ e, mitArt17 .offen e ≠ .keinKonventionsrecht) := by
  refine ⟨rfl, rfl, fun e => ?_⟩
  cases e <;> simp [mitArt17]

/-- Alle Ausgänge am Beispiel. -/
example :
    mitArt17 .ja (.verletzt .unverhaeltnismaessig) = .keinKonventionsrecht ∧
    mitArt17 .nein (.verletzt .unverhaeltnismaessig) = .eingriffspruefung (.verletzt .unverhaeltnismaessig) ∧
    mitArt17 .offen .gerechtfertigt = .eingriffspruefung .gerechtfertigt ∧
    mitArt17 .offen (.offen .verhaeltnismaessigkeit) = .offen := by
  decide

end AustrianLawLean.EMRK.Missbrauch
