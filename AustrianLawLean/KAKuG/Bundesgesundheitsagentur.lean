import AustrianLawLean.KAKuG.Bundesgeld

/-!
# Bundesgesundheitsagentur: wofür das Geld verwendet werden darf (§§ 56, 56a, 59a, 59d bis 59k KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 56 (`NOR40179638`), § 56a (`NOR40190594`), § 59a (`NOR40190597`), § 59d (`NOR40258580`), § 59e (`NOR40258581`), § 59f (`NOR40258582`), § 59g (`NOR40258583`), § 59h (`NOR40190600`), § 59i (`NOR40190601`), § 59j (`NOR40190602`), § 59k (`NOR40190603`).

* **Die Agentur:** ein Fonds beim Gesundheitsministerium mit eigener Rechtspersönlichkeit. Der Rechnungshof kontrolliert ihn.
* **Reformen statt laufender Betrieb:** Vom zusätzlichen Geld für Ambulanzen und Reformen ist ab 2025 jedes Jahr ein Mindestbetrag für Reformen reserviert.
* **Sparen erlaubt:** Nicht verbrauchtes Geld darf man in späteren Jahren verwenden, im letzten Jahr nur begrenzt.
* **Bundesrecht:** Diese Regeln gelten unmittelbar in ganz Österreich.
* **Seit wann:** §§ 59d bis 59g gelten in dieser Fassung seit 1. Jänner 2024, §§ 56a, 59a und 59h bis 59k seit 1. Jänner 2017, § 56 seit 24. Februar 2016. Frühere Zeiten sind nicht geprüft.

Wie viel Geld es gibt und wie es auf die Länder verteilt wird, steht in `KAKuG/Bundesgeld.lean`.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu diesen Paragrafen, dazu „Bundesgesundheitsagentur“ in den Entscheidungstexten.

* **VwGH 2. 8. 2019, Ra 2017/11/0021:** Der Österreichische Strukturplan Gesundheit ist ein Gutachten und für sich allein nicht verbindlich. Passt ein Spital nicht zum Plan, muss man die Bewilligung deshalb nicht verweigern. Heute steht das Wort »objektiviertes Sachverständigengutachten« in § 59k Z 1.
* **VfGH 30. 6. 2022, G 334/2021 ua, V 265/2021:** Der VfGH hob Teile der Regel auf, mit der Teile des Strukturplans durch Verordnung verbindlich wurden, und dazu die Verordnung. Wie es heute geregelt ist, steht im Gesundheits-Zielsteuerungsgesetz und ist hier nicht geprüft.
* **VfGH 26. 2. 2011, A 13/09:** Die Verordnung nach § 56 über den Ersatz für Unikliniken gab es damals noch nicht. Bund und Land durften den Ersatz deshalb vereinbaren.

## Zweifel

* **Geld für den laufenden Betrieb (§ 59f Abs 3 Z 3):** Erlaubt ist er »bis zu dem in Z 2 für das jeweilige Jahr festgelegte Höchstausmaß«. Z 2 nennt aber Mindestbeträge für Reformen, keine Höchstbeträge. Sicher erlaubt ist nur, was unter beiden Grenzen bleibt: unter dem Rest nach Abzug des Mindestbetrags und unter dem Betrag in Z 2 selbst. Dazwischen ist das Ergebnis `offen`.
* **Jahr 2024:** Z 2 nennt für 2024 keinen Betrag. Das Ergebnis ist `offen`.
* **Erspartes Geld im Jahr 2028 (§ 59f Abs 4 Z 4):** Erlaubt ist es nur bis 150 Prozent des Betrags für 2024. Das sind 825 Millionen Euro bei Ambulanzen und Reformen und 450 Millionen bei Praxen. Offen ist, ob diese Grenze für das Ersparte allein gilt oder zusammen mit dem Geld für 2028. Offen ist auch, ob sie für jeden Topf einzeln gilt oder für beide gemeinsam, dann wären es 1 275 Millionen. `ja` gibt das Modell nur, wenn alle Lesarten es erlauben, `nein` nur, wenn keine es erlaubt.
* **Erspartes Geld eines Landes (§ 59f Abs 3 Z 3):** Ob es die Grenze für den laufenden Betrieb im Land erhöht, sagt das Gesetz nicht. Das Ergebnis ist `offen`.
* **Zählung in § 59f Abs 3 Z 2:** Auf lit c folgt lit e, eine lit d fehlt.

