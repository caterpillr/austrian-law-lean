import AustrianLawLean.StVG.Strafzeit

/-!
# Strafvollzug: elektronisch überwachter Hausarrest (§§ 156b, 156c, 156d StVG, Verordnung BGBl. II Nr. 279/2010)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG) § 156b (`NOR40281241`, in Kraft seit 1. November 2026), § 156c
(`NOR40269747`), § 156d (`NOR40269748`); Verordnung des Bundesministers für Justiz über den Vollzug von Strafen und der Untersuchungshaft durch elektronisch überwachten
Hausarrest (Gesetzesnummer 20006885) § 3 (`NOR40121496`) und § 5 (`NOR40121498`). Eine Abfrage mit `--datum 2030-01-01` liefert für diese Bestimmungen dieselben
Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 156b Abs 1 Satz 1 StVG:** „Der Vollzug der Strafe in Form des elektronisch überwachten Hausarrests bedeutet, dass der Strafgefangene sich in seiner Unterkunft aufzuhalten,
  einer geeigneten Beschäftigung (insbesondere einer Erwerbstätigkeit, einer Ausbildung, der Kinderbetreuung, gemeinnütziger Arbeit oder einer vergleichbaren der Wiedereingliederung
  dienenden Tätigkeit) nachzugehen und sich angemessenen Bedingungen seiner Lebensführung außerhalb der Anstalt (Abs. 2) zu unterwerfen hat.“
* **§ 156b Abs 3 StVG:** „Der Strafgefangene hat die mit Verordnung des Bundesministers für Justiz festzusetzenden Kosten des elektronischen Hausarrests zu ersetzen. Diese Verpflichtung
  entfällt, soweit durch ihre Erfüllung der zu einer einfachen Lebensführung notwendige Unterhalt des Strafgefangenen und der Personen, zu deren Unterhalt er verpflichtet ist, gefährdet
  wäre. Die Kosten sind monatlich im Nachhinein bis zum Fünften des Folgemonats zu entrichten.“
* **§ 156c Abs 1 StVG:** „Der Vollzug einer zeitlichen Freiheitsstrafe in Form des elektronisch überwachten Hausarrests ist auf Antrag des Strafgefangenen oder auf Grund eines schon vor
  Strafantritt zulässigen Antrags des Verurteilten zu bewilligen, wenn 1. die zu verbüßende oder noch zu verbüßende Strafzeit 24 Monate, bei Verurteilungen nach den §§ 75, 76, 87, 107b
  Abs. 3a Z 3, 143 Abs. 2, 201, 202, 205, 205a, 206, 207, 207a, 207b, 278b, 278c, 278d, 278e, 278f oder 278g StGB zwölf Monate, nicht übersteigt oder nach sinngemäßer Anwendung des
  § 145 Abs. 2 voraussichtlich nicht übersteigen wird, 2. der Rechtsbrecher im Inland a. über eine geeignete Unterkunft verfügt, b. einer geeigneten Beschäftigung nachgeht, c. Einkommen
  bezieht, mit dem er seinen Lebensunterhalt bestreiten kann, d. Krankenversicherungsschutz und – sofern der Versicherungsfall eintreten kann – auch Unfallversicherungsschutz genießt,
  3. die schriftliche Einwilligung der mit ihm im gemeinsamen Haushalt lebenden Personen vorliegt, und 4. nach Prüfung der Wohnverhältnisse, des sozialen Umfelds und allfälliger
  Risikofaktoren sowie bei Einhaltung der Bedingungen (§ 156b Abs. 2) anzunehmen ist, dass der Rechtsbrecher diese Vollzugsform nicht missbrauchen wird.“
