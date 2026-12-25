import AustrianLawLean.EheG.Aufteilung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinsame Kredite: Hauptschuldner und Ausfallsbürge (§ 98 EheG)

Haften beide für einen Kredit und ist im Innenverhältnis einer zur Zahlung verpflichtet, kann das Gericht auf Antrag mit Wirkung
gegenüber der Bank aussprechen, dass dieser Hauptschuldner wird und der andere nur Ausfallsbürge.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 98 (`NOR40108873`), seit 1.
Jänner 2010 für Anträge oder Klagen nach dem 31. Dezember 2009 (Art 18 § 3 BGBl I 75/2009); die frühere Fassung (`NOR12024839`)
verwies auf § 97 Abs 2 statt auf § 97 Abs 5.

Zitate:
* **§ 98 EheG** (`NOR40108873`): „(1) Entscheidet das Gericht (§ 92) oder vereinbaren die Ehegatten (§ 97 Abs. 5, gegebenenfalls § 55a Abs. 2), wer von beiden im Innenverhältnis zur Zahlung von Kreditverbindlichkeiten, für die beide haften, verpflichtet ist, so hat das Gericht auf Antrag mit Wirkung für den Gläubiger auszusprechen, daß derjenige Ehegatte, der im Innenverhältnis zur Zahlung verpflichtet ist, Hauptschuldner, der andere Ausfallsbürge wird. Dieser Antrag muß in der Frist nach § 95 gestellt werden. (2) Der Ausfallsbürge nach Abs. 1 kann - vorbehaltlich des § 1356 ABGB - nur wegen des Betrags belangt werden, der vom Hauptschuldner nicht in angemessener Frist hereingebracht werden kann, obwohl der Gläubiger gegen ihn nach Erwirkung eines Exekutionstitels 1. Fahrnis- oder Gehaltsexekution und 2. Exekution auf eine dem Gläubiger bekannte Liegenschaft des Hauptschuldners, die offensichtlich für die Forderung Deckung bietet, geführt sowie 3. Sicherheiten, die dem Gläubiger zur Verfügung stehen, verwertet hat. Müßte der Exekutionstitel im Ausland erwirkt oder müßten die angeführten Exekutionsmaßnahmen im Ausland durchgeführt werden, bedarf es ihrer nicht, soweit sie dem Gläubiger nicht möglich oder nicht zumutbar sind. (3) Überdies kann der Bürge, dem der Rechtsstreit gegen den Hauptschuldner rechtzeitig verkündet worden ist (§ 21 ZPO), dem Gläubiger Einwendungen, die nicht in seiner Person begründet sind, nur entgegenhalten, soweit sie auch der Hauptschuldner erheben kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 98: 41 Treffer (30 gelesen); die übrigen sind nicht gelesen.
* **OGH RS0119988** (`ECLI:AT:OGH0002:2005:RS0119988`, 5Ob63/05h): »Der Antrag nach § 98 EheG kann in einem fristgerecht eingeleiteten Aufteilungsverfahren bis zu dessen Abschluss, und damit auch nach Ablauf der Jahresfrist des § 95 EheG, gestellt werden, wenn die Verbindlichkeit Gegenstand der Aufteilungsentscheidung ist.«
* **OGH RS0057638** (`ECLI:AT:OGH0002:1989:RS0057638`, 4Ob610/89): »Unter "Kreditverbindlichkeiten" sind nur die in § 92 EheG näher bezeichneten Schulden - also diejenigen Schulden, die mit dem ehelichen Gebrauchsvermögen und den ehelichen Ersparnissen in einem inneren Zusammenhang stehen (§ 81 Abs 1 EheG) - gemeint.«
* **OGH RS0127851** (`ECLI:AT:OGH0002:2012:RS0127851`, 2Ob78/11a): »Dem Fall der Konkurseröffnung steht gleich, wenn der Konkurs mangels kostendeckenden Vermögens nicht eröffnet wurde. In diesen Fällen kann ‑ die Fälligkeit der Forderung vorausgesetzt ‑ sofort auf den Ausfallsbürgen gegriffen werden, ohne dass es zuvor noch der in § 98 Abs 2 EheG vorgesehenen Eintreibungsmaßnahmen gegen den Hauptschuldner bedarf.«
* **OGH RS0057723** (`ECLI:AT:OGH0002:1993:RS0057723`, 8Ob9/93): »Der Gläubiger ist nicht verpflichtet, Hereinbringungshandlungen zu setzen, die von vornherein aussichtslos sind. Nur so kann eine allzu schematische Wertung des Subsidiaritätsfalles vermieden werden.«
* **OGH RS0057729** (`ECLI:AT:OGH0002:1993:RS0057729`, 8Ob9/93): »Der Hinweis des Gesetzes auf die Bestimmung des § 1356 ABGB bedeutet, dass der Ausfallsbürge vor dem Hauptschuldner belangt werden kann, wenn dieser im Konkurs oder im Zahlungszeitpunkt unbekannten Aufenthaltes ist und der Gläubiger nicht "nachlässig" war.«

