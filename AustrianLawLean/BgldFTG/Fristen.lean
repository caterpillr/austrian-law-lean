import AustrianLawLean.Foerdertransparenz.Fristen

/-!
# Burgenländisches Förderungstransparenzgesetz (Gesetzesnummer 20001529): Leistungsmitteilung, Vollständigkeit und Löschung

Fassung: Gesetzesnummer 20001529, RIS, in Kraft seit 28. August 2025, Text in Kraft am 2. Januar 2027. Dokumentnummern: § 2 (`LBG40028262`),
§ 9 (`LBG40028269`), § 10 (`LBG40028270`), § 12 (`LBG40028272`), § 14 (`LBG40028274`). Der Text ist vollständig gelesen.

Wortlaut, auf den sich die Sätze stützen:
* § 10 Abs 1 Satz 2: „unverzüglich oder, wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen ab der Gewährung bzw. ab Aus- oder
  Rückzahlung der Förderung“.
* § 9 Abs 3 und § 10 Abs 4: „bis spätestens 1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“.
* § 12 Abs 8: „spätestens zehn Jahre nach der Beendigung der vollständigen Abwicklung der Förderung zu löschen“.
* § 14 Abs 1: „Dieses Landesgesetz tritt am 28. August 2025 in Kraft.“
* § 14 Abs 2: Leistungsmitteilungen nach § 2 Abs 5 Z 1 und 2 „durch Landesorgane“ „jedenfalls ab 28. Februar 2026“, nach § 2 Abs 5 Z 3 „jedenfalls ab 28. August 2026“.

## Geltungsbeginn

In Kraft seit 28. August 2025 (§ 14 Abs 1). Die Pflichten zu Leistungsmitteilungen gelten nach § 14 Abs 2 „jedenfalls“ von 28. Februar 2026 (Landesorgane) bzw. 28. August 2026 (Z 3) an,
das heißt spätestens von da an. Was zwischen dem Inkrafttreten und diesen Tagen gilt, sagt der Text nicht.

## Annahmen

* **Ereignistag nicht mitgezählt** (wie im gemeinsamen Modul): die 14-Tage-Frist endet am Tag `ereignis + 14`.
* **Verschiebung offen** (gemeinsames Modul): Das Gesetz sagt nicht, ob ein Fristende auf einen freien Tag rückt. Fällt das Ende auf einen
  Samstag, Sonntag oder Feiertag, ist es zwischen beiden Tagen `offen`.
* **Gewährung oder Auszahlung (Lesart).** Die Meldung knüpft an die Gewährung „bzw. ab Aus- oder Rückzahlung“. Das Modell rechnet mit einem
  Ereignistag; fallen beide auseinander, ist das Ergebnis nur gesichert, wenn beide Tage dasselbe geben.
* **Unverzüglichkeit.** Die Eingabe `unverzueglich` sagt, ob die Mitteilung unverzüglich erfolgt ist. Ist sie nicht `ja`, bleibt eine Mitteilung
  innerhalb der 14 Tage `offen`. Die Unzumutbarkeit des unverzüglichen Meldens prüft das Modell nicht; eine verspätete Meldung ist nie rechtzeitig,
  auch nicht bei Unzumutbarkeit (14-Tage-Grenze).
* **Zeit zwischen Inkrafttreten und „jedenfalls“-Datum (Lesart).** Das Modell antwortet dort `offen`, weil „jedenfalls ab“ einen spätesten
  Zeitpunkt nennt, nicht den frühesten.
* **Vollständigkeit ab 2025 (Lesart).** Der Text nennt kein erstes Kalenderjahr. Das Modell verlangt die Erklärung für 2025 (das erste Jahr, in dem
  das Gesetz gilt) und nicht für frühere Jahre. Für 2025 ist sie `offen`, weil die Pflichten zu Leistungsmitteilungen erst mit den Tagen des § 14 Abs 2
  „jedenfalls“ beginnen und der Text nicht sagt, was 2025 gilt. Die Erklärung nach § 9 Abs 3 betrifft die Leistungsangebote und hat keine eigene
  Datierung im Text; die Zuordnung zum Jahr 2025 ist eine Lesart.
* **Ausnahme des § 12 Abs 8.** Nur „sofern keine rechtliche Verpflichtung dem entgegensteht“ geht als Eingabe `ausnahme` ein. Die selektive
  frühere Löschung (§ 12 Abs 4 Z 6) nimmt nur die selektiv gelöschten Daten aus; die übrigen bleiben nach zehn Jahren zu löschen.
