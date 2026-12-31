import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburg: Jagdrechtsabgabegesetz (§§ 1 bis 4)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `10001027`. Fassung: § 1 Abs 2 (`LSB40011132`) seit 1. Jänner 2010, § 2 (`LSB40011235`) seit 1. Jänner 2011,
§ 4 (`LSB40006354`) seit 1. Jänner 2005, § 8 Abs 3 (`LSB12012137`) seit dem Inkrafttreten 1. Jänner 1998. Der Wortlaut ist der
am 31. Dezember 2026 geltende Gesetzestext (RIS, Gesamtfassung; Stand der Fassungen aus dem Index des Gesetzes). Das Modell
rechnet nur für Abgabenzeiträume, für die die gelesene Fassung gilt (`none` davor).

Zitate (wörtlich, RIS, Landesnorm):

§ 1 Abs 2 Sbg. JagdrAbgG: „Der Ertrag der Jagdrechtsabgabe fließt zu 80 % dem Land und zu 20 % den Gemeinden zu (§ 6).“

§ 2 Abs 2 Satz 1 Sbg. JagdrAbgG: „Die Jagdrechtsabgabe beträgt jährlich 0,64 € pro Hektar, für Gemeinschaftsjagdgebiete im Allgemeinen 0,48 € und in der Stadt Salzburg 0,32 €, jeweils pro Hektar Jagdgebietsfläche, jedenfalls aber 162 €.“

§ 4 Abs 1 Satz 1 Sbg. JagdrAbgG: „Die Abgabepflichtigen, bei verpachteten Eigenjagden jedoch die Eigentümer, haben dem Landesabgabenamt bis zum 15. Juli des ersten Jahres einer Jagdpachtperiode eine Abgabenerklärung einzureichen.“

§ 4 Abs 4 Sbg. JagdrAbgG: „Die Jagdrechtsabgabe ist bis zum 15. Juli des jeweiligen Abgabenzeitraumes (Kalenderjahres) zu entrichten (Abgabenfälligkeitszeitpunkt).“

Rechtsprechung (RIS, Abfrage des Lesers): VwGH, VfGH, LVwG Salzburg und Justiz mit den Suchworten ‚Jagdrechtsabgabe‘ und ‚Jagdrechtsabgabegesetz‘ sowie die Normsuche ‚Sbg JagdrAbgG‘ beim VwGH: jeweils 0 Treffer. Kein Rechtssatz in diesem Modul. Verordnungen nach § 2 Abs 2 Satz 2 im Landesrecht: ohne Treffer (eine andere Suchform wurde nicht versucht).

Nur ergänzend gelesen, nicht modelliert (für die Übersichtsseite Fristen): § 3 (`LSB12012132`, Abgabepflichtiger) und § 7 (`LSB40002301`,
Strafbestimmungen).

## Geltungsbeginn

Abgabenzeiträume ab 1. Jänner 1998 (§ 8 Abs 3). Die Höhe des § 2 Abs 2 gilt nach dem Index seit 1. Jänner 2011 (`LSB40011235`);
für Abgabenzeiträume davor gibt `abgabeFuerJahr` `none` aus, weil die frühere Fassung (2010 und ältere, im Index mit eigener Dokumentnummer) nicht gelesen ist.
Die Fälligkeit (§ 4) gilt nach dem Index seit 1. Jänner 2005; davor `none`.

## Befunde

* **Der Satz für eine Eigenjagd in der Stadt Salzburg ist nicht entschieden.** § 2 Abs 2 nennt „für Gemeinschaftsjagdgebiete im
  Allgemeinen 0,48 € und in der Stadt Salzburg 0,32 €“. Ob der Satz 0,32 € nur Gemeinschaftsjagdgebiete in der Stadt betrifft oder
  alle Jagdgebiete dort, sagt der Wortlaut nicht. Das Modell gibt dafür `none` (`satzCent`, `eigenjagd_stadt_offen`) und rechnet
  nicht mit einer Lesart; nur wenn beide Lesarten denselben Betrag ergeben (etwa 120 Hektar, Mindestbetrag), gibt es ihn aus (`abgabeCent`).
