import AustrianLawLean.StbG.Verleihung
import AustrianLawLean.StbG.Lebensunterhalt
import AustrianLawLean.StbG.Verlust

/-!
# Fall 7.1: Der Weg zur Staatsbürgerschaft

## Sachverhalt

Dilara, Staatsangehörige eines Drittstaats, kam am 1. Jänner 2016 nach Österreich und hat seither
einen Aufenthaltstitel; niedergelassen (§ 2 Abs 2 NAG) ist sie seit dem ersten Tag. Bis zum 4.
Dezember 2026 sind das 131 volle Monate. In den letzten 120 Monaten (der geforderten Frist) war sie
zusammen 14 Monate im Ausland (Besuche bei der Familie und acht Monate Pflege ihrer Mutter). Sie arbeitet in Teilzeit: In den
letzten zwölf Monaten vor dem Antrag verdiente sie 2 100 Euro monatlich, davor 1 900 Euro. Miete
(820 Euro) und eine Kreditrate (130 Euro) belasten sie regelmäßig mit 950 Euro. Sie ist gesund und hat nie
Sozialhilfe bezogen; Kinderbetreuungsgeld hat sie nicht bezogen. Sie hat ein
Deutschzeugnis und die Staatsbürgerschaftsprüfung der Landesregierung bestanden; Vorstrafen und
andere Hindernisse gibt es nicht, und sie hat ihre frühere Staatsangehörigkeit aufgegeben.

Kann Dilara eingebürgert werden? Was ändert sich, wenn sie in diesen 120 Monaten 26 statt 14 Monate im Ausland war, wenn
sie im Lebensunterhaltszeitraum ein Jahr nur Arbeitslosengeld hatte, wenn sie die Prüfung nicht
bestanden hat, wenn sie seit fünf Jahren mit einem Staatsbürger verheiratet ist (und nur sechs
Jahre da ist) oder Deutsch auf B2 nachweist, wenn sie die alte Staatsangehörigkeit behält, und was
passiert, wenn sie als Staatsbürgerin später auf Antrag eine andere Staatsangehörigkeit annimmt?

## Was der Fall zeigt

Der Fall führt durch die Module `StbG/Verleihung.lean`, `StbG/Lebensunterhalt.lean` und
`StbG/Verlust.lean`.

* **Regulärer Weg:** 131 Monate rechtmäßiger Aufenthalt, 131 davon niedergelassen und 14 Monate Ausland
  innerhalb der geforderten 120 Monate (weniger als 20 v.H. von 120) erfüllen § 10 Abs 1 Z 1; mit Lebensunterhalt, Nachweisen und
  allgemeinen Voraussetzungen ist die Verleihung zulässig, aber kein Anspruch
  (`dilara_regulaer`). Der Lebensunterhalt reicht dabei nur, weil nach § 10 Abs 5 Satz 4 StbG von den 950 Euro
  Aufwendungen 386,43 Euro unberücksichtigt bleiben.
* **Auslandsaufenthalt über 20 v.H.:** Bei 26 Monaten Ausland innerhalb der 120 Monate (mehr als 24) wird der Fristenlauf
  unterbrochen (§ 15 Abs 1 Z 3); die Aufenthaltsvoraussetzung ist nicht erfüllt, das Ergebnis ist
  `fehlt .aufenthalt` (`dilara_zu_lange_im_ausland`).
* **Lebensunterhalt über 36 Monate:** Das Nettoeinkommen (Einkünfte abzüglich Miete und Kredit, wobei
  nach § 10 Abs 5 Satz 4 StbG einmalig der Wert der vollen freien Station, 2026 386,43 Euro,
  unberücksichtigt bleibt) muss im Durchschnitt dem Durchschnitt der Richtsätze der letzten drei Jahre
  entsprechen. Mit einem
  Jahr Arbeitslosengeld in diesem Zeitraum reicht es nicht; Dilara kann aber einen anderen
  36-Monats-Zeitraum der letzten sechs Jahre geltend machen (hier: die letzten sechs Monate und
  die 30 Monate vor dem Arbeitslosengeld), in dem es reicht, solange die letzten sechs Monate dabei
  sind (`dilara_lebensunterhalt`, `dilara_lebensunterhalt_luecke`). Der Betrag nach Satz 4 zählt: Mit
  650 Euro Aufwendungen (Fassung des Falls bis 11. 12. 2026) hätte auch der Zeitraum mit dem
  Arbeitslosengeld gereicht (`luecke_bei_650_euro`).
