import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Dokumenten-Weiterverwendungsgesetz: Entgelt, Gewinnspanne, Ausschließlichkeit, Altvereinbarungen

Keine Rechtsauskunft. Siehe README.

Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000057; CC BY 4.0, Wortlaut der geltenden Fassung am 30. Dezember 2026):

* § 3 Z 10 (`LST40028891`): „dieser Prozentsatz darf höchstens fünf Prozentpunkte über dem von der Europäischen Zentralbank festgesetzten Zinssatz liegen“.
* § 6 Abs 3 Satz 3 (`LST40028894`): „zuzüglich einer angemessenen Gewinnspanne nicht übersteigen“ (für öffentliche Stellen, deren Auftrag das Erzielen von Einnahmen erfordert, § 6 Abs 2 Z 1).
* § 8 Abs 1 (`LST40028897`): „darf niemandem ein ausschließliches Recht zur Weiterverwendung eines Dokuments erteilen“.
* § 8 Abs 2 (`LST40028897`): „wenn es erforderlich ist, um einen Dienst bereitzustellen, der im öffentlichen Interesse liegt“; Kündigungsrecht und regelmäßige Prüfung „jedenfalls“. Für die Digitalisierung von Kulturbeständen gilt Abs 3.
* § 8 Abs 3 (`LST40028897`): „im Allgemeinen für höchstens zehn Jahre gewährt werden“; „Wird es für mehr als zehn Jahre gewährt, wird die Gewährungsdauer im elften Jahr und danach gegebenenfalls alle sieben Jahre überprüft.“
* § 16a (`LST40018727`): „spätestens jedoch mit Ablauf des 18. Juli 2043 als aufgelöst“.

Fassung: § 3 (`LST40028891`), § 6 (`LST40028894`), § 8 (`LST40028897`), § 16a (`LST40018727`).

## Geltungsbeginn

Modelliert sind § 3 Z 10, § 6 Abs 3 und § 8 Abs 1 bis 3 in der Fassung ab 29. Jänner 2022 (§ 18 Abs 3 Stmk.: LGBl. Nr. 12/2022), § 8 Abs 2 und 3 in der Fassung LGBl. Nr. 41/2015 (ab 18. Juli 2015) und § 16a ab 18. Juli 2015 (§ 18 Abs 2). Gelesen: §§ 16 und 16a, § 17, § 18. Die Gewinnspanne beantwortet `gewinnspanneZulaessigAb` vor dem 29. Jänner 2022 mit `none`; für ältere Vereinbarungen gibt es keine Antwort außer dem Höchstendtag des § 16a.

## Rechtsprechung

Nicht abgefragt in dieser Fassung; die Abfrage (Landesrecht Steiermark, Gesetzesnummer 20000057) ist beim Reader angefordert und wird im Bericht nachgetragen.

## Spannungen

Keine.

## Befunde

* Die Gewinnspanne nach § 3 Z 10 ist höchstens fünf Prozentpunkte über dem EZB-Zinssatz. Der Zinssatz steht nicht im Gesetz, deshalb ist er eine Eingabe. Die Obergrenze der Einnahmen (§ 6 Abs 3) prüft das Modell getrennt von der angesetzten Gewinnspanne: Erst wird die Spanne beurteilt, dann die Einnahmen gegen Kosten und Spanne.
* Eine Ausschließlichkeitsvereinbarung ist nur mit einer ausdrücklich erforderlichen Begründung zulässig. Fehlt die Erforderlichkeit, gibt das Modell `nein`, bei offener Erforderlichkeit `offen`. Ob ohne Kündigungsklausel die Ausnahme ganz entfällt, ist eine Lesart (§ 8 Abs 2 „jedenfalls aufzunehmen“) und wird so ausgewiesen.
* Die Zehn-Jahres-Grenze des § 8 Abs 3 ist keine feste Grenze: Ab dem elften Jahr ist die Dauer zu überprüfen, deshalb ist sie dort `offen`.

## Annahmen

* Die EZB-Zinssätze sind Eingaben in Hundertstel Prozentpunkten (200 = 2 %); das Modell rechnet ohne Rundung, weil das Gesetz nicht rundet.
* Die Einnahmen und Kosten sind Eingaben in Cent; die Dauer des § 8 Abs 3 in Monaten.
* Kulturbestände (§ 8 Abs 2 letzter Satz) sind eine Eingabe: Für sie gibt `ausnahmeAusschliesslichkeit` `none` und verweist auf die Dauerregel des Abs 3.
* Die Kündigungsklausel gilt als Bedingung der Ausnahme (Lesart nach „jedenfalls“).

## Nicht modelliert