* **Altfälle (offen).** § 14 enthält keine Übergangsregel dazu, ob § 12 Abs 8 auch Abwicklungen erfasst, die vor dem
  Inkrafttreten (28. August 2025) beendet waren. Das Modell antwortet dort `offen`.
* **Löschung nach Jahren:** wie im gemeinsamen Modul; am Jahrestag, der auf einen freien Tag fällt, ist die Pflicht `offen`.

## Rechtsprechung

Suche im RIS nach dem Titel ‚Burgenländisches Förderungstransparenzgesetz‘ (Vwgh, Lvwg, Vfgh) ohne Treffer. Eine Suche je Bestimmung ist nicht
erfolgt. Zu diesem Gesetz gibt es im Modell deshalb keine Entscheidung.

## Befunde

* Die Leistungsmitteilung ist in Burgenland spätestens ab 28. Februar 2026 (Landesorgane) bzw. ab 28. August 2026 (vom Land verschiedene
  Rechtsträger) zu erfüllen (`jedenfalls ab`). Zwischen Inkrafttreten und diesem Tag stellt das Modell „offen“ fest, nicht „nein“.
* Die Frist des § 10 Abs 1 Satz 2 endet spätestens am 14. Tag; sie gilt auch dann, wenn das unverzügliche Melden unzumutbar ist.
  Eine Mitteilung innerhalb der Frist ist nur „ja“ bei der Eingabe `unverzueglich`.

## Spannungen

Keine belegten Spannungen.

## Nicht modelliert

* § 2 Abs 1 bis 4 und Abs 6 (Förderungsarten in der Reihenfolge der Aufzählung, öffentliche Mittel, fremdübliche Gegenleistung, Ausnahmen wie
  Gesellschafterzuschüsse oder Sachleistungen): Begriffe; Zuordnung und Ausnahme sind Eingaben (`ausgenommen`).
* § 3 bis § 8 (Leistungsempfänger, Leistungsverpflichtete, leistungsdefinierende, leistende und abfrageberechtigte Stellen; Verpflichtung des
  Landes bei vom Land verschiedenen Rechtsträgern): Zuständigkeit und Begriffe, keine Frist.
* § 9 Abs 1 und 2 (Abfrage vor Erlass eines Programms; Erfassung der Leistungsangebote „ehestmöglich“): Pflicht ohne Tagesfrist.
* § 10 Abs 2 (Inhalt der Mitteilung nach § 25 TDBG 2012) und Abs 1 Satz 3 (Verantwortungsbereich): Verfahren, keine Frist.
* § 10 Abs 1 Satz 1 (Ausnahme der Daten aus dem Dachverband): als Eingabe `ausgenommen` erfasst, nicht gerechnet.
* § 12 Abs 8, Halbsatz zur selektiven Löschung: nur die selektiv gelöschten Daten betreffend; nicht gerechnet.
* § 12 Abs 2 Z 5 und Abs 3 begrenzen die Speicherung schon früher (erforderliches Ausmaß, „soweit und solange“): keine Tagesfrist,
  nicht gerechnet. Ein `nein` von `loeschungNachAbwicklungBgld` heißt nur, dass die Höchstfrist nicht abgelaufen ist.
* § 10 Abs 3 (Richtigstellung „bis zum Ablauf des Monats“): welcher Monat gemeint ist, ist nicht gerechnet; offen.
* § 11 (Transparenzportalabfrage „spätestens vor Gewährung“): Pflicht ohne Tagesfrist.
* § 12 Abs 1 bis 7 und 9 (Datenkategorien, besondere Kategorien, Schutzmaßnahmen, Zwecke, Eintragung im Ergänzungsregister): keine Frist.
* § 13 (Verweise auf Bundesrecht in bestimmter Fassung): keine Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 9, 10, 12, 14 Bgld FTG (Förderungstransparenz) | `zeitlichePflichtBgld`, `mitteilungRechtzeitigBgld`, `vollstaendigkeitBgld`, `loeschungNachAbwicklungBgld`

namespace AustrianLawLean.BgldFTG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Foerdertransparenz.Fristen

/-- Die Arten des § 2 Abs 5 (Geltungsbereich des Gesetzes).

