import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MRG.HauptUntermiete
import AustrianLawLean.WGG.ErhaltungVerbesserung

/-!
# Durchsetzung der Erhaltung und Verbesserung (§ 14c WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 14c (`NOR40216875`).

Zitate:
* **§ 14c WGG:**
  * § 14c Abs 1 Satz 1: „Unterlässt die Bauvereinigung durchzuführende Erhaltungs- oder Verbesserungsarbeiten, so hat ihr das Gericht (die Gemeinde) auf Antrag die Vornahme der Arbeiten binnen angemessener, ein Jahr nicht übersteigender Frist aufzutragen.“
  * § 14c Abs 1 Satz 2: „Sind darunter Arbeiten, die nach § 14a Abs. 3 dritter Satz vorweg durchzuführen sind, so ist die Durchführung dieser Arbeiten vorweg aufzutragen.“
  * § 14c Abs 1 Satz 3: „Zur Antragstellung sind berechtigt“
  * § 14c Abs 1 Z 1: „die Gemeinde, in der die Baulichkeit gelegen ist, im eigenen Wirkungsbereich und jeder Mieter oder sonstige Nutzungsberechtigte der Baulichkeit hinsichtlich der Erhaltungsarbeiten (§ 14a Abs. 2 Z 1, 2a bis 4 sowie 6),“
  * § 14c Abs 1 Z 2: „die Mehrheit der Mieter oder sonstigen Nutzungsberechtigten – berechnet nach der Anzahl der im Zeitpunkt der Antragstellung vermieteten Wohnungen oder Geschäftsräume – der Baulichkeit hinsichtlich der in § 14a Abs. 2 Z 5, 5a und 7 genannten Erhaltungsarbeiten und der nützlichen Verbesserungen nach Maßgabe des § 14b.“
  * § 14c Abs 1a: „Der Bauvereinigung können Erhaltungsarbeiten zur Beseitigung einer erheblichen Gesundheitsgefährdung im Sinn des § 14a Abs. 1 und Abs. 2 Z 2a nur aufgetragen werden, wenn sich die Gesundheitsgefährdung nicht durch andere, den Bewohnern des Hauses zumutbare Maßnahmen abwenden lässt oder es sich um Maßnahmen iSd § 14a Abs. 2 Z 2b handelt.“
  * § 14c Abs 2 Satz 1: „Der in Rechtskraft erwachsene Auftrag zur Durchführung von Erhaltungs- oder Verbesserungsarbeiten nach Abs. 1 ist ein Exekutionstitel, der nach dem fruchtlosen Ablauf der zur Vornahme der Arbeiten bestimmten Frist jeden Mieter oder sonstigen Nutzungsberechtigten der Baulichkeit und die Gemeinde im eigenen Wirkungsbereich als betreibende Partei zum Antrag berechtigt, zum Zwecke der Durchführung der aufgetragenen Arbeiten, der Aufnahme und Tilgung des erforderlichen Kapitals und der ordnungsgemäßen Erhaltung und Verwaltung der Baulichkeit bis zur Tilgung des Kapitals für die Baulichkeit einen Verwalter zu bestellen.“
  * § 14c Abs 2 Satz 2: „Zum Verwalter kann die Gemeinde oder eine andere gemeinnützige Bauvereinigung, wenn sie sich dazu bereit erklären, bestellt werden.“
  * § 14c Abs 2 Satz 3: „Der bestellte Verwalter ist im besonderen befugt, zur Finanzierung der aufgetragenen Arbeiten namens der Bauvereinigung ein auf inländische Währung lautendes Hypothekardarlehen gegen angemessene Verzinsung aufzunehmen, die Übernahme einer Bürgschaft durch eine Gebietskörperschaft anzustreben, die erforderlichen Urkunden zu fertigen und die grundbücherliche Sicherstellung auf der Liegenschaft, an der die Arbeit vorgenommen werden soll, durchzuführen.“
  * § 14c Abs 2 Satz 4: „Im übrigen sind hierauf die §§ 98, 99, 103, 108 bis 121, 130 und 132 der Exekutionsordnung sinngemäß anzuwenden.“
  * § 14c Abs 2 Satz 5: „Über den Exekutionsantrag entscheidet das im § 22 Abs. 1 bestimmte Gericht im Verfahren außer Streitsachen, es sei denn, daß für die Baulichkeit bereits eine Zwangsverwaltung nach §§ 97 ff. der Exekutionsordnung anhängig ist.“
  * § 14c Abs 2 Satz 6: „Ist für das Haus bereits ein Zwangsverwalter nach §§ 97 ff. der Exekutionsordnung bestellt, so hat das Exekutionsgericht dem bestellten Zwangsverwalter aufzutragen, die aufgetragenen Arbeiten vordringlich durchzuführen, und ihm die vorstehend genannten Ermächtigungen zu erteilen.“
  * § 14c Abs 3 Satz 1: „Die Zwangsverwaltung nach Abs. 2 ist nach Einvernehmung der Parteien einzustellen, wenn“
  * § 14c Abs 3 Z 1: „die aufgetragenen Arbeiten durchgeführt und das hiezu aufgenommene Kapital getilgt ist,“
  * § 14c Abs 3 Z 2: „sich erweist, daß die aufgetragenen Arbeiten wegen mangelnder Finanzierbarkeit oder aus sonst unüberwindbaren Hindernissen nicht durchgeführt werden können,“
  * § 14c Abs 3 Z 3: „die verpflichtete Bauvereinigung vor der Aufnahme des zur Finanzierung der aufgetragenen Arbeiten erforderlichen Kapitals und der Inangriffnahme der Arbeiten durch den Zwangsverwalter erweist, daß sie die aufgetragenen Arbeiten selbst durchführen und finanzieren wird, oder“
  * § 14c Abs 3 Z 4: „nach der Durchführung der aufgetragenen Arbeiten und Aufnahme des erforderlichen Kapitals durch den Zwangsverwalter der Kreditgeber und, falls eine Gebietskörperschaft die Bürgschaft übernommen hat, diese zustimmen.“
  * § 14c Abs 4 Satz 1: „Ist zur Finanzierung der Kosten einer nach Abs. 1 beantragten Erhaltungsarbeit, die nicht vorweg aufzutragen ist, die Einhebung eines erhöhten Entgelts erforderlich, so ist der Antrag abzuweisen, wenn die Mehrheit der Mieter oder sonstigen Nutzungsberechtigten – berechnet nach der Anzahl der im Zeitpunkt des Widerspruchs vermieteten Wohnungen und Geschäftsräume – der Baulichkeit und die Bauvereinigung der Vornahme der beantragten Arbeit widersprechen.“
  * § 14c Abs 4 Satz 2: „Wird ein solcher Widerspruch nicht erhoben, so hat in diesem Fall so wie auch dann, wenn die Bauvereinigung neben der beantragten Erhaltungsarbeit, die nicht vorweg aufzutragen ist, noch andere unmittelbar heranstehende Erhaltungsarbeiten durchführen will, zu deren Finanzierung die Einhebung eines erhöhten Entgelts (§ 14 Abs. 2 bis 5) erforderlich ist, das Gericht (die Gemeinde) auf Antrag der Bauvereinigung, des von ihr oder des nach Abs. 2 bestellten Verwalters mit der Entscheidung nach Abs. 1 auch die Entscheidung über die Bewilligung zur Einhebung eines erhöhten Entgelts zu verbinden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 14c ist § 6 MRG nachgebildet (`MRG.HauptUntermiete`): Antragsrecht, Auftragsfrist, Mehrheit, Widerspruch und Einstellung rechnen dort. Abweichungen: Z 1 nennt die Z 2 des § 14a Abs 2 nicht; Abs 1a lässt Maßnahmen nach § 14a Abs 2 Z 2b zu; Verwalter ist die Gemeinde oder eine andere gemeinnützige Bauvereinigung; Entgelt statt Hauptmietzins.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, „WGG §14c“, 3 Treffer). VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0126924** (`ECLI:AT:OGH0002:2011:RS0126924`, 5Ob48/11m; 2011-03-29): »Dies gilt gleichermaßen zufolge der identen Regelungsinhalte für die Erledigung eines Antrags nach § 14c Abs 2 WGG zur Durchsetzung eines Auftrags nach § 14c Abs 1 WGG, der von der Schlichtungsstelle erlassen wurde.« (`antragVorStelle`.)
