import AustrianLawLean.VfGG.Eingabengebuehr

/-!
# Eingabengebühr beim Verwaltungsgerichtshof (§ 24a VwGG, § 61 VwGG, § 64 Abs 3 ZPO)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, Verwaltungsgerichtshofgesetz 1985 (Gesetzesnummer 10000795).
§ 24a (`NOR40270770`, seit 25. Juli 2025); § 79 Abs 28 und 29 (`NOR40270771`); § 61 (`NOR40189080`). Frühere
Fassungen des § 24a mit `--datum`: bis 30. Juni 2025 `NOR40262713` (240 Euro), 1. bis 24. Juli 2025 `NOR40269426` (340
Euro mit der alten Verordnungsermächtigung). Eine künftige Fassung ist nicht kundgemacht: `--datum 2027-06-01`
liefert `NOR40270770`. Zivilprozessordnung § 64 (`NOR40243638`). Das Modul baut auf
`AustrianLawLean.VfGG.Eingabengebuehr` auf (derselbe Wortlaut in Z 1; dort stehen auch die Zitate zu § 64 ZPO).

Zitate:
* **§ 24a Eingangssatz und Z 1 VwGG:** „Für Revisionen, Fristsetzungsanträge und Anträge auf Wiederaufnahme des
  Verfahrens und auf Wiedereinsetzung in den vorigen Stand einschließlich der Beilagen ist nach Maßgabe der
  folgenden Bestimmungen eine Eingabengebühr zu entrichten: 1. Die Gebühr beträgt 340 Euro. Der Bundeskanzler und
  der Bundesminister für Finanzen werden ermächtigt, zur Abgeltung der Inflation diesen Gebührensatz zu erhöhen.“
  Der Rest der Z 1 (Berechnung aus dem Verbraucherpreisindex 2020, Rundung auf ganze Euro) lautet wie § 17a Z 1 VfGG.
* **§ 24a Z 2 VwGG:** „Gebietskörperschaften und, in Angelegenheiten des Art. 130 Abs. 1a B-VG, Untersuchungsausschüsse
  des Nationalrates bzw. deren Vorsitzende sowie, in Angelegenheiten betreffend Verarbeitungen gemäß § 35a Abs. 1 oder
  gegebenenfalls Abs. 2 des Datenschutzgesetzes – DSG, BGBl. I Nr. 165/1999, die für diese Verarbeitungen
  Verantwortlichen sind von der Entrichtung der Gebühr befreit.“
* **§ 24a Z 3 VwGG:** „Die Gebührenschuld entsteht im Zeitpunkt der Überreichung der Eingabe oder, wenn diese im Weg
  des elektronischen Rechtsverkehrs eingebracht wird, mit dem Zeitpunkt der Einbringung beim Verwaltungsgerichtshof
  gemäß § 75 Abs. 1. Die Gebühr wird mit diesem Zeitpunkt fällig.“
* **§ 24a Z 6 VwGG:** „Für die Erhebung der Gebühr (Z 4 und 5) ist das Finanzamt Österreich zuständig.“
* **§ 24a Z 7 VwGG:** „Im Übrigen sind auf die Gebühr die Bestimmungen des Gebührengesetzes 1957, BGBl. Nr. 267/1957,
  über Eingaben mit Ausnahme der §§ 11 Z 1 und 14 anzuwenden.“
* **§ 79 Abs 28 VwGG:** „§ 24a Z 1 tritt mit 1. Juli 2025 in Kraft und ist auf Eingaben anzuwenden, für die die
  Gebührenschuld nach dem 30. Juni 2025 entsteht.“
* **§ 79 Abs 29 VwGG:** „§ 18 Abs. 4 und § 24a Z 1 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl.
  I Nr. 50/2025, treten mit Ablauf des Tages der Kundmachung des genannten Bundesgesetzes in Kraft. § 24a Z 1
  erster Satz ist auf Eingaben anzuwenden, für die die Gebührenschuld nach Ablauf dieses Tages entsteht.“