@key 20001529/p2/abs5 -/
inductive Geltungsbereich where
  /-- § 2 Abs 5 Z 1: Förderungen im Bereich der Privatwirtschaftsverwaltung des Landes im Namen des Landes. -/
  | privatwirtschaft
  /-- § 2 Abs 5 Z 2: Förderungen im Bereich der landesgesetzlich bestimmten Hoheitsverwaltung. -/
  | hoheitlich
  /-- § 2 Abs 5 Z 3: Förderungen mit Landesmitteln, abgewickelt von vom Land verschiedenen Rechtsträgern unter der Kontrolle des Rechnungshofes. -/
  | rechnungshofRechtstraeger
  deriving DecidableEq, Repr

/-- Inkrafttreten (§ 14 Abs 1).

@key 20001529/p14/abs1 -/
def inKrafttretenBgld : Datum := ⟨2025, 8, 28⟩

/-- Spätester Beginn der Pflicht einer Landesstelle nach § 14 Abs 2 („jedenfalls ab“): Landesorgane und vom Land verschiedene Rechtsträger. -/
def spaetFrist (g : Geltungsbereich) : Datum :=
  match g with
  | .rechnungshofRechtstraeger => ⟨2026, 8, 28⟩
  | _ => ⟨2026, 2, 28⟩

/-- Zeitlicher Teil der Pflicht zur Leistungsmitteilung. `landesorgan` ist die Eingabe, ob die leistende Stelle ein Landesorgan ist (§ 14 Abs 2
    nennt nur die Landesorgane für Z 1 und 2). Vor dem Inkrafttreten `nein`. Für den vom Land verschiedenen Rechtsträger (Z 3) und für ein
    Landesorgan (Z 1 und 2) `offen` bis zum spätesten Beginn (Annahme oben), danach `ja`. Für Z 1 und 2 ohne Landesorgan nennt der Text keinen
    Tag: `offen` (nicht `nein`).

@key 20001529/p14/abs2 -/
def zeitlichePflichtBgld (g : Geltungsbereich) (t : Datum) (landesorgan : Wertung) : Wertung :=
  if t.jahr < 2025 then .nein
  else if t.toTag < inKrafttretenBgld.toTag then .nein
  else match g, landesorgan with
    | .rechnungshofRechtstraeger, _ => if t.toTag < (spaetFrist g).toTag then .offen else .ja
    | _, .ja => if t.toTag < (spaetFrist g).toTag then .offen else .ja
    | _, _ => .offen

/-- Pflicht zur Leistungsmitteilung nach § 10 Abs 1 Satz 1: der zeitliche Teil und keine Ausnahme `ausgenommen`. Ausgenommen sind
    Entschädigungen (§ 2 Abs 1 Z 6), Zahlungen, deren Daten nach § 23 Abs 1 Z 3 TDBG 2012 übermittelt werden oder aus Datenbanken des
    Dachverbands der Sozialversicherungsträger abgefragt werden können, und die Ausnahmen des § 2 Abs 6 (Eingabe).

@key 20001529/p10/abs1/satz1 -/
def leistungsmitteilungPflichtBgld (g : Geltungsbereich) (t : Datum) (landesorgan ausgenommen : Wertung) : Wertung :=
  Wertung.und (zeitlichePflichtBgld g t landesorgan) (Wertung.nicht ausgenommen)

/-- Rechtzeitigkeit der Leistungsmitteilung nach § 10 Abs 1 Satz 2: `none`, wenn keine Pflicht besteht; `offen`, wenn die Pflicht offen ist;
    sonst die Rechtzeitigkeit des gemeinsamen Moduls (14 Tage ab dem Ereignis, Verschiebung offen).

@key 20001529/p10/abs1/satz2 -/
def mitteilungRechtzeitigBgld (g : Geltungsbereich) (ereignis meldung : Datum) (landesorgan ausgenommen unverzueglich : Wertung) :
    Option Wertung :=
  match leistungsmitteilungPflichtBgld g ereignis landesorgan ausgenommen with
  | .nein => none
  | .offen => some .offen
  | .ja => some (mitteilungRechtzeitig ereignis meldung unverzueglich)

/-- Vollständigkeitserklärung für das Kalenderjahr `jahr` (§ 9 Abs 3 für die Leistungsangebote, § 10 Abs 4 für die Mitteilungen): „bis spätestens
    1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“. Nach § 9 Abs 3 sind fehlende
    Leistungsangebote außerdem anzuführen und zu begründen. Für Jahre vor 2025 `none` (Annahme oben). Für 2025 `offen`
    (Annahme oben). Das Jahr ist eine Kalenderzahl, keine Frist in Jahren.

