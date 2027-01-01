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
* § 5 Abs 1 Z 2 lit c verlangt die Verständigung vor der Entnahme (Lesart des Wortes „erfolgt ist“). Verständigen kann nur die
  Landesregierung (§ 6 Abs 1); eine Meldung an die Landesregierung (§ 8) ersetzt sie nicht. Sie gilt mit dem Aktenvermerk als
  bewirkt, auch wenn sie nicht alle erreicht hat (§ 6 Abs 7). Fällt der Aktenvermerk auf den Tag der Entnahme, ist die Reihenfolge
  nach Tagen nicht bestimmbar: `offen`.
* Ob eine Bekanntmachung vorliegt (§ 5 Abs 1 Z 2 lit c), hängt allein daran, dass sie zu diesem Schadensereignis auf der Homepage
  des Landes veröffentlicht ist. Die Gründe des § 6 Abs 3 sind Pflichten der Landesregierung; wer schießt, hat sie nicht zu prüfen.
* EU-Artenschutzrecht (FFH-Richtlinie) und übriges Jagdrecht sind nicht geprüft.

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
* Eine zum Schadensereignis veröffentlichte Bekanntmachung nach § 6 Abs 3 hebt die Erlaubnis des § 5 Abs 1 Z 2 auf, auch wenn
  jemand ihren Grund bezweifelt (`veroeffentlichte_bekanntmachung_sperrt`). Die Verständigung durch die Landesregierung gilt mit
  dem Aktenvermerk als bewirkt (`verstaendigung_aktenvermerk`).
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
  Erlaubnis; die Analyse selbst ist Eingabe in `bekanntmachungZuErlassen`.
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

@nicht-modelliert 20000931/p1: Ziele und Verweis auf die Schonvorschriften des Jagdrechts, die nicht im Modell sind
@nicht-modelliert 20000931/p2: Begriffe als Tatsachen-Eingaben (Alm, Weide, Nutztier, Schadensereignis, Vergrämungsmaßnahme)
@nicht-modelliert 20000931/p3: Almschutzgebiete durch Verordnung; Eingabe `almschutzgebiet`
@nicht-modelliert 20000931/p4/abs3: unverzügliche Meldung der Vergrämung, Verwaltungspflicht ohne Frist
@nicht-modelliert 20000931/p5/abs3: Entnahme auch bei ruhender Jagd; kein zusätzliches Hindernis im Modell
@nicht-modelliert 20000931/p5/abs4: unverzügliche Meldung der Entnahme, Beginn der 24 Stunden des § 8 Abs 4
@nicht-modelliert 20000931/p5/abs5: genetische Analyse durch die Landesregierung, Eingabe in `bekanntmachungZuErlassen`
@nicht-modelliert 20000931/p6/abs5: Verständigung über eine Bekanntmachung; die Erlaubnis endet schon mit der Veröffentlichung
@nicht-modelliert 20000931/p6/abs6: Jagdausübungsberechtigte informieren Inhaber von Jagderlaubnisscheinen; ohne Folge für die Erlaubnis
@nicht-modelliert 20000931/p6/abs7/satz1: Form der Verständigung ist frei
@nicht-modelliert 20000931/p6/abs7/satz2: Pflicht zum Aktenvermerk; sein Tag ist die Eingabe in `verstaendigungBewirkt`
@nicht-modelliert 20000931/p7/abs1: laufende Prüfung des Erhaltungszustands durch die Landesregierung
@nicht-modelliert 20000931/p7/abs3: Verzeichnis der Entnahmen, Verwaltungspflicht
@nicht-modelliert 20000931/p8/abs1: jede Person darf ein Schadensereignis melden; ohne Rechtsfolge für die Entnahme
@nicht-modelliert 20000931/p8/abs2: Meldepflicht der Tierhalter ohne Frist; eigene Übersichtszeile
@nicht-modelliert 20000931/p8/abs3: Verordnungsermächtigung für Modalitäten der Meldung
@nicht-modelliert 20000931/p8/abs5: Zutritt für behördliche Organe, ohne Frist
@nicht-modelliert 20000931/p8/abs6: Auskunftspflicht, ohne Frist
@nicht-modelliert 20000931/p9: Verweise und Umsetzung der FFH-Richtlinie
@nicht-modelliert 20000931/p10/abs2: Umgang mit Verordnungen vor dem Inkrafttreten
@nicht-modelliert 20000931/p10/abs3: Ordnungsfrist für Verordnungen ohne Rechtsfolge