## Nicht modelliert

* @nicht-modelliert 10010285/p56/t1: Ermächtigung für eine Verordnung über den Ersatz für Unikliniken.
* @nicht-modelliert 10010285/p56a/t1: Einrichtung der Agentur als Fonds.
* @nicht-modelliert 10010285/p59a/t1/satz1: Überschrift der Aufgaben.
* @nicht-modelliert 10010285/p59a/abs1: Aufgaben, mit Verweis auf das Gesundheits-Zielsteuerungsgesetz.
* @nicht-modelliert 10010285/p59a/abs2: Ziele der Agentur, allgemein beschrieben.
* @nicht-modelliert 10010285/p59d/abs1/satz1: Einleitung der Ziele bei Transplantationen.
* @nicht-modelliert 10010285/p59d/abs1/z1/satz1: Gleich viele Organspenden wie bisher, nur Ziel.
* @nicht-modelliert 10010285/p59d/abs1/z1/satz2: Rund 30 Organspender je Million Einwohner, nur Ziel.
* @nicht-modelliert 10010285/p59d/abs1/z2/satz1: Genug Stammzellspender, nur Ziel.
* @nicht-modelliert 10010285/p59d/abs1/z2/satz2: Sichere Zusammenarbeit, nur Ziel.
* @nicht-modelliert 10010285/p59d/abs1/z2/satz3: Der Beirat beurteilt, ob es genug Spender sind.
* @nicht-modelliert 10010285/p59d/abs2/satz1: Verteilung des Geldes, Einleitung.
* @nicht-modelliert 10010285/p59d/abs2/z1: Bereich Organspende, nur Aufzählung.
* @nicht-modelliert 10010285/p59d/abs2/z2: Bereich Stammzellspende, nur Aufzählung.
* @nicht-modelliert 10010285/p59d/abs2/s1: Verweis auf Abs 3 bis 5.
* @nicht-modelliert 10010285/p59d/abs3/satz1: Einleitung der Maßnahmen.
* @nicht-modelliert 10010285/p59d/abs3/z1/satz1: Maßnahmen zur Organspende, Einleitung.
* @nicht-modelliert 10010285/p59d/abs3/z1/lita: Geld für Spitäler, die Spender betreuen.
* @nicht-modelliert 10010285/p59d/abs3/z1/litb: Regionale Referenten.
* @nicht-modelliert 10010285/p59d/abs3/z1/litc: Beauftragte in den Spitälern.
* @nicht-modelliert 10010285/p59d/abs3/z1/litd: Koordinatoren in den Zentren.
* @nicht-modelliert 10010285/p59d/abs3/z1/lite: Mobile Teams zur Feststellung des Hirntods.
* @nicht-modelliert 10010285/p59d/abs3/z1/litf: Transporte.
* @nicht-modelliert 10010285/p59d/abs3/z1/litg: Kosten der zentralen Stelle.
* @nicht-modelliert 10010285/p59d/abs3/z2/satz1: Maßnahmen zur Stammzellspende, Einleitung.
* @nicht-modelliert 10010285/p59d/abs3/z2/lita/satz1: Geld für die Typisierung von Spendern.
* @nicht-modelliert 10010285/p59d/abs3/z2/lita/satz2: Der Beirat schlägt die Zahl vor.
* @nicht-modelliert 10010285/p59d/abs3/z2/litb: Suche und Betreuung von Spendern.
* @nicht-modelliert 10010285/p59d/abs3/z2/litc: Kosten der zentralen Stelle.
* @nicht-modelliert 10010285/p59d/abs3/z3: Auf Vorschlag des Beirats sind andere Maßnahmen möglich, freies Ermessen.
* @nicht-modelliert 10010285/p59d/abs3/z4/satz1: Abrechnung bis 30. Juni des Folgejahres, nur unter den Beteiligten.
* @nicht-modelliert 10010285/p59d/abs3/z4/satz2: Rest geht nach der Einwohnerzahl an die Landesfonds.
* @nicht-modelliert 10010285/p59d/abs4: Richtlinien für das Geld.
* @nicht-modelliert 10010285/p59d/abs5: Jahresabrechnung und Bewertung.
* @nicht-modelliert 10010285/p59e/abs2/satz1: Grundsätze für die Vergabe.
* @nicht-modelliert 10010285/p59e/abs2/satz2: Weitere Richtlinien.
* @nicht-modelliert 10010285/p59e/abs2/satz3: Die Maßnahmen dienen den Gesundheitszielen.
* @nicht-modelliert 10010285/p59e/abs3: Die Kommission legt die Verwendung fest.
* @nicht-modelliert 10010285/p59e/abs4/satz1: Abrechnung bis 30. Juni des Folgejahres, nur unter den Beteiligten.
* @nicht-modelliert 10010285/p59e/abs4/satz2: Rest geht nach der Einwohnerzahl an die Landesfonds.
* @nicht-modelliert 10010285/p59e/abs5/satz1: „Frühe Hilfen“ für Familien als Schwerpunkt, ohne eigenen Anspruch.
* @nicht-modelliert 10010285/p59e/abs5/satz2: 15 Millionen Euro dafür von 2021 bis 2024, abgelaufen.
* @nicht-modelliert 10010285/p59f/abs1: Über Projekte und Planungen entscheidet die Agentur.
* @nicht-modelliert 10010285/p59f/abs2/satz1: Einleitung zum Geld für Praxen.
* @nicht-modelliert 10010285/p59f/abs2/z1/satz1: Zwecke, Einleitung.
* @nicht-modelliert 10010285/p59f/abs2/z1/lita: Mehr Kassenstellen und größere Einheiten, nur Zweck.
* @nicht-modelliert 10010285/p59f/abs2/z1/litb: Bessere Leistungen und Öffnungszeiten, nur Zweck.
* @nicht-modelliert 10010285/p59f/abs3/satz1: Einleitung zum Geld für Ambulanzen und Reformen.
* @nicht-modelliert 10010285/p59f/abs3/z1/satz1: Zwecke, allgemein beschrieben.
* @nicht-modelliert 10010285/p59f/abs3/z1/satz2: Einleitung der Beispiele.
* @nicht-modelliert 10010285/p59f/abs3/z1/lita: Schmerzversorgung, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/litb: Krebsbehandlung, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/litc: Augenerkrankungen, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/litd: Psychische Versorgung von Kindern und Jugendlichen, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/lite: Psychische Versorgung von Erwachsenen, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/litf: Diabetes, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/litg: Wundversorgung, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/lith: Folgen von Virusinfektionen, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/liti: Herzschrittmacher, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/litj: Umwandlung von Betten in Ambulanzen, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/litk: Telemedizin, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs3/z1/litl: Information und Lenkung der Patienten, nur Beispiel.
* @nicht-modelliert 10010285/p59f/abs4/satz1: Einleitung.
* @nicht-modelliert 10010285/p59f/abs4/z1: Verwendung und Abrechnung nach dem Zielsteuerungsvertrag.
* @nicht-modelliert 10010285/p59f/abs4/z2: Jahresprogramme.
* @nicht-modelliert 10010285/p59f/abs4/z3: Berichte und Kontrolle der Fortschritte.
* @nicht-modelliert 10010285/p59f/abs5/satz1: Einleitung zum Geld für Medikamente.
* @nicht-modelliert 10010285/p59f/abs5/z1: Beobachtung neuer Medikamente, nur Zweck.
* @nicht-modelliert 10010285/p59f/abs5/z2/satz1: Bewertungsboard, nur Zweck. Es steht in `KAKuG/Bewertungsboard.lean`.
* @nicht-modelliert 10010285/p59f/abs5/z2/satz2: Geschäftsstelle beim Ministerium.
* @nicht-modelliert 10010285/p59f/abs5/z2/satz3: Der Erstattungskodex bleibt unberührt.
* @nicht-modelliert 10010285/p59f/abs5/z3/satz1: Verwendung für das Board, Einleitung.
* @nicht-modelliert 10010285/p59f/abs5/z3/lita: Kosten des Boards.
* @nicht-modelliert 10010285/p59f/abs5/z3/litb: Bewertungen für Medikamente an der Nahtstelle.
* @nicht-modelliert 10010285/p59f/abs5/z3/litc: Aus dem Rest Bewertungen für Medikamente im Spital.
* @nicht-modelliert 10010285/p59g/abs1/satz1: Überregionale Vorhaben, Einleitung.
* @nicht-modelliert 10010285/p59g/abs1/z1/satz1: Neue Angebote, Einleitung.
* @nicht-modelliert 10010285/p59g/abs1/z1/lita: Isolierstationen, nur Beispiel.
* @nicht-modelliert 10010285/p59g/abs1/z1/litb: Zentren für seltene Krankheiten, nur Beispiel.
* @nicht-modelliert 10010285/p59g/abs1/z1/litc: Schwere Verbrennungen, nur Beispiel.
* @nicht-modelliert 10010285/p59g/abs1/z2: Anteil der Länder an gemeinsamer Infrastruktur.
* @nicht-modelliert 10010285/p59g/abs1/z3: Anteil der Länder an Tests auf erblichen Brust- und Eierstockkrebs.
* @nicht-modelliert 10010285/p59g/abs1/z4: Anteil der Länder an gemeinsam bezahlten Medikamenten.
* @nicht-modelliert 10010285/p59g/abs2/satz1: Was bezahlt wird, Einleitung.
* @nicht-modelliert 10010285/p59g/abs2/z1: Start neuer Vorhaben.
* @nicht-modelliert 10010285/p59g/abs2/z2: Mehraufwand gegenüber bisher.
* @nicht-modelliert 10010285/p59g/abs2/z3: Anteil der Länder.
* @nicht-modelliert 10010285/p59g/abs3/satz1: Anträge stellen nur Bund, Länder und Sozialversicherung.
* @nicht-modelliert 10010285/p59g/abs3/satz2: Inhalt der Anträge.
* @nicht-modelliert 10010285/p59g/abs4/satz1: Grundsätze für das Geld.
* @nicht-modelliert 10010285/p59g/abs4/satz2: Freigabe durch die Kommission.
* @nicht-modelliert 10010285/p59g/abs5/satz2: Am Ende der Laufzeit geht der Rest an die Landesfonds.
* @nicht-modelliert 10010285/p59h/t1: Organisation, Verweis auf das Gesundheits-Zielsteuerungsgesetz.
* @nicht-modelliert 10010285/p59i/t1: Kontrolle durch den Rechnungshof, ohne Bedingung.
* @nicht-modelliert 10010285/p59j/abs1: Befreiung von allen Abgaben außer Gerichts- und Justizverwaltungsgebühren, ohne Rechnung.
* @nicht-modelliert 10010285/p59j/abs2: Befreiung von Stempel- und Rechtsgebühren.
* @nicht-modelliert 10010285/p59j/abs3: Keine Umsatz- und Einkommensteuer auf die Zahlungen an die Fonds.
* @nicht-modelliert 10010285/p59k/t1/satz1: Das Ministerium muss Unterlagen auf seiner Website veröffentlichen, Pflicht ohne Bedingung.
* @nicht-modelliert 10010285/p59k/z1: Österreichischer Strukturplan Gesundheit.
* @nicht-modelliert 10010285/p59k/z2: Modell, nach dem Spitäler bezahlt werden.
* @nicht-modelliert 10010285/p59k/z3: Grundlagen der Dokumentation.
* @nicht-modelliert 10010285/p59k/z4: Zielsteuerungsvertrag des Bundes.
* @nicht-modelliert 10010285/p59k/s1: Schluss der Aufzählung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 56, 56a, 59a, 59d bis 59k KAKuG: Verwendung des zusätzlichen Geldes für Reformen und laufenden Betrieb, Rücklage, Höchstbetrag für Vorsorge | `mindestens_fuer_reformen`, `geld_fuer_laufenden_betrieb`, `erspartes_geld_im_letzten_jahr`