* § 6 Abs 1 und 2 (unentgeltliche Bereitstellung, Grenzkosten als Obergrenze): eine Rechenart ohne Zahl.
* § 6 Abs 2 Z 3 und Abs 4 (Bibliotheken, Museen, Archive): dieselbe Einnahmengrenze mit Rechteklärung und Bewahrung als Kosten; nicht gerechnet.
* § 6 Abs 2a (Mitteilung an die Landesregierung): Pflicht ohne Frist.
* § 5 Abs 2b (Ankündigung der Einstellung dynamischer Daten „zwei Monate im Vorhinein“): rückwärts gerechnete Monatsfrist, nicht gerechnet (rückwärts gilt: zwischen gleichem Tag und Monatsende `offen`, nie `nein`).
* § 7 (Bedingungen, Standardlizenzen): Wertungen ohne Zahl oder Frist.
* § 8 Abs 4 (Vereinbarungen ohne ausdrückliche Ausschließlichkeit, Veröffentlichung „spätestens zwei Monate vor ihrem beabsichtigten Inkrafttreten“, Überprüfung „mindestens alle drei Jahre“): rückwärts gerechnete Monatsfrist, nicht gerechnet.
* § 8 Abs 2 Satz 3 und Abs 3 Satz 2 (Überprüfung ab dem elften Jahr in Folgejahren, „alle sieben Jahre“): nur das erste Prüfjahr ist modelliert (`ueberpruefungImJahr`).
* § 12a Abs 3 (Befreiung öffentlicher Stellen mit Einnahmepflicht von hochwertigen Datensätzen für höchstens zwei Jahre): Zahl vorhanden, aber nicht modelliert, weil die Verordnung nach Abs 3 nicht im Modell steht.
* § 16 (Übergangsbestimmung zur Stammfassung): die Bestandsvereinbarungen bis 31. Dezember 2008; vorbei, ohne Rechtsfolge für heutige Verträge.
* § 16a erster Satz (Vereinbarungen am 17. Juli 2013 und die Ausnahmen des § 8 Abs 2 und 3): nur der Höchstendtag ist modelliert; ob eine Vereinbarung früher endet oder ausgenommen ist, sagt das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkDWG

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

-- Modultabelle: § 3 Z 10, § 6 Abs 3, § 8 Abs 1 bis 3, § 16a Stmk. Dokumenten-Weiterverwendungsgesetz | `gewinnspanneZulaessig`, `einnahmenObergrenze`, `ausnahme_ohne_erforderlichkeit_stmk`, `kulturdigitalisierungImAllgemeinen`

/-- § 3 Z 10: Die angemessene Gewinnspanne liegt höchstens fünf Prozentpunkte über dem von der Europäischen Zentralbank festgesetzten Zinssatz.
    Beide Zahlen in Hundertstel Prozentpunkten (200 = 2 %). -/
def gewinnspanneZulaessig (ezbZins gewinnspanne : Nat) : Bool := decide (gewinnspanne ≤ ezbZins + 500)

/-- § 6 Abs 3 Satz 3 (für Stellen mit Einnahmepflicht): Die Gesamteinnahmen dürfen die Kosten zuzüglich der Gewinnspanne nicht übersteigen.
    `gewinnspanne` ist der angesetzte Prozentsatz der Kosten, in Hundertstel; ohne Rundung. Ob der Satz selbst zulässig ist, prüft
    `gewinnspanneZulaessig` getrennt. Beträge in Cent. -/
def einnahmenObergrenze (kostenCent einnahmenCent gewinnspanne : Nat) : Bool :=
  decide (einnahmenCent * 10000 ≤ kostenCent * (10000 + gewinnspanne))

/-- Geltungsbeginn (§ 18 Abs 3 Stmk.: 29. Jänner 2022): vor diesem Tag keine Antwort (`none`). -/
def gewinnspanneZulaessigAb (datum : Tag) (ezbZins gewinnspanne : Nat) : Option Bool :=
  let stichtag := tagNr 2022 1 29
  if stichtag ≤ datum then some (gewinnspanneZulaessig ezbZins gewinnspanne) else none

/-- § 8 Abs 2: Ein ausschließliches Recht ist nur zulässig, wenn es erforderlich ist, um einen Dienst im öffentlichen Interesse bereitzustellen,
    und die Vereinbarung ein Kündigungsrecht enthält (Lesart: „jedenfalls“ als Bedingung). Beides muss feststehen; ist eines verneint, gibt es
    keine Ausnahme. Bei Kulturbeständen (§ 8 Abs 2 letzter Satz) gilt Abs 3: dann `none`. -/
def ausnahmeAusschliesslichkeit (kulturbestand : Bool) (erforderlich kuendigungsrecht : Wertung) : Option Wertung :=
  if kulturbestand then none else some (Wertung.und erforderlich kuendigungsrecht)

