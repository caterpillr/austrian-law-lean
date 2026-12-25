import AustrianLawLean.EPG.Aufteilung
import AustrianLawLean.EheG.Kredithaftung
import AustrianLawLean.KSchG.Interzession

/-!
# Gemeinsame Kredite: Hauptschuldner und Ausfallsbürge (§ 41 EPG)

Haften beide für einen Kredit und muss im Innenverhältnis einer zahlen, kann das Gericht auf Antrag mit Wirkung gegenüber der Bank
aussprechen, dass dieser Hauptschuldner wird und der andere nur Ausfallsbürge. Die Regel entspricht § 98 EheG.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, EPG (Gesetzesnummer `20006586`): § 41 (`NOR40112742`), seit 1. Jänner
2010.

Daneben: § 43 Abs 1 Z 9 EPG (`NOR40233249`). Vergleich: § 98 EheG (`NOR40108873`), § 1356 ABGB (`NOR40120166`).

Zitate:
* **§ 41 Abs 1 EPG:** „Entscheidet das Gericht (§ 35) oder vereinbaren die eingetragenen Partner (§ 40 Abs. 5, gegebenenfalls § 15 Abs. 5), wer von ihnen im Innenverhältnis zur Zahlung von Kreditverbindlichkeiten, für die beide haften, verpflichtet ist, so hat das Gericht auf Antrag mit Wirkung für den Gläubiger auszusprechen, dass derjenige eingetragene Partner, der im Innenverhältnis zur Zahlung verpflichtet ist, Hauptschuldner, der andere Ausfallsbürge wird. Dieser Antrag muss in der Frist nach § 38 gestellt werden.“
* **§ 41 Abs 2 EPG:** „Der Ausfallsbürge nach Abs. 1 kann - vorbehaltlich des § 1356 ABGB - nur wegen des Betrags belangt werden, der vom Hauptschuldner nicht in angemessener Frist hereingebracht werden kann, obwohl der Gläubiger gegen ihn nach Erwirkung eines Exekutionstitels 1. Fahrnis- oder Gehaltsexekution und 2. Exekution auf eine dem Gläubiger bekannte Liegenschaft des Hauptschuldners, die offensichtlich für die Forderung Deckung bietet, geführt sowie 3. Sicherheiten, die dem Gläubiger zur Verfügung stehen, verwertet hat. Müsste der Exekutionstitel im Ausland erwirkt oder müssten die angeführten Exekutionsmaßnahmen im Ausland durchgeführt werden, bedarf es ihrer nicht, soweit sie dem Gläubiger nicht möglich oder nicht zumutbar sind.“
* **§ 41 Abs 3 EPG:** „Überdies kann der Bürge, dem der Rechtsstreit gegen den Hauptschuldner rechtzeitig verkündet worden ist (§ 21 ZPO), dem Gläubiger Einwendungen, die nicht in seiner Person begründet sind, nur entgegenhalten, soweit sie auch der Hauptschuldner erheben kann.“
* **§ 43 Abs 1 Z 9 EPG:** „§ 25a Konsumentenschutzgesetz, BGBl. Nr. 140/1979;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

ErläutRV 485 BlgNR XXIV. GP, Zu § 41, gelesen am 24. Dezember 2026: Ziel sei, ‚Härten zu mindern‘; die Schuldenregelung nach § 35
wirke ‚nur im Innenverhältnis‘.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: „EPG §41“ (Justiz und VfGH) 0 Treffer, Volltextsuche ‚§ 41 EPG‘ (Justiz) 1 Treffer, VfGH 0.
Gelesen: OGH 6 Ob 80/21i (23. 6. 2021, `ECLI:AT:OGH0002:2021:E132305`) erwähnt § 41 EPG nur im Zitat aus der Lehre zur
Kreditwürdigkeitsprüfung, legt ihn nicht aus. Zur Parallelbestimmung § 98 EheG (41 Treffer, 30 gelesen, siehe
`EheG.Kredithaftung`), ergangen zum Eherecht:
* **OGH RS0119988** (`ECLI:AT:OGH0002:2005:RS0119988`, zu § 98 EheG): »Der Antrag nach § 98 EheG kann in einem fristgerecht eingeleiteten Aufteilungsverfahren bis zu dessen Abschluss, und damit auch nach Ablauf der Jahresfrist des § 95 EheG, gestellt werden, wenn die Verbindlichkeit Gegenstand der Aufteilungsentscheidung ist.«