@key 20001529/p9/abs3
@key 20001529/p10/abs4 -/
def vollstaendigkeitBgld (jahr : Nat) : Option (Wertung × Ende) :=
  if jahr < 2025 then none
  else if jahr = 2025 then some (.offen, vollstaendigkeitEnde jahr)
  else some (.ja, vollstaendigkeitEnde jahr)

/-- Löschung personenbezogener Daten nach § 12 Abs 8: zehn Jahre nach der Beendigung der vollständigen Abwicklung. `ausnahme` ist nur die
    rechtliche Verpflichtung, die dem Löschen entgegensteht (Eingabe). Die selektive frühere Löschung nach § 12 Abs 4 Z 6 betrifft nur die
    selektiv gelöschten Daten und nimmt die Pflicht für die übrigen nicht auf; sie ist deshalb keine Ausnahme dieses Satzes.
    `nein` heißt nur, dass die Höchstfrist nicht abgelaufen ist; eine frühere Löschung kann geboten sein. Für Abwicklungen, die
    vor dem Inkrafttreten beendet waren, `offen`.

@key 20001529/p12/abs8 -/
def loeschungNachAbwicklungBgld (beendet heute : Datum) (ausnahme : Wertung) : Wertung :=
  if beendet.jahr < 2025 then .offen
  else if beendet.toTag < inKrafttretenBgld.toTag then .offen
  else loeschpflichtFaellig beendet heute 10 ausnahme

/-! ## Beispiele und Gegenbeispiele -/

/-- Vor dem Inkrafttreten (28. August 2025) nichts; danach bis zum 27. Februar 2026 offen, vom 28. Februar 2026 an für Landesorgane verpflichtend. -/
example : zeitlichePflichtBgld .privatwirtschaft ⟨2025, 8, 27⟩ .ja = .nein := by decide +kernel
example : zeitlichePflichtBgld .privatwirtschaft ⟨2025, 8, 28⟩ .ja = .offen := by decide +kernel
example : zeitlichePflichtBgld .hoheitlich ⟨2026, 2, 27⟩ .ja = .offen := by decide +kernel
example : zeitlichePflichtBgld .hoheitlich ⟨2026, 2, 28⟩ .ja = .ja := by decide +kernel

/-- Ohne Landesorgan nennt der Text für Z 1 und 2 keinen Tag: auch nach dem 28. Februar 2026 bleibt die Pflicht `offen`, nicht `nein`. -/
example : zeitlichePflichtBgld .hoheitlich ⟨2026, 3, 2⟩ .nein = .offen := by decide +kernel

/-- Für Z 3 gilt der spätere Tag: am 27. August 2026 noch offen, am 28. August 2026 verpflichtend. -/
example : zeitlichePflichtBgld .rechnungshofRechtstraeger ⟨2026, 8, 27⟩ .nein = .offen := by decide +kernel
example : zeitlichePflichtBgld .rechnungshofRechtstraeger ⟨2026, 8, 28⟩ .nein = .ja := by decide +kernel

/-- Eine Mitteilung am 16. März 2026 (Montag) zu einer Gewährung am 2. März 2026 ist rechtzeitig, am 17. März verspätet; eine Entschädigung
    ist nicht meldepflichtig. -/
example : mitteilungRechtzeitigBgld .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .ja .nein .ja = some .ja := by decide +kernel
example : mitteilungRechtzeitigBgld .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .ja .nein .ja = some .nein := by decide +kernel
example : mitteilungRechtzeitigBgld .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .ja .ja .ja = none := by decide +kernel
example : mitteilungRechtzeitigBgld .privatwirtschaft ⟨2025, 9, 1⟩ ⟨2025, 9, 15⟩ .ja .nein .ja = some .offen := by decide +kernel

/-- Die Erklärung für 2025 ist am 1. März 2026, einem Sonntag, fällig: das Ende liegt zwischen diesem Tag und dem 2. März 2026. Für 2024 gibt es
    keine Erklärung nach diesem Gesetz; für 2026 steht das Ende am 1. März 2027 (Montag) fest. -/
example : vollstaendigkeitBgld 2025 = some (.offen, Ende.offen (AVG.Fristen.tagNr 2026 3 1) (AVG.Fristen.tagNr 2026 3 2)) := by decide +kernel
example : vollstaendigkeitBgld 2024 = none := by decide +kernel
example : vollstaendigkeitBgld 2026 = some (.ja, Ende.am (AVG.Fristen.tagNr 2027 3 1)) := by decide +kernel