* **§ 156c Abs 1a StVG:** „Wurde der Rechtsbrecher wegen einer strafbaren Handlung nach den §§ 107b Abs. 3a Z 3, 201, 202, 205, 205a, 206, 207, 207a, 207b, 278b, 278c, 278d, 278e, 278f oder 278g
  StGB verurteilt, so kommt ein Vollzug in Form des elektronisch überwachten Hausarrests nicht in Betracht, bevor die zeitlichen Voraussetzungen des § 46 Abs. 1 StGB erfüllt sind. Im Übrigen
  kommt bei ihm sowie bei einem Rechtsbrecher, der wegen einer anderen im § 52a Abs. 1 StGB genannten strafbaren Handlung verurteilt wurde, diese Vollzugsform nur dann in Betracht, wenn aus
  besonderen Gründen Gewähr dafür geboten ist, dass er den elektronisch überwachten Hausarrest nicht missbrauchen werde.“
* **§ 156c Abs 2 StVG:** „Die Anhaltung im elektronisch überwachten Hausarrest ist zu widerrufen, wenn 1. eine für ihre Anordnung notwendige Voraussetzung wegfällt, wobei § 145 Abs. 3
  sinngemäß gilt, 2. der Strafgefangene eine Anordnung oder eine ihm auferlegte Bedingung entweder in schwerwiegender Weise oder trotz einer förmlicher Mahnung nicht einhält, 3. der
  Strafgefangene länger als einen Monat mit der Zahlung des Kostenbeitrags in Verzug ist, wobei eine neuerliche Bewilligung nicht in Betracht kommt, bevor der rückständige Kostenbeitrag
  entrichtet worden ist, 4. der Strafgefangene erklärt, die Bedingungen nicht mehr einhalten zu können, oder 5. gegen den Strafgefangenen der dringende Verdacht besteht, eine vorsätzliche
  gerichtlich strafbare Handlung während des elektronisch überwachten Hausarrests oder eine vorsätzliche oder fahrlässige gerichtlich strafbare Handlung, deren Aburteilung nach Abs. 1 Z 4
  einer Bewilligung des Strafvollzugs durch elektronisch überwachten Hausarrest entgegenstehen würde, begangen zu haben oder sich dem weiteren Strafvollzug entziehen zu wollen.“
* **§ 156d Abs 2 StVG:** „Zugleich mit der Bewilligung des Vollzugs der Strafe in Form des elektronisch überwachten Hausarrests sind dem Strafgefangenen die Bedingungen seiner Lebensführung
  außerhalb der Anstalt (§ 156b Abs. 2) sowie der von ihm zu entrichtende Betrag des Kostenersatzes (§ 156b Abs. 3) aufzuerlegen und ihm erforderlichenfalls Betreuung durch eine in der
  Sozialarbeit erfahrene Person (§ 29c Bewährungshilfegesetz in der Fassung BGBl. I Nr. 64/2010) zu gewähren.“
* **§ 5 Abs 1 der Verordnung:** „Die Kosten des elektronisch überwachten Hausarrests werden mit 22 Euro für jeden angefangenen Kalendertag festgesetzt, an dem Strafzeit durch elektronisch
  überwachten Hausarrest verbüßt wird.“
* **§ 3 Z 3 der Verordnung:** „Art, Ort und Zeit der Beschäftigung, wobei die Beschäftigung oder die Summe der Beschäftigungen insgesamt tunlichst eine Dauer von 38,5 Stunden pro Woche
  erreichen soll“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StVG §156c"` (sieben Treffer, alle Rechtssätze des OLG Wien), `"StVG §156b"` (ein Treffer) und `"StVG §156d"` (Justiz). Die Wertungen „geeignet“ und „nicht missbrauchen“ sind Parameter des Modells; die
Rechtssätze betreffen Ermessen, Verfahren und Nachweise. Für das Modell von Belang:
* **RW0000956 (OLG Wien 132Bs335/19p, 5.11.2019, zu § 156c Abs 1 Z 4 StVG):** „Die Vollzugsform des elektronisch überwachten Hausarrests setzt ein hohes Maß an Zuverlässigkeit und Kooperationsbereitschaft voraus.“ Das ist die
  Begründung dafür, dass die Missbrauchsprognose (`Antrag.keinMissbrauch`) ein Wertungsparameter bleibt.