Einordnung: Das Modell übernimmt die Folge als offen (`verfahrenRechtzeitig`), weil sie nur zum EheG entschieden ist.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Frist.** Abs 1 Satz 2 verlangt den Antrag in der Frist des § 38; die Rechtsprechung zum gleichlautenden § 98 EheG (RS0119988)
  lässt ihn im rechtzeitig eingeleiteten Verfahren auch später zu. Ob das für § 41 EPG gilt, ist nicht entschieden.
* **Nichtigerklärung.** § 38 nennt anders als § 95 EheG nur die Auflösung, obwohl § 24 auch bei Nichtigerklärung aufteilt.

## Befunde

* **Befund:** Nach dem Ausspruch kann die Bank vom Ausfallsbürgen grundsätzlich nur verlangen, was sie beim Hauptschuldner nicht
  bekommt, außer etwa bei dessen Insolvenz (`epgBuergeFuerAusfall`).
* **Befund:** Der Antrag braucht die Frist des Aufteilungsanspruchs; er ersetzt aber nicht erkennbar dessen Geltendmachung
  (`epgFristWieAnspruch`).

**Annahmen:** (1) Geld in Cent. (2) `Innenregelung.gericht92` steht hier für die Entscheidung nach § 35, `vereinbarung` für § 40
Abs 5 oder § 15 Abs 5. (3) Vor dem 1. Jänner 2010 keine Partnerschaft.

## Nicht modelliert

* Ob die Streitverkündung rechtzeitig war und wann die Frist zur Hereinbringung angemessen ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41 EPG (Antrag, Frist wie § 38, Ausfallsbürgschaft) | `epgAusspruchBraucht`, `epgFristWieAnspruch`, `epgBuergeFuerAusfall`, `epgEinwendungen`, `epgBelehrung`

namespace AustrianLawLean.EPG.Kredithaftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.EheG.Kredithaftung (Innenregelung Schritt)
open AustrianLawLean.KSchG.Interzession (Fall25a)

/-- § 41 Abs 1 Satz 1 EPG: Hat das Gericht auszusprechen, dass der intern Verpflichtete Hauptschuldner wird? Wie § 98 EheG.
    * @key 20006586/p41/abs1/satz1 -/
def ausspruch (beideHaften antrag : Bool) (regelung : Innenregelung) : Bool :=
  AustrianLawLean.EheG.Kredithaftung.ausspruch98 beideHaften antrag regelung

/-- § 41 Abs 1 Satz 2 EPG: Ist der Antrag rechtzeitig (Frist des § 38)? `rechtskraft`: Rechtskraft der Auflösung (`none`: vor 2010);
    `verfahrenRechtzeitig`: das Aufteilungsverfahren wurde fristgerecht eingeleitet und die Verbindlichkeit ist Gegenstand der
    Aufteilungsentscheidung (RS0119988; dann nach Fristablauf offen, Lesart der Rechtsprechung zum EheG). Wortlautfrage: § 38 knüpft
    die Frist nur an die Auflösung, obwohl § 24 auch bei Nichtigerklärung aufteilt; das Ergebnis gilt für die Auflösung.
    * @key 20006586/p41/abs1/satz2 -/
def antragRechtzeitig (k : Fristkalender) (rechtskraft tag : Datum) (verfahrenRechtzeitig hemmung : Bool) : Option Wertung :=
  if Datum.lt rechtskraft ⟨2010, 1, 1⟩ then none
  else some (AustrianLawLean.EheG.Kredithaftung.antragRechtzeitig k rechtskraft tag verfahrenRechtzeitig hemmung)

/-- § 41 Abs 2 EPG: Wegen welchen Betrags kann der Ausfallsbürge belangt werden? `z1`, `z2`, `z3`: Fahrnis- oder
    Gehaltsexekution, Liegenschaftsexekution und Verwertung der Sicherheiten; `entbehrlich` nach dem Schlussteil (Ausland), oder weil
    es keine solche Liegenschaft oder Sicherheit gibt (Z 2, Z 3); `fall1356`: Insolvenzverfahren oder unbekannter Aufenthalt zur
    Zahlungszeit, ohne dass den Gläubiger eine Nachlässigkeit trifft (§ 1356 ABGB).
    * @key 20006586/p41/abs2/satz1
    * @key 20006586/p41/abs2/z1
    * @key 20006586/p41/abs2/z2
    * @key 20006586/p41/abs2/z3
    * @key 20006586/p41/abs2/s1 -/
def buergeBelangbar (forderung hereingebracht : Nat) (z1 z2 z3 : Schritt) (fall1356 : Bool) : Nat :=
  AustrianLawLean.EheG.Kredithaftung.buergeBelangbar forderung hereingebracht z1 z2 z3 fall1356

/-- § 41 Abs 3 EPG: Sperrt die Bestimmung eine Einwendung des Bürgen?
    * @key 20006586/p41/abs3 -/
