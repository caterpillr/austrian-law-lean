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
* § 6 Abs 1 (`LST40028894`): „Die Bereitstellung von Dokumenten zur Weiterverwendung hat grundsätzlich unentgeltlich zu erfolgen.“; Grenzkosten dürfen verlangt werden; „Forschungsdaten gemäß § 4 Abs. 2 sind jedenfalls unentgeltlich“.
* § 12a Abs 2 (`LST40028905`): hochwertige Datensätze müssen „vorbehaltlich des Abs. 3 kostenlos verfügbar sein“.
* § 16a (`LST40018727`): „spätestens jedoch mit Ablauf des 18. Juli 2043 als aufgelöst“.

Fassung: § 3 (`LST40028891`), § 6 (`LST40028894`), § 8 (`LST40028897`), § 12a (`LST40028905`), § 16a (`LST40018727`).

## Geltungsbeginn

Vorausgesetzt ist, dass das Dokument unter das Gesetz fällt (§§ 1 und 2); die Ausnahmen prüft das Modell nicht.

Modelliert sind § 3 Z 10, § 6 Abs 3 und § 8 Abs 1 bis 3 in der geltenden Fassung; § 3 Z 10, § 6 Abs 3 und § 8 Abs 2 und 3
gelten so seit 29. Jänner 2022 (§ 18 Abs 3 Stmk.: LGBl. Nr. 12/2022). Frühere Fassungen sind nicht geprüft. § 16a gilt seit
18. Juli 2015 (§ 18 Abs 2). Gelesen: §§ 16 und 16a, § 17, § 18. `gewinnspanneZulaessigAb` antwortet für die Zeit vor dem
29. Jänner 2022 mit `none`; die übrigen Funktionen rechnen nur das geltende Recht.

## Rechtsprechung

RIS-Suche am 30. Dezember 2026 (Volltext beim Vwgh ‚Dokumentenweiterverwendungsgesetz‘, beim Lvwg
‚Weiterverwendung von Dokumenten Steiermark‘): keine Entscheidung zu diesem Gesetz gefunden. Die ordentlichen Gerichte wurden
nicht abgefragt. Keine Rechtssätze eingebunden.

## Spannungen

Keine.

## Befunde

* Die Gewinnspanne nach § 3 Z 10 ist höchstens fünf Prozentpunkte über dem EZB-Zinssatz. Der Zinssatz steht nicht im Gesetz, deshalb ist er eine Eingabe. Die Obergrenze der Einnahmen (§ 6 Abs 3) rechnet höchstens mit dieser zulässigen Spanne, auch wenn eine höhere angesetzt ist.
* Eine Ausschließlichkeitsvereinbarung ist nur mit einer ausdrücklich erforderlichen Begründung zulässig. Fehlt die Erforderlichkeit, gibt das Modell `nein`, bei offener Erforderlichkeit `offen`.
* In die Vereinbarung ist ‚jedenfalls‘ ein besonderes Kündigungsrecht für den Fall aufzunehmen, dass der rechtfertigende Grund wegfällt (§ 8 Abs 2 Satz 3). Was ohne diese Bestimmung gilt, sagt das Gesetz nicht: `offen`.
* Die Zehn-Jahres-Grenze des § 8 Abs 3 ist keine feste Grenze: Ab dem elften Jahr ist die Dauer zu überprüfen, deshalb ist sie dort `offen`.

## Annahmen

* Der EZB-Zinssatz ist eine Eingabe in Hundertstel Prozentpunkten (200 = 2 %, auch negativ); welcher Zinssatz der EZB gemeint ist, sagt § 3 Z 10 nicht. Das Modell rechnet ohne Rundung.
* Die Einnahmen und Kosten sind Eingaben in Cent; die Dauer des § 8 Abs 3 in Monaten.
* Kulturbestände (§ 8 Abs 2 letzter Satz) sind eine Eingabe: Für sie gibt `ausnahmeAusschliesslichkeit` `none` und verweist auf die Dauerregel des Abs 3.

## Nicht modelliert