* **RW0000951 (OLG Wien 132Bs265/19v, 1.10.2019, zu § 156c Abs 1 Z 3 StVG):** „Eine Verpflichtung eines Antragstellers einen Mitbewohner über die dem eüH zugrunde liegende Tat zu informieren, ist aus dem Gesetz nicht abzuleiten.“
  Die Einwilligung der Mitbewohner (`Antrag.einwilligung`) ist ein Tatsachenparameter; was die Mitbewohner wissen müssen, ist nicht modelliert.
* **RS0131226 (OGH 15Os136/16p, 18.1.2017, zu § 156b Abs 4 StVG):** „Die in § 156b Abs 4 StVG angeordnete sinngemäße Geltung auch der §§ 152a, 153 StVG bedeutet in Hinblick auf die Nennung der letztgenannten Bestimmung, dass § 152a StVG auf den
  Strafvollzug durch elektronisch überwachten Hausarrest nur dann anzuwenden ist, wenn die insgesamte Strafzeit 18 Monate übersteigt, während die Dauer des davon im Hausarrest zu verbüßenden Teils keine Rolle spielt.“ § 152a StVG ist nicht modelliert.
Der Kostenbetrag steht nur im Wortlaut der Verordnung: 22 Euro je angefangenem Kalendertag.

## Befunde

* **Zwei Grenzen (`bewilligung_hoechstens_24_monate`, `liste_hoechstens_12_monate`):** Bewilligt wird der Hausarrest nie, wenn die zu verbüßende oder noch zu verbüßende (voraussichtliche) Strafzeit
  24 Monate übersteigt, und bei den Delikten der Liste in § 156c Abs 1 Z 1 nie über zwölf Monate. Die verhängte Strafe darf länger sein, wenn der Rest nach der voraussichtlichen bedingten Entlassung die
  Grenze nicht übersteigt (sinngemäß § 145 Abs 2; das Modell nimmt die voraussichtliche Strafzeit als Parameter).
* **Sexual- und Terrordelikte (`sexualliste_nie_vor_46`):** Bei Verurteilung nach der Liste des Abs 1a kommt der Hausarrest nie in Betracht, bevor die zeitlichen Voraussetzungen des § 46 Abs 1 StGB
  erfüllt sind (Hälfte, mindestens drei Monate, `StVG.BedingteEntlassung`), und danach nur bei besonderen Gründen der Gewähr.
* **Kostenersatz (`kostenersatz_hoechstens`, `kostenersatz_entfaellt_bei_gefaehrdung`):** Der Kostenersatz beträgt höchstens 22 Euro je angefangenem Kalendertag (2 200 Cent); er entfällt
  insoweit, als er den einfachen Unterhalt gefährden würde. Für 30 Tage sind das höchstens 660 Euro.
* **Ehrliche Rechtsfolge (`Bewilligung`):** Die Prüfung nennt die erste fehlende Voraussetzung (neun Möglichkeiten), nicht ein bloßes „nein“.
* **Fälligkeit und Verzug (`faelligkeit_beispiel`, `verzug_beispiel`):** Die Kosten eines Monats sind bis zum Fünften des Folgemonats zu entrichten; wer länger als einen Monat in Verzug ist, dessen
  Hausarrest ist zu widerrufen (§ 156c Abs 2 Z 3).

## Annahmen (Lesart)

* **Strafzeit der Grenze:** „die zu verbüßende oder noch zu verbüßende Strafzeit“: Parameter ist die Strafzeit, die im Hausarrest zu verbüßen ist (Monate und Tage); „nach sinngemäßer Anwendung
  des § 145 Abs 2 voraussichtlich nicht übersteigen wird“ rechnet das Modell nicht, der Antragsteller gibt die voraussichtliche Strafzeit an.
