import AustrianLawLean.Grundlagen.Datum

/-!
# Gelegenheitsverkehr: Strafen, Mindeststrafen, Verfall, Verantwortliche (§§ 15, 15a GelverkG 1996)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Gelegenheitsverkehrs-Gesetz 1996 (GelverkG) § 15 (`NOR40242619`, ab 18. März 2022), § 15a (`NOR40270584`, ab 24. Oktober 2025). Eine Abfrage mit Datum
1. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Ein Tatbestand „Fahrtenbegrenzung“ oder eine Strafe dafür steht im geltenden Gesetz nicht.

Zitate:
* **§ 15 Abs 1 GelverkG** (Anfang): „Abgesehen von gemäß dem V. Hauptstück der GewO 1994 zu ahndenden Verwaltungsübertretungen begeht eine Verwaltungsübertretung, die mit einer Geldstrafe bis zu 7 267 Euro zu ahnden ist,
  wer als Unternehmer 1. die Zahl der Fahrzeuge ohne Genehmigung gemäß § 4 Abs. 2 vermehrt; 2. § 10 zuwiderhandelt; 3. eine Beförderung gemäß § 11 Abs. 1 Z 2 ohne die erforderliche Genehmigung durchführt; 4. die gemäß
  § 14 festgelegten Tarife nicht einhält; 5. andere als die in Z 1 bis 4 genannten Gebote oder Verbote dieses Bundesgesetzes oder der auf Grund dieses Bundesgesetzes erlassenen Verordnungen nicht einhält;“
* **§ 15 Abs 2 GelverkG:** „Bei Verwaltungsübertretungen gemäß Abs. 1 Z 1, 4, 6 und 8 sowie bei Verwaltungsübertretungen gemäß Abs. 1 Z 2, wenn es sich um Zuwiderhandlungen gegen § 10 Abs. 2 handelt, hat die Geldstrafe
  mindestens 363 Euro zu betragen. Bei Verwaltungsübertretungen gemäß Abs. 1 Z 3 und 7 sowie bei Verwaltungsübertretungen gemäß § 366 Abs. 1 Z 1 der Gewerbeordnung 1994 hat die Geldstrafe mindestens 1 453 Euro zu
  betragen.“
* **§ 15 Abs 3 GelverkG:** „Bei Verwaltungsübertretungen gemäß Abs. 1 Z 4 ist das gewährte unzulässige Entgelt für verfallen zu erklären.“
* **§ 15 Abs 4 GelverkG:** „Strafbar nach Abs. 1 Z 3, 6 und 8 ist ein Unternehmer auch dann, wenn er die Verpflichtungen im Ausland verletzt. Örtlich zuständig ist diesfalls jene Behörde, in deren Sprengel der Lenker im
  Zuge einer Straßenkontrolle betreten wird, sonst jene Behörde, in deren Sprengel der Grenzübertritt in das Bundesgebiet erfolgte.“
* **§ 15 Abs 5 GelverkG** (Anfang): „Eine Verwaltungsübertretung, die mit einer Geldstrafe bis zu 726 Euro zu ahnden ist, begeht, wer als Lenker 1. Gebote oder Verbote dieses Bundesgesetzes oder der auf Grund dieses
  Bundesgesetzes erlassenen Verordnungen nicht einhält;“
* **§ 15 Abs 6 GelverkG** (Satz 1): „Wurde die Bestellung eines Geschäftsführers nach § 39 der Gewerbeordnung 1994 oder nach anderen Verwaltungsvorschriften genehmigt, so ist der Geschäftsführer strafrechtlich verantwortlich
  und sind Strafen gegen ihn zu verhängen.“
* **§ 15 Abs 7 GelverkG:** „Wer als selbstständiger Kraftfahrer 1. die wöchentliche Höchstarbeitszeit gemäß § 18c überschreitet, 2. die gemäß § 18d vorgeschriebenen Ruhepausen nicht einhält, 3. an Tagen, an denen er
  Nachtarbeit leistet, die gemäß § 18e Abs. 1 erlaubte Tagesarbeitszeit überschreitet oder 4. geleistete Nachtarbeit nicht gemäß § 18e Abs. 2 ausgleicht, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe von
  72 Euro bis 1 815 Euro, im Wiederholungsfall von 145 Euro bis 1 815 Euro zu bestrafen.“