-/

namespace AustrianLawLean.KrntAWSG

-- Modultabelle: §§ 4 bis 8 und § 10 K-AWSG (Gesetzesnummer 20000931) | `frist_samstag_offen`, `vorhaltung_25`, `vergraemung_schuss_ohne_jagdkarte`


open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der geltenden Fassung (§ 10 Abs 1): 15. Mai 2024.
    @key 20000931/p10/abs1 -/
def gesetzBeginn : Datum := ⟨2024, 5, 15⟩

/-- Gilt das Gesetz am Stichtag? -/
def gilt (stichtag : Datum) : Bool := Datum.le gesetzBeginn stichtag

/-- § 5 Abs 1 Z 2 lit a: Die Frist von vier Wochen nach dem Schadensereignis (Lesart: der 28. Tag danach, eingeschlossen). -/
def fristEnde (ereignis : Datum) : Datum := Datum.plusTage ereignis 28

/-- § 5 Abs 1 Z 2 lit a: bis zum rechnerischen Ende der Frist `ja`; fällt es auf einen freien Tag, bis zum verschobenen Ende `offen`
    (ob es sich verschiebt, sagt der Text nicht); danach `nein`, weil keine der beiden Lesarten so weit reicht. Vor dem Ereignis `nein`.
    @key 20000931/p5/abs1/z2/lita -/
def innerhalbVierWochen (ereignis entnahme : Datum) : Wertung :=
  if Datum.lt entnahme ereignis then nein
  else if Datum.le entnahme (fristEnde ereignis) then ja
  else if Datum.le entnahme (Fristende.fristendeAvg33 (fristEnde ereignis)) then offen
  else nein

/-- Harte Lesart (keine Verschiebung): nach dem Ereignis und innerhalb der Frist wahr, sonst falsch. -/
def innerhalbVierWochenHart (ereignis entnahme : Datum) : Bool :=
  Datum.le ereignis entnahme && Datum.le entnahme (fristEnde ereignis)

/-- Vermutung des § 6 Abs 2 Z 2 für Almschutzgebiete: fehlt eine andere Lösung? Ist sie nachweislich vorhanden (`ja`), gilt die
    Vermutung nicht; sonst (`nein` oder `offen`) bleibt sie bestehen. In Almschutzgebieten ergibt das `ja`, außer bei `ja`.
    @key 20000931/p6/abs2/z2 -/
def keineAndereLoesung (almschutzgebiet : Bool) (vorhanden : Wertung) : Wertung :=
  if almschutzgebiet then
    match vorhanden with
    | ja => nein
    | _ => ja
  else nicht vorhanden

/-- § 5 Abs 2: Umgebung des Schadensereignisses: das Jagdgebiet des Ereignisses oder ein Jagdgebiet, das zumindest teilweise
    im Radius von zehn Kilometern liegt. Lesart: „innerhalb“ schließt die Grenze ein. Die Entfernung ist der kürzeste Abstand des
    Jagdgebiets (nicht des Wolfs) vom Ort des Schadensereignisses in Metern.
    @key 20000931/p5/abs2 -/
def inUmgebung (imEigenenJagdgebiet : Bool) (entfernungM : Nat) : Bool :=
  imEigenenJagdgebiet || decide (entfernungM ≤ 10000)

/-- § 6 Abs 1 und 7: Der Stand der Verständigung durch die Landesregierung zu diesem Schadensereignis. Eine eigene Meldung an die
    Landesregierung ist keine Verständigung durch sie. -/
inductive Verstaendigung where
  /-- Die Landesregierung hat nicht verständigt. -/
  | nichtErfolgt
  /-- Der Aktenvermerk der Landesregierung über die Verständigung trägt diesen Tag (§ 6 Abs 7). -/
  | aktenvermerk (tag : Datum)
  /-- Ob und wann verständigt wurde, ist nicht bekannt. -/
  | unbekannt