* **§ 24a Z 1 VwGG bis 30. Juni 2025** (`NOR40262713`): „1. Die Gebühr beträgt 240 Euro.“
* **§ 61 Abs 1 VwGG:** „Soweit im Folgenden nicht anderes bestimmt ist, sind die Voraussetzungen und die Wirkungen
  der Bewilligung der Verfahrenshilfe nach den Vorschriften der Zivilprozessordnung – ZPO, RGBl. Nr. 113/1895, zu
  beurteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VwGG §24a" --gericht Vwgh --anzahl 20 --text` (39 Treffer, die ersten zwanzig gesichtet):
* **VwGH Fr 2025/18/0011, 21. 10. 2025** (`ECLI:AT:VWGH:2025:FR2025180011.F01`), Rechtssatz: „Liegt nur ein
  (gemeinsamer) Fristsetzungsantrag vor, war die Gebühr nach § 24a VwGG nur einmal zu entrichten und daher auch nur
  einmal zuzuerkennen (vgl. in diesem Sinn VwGH 21.11.2023, Fr 2023/18/0021 bis 0025).“ Dazu `AustrianLawLean.Praxisfaelle.EingabengebuehrFristsetzung`.
* **VwGH Fr 2024/02/0009, 22. 10. 2024** (`ECLI:AT:VWGH:2024:FR2024020009.F02`): „Da Säumnis in Bezug auf mehrere
  trennbare Absprüche geltend gemacht wurde, ist § 52 Abs. 1 VwGG sinngemäß anzuwenden und gebührt die
  Eingabengebühr entsprechend mehrfach (VwGH 26.7.2022, Fr 2022/21/0009).“
* **VwGH Fr 2025/15/0001, 7. 10. 2025** (`ECLI:AT:VWGH:2025:FR2025150001.F01`, gleichlautend mit Ra 2017/03/0052, RS 12):
  „Der Ersatz der Eingabengebühr nach § 24a VwGG kann nur im tatsächlich entrichteten Ausmaß erfolgen (vgl. idS VwGH
  17.12.2014, 2013/03/0131, mwH).“
* **VwGH Ra 2026/14/0025, 9. 4. 2026** (`ECLI:AT:VWGH:2026:RA2026140025.L01`, Stammrechtssatz Ra 2025/02/0148, 11. 2. 2026):
  „Ein Ersatz der Eingabegebühr ist ebensowenig zuzusprechen, wenn dem Revisionswerber Verfahrenshilfe auch im Umfang
  der einstweiligen Befreiung von der Entrichtung der Eingabengebühr gemäß § 24a VwGG gewährt wurde (VwGH 17.7.2025,
  Ra 2024/08/0094).“
* **VwGH Ra 2021/17/0026, 25. 11. 2022** (`ECLI:AT:VWGH:2022:RA2021170026.L01`): „Die Gebühr nach § 24a VwGG ist aber allen
  revisionswerbenden Parteien zuzusprechen“, auch wenn vier Revisionen gegen ein Erkenntnis durch denselben Rechtsanwalt
  eingebracht wurden (der Aufwandersatz nach § 53 Abs 2 gebührt dann nur der erstrevisionswerbenden Partei).
* **VwGH Ko 2025/03/0002, 28. 1. 2026** (`ECLI:AT:VWGH:2026:KO2025030002.K03`): „Auch ist die Eingabengebühr für eine
  Revision nach § 24a Z 3 VwGG bereits im Zeitpunkt der Überreichung der Eingabe fällig.“
* **VwGH Ra 2022/16/0095, 1. 2. 2024** (`ECLI:AT:VWGH:2024:RA2022160095.L02`): „Für die bescheidmäßige Festsetzung der nicht
  vorschriftsmäßig entrichteten Eingabengebühr - samt einer Gebührenerhöhung gemäß § 9 Abs. 1 GebG 1957 - ist gemäß §
  24a Z 6 VwGG das Finanzamt Österreich zuständig.“
* **VwGH Ra 2018/11/0082, 9. 7. 2020** (`ECLI:AT:VWGH:2020:RA2018110082.L11`): „Im Hinblick auf die Gebührenbefreiung nach § 23
  BEinstG kommt ein Ersatz der Eingabengebühr (vor dem Verfahren vor dem VwGH) nicht in Betracht.“