* **Liste der Delikte:** `Delikt.kurzeListe` sind die Delikte der Liste in Z 1 (§§ 75, 76, 87, 143 Abs 2 StGB), die nicht in Abs 1a stehen; `Delikt.listeAbs1a` die Delikte, die in beiden
  Listen stehen (§ 107b Abs 3a Z 3, §§ 201, 202, 205, 205a, 206, 207, 207a, 207b, 278b bis 278g StGB); `Delikt.andere52a` sind die sonstigen im § 52a Abs 1 StGB genannten Delikte (sexuelle Integrität und Selbstbestimmung sowie
  Delikte gegen Leib und Leben oder die Freiheit, die aus sexuellem Motiv begangen wurden; der Wortlaut des § 52a ist hier nicht abgeglichen, das Modell nimmt die Einteilung als gegeben);
  `Delikt.kurzeListe52a` ist der Fall der Liste der Z 1 (§§ 75, 76, 87, 143 Abs 2 StGB) mit sexuellem Motiv: zwölf Monate und zusätzlich die Gewähr nach Abs 1a Satz 2. Aus Z 1 ergibt sich: Die zwölf Monate gelten für die Liste der Z 1, also für `kurzeListe` und `listeAbs1a`.
* **Kalendertage** (VO § 5 Abs 1): Das Modell zählt jeden Kalendertag, an dem Strafzeit im Hausarrest verbüßt wird (Aufnahme- und Entlassungstag mit); die Zahl ist Parameter.
* **Verzug:** ‚länger als einen Monat in Verzug‘ (§ 156c Abs 2 Z 3 StVG): nach Fälligkeit (Fünfter des Folgemonats) ein Monat mit der Klemmregel (`plusMonate`), der Verzug beginnt am Tag nach Ablauf (Lesart; das Gesetz
  regelt das nicht).
* **Ausgewiesene Sätze:** Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; mehr als die Definition zeigen `kostenersatz_mono` und die Beispiele.
* **Wertungen** (geeignete Unterkunft und Beschäftigung, Einkommen, Versicherungsschutz, Einwilligung, Prognose „nicht missbrauchen“) sind Parameter; die Reihenfolge der Prüfung ist
  Darstellungswahl.

## Nicht modelliert

* Zuständigkeit und Verfahren (§ 156d Abs 1, 3, 4: Zielanstalt, Äußerung der Begutachtungs- und Evaluationsstelle, Opferrechte, Hemmung des Strafantritts), die Bedingungen der Lebensführung
  im Einzelnen (§ 156b Abs 2, VO §§ 3, 4), die Kontrolle und die Betreuung (BewHG § 29c, nicht modelliert), die sinngemäße Geltung der anderen Vorschriften (§ 156b Abs 4),
  der Bescheid über rückständige Kosten und die Ratenzahlung (§ 156b Abs 3a, 3b), Vorhaft und Hausarrest anstelle der Untersuchungshaft (nur der Verordnungstitel).
* Der Beginn des Hausarrests aus dem Entlassungsvollzug (§ 144 Abs 4: vor Beginn des Entlassungsvollzugs prüft die Anstalt, ob die Reststrafe im Hausarrest verbüßt werden kann).
* Der Betrag nach der Verordnung hängt von der Fassung der Verordnung ab; das Modell nennt ihn im Wortlaut der Fassung vom 9. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVG.Hausarrest

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.StVG.Strafzeit

/-- Art der Verurteilung für die Grenzen und die zeitliche Voraussetzung des § 156c Abs 1 Z 1 und Abs 1a StVG. -/
inductive Delikt where
  /-- Keine der genannten Listen. -/
  | allgemein
  /-- In der Liste der Z 1 (§§ 75, 76, 87, 143 Abs 2 StGB), aber nicht in der Liste des Abs 1a und ohne sexuelles Motiv. -/
  | kurzeListe
  /-- Wie `kurzeListe`, aber aus sexuellem Motiv begangen: zugleich eine im § 52a Abs 1 Z 2 StGB genannte Handlung (Abs 1a Satz 2: Gewähr aus besonderen Gründen). -/
  | kurzeListe52a
  /-- In beiden Listen (§ 107b Abs 3a Z 3, §§ 201, 202, 205, 205a, 206, 207, 207a, 207b, 278b bis 278g StGB). -/
  | listeAbs1a
  /-- Eine andere im § 52a Abs 1 StGB genannte strafbare Handlung (Abs 1a Satz 2). -/
  | andere52a
  deriving DecidableEq, Repr