* **Der Mindestbetrag gilt je Jagdgebiet.** „jedenfalls aber 162 €“ ist als Untergrenze der Abgabe gelesen, die ein Jagdgebiet
  mindestens zahlt (Lesart; `abgabe_mindest` beweist nur, dass ein Ergebnis nie darunter liegt).
* **Ganze Cent.** Das Gesetz ordnet keine Rundung des Betrags nach Fläche an (nur für die Beträge einer Verordnung nach § 2 Abs 2
  Satz 2). Ergibt Satz mal Fläche keine ganzen Cent und liegt der Betrag über dem Mindestbetrag, gibt das Modell `none` aus
  (Beispiel `abgabeFuerJahr` mit 2 531 251 m²).
* **Verordnungen** nach § 2 Abs 2 Satz 2 sind nicht gelesen. Die Beträge im Modell sind die des Gesetzestexts; eine
  spätere Verordnung ist nicht berücksichtigt. Der Aufrufer setzt die Beträge als `Saetze` ein.

## Annahmen

* Die Fläche in Quadratmetern ist die Eingabe; ein Hektar hat 10 000 m². Der Abgabenbetrag wird je Jagdgebiet gerechnet, nicht je
  Jagdinhaber.
* Ob es ein Gemeinschaftsjagdgebiet ist und ob es in der Stadt Salzburg liegt, sind Tatsachen der Eingabe.
* Fristen: Für Abgaben der Länder gilt seit 2010 die BAO (§ 1 Abs 1). Fällt der 15. Juli auf einen Samstag, Sonntag oder
  Feiertag, ist der nächste Werktag der letzte Tag (§ 108 Abs 3 BAO, `fristendeBao108`). Für die Jahre 2005 bis 2009 ist die damals
  geltende Verfahrensvorschrift nicht gelesen: zwischen dem 15. Juli und dem nächsten Werktag `offen`.

## Nicht modelliert

* § 1 Abs 1 (Erhebung der Abgabe auf Besitz oder Pachtung von Jagdrechten): Tatbestand, nicht gerechnet; die Funktionen haben dafür keine Eingabe.
* § 3 (Abgabepflichtiger, Einhebung bei verpachteten Eigenjagden, Gesamtschuld der Jagdgesellschaft): Rechtsfolge ohne Rechenregel.
* § 4 Abs 1 Satz 2 bis 3 und Abs 2 (Gültigkeit der Erklärung für die Folgejahre, Mitteilung des Landesabgabenamts bis 30. Juni,
  Fiktion der Mitteilung als Erklärung bis 15. Juli): Eine Mitteilung der Behörde hat die Frist 30. Juni; die Fiktion wirkt nach
  dem Wortlaut nur, wenn bis 15. Juli keine abweichende Erklärung kommt. Nicht gerechnet.
* § 4 Abs 3 (Änderungen erst in der Erklärung des Folgejahres): Zeitregel, nicht gerechnet.
* § 5 (Mitwirkung der Bezirksverwaltungsbehörden, Jagdkataster), § 6 (Überweisung des Gemeindeanteils bis 30. April): Verwaltung,
  ohne Rechtsfolge im Modell. Der Gemeindeanteil nach § 1 Abs 2 ist mit `gemeindeAnteilCent` gerechnet.
* § 7 (Strafbestimmungen, Abs 1 Z 1 und 2, Versuch nach Abs 2, Höchstbetrag 7 300 € nach Abs 3): nicht gerechnet, Strafrahmen nach dem Verwaltungsstrafrecht.
* § 8 Abs 1 und 2 (Inkrafttreten 1. Jänner 1998, Außerkrafttreten des Gesetzes 1957) und § 9 (Übergangsbestimmungen der
  Novellen): nur als Geltungsbeginn berücksichtigt.

## Ergebnis

Die Funktionen unten geben `Option Nat` (Cent) oder `Option Wertung` aus. `none` heißt ‚nicht geregelt oder nicht gerechnet‘, nie 0.

