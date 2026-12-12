import AustrianLawLean.EMRK.Eingriff

/-!
# Gedanken-, Gewissens- und Religionsfreiheit (Art 9 EMRK)

Eingriffsprüfung nach der Schablone aus `EMRK/Eingriff.lean` (Schutzbereich, Eingriff, gesetzliche Grundlage, Ziel,
Verhältnismäßigkeit). Art 9 Abs 2 EMRK hat einen eigenen, **geschlossenen Zielkatalog** (öffentliche Sicherheit, öffentliche
Ordnung, Gesundheit, Moral, Rechte und Freiheiten anderer); er deckt sich mit keinem der Kataloge von Art 8, 10 und 11 und
hat deshalb einen eigenen Zieltyp (`Art9Ziel`). Die Schablone selbst (`pruefe`) ist nicht verändert.

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958
(Gesetzesnummer 10000308), Art 9 (`NOR12016940`); sie hat in Österreich Verfassungsrang.

Zitate:
* **Art 9 Abs 1 EMRK:** „Jedermann hat Anspruch auf Gedanken-, Gewissens- und Religionsfreiheit; dieses Recht umfaßt die
  Freiheit des einzelnen zum Wechsel der Religion oder der Weltanschauung sowie die Freiheit, seine Religion oder
  Weltanschauung einzeln oder in Gemeinschaft mit anderen öffentlich oder privat, durch Gottesdienst, Unterricht, Andachten
  und Beachtung religiöser Gebräuche auszuüben.“
* **Art 9 Abs 2 EMRK:** „Die Religions- und Bekenntnisfreiheit darf nicht Gegenstand anderer als vom Gesetz vorgesehener
  Beschränkungen sein, die in einer demokratischen Gesellschaft notwendige Maßnahmen im Interesse der öffentlichen Sicherheit,
  der öffentlichen Ordnung, Gesundheit und Moral oder für den Schutz der Rechte und Freiheiten anderer sind.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen (Abfrage `ris.py judikatur "EMRK Art9" --gericht Vfgh`).

* **Negative Religionsfreiheit.** VfGH B1168/2012 (27. 11. 2013, ECLI:AT:VFGH:2013:B1168.2012): „Art9 EMRK und Art14 StGG
  schützen nicht nur die (aktive) Religionsausübung, sondern umfassen auch das Recht, keiner Religion anzugehören und
  insbesondere nicht zu religiösen Handlungen bzw zur Teilnahme an diesen gezwungen zu werden.“
* **Religiöse Bräuche.** VfGH B3028/97 (17. 12. 1998, ECLI:AT:VFGH:1998:B3028.1997): „Es unterliegen nicht nur rituelle
  Vorgänge, sondern auch bloß religiöse Gebräuche dem Grundrecht der Glaubens- und Gewissensfreiheit.“ Die Schächtung zählt
  „nahezu unbestritten“ als „Teil der Religionsausübung“ zum Schutzbereich von Art 9 Abs 1 EMRK.
* **Öffentliche Ordnung als Ziel.** VfGH B1487/98 (11. 10. 1999, ECLI:AT:VFGH:1999:B1487.1998): Der Ausschluss eines
  Strafgefangenen von einem Gottesdienst aus Gründen der Sicherheit und Ordnung bleibt „im Rahmen der Grundrechtsschranken der
  Art9 Abs2 EMRK“, weil er der Ordnung in der Strafanstalt und der Sicherheit der Teilnehmenden „und damit dem Schutz der
  öffentlichen Ordnung“ dient.