* **VwGH Fr 2026/04/0025, 6. 11. 2026** (`ECLI:AT:VWGH:2026:FR2026040025.F01`, miterledigt Fr 2026/04/0026 bis 0028),
  Rechtssatz: „Die jeweils für die einzelnen Fristsetzungsanträge zu entrichtende Gebühr nach § 24a VwGG war
  hingegen allen Antragstellern zuzusprechen“ (der Aufwandersatz nach § 53 Abs 2 nur der Erstantragstellerin). Das
  bestätigt Ra 2021/17/0026 oben und die Zählung je Antrag (`gesamtgebuehr`): Getrennte Anträge lösen je eine Gebühr
  aus, ein gemeinsamer nur eine.
* Zur Wirkung der Verfahrenshilfe auf die Gebührenschuld ergeht die Rechtsprechung des VfGH zu § 64 Abs 3 ZPO
  (`AustrianLawLean.VfGG.Eingabengebuehr`); für den VwGH ist im RIS nicht ausdrücklich entschieden, ob eine nach der
  Überreichung beantragte Befreiung zurückwirkt. Das Modell überträgt § 64 Abs 3 ZPO (Lesart 3).

## Modellannahmen

* Die Gebührenschuld entsteht mit der Überreichung (Z 3, `Datum`); die elektronische Einbringung (Zeitpunkt der
  Einbringung beim VwGH, § 75 Abs 1) ist nicht modelliert. Die Revision wird beim Verwaltungsgericht eingebracht
  (§ 24 Abs 1 VwGG, siehe Ko 2025/03/0002); hier zählt der Tag, an dem die Gebührenschuld entsteht.
* Die Beträge 240 und 340 Euro sind dieselben wie beim VfGH; die Rechenregel für eine Erhöhung ist
  `AustrianLawLean.VfGG.Eingabengebuehr.neuerSatz`.

## Lesarten

* **Lesart 1 (Befreiung nach Z 2):** Die beiden Wendungen „in Angelegenheiten des Art. 130 Abs. 1a B-VG“ und „in
  Angelegenheiten betreffend Verarbeitungen gemäß § 35a Abs. 1 oder gegebenenfalls Abs. 2 des Datenschutzgesetzes“
  gelten je für die unmittelbar genannte Gruppe (Untersuchungsausschüsse beziehungsweise Verantwortliche); die
  Gebietskörperschaften sind unbedingt befreit (`Partei`).
* **Lesart 2 (Zahl der Gebühren):** Das Modell zählt die Gebühren je Eingabe; wie viele Gebühren bei mehreren
  Beschwerden oder Absprüchen entstehen, hängt nach der Rechtsprechung davon ab, ob ein gemeinsamer Antrag oder mehrere
  trennbare Absprüche vorliegen. Das Modell nimmt die Zahl als Eingabe (`gesamtgebuehr`) und entscheidet die
  Zählung nicht.
* **Lesart 3 (Wirkung der Verfahrenshilfe):** Die Befreiung wirkt ab dem Tag der Antragstellung (§ 64 Abs 3 ZPO, § 61
  Abs 1 VwGG); eine erst nach der Überreichung beantragte Befreiung wirkt nicht zurück.

## Befunde

* **Verfassungsgerichtshof und Verwaltungsgerichtshof haben denselben Betrag und dieselbe Regel:** 240 Euro bis 30. Juni
  2025, 340 Euro danach; `satz` hier und dort stimmen überein (`satz_wie_vfgg`).
* **Der Ersatz folgt dem Entrichteten (`entrichtet`):** Wer wegen Befreiung oder Verfahrenshilfe nichts entrichtet hat,
  kann auch keinen Ersatz der Gebühr verlangen (Ra 2026/14/0025, Fr 2025/15/0001).
* **Verordnung zur Valorisierung nicht gefunden:** Im RIS ist keine Verordnung über die Erhöhung des Satzes nach Z 1
  gefunden worden (siehe `AustrianLawLean.VfGG.Eingabengebuehr`).