-/
-- Modultabelle: § 1 Abs 2, § 2 Abs 2, § 4 Abs 1 und 4 Sbg. JagdrAbgG: Abgabe je Jagdgebiet mit Mindestbetrag, Gemeindeanteil, Fälligkeit mit offenem Verschiebungs-Ende | `eigenjagd_stadt_offen`, `abgabe_mindest`

namespace AustrianLawLean.SbgJagdrAbgG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebungBao fristendeBao108)

/-- Die Beträge des § 2 Abs 2 Satz 1 in Cent je Hektar, dazu der Mindestbetrag in Cent (`jedenfalls aber 162 €`). Die Eingabe
    ist der Gesetzestext oder eine Verordnung nach § 2 Abs 2 Satz 2 (der Aufrufer nennt die Quelle). -/
structure Saetze where
  /-- Eigenjagd (kein Gemeinschaftsjagdgebiet), außerhalb der Stadt Salzburg: 0,64 € je Hektar. -/
  eigenjagd : Nat
  /-- Gemeinschaftsjagdgebiet im Allgemeinen: 0,48 € je Hektar. -/
  gemeinschaft : Nat
  /-- Gemeinschaftsjagdgebiet in der Stadt Salzburg: 0,32 € je Hektar. -/
  stadtGemeinschaft : Nat
  /-- Mindestbetrag je Jagdgebiet: 162 €. -/
  mindest : Nat

/-- Der Gesetzestext (§ 2 Abs 2 Satz 1), in Cent. Keine Verordnung nach Satz 2 ist berücksichtigt. -/
def gesetzText : Saetze := { eigenjagd := 64, gemeinschaft := 48, stadtGemeinschaft := 32, mindest := 16200 }

/-- Der Satz je Hektar in Cent. Gemeinschaftsjagdgebiet in der Stadt Salzburg: 0,32 €. Gemeinschaftsjagdgebiet sonst: 0,48 €.
    Eigenjagd außerhalb der Stadt: 0,64 €. Eigenjagd in der Stadt Salzburg: `none`, weil offen ist, ob der Satz der Stadt auch für
    Eigenjagden gilt (Lesart A: Stadtsatz nur für Gemeinschaftsjagdgebiete, dann 0,64 €; Lesart B: Stadtsatz für alle, dann 0,32 €). -/
def satzCent (s : Saetze) (gemeinschaft inStadt : Bool) : Option Nat :=
  match gemeinschaft, inStadt with
  | false, false => some s.eigenjagd
  | true, false => some s.gemeinschaft
  | true, true => some s.stadtGemeinschaft
  | false, true => none

/-- Grenze: Gemeinschaftsjagdgebiet in der Stadt Salzburg ist nach beiden Lesarten 0,32 €. -/
example : satzCent gesetzText true true = some 32 := by decide

/-- Beispiel: Eigenjagd in der Stadt Salzburg bleibt offen. Ausgewiesen: entfaltet die Definition. -/
theorem eigenjagd_stadt_offen : satzCent gesetzText false true = none := by decide

/-- Hektar in Quadratmetern. -/
def hektarM2 : Nat := 10000

/-- Der Betrag eines Jagdgebiets mit dem Satz `satz` je Hektar in Cent: Satz mal Fläche, mindestens der Mindestbetrag. Ist der
    Betrag über dem Mindestbetrag und nicht in ganzen Cent, gibt die Funktion `none` aus (das Gesetz ordnet keine Rundung an). -/
def betragBei (s : Saetze) (satz flaecheM2 : Nat) : Option Nat :=
  if satz * flaecheM2 < s.mindest * hektarM2 then some s.mindest
  else if (satz * flaecheM2) % hektarM2 = 0 then some (satz * flaecheM2 / hektarM2)
  else none

/-- Die Abgabe eines Jagdgebiets in Cent (§ 2 Abs 2). Bei einer Eigenjagd in der Stadt Salzburg (zwei Lesarten) gibt sie den Betrag
    nur aus, wenn beide Lesarten denselben Betrag ergeben (etwa beim Mindestbetrag); sonst `none`. -/