* **Ziele des Abs 2.** VfGH G287/09 (9. 3. 2011, ECLI:AT:VFGH:2011:G287.2009): „Ziel der ‚öffentlichen Ordnung‘ in Art63 Abs2 StV St
  Germain nicht auf sicherheitspolizeiliche Gefahren beschränkt; Grundrechtseingriff auch durch die Verfolgung der übrigen
  Eingriffsziele des Art9 Abs2 EMRK, insbesondere jenes des Schutzes der Rechte und Freiheiten anderer, gerechtfertigt.“ Die erste
  Aussage betrifft die „öffentliche Ordnung“ des **Art 63 Abs 2 StV St Germain**, den derselbe Rechtssatz durch Art 9 Abs 2 EMRK
  „konkretisiert“ sieht („Konkretisierung des letzteren durch Art9 Abs2 EMRK“); sie sagt nicht unmittelbar etwas über das Ziel „öffentliche
  Ordnung“ in Art 9 Abs 2 EMRK.

## Befunde

* **Der Katalog ist geschlossen (`art9_ziele`, `jedes_ziel_zulaessig`):** Art 9 Abs 2 nennt fünf Ziele; „nationale Sicherheit“,
  „Verbrechensverhütung“ oder „wirtschaftliches Wohl“ stehen nicht darin. Der Zieltyp `Art9Ziel` enthält nur diese fünf; ein Eingriff,
  der sich auf kein Ziel des Abs 2 stützen lässt, hat in dieser Schablone kein Ziel (`none`) und ist bei Schutzbereich `ja` und
  Eingriff verletzt (`kein_ziel_verletzt`).
* **Der Schutzbereich ist eine Wertung (`schutzbereich_*`):** Ob etwas „Religion“ oder „Weltanschauung“ ist, entscheidet das Modell
  nicht. `Lebensbereich` hat dafür zwei Wertungen mit der Voreinstellung `offen`; der Schutzbereich ist ihr Kleene-`oder`.
  `offen` im Schutzbereich ergibt `offen` im Ergebnis, nie „nicht betroffen“ (`schutzbereich_offen_ergebnis_offen`).
* **Wortlaut und Rechtsprechung:** Wechsel der Religion und Ausübung stehen im Wortlaut von Abs 1; das Recht, keiner Religion
  anzugehören, und der Schutz vor Zwang zu religiösen Handlungen stehen nicht dort, sondern im Rechtssatz B1168/2012
  (`Gegenstand.quelle`). Das Modell behandelt sie gleich: Der Schutzbereich hängt an der Wertung, nicht am Gegenstand.
* **Offen ist nicht erlaubt (`offen_nie_gerechtfertigt`):** Ein offenes Ergebnis der Prüfung nach Art 9 ist weder gerechtfertigt noch
  verletzt (die Konstruktoren von `Ergebnis` sind verschieden; derselbe Satz für beliebiges `Ergebnis` steht in
  `EMRK.Eingriff.offen_ist_nie_gerechtfertigt`, hier auf `pruefeArt9` angewandt); den Inhalt zeigt
  `verhaeltnismaessigkeit_offen_bleibt_offen`: Bleibt bei Religion, Grundlage, Ziel und Zielverfolgung nur die Abwägung offen, bleibt das
  Ergebnis offen, für jedes der fünf Ziele.
* **Ein feststehender Mangel schlägt Offen (`ohne_grundlage_verletzt_art9`):** Fehlt die gesetzliche Grundlage, ist der
  Eingriff verletzt, auch wenn Zielverfolgung und Verhältnismäßigkeit offen sind (Satz der Schablone, hier angewandt).

**Annahmen (Auslegung des Modells):** (1) Die Ziele sind nach dem Wortlaut von Abs 2 gelistet; „öffentliche Ordnung“ ist
dabei nach G287/09 (zu Art 63 Abs 2 StV St Germain, siehe oben; die Übertragung auf Art 9 Abs 2 EMRK ist ein **Schluss**, weil der
Rechtssatz beide Bestimmungen harmonisierend liest) nicht auf sicherheitspolizeiliche Gefahren beschränkt, das Modell sagt aber nicht,
was darunter fällt.
(2) Dass Abs 2 dem Wortlaut nach nur die „Religions- und Bekenntnisfreiheit“ nennt, nicht die Gedanken- und
Gewissensfreiheit, ist hier nicht ausgewertet: Das Modell wendet das Schema auf jede Ausübung nach Abs 1 an.