* **Zuständigkeit:** Die Erhebung der Gebühr liegt beim Finanzamt Österreich (Z 6), nicht beim Gerichtshof; die
  Zahlungsaufforderung der Geschäftsstelle ist keine bescheidmäßige Festsetzung (Ra 2022/16/0095, RS 1).

## Nicht modelliert

* Die Gebührenbefreiungen nach dem GebG (§ 2 GebG; etwa § 23 BEinstG, siehe Ra 2018/11/0082), die Entrichtungsarten und
  der Nachweis (Z 4 und 5), die Folgen der Nichtentrichtung (Gebührenerhöhung, Festsetzung, § 9 GebG).
* Der Aufwandersatz im Übrigen (VwGH-Aufwandersatzverordnung 2014, `NOR40159201`): nur der Teil des Ersatzes der
  Eingabengebühr steht in `entrichtet`; die Pauschalbeträge für den Schriftsatzaufwand rechnet erst der Praxisfall.
* Anträge, die nicht in § 24a genannt sind (etwa der Antrag auf Verfahrenshilfe, auf aufschiebende Wirkung, auf
  Entscheidung eines Kompetenzkonfliktes): sie gelten im Modell als `sonstige` ohne Gebühr nach Wortlaut des § 24a.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VwGG.Eingabengebuehr

open AustrianLawLean.Grundlagen
open AustrianLawLean.VfGG.Eingabengebuehr (Verfahrenshilfe verfahrenshilfeBefreit)

/-- Der Gebührensatz in ganzen Euro nach dem Tag der Gebührenschuld: 240 Euro bis einschließlich 30. Juni 2025, 340 Euro
danach (§ 79 Abs 28 VwGG). -/
def satz (schuld : Datum) : Nat :=
  if Datum.le schuld ⟨2025, 6, 30⟩ then 240 else 340

/-- Die Eingabe, für die § 24a gilt, oder eine andere. -/
inductive Antrag where
  /-- Eine Revision. -/
  | revision
  /-- Ein Fristsetzungsantrag. -/
  | fristsetzungsantrag
  /-- Ein Antrag auf Wiederaufnahme des Verfahrens. -/
  | wiederaufnahme
  /-- Ein Antrag auf Wiedereinsetzung in den vorigen Stand. -/
  | wiedereinsetzung
  /-- Eine andere Eingabe: nicht in § 24a genannt. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Wer die Eingabe einbringt (Z 2, Lesart 1). -/
inductive Partei where
  /-- Eine Privatperson oder eine andere Partei ohne Befreiung. -/
  | privat
  /-- Eine Gebietskörperschaft. -/
  | gebietskoerperschaft
  /-- Ein Untersuchungsausschuss des Nationalrates oder sein Vorsitzender; `inArt130Abs1a` ist wahr in Angelegenheiten
  des Art. 130 Abs. 1a B-VG. -/
  | untersuchungsausschuss (inArt130Abs1a : Bool)
  /-- Ein für eine Verarbeitung Verantwortlicher; `verarbeitungNach35a` ist wahr in Angelegenheiten betreffend
  Verarbeitungen nach § 35a Abs 1 oder 2 DSG. -/
  | verantwortlicher (verarbeitungNach35a : Bool)
  deriving DecidableEq, Repr

/-- Der Grund der Befreiung nach Z 2. -/
inductive Befreiungsgrund where
  /-- Gebietskörperschaft. -/
  | gebietskoerperschaft
  /-- Untersuchungsausschuss des Nationalrates oder sein Vorsitzender. -/
  | untersuchungsausschuss
  /-- Verantwortlicher nach § 35a DSG. -/
  | verantwortlicher
  deriving DecidableEq, Repr

/-- Der Ausgang für eine Eingabe. -/
inductive Ausgang where
  /-- Keine Eingabe im Sinn des § 24a: keine Gebühr. -/
  | keineGebuehrenpflicht
  /-- Nach Z 2 befreit. -/
  | befreit (grund : Befreiungsgrund)
  /-- Nach § 64 Abs 1 Z 1 lit a ZPO einstweilen befreit; der Betrag in Euro kann nachzuzahlen sein. -/
  | einstweilenBefreit (euro : Nat)
  /-- Gebühr in ganzen Euro. -/
  | gebuehr (euro : Nat)
  deriving DecidableEq, Repr