/-- § 156c Abs 1 Z 1 StVG: Die Grenze der Strafzeit in Monaten: zwölf bei den Delikten der Liste der Z 1, sonst 24. -/
def grenzeMonate : Delikt → Nat
  | .kurzeListe | .kurzeListe52a | .listeAbs1a => 12
  | .allgemein | .andere52a => 24

/-- Ein Antrag auf Vollzug im elektronisch überwachten Hausarrest; alle Wertungen sind Parameter, kein Feld hat eine Voreinstellung. -/
structure Antrag where
  /-- Die zu verbüßende oder noch zu verbüßende (voraussichtliche) Strafzeit. -/
  strafzeit : Strafzeit
  /-- Art der Verurteilung. -/
  delikt : Delikt
  /-- Z 2 lit a: eine geeignete Unterkunft im Inland. -/
  unterkunft : Bool
  /-- Z 2 lit b: eine geeignete Beschäftigung. -/
  beschaeftigung : Bool
  /-- Z 2 lit c: Einkommen, mit dem er seinen Lebensunterhalt bestreiten kann. -/
  einkommen : Bool
  /-- Z 2 lit d: Krankenversicherungsschutz und gegebenenfalls Unfallversicherungsschutz. -/
  versicherung : Bool
  /-- Z 3: die schriftliche Einwilligung der mit ihm im gemeinsamen Haushalt lebenden Personen. -/
  einwilligung : Bool
  /-- Z 4: anzunehmen ist, dass er die Vollzugsform nicht missbrauchen wird. -/
  keinMissbrauch : Bool
  /-- Abs 1a Satz 1: Die zeitlichen Voraussetzungen des § 46 Abs 1 StGB sind erfüllt (Hälfte, mindestens drei Monate). -/
  zeitlich46 : Bool
  /-- Abs 1a Satz 2: Aus besonderen Gründen ist Gewähr geboten, dass er den Hausarrest nicht missbrauchen wird. -/
  gewaehr : Bool
  deriving DecidableEq, Repr

/-- Die Voraussetzungen, an denen ein Antrag scheitern kann. -/
inductive Voraussetzung where
  /-- Die Strafzeit übersteigt die Grenze der Z 1. -/
  | strafzeit
  /-- Keine geeignete Unterkunft. -/
  | unterkunft
  /-- Keine geeignete Beschäftigung. -/
  | beschaeftigung
  /-- Kein ausreichendes Einkommen. -/
  | einkommen
  /-- Kein Versicherungsschutz. -/
  | versicherung
  /-- Die Einwilligung der Mitbewohner fehlt. -/
  | einwilligung
  /-- Missbrauch ist zu erwarten (Z 4). -/
  | missbrauch
  /-- Die zeitlichen Voraussetzungen des § 46 Abs 1 StGB sind noch nicht erfüllt (Abs 1a Satz 1). -/
  | zeitlich46
  /-- Die Gewähr aus besonderen Gründen fehlt (Abs 1a Satz 2). -/
  | gewaehr
  deriving DecidableEq, Repr

/-- Die Entscheidung über den Antrag. -/
inductive Bewilligung where
  /-- Der Hausarrest ist zu bewilligen. -/
  | zuBewilligen
  /-- Nicht zu bewilligen: die erste fehlende Voraussetzung. -/
  | nichtZuBewilligen (grund : Voraussetzung)
  deriving DecidableEq, Repr