/-- § 5 Abs 1 Z 2 lit c, § 6 Abs 7 Satz 3: Ist die Verständigung bei der Entnahme bereits bewirkt? Sie gilt mit dem Aktenvermerk als
    bewirkt, ob sie alle erhalten haben, ist unerheblich. Ein Aktenvermerk am Tag der Entnahme lässt die Reihenfolge offen.
    @key 20000931/p6/abs7/satz3 -/
def verstaendigungBewirkt (stand : Verstaendigung) (entnahme : Datum) : Wertung :=
  match stand with
  | .nichtErfolgt => nein
  | .aktenvermerk t => if Datum.lt t entnahme then ja else if Datum.lt entnahme t then nein else offen
  | .unbekannt => offen

/-- § 5 Abs 1 Z 2 lit c: Liegt eine Bekanntmachung vor? Allein die Veröffentlichung auf der Homepage des Landes
    (`veroeffentlicht`) zu diesem Schadensereignis (`zumEreignis`) zählt, nicht ob ihr Grund zutrifft.
    @key 20000931/p5/abs1/z2/litc
    @key 20000931/p6/abs3/satz1 -/
def bekanntmachungLiegtVor (veroeffentlicht zumEreignis : Wertung) : Wertung :=
  und veroeffentlicht zumEreignis

/-- § 6 Abs 3 Z 1 und 2: Hat die Landesregierung eine Bekanntmachung zu erlassen? Z 1: Sie hat Kenntnis von einer Entnahme und nach
    Analyse und Überprüfung steht fest, dass kein weiterer Schadwolf beteiligt war. Z 2: Neue Umstände machen die Verständigung
    unzulässig. Das ist eine Pflicht der Landesregierung und sagt nichts darüber, ob eine Bekanntmachung schon vorliegt.
    @key 20000931/p6/abs3/z1
    @key 20000931/p6/abs3/z2
    @key 20000931/p6/abs4 -/
def bekanntmachungZuErlassen (kenntnisEntnahme keinWeitererSchadwolfFeststeht neueUmstaende : Wertung) : Wertung :=
  oder (und kenntnisEntnahme keinWeitererSchadwolfFeststeht) neueUmstaende

/-- § 5 Abs 1 Z 2: Entnahme nach einem Schadensereignis. Eingaben: der Wolf hält sich in der Umgebung innerhalb der Frist auf
    (lit a), kein offensichtlicher Grund zur Annahme, dass er kein Schadwolf ist (lit b), die Landesregierung hat verständigt und es
    liegt keine Bekanntmachung vor (lit c). Die Frist wird über `innerhalbVierWochen` geprüft.
    @key 20000931/p5/abs1/z2/satz1
    @key 20000931/p5/abs1/z2/litb -/
def nachSchaden (ereignis entnahme : Datum) (aufenthaltInFrist keinOffensichtlich : Wertung) (verstaendigung : Verstaendigung)
    (bekanntmachung : Wertung) : Wertung :=
  und (innerhalbVierWochen ereignis entnahme)
    (und aufenthaltInFrist (und keinOffensichtlich (und (verstaendigungBewirkt verstaendigung entnahme) (nicht bekanntmachung))))

/-- § 5 Abs 1: Die letale Entnahme ist erlaubt, wenn die Person Jagdausübungsberechtigter, Jagdschutzorgan oder Inhaber eines
    Jagderlaubnisscheins ist, weidgerecht mit einer Schusswaffe schießt und entweder Z 1 (gegenwärtige Gefahr) oder Z 2
    (Schadensereignis) vorliegt. Die Verordnung nach § 7 Abs 2 nimmt die Erlaubnis zurück.
    @key 20000931/p5/abs1/satz1
    @key 20000931/p5/abs1/z1
    @key 20000931/p7/abs2 -/
def entnahmeZulaessig (berechtigt weidgerecht gegenwaertigeGefahr nachSchadenWert verordnungEntzieht : Wertung) : Wertung :=
  und berechtigt (und weidgerecht (und (oder gegenwaertigeGefahr nachSchadenWert) (nicht verordnungEntzieht)))