/-- Z 2: ob die Partei befreit ist, und warum. -/
def befreiung : Partei → Option Befreiungsgrund
  | .privat => none
  | .gebietskoerperschaft => some .gebietskoerperschaft
  | .untersuchungsausschuss true => some .untersuchungsausschuss
  | .untersuchungsausschuss false => none
  | .verantwortlicher true => some .verantwortlicher
  | .verantwortlicher false => none

/-- Die Eingabengebühr für eine am Tag `schuld` überreichte Eingabe (Z 1 bis 3). Reihenfolge: Eingabe im Sinn des § 24a,
Befreiung nach Z 2, Verfahrenshilfe, sonst Gebühr. -/
def gebuehr (antrag : Antrag) (partei : Partei) (hilfe : Verfahrenshilfe) (schuld : Datum) : Ausgang :=
  match antrag with
  | .sonstige => .keineGebuehrenpflicht
  | _ =>
    match befreiung partei with
    | some g => .befreit g
    | none =>
      if verfahrenshilfeBefreit schuld hilfe then .einstweilenBefreit (satz schuld)
      else .gebuehr (satz schuld)

/-- Der tatsächlich entrichtete Betrag in Euro: nur im Ausgang `gebuehr`. Der Ersatz der Eingabengebühr nach § 48 Abs 1
Z 1 VwGG geht höchstens auf diesen Betrag (Fr 2025/15/0001). -/
def entrichtet : Ausgang → Nat
  | .gebuehr e => e
  | _ => 0

/-- Die gesamte Gebühr, wenn `einheiten` gebührenpflichtige Eingaben (nach Zählung des Gerichtshofes, Lesart 2) von einer
Partei ohne Befreiung am selben Tag überreicht werden. -/
def gesamtgebuehr (einheiten : Nat) (schuld : Datum) : Nat := einheiten * satz schuld

/-! ## Beispiele (jeder Ausgang kommt vor) -/

/-- Beispiel (alle vier Ausgänge): Eine Privatperson zahlt für eine Revision 340 Euro; eine Gebietskörperschaft ist
befreit; mit rechtzeitiger Verfahrenshilfe ist die Privatperson einstweilen befreit; ein sonstiger Antrag ist nicht
gebührenpflichtig. -/
theorem gebuehr_beispiele :
    gebuehr .revision .privat .keine ⟨2026, 5, 4⟩ = .gebuehr 340 ∧
    gebuehr .revision .gebietskoerperschaft .keine ⟨2026, 5, 4⟩ = .befreit .gebietskoerperschaft ∧
    gebuehr .revision .privat (.bewilligt ⟨2026, 4, 20⟩ true) ⟨2026, 5, 4⟩ = .einstweilenBefreit 340 ∧
    gebuehr .sonstige .privat .keine ⟨2026, 5, 4⟩ = .keineGebuehrenpflicht := by
  decide

/-- Beispiel (Grenzfälle): Alle vier genannten Antragsarten sind gebührenpflichtig; ein Untersuchungsausschuss außerhalb
des Art 130 Abs 1a B-VG und ein Verantwortlicher außerhalb des § 35a DSG zahlen (Lesart 1); wer die Verfahrenshilfe erst nach
der Überreichung beantragt, zahlt (Lesart 3); die Gebühr betrug bis 30. Juni 2025 240 Euro. -/
theorem gebuehr_grenzfaelle :
    gebuehr .fristsetzungsantrag .privat .keine ⟨2026, 5, 4⟩ = .gebuehr 340 ∧
    gebuehr .wiederaufnahme .privat .keine ⟨2026, 5, 4⟩ = .gebuehr 340 ∧
    gebuehr .wiedereinsetzung .privat .keine ⟨2026, 5, 4⟩ = .gebuehr 340 ∧
    gebuehr .revision (.untersuchungsausschuss true) .keine ⟨2026, 5, 4⟩ = .befreit .untersuchungsausschuss ∧
    gebuehr .revision (.untersuchungsausschuss false) .keine ⟨2026, 5, 4⟩ = .gebuehr 340 ∧
    gebuehr .revision (.verantwortlicher true) .keine ⟨2026, 5, 4⟩ = .befreit .verantwortlicher ∧
    gebuehr .revision (.verantwortlicher false) .keine ⟨2026, 5, 4⟩ = .gebuehr 340 ∧
    gebuehr .revision .privat (.bewilligt ⟨2026, 5, 5⟩ true) ⟨2026, 5, 4⟩ = .gebuehr 340 ∧
    gebuehr .revision .privat .keine ⟨2025, 6, 30⟩ = .gebuehr 240 := by
  decide

