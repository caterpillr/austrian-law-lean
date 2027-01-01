import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärnten: Kärntner Alm- und Weideschutz-Gesetz (K-AWSG): Vergrämung, letale Entnahme eines Wolfs, Verständigung, Vorhaltung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000931, Gesamttext in Kraft am 1. Jänner 2027 (Abruf 31. Dezember 2026,
Zwischenspeicher `.ris-cache/GF_LrK_20000931_2027-01-01.html`). Dokumentnummern je Paragraph: § 1 `LKT40019539`, § 2 `LKT40019540`,
§ 3 `LKT40019541`, § 4 `LKT40019542`, § 5 `LKT40019543`, § 6 `LKT40019544`, § 7 `LKT40019545`, § 8 `LKT40019546`, § 9 `LKT40019547`,
§ 10 `LKT40019548`. Das Gesetz gilt seit 15. Mai 2024 (§ 10 Abs 1); eine ältere Fassung gibt es nicht.

## Annahmen (Lesarten)

* § 5 Abs 1 Z 2 lit a („sich innerhalb einer Frist von vier Wochen … aufhält“): die Frist beginnt mit dem Schadensereignis; der Tag
  des Ereignisses zählt nicht, das Ende ist der 28. Tag danach, eingeschlossen. Die Entnahme selbst muss in dieser Frist liegen (Lesart:
  § 6 Abs 1 und 3 knüpfen die Erlaubnis an das Ende der Frist).
* Ob sich das Ende der Frist verschiebt, wenn es auf einen Samstag, Sonntag oder Feiertag fällt, sagt der Text nicht. Das ist eine offene
  Lesart (Rahmen: § 33 Abs 2 AVG, `fristendeAvg33`): Zwischen dem rechnerischen und dem verschobenen Ende ist das Ergebnis `offen`, danach
  `nein`. Fällt das Ende auf keinen freien Tag, ist schon der 29. Tag `nein`. Die harte Lesart ohne Verschiebung gibt
  `innerhalbVierWochenHart`.
* § 6 Abs 2 Z 2 („wobei dies in Almschutzgebieten vermutet wird“): in einem Almschutzgebiet gilt die fehlende andere Lösung als
  vermutet; nur ein Nachweis des Gegenteils (`ja`) hebt die Vermutung auf. Ist der Nachweis `offen`, bleibt die Vermutung bestehen
  (Lesart der Vermutung im Verwaltungsverfahren).
* § 5 Abs 1 Z 2 lit c verlangt die Verständigung vor der Entnahme (Lesart des Wortes „erfolgt ist“).

## Rechtsprechung

Suche nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh, Justiz): kein Rechtssatz gefunden. Die Abfrage ist für das Modell nur ein
Hinweis, dass die Anwendung auf Fälle nach dem 15. Mai 2024 noch nicht durch Gerichte geklärt ist.

## Befunde

* Eine Entnahme am 28. Tag nach einem Schadensereignis liegt innerhalb der Frist, am 29. Tag nicht mehr, wenn die Frist an keinem freien
  Tag endet (`frist_28_ja`, `frist_29_nein`, `frist_ende_kein_freier_tag`). Endet sie an einem Samstag, ist die Entnahme bis zum Montag
  danach `offen` und ab Dienstag `nein` (`frist_samstag_offen`).
* Die Vorhaltung eines entnommenen Wolfs innerhalb von 24 Stunden nach der Meldung ist rechtzeitig, 24 Stunden genau eingeschlossen
  (`vorhaltung_24`, `vorhaltung_25`).
* In einem Almschutzgebiet ist die fehlende andere Lösung vermutet, solange ihr Vorhandensein nicht nachgewiesen ist
  (`verstaendigung_vermutung`); außerhalb bleibt die Frage `offen`, wenn niemand sie klärt (`ausserhalb_offen`).
* Bekanntmachung auf der Homepage nach § 6 Abs 3 hebt die Erlaubnis des § 5 Abs 1 Z 2 auf; ein Aktenvermerk genügt für die
  Verständigung, der Empfang ist unerheblich (§ 6 Abs 7 Satz 3, `verstaendigung_empfang_unerheblich`).
* Die Vergrämung mit einer Schusswaffe (Warnschuss) ist nur Inhabern einer gültigen Jagdkarte erlaubt; Signale darf jede Person
  setzen (`vergraemung_schuss_ohne_jagdkarte`, `vergraemung_signal`).