* OGH **RS0083449** (`ECLI:AT:OGH0002:1991:RS0083449`, 5Ob92/91; 1991-10-22): »Die Aufhebung des Sachbeschlusses über Rekurs auch nur eines Mieters hat daher zur Aufhebung hinsichtlich aller zu führen.« (`aufhebungWirktFuerAlle`.)

Nicht übernommen:
* OGH **RS0106158**: Abdingbarkeit, gerechnet in `ErhaltungVerbesserung.vorabverzichtWirksam`.

## Spannungen

**Wortlautfragen:**
* § 14c Abs 1 Z 1 und Z 2 nennen die Z 2 des § 14a Abs 2 (Übergabearbeiten) nicht; § 6 Abs 1 Z 1 MRG nennt die Z 2 des § 3 Abs 2 (`antragsrecht_je_ziffer`).
* § 14c Abs 4 Satz 2 („ein solcher Widerspruch“): ob der Widerspruch nur eines der beiden zählt, ist Lesart (`verbindung14c_beispiele`).
* § 14c Abs 2 Satz 1 nennt „jeden Mieter“ und die Gemeinde; für andere sagt der Satz nichts.

## Befunde

* **Gefahrenauftrag (`gefahr_wie_mrg`):** Außerhalb der Z 2b sperrt § 14c Abs 1a genau wie § 6 Abs 1a MRG.
* **Einstellung (`einstellung14c_beispiele`):** Jeder der vier Gründe genügt, aber erst nach Einvernehmung der Parteien.