* Welche Datensätze hochwertig sind, legt die Verordnung nach § 12a Abs 1 nach dem Durchführungsrechtsakt der Europäischen Kommission fest; ob eine Befreiung nach Abs 3 gilt (höchstens zwei Jahre, Verordnung), ist Eingabe. Beide Verordnungen stehen nicht im Modell.
* § 6 Abs 2 Z 3 und Abs 4 (Bibliotheken, Museen, Archive): dieselbe Einnahmengrenze mit Rechteklärung und Bewahrung als Kosten; nicht gerechnet.
* § 6 Abs 2a (Mitteilung an die Landesregierung): Pflicht ohne Frist.
* § 5 Abs 2b (Ankündigung der Einstellung dynamischer Daten „zwei Monate im Vorhinein“): rückwärts gerechnete Monatsfrist, nicht gerechnet (rückwärts gilt: zwischen gleichem Tag und Monatsende `offen`, nie `nein`).
* § 7 (Bedingungen, Standardlizenzen): Wertungen ohne Zahl oder Frist.
* § 8 Abs 4 (Vereinbarungen ohne ausdrückliche Ausschließlichkeit, Veröffentlichung „spätestens zwei Monate vor ihrem beabsichtigten Inkrafttreten“, Überprüfung „mindestens alle drei Jahre“): rückwärts gerechnete Monatsfrist, nicht gerechnet.
* § 8 Abs 2 Satz 2 (Prüfung mindestens alle drei Jahre), Sätze 4 und 5 (Veröffentlichung zwei Monate vor Inkrafttreten; Vereinbarungen nach dem 15. Juli 2019).
* § 8 Abs 3 Satz 2 (weitere Prüfungen „alle sieben Jahre“): nur das erste Prüfjahr ist modelliert (`ueberpruefungImJahr`).
* § 1 Abs 2 und § 2 (Ausnahmen vom Geltungsbereich).
* § 16 (Übergangsbestimmung zur Stammfassung): die Bestandsvereinbarungen bis 31. Dezember 2008; vorbei, ohne Rechtsfolge für heutige Verträge.
* § 16a erster Satz (Vereinbarungen am 17. Juli 2013 und die Ausnahmen des § 8 Abs 2 und 3): nur der Höchstendtag ist modelliert; ob eine Vereinbarung früher endet oder ausgenommen ist, sagt das Modell nicht.

Keine Rechtsauskunft. Siehe README.

## Stellen

@nicht-modelliert 20000057/p3/z1: Begriffsbestimmung.

## Stellen

@nicht-modelliert 20000057/p3/t1: Einleitungssatz der Begriffsbestimmungen.
@nicht-modelliert 20000057/p3/z1: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z2: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z3: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z4: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z5: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z6: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z7: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z8: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z9: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z11: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z12: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z13: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z14: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z15: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z16: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@nicht-modelliert 20000057/p3/z17: Begriffsbestimmung ohne Zahl; die Einordnung ist Eingabe.
@key 20000057/p3/z10
@key 20000057/p6/abs1
@key 20000057/p6/abs2
@nicht-modelliert 20000057/p6/abs2a: Mitteilungs- und Veröffentlichungspflicht ohne Frist.
@nicht-modelliert 20000057/p6/abs3/satz1: Ermittlung der Gesamteinnahmen nach objektiven Kriterien; Rechnungswesen der Stelle.
@nicht-modelliert 20000057/p6/abs3/satz2: Festlegung der Kriterien durch Rechtsvorschriften; keine Rechtsfolge für Antragsteller.
@key 20000057/p6/abs3/satz3
@nicht-modelliert 20000057/p6/abs3/satz4: Buchführungsgrundsätze; keine Zahl.
@nicht-modelliert 20000057/p6/abs4: Einnahmengrenze der Bibliotheken, Museen und Archive mit zusätzlichen Kosten; nicht gerechnet.
@nicht-modelliert 20000057/p6/abs5: Nichtdiskriminierung; Wertung ohne Zahl.
@key 20000057/p8/abs1
@key 20000057/p8/abs2/satz1
@nicht-modelliert 20000057/p8/abs2/satz2: Prüfung mindestens alle drei Jahre; Pflicht der Stelle.
@key 20000057/p8/abs2/satz3
@nicht-modelliert 20000057/p8/abs2/satz4-6: Veröffentlichung und Verweis auf Abs 3; rückwärts gerechnete Frist, nicht gerechnet.
@key 20000057/p8/abs3/satz1-2
@nicht-modelliert 20000057/p8/abs3/satz3-7: Inhalt und Transparenz der Digitalisierungsvereinbarungen; ohne eigene Zahl für das Ergebnis.
@nicht-modelliert 20000057/p8/abs4: Praktische Vorkehrungen ohne ausdrückliche Ausschließlichkeit; rückwärts gerechnete Fristen, nicht gerechnet.
@nicht-modelliert 20000057/p12a/abs1: Verordnungsermächtigung für die Liste der hochwertigen Datensätze; Eingabe.
@key 20000057/p12a/abs2/satz1
@key 20000057/p12a/abs2/z1
@nicht-modelliert 20000057/p12a/abs2/z2-4: Format, Schnittstelle und Massen-Download; technische Pflichten ohne Rechenfolge.
@nicht-modelliert 20000057/p12a/abs3: Befreiung durch Verordnung; Eingabe befreitNachAbs3.
@key 20000057/p16a/t1