namespace AustrianLawLean.KAKuG.Bundesgesundheitsagentur

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung Bundesgeld

/-! ## Geld für Ambulanzen und Reformen (§ 59f Abs 3 und 4) -/

/-- § 59f Abs 3 Z 2: Wie viel vom zusätzlichen Geld muss in diesem Jahr mindestens in Reformen und Ambulanzen gehen, in Euro? `none`: Das Gesetz nennt für das Jahr keinen Betrag.
    * @key 10010285/p59f/abs3/z2/satz1
    * @key 10010285/p59f/abs3/z2/lita
    * @key 10010285/p59f/abs3/z2/litb
    * @key 10010285/p59f/abs3/z2/litc
    * @key 10010285/p59f/abs3/z2/lite -/
def mindestensFuerReformen : Nat → Option Nat
  | 2025 => some 150000000
  | 2026 => some 300000000
  | 2027 => some 350000000
  | 2028 => some 407000000
  | _ => none

/-- **Mindestens für Reformen:** 2026 sind es 300 Millionen Euro. Die vier Jahresbeträge ergeben genau die 1 207 Millionen, die das Gesetz als Summe nennt. -/
theorem mindestens_fuer_reformen :
    [2025, 2026, 2027, 2028].map mindestensFuerReformen = [some 150000000, some 300000000, some 350000000, some 407000000] ∧ ([2025, 2026, 2027, 2028].filterMap mindestensFuerReformen).sum = 1207000000 ∧ mindestensFuerReformen 2024 = none ∧ mindestensFuerReformen 2029 = none := by decide