**Annahmen:** Die Fristen sind Daten; das Gericht bestimmt den letzten Tag der Auftragsfrist (eine Verschiebung an freien Tagen ist in diesem Datum enthalten). Unterlassung, Berechtigung zum Antrag, Kapitaltilgung und die Nachweise sind Tatsachen.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 147 Mutanten, 140 gültig, 137 getötet, 3 überlebt, 7 ungültig. Die Überlebenden vertauschen Argumente symmetrischer Verknüpfungen. `mrgAntragsteller` ohne gültigen Mutanten; ein Mutant von Hand (Mehrheit als Einzelner) wird getötet. Die Gemeinde und der einzelne Nutzer sind im MRG gleich behandelt, ihre Vertauschung wäre gleichwertig.

**Übergangsrecht (Annahmen):**
* `gefahrenauftrag` rechnet die Ausnahme für Maßnahmen nach § 14a Abs 2 Z 2b nur richtig für Mietverträge nach dem 31. Dezember
  2015 (Art 4 Abs 1q); für ältere Verträge: `WGG.AnwendungSchlussbestimmung.gefahrenauftrag1q`.

## Nicht modelliert

* Die Zwangsverwaltung nach der Exekutionsordnung selbst (§§ 97 ff EO) und die Befugnisse des Verwalters im Einzelnen; die Parteistellung nach § 22 WGG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14c WGG, OGH RS0126924, RS0083449 | `antragsrecht_je_ziffer`, `gefahr_wie_mrg`, `einstellung14c_beispiele`, `widerspruch14c_beispiele`, `verbindung14c_beispiele`

namespace AustrianLawLean.WGG.Durchsetzung14c

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.MRG.HauptUntermiete (Arbeitsart Antragsrecht antragsrecht mehrheit fristInnerhalbGrenze
  auftragBeiGesundheitsgefaehrdung zwangsverwaltungEinzustellen antragAbzuweisen)
open AustrianLawLean.WGG.ErhaltungVerbesserung (Ziffer Vorwegarbeit vorweg)

/-! ## § 14c Abs 1: Auftrag und Antragsrecht -/

/-- § 14c Abs 1 Satz 1: Ergebnis. -/
inductive Auftragsergebnis where
  | aufzutragen
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 14c Abs 1 Satz 1: Unterlässt die Bauvereinigung durchzuführende Arbeiten, ist auf Antrag die Vornahme aufzutragen.

    @key p14c/abs1/satz1 -/
def auftrag (arbeitenDurchzufuehren : Wertung) (unterlassen antragBerechtigt : Bool) : Auftragsergebnis :=
  match Wertung.und arbeitenDurchzufuehren (Wertung.ofBool (unterlassen && antragBerechtigt)) with
  | .ja => .aufzutragen
  | .offen => .offen
  | .nein => .nichtGeregelt

/-- § 14c Abs 1 Satz 1: Die Auftragsfrist muss angemessen sein und darf ein Jahr nicht übersteigen; die Grenze ist die des § 6 Abs 1 MRG
    (`MRG.HauptUntermiete.fristInnerhalbGrenze`), die Angemessenheit Wertung des Gerichts.

    @key p14c/abs1/satz1 -/
def auftragsfrist (beginn ende : Datum) (angemessen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (fristInnerhalbGrenze beginn ende)) angemessen

/-- § 14c Abs 1 Satz 2: eine Arbeit im Auftrag, mit Nummer und den Merkmalen des § 14a Abs 3. -/
structure Posten where
  nummer : Nat
  arbeit : Vorwegarbeit

/-- § 14c Abs 1 Satz 2: die Nummern der Arbeiten, die vorweg aufzutragen sind, und getrennt die, bei denen das offen ist. -/
structure Vorwegliste where
  vorwegNummern : List Nat
  offeneNummern : List Nat
  deriving DecidableEq, Repr

/-- § 14c Abs 1 Satz 2: Aufteilung nach `ErhaltungVerbesserung.vorweg`.

    @key p14c/abs1/satz2 -/
def vorwegAufzutragen (l : List Posten) : Vorwegliste :=
  { vorwegNummern := (l.filter fun p => vorweg p.arbeit == .ja).map Posten.nummer
    offeneNummern := (l.filter fun p => vorweg p.arbeit == .offen).map Posten.nummer }

/-- § 14c Abs 1 Z 1 und 2: die Antragsteller. -/
inductive Antragsteller where
  | gemeinde
  /-- Ein Mieter oder sonstiger Nutzungsberechtigter. -/
  | einzelnerNutzer
  | mehrheitDerNutzer
  deriving DecidableEq, Repr

/-- § 14c Abs 1: Gegenstand des Antrags. -/
inductive Antragsgegenstand where
  | erhaltung (z : Ziffer)
  | nuetzlicheVerbesserung
  deriving DecidableEq, Repr

/-- § 14c Abs 1: Zuordnung zu den Gruppen des § 6 Abs 1 MRG: Z 1 erfasst § 14a Abs 2 Z 1, 2a bis 4 und 6, Z 2 die Z 5, 5a und 7 und die
    Verbesserungen. Die Z 2 des § 14a Abs 2 (Übergabe) nennt weder Z 1 noch Z 2 (anders als § 6 Abs 1 Z 1 MRG, der auch die Z 2 des § 3 Abs 2
    nennt). -/