/-- § 6 Abs 2: Verständigung nur bei einem Schaden durch den Wolf (Z 1), ohne andere zufriedenstellende Lösung (Z 2) und bei
    einer Entnahme, die die Population nicht beeinträchtigt (Z 3 lit a) und zur Verhütung ernster Schäden geeignet ist (Z 3 lit b).
    Dazu kommt § 6 Abs 1: kein Grund des Abs 3 trifft zu; das prüft `bekanntmachungZuErlassen`.
    @key 20000931/p6/abs1
    @key 20000931/p6/abs2/satz1
    @key 20000931/p6/abs2/z1
    @key 20000931/p6/abs2/z3/satz1
    @key 20000931/p6/abs2/z3/lita
    @key 20000931/p6/abs2/z3/litb -/
def verstaendigungZulaessig (wolfVerursacht almschutzgebiet : Bool) (andereLoesung : Wertung)
    (populationGuenstig geeignet : Wertung) : Wertung :=
  und (ofBool wolfVerursacht) (und (keineAndereLoesung almschutzgebiet andereLoesung) (und populationGuenstig geeignet))

/-- § 4 Abs 1: Vergrämungsmittel. Die Signale darf jede Person setzen; Schreckschuss oder Warnschuss mit der Schusswaffe nur
    Inhabern einer gültigen Jagdkarte (§ 36 Abs 1 K-JG). -/
inductive Mittel where
  /-- Optische oder akustische Signale (§ 2 Abs 7). -/
  | signal
  /-- Warn- oder Schreckschuss mit einer Schusswaffe; Eingabe: gültige Jagdkarte. -/
  | schuss (jagdkarte : Wertung)
  deriving Repr

/-- § 4 Abs 1 und 2: Vergrämung zulässig, wenn sie in einem Almschutzgebiet oder auf einer Weide erfolgt (Eingabe `ortPassend`)
    und keine Menschen gefährdet (Eingabe `menschenGefaehrdet`).
    @key 20000931/p4/abs1/satz1
    @key 20000931/p4/abs1/satz2
    @key 20000931/p4/abs2 -/
def vergraemungErlaubt (ortPassend menschenGefaehrdet : Wertung) : Mittel → Wertung
  | .signal => und ortPassend (nicht menschenGefaehrdet)
  | .schuss j => und ortPassend (und j (nicht menschenGefaehrdet))

/-- § 8 Abs 4: Der entnommene Wolf ist binnen 24 Stunden ab der Meldung der Landesregierung zur Verfügung zu halten.
    Die Eingabe ist die Zahl der Stunden seit der Meldung (Lesart: die Grenze ist eingeschlossen).
    @key 20000931/p8/abs4 -/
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

/-- Eine Verständigung mit Aktenvermerk vor dem Tag der Entnahme ist bewirkt; ein Vermerk am selben Tag bleibt offen, ein späterer
    oder keine Verständigung genügt nicht. -/
theorem verstaendigung_aktenvermerk :
    verstaendigungBewirkt (.aktenvermerk ⟨2026, 6, 2⟩) ⟨2026, 6, 15⟩ = ja ∧
    verstaendigungBewirkt (.aktenvermerk ⟨2026, 6, 15⟩) ⟨2026, 6, 15⟩ = offen ∧
    verstaendigungBewirkt (.aktenvermerk ⟨2026, 6, 16⟩) ⟨2026, 6, 15⟩ = nein ∧
    verstaendigungBewirkt .nichtErfolgt ⟨2026, 6, 15⟩ = nein ∧
    verstaendigungBewirkt .unbekannt ⟨2026, 6, 15⟩ = offen := by decide

/-- Eine veröffentlichte Bekanntmachung zu diesem Ereignis schließt die Entnahme nach Z 2 aus, auch wenn sonst alles erfüllt ist;
    eine zu einem anderen Ereignis nicht. -/