Einordnung: RS0057638: Kredite im Sinne des § 98 sind die Schulden des § 92. RS0127851: Konkurs oder Ablehnung mangels Masse erlaubt
sofortigen Rückgriff. RS0057723: aussichtslose Schritte braucht es nicht. RS0057729 (§ 1356 ABGB).

## Spannungen

### Antrag nach Ablauf der Frist des § 95

**Art:** Rechtsprechung gegen Wortlaut
**Wortlaut:** „Dieser Antrag muß in der Frist nach § 95 gestellt werden.“
**Rechtsprechung:** Nach RS0119988 kann der Antrag auch nach Fristablauf gestellt werden, wenn das Verfahren rechtzeitig eingeleitet
wurde.
**Modell:** `antragRechtzeitig` folgt dem Wortlaut für den ersten Antrag; ist das Verfahren rechtzeitig eingeleitet, ist es offen.

## Annahmen

* `beideHaften`: beide haften dem Gläubiger für dieselbe Verbindlichkeit.

## Nicht modelliert

* Ob die Streitverkündung rechtzeitig war (§ 98 Abs 3, Eingabe `rechtzeitigVerkuendet`) und welche Einwendungen in der Person des
  Bürgen begründet sind (Eingabe `inEigenerPerson`).
* Die Angemessenheit der Frist, in der hereinzubringen ist.

Die 1978 eingeführten Aufteilungsbestimmungen gelten nicht für ältere Scheidungen (Art XXIII § 3 Abs 5 BGBl 280/1978); die
Weiche steht am Eingang in `EheG.Aufteilung.aufteilbarNach81`, die Funktionen hier setzen sie voraus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 98 EheG (Antrag, Frist, Ausfallsbürgschaft) | `ehegAusspruchBrauchtBeideHaftung`, `ehegBuergeNurFuerDenAusfall`

namespace AustrianLawLean.EheG.Kredithaftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender)

/-- Woraus sich ergibt, wer im Innenverhältnis zahlt. -/
inductive Innenregelung where
  /-- Entscheidung des Gerichts nach § 92. -/
  | gericht92
  /-- Vereinbarung nach § 97 Abs 5 (gegebenenfalls § 55a Abs 2). -/
  | vereinbarung
  | keine
  deriving DecidableEq, Repr

/-- § 98 Abs 1 Satz 1: Hat das Gericht auf Antrag auszusprechen, dass der intern Verpflichtete Hauptschuldner, der andere
    Ausfallsbürge wird?
    * @key 10001871/p98/abs1/satz1 -/
def ausspruch98 (beideHaften antrag : Bool) (regelung : Innenregelung) : Bool :=
  beideHaften && antrag && regelung != .keine

/-- § 98 Abs 1 Satz 2: Ist der Antrag rechtzeitig (§ 95)? `rechtskraft`: Rechtskraft der Scheidung, `tag`: Antrag bei Gericht;
    `verfahrenRechtzeitig`: das Aufteilungsverfahren wurde in der Frist eingeleitet (dann nach Fristablauf offen, RS0119988).
    * @key 10001871/p98/abs1/satz2 -/
def antragRechtzeitig (k : Fristkalender) (rechtskraft tag : Datum) (verfahrenRechtzeitig hemmung : Bool) : Wertung :=
  match Aufteilung.inJahresfrist95 k rechtskraft tag hemmung with
  | .ja => .ja
  | w => if verfahrenRechtzeitig then .offen else w

/-- Die Exekutionsschritte des § 98 Abs 2: erledigt, entbehrlich (Ausland nicht möglich oder zumutbar, aussichtslos) oder offen. -/
inductive Schritt where
  | erledigt
  | entbehrlich
  | offenGeblieben
  deriving DecidableEq, Repr

/-- § 98 Abs 2: Kann der Ausfallsbürge belangt werden, und wegen welchen Betrags? Die Fahrnis- oder Gehaltsexekution (Z 1), die
    Exekution auf eine bekannte Deckung bietende Liegenschaft (Z 2) und die Verwertung der Sicherheiten (Z 3) müssen nach Erwirkung
    eines Exekutionstitels geschehen sein; `fall1356` (§ 1356 ABGB, etwa Insolvenz, RS0127851) ersetzt sie. Belangbar nur wegen des
    nicht hereingebrachten Betrags.
    * @key 10001871/p98/abs2/satz1
    * @key 10001871/p98/abs2/z1
    * @key 10001871/p98/abs2/z2
    * @key 10001871/p98/abs2/z3/satz1
    * @key 10001871/p98/abs2/z3/satz2 -/