def abgabeCent (s : Saetze) (gemeinschaft inStadt : Bool) (flaecheM2 : Nat) : Option Nat :=
  match satzCent s gemeinschaft inStadt with
  | some satz => betragBei s satz flaecheM2
  | none =>
    if inStadt && !gemeinschaft && betragBei s s.eigenjagd flaecheM2 = betragBei s s.stadtGemeinschaft flaecheM2 then
      betragBei s s.eigenjagd flaecheM2
    else none

/-- Die Abgabe für einen Abgabenzeitraum (Kalenderjahr). Die Fassung des § 2 gilt seit 1. Jänner 2011; davor `none`. -/
def abgabeFuerJahr (s : Saetze) (stichtag : Datum) (gemeinschaft inStadt : Bool) (flaecheM2 : Nat) : Option Nat :=
  if stichtag.jahr < 2011 then none else abgabeCent s gemeinschaft inStadt flaecheM2

/-- Beispiel: Eine Eigenjagd von einem Hektar zahlt 162 € (64 Cent wären zu wenig). -/
example : abgabeFuerJahr gesetzText ⟨2024, 1, 1⟩ false false 10000 = some 16200 := by decide

/-- Beispiel: 1 000 Hektar Eigenjagd: 0,64 € je Hektar, also 640 € (64 000 Cent, über dem Mindestbetrag; 100 Hektar kämen auf 64 €, also auf den Mindestbetrag). -/
example : abgabeFuerJahr gesetzText ⟨2024, 1, 1⟩ false false 10000000 = some 64000 := by decide

/-- Grenze: Eigenjagd von 120 Hektar in der Stadt Salzburg: beide Lesarten ergeben 162 €, also steht der Betrag fest. -/
example : abgabeFuerJahr gesetzText ⟨2026, 1, 1⟩ false true 1200000 = some 16200 := by decide

/-- Grenze unten: 2 531 249 m² (253,1249 ha) liegen unter dem Mindestbetrag, es gilt er. -/
example : abgabeFuerJahr gesetzText ⟨2024, 1, 1⟩ false false 2531249 = some 16200 := by decide

/-- Grenze oben: 2 531 251 m² ergeben 64 · 2 531 251 / 10 000 = 16 200,0064 Cent, also keine ganzen Cent: `none`, nicht gerundet. -/
example : abgabeFuerJahr gesetzText ⟨2024, 1, 1⟩ false false 2531251 = none := by decide

/-- Vor 2011 gibt das Modell nichts aus (Fassung nicht gelesen). -/
example : abgabeFuerJahr gesetzText ⟨2010, 1, 1⟩ false false 10000 = none := by decide

/-- Der Mindestbetrag ist eine Untergrenze: Ist ein Betrag ausgegeben, liegt er nie unter 162 €. -/
theorem betragBei_mindest (s : Saetze) (satz m2 x : Nat) (h : betragBei s satz m2 = some x) : s.mindest ≤ x := by
  unfold betragBei at h
  split at h
  · simp at h; omega
  · split at h
    · simp at h
      subst h
      have hn : ¬ satz * m2 < s.mindest * hektarM2 := by assumption
      unfold hektarM2 at *
      omega
    · simp at h

/-- Ist ein Betrag ausgegeben, liegt er nie unter dem Mindestbetrag (für jede Lesart). -/
theorem abgabe_mindest (s : Saetze) (gemeinschaft inStadt : Bool) (m2 x : Nat)
    (h : abgabeCent s gemeinschaft inStadt m2 = some x) : s.mindest ≤ x := by
  unfold abgabeCent at h
  split at h
  · exact betragBei_mindest _ _ _ _ h
  · split at h
    · exact betragBei_mindest _ _ _ _ h
    · simp at h

/-- Der Gemeindeanteil nach § 1 Abs 2 (20 %), nur wenn er in ganzen Cent ausgeht (das Gesetz ordnet keine Rundung an). -/
def gemeindeAnteilCent (ertragCent : Nat) : Option Nat :=
  if (ertragCent * 20) % 100 = 0 then some (ertragCent * 20 / 100) else none