* Das Gesetz gilt nicht vor dem 15. Mai 2024 (`gilt_14_mai_2024`, `gilt_15_mai_2024`).

## Nicht modelliert

* § 1 Abs 1 (Ziele, Protokoll Berglandwirtschaft, FFH-Richtlinie): Zweckbestimmung ohne Rechtsfolge. § 1 Abs 2 (Schonvorschriften des
  K-JG 2000 gelten für die Maßnahmen nach §§ 4 und 5 nicht): die Schonvorschriften selbst sind nicht im Modell.
* § 2 (Begriffe Almen, Weiden, landwirtschaftliche Nutztiere, Schadensereignis): als Tatsachen-Eingaben, nicht berechnet; die
  Weideeigenschaft nach § 2 Abs 3 hängt vom K-KFSchG ab, das hier nicht gelesen ist.
* § 3 (Almschutzgebiete durch Verordnung, Begutachtung vier Wochen, Evaluierung alle drei Jahre): Eingabe `almschutzgebiet`
  (eine in Kraft gesetzte Verordnung). Die Begutachtungsfrist ist ein Verfahrensschritt der Landesregierung ohne Folge für Dritte.
* § 4 Abs 3, § 5 Abs 4 (unverzügliche Meldung der Vergrämung und der Entnahme): Verwaltungspflicht ohne Frist.
* § 5 Abs 3 (letale Entnahme auch in Gebieten, in denen die Jagd ruht nach § 15 Abs 2 K-JG): kein Hindernis; die Ruhe der Jagd
  kommt im Modell nicht vor, weil das Gesetz sie nicht als Voraussetzung nennt.
* § 5 Abs 5 (genetische Analyse), § 6 Abs 4 (Unterbleiben der Bekanntmachung): wirken nur auf die Bekanntmachung, nicht auf die
  Erlaubnis; die Analyse selbst ist Eingabe in `bekanntmachungLiegtVor`.
* § 7 (Monitoring, Verzeichnis der Entnahmen): Verwaltungspflicht. Die Verordnung nach § 7 Abs 2, die die Entnahme beendet, ist
  Eingabe `verordnungEntzieht`.
* § 8 Abs 1 bis 3 und 5, 6 (Meldepflichten der Tierhalter und Grundeigentümer, Zutritt, Auskunft, Verordnung über die Modalitäten):
  keine Frist und keine Rechenregel; § 8 Abs 4 (24 Stunden) ist modelliert.
* § 9 (Verweise, Umsetzung der FFH-Richtlinie): kein Tatbestand.
* Strafbestimmungen: das K-AWSG hat keine eigene; die Verwaltungsübertretung richtet sich nach anderen Gesetzen (nicht gelesen).

## Geltungsbeginn

Das Gesetz gilt seit dem 15. Mai 2024 (§ 10 Abs 1). Verordnungen nach § 3 mussten binnen eines Jahres (bis 15. Mai 2025) erlassen werden
(§ 10 Abs 3); das ist eine Ordnungsfrist ohne Rechtsfolge im Text, nicht gerechnet. Für Tage vor dem 15. Mai 2024 gibt `gilt` `false`.

## Stellen

Die Zuordnung der Absätze steht hier als Text. Keine Stellen-Tags, weil die Gesetzesnummer 20000931 im Gesamtstand nicht als
einzige Landes-Norm dieser Nummer erfasst ist (Gesetzesnummern sind je Land vergeben).
Modelliert: § 4 Abs 1, 2; § 5 Abs 1, 2; § 6 Abs 2, 3, 7; § 7 Abs 2; § 8 Abs 4; § 10 Abs 1.
Nicht modelliert: § 1, § 2, § 3, § 4 Abs 3, § 5 Abs 3 bis 5, § 6 Abs 1 (nur Form der Verständigung), § 6 Abs 4, 5, § 7 Abs 1, 3, § 8 Abs 1 bis 3, 5, 6, § 9, § 10 Abs 2, 3.

-/

namespace AustrianLawLean.KrntAWSG

-- Modultabelle: §§ 4 bis 8 und § 10 K-AWSG (Gesetzesnummer 20000931) | `frist_samstag_offen`, `vorhaltung_25`, `vergraemung_schuss_ohne_jagdkarte`