def gruppe : Antragsgegenstand → Option Arbeitsart
  | .erhaltung .z2 => none
  | .erhaltung .z5 | .erhaltung .z5a | .erhaltung .z7 => some .erhaltungAbs2Z5
  | .erhaltung .z1 | .erhaltung .z2a | .erhaltung .z2b | .erhaltung .z3 | .erhaltung .z4 | .erhaltung .z6 => some .erhaltungAbs2Z1bis4und6
  | .nuetzlicheVerbesserung => some .nuetzlicheVerbesserung

/-- Zuordnung der Antragsteller zu § 6 MRG (dort Hauptmieter, hier auch sonstige Nutzungsberechtigte). -/
def mrgAntragsteller : Antragsteller → MRG.HauptUntermiete.Antragsteller
  | .gemeinde => .gemeinde
  | .einzelnerNutzer => .einzelnerHauptmieter
  | .mehrheitDerNutzer => .mehrheitDerHauptmieter

/-- § 14c Abs 1 Satz 3 mit Z 1 und 2: Antragsrecht über `MRG.HauptUntermiete.antragsrecht`. Die Mehrheit der Nutzer zählt nach der Anzahl der
    im Zeitpunkt der Antragstellung vermieteten Objekte (`MRG.HauptUntermiete.mehrheit`); ohne Mehrheit ist sie nicht genannt.

    @key p14c/abs1/satz3 p14c/abs1/z1 p14c/abs1/z2 -/
def antragsrecht14c (a : Antragsteller) (g : Antragsgegenstand) (zustimmende vermieteteBeiAntrag : Nat) : Antragsrecht :=
  if a == .mehrheitDerNutzer && !mehrheit zustimmende vermieteteBeiAntrag then .nichtGenannt
  else match gruppe g with
    | none => .nichtGenannt
    | some w => antragsrecht (mrgAntragsteller a) w

/-! ## § 14c Abs 1a: Erhebliche Gesundheitsgefährdung -/

/-- § 14c Abs 1a: Ergebnis. -/
inductive Gefahrenauftrag where
  | ausgeschlossen
  /-- Die Sperre greift nicht; daraus allein folgt kein Auftrag. -/
  | nichtGesperrt
  | offen
  deriving DecidableEq, Repr

/-- § 14c Abs 1a („nur aufgetragen werden, wenn“): notwendige Bedingung: nicht durch zumutbare andere Maßnahmen abwendbar oder Maßnahme nach
    § 14a Abs 2 Z 2b.

    Annahme (Übergangsrecht): Mietvertrag nach dem 31. Dezember 2015 geschlossen (Art 4 Abs 1q: die Neuregelung zu Maßnahmen nach
    § 14a Abs 2 Z 2b gilt nur für solche Verträge); den Vertragstag prüft `WGG.AnwendungSchlussbestimmung.gefahrenauftrag1q`.

    @key p14c/abs1a -/
def gefahrenauftrag (abwendbarDurchZumutbares : Wertung) (massnahmeZ2b : Bool) : Gefahrenauftrag :=
  match Wertung.oder (Wertung.nicht abwendbarDurchZumutbares) (Wertung.ofBool massnahmeZ2b) with
  | .nein => .ausgeschlossen
  | .ja => .nichtGesperrt
  | .offen => .offen

/-! ## § 14c Abs 2: Zwangsverwaltung -/

/-- § 14c Abs 2 Satz 1: wer den Antrag stellen kann. -/
inductive Betreibende where
  | mieterOderNutzer
  | gemeinde
  | andere
  deriving DecidableEq, Repr

/-- § 14c Abs 2 Satz 1: Antrag auf Bestellung eines Verwalters: rechtskräftiger Auftrag und fruchtloser Ablauf der Frist (am Tag des
    Fristendes noch nicht abgelaufen; fristende ist der vom Gericht bestimmte letzte Tag). Für Nicht-Mieter außer der Gemeinde sagt der Satz
    nichts.

    @key p14c/abs2/satz1 -/
def verwalterantrag (rechtskraeftig erledigt : Bool) (fristende heute : Datum) (wer : Betreibende) : Wertung :=
  if !rechtskraeftig || erledigt || !Datum.lt fristende heute then .nein
  else match wer with
    | .mieterOderNutzer | .gemeinde => .ja
    | .andere => .offen

/-- § 14c Abs 2 Satz 2: Art des Verwalters. -/
inductive Verwalterart where
  | gemeinde
  | andereGemeinnuetzigeBauvereinigung
  | sonstige
  deriving DecidableEq, Repr

/-- § 14c Abs 2 Satz 2 („kann …, wenn sie sich dazu bereit erklären, bestellt werden“): Ermächtigung.

    @key p14c/abs2/satz2 -/
def alsVerwalterBestellbar (art : Verwalterart) (bereit : Bool) : Wertung :=
  if art != .sonstige && bereit then .ja else .offen