-/

namespace AustrianLawLean.StmkDWG

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

-- Modultabelle: § 3 Z 10, § 6 Abs 1 bis 4, § 12a Abs 2, § 8 Abs 1 bis 3, § 16a Stmk. Dokumenten-Weiterverwendungsgesetz | `gewinnspanneZulaessig`, `einnahmenObergrenze`, `ausnahme_ohne_erforderlichkeit_stmk`, `kulturdigitalisierungImAllgemeinen`

/-- Was die öffentliche Stelle höchstens verlangen darf. -/
inductive Entgeltrahmen where
  /-- Es darf nichts verlangt werden. -/
  | unentgeltlich
  /-- Höchstens die Grenzkosten (§ 6 Abs 1 Satz 2). -/
  | hoechstensGrenzkosten
  /-- Gesamteinnahmen höchstens Kosten zuzüglich angemessener Gewinnspanne (§ 6 Abs 3 und 4). -/
  | kostenZuzueglichGewinnspanne
  deriving DecidableEq, Repr

/-- § 6 Abs 1 bis 4 mit § 12a Abs 2 und 3: Entgeltrahmen. `forschungsdaten`: Forschungsdaten nach § 4 Abs 2;
`hochwertig`: hochwertiger Datensatz; `befreitNachAbs3`: eine Befreiung nach § 12a Abs 3 gilt (nur für Stellen mit
Einnahmepflicht, `einnahmenpflicht`); `bibliothekMuseumArchiv`: Stelle nach § 6 Abs 2 Z 3.

@key 20000057/p6/abs1/satz1, 20000057/p6/abs1/satz2, 20000057/p6/abs1/satz3, 20000057/p12a/abs2/z1 -/
def entgeltrahmen (forschungsdaten hochwertig befreitNachAbs3 einnahmenpflicht bibliothekMuseumArchiv : Bool) : Entgeltrahmen :=
  if forschungsdaten || (hochwertig && !(befreitNachAbs3 && einnahmenpflicht)) then .unentgeltlich
  else if einnahmenpflicht || bibliothekMuseumArchiv then .kostenZuzueglichGewinnspanne
  else .hoechstensGrenzkosten

/-- § 3 Z 10: Die angemessene Gewinnspanne liegt höchstens fünf Prozentpunkte über dem von der Europäischen Zentralbank festgesetzten Zinssatz.
    Beide Zahlen in Hundertstel Prozentpunkten (200 = 2 %). -/
def gewinnspanneZulaessig (ezbZins : Int) (gewinnspanne : Nat) : Bool := decide ((gewinnspanne : Int) ≤ ezbZins + 500)

/-- § 6 Abs 3 Satz 3 mit § 3 Z 10 (für Stellen mit Einnahmepflicht): Die Gesamteinnahmen dürfen die Kosten zuzüglich einer angemessenen
    Gewinnspanne nicht übersteigen. Gerechnet wird mit der angesetzten Spanne, höchstens aber mit fünf Prozentpunkten über dem EZB-Zinssatz.
    Beträge in Cent, ohne Rundung. `kostenlosPflichtig`: hochwertiger Datensatz ohne Befreiung (§ 12a Abs 2 Z 1); dann
    darf gar nichts eingenommen werden. -/
def einnahmenObergrenze (kostenlosPflichtig : Bool) (ezbZins : Int) (kostenCent einnahmenCent gewinnspanne : Nat) : Bool :=
  if kostenlosPflichtig then einnahmenCent == 0
  else decide ((einnahmenCent : Int) * 10000 ≤ (kostenCent : Int) * (10000 + min (gewinnspanne : Int) (ezbZins + 500)))

/-- Geltungsbeginn (§ 18 Abs 3 Stmk.: 29. Jänner 2022): vor diesem Tag keine Antwort (`none`). -/
def gewinnspanneZulaessigAb (datum : Tag) (ezbZins : Int) (gewinnspanne : Nat) : Option Bool :=
  let stichtag := tagNr 2022 1 29
  if stichtag ≤ datum then some (gewinnspanneZulaessig ezbZins gewinnspanne) else none