/-! ## Sätze -/

/-- Eine Gebietskörperschaft ist bei jeder in § 24a genannten Eingabe befreit. -/
theorem gebietskoerperschaft_befreit (a : Antrag) (h : Verfahrenshilfe) (d : Datum) (ha : a ≠ .sonstige) :
    gebuehr a .gebietskoerperschaft h d = .befreit .gebietskoerperschaft := by
  cases a <;> first | exact absurd rfl ha | rfl

/-- Eine Verfahrenshilfe, die erst nach der Überreichung beantragt wird, befreit nicht (Lesart 3). -/
theorem nachtraeglich_keine_befreiung (a : Antrag) (b d : Datum) (u : Bool) (ha : a ≠ .sonstige)
    (h : Datum.lt d b = true) :
    gebuehr a .privat (.bewilligt b u) d = .gebuehr (satz d) := by
  have hle : Datum.le b d = false := Datum.le_eq_false_of_lt b d h
  cases a <;> first | exact absurd rfl ha | simp [gebuehr, befreiung, verfahrenshilfeBefreit, hle]

/-- Bei Befreiung nach Z 2 oder einstweiliger Befreiung wird nichts entrichtet; ein Ersatz der Eingabengebühr bleibt
dann aus (Fr 2025/15/0001, Ra 2026/14/0025). -/
theorem befreit_nichts_entrichtet (g : Befreiungsgrund) (e : Nat) :
    entrichtet (.befreit g) = 0 ∧ entrichtet (.einstweilenBefreit e) = 0 ∧ entrichtet .keineGebuehrenpflicht = 0 := by
  exact ⟨rfl, rfl, rfl⟩

/-- Der Satz ist beim Verwaltungsgerichtshof derselbe wie beim Verfassungsgerichtshof. -/
theorem satz_wie_vfgg (d : Datum) : satz d = AustrianLawLean.VfGG.Eingabengebuehr.satz d := by
  rfl

/-- Nicht-Leerheit des Hauptsatzes: Es gibt eine Revision, die 340 Euro kostet. -/
theorem gebuehr_nicht_leer :
    ∃ d, gebuehr .revision .privat .keine d = .gebuehr 340 :=
  ⟨⟨2026, 12, 7⟩, by decide⟩

/-- Die gesamte Gebühr wächst mit der Zahl der Eingaben (je 340 Euro nach dem 30. Juni 2025). -/
theorem gesamtgebuehr_monoton (m n : Nat) (h : m ≤ n) (d : Datum) : gesamtgebuehr m d ≤ gesamtgebuehr n d := by
  unfold gesamtgebuehr
  exact Nat.mul_le_mul_right _ h

/-- Beispiel: Ein gemeinsamer Antrag kostet 340 Euro, acht trennbare Absprüche 2 720 Euro, vor dem 1. Juli 2025 ein
Antrag 240 Euro. -/
theorem gesamtgebuehr_beispiele :
    gesamtgebuehr 1 ⟨2025, 10, 1⟩ = 340 ∧ gesamtgebuehr 8 ⟨2025, 10, 1⟩ = 2720 ∧ gesamtgebuehr 1 ⟨2025, 6, 1⟩ = 240 := by
  decide

end AustrianLawLean.VwGG.Eingabengebuehr