* **§ 15 Abs 8 GelverkG:** „Wer als selbstständiger Kraftfahrer die Aufzeichnungs- oder Aufbewahrungspflicht gemäß § 18f verletzt, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe von 72 Euro bis 1 000 Euro,
  im Wiederholungsfall von 145 Euro bis 1 500 Euro zu bestrafen.“
* **§ 15 Abs 9 GelverkG:** „Wer als Lenker einen Schülertransport (§ 106 Abs. 10 KFG) durchführt, obwohl der Alkoholgehalt seines Blutes mehr als 0,1 g/l (0,1 Promille) oder der Alkoholgehalt seiner Atemluft mehr als 0,05
  mg/l beträgt, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe von 363 Euro bis zu 2180 Euro zu bestrafen, sofern nicht auch ein Verstoß gegen die §§ 37 Abs. 3 Z 3 oder 37a FSG oder gegen § 99 Abs. 1 bis 1b
  StVO 1960 vorliegt.“
* **§ 15a GelverkG:** „Bei Verdacht einer Übertretung des Unternehmers gilt für die Einhebung einer vorläufigen Sicherheit im Sinne des § 37a VStG der Lenker als Vertreter des Unternehmers, falls nicht dieser selbst oder ein
  von ihm bestellter Vertreter bei den Amtshandlungen anwesend ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GelVerkG 1996 §15" --gericht Vwgh` (17 Treffer, die ersten zehn gesehen). Ra 2020/03/0074 (§ 11, siehe `GelverkG.Ausuebung`) und Ra 2016/04/0002 (Z 1, siehe `GelverkG.Konzession`) sind in den
dortigen Modulen verwendet. Die übrigen gesehenen Entscheidungen (2005 bis 2015) betreffen § 15 Abs 1 Z 6 in der früheren Fassung (Verstoß gegen die Betriebsordnung eines Landes) oder § 15 Abs 5 Z 1, nicht die heutigen
Strafrahmen. Zu den Beträgen, Mindeststrafen und zum Verfall wurde kein Rechtssatz gefunden; das Modell übernimmt keine Regel aus der Rechtsprechung.

## Annahmen (Lesart)

* **Beträge in Cent:** Alle Beträge stehen im Gesetz in Euro; das Modell rechnet in Cent (`1 Euro = 100 Cent`), damit keine Rundung nötig ist.
* **Z 2 mit Mindeststrafe (Abs 2 Satz 1):** Die Mindeststrafe von 363 Euro gilt für Zuwiderhandlungen gegen § 10 Abs 2 (Platzvergabe beim Mietwagen-Gewerbe), nicht für die übrigen Fälle der Z 2 (§ 10 Abs 1, 5, 6). Das Modell
  trennt deshalb `Tatbestand.platzvergabe` von `Tatbestand.zehnSonst`.
* **Z 5 (Auffangtatbestand):** Z 5 hat nach dem Wortlaut keine Mindeststrafe (sie wird in Abs 2 nicht genannt): Rahmen 0 bis 7 267 Euro.
* **Verfall (Abs 3):** „das gewährte unzulässige Entgelt“ ist nicht beziffert: Das Modell sagt nur, dass der Verfall auszusprechen ist, nicht in welcher Höhe (der gesamte Fahrpreis oder nur der unzulässige Nachlass:
  **Lesart**, nicht entschieden).
* **Wiederholungsfall (Abs 7, 8):** Was ein Wiederholungsfall ist, sagt das Gesetz nicht; das Modell nimmt ihn als Parameter.
* **Abs 9 mit Verweis:** „sofern nicht auch ein Verstoß … vorliegt“ ist als Subsidiarität gelesen (der Rahmen des Abs 9 gilt nicht, wenn der Verstoß nach FSG oder StVO vorliegt), nicht als Konkurrenzregel: **Lesart**; das Modell
  prüft nur den Rahmen.