open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der geltenden Fassung (§ 10 Abs 1): 15. Mai 2024. -/
def gesetzBeginn : Datum := ⟨2024, 5, 15⟩

/-- Gilt das Gesetz am Stichtag? -/
def gilt (stichtag : Datum) : Bool := Datum.le gesetzBeginn stichtag

/-- § 5 Abs 1 Z 2 lit a: Die Frist von vier Wochen nach dem Schadensereignis (Lesart: der 28. Tag danach, eingeschlossen). -/
def fristEnde (ereignis : Datum) : Datum := Datum.plusTage ereignis 28

/-- § 5 Abs 1 Z 2 lit a: bis zum rechnerischen Ende der Frist `ja`; fällt es auf einen freien Tag, bis zum verschobenen Ende `offen`
    (ob es sich verschiebt, sagt der Text nicht); danach `nein`, weil keine der beiden Lesarten so weit reicht. Vor dem Ereignis `nein`. -/
def innerhalbVierWochen (ereignis entnahme : Datum) : Wertung :=
  if Datum.lt entnahme ereignis then nein
  else if Datum.le entnahme (fristEnde ereignis) then ja
  else if Datum.le entnahme (Fristende.fristendeAvg33 (fristEnde ereignis)) then offen
  else nein

/-- Harte Lesart (keine Verschiebung): nach dem Ereignis und innerhalb der Frist wahr, sonst falsch. -/
def innerhalbVierWochenHart (ereignis entnahme : Datum) : Bool :=
  Datum.le ereignis entnahme && Datum.le entnahme (fristEnde ereignis)

/-- Vermutung des § 6 Abs 2 Z 2 für Almschutzgebiete: fehlt eine andere Lösung? Ist sie nachweislich vorhanden (`ja`), gilt die
    Vermutung nicht; sonst (`nein` oder `offen`) bleibt sie bestehen. In Almschutzgebieten ergibt das `ja`, außer bei `ja`. -/
def keineAndereLoesung (almschutzgebiet : Bool) (vorhanden : Wertung) : Wertung :=
  if almschutzgebiet then
    match vorhanden with
    | ja => nein
    | _ => ja
  else nicht vorhanden

/-- § 5 Abs 2: Umgebung des Schadensereignisses: das Jagdgebiet des Ereignisses oder ein Jagdgebiet, das zumindest teilweise
    im Radius von zehn Kilometern liegt. Lesart: „innerhalb“ schließt die Grenze ein. Die Entfernung ist der kürzeste Abstand des
    Jagdgebiets (nicht des Wolfs) vom Ort des Schadensereignisses in Metern. -/
def inUmgebung (imEigenenJagdgebiet : Bool) (entfernungM : Nat) : Bool :=
  imEigenenJagdgebiet || decide (entfernungM ≤ 10000)

/-- § 5 Abs 1 Z 2: Entnahme nach einem Schadensereignis. Eingaben: der Wolf hält sich in der Umgebung innerhalb der Frist auf
    (lit a), kein offensichtlicher Grund zur Annahme, dass er kein Schadwolf ist (lit b), Verständigung erfolgt und keine
    Bekanntmachung nach § 6 Abs 3 (lit c). Die Frist (lit a) wird über `innerhalbVierWochen` geprüft. -/
def nachSchaden (ereignis entnahme : Datum) (aufenthaltInFrist keinOffensichtlich verstaendigt bekanntmachung : Wertung) : Wertung :=
  und (innerhalbVierWochen ereignis entnahme) (und aufenthaltInFrist (und keinOffensichtlich (und verstaendigt (nicht bekanntmachung))))

/-- § 5 Abs 1: Die letale Entnahme ist erlaubt, wenn die Person Jagdausübungsberechtigter, Jagdschutzorgan oder Inhaber eines
    Jagderlaubnisscheins ist, weidgerecht mit einer Schusswaffe schießt und entweder Z 1 (gegenwärtige Gefahr) oder Z 2
    (Schadensereignis) vorliegt. Die Verordnung nach § 7 Abs 2 nimmt die Erlaubnis zurück. -/
def entnahmeZulaessig (berechtigt weidgerecht gegenwaertigeGefahr nachSchadenWert verordnungEntzieht : Wertung) : Wertung :=
  und berechtigt (und weidgerecht (und (oder gegenwaertigeGefahr nachSchadenWert) (nicht verordnungEntzieht)))