/-- § 14c Abs 2 Satz 3: die im Besonderen genannten Befugnisse. -/
inductive Befugnis where
  | hypothekardarlehen (inlaendischeWaehrung : Bool) (angemesseneVerzinsung : Wertung)
  | buergschaftAnstreben
  | urkundenFertigen
  | grundbuecherlicheSicherstellung
  deriving DecidableEq, Repr

/-- § 14c Abs 2 Satz 3: befugt nach der Aufzählung; ein Darlehen in anderer Währung oder gegen unangemessene Verzinsung nennt sie nicht
    (offen, die Aufzählung ist nicht abschließend).

    @key p14c/abs2/satz3 -/
def verwalterBefugt : Befugnis → Wertung
  | .hypothekardarlehen inland w => if Wertung.und (Wertung.ofBool inland) w = .ja then .ja else .offen
  | .buergschaftAnstreben | .urkundenFertigen | .grundbuecherlicheSicherstellung => .ja

/-- § 14c Abs 2 Satz 4: die sinngemäß anzuwendenden Paragraphen der Exekutionsordnung.

    @key p14c/abs2/satz4 -/
def eoSinngemaess (p : Nat) : Bool := p == 98 || p == 99 || p == 103 || (decide (108 ≤ p) && decide (p ≤ 121)) || p == 130 || p == 132

/-- § 14c Abs 2 Satz 5 und 6: Stand einer Zwangsverwaltung nach §§ 97 ff EO. -/
inductive Zwangsverwaltungsstand where
  | keine
  /-- Anhängig, aber noch kein Verwalter bestellt. -/
  | anhaengig
  | verwalterBestellt
  deriving DecidableEq, Repr

/-- § 14c Abs 2 Satz 5 und 6: wer entscheidet. -/
inductive Zustaendig where
  | gerichtNach22AusserStreit
  /-- Das Exekutionsgericht beauftragt den schon bestellten Zwangsverwalter. -/
  | exekutionsgerichtBeauftragtZwangsverwalter
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 14c Abs 2 Satz 5 und 6.

    @key p14c/abs2/satz5 p14c/abs2/satz6 -/
def exekutionsentscheidung : Zwangsverwaltungsstand → Zustaendig
  | .keine => .gerichtNach22AusserStreit
  | .anhaengig => .nichtGeregelt
  | .verwalterBestellt => .exekutionsgerichtBeauftragtZwangsverwalter

/-- RS0126924: Stelle, die über den Antrag nach Abs 2 entscheidet. -/
inductive Stelle where
  | gericht
  | gemeindeOderSchlichtungsstelle
  deriving DecidableEq, Repr

/-- RS0126924: Die Vollstreckung eines Titels der Gemeinde (Schlichtungsstelle) obliegt ausschließlich den Gerichten; welches Gericht,
    sagt § 14c Abs 2 Satz 5. -/
def antragVorStelle : Stelle → Wertung
  | .gericht => .offen
  | .gemeindeOderSchlichtungsstelle => .nein

/-! ## § 14c Abs 3: Einstellung der Zwangsverwaltung -/

/-- § 14c Abs 3: die Tatsachen. -/
structure Einstellungslage where
  arbeitenDurchgefuehrt : Bool
  kapitalGetilgt : Bool
  nichtDurchfuehrbar : Bool
  /-- Z 3: die Bauvereinigung erweist, dass sie selbst durchführt und finanziert. -/
  selbstdurchfuehrungErwiesen : Bool
  vorKapitalaufnahme : Bool
  vorInangriffnahme : Bool
  durchgefuehrtUndKapitalAufgenommen : Bool
  kreditgeberStimmtZu : Bool
  gebietskoerperschaftBuergt : Bool
  buergeStimmtZu : Bool
  parteienEinvernommen : Bool

/-- § 14c Abs 3: die vier Gründe über `MRG.HauptUntermiete.zwangsverwaltungEinzustellen`; erst nach Einvernehmung der Parteien, sonst sagt
    das Modell nichts (`none`).

    @key p14c/abs3/satz1 p14c/abs3/z1 p14c/abs3/z2 p14c/abs3/z3 p14c/abs3/z4 -/
def einzustellen (l : Einstellungslage) : Option Bool :=
  if l.parteienEinvernommen then
    zwangsverwaltungEinzustellen (l.arbeitenDurchgefuehrt && l.kapitalGetilgt) l.nichtDurchfuehrbar
      (l.selbstdurchfuehrungErwiesen && l.vorKapitalaufnahme && l.vorInangriffnahme)
      (l.durchgefuehrtUndKapitalAufgenommen && l.kreditgeberStimmtZu && (!l.gebietskoerperschaftBuergt || l.buergeStimmtZu))
  else none

/-! ## § 14c Abs 4: Widerspruch und Verbindung mit der Entgelterhöhung -/

/-- § 14c Abs 4: die Lage. -/
structure Widerspruch where
  gegenstand : Antragsgegenstand
  /-- Vorweg aufzutragen (§ 14a Abs 3 Satz 3). -/
  vorwegArbeit : Wertung
  erhoehtesEntgeltNoetig : Bool
  vermieteteBeiWiderspruch : Nat
  widersprechendeObjekte : Nat
  bauvereinigungWiderspricht : Bool