/-- § 59f Abs 3 Z 3: Dürfen in diesem Jahr österreichweit so viele Euro in den laufenden Betrieb und die Verluste der Spitäler fließen? `erspart`: nicht verbrauchtes Geld aus früheren Jahren (Abs 4 Z 4). Zu den zwei Grenzen siehe „Zweifel“. Für jedes Land gilt dazu eine eigene Grenze, siehe `fuerBetriebImLandErlaubt`.
    * @key 10010285/p59f/abs3/z3/satz1 -/
def fuerBetriebErlaubt (jahr betrag erspart : Nat) : Wertung := match mindestensFuerReformen jahr with
  | none => .offen
  | some m =>
    let rest := zusatzgeld .ambulanzen jahr - m
    if betrag ≤ min rest m then .ja else if betrag ≤ rest + erspart then .offen else .nein

/-- **Geld für den laufenden Betrieb:** 2026 bleiben nach dem Mindestbetrag für Reformen 303,5 Millionen Euro übrig. Bis 300 Millionen ist der laufende Betrieb sicher erlaubt, darüber hinaus höchstens der Rest. 2027 sind es 279,4 Millionen. -/
theorem geld_fuer_laufenden_betrieb :
    fuerBetriebErlaubt 2026 300000000 0 = .ja ∧ fuerBetriebErlaubt 2026 303500000 0 = .offen ∧ fuerBetriebErlaubt 2026 303500001 0 = .nein ∧ fuerBetriebErlaubt 2026 303500001 1 = .offen ∧ fuerBetriebErlaubt 2026 303500002 1 = .nein ∧
    fuerBetriebErlaubt 2025 150000000 0 = .ja ∧ fuerBetriebErlaubt 2025 150000001 0 = .offen ∧ fuerBetriebErlaubt 2027 279400000 0 = .ja ∧ fuerBetriebErlaubt 2027 279400001 0 = .nein ∧ fuerBetriebErlaubt 2024 1 0 = .offen := by decide