* **Deutschnachweis und Prüfung:** Ohne bestandene Prüfung und ohne Schulabschluss in Geschichte und
  Sozialkunde fehlen die Nachweise nach § 10a, auch wenn alles andere stimmt
  (`dilara_ohne_pruefung`).
* **Kürzere Fristen (§ 11a):** Als Ehegattin eines Staatsbürgers (fünf Jahre Ehe im gemeinsamen
  Haushalt) hat sie nach sechs Jahren einen Anspruch; derselbe Aufenthalt genügt für den regulären
  Weg nicht (`dilara_ehe`; der Lebensunterhalt ist dort als gesichert angenommen). Mit Deutsch auf B2
  gilt der Weg des § 11a Abs 6 Z 1, ohne den Nachweis nicht; das B2-Zeugnis ersetzt den
  Deutschnachweis nur auf diesem Weg, die Prüfung bleibt verlangt (`dilara_b2`).
* **Doppelte Staatsangehörigkeit:** Wer die Handlungen zum Ausscheiden aus dem bisherigen Staatsverband
  unterlässt, obwohl sie möglich und zumutbar sind, darf nicht eingebürgert werden (§ 10 Abs 3;
  `dilara_alte_staatsangehoerigkeit`).
* **Verlust:** Nimmt Dilara als Staatsbürgerin auf Antrag eine fremde Staatsangehörigkeit an,
  verliert sie die österreichische, wenn ihr die Beibehaltung nicht vorher bewilligt wurde
  (`dilara_verlust`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: StbG 1985 § 10 (`NOR40278073`), § 10a (`NOR40193317`), § 11 (`NOR40112630`), § 11a
(`NOR40278074`), § 12 (`NOR40205575`), § 15 (`NOR40278075`), § 27 (`NOR40205578`); ASVG § 293
(`NOR40270820`, Richtsätze, in `StbG/Lebensunterhalt.lean`). Rechtsprechung: VwGH Ro 2025/01/0003
(Aufenthaltsfristen, Anwesenheit vier Fünftel), Ra 2025/01/0217 und Ra 2025/01/0244 (Verlust).

## Nicht modelliert

* Die genaue Fristberechnung (Tage, Monate, Zeitpunkt der Entscheidung), die Neuberechnung der Frist
  nach einer Unterbrechung (Aufrufer liefert die Monate seit der letzten rechtmäßigen Einreise) und
  die Frage, ob der Fremde „niedergelassen“ war.
* Die Abwägung des Gesamtverhaltens nach § 11, die Beibehaltung (§ 28), Gebühren, Verfahren und die
  Staatsbürgerschaftsprüfung selbst. Lebensunterhalt: Der Fall verwendet den Richtsatz für
  Alleinstehende und den Wert der freien Station 2026 für alle Monate (Lesart, siehe
  `StbG/Lebensunterhalt.lean`, Annahmen 2 und 5). Beim Ehegatten
  im gemeinsamen Haushalt gilt der Richtsatz für Ehepaare (§ 293 Abs 1 lit a sublit aa ASVG) und es
  kommt auf die Einkünfte beider an; das ist nicht modelliert, `dilara_ehe` setzt den Lebensunterhalt
  deshalb als gesichert voraus.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Einbuergerung

open StbG.Verleihung StbG.Lebensunterhalt

/-- Dilara: kein Ehegatte, nicht durch Entziehung Fremde geworden, sonst keine Besonderheiten. -/
def dilara : Person := grundPerson

/-- Dilara hat ein Deutschzeugnis und die Staatsbürgerschaftsprüfung bestanden. -/
def nachweise : Nachweise :=
  { keineNachweise with deutschNachweis := true, pruefungBestanden := true }

/-- Keine Hindernisse; die alte Staatsangehörigkeit wurde aufgegeben (§ 10 Abs 3). -/
def allgemeinOk : Allgemein :=
  { keineVerurteilungenOderVerfahren := true, internationaleBeziehungenUnberuehrt := true,
    bejahendEingestellt := true, keineSchaedlichenBeziehungen := true,
    verleihungshindernisAbs2 := false, ausscheidenUnterlassenAbs3 := false }

/-- Dilaras Aufenthalt: 131 Monate, alle niedergelassen, 14 Monate im Ausland. -/
def aufenthalt : Aufenthalt :=
  { rechtmaessigMonate := 131, niedergelassenMonate := 131, auslandMonate := 14 }

/-- Die geltend gemachten 36 Monate: in den letzten zwölf Monaten 2 100 Euro, davor 1 900 Euro,
    jeweils 950 Euro regelmäßige Aufwendungen. -/
def monate : List Monat :=
  (List.range 36).map fun i =>
    { vorAntrag := i + 1, einkuenfte := if i < 12 then 210000 else 190000, aufwendungen := 95000 }

/-- Ein ungünstiger Verlauf der letzten 72 Monate (`vorAntrag` zählt rückwärts, 1 ist der letzte Monat
    vor dem Antrag): In den jüngsten 14 Monaten (1 bis 14) 1 900 Euro, davor zwölf Monate (15 bis 26)
    nur 900 Euro Arbeitslosengeld, davor (ab 27) 2 100 Euro; Aufwendungen unverändert `aufwendungen`
    Cent (im Fall 950 Euro). -/
def verlaufLueckeMit (aufwendungen vorAntrag : Nat) : Monat :=
  { vorAntrag := vorAntrag,
    einkuenfte := if vorAntrag ≤ 14 then 190000 else if vorAntrag ≤ 26 then 90000 else 210000,
    aufwendungen := aufwendungen }

/-- Der ungünstige Verlauf mit 950 Euro Aufwendungen. -/
def verlaufLuecke (vorAntrag : Nat) : Monat := verlaufLueckeMit 95000 vorAntrag

/-- Der Zeitraum der letzten 36 Monate (1 bis 36) in diesem Verlauf: enthält das Arbeitslosengeld. -/
def monateLuecke : List Monat := (List.range 36).map fun i => verlaufLuecke (i + 1)

/-- Ein anderer zulässiger Zeitraum aus denselben 72 Monaten: die letzten sechs Monate (1 bis 6) und
    die 30 Monate 27 bis 56 vor dem Antrag (nach dem Arbeitslosengeld). -/
def monateAlternativ : List Monat :=
  ((List.range 6).map fun i => verlaufLuecke (i + 1)) ++
    ((List.range 30).map fun i => verlaufLuecke (i + 27))

/-- Der Lebensunterhalt nach § 10 Abs 1 Z 7, Abs 1b und Abs 5 (`StbG.Lebensunterhalt.pruefen`) für einen
    Zeitraum: Richtsätze 2024 bis 2026, freie Station 2026, kein Kinderbetreuungsgeld, ohne Sozialhilfe;
    die Wertung nach Abs 1b ist verneint (Annahme des Falls: Dilara ist gesund und erwerbsfähig). Die
    Offen-Ausgänge von `pruefen` würden hier als „nicht gesichert“ gelesen; sie sind mit diesen Eingaben
    unerreichbar (ohne Kinderbetreuungsgeld fallen die Lesarten zusammen, Abs 1b ist entschieden). -/
def lebensunterhalt (ms : List Monat) : Bool :=
  pruefen richtsaetze2024bis2026 freieStation2026 [] ms true .nein == .gesichert

/-- Befund: Dilara erfüllt auf dem regulären Weg alle Voraussetzungen; die Verleihung ist zulässig,
    ein Anspruch besteht auf diesem Weg nicht. Der Lebensunterhalt reicht nur mit § 10 Abs 5 Satz 4 StbG;
    ohne ihn (`schwelleErreicht`) reichte er nicht. -/
theorem dilara_regulaer :
    lebensunterhalt monate = true ∧ schwelleErreicht richtsaetze2024bis2026 monate = false ∧
    pruefe .regulaer dilara aufenthalt (lebensunterhalt monate) nachweise allgemeinOk
      = .verleihungZulaessig := by
  decide

/-- Befund: Mit 26 statt 14 Monaten im Ausland (mehr als 20 v.H. von 120 Monaten) ist die
    Aufenthaltsvoraussetzung nicht erfüllt; die Frist beginnt mit der letzten rechtmäßigen Einreise
    neu zu laufen. -/
theorem dilara_zu_lange_im_ausland :
    pruefe .regulaer dilara { aufenthalt with auslandMonate := 26 } (lebensunterhalt monate)
      nachweise allgemeinOk = .fehlt .aufenthalt ∧
    pruefe .regulaer dilara { aufenthalt with auslandMonate := 24 } (lebensunterhalt monate)
      nachweise allgemeinOk = .verleihungZulaessig := by
  decide

/-- Befund: Mit einem Jahr Arbeitslosengeld im Zeitraum der letzten 36 Monate reicht das Einkommen
    nicht; ein anderer zulässiger 36-Monats-Zeitraum aus denselben letzten 72 Monaten (die letzten
    sechs und 30 Monate vor dem Arbeitslosengeld) reicht. -/
theorem dilara_lebensunterhalt_luecke :
    zeitraumZulaessig monateLuecke = true ∧ lebensunterhalt monateLuecke = false ∧
    zeitraumZulaessig monateAlternativ = true ∧ lebensunterhalt monateAlternativ = true ∧
    pruefe .regulaer dilara aufenthalt (lebensunterhalt monateLuecke) nachweise allgemeinOk
      = .fehlt .lebensunterhalt ∧
    pruefe .regulaer dilara aufenthalt (lebensunterhalt monateAlternativ) nachweise allgemeinOk
      = .verleihungZulaessig := by
  decide

/-- Befund: Der Lebensunterhaltszeitraum muss die letzten sechs Monate vor dem Antrag enthalten;
    ein Zeitraum, in dem der Monat unmittelbar vor dem Antrag fehlt (stattdessen ein Monat davor),
    ist unzulässig. -/
theorem dilara_lebensunterhalt :
    zeitraumZulaessig monate = true ∧
    zeitraumZulaessig ({ vorAntrag := 40, einkuenfte := 210000, aufwendungen := 95000 } :: monate.tail)
      = false := by
  decide

/-- Befund: Mit 650 statt 950 Euro Aufwendungen reicht nach § 10 Abs 5 Satz 4 StbG (freie Station 2026)
    auch der Zeitraum der letzten 36 Monate mit dem Arbeitslosengeld; ohne Satz 4 (`schwelleErreicht`)
    reichte er nicht. Die Fassung des Falls bis 11. 12. 2026 rechnete ohne Satz 4. -/
theorem luecke_bei_650_euro :
    let ms := (List.range 36).map fun i => verlaufLueckeMit 65000 (i + 1)
    lebensunterhalt ms = true ∧ schwelleErreicht richtsaetze2024bis2026 ms = false := by
  decide

/-- Befund: Ohne bestandene Prüfung (und ohne Schulabschluss) fehlen die Nachweise nach § 10a. -/
theorem dilara_ohne_pruefung :
    pruefe .regulaer dilara aufenthalt (lebensunterhalt monate)
      { nachweise with pruefungBestanden := false } allgemeinOk = .fehlt .nachweise := by
  decide

/-- Befund: Dilara ist seit fünf Jahren mit einem Staatsbürger verheiratet (gemeinsamer Haushalt)
    und hat 72 Monate Aufenthalt: Auf dem Weg nach § 11a Abs 1 besteht ein Anspruch, auf dem
    regulären Weg fehlt die Aufenthaltsdauer. Der Lebensunterhalt ist hier als gesichert
    vorausgesetzt (`true`): Mit Ehegatten im gemeinsamen Haushalt gilt der Richtsatz für Ehepaare und
    es zählen die Einkünfte beider, das ist nicht modelliert. -/
theorem dilara_ehe :
    let ehefrau : Person :=
      { dilara with ehegatteStaatsbuerger := true, eheJahre := 5, gemeinsamerHaushalt := true }
    let sechsJahre : Aufenthalt :=
      { rechtmaessigMonate := 72, niedergelassenMonate := 72, auslandMonate := 5 }
    pruefe .ehegatte ehefrau sechsJahre true nachweise allgemeinOk = .anspruch ∧
    pruefe .regulaer ehefrau sechsJahre true nachweise allgemeinOk
      = .fehlt .aufenthalt ∧
    pruefe .ehegatte dilara sechsJahre true nachweise allgemeinOk
      = .fehlt .weg := by
  decide

/-- Befund: Mit Deutsch auf B2 und 80 Monaten Aufenthalt gilt der Weg des § 11a Abs 6 Z 1 (Anspruch),
    auch ohne den Nachweis nach § 10a Abs 1 Z 1; die Prüfung bleibt verlangt (ohne sie fehlen die
    Nachweise). Ohne den B2-Nachweis steht dieser Weg nicht offen, und auf dem regulären Weg ersetzt
    das B2-Zeugnis den Deutschnachweis nicht. -/
theorem dilara_b2 :
    let achtzigMonate : Aufenthalt :=
      { rechtmaessigMonate := 80, niedergelassenMonate := 80, auslandMonate := 0 }
    let nurB2 : Nachweise := { keineNachweise with deutschB2 := true, pruefungBestanden := true }
    pruefe .deutschB2 dilara achtzigMonate (lebensunterhalt monate) nurB2 allgemeinOk = .anspruch ∧
    pruefe .deutschB2 dilara achtzigMonate (lebensunterhalt monate)
      { nurB2 with pruefungBestanden := false } allgemeinOk = .fehlt .nachweise ∧
    pruefe .deutschB2 dilara achtzigMonate (lebensunterhalt monate)
      { nurB2 with deutschB2 := false, deutschNachweis := true } allgemeinOk = .fehlt .weg ∧
    pruefe .regulaer dilara aufenthalt (lebensunterhalt monate) nurB2 allgemeinOk
      = .fehlt .nachweise := by
  decide

/-- Befund: Hat Dilara die Handlungen für das Ausscheiden aus ihrem bisherigen Staatsverband
    unterlassen, obwohl sie möglich und zumutbar wären (§ 10 Abs 3 Z 1), fehlt eine allgemeine
    Voraussetzung. -/
theorem dilara_alte_staatsangehoerigkeit :
    pruefe .regulaer dilara aufenthalt (lebensunterhalt monate) nachweise
      { allgemeinOk with ausscheidenUnterlassenAbs3 := true }
      = .fehlt .allgemeineVoraussetzungen := by
  decide

/-- Befund: Als Staatsbürgerin verliert Dilara die Staatsbürgerschaft, wenn sie auf Antrag eine
    fremde Staatsangehörigkeit erwirbt, ohne dass ihr die Beibehaltung bewilligt wurde (§ 27 Abs 1);
    mit Bewilligung nicht. -/
theorem dilara_verlust :
    StbG.Verlust.verliert StbG.Verlust.erwachsenerAntrag = true ∧
    StbG.Verlust.verliert { StbG.Verlust.erwachsenerAntrag with beibehaltungBewilligt := true }
      = false := by
  decide

end AustrianLawLean.Faelle.Einbuergerung