/-- Der Gegenstand als Erhaltungsarbeit (Abs 4 nennt nur solche). -/
def istErhaltung : Antragsgegenstand → Bool
  | .erhaltung _ => true
  | .nuetzlicheVerbesserung => false

/-- Die Lage nach § 14c Abs 4 als Widerspruchslage des § 6 Abs 4 MRG; nichtVorweg: die Arbeit ist nicht vorweg aufzutragen. -/
def alsMrgLage (w : Widerspruch) (nichtVorweg : Bool) : MRG.HauptUntermiete.Widerspruchslage where
  nichtVorweg := nichtVorweg
  erhoehterHauptmietzinsNoetig := w.erhoehtesEntgeltNoetig
  mietgegenstaende := w.vermieteteBeiWiderspruch
  widersprechendeMietgegenstaende := w.widersprechendeObjekte
  vermieterWiderspricht := w.bauvereinigungWiderspricht
  arbeitsart := if istErhaltung w.gegenstand then .erhaltungAbs2Z1bis4und6 else .nuetzlicheVerbesserung

/-- § 14c Abs 4 Satz 1: Ist der Antrag abzuweisen? Die Abweisung rechnet `MRG.HauptUntermiete.antragAbzuweisen` (§ 6 Abs 4 MRG, gleicher
    Aufbau). Ist offen, ob die Arbeit vorweg ist, und käme es sonst zur Abweisung, `none`.

    @key p14c/abs4/satz1 -/
def abzuweisen (w : Widerspruch) : Option Bool :=
  match w.vorwegArbeit with
  | .ja => some (antragAbzuweisen (alsMrgLage w false))
  | .nein => some (antragAbzuweisen (alsMrgLage w true))
  | .offen => if antragAbzuweisen (alsMrgLage w true) then none else some false

/-- § 14c Abs 4 Satz 2: Lesart, wenn nur einer der beiden widerspricht. -/
inductive LesartTeilwiderspruch where
  /-- „Ein solcher Widerspruch“ ist der gemeinsame nach Satz 1; einer allein ist keiner. -/
  | nurGemeinsamZaehlt
  | einerGenuegt
  deriving DecidableEq, Repr

/-- § 14c Abs 4 Satz 2: Ist mit der Entscheidung nach Abs 1 die über die Entgelterhöhung zu verbinden? Auf Antrag (der Bauvereinigung oder
    eines Verwalters) „in diesem Fall“ (beantragte Erhaltungsarbeit, nicht vorweg, erhöhtes Entgelt nötig), wenn kein Widerspruch nach
    Satz 1 erhoben ist, oder wenn daneben weitere heranstehende Erhaltungsarbeiten mit erhöhtem Entgelt durchgeführt werden sollen. Ohne
    berechtigten Antrag oder ohne diese Merkmale sagt der Satz nichts.

    @key p14c/abs4/satz2 -/
def verbinden (antragDerBerechtigten : Bool) (erhaltungNichtVorweg : Wertung) (erhoehtesEntgeltNoetig mehrheitWiderspricht
    bauvereinigungWiderspricht weitereArbeiten : Bool) (l : Option LesartTeilwiderspruch) : Wertung :=
  if !antragDerBerechtigten || erhaltungNichtVorweg != .ja then .offen
  else if weitereArbeiten then .ja
  else if !erhoehtesEntgeltNoetig then .offen
  else if mehrheitWiderspricht && bauvereinigungWiderspricht then .nein
  else if !mehrheitWiderspricht && !bauvereinigungWiderspricht then .ja
  else match l with
    | some .nurGemeinsamZaehlt => .ja
    | some .einerGenuegt => .nein
    | none => .offen

/-- RS0083449: Hebt das Rekursgericht den Sachbeschluss auf Rekurs auch nur eines Mieters auf, wirkt das für alle. -/
def aufhebungWirktFuerAlle (aufgehoben : Bool) (rekurrierendeMieter : Nat) : Wertung :=
  if aufgehoben && decide (0 < rekurrierendeMieter) then .ja else .offen

/-! ## Sätze -/

/-- § 14c Abs 1 Satz 1: Unterlassen, Antrag und Durchführungspflicht. -/
theorem auftrag14c_beispiele :
    auftrag .ja true true = .aufzutragen ∧ auftrag .ja false true = .nichtGeregelt ∧ auftrag .ja true false = .nichtGeregelt ∧
    auftrag .nein true true = .nichtGeregelt ∧ auftrag .offen true true = .offen := by decide

/-- Die Jahresgrenze beidseitig; ohne Angemessenheit keine zulässige Frist. -/
theorem auftragsfrist14c_grenzen :
    auftragsfrist ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ .ja = .ja ∧ auftragsfrist ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .ja = .nein ∧
    auftragsfrist ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ .nein = .nein ∧ auftragsfrist ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ .offen = .offen := by decide +kernel