theorem veroeffentlichte_bekanntmachung_sperrt :
    nachSchaden ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ ja ja (.aktenvermerk ⟨2026, 6, 2⟩) (bekanntmachungLiegtVor ja ja) = nein ∧
    nachSchaden ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ ja ja (.aktenvermerk ⟨2026, 6, 2⟩) (bekanntmachungLiegtVor ja nein) = ja ∧
    nachSchaden ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ ja ja (.aktenvermerk ⟨2026, 6, 2⟩) (bekanntmachungLiegtVor nein ja) = ja := by decide

/-- Fehlt eine der Voraussetzungen der Z 2, ist die Entnahme nach Z 2 ausgeschlossen. -/
theorem nachSchaden_ohne_voraussetzung :
    nachSchaden ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ nein ja (.aktenvermerk ⟨2026, 6, 2⟩) nein = nein ∧
    nachSchaden ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ ja nein (.aktenvermerk ⟨2026, 6, 2⟩) nein = nein ∧
    nachSchaden ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ ja ja .nichtErfolgt nein = nein ∧
    nachSchaden ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ ja ja (.aktenvermerk ⟨2026, 6, 2⟩) nein = nein := by decide +kernel

/-- Die Landesregierung hat zu veröffentlichen, wenn sie von der Entnahme weiß und kein weiterer Schadwolf feststeht, oder bei neuen
    Umständen; ohne beides nicht. -/
theorem bekanntmachung_zu_erlassen :
    bekanntmachungZuErlassen ja ja nein = ja ∧ bekanntmachungZuErlassen ja nein nein = nein ∧
    bekanntmachungZuErlassen nein ja nein = nein ∧ bekanntmachungZuErlassen nein nein ja = ja ∧
    bekanntmachungZuErlassen ja offen nein = offen := by decide

/-- Die Vergrämung mit einer Schusswaffe ist ohne Jagdkarte nicht erlaubt. -/
theorem vergraemung_schuss_ohne_jagdkarte : vergraemungErlaubt ja nein (.schuss nein) = nein := rfl

/-- Eine Gefahr oder die Z 2 reicht, aber nur bei Berechtigung und weidgerechtem Schuss. -/
theorem entnahme_voraussetzungen :
    entnahmeZulaessig ja ja ja nein nein = ja ∧ entnahmeZulaessig ja ja nein ja nein = ja ∧
    entnahmeZulaessig nein ja ja ja nein = nein ∧ entnahmeZulaessig ja nein ja ja nein = nein ∧
    entnahmeZulaessig ja ja nein nein nein = nein := by decide

/-- Die Verständigung setzt alle Voraussetzungen des § 6 Abs 2 voraus. -/
theorem verstaendigung_voraussetzungen :
    verstaendigungZulaessig true false nein ja ja = ja ∧ verstaendigungZulaessig false false nein ja ja = nein ∧
    verstaendigungZulaessig true false ja ja ja = nein ∧ verstaendigungZulaessig true false nein nein ja = nein ∧
    verstaendigungZulaessig true false nein ja nein = nein := by decide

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

/-! ## Grenzfälle (Mutationsprüfung)

Gleichwertige Überlebende: keine bekannt.
-/

/-- Tag des Ereignisses und Ende der vier Wochen; Vergrämung und Verständigung. -/
example : innerhalbVierWochen ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = ja ∧
    innerhalbVierWochenHart ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = true ∧
    innerhalbVierWochenHart ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ = true ∧
    innerhalbVierWochenHart ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ = false ∧
    innerhalbVierWochenHart ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = false ∧
    vergraemungErlaubt ja nein .signal = ja ∧
    vergraemungErlaubt nein nein .signal = nein ∧
    vergraemungErlaubt ja ja .signal = nein ∧
    vergraemungErlaubt ja nein (.schuss ja) = ja ∧
    vergraemungErlaubt ja ja (.schuss ja) = nein ∧
    verstaendigungZulaessig true false nein ja ja = ja ∧
    verstaendigungZulaessig true false ja ja ja = nein ∧
    verstaendigungZulaessig false false nein ja ja = nein ∧
    verstaendigungZulaessig true true offen ja ja = ja ∧
    verstaendigungZulaessig true false offen ja ja = offen := by
  decide +kernel

end AustrianLawLean.KrntAWSG