/-- § 8 Abs 3 Satz 1: Für die Digitalisierung von Kulturbeständen darf ein ausschließliches Recht „im Allgemeinen“ höchstens zehn Jahre gewährt
    werden; `dauerMonate` ist die Dauer in Monaten. Mehr ist nicht ausgeschlossen, sondern nach Satz 2 zu überprüfen, deshalb `offen`. -/
def kulturdigitalisierungImAllgemeinen (dauerMonate : Nat) : Wertung :=
  if dauerMonate ≤ 120 then .ja else .offen

/-- § 8 Abs 3 Satz 2: Wird das Recht für mehr als zehn Jahre gewährt, ist die Dauer im elften Jahr zu überprüfen (nur dieses erste Prüfjahr;
    die Folgejahre sind nicht modelliert). -/
def ueberpruefungImJahr (dauerMonate : Nat) : Option Nat :=
  if 120 < dauerMonate then some 11 else none

/-- § 16a: Am 17. Juli 2013 bestehende Ausschließlichkeitsvereinbarungen gelten spätestens mit Ablauf des 18. Juli 2043 als aufgelöst.
    Wahr, wenn der Tag `t` nach diesem Höchstendtag liegt; früher endende oder ausgenommene Vereinbarungen sind nicht erfasst. -/
def altvereinbarungHoechstendeUeberschritten (t : Tag) : Bool := decide (tagNr 2043 7 18 < t)

/-! ## Beispiele und Sätze -/

/-- Grenze der Gewinnspanne: bei 2 Prozent Zinssatz sind 7 Prozent zulässig, 7,01 Prozent nicht mehr. -/
example : gewinnspanneZulaessig 200 700 = true ∧ gewinnspanneZulaessig 200 701 = false := by
  decide

/-- Grenze der Einnahmen (Kosten 1.000 Euro, Gewinnspanne 7 Prozent): 1.070 Euro sind zulässig, 1.070,01 Euro nicht. -/
example : einnahmenObergrenze 100000 107000 700 = true ∧ einnahmenObergrenze 100000 107001 700 = false := by
  decide

/-- Die Einnahmen werden getrennt von der Spanne geprüft: Einnahmen gleich Kosten sind auch bei einer (unzulässigen) Spanne von 7,01 Prozent nicht zu hoch. -/
example : einnahmenObergrenze 100000 100000 701 = true ∧ gewinnspanneZulaessig 200 701 = false := by
  decide

/-- Geltungsbeginn: am 28. Jänner 2022 keine Antwort, am 29. Jänner 2022 die Grenze. -/
example :
    gewinnspanneZulaessigAb (tagNr 2022 1 28) 200 700 = none ∧
    gewinnspanneZulaessigAb (tagNr 2022 1 29) 200 701 = some false := by
  decide

/-- Ein Satz: Ohne erforderliche Ausnahme gibt es kein ausschließliches Recht, auch nicht mit Kündigungsrecht (außerhalb der Kulturbestände). -/
theorem ausnahme_ohne_erforderlichkeit_stmk (k : Wertung) : ausnahmeAusschliesslichkeit false .nein k = some .nein := by
  cases k <;> rfl

/-- Beispiel: Erforderlich und mit Kündigungsrecht ist die Ausnahme `ja`; fehlt die Erforderlichkeit noch, bleibt sie `offen`; Kulturbestände
    sind nicht hier geregelt (`none`). -/
example :
    ausnahmeAusschliesslichkeit false .ja .ja = some .ja ∧ ausnahmeAusschliesslichkeit false .offen .ja = some .offen ∧
    ausnahmeAusschliesslichkeit true .ja .ja = none := by
  decide

/-- Grenze der Dauer (Kulturbestände): zehn Jahre (120 Monate) sind im Allgemeinen zulässig, 121 Monate nicht mehr im Allgemeinen (offen);
    die Prüfung ist ab dem Monat danach im elften Jahr fällig. -/
example :
    kulturdigitalisierungImAllgemeinen 120 = .ja ∧ kulturdigitalisierungImAllgemeinen 121 = .offen ∧
    ueberpruefungImJahr 120 = none ∧ ueberpruefungImJahr 121 = some 11 := by
  decide

/-- Grenze des Höchstendtags: am 18. Juli 2043 gilt die Vereinbarung noch, am 19. Juli 2043 ist sie über den Höchstendtag hinaus. -/
example :
    altvereinbarungHoechstendeUeberschritten (tagNr 2043 7 18) = false ∧
    altvereinbarungHoechstendeUeberschritten (tagNr 2043 7 19) = true := by
  decide

end AustrianLawLean.StmkDWG