## Nicht modelliert

* Ob die Gedanken- und Gewissensfreiheit schrankenlos ist, positive Schutzpflichten, Drittwirkung, der Beurteilungsspielraum
  der Staaten und die Rechtsprechung des EGMR (keine Rechtssätze gelesen).
* Was „Religion“ oder „Weltanschauung“ ist, wer als Religionsgemeinschaft zählt (Art 15 StGG: `StGG/Religionsgemeinschaften.lean`)
  und die Verbindung mit Art 14 StGG (`StGG/Glaube.lean`).
* Art 14 EMRK (Diskriminierungsverbot) in Verbindung mit Art 9; Art 17 und Art 18 EMRK.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Religionsfreiheit

open Grundlagen.Wertung EMRK.Eingriff

/-- Die Ziele, auf die Art 9 Abs 2 EMRK eine Beschränkung stützen lässt: öffentliche Sicherheit, öffentliche Ordnung,
    Gesundheit, Moral, Rechte und Freiheiten anderer. -/
inductive Art9Ziel where
  | oeffentlicheSicherheit
  | oeffentlicheOrdnung
  | gesundheit
  | moral
  | rechteUndFreiheitenAnderer
  deriving DecidableEq, Repr

/-- Das Schema von Art 9 Abs 2 EMRK: der geschlossene Zielkatalog. -/
def art9 : Schema Art9Ziel :=
  ⟨[.oeffentlicheSicherheit, .oeffentlicheOrdnung, .gesundheit, .moral, .rechteUndFreiheitenAnderer]⟩

/-- Der Katalog enthält genau fünf Ziele (ausgewiesen: Setzung nach dem Wortlaut von Art 9 Abs 2 EMRK). -/
theorem art9_ziele : art9.ziele.length = 5 := rfl

/-- Jedes Ziel des Typs steht im Katalog (ausgewiesen: Der Typ enthält nur die Ziele des Abs 2). -/
theorem jedes_ziel_zulaessig (z : Art9Ziel) : z ∈ art9.ziele := by
  cases z <;> decide

/-- Was Art 9 Abs 1 EMRK schützt, soweit das Modell es unterscheidet. -/
inductive Gegenstand where
  /-- Wechsel der Religion oder der Weltanschauung (Wortlaut Abs 1). -/
  | wechsel
  /-- Religionsausübung, einzeln oder in Gemeinschaft, öffentlich oder privat (Wortlaut Abs 1). -/
  | ausuebung
  /-- Das Recht, keiner Religion anzugehören (VfGH B1168/2012). -/
  | keineZugehoerigkeit
  /-- Schutz vor Zwang zu religiösen Handlungen oder zur Teilnahme an ihnen (VfGH B1168/2012). -/
  | zwangZurHandlung
  deriving DecidableEq, Repr

/-- Woher kommt die Aussage: aus dem Wortlaut von Abs 1 oder aus einem Rechtssatz? -/
inductive Quelle where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Wechsel und Ausübung stehen im Wortlaut von Art 9 Abs 1 EMRK; die negative Religionsfreiheit und der Schutz vor Zwang
    sind im Rechtssatz VfGH B1168/2012 festgehalten. -/
def Gegenstand.quelle : Gegenstand → Quelle
  | .wechsel => .wortlaut
  | .ausuebung => .wortlaut
  | .keineZugehoerigkeit => .rechtsprechung
  | .zwangZurHandlung => .rechtsprechung

/-- Der Lebensbereich, in dem eine Maßnahme wirkt: Ist das, was geschützt werden soll, eine Religion, eine
    Weltanschauung? Beides sind Auslegungsfragen (Wertung, Voreinstellung `offen`). -/
structure Lebensbereich where
  /-- Ist es eine „Religion“ im Sinn von Art 9 Abs 1 EMRK? -/
  religion : Wertung := .offen
  /-- Ist es eine „Weltanschauung“ im Sinn von Art 9 Abs 1 EMRK? -/
  weltanschauung : Wertung := .offen