/-- § 156c Abs 1 und 1a StVG: Die Prüfung des Antrags; Rückgabe der ersten fehlenden Voraussetzung in der Reihenfolge Strafzeit, Z 2 bis 4, Abs 1a. -/
def pruefe (a : Antrag) : Bewilligung :=
  if a.strafzeit.uebersteigt (grenzeMonate a.delikt) then .nichtZuBewilligen .strafzeit
  else if !a.unterkunft then .nichtZuBewilligen .unterkunft
  else if !a.beschaeftigung then .nichtZuBewilligen .beschaeftigung
  else if !a.einkommen then .nichtZuBewilligen .einkommen
  else if !a.versicherung then .nichtZuBewilligen .versicherung
  else if !a.einwilligung then .nichtZuBewilligen .einwilligung
  else if !a.keinMissbrauch then .nichtZuBewilligen .missbrauch
  else if a.delikt == .listeAbs1a && !a.zeitlich46 then .nichtZuBewilligen .zeitlich46
  else if (a.delikt == .listeAbs1a || a.delikt == .andere52a || a.delikt == .kurzeListe52a) && !a.gewaehr then .nichtZuBewilligen .gewaehr
  else .zuBewilligen

/-- § 156b Abs 3 und § 5 Abs 1 der Verordnung: Die Kosten je angefangenem Kalendertag in Cent (22 Euro). -/
def kostenJeTagCent : Nat := 2200

/-- Die Kosten für `tage` angefangene Kalendertage in Cent, bevor der notwendige Unterhalt berücksichtigt wird. -/
def kostenCent (tage : Nat) : Nat := kostenJeTagCent * tage

/-- § 156b Abs 3 Satz 2 StVG: Der Kostenersatz in Cent: die Kosten, soweit der Strafgefangene sie ohne Gefährdung des notwendigen einfachen Unterhalts zahlen kann. `verfuegbarCent` ist der Betrag
    seines Einkommens über dem zu einer einfachen Lebensführung notwendigen Unterhalt (seiner und der Unterhaltsberechtigten); der Wert ist Parameter, das Gesetz nennt keine Zahl. -/
def kostenersatzCent (tage verfuegbarCent : Nat) : Nat := min (kostenCent tage) verfuegbarCent

/-- § 156b Abs 3 Satz 3 StVG: Die Kosten eines Monats sind bis zum Fünften des Folgemonats zu entrichten: der Fälligkeitstag (der Fünfte des Folgemonats). -/
def faelligkeit (jahr monat : Nat) : Datum :=
  if monat = 12 then ⟨jahr + 1, 1, 5⟩ else ⟨jahr, monat + 1, 5⟩

/-- § 156c Abs 2 Z 3 StVG: Der Strafgefangene ist länger als einen Monat in Verzug: Der Stichtag `heute` liegt nach `plusMonate faellig 1` (Lesart). -/
def verzugWiderruf (faellig : Datum) (heute : Tag) : Bool := decide (Datum.toTag (plusMonate faellig 1) < heute)

/-- § 156c Abs 2 Z 2 StVG: Widerruf bei schwerwiegendem Verstoß oder bei Verstoß trotz förmlicher Mahnung (jeweils Wertungen als Parameter). -/
def verstossWiderruf (schwerwiegend trotzMahnung : Bool) : Bool := schwerwiegend || trotzMahnung

/-- § 156c Abs 1 Z 1 StVG: Bewilligt wird der Hausarrest nie bei einer (zu verbüßenden oder voraussichtlich noch zu verbüßenden) Strafzeit über 24 Monaten (ausgewiesen: entfaltet die Definition). -/
theorem bewilligung_hoechstens_24_monate (a : Antrag) (h : pruefe a = .zuBewilligen) : a.strafzeit.uebersteigt 24 = false := by
  unfold pruefe at h
  split at h
  · simp at h
  · have h1 : ¬ (a.strafzeit.uebersteigt (grenzeMonate a.delikt) = true) := by assumption
    have h2 : grenzeMonate a.delikt ≤ 24 := by cases a.delikt <;> simp [grenzeMonate]
    unfold Strafzeit.uebersteigt at h1 ⊢
    simp at h1 ⊢
    omega