/-- § 6 Abs 2: Verständigung nur bei einem Schaden durch den Wolf (Z 1), ohne andere zufriedenstellende Lösung (Z 2) und bei
    einer Entnahme, die die Population nicht beeinträchtigt (Z 3 lit a) und zur Verhütung ernster Schäden geeignet ist (Z 3 lit b). -/
def verstaendigungZulaessig (wolfVerursacht almschutzgebiet : Bool) (andereLoesung : Wertung)
    (populationGuenstig geeignet : Wertung) : Wertung :=
  und (ofBool wolfVerursacht) (und (keineAndereLoesung almschutzgebiet andereLoesung) (und populationGuenstig geeignet))

/-- § 6 Abs 3 Z 1 und 2: Bekanntmachung auf der Homepage (Wegfall der Erlaubnis). Die Bekanntmachung muss veröffentlicht sein
    (`veroeffentlicht`) und sich auf einen der Gründe stützen: feststehend kein weiterer Schadwolf, oder neue Umstände. -/
def bekanntmachungLiegtVor (veroeffentlicht keinWeitererSchadwolf neueUmstaende : Wertung) : Wertung :=
  und veroeffentlicht (oder keinWeitererSchadwolf neueUmstaende)

/-- § 6 Abs 7 Satz 3: Eine Verständigung gilt mit dem Aktenvermerk als bewirkt, „ungeachtet dessen, ob sie alle
    Jagdausübungsberechtigten und Jagdschutzorgane erhalten haben“. -/
def verstaendigt (aktenvermerk : Wertung) (_alleErhalten : Bool) : Wertung := aktenvermerk

/-- § 4 Abs 1: Vergrämungsmittel. Die Signale darf jede Person setzen; Schreckschuss oder Warnschuss mit der Schusswaffe nur
    Inhabern einer gültigen Jagdkarte (§ 36 Abs 1 K-JG). -/
inductive Mittel where
  /-- Optische oder akustische Signale (§ 2 Abs 7). -/
  | signal
  /-- Warn- oder Schreckschuss mit einer Schusswaffe; Eingabe: gültige Jagdkarte. -/
  | schuss (jagdkarte : Wertung)
  deriving Repr

/-- § 4 Abs 1 und 2: Vergrämung zulässig, wenn sie in einem Almschutzgebiet oder auf einer Weide erfolgt (Eingabe `ortPassend`)
    und keine Menschen gefährdet (Eingabe `menschenGefaehrdet`). -/
def vergraemungErlaubt (ortPassend menschenGefaehrdet : Wertung) : Mittel → Wertung
  | .signal => und ortPassend (nicht menschenGefaehrdet)
  | .schuss j => und ortPassend (und j (nicht menschenGefaehrdet))

/-- § 8 Abs 4: Der entnommene Wolf ist binnen 24 Stunden ab der Meldung der Landesregierung zur Verfügung zu halten.
    Die Eingabe ist die Zahl der Stunden seit der Meldung (Lesart: die Grenze ist eingeschlossen). -/
def vorhaltungRechtzeitig (stundenSeitMeldung : Nat) : Bool := decide (stundenSeitMeldung ≤ 24)

/-! ## Sätze -/

/-- Am 28. Tag nach einem Schadensereignis ist die Entnahme innerhalb der Frist. -/
theorem frist_28_ja : innerhalbVierWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = ja := by decide

/-- Vor dem Schadensereignis ist die Entnahme nie innerhalb der Frist (§ 5 Abs 1 Z 2: „nach Eintritt eines Schadensereignisses“). -/
theorem frist_vor_ereignis : innerhalbVierWochen ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = nein := by decide

/-- Am 29. Tag ist die Entnahme nicht mehr innerhalb der Frist, wenn der 28. Tag ein Werktag ist (Montag, 29. Juni 2026). -/
theorem frist_29_nein : innerhalbVierWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = nein := by decide +kernel

/-- Endet die Frist an einem Samstag (4. Juli 2026), ist die Entnahme bis Montag, 6. Juli, `offen` und am Dienstag `nein`. -/
theorem frist_samstag_offen :
    innerhalbVierWochen ⟨2026, 6, 6⟩ ⟨2026, 7, 4⟩ = ja ∧
    innerhalbVierWochen ⟨2026, 6, 6⟩ ⟨2026, 7, 6⟩ = offen ∧
    innerhalbVierWochen ⟨2026, 6, 6⟩ ⟨2026, 7, 7⟩ = nein := by decide +kernel