def buergeBelangbar (forderung hereingebracht : Nat) (z1 z2 z3 : Schritt) (fall1356 : Bool) : Nat :=
  if fall1356 || (z1 != .offenGeblieben && z2 != .offenGeblieben && z3 != .offenGeblieben) then forderung - hereingebracht else 0

/-- § 98 Abs 3: Sperrt die Bestimmung eine Einwendung des Bürgen gegen den Gläubiger? Nur, wenn dem Bürgen der Streit gegen den
    Hauptschuldner rechtzeitig verkündet wurde (§ 21 ZPO), die Einwendung nicht in seiner Person begründet ist und der
    Hauptschuldner sie nicht erheben kann. `nein` heißt: § 98 Abs 3 steht nicht entgegen (ob die Einwendung durchgreift, sagt das
    nicht).
    * @key 10001871/p98/abs3 -/
def einwendungGesperrt983 (rechtzeitigVerkuendet : Wertung) (inEigenerPerson : Bool) (hauptschuldnerKann : Wertung) : Wertung :=
  Wertung.und rechtzeitigVerkuendet (Wertung.und (.ofBool (!inEigenerPerson)) hauptschuldnerKann.nicht)

/-- Die Sperre braucht rechtzeitige Verkündung, eine Einwendung außerhalb der Person des Bürgen und das Fehlen beim Hauptschuldner. -/
theorem ehegEinwendungNurWieHauptschuldner :
    einwendungGesperrt983 .ja false .nein = .ja ∧ einwendungGesperrt983 .ja false .ja = .nein ∧
    einwendungGesperrt983 .ja true .nein = .nein ∧ einwendungGesperrt983 .nein false .nein = .nein ∧
    einwendungGesperrt983 .offen false .nein = .offen ∧ einwendungGesperrt983 .offen false .ja = .nein ∧
    einwendungGesperrt983 .ja false .offen = .offen := by decide

/-- Ohne beiderseitige Haftung, Antrag oder interne Regelung kein Ausspruch. -/
theorem ehegAusspruchBrauchtBeideHaftung :
    ausspruch98 true true .gericht92 = true ∧ ausspruch98 true true .vereinbarung = true ∧ ausspruch98 true true .keine = false ∧
    ausspruch98 false true .gericht92 = false ∧ ausspruch98 true false .gericht92 = false := by decide

/-- Der Bürge nur für den Ausfall und nur, wenn alle drei Schritte erledigt oder entbehrlich sind, oder § 1356 greift. -/
theorem ehegBuergeNurFuerDenAusfall :
    buergeBelangbar 10000 3000 .erledigt .entbehrlich .erledigt false = 7000 ∧
    buergeBelangbar 10000 3000 .offenGeblieben .erledigt .erledigt false = 0 ∧
    buergeBelangbar 10000 3000 .erledigt .offenGeblieben .erledigt false = 0 ∧
    buergeBelangbar 10000 3000 .erledigt .erledigt .offenGeblieben false = 0 ∧
    buergeBelangbar 10000 3000 .offenGeblieben .offenGeblieben .offenGeblieben true = 7000 ∧
    buergeBelangbar 10000 20000 .erledigt .erledigt .erledigt false = 0 := by decide

/-- Nach Fristablauf ist bei rechtzeitig eingeleitetem Verfahren offen; in der Frist ja. Rechtskraft 2. März 2020: Das Jahr reichte in das Frühjahr 2020, die 40 Tage vom 22. März bis
    30. April 2020 sind nicht eingerechnet (§ 2 1. COVID-19-JuBG): letzter Tag ist Montag, der 12. April 2021, der 13. ist zu spät. Rechtskraft 6. Jänner 2025: Das Jahr endet an Dreikönig 2026 (Feiertag), es
    rückt auf den 7. Jänner. Rechtskraft 3. April 2025: Das Jahr endet am Karfreitag 2026, deshalb bleibt der Dienstag nach Ostern
    offen. -/
theorem ehegAntragNachFrist :
    antragRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2020, 3, 2⟩ ⟨2021, 4, 12⟩ false false = .ja ∧
    antragRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2020, 3, 2⟩ ⟨2021, 4, 13⟩ false false = .nein ∧
    antragRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2020, 3, 2⟩ ⟨2021, 4, 13⟩ true false = .offen ∧
    antragRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2025, 1, 6⟩ ⟨2026, 1, 6⟩ false false = .ja ∧
    antragRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2025, 1, 6⟩ ⟨2026, 1, 7⟩ false false = .ja ∧
    antragRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2025, 1, 6⟩ ⟨2026, 1, 8⟩ false false = .nein ∧
    antragRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2025, 4, 3⟩ ⟨2026, 4, 3⟩ false false = .ja ∧
    antragRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2025, 4, 3⟩ ⟨2026, 4, 7⟩ false false = .offen ∧
    antragRechtzeitig AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2025, 4, 3⟩ ⟨2026, 4, 8⟩ false false = .nein := by
  decide +kernel

end AustrianLawLean.EheG.Kredithaftung