/-- Der Schutzbereich von Art 9 Abs 1 EMRK: Religion oder Weltanschauung (Kleene-`oder`). -/
def Lebensbereich.schutzbereich (l : Lebensbereich) : Wertung :=
  Wertung.oder l.religion l.weltanschauung

/-- Der Sachverhalt einer Prüfung nach Art 9 EMRK: Schutzbereich aus dem Lebensbereich, der Rest wie in der Schablone. -/
def sachverhalt (l : Lebensbereich) (eingriff : Bool) (grundlage : Wertung) (ziel : Option Art9Ziel)
    (zielVerfolgt verhaeltnismaessig : Wertung) : Sachverhalt Art9Ziel :=
  { schutzbereich := l.schutzbereich, eingriff := Wertung.ofBool eingriff, gesetzlicheGrundlage := grundlage, ziel := ziel,
    zielVerfolgt := zielVerfolgt, verhaeltnismaessig := verhaeltnismaessig }

/-- Die Prüfung nach Art 9 EMRK. -/
def pruefeArt9 (s : Sachverhalt Art9Ziel) : Ergebnis := pruefe art9 s

/-- Ein Beispiel: eine Religion, ein Eingriff mit Grundlage, Ziel, Zielverfolgung und Verhältnismäßigkeit. -/
def beispielReligion (z : Art9Ziel) : Sachverhalt Art9Ziel :=
  sachverhalt { religion := .ja } true .ja (some z) .ja .ja

/-- Weder Religion noch Weltanschauung (beides `nein`): Art 9 ist nicht betroffen. -/
theorem schutzbereich_beides_nein : (Lebensbereich.schutzbereich { religion := .nein, weltanschauung := .nein }) = .nein :=
  rfl

/-- Ist eines von beiden `ja`, ist der Schutzbereich `ja`, auch wenn das andere `offen` ist. -/
theorem schutzbereich_religion_ja (w : Wertung) : (Lebensbereich.schutzbereich { religion := .ja, weltanschauung := w }) = .ja := by
  cases w <;> rfl

/-- Beides offen (die Voreinstellung): Der Schutzbereich bleibt offen. -/
theorem schutzbereich_voreinstellung_offen : (Lebensbereich.schutzbereich {}) = .offen := rfl

/-- Ist der Schutzbereich offen, ist das Ergebnis offen an dieser Stufe, gleich wie die übrigen Stufen stehen
    (nie „nicht betroffen“, nie „gerechtfertigt“). -/
theorem schutzbereich_offen_ergebnis_offen (l : Lebensbereich) (h : l.schutzbereich = .offen) (e : Bool)
    (g : Wertung) (z : Option Art9Ziel) (a b : Wertung) :
    pruefeArt9 (sachverhalt l e g z a b) = .offen .schutzbereich := by
  simp [pruefeArt9, sachverhalt, pruefe, h]

/-- Ist die Prüfung nach Art 9 `offen`, ist das Ergebnis weder „gerechtfertigt“ noch „verletzt“ (Satz der Schablone
    `EMRK.Eingriff.offen_ist_nie_gerechtfertigt`, hier auf `pruefeArt9` angewandt; ausgewiesen: Die Aussage folgt aus der Verschiedenheit
    der Konstruktoren von `Ergebnis`, der Inhalt liegt in den Sätzen darüber, wann `pruefeArt9` offen ist). -/
theorem offen_nie_gerechtfertigt (s : Sachverhalt Art9Ziel) (st : Stufe) (h : pruefeArt9 s = .offen st) :
    pruefeArt9 s ≠ .gerechtfertigt ∧ ∀ m, pruefeArt9 s ≠ .verletzt m := by
  rw [h]
  exact offen_ist_nie_gerechtfertigt st

/-- Bei Religion (`ja`), Eingriff, Grundlage `ja`, einem Ziel aus dem Katalog und dessen Verfolgung (`ja`) entscheidet allein die
    Verhältnismäßigkeit: Bleibt sie `offen`, bleibt das Ergebnis `offen`, für jedes der fünf Ziele (nie „gerechtfertigt“). -/