/-- Die vorwegzunehmenden Arbeiten aus einer Liste. -/
theorem vorweg_liste :
    vorwegAufzutragen [⟨1, ⟨false, .nein, some .andere⟩⟩, ⟨2, ⟨false, .nein, some .gasleitung⟩⟩, ⟨3, ⟨false, .offen, none⟩⟩,
      ⟨4, ⟨true, .nein, none⟩⟩] = ⟨[2, 4], [3]⟩ := by decide

/-- Die Ziffer 2 nennt niemand; Z 1 und Z 2 des Abs 1 teilen die übrigen auf. -/
theorem antragsrecht_je_ziffer :
    (∀ a n m, antragsrecht14c a (.erhaltung .z2) n m = .nichtGenannt) ∧
    antragsrecht14c .einzelnerNutzer (.erhaltung .z2b) 0 0 = .berechtigt ∧ antragsrecht14c .gemeinde (.erhaltung .z6) 0 0 = .berechtigt ∧
    antragsrecht14c .einzelnerNutzer (.erhaltung .z5a) 0 0 = .nichtGenannt ∧
    antragsrecht14c .mehrheitDerNutzer (.erhaltung .z7) 6 10 = .berechtigt ∧
    antragsrecht14c .mehrheitDerNutzer (.erhaltung .z7) 5 10 = .nichtGenannt ∧
    antragsrecht14c .mehrheitDerNutzer (.erhaltung .z1) 6 10 = .nichtGenannt ∧
    antragsrecht14c .mehrheitDerNutzer .nuetzlicheVerbesserung 6 10 = .berechtigt ∧
    antragsrecht14c .gemeinde .nuetzlicheVerbesserung 0 0 = .nichtGenannt := by
  refine ⟨fun a n m => ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold antragsrecht14c
    split <;> rfl
  all_goals decide

/-- Alle übrigen Ziffern haben eine Gruppe. -/
theorem gruppe_fehlt_nur_bei_z2 (z : Ziffer) : gruppe (.erhaltung z) = none ↔ z = .z2 := by
  cases z <;> decide

/-- § 14c Abs 1a: ausgeschlossen nur, wenn zumutbar abwendbar und keine Z-2b-Maßnahme. -/
theorem gefahrenauftrag14c_beispiele :
    gefahrenauftrag .ja false = .ausgeschlossen ∧ gefahrenauftrag .ja true = .nichtGesperrt ∧ gefahrenauftrag .nein false = .nichtGesperrt ∧
    gefahrenauftrag .offen false = .offen ∧ gefahrenauftrag .offen true = .nichtGesperrt := by decide

/-- Ohne die Z 2b schließt § 14c Abs 1a genau dann aus, wenn § 6 Abs 1a MRG den Auftrag verneint. -/
theorem gefahr_wie_mrg (a : Wertung) : gefahrenauftrag a false = .ausgeschlossen ↔ auftragBeiGesundheitsgefaehrdung a = .nein := by
  cases a <;> decide

/-- Fristablauf beidseitig; Rechtskraft, Erledigung und Antragsteller. -/
theorem verwalterantrag_beispiele :
    verwalterantrag true false ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ .mieterOderNutzer = .ja ∧
    verwalterantrag true false ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ .gemeinde = .nein ∧
    verwalterantrag false false ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ .gemeinde = .nein ∧
    verwalterantrag true true ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ .gemeinde = .nein ∧
    verwalterantrag true false ⟨2026, 5, 1⟩ ⟨2026, 5, 2⟩ .andere = .offen ∧
    alsVerwalterBestellbar .gemeinde true = .ja ∧ alsVerwalterBestellbar .andereGemeinnuetzigeBauvereinigung true = .ja ∧
    alsVerwalterBestellbar .gemeinde false = .offen ∧ alsVerwalterBestellbar .sonstige true = .offen := by decide

/-- Befugnisse und Zuständigkeit. -/
theorem befugnis_und_zustaendigkeit :
    verwalterBefugt (.hypothekardarlehen true .ja) = .ja ∧ verwalterBefugt (.hypothekardarlehen true .nein) = .offen ∧
    verwalterBefugt (.hypothekardarlehen false .ja) = .offen ∧ verwalterBefugt .urkundenFertigen = .ja ∧
    exekutionsentscheidung .keine = .gerichtNach22AusserStreit ∧ exekutionsentscheidung .anhaengig = .nichtGeregelt ∧
    exekutionsentscheidung .verwalterBestellt = .exekutionsgerichtBeauftragtZwangsverwalter ∧
    antragVorStelle .gemeindeOderSchlichtungsstelle = .nein ∧ antragVorStelle .gericht = .offen ∧
    aufhebungWirktFuerAlle true 1 = .ja ∧ aufhebungWirktFuerAlle true 0 = .offen ∧ aufhebungWirktFuerAlle false 3 = .offen := by decide