/-- Nach der harten Lesart ist die Entnahme am 29. Tag nicht mehr innerhalb der Frist. -/
theorem frist_hart_29 : innerhalbVierWochenHart ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = false := by decide

/-- Verschiebt sich das Ende nicht, weil es auf keinen freien Tag fällt, ist jede Entnahme nach dem 28. Tag `nein`. -/
theorem frist_ende_kein_freier_tag (e n : Datum) (hfrei : Fristende.fristendeAvg33 (fristEnde e) = fristEnde e)
    (h : Datum.le n (fristEnde e) = false) : innerhalbVierWochen e n = nein := by
  unfold innerhalbVierWochen
  rw [hfrei]
  simp [h]

/-- Ein Jagdgebiet in 10 000 m Entfernung liegt noch im Umkreis (Grenze eingeschlossen; Lesart). -/
theorem umgebung_10000 : inUmgebung false 10000 = true := by decide

/-- Ein Jagdgebiet in 10 001 m Entfernung liegt außerhalb des Umkreises. -/
theorem umgebung_10001 : inUmgebung false 10001 = false := by decide

/-- Das eigene Jagdgebiet des Ereignisses zählt unabhängig von der Entfernung. -/
theorem umgebung_eigenes : inUmgebung true 99999 = true := by decide

/-- Vorhaltung in 24 Stunden ist rechtzeitig. -/
theorem vorhaltung_24 : vorhaltungRechtzeitig 24 = true := by decide

/-- Vorhaltung nach 25 Stunden ist nicht rechtzeitig. -/
theorem vorhaltung_25 : vorhaltungRechtzeitig 25 = false := by decide

/-- Für Almschutzgebiete gilt die Vermutung: fehlt der Nachweis einer anderen Lösung, ist die Verständigung nicht gesperrt. -/
theorem verstaendigung_vermutung :
    keineAndereLoesung true offen = ja := rfl

/-- Der Nachweis einer anderen Lösung hebt die Vermutung auf. -/
theorem vermutung_widerlegt : keineAndereLoesung true ja = nein := rfl

/-- Außerhalb eines Almschutzgebiets trägt die Behörde die Last: fehlt der Nachweis, bleibt es `offen`. -/
theorem ausserhalb_offen : keineAndereLoesung false offen = offen := rfl

/-- Ob alle die Verständigung erhalten haben, ändert nichts (§ 6 Abs 7 Satz 3). -/
theorem verstaendigung_empfang_unerheblich (a : Wertung) : verstaendigt a true = verstaendigt a false := rfl

/-- Eine Bekanntmachung, die nicht veröffentlicht ist, hebt die Erlaubnis nicht auf, auch wenn ihr Grund feststeht. -/
theorem unveroeffentlicht_keine_aufhebung : bekanntmachungLiegtVor nein ja nein = nein := rfl

/-- Die Vergrämung mit einer Schusswaffe ist ohne Jagdkarte nicht erlaubt. -/
theorem vergraemung_schuss_ohne_jagdkarte : vergraemungErlaubt ja nein (.schuss nein) = nein := rfl

/-- Die Vergrämung mit Signalen ist auch ohne Jagdkarte erlaubt, wenn der Ort passt und niemand gefährdet ist. -/
theorem vergraemung_signal : vergraemungErlaubt ja nein .signal = ja := rfl

/-- Das Gesetz gilt am 15. Mai 2024 (erster Tag). -/
theorem gilt_15_mai_2024 : gilt ⟨2024, 5, 15⟩ = true := by decide

/-- Das Gesetz gilt am 14. Mai 2024 noch nicht. -/
theorem gilt_14_mai_2024 : gilt ⟨2024, 5, 14⟩ = false := by decide

/-- Eine Verordnung nach § 7 Abs 2 beendet die Entnahme auch dann, wenn alle anderen Voraussetzungen erfüllt sind. -/
theorem verordnung_beendet (b m : Wertung) : entnahmeZulaessig ja ja b m ja = nein := by
  unfold entnahmeZulaessig
  cases b <;> cases m <;> rfl

end AustrianLawLean.KrntAWSG