/-- § 59f Abs 3 Z 3 Satz 2: Dürfen in diesem Jahr in diesem Land so viele Euro in den laufenden Betrieb und die Verluste der Spitäler fließen? Jedes Land hat an beiden Grenzen den Anteil nach § 59 Abs 12. `erspart`: nicht verbrauchtes Geld des Landes aus früheren Jahren.
    * @key 10010285/p59f/abs3/z3/satz2 -/
def fuerBetriebImLandErlaubt (jahr : Nat) (land : Bundesland) (betrag erspart : Nat) : Wertung := match mindestensFuerReformen jahr with
  | none => .offen
  | some m =>
    let rest := zusatzgeld .ambulanzen jahr - m
    if betrag * 100000 ≤ min rest m * anteil .abs12 land then .ja
    else if betrag * 100000 ≤ rest * anteil .abs12 land + erspart * 100000 then .offen else .nein

/-- **Laufender Betrieb je Land:** In Wien sind 2026 bis 77,96 Millionen Euro sicher erlaubt, im Burgenland 7,38 Millionen. Ein Land kann also über seiner Grenze liegen, auch wenn die Summe für ganz Österreich passt. -/
theorem laufender_betrieb_je_land :
    [77964000, 77964001, 78873580, 78873581].map (fun b => fuerBetriebImLandErlaubt 2026 .wien b 0) = [.ja, .offen, .offen, .nein] ∧
    fuerBetriebImLandErlaubt 2026 .wien 78873581 1 = .offen ∧ fuerBetriebImLandErlaubt 2026 .wien 78873582 1 = .nein ∧ fuerBetriebImLandErlaubt 2026 .wien 78973581 100000 = .nein ∧
    fuerBetriebImLandErlaubt 2026 .burgenland 7383000 0 = .ja ∧ fuerBetriebImLandErlaubt 2026 .burgenland 77964000 0 = .nein ∧ fuerBetriebErlaubt 2026 77964000 0 = .ja ∧
    fuerBetriebImLandErlaubt 2027 .wien 72610472 0 = .ja ∧ fuerBetriebImLandErlaubt 2027 .wien 72610473 0 = .nein ∧ fuerBetriebImLandErlaubt 2024 .wien 1 0 = .offen := by decide