/-- Zehn Jahre nach dem 1. Juni 2026 ist der 1. Juni 2036, ein Sonntag vor Pfingstmontag: bis 31. Mai nicht fällig, am 3. Juni offen,
    am 4. Juni fällig. Eine Abwicklung aus 2016 bleibt offen. -/
example : loeschungNachAbwicklungBgld ⟨2026, 6, 1⟩ ⟨2036, 5, 31⟩ .nein = .nein := by decide +kernel
example : loeschungNachAbwicklungBgld ⟨2026, 6, 1⟩ ⟨2036, 6, 3⟩ .nein = .offen := by decide +kernel
example : loeschungNachAbwicklungBgld ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ .nein = .ja := by decide +kernel
example : loeschungNachAbwicklungBgld ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ .ja = .nein := by decide +kernel
example : loeschungNachAbwicklungBgld ⟨2016, 6, 1⟩ ⟨2030, 1, 1⟩ .nein = .offen := by decide +kernel

/-! ## Zuordnung der übrigen Stellen

@nicht-modelliert 20001529/p2/abs1: Förderungsarten (Mitgliedsbeiträge bis Zahlungen an Intermediäre); Begriffe, die Zuordnung ist Eingabe.
@nicht-modelliert 20001529/p2/abs2: Zuordnung in der Reihenfolge der Aufzählung; Begriff, keine Frist.
@nicht-modelliert 20001529/p2/abs3: öffentliche Mittel nach § 3 TDBG 2012; Begriff.
@nicht-modelliert 20001529/p2/abs4: fremdübliche Gegenleistung; Begriff.
@nicht-modelliert 20001529/p2/abs6: Ausnahmen vom Begriff der Förderung; als Eingabe `ausgenommen` zusammengefasst.
@nicht-modelliert 20001529/p3: Leistungsempfänger; Begriff.
@nicht-modelliert 20001529/p4: Leistungsverpflichtete; Begriff.
@nicht-modelliert 20001529/p5: leistungsdefinierende Stelle; Zuständigkeit.
@nicht-modelliert 20001529/p6: leistende Stelle; Zuständigkeit.
@nicht-modelliert 20001529/p7: abfrageberechtigte Stellen; Zuständigkeit.
@nicht-modelliert 20001529/p8: vom Land verschiedene Rechtsträger; Geltungsbereich (§ 2 Abs 5 Z 3) und Überwachungspflicht des Landes ohne Frist.
@nicht-modelliert 20001529/p9/abs1: Abfrage der Leistungsangebote vor Erlass eines Programms; keine Tagesfrist.
@nicht-modelliert 20001529/p9/abs2: Erfassung „ehestmöglich“; keine Tagesfrist.
@nicht-modelliert 20001529/p10/abs1/satz3: Verantwortungsbereich der leistenden Stelle („ungeachtet des § 12 TDBG 2012“); Zuständigkeit.
@nicht-modelliert 20001529/p10/abs2: Inhalt der Mitteilung nach § 25 TDBG 2012; Verfahren.
@nicht-modelliert 20001529/p10/abs3: Richtigstellung „bis zum Ablauf des Monats“; welcher Monat gemeint ist, ist nicht gerechnet.
@nicht-modelliert 20001529/p11: Transparenzportalabfrage „spätestens vor Gewährung“; keine Tagesfrist.
@nicht-modelliert 20001529/p12/abs1: Datenkategorien der Abwicklung; keine Frist.
@nicht-modelliert 20001529/p12/abs2: besondere Kategorien personenbezogener Daten; keine Frist.
@nicht-modelliert 20001529/p12/abs3: strafbare Handlungen als Daten; keine Frist.
@nicht-modelliert 20001529/p12/abs4: Schutzmaßnahmen; keine Frist.
@nicht-modelliert 20001529/p12/abs5: Übermittlung an das Finanzministerium für die Transparenzportalabfrage; keine Frist.
@nicht-modelliert 20001529/p12/abs6: Melderegister; keine Frist.
@nicht-modelliert 20001529/p12/abs7: Verarbeitungszwecke; keine Frist.
@nicht-modelliert 20001529/p12/abs9: Ergänzungsregister; keine Frist.
@nicht-modelliert 20001529/p13: Verweise auf Bundesrecht; keine Frist.
-/

end AustrianLawLean.BgldFTG.Fristen