/-- § 8 Abs 2: Ein ausschließliches Recht ist nur zulässig, wenn es erforderlich ist, um einen Dienst im öffentlichen Interesse bereitzustellen
    (Satz 1); in die Vereinbarung ist ein besonderes Kündigungsrecht aufzunehmen (Satz 3, `kuendigungsklausel`). Fehlt die Erforderlichkeit,
    `nein`. Fehlt nur die Klausel, `offen`, weil das Gesetz dafür keine Rechtsfolge nennt. Bei Kulturbeständen (letzter Satz) gilt Abs 3:
    dann `none`. -/
def ausnahmeAusschliesslichkeit (kulturbestand : Bool) (erforderlich kuendigungsklausel : Wertung) : Option Wertung :=
  if kulturbestand then none
  else some (Wertung.und erforderlich (match kuendigungsklausel with | .nein => .offen | w => w))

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

/-- Grenze der Einnahmen (Kosten 1.000 Euro, Gewinnspanne 7 Prozent, Zinssatz 2 Prozent): 1.070 Euro sind zulässig, 1.070,01 Euro nicht. -/
example : einnahmenObergrenze false 200 100000 107000 700 = true ∧ einnahmenObergrenze false 200 100000 107001 700 = false := by
  decide

/-- Eine höher angesetzte Spanne hilft nicht: Auch mit 10 Prozent sind bei 2 Prozent Zinssatz höchstens 1.070 Euro zulässig. -/
example : einnahmenObergrenze false 200 100000 110000 1000 = false ∧ gewinnspanneZulaessig 200 1000 = false := by
  decide

/-- Hochwertige Datensätze: ohne Befreiung nichts, auch nicht innerhalb der Kostengrenze. -/
example : einnahmenObergrenze true 200 100000 1 700 = false ∧ einnahmenObergrenze true 200 100000 0 700 = true := by
  decide

/-- Entgeltrahmen: Regelfall Grenzkosten; Forschungsdaten und hochwertige Daten unentgeltlich; die Befreiung wirkt nur bei
Einnahmepflicht; Stellen mit Einnahmepflicht und Bibliotheken rechnen Kosten mit Gewinnspanne. -/
example :
    entgeltrahmen false false false false false = .hoechstensGrenzkosten ∧
    entgeltrahmen true false false true true = .unentgeltlich ∧
    entgeltrahmen false true false true false = .unentgeltlich ∧
    entgeltrahmen false true true false false = .unentgeltlich ∧
    entgeltrahmen false true true true false = .kostenZuzueglichGewinnspanne ∧
    entgeltrahmen false false false true false = .kostenZuzueglichGewinnspanne ∧
    entgeltrahmen false false false false true = .kostenZuzueglichGewinnspanne := by
  decide

/-- Geltungsbeginn: am 28. Jänner 2022 keine Antwort, am 29. Jänner 2022 die Grenze. -/
example :
    gewinnspanneZulaessigAb (tagNr 2022 1 28) 200 700 = none ∧
    gewinnspanneZulaessigAb (tagNr 2022 1 29) 200 701 = some false := by
  decide

/-- Ein Satz: Ohne erforderliche Ausnahme gibt es kein ausschließliches Recht, auch nicht mit Kündigungsrecht (außerhalb der Kulturbestände). -/
theorem ausnahme_ohne_erforderlichkeit_stmk (k : Wertung) : ausnahmeAusschliesslichkeit false .nein k = some .nein := by
  cases k <;> rfl

/-- Ohne die Kündigungsklausel bleibt eine erforderliche Ausnahme `offen`. -/
theorem ausnahme_ohne_klausel_offen : ausnahmeAusschliesslichkeit false .ja .nein = some .offen := rfl

/-- Beispiel: Erforderlich und mit Kündigungsklausel ist die Ausnahme `ja`; fehlt die Erforderlichkeit noch, bleibt sie `offen`; Kulturbestände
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

/-- Grenzen: genau Kosten plus Spanne (hier 5 %) sind erlaubt, ein Cent mehr nicht; am 28. Jänner 2022 keine Antwort. -/
example : einnahmenObergrenze false 0 10000 10500 500 = true ∧ einnahmenObergrenze false 0 10000 10501 500 = false ∧
    gewinnspanneZulaessigAb (tagNr 2022 1 28) 0 100 = none ∧
    gewinnspanneZulaessigAb (tagNr 2022 1 29) 0 100 = some true ∧
    einnahmenObergrenze false 0 10000 10501 600 = false := by decide +kernel

end AustrianLawLean.StmkDWG