/-- Die Grenzen der EO-Verweisung. -/
theorem eo_grenzen :
    eoSinngemaess 98 = true ∧ eoSinngemaess 99 = true ∧ eoSinngemaess 100 = false ∧ eoSinngemaess 103 = true ∧
    eoSinngemaess 107 = false ∧ eoSinngemaess 108 = true ∧ eoSinngemaess 121 = true ∧ eoSinngemaess 122 = false ∧
    eoSinngemaess 130 = true ∧ eoSinngemaess 131 = false ∧ eoSinngemaess 132 = true ∧ eoSinngemaess 97 = false := by decide

/-- Beispiellage ohne Einstellungsgrund. -/
def ohneGrund : Einstellungslage :=
  { arbeitenDurchgefuehrt := false, kapitalGetilgt := false, nichtDurchfuehrbar := false, selbstdurchfuehrungErwiesen := false,
    vorKapitalaufnahme := true, vorInangriffnahme := true, durchgefuehrtUndKapitalAufgenommen := false, kreditgeberStimmtZu := false,
    gebietskoerperschaftBuergt := false, buergeStimmtZu := false, parteienEinvernommen := true }

/-- Jeder Grund mit allen Merkmalen; ohne Einvernehmung nichts. -/
theorem einstellung14c_beispiele :
    einzustellen ohneGrund = none ∧
    einzustellen { ohneGrund with kreditgeberStimmtZu := true } = none ∧
    einzustellen { ohneGrund with arbeitenDurchgefuehrt := true, kapitalGetilgt := true } = some true ∧
    einzustellen { ohneGrund with arbeitenDurchgefuehrt := true } = none ∧ einzustellen { ohneGrund with kapitalGetilgt := true } = none ∧
    einzustellen { ohneGrund with nichtDurchfuehrbar := true } = some true ∧
    einzustellen { ohneGrund with selbstdurchfuehrungErwiesen := true } = some true ∧
    einzustellen { ohneGrund with selbstdurchfuehrungErwiesen := true, vorKapitalaufnahme := false } = none ∧
    einzustellen { ohneGrund with selbstdurchfuehrungErwiesen := true, vorInangriffnahme := false } = none ∧
    einzustellen { ohneGrund with durchgefuehrtUndKapitalAufgenommen := true, kreditgeberStimmtZu := true } = some true ∧
    einzustellen { ohneGrund with durchgefuehrtUndKapitalAufgenommen := true, kreditgeberStimmtZu := true, gebietskoerperschaftBuergt := true } = none ∧
    einzustellen { ohneGrund with durchgefuehrtUndKapitalAufgenommen := true, kreditgeberStimmtZu := true, gebietskoerperschaftBuergt := true, buergeStimmtZu := true } = some true ∧
    einzustellen { ohneGrund with durchgefuehrtUndKapitalAufgenommen := true } = none ∧
    einzustellen { ohneGrund with nichtDurchfuehrbar := true, parteienEinvernommen := false } = none := by decide

/-- Beispielwiderspruch: sechs von zehn und die Bauvereinigung. -/
def beispielWiderspruch : Widerspruch :=
  { gegenstand := .erhaltung .z1, vorwegArbeit := .nein, erhoehtesEntgeltNoetig := true, vermieteteBeiWiderspruch := 10,
    widersprechendeObjekte := 6, bauvereinigungWiderspricht := true }

/-- Abweisung nur mit allen Merkmalen; Grenze der Mehrheit beidseitig. -/
theorem widerspruch14c_beispiele :
    abzuweisen beispielWiderspruch = some true ∧ abzuweisen { beispielWiderspruch with widersprechendeObjekte := 5 } = some false ∧
    abzuweisen { beispielWiderspruch with bauvereinigungWiderspricht := false } = some false ∧
    abzuweisen { beispielWiderspruch with erhoehtesEntgeltNoetig := false } = some false ∧
    abzuweisen { beispielWiderspruch with vorwegArbeit := .ja } = some false ∧
    abzuweisen { beispielWiderspruch with vorwegArbeit := .offen } = none ∧
    abzuweisen { beispielWiderspruch with vorwegArbeit := .offen, widersprechendeObjekte := 5 } = some false ∧
    abzuweisen { beispielWiderspruch with gegenstand := .nuetzlicheVerbesserung } = some false := by decide

/-- Verbindung der Entscheidungen, mit beiden Lesarten; ohne die Merkmale des ersten Satzes nichts. -/
theorem verbindung14c_beispiele :
    verbinden true .ja true false false false none = .ja ∧ verbinden true .ja true true true false none = .nein ∧
    verbinden true .ja true true true true none = .ja ∧ verbinden false .ja true false false false none = .offen ∧
    verbinden true .ja true true false false none = .offen ∧ verbinden true .ja true false true false none = .offen ∧
    verbinden true .ja true true false false (some .nurGemeinsamZaehlt) = .ja ∧
    verbinden true .ja true true false false (some .einerGenuegt) = .nein ∧
    verbinden true .nein true false false false none = .offen ∧ verbinden true .offen true false false false none = .offen ∧
    verbinden true .ja false false false false none = .offen ∧ verbinden true .nein true false false true none = .offen ∧
    verbinden true .ja false false false true none = .ja := by decide

end AustrianLawLean.WGG.Durchsetzung14c