## Befunde

* **Rahmen und höchste Mindeststrafe (`mindeststrafe_hoechstens_hoechststrafe`, `hoechste_mindeststrafe`; beide nur Tabellenproben, ausgewiesen):** In keinem Fall liegt die Mindeststrafe über der Höchststrafe; die höchste Mindeststrafe von 1 453 Euro gilt nur für die
  Beförderung ohne Genehmigung (Z 3), Verstöße gegen das Unionsrecht (Z 7) und § 366 Abs 1 Z 1 GewO.
* **Kraftfahrer-Rahmen steigen im Wiederholungsfall (`wiederholung_hebt_untergrenze`):** Bei Abs 7 und Abs 8 hebt der Wiederholungsfall die Untergrenze von 72 auf 145 Euro; die Obergrenze bleibt bei Abs 7 gleich, bei
  Abs 8 steigt sie von 1 000 auf 1 500 Euro.
* **Lenker und Unternehmer (`lenker_rahmen_kleiner_als_unternehmer`):** Der Höchstbetrag für Lenker (726 Euro) liegt unter dem für Unternehmer (7 267 Euro).
* **Verfall nur bei Tarifverstoß (`verfall_nur_bei_tarifverstoss`, Definitionssatz, ausgewiesen):** Nur Z 4 löst den Verfall aus.

## Nicht modelliert

* Die Ersatzfreiheitsstrafe, die Strafbemessung nach § 19 VStG, die Verjährung (§ 31 VStG), das Kumulationsprinzip (§ 22 VStG), die Verwaltungsübertretungen nach dem V. Hauptstück der GewO 1994 (§ 366 GewO ist nur als
  Verweis für die Mindeststrafe aufgenommen), § 15 Abs 1 Z 6 bis 8 nur in den Rahmen, nicht im Tatbestand; Abs 10 (Ausbildungsstätten, Strafe nach § 23 Abs 10 GütbefG).