/-- Der Landesanteil nach § 1 Abs 2 (80 %): der Rest des Ertrags. -/
def landAnteilCent (ertragCent : Nat) : Option Nat :=
  (gemeindeAnteilCent ertragCent).map (fun g => ertragCent - g)

/-- Beispiel: 10 000 Cent Ertrag: 2 000 Cent für die Gemeinden, 8 000 Cent für das Land. -/
example : gemeindeAnteilCent 10000 = some 2000 := by decide
example : landAnteilCent 10000 = some 8000 := by decide

/-- Grenze: 1 Cent ergibt 20 % = 0,2 Cent, nicht ganz: `none`. -/
example : gemeindeAnteilCent 1 = none := by decide

/-- Vor 2010 gibt das Modell für den Gemeindeanteil nichts aus (Fassung nicht gelesen). -/
def gemeindeAnteilFuer (stichtag : Datum) (ertragCent : Nat) : Option Nat :=
  if stichtag.jahr < 2010 then none else gemeindeAnteilCent ertragCent

example : gemeindeAnteilFuer ⟨2009, 12, 31⟩ 10000 = none := by decide
example : gemeindeAnteilFuer ⟨2010, 1, 1⟩ 10000 = some 2000 := by decide

/-- § 4 Abs 4: Die Abgabe ist bis zum 15. Juli des Kalenderjahres zu entrichten. Die Fassung gilt seit 1. Jänner 2005. -/
def zahlungsfrist (jahr : Nat) : Datum := ⟨jahr, 7, 15⟩

/-- Rechtzeitigkeit bei Fälligkeit am 15. Juli des Jahres `jahr`: seit 2010 mit § 108 Abs 3 BAO, davor zwischen den Enden offen. -/
def bis15Juli (jahr : Nat) (tag : Datum) : Wertung :=
  if jahr < 2010 then rechtzeitigMitOderOhneVerschiebungBao (zahlungsfrist jahr) tag
  else if Datum.le tag (fristendeBao108 (zahlungsfrist jahr)) then .ja else .nein

/-- Ist die Zahlung am Tag `tag` rechtzeitig? Seit 2010 `ja` bis zum 15. Juli bzw. zum nächsten Werktag (§ 108 Abs 3 BAO), sonst
    `nein`; 2005 bis 2009 dazwischen `offen`. Vor 2005 `none`. -/
def zahlungRechtzeitig (stichtag : Datum) (tag : Datum) : Option Wertung :=
  if stichtag.jahr < 2005 then none else some (bis15Juli stichtag.jahr tag)

/-- Am 14. Juli 2028 (ein Freitag): rechtzeitig. -/
example : zahlungRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 7, 14⟩ = some .ja := by decide

/-- 15. Juli 2028 ist ein Samstag: letzter Tag ist Montag, der 17. Juli (§ 108 Abs 3 BAO). -/
example : zahlungRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 7, 17⟩ = some .ja := by decide

/-- Am 18. Juli 2028 (nach dem Ende zu spät): `nein`. -/
example : zahlungRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 7, 18⟩ = some .nein := by decide

/-- Die Erklärung nach § 4 Abs 1 Satz 1 hat dieselbe Frist: 15. Juli des ersten Jahres der Jagdpachtperiode. Der `stichtag` ist ein Tag
    dieses ersten Jahres (nur sein Jahr zählt). -/
def erklaerungRechtzeitig (stichtag : Datum) (tag : Datum) : Option Wertung :=
  if stichtag.jahr < 2005 then none else some (bis15Juli stichtag.jahr tag)

/-- Beispiel: Die Erklärung für die Pachtperiode 2028 am 14. Juli 2028 ist rechtzeitig. -/
example : erklaerungRechtzeitig ⟨2028, 1, 1⟩ ⟨2028, 7, 14⟩ = some .ja := by decide

end AustrianLawLean.SbgJagdrAbgG