/-- § 59f Abs 4 Z 4: Darf man im letzten Jahr der Laufzeit, 2028, so viel erspartes Geld zusätzlich verwenden, in Euro? Die Grenze sind 150 Prozent des Betrags für 2024, entweder für diesen Topf oder für das Geld für Ambulanzen und Praxen zusammen. `ja` setzt voraus, dass auch der andere Topf innerhalb seiner eigenen Grenze bleibt. Für das Geld für Medikamente sagt der Absatz nichts, dort ist es `offen`.
    * @key 10010285/p59f/abs4/z4 -/
def erspartesIm2028 (z : Zweck) (erspart : Nat) : Wertung :=
  let grenze := zusatzgeld z 2024 * 150 / 100
  let gemeinsam := (zusatzgeld .ambulanzen 2024 + zusatzgeld .niedergelassen 2024) * 150 / 100
  if z = .medikamente then .offen else if erspart + zusatzgeld z 2028 ≤ grenze then .ja else if erspart ≤ gemeinsam then .offen else .nein

/-- **Erspartes Geld im letzten Jahr:** Für Ambulanzen und Reformen sind bis 168,5 Millionen Euro erlaubt, für Praxen bis 150 Millionen, wenn beide Töpfe sich daran halten. Mehr als 1 275 Millionen sind sicher nicht erlaubt. Dazwischen ist es offen. -/
theorem erspartes_geld_im_letzten_jahr :
    erspartesIm2028 .ambulanzen 168500000 = .ja ∧ erspartesIm2028 .ambulanzen 168500001 = .offen ∧ erspartesIm2028 .ambulanzen 825000001 = .offen ∧ erspartesIm2028 .ambulanzen 1275000000 = .offen ∧ erspartesIm2028 .ambulanzen 1275000001 = .nein ∧
    erspartesIm2028 .niedergelassen 150000000 = .ja ∧ erspartesIm2028 .niedergelassen 150000001 = .offen ∧ erspartesIm2028 .niedergelassen 450000001 = .offen ∧ erspartesIm2028 .niedergelassen 1275000001 = .nein ∧ erspartesIm2028 .medikamente 0 = .offen := by decide