theorem verhaeltnismaessigkeit_offen_bleibt_offen (z : Art9Ziel) :
    pruefeArt9 (sachverhalt { religion := .ja } true .ja (some z) .ja .offen) = .offen .verhaeltnismaessigkeit := by
  cases z <;> decide

/-- Fehlt die gesetzliche Grundlage (`nein`), ist der Eingriff bei Schutzbereich `ja` verletzt, gleich wie Zielverfolgung
    und Verhältnismäßigkeit stehen. -/
theorem ohne_grundlage_verletzt_art9 (z : Option Art9Ziel) (a b : Wertung) :
    pruefeArt9 (sachverhalt { religion := .ja } true .nein z a b) = .verletzt .keineGesetzlicheGrundlage :=
  ohne_grundlage_verletzt art9 _ rfl rfl rfl

/-- Wird kein Ziel genannt (`none`), ist ein Eingriff mit Schutzbereich und Grundlage verletzt: kein legitimes Ziel. -/
theorem kein_ziel_verletzt (a b : Wertung) :
    pruefeArt9 (sachverhalt { religion := .ja } true .ja none a b) = .verletzt .keinLegitimesZiel := by
  cases a <;> cases b <;> rfl

/-! ## Beispiele (alle Ausgänge) -/

/-- Gerechtfertigt: Gesundheit als Ziel, alle Wertungen `ja` (die Wertungen sind hier Annahmen des Beispiels). -/
example : pruefeArt9 (beispielReligion .gesundheit) = .gerechtfertigt := by decide

/-- Verletzt, unverhältnismäßig: dieselbe Lage, die Abwägung fällt `nein` aus. -/
example : pruefeArt9 { beispielReligion .oeffentlicheOrdnung with verhaeltnismaessig := .nein }
    = .verletzt .unverhaeltnismaessig := by decide

/-- Verletzt, ohne Grundlage. -/
example : pruefeArt9 { beispielReligion .moral with gesetzlicheGrundlage := .nein }
    = .verletzt .keineGesetzlicheGrundlage := by decide

/-- Verletzt, kein legitimes Ziel (die Zielverfolgung fällt `nein` aus). -/
example : pruefeArt9 { beispielReligion .oeffentlicheSicherheit with zielVerfolgt := .nein }
    = .verletzt .keinLegitimesZiel := by decide

/-- Offen an der Verhältnismäßigkeit: nie „gerechtfertigt“. -/
example : pruefeArt9 { beispielReligion .rechteUndFreiheitenAnderer with verhaeltnismaessig := .offen }
    = .offen .verhaeltnismaessigkeit := by decide

/-- Offen an der gesetzlichen Grundlage. -/
example : pruefeArt9 { beispielReligion .gesundheit with gesetzlicheGrundlage := .offen }
    = .offen .gesetzlicheGrundlage := by decide

/-- Kein Eingriff (der Staat hat nicht gehandelt). -/
example : pruefeArt9 { beispielReligion .gesundheit with eingriff := .nein } = .keinEingriff := by decide

/-- Nicht betroffen: Der Schutzbereich ist `nein`. -/
example : pruefeArt9 { beispielReligion .gesundheit with schutzbereich := .nein } = .nichtBetroffen := by decide

/-- Offen im Schutzbereich: weder Religion noch Weltanschauung entschieden. -/
example : pruefeArt9 (sachverhalt {} true .ja (some .gesundheit) .ja .ja) = .offen .schutzbereich := by decide

/-- Eine Weltanschauung genügt für den Schutzbereich, auch wenn „Religion“ `nein` ist. -/
example : pruefeArt9 (sachverhalt { religion := .nein, weltanschauung := .ja } true .ja (some .moral) .ja .ja)
    = .gerechtfertigt := by decide

end AustrianLawLean.EMRK.Religionsfreiheit