def einwendungGesperrt (rechtzeitigVerkuendet : Wertung) (inEigenerPerson : Bool) (hauptschuldnerKann : Wertung) : Wertung :=
  AustrianLawLean.EheG.Kredithaftung.einwendungGesperrt983 rechtzeitigVerkuendet inEigenerPerson hauptschuldnerKann

/-- § 25a KSchG, nach § 43 Abs 1 Z 9 EPG sinngemäß für eingetragene Partner: Muss der Kreditunternehmer belehren?
    * @key 20006586/p43/abs1/satz1
    * @key 20006586/p43/abs1/z9
    * @nicht-modelliert 20006586/p43/abs1/z1-8: Verweise auf andere Gesetze; hier nicht gerechnet.
    * @nicht-modelliert 20006586/p43/abs1/z10-27: Verweise auf andere Gesetze; hier nicht gerechnet.
    * @nicht-modelliert 20006586/p43/abs2: Bäuerliches Erbrecht.
    * @nicht-modelliert 20006586/p43/abs3: Schwägerschaft. -/
def belehrungspflichtig (kreditUnternehmer : Bool) (fall : Fall25a) : Bool :=
  AustrianLawLean.KSchG.Interzession.belehrungspflichtig kreditUnternehmer fall

/-- Ohne beiderseitige Haftung, Antrag oder interne Regelung kein Ausspruch. -/
theorem epgAusspruchBraucht :
    ausspruch true true .gericht92 = true ∧ ausspruch true true .vereinbarung = true ∧ ausspruch true true .keine = false ∧
    ausspruch false true .gericht92 = false ∧ ausspruch true false .gericht92 = false := by decide

/-- Antrag nach § 41 und Aufteilungsanspruch haben denselben letzten Tag. Die Beispiele setzen beim Aufteilungsanspruch voraus, dass er
    geltend gemacht ist; der Antrag nach § 41 ersetzt das nicht erkennbar. -/
theorem epgFristWieAnspruch :
    antragRechtzeitig argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ false false = some .ja ∧
    AustrianLawLean.EPG.Aufteilung.anspruchBleibt argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ true false = .ja ∧
    antragRechtzeitig argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ false false = some .nein ∧
    AustrianLawLean.EPG.Aufteilung.anspruchBleibt argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ true false = .nein ∧
    antragRechtzeitig argKalender ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ true false = some .offen ∧
    antragRechtzeitig argKalender ⟨2025, 12, 8⟩ ⟨2026, 12, 9⟩ false false = some .ja ∧
    antragRechtzeitig argKalender ⟨2009, 12, 31⟩ ⟨2010, 6, 1⟩ false false = none ∧
    antragRechtzeitig argKalender ⟨2010, 1, 1⟩ ⟨2010, 6, 1⟩ false false = some .ja := by decide +kernel

/-- Der Bürge nur für den Ausfall, wenn alle drei Schritte erledigt oder entbehrlich sind, oder bei § 1356. -/
theorem epgBuergeFuerAusfall :
    buergeBelangbar 10000 3000 .erledigt .entbehrlich .erledigt false = 7000 ∧
    buergeBelangbar 10000 3000 .offenGeblieben .erledigt .erledigt false = 0 ∧
    buergeBelangbar 10000 3000 .erledigt .offenGeblieben .erledigt false = 0 ∧
    buergeBelangbar 10000 3000 .erledigt .erledigt .offenGeblieben false = 0 ∧
    buergeBelangbar 10000 3000 .offenGeblieben .offenGeblieben .offenGeblieben true = 7000 ∧
    buergeBelangbar 10000 20000 .erledigt .erledigt .erledigt false = 0 := by decide

/-- Die Sperre braucht rechtzeitige Verkündung, eine Einwendung außerhalb der Person des Bürgen und das Fehlen beim
    Hauptschuldner. -/
theorem epgEinwendungen :
    einwendungGesperrt .ja false .nein = .ja ∧ einwendungGesperrt .ja false .ja = .nein ∧
    einwendungGesperrt .ja true .nein = .nein ∧ einwendungGesperrt .nein false .nein = .nein ∧
    einwendungGesperrt .offen false .nein = .offen := by decide

/-- Belehrung bei gemeinsamem Kredit und Haftungsübernahme durch ein Kreditunternehmen. -/
theorem epgBelehrung :
    belehrungspflichtig true .gemeinsamerKredit = true ∧ belehrungspflichtig true .haftungsuebernahme = true ∧
    belehrungspflichtig true .sonstiger = false ∧ belehrungspflichtig false .gemeinsamerKredit = false := by decide

end AustrianLawLean.EPG.Kredithaftung