* Die Verständigung der Niederlassungsbehörde bei schwerstem Verstoß (Abs 4 Satz 3), die vorläufige Sicherheit im Einzelnen (§ 37a VStG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GelverkG.Strafen

/-- Die Tatbestände des § 15 GelverkG, soweit sie sich im Strafrahmen unterscheiden. -/
inductive Tatbestand where
  /-- Abs 1 Z 1: Zahl der Fahrzeuge ohne Genehmigung nach § 4 Abs 2 vermehrt. -/
  | fahrzeugzahl
  /-- Abs 1 Z 2: Zuwiderhandlung gegen § 10 Abs 2 (Platzvergabe beim Mietwagen-Gewerbe). -/
  | platzvergabe
  /-- Abs 1 Z 2: Zuwiderhandlung gegen § 10 Abs 1, 5 oder 6. -/
  | zehnSonst
  /-- Abs 1 Z 3: Beförderung nach § 11 Abs 1 Z 2 ohne Genehmigung. -/
  | beforderungOhneGenehmigung
  /-- Abs 1 Z 4: Tarife nach § 14 nicht eingehalten. -/
  | tarifverstoss
  /-- Abs 1 Z 5: andere Gebote und Verbote. -/
  | sonstigesGebot
  /-- Abs 1 Z 6: beglaubigte Abschrift der Gemeinschaftslizenz oder Fahrtenblatt nicht mitgeführt. -/
  | gemeinschaftslizenz
  /-- Abs 1 Z 7: sonstige Gebote der Verordnungen (EG) Nr. 1071/09 und 1073/09 oder anderes Unionsrecht. -/
  | unionsrecht
  /-- Abs 1 Z 8: Genehmigungen oder Nachweise nach Abkommen nicht mitgeführt. -/
  | abkommensnachweise
  /-- § 366 Abs 1 Z 1 GewO 1994 (nur als Verweis in Abs 2 Satz 2). -/
  | gewO366
  /-- Abs 5: Übertretung durch den Lenker. -/
  | lenker
  /-- Abs 7: Arbeitszeit, Ruhepausen, Nachtarbeit des selbstständigen Kraftfahrers. -/
  | kraftfahrerArbeitszeit
  /-- Abs 8: Aufzeichnungs- und Aufbewahrungspflicht des selbstständigen Kraftfahrers. -/
  | kraftfahrerAufzeichnung
  /-- Abs 9: Schülertransport mit Alkohol (über 0,1 Promille Blut oder 0,05 mg/l Atemluft). -/
  | schuelertransportAlkohol
  deriving DecidableEq, Repr

/-- Ein Strafrahmen in Cent. -/
structure Rahmen where
  /-- Untergrenze (Mindeststrafe) in Cent. -/
  von : Nat
  /-- Obergrenze in Cent. -/
  bis : Nat
  deriving DecidableEq, Repr

/-- § 15 GelverkG: Der Strafrahmen eines Tatbestandes in Cent; `wiederholung` ist für Abs 7 und 8 maßgeblich (Lesart zum Begriff siehe Dateikopf). -/
def rahmen (t : Tatbestand) (wiederholung : Bool) : Rahmen :=
  match t with
  | .fahrzeugzahl | .tarifverstoss | .gemeinschaftslizenz | .abkommensnachweise | .platzvergabe => ⟨36300, 726700⟩
  | .zehnSonst | .sonstigesGebot => ⟨0, 726700⟩
  | .beforderungOhneGenehmigung | .unionsrecht | .gewO366 => ⟨145300, 726700⟩
  | .lenker => ⟨0, 72600⟩
  | .kraftfahrerArbeitszeit => if wiederholung then ⟨14500, 181500⟩ else ⟨7200, 181500⟩
  | .kraftfahrerAufzeichnung => if wiederholung then ⟨14500, 150000⟩ else ⟨7200, 100000⟩
  | .schuelertransportAlkohol => ⟨36300, 218000⟩

/-- Ergebnis der Prüfung einer Geldstrafe gegen den Rahmen. -/
inductive Strafpruefung where
  /-- Die Geldstrafe liegt im Rahmen. -/
  | imRahmen
  /-- Die Geldstrafe liegt unter der Mindeststrafe. -/
  | unterMindeststrafe
  /-- Die Geldstrafe überschreitet die Höchststrafe. -/
  | ueberHoechststrafe
  deriving DecidableEq, Repr

/-- § 15 GelverkG: Prüft eine Geldstrafe (Cent) gegen den Rahmen des Tatbestandes. -/
def pruefeStrafe (t : Tatbestand) (wiederholung : Bool) (cent : Nat) : Strafpruefung :=
  if cent < (rahmen t wiederholung).von then .unterMindeststrafe
  else if (rahmen t wiederholung).bis < cent then .ueberHoechststrafe
  else .imRahmen

/-- (Tabellenprobe, ausgewiesen: prüft jede Zeile von `rahmen`, beweist nichts über das Gesetz hinaus.) Befund: Bei keinem Tatbestand liegt die Mindeststrafe über der Höchststrafe. -/
theorem mindeststrafe_hoechstens_hoechststrafe (t : Tatbestand) (w : Bool) : (rahmen t w).von ≤ (rahmen t w).bis := by
  cases t <;> cases w <;> simp [rahmen]

/-- (Definitionssatz, ausgewiesen: entfaltet `rahmen`.) Befund: Die höchste Mindeststrafe (145 300 Cent = 1 453 Euro) trifft nur die Tatbestände nach Z 3, Z 7 und § 366 Abs 1 Z 1 GewO. -/
theorem hoechste_mindeststrafe (t : Tatbestand) (w : Bool) : (rahmen t w).von = 145300 ↔
    (t = .beforderungOhneGenehmigung ∨ t = .unionsrecht ∨ t = .gewO366) := by
  cases t <;> cases w <;> simp [rahmen]

/-- (Definitionssatz, ausgewiesen: entfaltet `rahmen`.) Befund: Beim selbstständigen Kraftfahrer hebt der Wiederholungsfall die Untergrenze von 7 200 auf 14 500 Cent; die Obergrenze bleibt bei Abs 7 gleich und steigt bei Abs 8 von 100 000 auf 150 000 Cent. -/
theorem wiederholung_hebt_untergrenze :
    (rahmen .kraftfahrerArbeitszeit false).von = 7200 ∧ (rahmen .kraftfahrerArbeitszeit true).von = 14500 ∧
    (rahmen .kraftfahrerArbeitszeit false).bis = (rahmen .kraftfahrerArbeitszeit true).bis ∧
    (rahmen .kraftfahrerAufzeichnung false).bis = 100000 ∧ (rahmen .kraftfahrerAufzeichnung true).bis = 150000 := by
  decide

/-- (Definitionssatz, ausgewiesen: entfaltet `rahmen`.) Befund: Der Höchstbetrag für Lenker (72 600 Cent) liegt unter dem für Unternehmer (726 700 Cent). -/
theorem lenker_rahmen_kleiner_als_unternehmer : (rahmen .lenker false).bis < (rahmen .tarifverstoss false).bis := by
  decide

/-- Beispiele: Unzulässige Platzvergabe: 36 299 Cent zu wenig, 36 300 genügt; Beförderung ohne Genehmigung: 100 000 Cent zu wenig, 145 300 genügt, 726 701 zu viel; Lenker: 72 600 genügt, 72 601 zu viel; Kraftfahrer
(Abs 7, erstmals): 7 200 genügt, 7 199 zu wenig; im Wiederholungsfall genügt 7 200 nicht. -/
theorem strafe_beispiele :
    pruefeStrafe .platzvergabe false 36299 = .unterMindeststrafe ∧ pruefeStrafe .platzvergabe false 36300 = .imRahmen ∧
    pruefeStrafe .beforderungOhneGenehmigung false 100000 = .unterMindeststrafe ∧ pruefeStrafe .beforderungOhneGenehmigung false 145300 = .imRahmen ∧
    pruefeStrafe .beforderungOhneGenehmigung false 726701 = .ueberHoechststrafe ∧
    pruefeStrafe .lenker false 72600 = .imRahmen ∧ pruefeStrafe .lenker false 72601 = .ueberHoechststrafe ∧
    pruefeStrafe .kraftfahrerArbeitszeit false 7200 = .imRahmen ∧ pruefeStrafe .kraftfahrerArbeitszeit false 7199 = .unterMindeststrafe ∧
    pruefeStrafe .kraftfahrerArbeitszeit true 7200 = .unterMindeststrafe ∧
    pruefeStrafe .sonstigesGebot false 0 = .imRahmen ∧ pruefeStrafe .schuelertransportAlkohol false 218001 = .ueberHoechststrafe := by
  decide

/-- § 15 Abs 3 GelverkG: Bei Übertretungen nach Abs 1 Z 4 (Tarifverstoß) ist das gewährte unzulässige Entgelt für verfallen zu erklären (Höhe: Lesart, siehe Dateikopf). -/
def verfallZuErklaeren (t : Tatbestand) : Bool := decide (t = .tarifverstoss)

/-- (Definitionssatz, ausgewiesen: entfaltet `verfallZuErklaeren`.) Befund: Nur der Tarifverstoß löst den Verfall aus. -/
theorem verfall_nur_bei_tarifverstoss (t : Tatbestand) : verfallZuErklaeren t = true ↔ t = .tarifverstoss := by
  simp [verfallZuErklaeren]

/-- § 15 Abs 4 Satz 1 GelverkG: Strafbar ist der Unternehmer auch bei Verletzung im Ausland, aber nur bei Abs 1 Z 3, 6 und 8. -/
def auchImAuslandStrafbar (t : Tatbestand) : Bool :=
  decide (t = .beforderungOhneGenehmigung ∨ t = .gemeinschaftslizenz ∨ t = .abkommensnachweise)

/-- Die örtlich zuständige Behörde bei Verletzung im Ausland (Abs 4 Satz 2). -/
inductive Zustaendigkeit where
  /-- Die Behörde, in deren Sprengel der Lenker im Zuge einer Straßenkontrolle betreten wird. -/
  | kontrollort
  /-- Sonst die Behörde, in deren Sprengel der Grenzübertritt in das Bundesgebiet erfolgte. -/
  | grenzuebertritt
  deriving DecidableEq, Repr

/-- § 15 Abs 4 Satz 2 GelverkG: Der Lenker wurde im Zuge einer Straßenkontrolle betreten oder nicht. -/
def zustaendigeBehoerde (lenkerBeiStrassenkontrolle : Bool) : Zustaendigkeit :=
  if lenkerBeiStrassenkontrolle then .kontrollort else .grenzuebertritt

/-- Beispiele: Eine Beförderung ohne Genehmigung ist auch bei Verletzung im Ausland strafbar, ein Tarifverstoß nicht; ohne Straßenkontrolle entscheidet der Grenzübertritt. -/
theorem ausland_beispiele :
    auchImAuslandStrafbar .beforderungOhneGenehmigung = true ∧ auchImAuslandStrafbar .tarifverstoss = false ∧
    auchImAuslandStrafbar .gemeinschaftslizenz = true ∧ auchImAuslandStrafbar .abkommensnachweise = true ∧
    zustaendigeBehoerde true = .kontrollort ∧ zustaendigeBehoerde false = .grenzuebertritt := by
  decide

/-- Wer ist strafrechtlich verantwortlich (§ 15 Abs 6)? -/
inductive Verantwortlicher where
  /-- Der Gewerbetreibende. -/
  | gewerbetreibender
  /-- Der genehmigte Geschäftsführer (Abs 6 Satz 1) oder Filialgeschäftsführer für „seine“ Betriebsstätte (Satz 2). -/
  | geschaeftsfuehrer
  deriving DecidableEq, Repr

/-- § 15 Abs 6 GelverkG: Ist die Bestellung eines Geschäftsführers nach § 39 GewO 1994 oder einer anderen Verwaltungsvorschrift genehmigt, ist er strafrechtlich verantwortlich und gegen ihn sind Strafen zu verhängen. -/
def verantwortlicher (geschaeftsfuehrerGenehmigt : Bool) : Verantwortlicher :=
  if geschaeftsfuehrerGenehmigt then .geschaeftsfuehrer else .gewerbetreibender

/-- Wer gilt für die Einhebung einer vorläufigen Sicherheit als Vertreter des Unternehmers? -/
inductive Sicherheitsempfaenger where
  /-- Der Unternehmer selbst. -/
  | unternehmer
  /-- Ein von ihm bestellter Vertreter. -/
  | bestellterVertreter
  /-- Der Lenker (§ 15a). -/
  | lenker
  deriving DecidableEq, Repr

/-- § 15a GelverkG: Bei Verdacht einer Übertretung des Unternehmers gilt für die vorläufige Sicherheit (§ 37a VStG) der Lenker als Vertreter, wenn weder der Unternehmer noch ein bestellter Vertreter anwesend ist. -/
def vertreterBeiSicherheit (unternehmerAnwesend vertreterAnwesend : Bool) : Sicherheitsempfaenger :=
  if unternehmerAnwesend then .unternehmer else if vertreterAnwesend then .bestellterVertreter else .lenker

/-- Beispiele zu Abs 6 und § 15a. -/
theorem verantwortliche_beispiele :
    verantwortlicher true = .geschaeftsfuehrer ∧ verantwortlicher false = .gewerbetreibender ∧
    vertreterBeiSicherheit false false = .lenker ∧ vertreterBeiSicherheit true false = .unternehmer ∧
    vertreterBeiSicherheit false true = .bestellterVertreter := by
  decide

end AustrianLawLean.GelverkG.Strafen