/-! ## Andere Töpfe (§§ 59e, 59f Abs 2, 59g) -/

/-- § 59f Abs 2 Z 2: Was müssen die Krankenkassen selbst zahlen, wenn der Ausbau der Kassenpraxen über die ganze Laufzeit so viel kostet, in Euro? Es zahlt die Kasse, bei der die Kosten anfallen.
    * @key 10010285/p59f/abs2/z2 -/
def kassenZahlenSelbst (kosten : Nat) : Nat := kosten - (laufzeit.map (zusatzgeld .niedergelassen)).sum

/-- **Ausbau der Kassenpraxen:** Was über 1,5 Milliarden Euro hinausgeht, zahlen die Kassen. -/
theorem ausbau_ueber_dem_budget : kassenZahlenSelbst 1600000000 = 100000000 ∧ kassenZahlenSelbst 1500000000 = 0 ∧ kassenZahlenSelbst 1000000000 = 0 := by decide

/-- § 59e Abs 1: Bleiben die Ausgaben der Agentur für Vorsorge und Gesundheitsförderung in einem Jahr unter der Höchstgrenze, in Euro? Das allein genügt nicht: Die Bundes-Zielsteuerungskommission muss die Verwendung festlegen, und ihre Grundsätze und Richtlinien sind einzuhalten (Abs 2 und 3).
    * @key 10010285/p59e/abs1 -/
def vorsorgeUnterHoechstgrenze (betrag : Nat) : Bool := betrag ≤ einbehalten .vorsorge

/-- **Vorsorge:** höchstens 3,5 Millionen Euro im Jahr. -/
theorem vorsorge_hoechstens : vorsorgeUnterHoechstgrenze 3500000 = true ∧ vorsorgeUnterHoechstgrenze 3500001 = false := by decide

/-- § 59g Abs 5 Satz 1: Wie viel vom nicht verbrauchten Geld für überregionale Vorhaben darf in die Rücklage, in Euro? `schonInRuecklage`: was dort bereits liegt. Insgesamt sind höchstens 40 Millionen erlaubt.
    * @key 10010285/p59g/abs5/satz1 -/
def inRuecklage (nichtVerbraucht schonInRuecklage : Nat) : Nat := min nichtVerbraucht (40000000 - schonInRuecklage)

/-- **Rücklage für überregionale Vorhaben:** höchstens 40 Millionen Euro insgesamt, nicht in jedem Jahr. -/
theorem ruecklage_hoechstens_40_millionen :
    inRuecklage 10000000 0 = 10000000 ∧ inRuecklage 30000000 25000000 = 15000000 ∧ inRuecklage 5000000 40000000 = 0 := by decide

end AustrianLawLean.KAKuG.Bundesgesundheitsagentur