/-- § 156c Abs 1 Z 1 StVG: Bei den Delikten der Liste (`kurzeListe`, `kurzeListe52a`, `listeAbs1a`) nie bei mehr als zwölf Monaten (ausgewiesen: entfaltet die Definition). -/
theorem liste_hoechstens_12_monate (a : Antrag) (hd : a.delikt = .kurzeListe ∨ a.delikt = .listeAbs1a ∨ a.delikt = .kurzeListe52a) (h : pruefe a = .zuBewilligen) :
    a.strafzeit.uebersteigt 12 = false := by
  unfold pruefe at h
  split at h
  · simp at h
  · have h1 : ¬ (a.strafzeit.uebersteigt (grenzeMonate a.delikt) = true) := by assumption
    have h2 : grenzeMonate a.delikt = 12 := by rcases hd with hd | hd | hd <;> simp [hd, grenzeMonate]
    rw [h2] at h1
    simpa using h1

/-- § 156c Abs 1a StVG: Bei der Liste des Abs 1a nie vor den zeitlichen Voraussetzungen des § 46 Abs 1 StGB und nie ohne Gewähr aus besonderen Gründen (ausgewiesen: entfaltet die Definition). -/
theorem sexualliste_nie_vor_46 (a : Antrag) (hd : a.delikt = .listeAbs1a) (h : pruefe a = .zuBewilligen) : a.zeitlich46 = true ∧ a.gewaehr = true := by
  unfold pruefe at h
  rw [hd] at h
  repeat' split at h
  all_goals simp_all

/-- § 156c Abs 1 Z 2 bis 4 StVG: Fehlt eine dieser Voraussetzungen, wird der Hausarrest nie bewilligt (Beispiel: keine Unterkunft; ausgewiesen: entfaltet die Definition). -/
theorem ohne_unterkunft_nie_bewilligt (a : Antrag) (h : a.unterkunft = false) : pruefe a ≠ .zuBewilligen := by
  unfold pruefe
  repeat' split
  all_goals simp_all

/-- § 156b Abs 3 und § 5 Abs 1 der Verordnung: Der Kostenersatz beträgt höchstens 22 Euro je angefangenem Kalendertag (ausgewiesen: entfaltet die Definition). -/
theorem kostenersatz_hoechstens (tage v : Nat) : kostenersatzCent tage v ≤ 2200 * tage := by
  unfold kostenersatzCent kostenCent kostenJeTagCent
  omega

/-- § 156b Abs 3 Satz 2 StVG: Reicht das Einkommen nicht über den notwendigen Unterhalt hinaus, ist nichts zu ersetzen (ausgewiesen: entfaltet die Definition). -/
theorem kostenersatz_entfaellt_bei_gefaehrdung (tage : Nat) : kostenersatzCent tage 0 = 0 := by
  unfold kostenersatzCent
  simp

/-- Mehr Tage kosten nie weniger: Der Kostenersatz wächst mit den Tagen (bei gleichem verfügbarem Betrag). -/
theorem kostenersatz_mono (a b v : Nat) (h : a ≤ b) : kostenersatzCent a v ≤ kostenersatzCent b v := by
  unfold kostenersatzCent kostenCent kostenJeTagCent
  omega

/-- Ein Antrag, der alle Voraussetzungen erfüllt (zur Nicht-Leerheit der Sätze): Strafzeit von 12 Monaten, allgemeines Delikt. -/
def antragBeispiel : Antrag :=
  { strafzeit := { monate := 12 }, delikt := .allgemein, unterkunft := true, beschaeftigung := true, einkommen := true,
    versicherung := true, einwilligung := true, keinMissbrauch := true, zeitlich46 := false, gewaehr := false }

/-- Beispiele zu `pruefe`: jeder Ausgang kommt vor (bewilligt; Strafzeit zu lang bei 24 Monaten und einem Tag; bei der Liste schon bei 12 Monaten und einem Tag; ohne Unterkunft; Missbrauchsprognose;
    Liste des Abs 1a ohne § 46 und ohne Gewähr; Liste der Z 1 mit sexuellem Motiv: Gewähr nötig und weiter zwölf Monate). -/
theorem pruefe_beispiele :
    pruefe antragBeispiel = .zuBewilligen ∧
    pruefe { antragBeispiel with strafzeit := { monate := 24 } } = .zuBewilligen ∧
    pruefe { antragBeispiel with strafzeit := { monate := 24, tage := 1 } } = .nichtZuBewilligen .strafzeit ∧
    pruefe { antragBeispiel with delikt := .kurzeListe, strafzeit := { monate := 12, tage := 1 } } = .nichtZuBewilligen .strafzeit ∧
    pruefe { antragBeispiel with delikt := .kurzeListe } = .zuBewilligen ∧
    pruefe { antragBeispiel with unterkunft := false } = .nichtZuBewilligen .unterkunft ∧
    pruefe { antragBeispiel with keinMissbrauch := false } = .nichtZuBewilligen .missbrauch ∧
    pruefe { antragBeispiel with delikt := .listeAbs1a } = .nichtZuBewilligen .zeitlich46 ∧
    pruefe { antragBeispiel with delikt := .listeAbs1a, zeitlich46 := true } = .nichtZuBewilligen .gewaehr ∧
    pruefe { antragBeispiel with delikt := .listeAbs1a, zeitlich46 := true, gewaehr := true } = .zuBewilligen ∧
    pruefe { antragBeispiel with delikt := .andere52a } = .nichtZuBewilligen .gewaehr ∧
    pruefe { antragBeispiel with delikt := .kurzeListe52a } = .nichtZuBewilligen .gewaehr ∧
    pruefe { antragBeispiel with delikt := .kurzeListe52a, gewaehr := true } = .zuBewilligen ∧
    pruefe { antragBeispiel with delikt := .kurzeListe52a, gewaehr := true, strafzeit := { monate := 12, tage := 1 } } = .nichtZuBewilligen .strafzeit := by
  decide

/-- Nicht-Leerheit der Sätze: Die Voraussetzungen von `bewilligung_hoechstens_24_monate` und `liste_hoechstens_12_monate` werden vom Beispiel erfüllt. -/
theorem saetze_nicht_leer :
    pruefe antragBeispiel = .zuBewilligen ∧ antragBeispiel.strafzeit.uebersteigt 24 = false ∧ antragBeispiel.strafzeit.uebersteigt 12 = false ∧
    pruefe { antragBeispiel with delikt := .kurzeListe } = .zuBewilligen := by
  decide

/-- Beispiele zu den Kosten: 30 Kalendertage kosten 66 000 Cent (660 Euro); ist nur 20 000 Cent über dem Unterhalt verfügbar, sind 20 000 Cent zu ersetzen; bei null nichts. Die Kosten des Monats Februar 2027
    sind bis zum 5. März 2027 fällig, die des Dezembers 2026 bis zum 5. Jänner 2027; Verzug länger als einen Monat nach dem 5. März 2027 besteht ab dem 6. April 2027. -/
theorem kosten_beispiele :
    kostenCent 30 = 66000 ∧ kostenersatzCent 30 20000 = 20000 ∧ kostenersatzCent 30 100000 = 66000 ∧ kostenersatzCent 30 0 = 0 := by
  decide

/-- Fälligkeit (Beispiel). -/
theorem faelligkeit_beispiel : faelligkeit 2027 2 = ⟨2027, 3, 5⟩ ∧ faelligkeit 2026 12 = ⟨2027, 1, 5⟩ := by
  decide

/-- Verzug (Beispiel): Fällig am 5. März 2027, Verzug länger als einen Monat: am 5. April 2027 noch nicht, am 6. April 2027 ja. -/
theorem verzug_beispiel :
    verzugWiderruf ⟨2027, 3, 5⟩ (tagNr 2027 4 5) = false ∧ verzugWiderruf ⟨2027, 3, 5⟩ (tagNr 2027 4 6) = true := by
  decide

end AustrianLawLean.StVG.Hausarrest
