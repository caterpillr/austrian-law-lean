import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundeslehrpersonen: Leitungsfunktionen, Begutachtungskommission und Schulcluster (§§ 207 bis 207q BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 207 (`NOR40197725`), § 207a (`NOR40197743`), § 207b (`NOR40197727`), § 207c (`NOR40274176`),
§ 207d (`NOR40265560`), § 207e (`NOR40197744`), § 207f (`NOR40274187`), § 207g (`NOR40197731`), § 207h (`NOR40274188`),
§ 207i (`NOR40274189`), § 207j (`NOR40274190`), § 207m (`NOR40197734`), § 207n (`NOR40277170`), § 207o (`NOR40197747`),
§ 207p (`NOR40197748`), § 207q (`NOR40197749`).
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979). Die Fassungsliste zum 1. September 2028
nennt für diese Paragrafen dieselben Dokumente; eine Novelle vom Dezember 2026 dazu zeigt sie nicht.
Personenkreis: Leitungsfunktionen an Bundesschulen und Bewerberinnen und Bewerber darum, soweit sie dem BDG unterliegen (Lehrpersonen des
Bundes); nicht Vertragslehrpersonen und Landeslehrpersonen, außer wo sie genannt sind. Für andere gibt keine Funktion eine Antwort.

Zitate:
* **§ 207d Satz 2 BDG:** „Die Zeit der Hauptferien ist in diese Frist nicht einzurechnen.“
* **§ 207f Abs 13 BDG:** „Die Bewerberin oder der Bewerber hat keinen Anspruch auf Verleihung der ausgeschriebenen Planstelle und es kommt ihr oder ihm im Auswahl- und Besetzungsverfahren keine Parteistellung zu.“
* **§ 207h Abs 2 Satz 4 BDG:** „Eine mindestens dreijährige Ausübung der Funktion Schulleitung ersetzt den ersten Teil (20 ECTS) des Hochschullehrganges „Schulen professionell führen“ (§ 207e Abs. 2 Z 2) und 30 ECTS des Gesamtumfanges des genannten Hochschullehrganges.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §207" --gericht Vwgh --text` (27 Treffer, zehn gezeigt, ein Rechtssatz verwendet),
`§207h` (9 Treffer) und `§207i` (5 Treffer).
* **VwGH Ro 2016/12/0010 (ECLI:AT:VWGH:2016:RO2016120010.J03):** »Grundsätzlich besteht kein Rechtsanspruch auf Ernennungen und keine
  Parteistellung im Ernennungsverfahren, es sei denn, die Parteistellung ließe sich aus besonderen Rechtsvorschriften ableiten.« Das Gesetz
  verneint beides für leitende Funktionen ausdrücklich (§ 207f Abs 13, § 207m Abs 2).

Die Rechtssätze zu §§ 207h und 207i betreffen frühere Fassungen (Wirksamkeit für vier Jahre, Gutachtensverfahren bei Nichtbewährung) und
werden nicht angewandt.

## Übergangsrecht (§ 248d Abs 2 und 3 BDG)

Wer sich auf eine Leitung mit Bewerbungsfrist bis 31. Dezember 2023 beworben hat, und Leiterinnen und Leiter mit Ernennung vor dem
1. Jänner 2023 unterliegen § 207e Abs 2 Z 2 beziehungsweise § 207h Abs 2 in früheren Fassungen. Diese Fassungen sind hier nicht
gelesen und nicht gerechnet.

## Spannungen

### § 207h Abs 2 Satz 4: Wie viele ECTS bleiben nach drei Jahren Schulleitung?
* **Art:** Wortlaut
* **Wortlaut:** Die drei Jahre ersetzen „den ersten Teil (20 ECTS) … und 30 ECTS des Gesamtumfanges“.
* **Rechtsprechung:** nicht gefunden.
* **Modell:** Ob der erste Teil in den 30 ECTS enthalten ist oder dazukommt, bleibt offen: es bleiben 30 oder 10 ECTS.

**Reine Wortlautfragen.**
* § 207o Abs 4 verlangt „in den übrigen Fällen“ Sprachkenntnisse B 1. Das Modell liest darunter Cluster mit Minderheiten-Schulen in der
  Minderzahl; die Lesart, dass alle anderen Cluster gemeint sind, wird nicht angenommen.
* § 207n Abs 3 Z 2 verweist auf die Schulleiter-Zulagenverordnung; diese Verordnung wurde nicht gelesen.

## Annahmen und Lesarten

* Die Fristen der §§ 207a, 207d, 207h Abs 1 und 207h Abs 3 sind gewahrt bis zum gerechneten letzten Tag; zwischen diesem und dem
  nächsten Werktag ist das Ergebnis offen, weil der Text eine Verschiebung nach § 33 Abs 2 AVG für diese Verfahren ohne Parteistellung
  nicht anordnet. Die Hauptferien sind eine eingegebene Zahl von Tagen innerhalb der Frist.
* § 207h Abs 2: die Frist von vier Jahren und sechs Monaten (54 Monate) läuft ab Wirksamkeit der Ernennung.

## Nicht modelliert

* Die Richtlinien-Lehrverpflichtung nach dem BLVG (Werteinheiten je Schule), die Dienstzulagen und die Ressourcen der Schulcluster.
* Die Eignung selbst und die Bewertung durch die Begutachtungskommission.
* Die Geschäftsordnung der Begutachtungskommission (Verordnung, nicht gelesen).

Mutationsprüfung (`tools/mutiere.py`): 190 gültige Mutanten, 187 getötet. Drei bleiben, ohne Bedeutung: zwei ändern nur Zahlen im Muster
`bewerbungMuster`, die keine Grenze berühren; `Grad.rang` wird nur zum Vergleichen verwendet, ein höherer Rang für `.hoechst` ändert nichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 207 bis 207q BDG (Schulleitung, Auswahlverfahren, Schulcluster), VwGH Ro 2016/12/0010 | `bdg_leitung_kein_anspruch`, `bdg_auswahl_nur_mit_praxis_und_lehrgang`, `bdg_ects_nach_schulleitung`, `bdg_leitung_befristet_fuenf_jahre`

namespace AustrianLawLean.BDG.LehrerLeitung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Eine Frist, deren letzter Tag ohne Verschiebung gerechnet ist: gewahrt bis dahin, bis zum nächsten Werktag offen, danach nicht. -/
def bisTag (ende handlung : Datum) : Wertung :=
  if handlung.le ende then .ja else if handlung.le (Fristende.fristendeAvg33 ende) then .offen else .nein

example : bisTag ⟨2027, 5, 14⟩ ⟨2027, 5, 14⟩ = .ja ∧ bisTag ⟨2027, 5, 15⟩ ⟨2027, 5, 18⟩ = .offen ∧ bisTag ⟨2027, 5, 15⟩ ⟨2027, 5, 19⟩ = .nein := by
  decide +kernel

/-! ## Leitende Funktionen und Ausschreibung (§§ 207 bis 207d) -/

/-- Funktion, deren Planstelle besetzt wird. -/
inductive Funktion where
  /-- Schulcluster-Leitung. -/
  | clusterLeitung
  /-- Leiterin oder Leiter einer Schule mit so vielen Vollbeschäftigungsäquivalenten (§ 40a Abs 17 VBG). -/
  | schulleitung (vbae : Nat)
  | abteilungsvorstehung
  | fachvorstehung
  | erziehungsleitung
  /-- Lehrerstelle ohne Leitung. -/
  | lehrer
  deriving DecidableEq, Repr

/-- § 207 Abs 2: Ist das eine leitende Funktion im Sinne dieses Unterabschnitts? Eine Schulleitung erst ab zehn
    Vollbeschäftigungsäquivalenten. Die Schulcluster-Leitung ist es auch nach § 207o Abs 1.
    @key p207/abs2/satz1 @key p207/abs2/z1 @key p207/abs2/z2 @key p207/abs2/z3 @key p207o/abs1 -/
def leitendeFunktion : Funktion → Bool
  | .clusterLeitung | .abteilungsvorstehung | .fachvorstehung | .erziehungsleitung => true
  | .schulleitung v => decide (10 ≤ v)
  | .lehrer => false

example : leitendeFunktion .clusterLeitung = true ∧ leitendeFunktion (.schulleitung 10) = true ∧ leitendeFunktion (.schulleitung 9) = false ∧
    leitendeFunktion .abteilungsvorstehung = true ∧ leitendeFunktion .fachvorstehung = true ∧ leitendeFunktion .erziehungsleitung = true ∧
    leitendeFunktion .lehrer = false := by decide

/-- § 207a Abs 1: Die Bildungsdirektion schreibt eine freigewordene Leitungsstelle ehestens, längstens binnen drei Monaten aus.
    @key p207a/abs1 -/
def leitungAusschreibungRechtzeitig (frei ausschreibung : Datum) : Wertung := bisTag (frei.plusMonate 3) ausschreibung

example : leitungAusschreibungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 5, 1⟩ = .ja ∧ leitungAusschreibungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 5, 3⟩ = .offen ∧
    leitungAusschreibungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 5, 4⟩ = .nein ∧
    leitungAusschreibungRechtzeitig ⟨2027, 2, 14⟩ ⟨2027, 5, 14⟩ = .ja := by decide +kernel

/-- § 207a Abs 2: Aufschub der Ausschreibung der Schulleitung um insgesamt höchstens zwei Jahre, wenn Einbeziehung in einen Schulcluster
    oder eine andere wesentliche organisatorische Maßnahme in Aussicht ist.
    @key p207a/abs2 -/
def aufschubZulaessig (schulleiterStelle organisatorischeMassnahme : Bool) (monateInsgesamt : Nat) : Bool :=
  schulleiterStelle && organisatorischeMassnahme && decide (monateInsgesamt ≤ 24)

example : aufschubZulaessig true true 24 = true ∧ aufschubZulaessig true true 25 = false ∧ aufschubZulaessig true false 12 = false ∧
    aufschubZulaessig false true 12 = false := by decide

/-- § 207a Abs 3: Keine Ausschreibung, wenn aus besonderen Gründen eine Leiterin oder ein Leiter mit Zustimmung zusätzlich eine oder zwei
    weitere Schulen leitet.
    @key p207a/abs3 -/
def mitbetrauungStattAusschreibung (besondereGruende zustimmung : Bool) (weitereSchulen : Nat) : Bool :=
  besondereGruende && zustimmung && decide (1 ≤ weitereSchulen) && decide (weitereSchulen ≤ 2)

example : mitbetrauungStattAusschreibung true true 1 = true ∧ mitbetrauungStattAusschreibung true true 2 = true ∧
    mitbetrauungStattAusschreibung true true 3 = false ∧ mitbetrauungStattAusschreibung true true 0 = false ∧
    mitbetrauungStattAusschreibung false true 1 = false ∧ mitbetrauungStattAusschreibung true false 1 = false := by decide

/-- § 207d: Bewerbung innerhalb eines Monats nach dem Tag der Ausschreibung; Tage der Hauptferien zählen nicht.
    @key p207d/t1/satz1 @key p207d/t1/satz2 @key p207d/t1/satz3 -/
def leitungsbewerbungRechtzeitig (ausschreibung eingereicht : Datum) (hauptferienTage : Nat) : Wertung :=
  bisTag ((ausschreibung.plusMonate 1).plusTage hauptferienTage) eingereicht

example : leitungsbewerbungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = .ja ∧ leitungsbewerbungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ 0 = .nein ∧
    leitungsbewerbungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 9, 9⟩ 39 = .ja ∧ leitungsbewerbungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 9, 10⟩ 39 = .nein := by
  decide +kernel

/-! ## Auswahlerfordernisse (§§ 207e, 207o) -/

/-- Angaben zur Bewerbung um eine leitende Funktion. -/
structure Bewerbung where
  /-- Die Ernennungserfordernisse sind erfüllt (Z 1). -/
  ernennungserfordernisse : Bool
  /-- Jahre erfolgreicher Lehrpraxis an einer Schule der genannten Art oder einer vergleichbaren Schule im EWR, der Türkei oder der Schweiz. -/
  lehrpraxisJahre : Nat
  /-- Erster Teil (20 ECTS) von „Schulen professionell führen“ oder gleichwertige Ausbildung. -/
  lehrgangTeil1 : Bool
  /-- Jahre in der Funktion Schulleitung (§ 207h Abs 2 Satz 4). -/
  schulleitungJahre : Nat
  /-- Eignung, Kompetenzen und Vorstellungen in der Bewerbung dargestellt (Abs 1). -/
  dargestellt : Bool
  /-- Persönliche, fachliche und pädagogische Eignung sowie Führungs- und Managementkompetenzen. -/
  eignung : Wertung

/-- § 207e Abs 2: Kommt die Person für die Auswahl in Betracht? Eine dreijährige Schulleitung ersetzt den ersten Lehrgangsteil.
    Für die Fassung vor dem 1. Jänner 2024 siehe § 248d Abs 2 (hier nicht gerechnet).
    @key p207e/abs1/satz1 @key p207e/abs1/s1/satz1 @key p207e/abs1/z1 @key p207e/abs1/z2 @key p207e/abs1/z3 @key p207e/abs2/satz1 @key p207e/abs2/z1
    @key p207e/abs2/z2 @key p207e/abs2/z3 @key p207e/abs2/z4 @key p207h/abs2/satz4 -/
def auswahlfaehig (b : Bewerbung) : Wertung :=
  if b.ernennungserfordernisse && decide (5 ≤ b.lehrpraxisJahre) && (b.lehrgangTeil1 || decide (3 ≤ b.schulleitungJahre)) && b.dargestellt
  then b.eignung else .nein

/-- Muster: alle Erfordernisse erfüllt. -/
def bewerbungMuster : Bewerbung :=
  { ernennungserfordernisse := true, lehrpraxisJahre := 5, lehrgangTeil1 := true, schulleitungJahre := 0, dargestellt := true, eignung := .ja }

/-- Befund: Ohne fünf Jahre Lehrpraxis oder ohne Lehrgangsteil und ohne drei Jahre Schulleitung kommt man nicht in Betracht. -/
theorem bdg_auswahl_nur_mit_praxis_und_lehrgang :
    auswahlfaehig { bewerbungMuster with lehrpraxisJahre := 4 } = .nein ∧
    auswahlfaehig { bewerbungMuster with lehrgangTeil1 := false, schulleitungJahre := 2 } = .nein ∧
    auswahlfaehig { bewerbungMuster with lehrgangTeil1 := false, schulleitungJahre := 3 } = .ja := by decide

example : auswahlfaehig bewerbungMuster = .ja ∧ auswahlfaehig { bewerbungMuster with ernennungserfordernisse := false } = .nein ∧
    auswahlfaehig { bewerbungMuster with dargestellt := false } = .nein ∧ auswahlfaehig { bewerbungMuster with eignung := .offen } = .offen ∧
    auswahlfaehig { bewerbungMuster with eignung := .nein } = .nein := by decide

/-- Minderheiten-Schulen (Minderheiten-Schulgesetz für Kärnten oder das Burgenland) im Schulcluster. -/
inductive Minderheitenschulen where
  | keine
  | minderzahl
  | ueberwiegend
  deriving DecidableEq, Repr

/-- § 207o Abs 3 und 4: Zusätzliche Erfordernisse für die Schulcluster-Leitung: Schulmanagementkurs oder Hochschullehrgang; bei überwiegend
    Minderheiten-Schulen die Unterrichtsbefähigung, bei Minderheiten-Schulen in der Minderzahl Sprachkenntnisse B 1 (Lesart).
    @key p207o/abs3 @key p207o/abs4/satz1 @key p207o/abs4/satz2 -/
def clusterErfordernisse (schulmanagementkurs hochschullehrgang : Bool) (m : Minderheitenschulen) (unterrichtsbefaehigung b1 : Bool) : Bool :=
  (schulmanagementkurs || hochschullehrgang) && (match m with
    | .keine => true
    | .minderzahl => b1
    | .ueberwiegend => unterrichtsbefaehigung)

example : clusterErfordernisse true false .keine false false = true ∧ clusterErfordernisse false true .keine false false = true ∧
    clusterErfordernisse false false .keine true true = false ∧ clusterErfordernisse true false .minderzahl false true = true ∧
    clusterErfordernisse true false .minderzahl true false = false ∧ clusterErfordernisse true false .ueberwiegend true false = true ∧
    clusterErfordernisse true false .ueberwiegend false true = false := by decide

/-! ## Begutachtungskommission (§ 207f) -/

/-- § 207f Abs 8: Beschlussfähigkeit. Bei der ersten Sitzung müssen alle stimmberechtigten Mitglieder (`stimmberechtigte`) anwesend sein,
    ab der neuerlichen Sitzung genügen der Vorsitz und ein weiteres stimmberechtigtes Mitglied.
    @key p207f/abs8/satz1 @key p207f/abs8/satz3 -/
def beschlussfaehig (neuerlicheSitzung vorsitzAnwesend : Bool) (anwesende stimmberechtigte : Nat) : Bool :=
  if neuerlicheSitzung then vorsitzAnwesend && decide (2 ≤ anwesende) else decide (stimmberechtigte ≤ anwesende)

example : beschlussfaehig false true 4 4 = true ∧ beschlussfaehig false true 3 4 = false ∧ beschlussfaehig true true 2 4 = true ∧
    beschlussfaehig true true 1 4 = false ∧ beschlussfaehig true false 3 4 = false := by decide

/-- § 207f Abs 8 Satz 4 und Abs 8a: Stimmenmehrheit, bei Gleichstand der Vorsitz; im Umlaufweg nur einstimmig.
    Im Umlaufweg zählt zu `nein` auch, wer nicht zugestimmt hat (Abs 8a: Zustimmung der anderen Mitglieder).
    @key p207f/abs8/satz4 @key p207f/abs8a/satz3 -/
def angenommen (umlauf vorsitzDafuer : Bool) (ja nein : Nat) : Bool :=
  if umlauf then decide (nein = 0) && decide (0 < ja) else decide (nein < ja) || (decide (ja = nein) && vorsitzDafuer)

example : angenommen false false 3 1 = true ∧ angenommen false true 2 2 = true ∧ angenommen false false 2 2 = false ∧
    angenommen false true 1 3 = false ∧ angenommen true true 4 0 = true ∧ angenommen true true 3 1 = false ∧ angenommen true true 0 0 = false := by
  decide
example : angenommen true false 1 0 = true := by decide

/-- § 207f Abs 10 Satz 2: Wer schon auf diesem Weg eine Leitung erlangt hat, kann im vereinfachten Verfahren begutachtet werden.
    `bisher` ist die Funktion, die durch ein Ausschreibungs- und Bewerbungsverfahren mit Ernennung oder Bestellung erlangt wurde.
    `reichtAus`: das vereinfachte Verfahren genügt zur Überprüfung der Eignung.
    @key p207f/abs10/satz2 -/
def vereinfachtZulaessig (ziel : Funktion) (bisher : Option Funktion) (reichtAus : Wertung) : Wertung :=
  let passend : Bool := match ziel, bisher with
    | .schulleitung _, some (.schulleitung _) | .schulleitung _, some .clusterLeitung => true
    | .clusterLeitung, some (.schulleitung _) | .clusterLeitung, some .clusterLeitung => true
    | .abteilungsvorstehung, some b | .fachvorstehung, some b | .erziehungsleitung, some b =>
      b == .abteilungsvorstehung || b == .fachvorstehung || b == .erziehungsleitung
    | _, _ => false
  if passend then reichtAus else .nein

example : vereinfachtZulaessig (.schulleitung 20) (some (.schulleitung 15)) .ja = .ja ∧ vereinfachtZulaessig .clusterLeitung (some (.schulleitung 15)) .ja = .ja ∧
    vereinfachtZulaessig (.schulleitung 20) (some .clusterLeitung) .offen = .offen ∧ vereinfachtZulaessig .clusterLeitung (some .clusterLeitung) .nein = .nein ∧
    vereinfachtZulaessig .abteilungsvorstehung (some .fachvorstehung) .ja = .ja ∧ vereinfachtZulaessig .fachvorstehung (some .erziehungsleitung) .ja = .ja ∧
    vereinfachtZulaessig .erziehungsleitung (some .abteilungsvorstehung) .ja = .ja ∧ vereinfachtZulaessig (.schulleitung 20) (some .fachvorstehung) .ja = .nein ∧
    vereinfachtZulaessig .abteilungsvorstehung (some (.schulleitung 20)) .ja = .nein ∧ vereinfachtZulaessig (.schulleitung 20) none .ja = .nein := by decide

/-- Bewertungsstufe der Begutachtungskommission (§ 207f Abs 11 Satz 1). -/
inductive Grad where
  | geringer
  | hoch
  | hoechst
  deriving DecidableEq, Repr

/-- Rang der Stufe, höher ist besser. -/
def Grad.rang : Grad → Nat
  | .geringer => 0
  | .hoch => 1
  | .hoechst => 2

/-- § 207f Abs 14: Sind dem Zentralausschuss auf Verlangen die Ernennungsgründe mitzuteilen? Wenn die ernannte Person schwächer bewertet war
    als die beste Mitbewerberin oder der beste Mitbewerber.
    @key p207f/abs11/satz1 @key p207f/abs14 -/
def gruendeMitzuteilen (ernannt besteAndere : Grad) (zentralausschussVerlangt : Bool) : Bool :=
  zentralausschussVerlangt && decide (ernannt.rang < besteAndere.rang)

example : gruendeMitzuteilen .hoch .hoechst true = true ∧ gruendeMitzuteilen .geringer .hoch true = true ∧
    gruendeMitzuteilen .hoch .hoechst false = false ∧ gruendeMitzuteilen .hoch .hoch true = false ∧
    gruendeMitzuteilen .hoechst .geringer true = false := by decide

/-- § 207f Abs 13 und § 207m Abs 2: Die Bewerberin oder der Bewerber hat keinen Rechtsanspruch auf die Stelle und keine Parteistellung,
    gleich wie die Kommission sie oder ihn bewertet hat.
    @key p207f/abs13 @key p207f/abs12/satz2 @key p207m/abs2/satz1 @key p207m/abs2/satz2 -/
def anspruchAufStelle (_bewertung : Grad) : Bool := false

/-- Befund: Auch die beste Bewertung gibt keinen Anspruch. -/
theorem bdg_leitung_kein_anspruch : ∀ g : Grad, anspruchAufStelle g = false := fun _ => rfl

/-- § 207g Abs 1: Bei weniger als drei geeigneten Bewerbungen kann neu ausgeschrieben werden (Ermessen).
    @key p207g/abs1 -/
def neuausschreibungMoeglich (geeignete : Nat) : Bool := decide (geeignete < 3)

example : neuausschreibungMoeglich 2 = true ∧ neuausschreibungMoeglich 3 = false := by decide

/-- § 207g Abs 2: Wird die Stelle nicht verliehen, ist weiter auszuschreiben, bis sie besetzt ist.
    @key p207g/abs2 -/
def weiterAuszuschreiben (verliehen : Bool) : Bool := !verliehen

example : weiterAuszuschreiben false = true ∧ weiterAuszuschreiben true = false := by decide

/-! ## Befristung und Ende der Leitung (§§ 207h, 207i) -/

/-- § 207h Abs 1: Die erste Ernennung gilt fünf Jahre; auf Antrag werden bis zu zwei Jahre schon geleisteter Leitung eingerechnet.
    Liefert die Dauer der befristeten Wirksamkeit in Monaten.
    @key p207h/abs1/satz1 @key p207h/abs1/satz2 -/
def befristungMonate (antrag : Bool) (fruehereMonate : Nat) : Nat := 60 - (if antrag then min fruehereMonate 24 else 0)

/-- Befund: Mit oder ohne Anrechnung dauert die Befristung mindestens drei und höchstens fünf Jahre. -/
theorem bdg_leitung_befristet_fuenf_jahre (a : Bool) (m : Nat) : 36 ≤ befristungMonate a m ∧ befristungMonate a m ≤ 60 := by
  unfold befristungMonate
  cases a <;> simp <;> omega

example : befristungMonate true 24 = 36 ∧ befristungMonate true 60 = 36 ∧ befristungMonate true 7 = 53 ∧ befristungMonate false 24 = 60 := by decide

/-- § 207h Abs 1 Satz 3: Antrag auf Einrechnung bis spätestens zwei Jahre nach Wirksamkeit der Ernennung.
    @key p207h/abs1/satz3 -/
def einrechnungsantragRechtzeitig (wirksam antrag : Datum) : Wertung := bisTag (wirksam.plusJahre 2) antrag

example : einrechnungsantragRechtzeitig ⟨2027, 2, 1⟩ ⟨2029, 2, 1⟩ = .ja ∧ einrechnungsantragRechtzeitig ⟨2027, 2, 1⟩ ⟨2029, 2, 2⟩ = .nein := by
  decide +kernel

/-- § 207h Abs 2: Frist in Monaten für den Hochschullehrgang (60 ECTS): vier Jahre und sechs Monate, verkürzt um die Einrechnung.
    @key p207h/abs2/satz1 @key p207h/abs2/satz3 -/
def lehrgangsfristMonate (eingerechneteMonate : Nat) : Nat := 54 - eingerechneteMonate

example : lehrgangsfristMonate 0 = 54 ∧ lehrgangsfristMonate 24 = 30 := by decide

/-- § 207h Abs 2 Satz 4: Noch zu erbringende ECTS nach mindestens dreijähriger Schulleitung; zwei Lesarten (siehe Spannungen).
    Ohne diese Schulleitung 60.
    @key p207h/abs2/satz4 -/
def restEcts (schulleitungJahre : Nat) : Nat × Nat := if 3 ≤ schulleitungJahre then (10, 30) else (60, 60)

/-- Befund: Nach drei Jahren Schulleitung bleiben je nach Lesart 10 oder 30 der 60 ECTS. -/
theorem bdg_ects_nach_schulleitung : restEcts 3 = (10, 30) ∧ restEcts 2 = (60, 60) := by decide

/-- § 207h Abs 3 Satz 1 und 3: Eine neuerliche Ernennung ist nur zulässig, wenn der Lehrgang absolviert ist; sie braucht keine
    Ausschreibung und wirkt unbefristet. Zulässig ist nicht dasselbe wie geschuldet.
    @key p207h/abs3/satz1 @key p207h/abs3/satz3 -/
def neuerlicheErnennung (lehrgangErfuellt : Bool) : Wertung := if lehrgangErfuellt then .offen else .nein

example : neuerlicheErnennung true = .offen ∧ neuerlicheErnennung false = .nein := by decide

/-- § 207h Abs 3 Satz 2: Die Mitteilung, ob neuerlich ernannt wird, kommt frühestens sechs und spätestens drei Monate vor Fristablauf.
    @key p207h/abs3/satz2 -/
def mitteilungImFenster (ablauf mitteilung : Datum) : Bool :=
  ablauf.le (mitteilung.plusMonate 6) && (mitteilung.plusMonate 3).le ablauf

example : mitteilungImFenster ⟨2032, 9, 1⟩ ⟨2032, 3, 1⟩ = true ∧ mitteilungImFenster ⟨2032, 9, 1⟩ ⟨2032, 2, 28⟩ = false ∧
    mitteilungImFenster ⟨2032, 9, 1⟩ ⟨2032, 6, 1⟩ = true ∧ mitteilungImFenster ⟨2032, 9, 1⟩ ⟨2032, 6, 2⟩ = false := by decide +kernel

/-- Neue Stellung nach dem Ende der Leitung. -/
inductive Nachher where
  /-- Überleitung auf die zuletzt vor der Ernennung innegehabte Lehrerstelle. -/
  | fruehereStelle
  /-- Lehrerstelle derselben Verwendungsgruppe wie als Leitung. -/
  | gleicheVerwendungsgruppe
  /-- Lehrerstelle ohne Leitungsfunktion in derselben Verwendungsgruppe. -/
  | ohneLeitungGleicheGruppe
  /-- Das Gesetz sagt hier nichts (nicht im Dienststand). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 207h Abs 4: Ohne neuerliche Ernennung (Befristung läuft aus), im Dienststand.
    @key p207h/abs4/satz1 @key p207h/abs4/satz2 -/
def nachBefristung (imDienststand hatteVorherStelle : Bool) : Nachher :=
  if !imDienststand then .nichtGeregelt
  else if hatteVorherStelle then .gleicheVerwendungsgruppe else .ohneLeitungGleicheGruppe

example : nachBefristung true true = .gleicheVerwendungsgruppe ∧ nachBefristung true false = .ohneLeitungGleicheGruppe ∧
    nachBefristung false true = .nichtGeregelt := by decide

/-- § 207i Abs 1: Abberufung jederzeit möglich, wenn sich die Person nicht bewährt hat, nach Befassung der Personalvertretung.
    „kann“: Ermessen.
    @key p207i/abs1/satz1 -/
def abberufungMoeglich (bewaehrt : Wertung) (personalvertretungBefasst : Bool) : Wertung :=
  bewaehrt.nicht.und (.ofBool personalvertretungBefasst)

example : abberufungMoeglich .nein true = .ja ∧ abberufungMoeglich .ja true = .nein ∧ abberufungMoeglich .offen true = .offen ∧
    abberufungMoeglich .nein false = .nein := by decide

/-- § 207i Abs 2 und 3: Überleitung nach der Abberufung, im Dienststand.
    @key p207i/abs2/satz1 @key p207i/abs3 -/
def nachAbberufung (imDienststand hatteVorherStelle : Bool) : Nachher :=
  if !imDienststand then .nichtGeregelt
  else if hatteVorherStelle then .fruehereStelle else .ohneLeitungGleicheGruppe

example : nachAbberufung true true = .fruehereStelle ∧ nachAbberufung false true = .nichtGeregelt ∧
    nachAbberufung true false = .ohneLeitungGleicheGruppe ∧ nachAbberufung false false = .nichtGeregelt := by decide

/-! ## Schulcluster (§§ 207n bis 207q) -/

/-- § 207n Abs 3 Z 2 und Abs 7: Gruppen von je 20 Schülerinnen und Schülern, aufgerundet.
    @key p207n/abs3/z2 -/
def gruppen (schueler : Nat) : Nat := (schueler + 19) / 20

/-- § 207n Abs 7 Satz 2: Anrechnung für die Schuladministration in Tausendstel Werteinheiten: je Gruppe 0,525.
    @key p207n/abs7/satz2 -/
def administrationTausendstelWE (schueler : Nat) : Nat := 525 * gruppen schueler

example : gruppen 0 = 0 ∧ gruppen 20 = 1 ∧ gruppen 21 = 2 ∧ administrationTausendstelWE 400 = 10500 ∧
    administrationTausendstelWE 401 = 11025 := by decide

/-- § 207n Abs 3 Z 3: Werteinheiten des Clusters als Summe der je Schule ermittelten (in Tausendstel).
    @key p207n/abs3/z1 @key p207n/abs3/z3 -/
def clusterWerteinheiten (jeSchule : List Nat) : Nat := jeSchule.sum

example : clusterWerteinheiten [12000, 8500, 500] = 21000 := by decide

/-- § 207n Abs 6: Jede dem Sekretariat zugewiesene Werteinheit entspricht 8 % einer Verwaltungsplanstelle; Sekretariatspersonal erst ab dem
    zweiten Jahr nach der Errichtung (Abs 5 Z 2). Ergebnis in Prozent einer Planstelle.
    @key p207n/abs5/z2 @key p207n/abs6 -/
def sekretariatProzent (abZweitemJahr : Bool) (werteinheiten : Nat) : Nat := if abZweitemJahr then 8 * werteinheiten else 0

example : sekretariatProzent true 5 = 40 ∧ sekretariatProzent false 5 = 0 := by decide

/-- Was mit der bisherigen Schulleitung bei Errichtung des Clusters geschieht. -/
inductive Bisherige where
  /-- Die Funktion endet, und im ersten Schuljahr ist die Person mit der Bereichsleitung betraut. -/
  | bereichsleitungImErstenJahr
  /-- Die Funktion endet; an der Schule der Cluster-Leitung gibt es keine Bereichsleitung. -/
  | endet
  deriving DecidableEq, Repr

/-- § 207n Abs 11: Mit der Errichtung endet an jeder Schule die Leitung und wird nicht nachbesetzt; Überleitung nach § 207i Abs 2 und 3.
    @key p207n/abs11/satz1 @key p207n/abs11/satz2 @key p207n/abs11/satz3 @key p207n/abs4/satz2 -/
def beiErrichtung (schuleDerClusterLeitung : Bool) : Bisherige :=
  if schuleDerClusterLeitung then .endet else .bereichsleitungImErstenJahr

example : beiErrichtung false = .bereichsleitungImErstenJahr ∧ beiErrichtung true = .endet := by decide

/-- § 207n Abs 9: Eine Lehrperson mit schulfester Stelle im Cluster darf außerhalb nur mit Zustimmung verwendet werden. Für andere
    sagt der Absatz nichts.
    @key p207n/abs9 -/
def verwendungAusserhalbCluster (schulfeste zustimmung : Bool) : Wertung :=
  if !schulfeste then .offen else if zustimmung then .ja else .nein

example : verwendungAusserhalbCluster true true = .ja ∧ verwendungAusserhalbCluster true false = .nein ∧
    verwendungAusserhalbCluster false false = .offen := by decide

/-- § 207q Abs 2 Z 6: Dienstzulage der Bereichsleitung im gemischten Cluster mit zusätzlichen schulartenspezifischen Aufgaben: um 20 vH
    erhöht. Betrag in Cent, Rechnung in Zehnteln, ungerundet.
    @key p207q/abs2/z6 -/
def zulageZehntelCent (gemischterCluster zusaetzlicheAufgaben : Bool) (zulageCent : Nat) : Nat :=
  if gemischterCluster && zusaetzlicheAufgaben then 12 * zulageCent else 10 * zulageCent

example : zulageZehntelCent true true 30001 = 360012 ∧ zulageZehntelCent true false 30001 = 300010 ∧
    zulageZehntelCent false true 30001 = 300010 := by decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert p207/abs1: Grundsatz der Ausschreibung vor der Besetzung; die Ausnahme rechnet `mitbetrauungStattAusschreibung`
@nicht-modelliert p207b: Inhalt der Ausschreibung und zusätzliche Kenntnisse; ob eine Ausschreibung mangelhaft ist, regelt der Paragraf ohne Rechtsfolge
@nicht-modelliert p207c: Verlautbarung wie bei § 203c (Jobbörse der Republik); eigene Rechtsfolge eines Verstoßes ist nicht angeordnet
@nicht-modelliert p207e/abs1/s1/satz2: Pflicht zum Auswahlverfahren vor der Kommission; der Ablauf steht in § 207f
@nicht-modelliert p207e/abs3: Auswahl der Person mit dem höchsten Ausmaß ist eine Soll-Anordnung an die Behörde ohne Anspruch (§ 207f Abs 13)
@nicht-modelliert p207f/abs1: Sitz der Kommission
@nicht-modelliert p207f/abs2: Zusammensetzung der stimmberechtigten Mitglieder (Bildungsdirektion, Schulaufsicht, Fachausschuss, Gewerkschaft)
@nicht-modelliert p207f/abs3: beratende Mitglieder
@nicht-modelliert p207f/abs4: Vertretung bei Abteilungs-, Fachvorstehung und Erziehungsleitung durch die Schulleitung
@nicht-modelliert p207f/abs5: Entsendung bei der Schulcluster-Leitung und beim Minderheitenschulwesen
@nicht-modelliert p207f/abs6: Unabhängigkeit, Geheimhaltung und Ausschluss der Mitglieder mit Disziplinarverfahren oder Außerdienststellung
@nicht-modelliert p207f/abs7: Vorsitz und Einberufung
@nicht-modelliert p207f/abs8/satz2: Pflicht zur neuerlichen Einberufung; die Folge für die Beschlussfähigkeit rechnet `beschlussfaehig`
@nicht-modelliert p207f/abs8a/satz1: Kann-Befugnis zum Umlaufbeschluss
@nicht-modelliert p207f/abs8a/satz2: Erfordernis eines begründeten Antrags im Umlauf
@nicht-modelliert p207f/abs8a/satz4: Form der Zustimmung
@nicht-modelliert p207f/abs8a/satz5: Aktenvermerk
@nicht-modelliert p207f/abs9: Prüfung, Ausscheiden und Übermittlung an Schulgremium und Dienststellenausschuss mit dreiwöchiger Stellungnahme; Verfahrensschritte ohne Rechtsfolge eines Versäumnisses
@nicht-modelliert p207f/abs10/satz1: Assessment und Anhörung, Ablauf des Verfahrens
@nicht-modelliert p207f/abs11/satz2: Gutachten binnen drei Monaten; ab wann die Frist läuft, sagt der Satz nicht
@nicht-modelliert p207f/abs11/satz3: Einsicht eines Mitglieds des Schulgremiums mit zwei Wochen Frist, Verfahrensrecht des Gremiums
@nicht-modelliert p207f/abs12/satz1: Zuständigkeit für die Auswahl
@nicht-modelliert p207f/abs15: Zusammensetzung an unmittelbar dem Ministerium unterstehenden Schulen
@nicht-modelliert p207f/abs16: Verordnungsermächtigung für die Geschäftsordnung
@nicht-modelliert p207h/abs2/satz2: Anrechnung gleichwertiger Ausbildungen nach Zweckmäßigkeit
@nicht-modelliert p207h/abs4/satz3: Lehrverpflichtung nach der tatsächlichen Verwendung
@nicht-modelliert p207h/abs5: Zuständigkeit an unmittelbar dem Ministerium unterstehenden Schulen
@nicht-modelliert p207i/abs1/satz2: Einleitung zur Zuständigkeit für die Abberufung
@nicht-modelliert p207i/abs1/z1: Zuständigkeit der Bildungsdirektion
@nicht-modelliert p207i/abs1/z2: Zuständigkeit des Ministeriums
@nicht-modelliert p207i/abs2/satz2: Lehrverpflichtung nach der tatsächlichen Verwendung
@nicht-modelliert p207j: An land- und forstwirtschaftlichen Bundeslehranstalten treten Ministerium und die Abschnitte II bis V des Ausschreibungsgesetzes an die Stelle von Bildungsdirektion und § 207f; Zuständigkeiten, deren Inhalt im Ausschreibungsgesetz steht
@nicht-modelliert p207m/abs1: Vorbehalt des Privatschulgesetzes, des land- und forstwirtschaftlichen Privatschulgesetzes und des Religionsunterrichtsgesetzes
@nicht-modelliert p207m/abs2/satz3: Rest des Satzes 2 (3. und 5. Unterabschnitt)
@nicht-modelliert p207n/abs1: Die Schulen bleiben Schulen, Dienststelle ist der Cluster (§ 278 Abs 1)
@nicht-modelliert p207n/abs2: Inhalt des Errichtungsakts
@nicht-modelliert p207n/abs3/satz1: Einleitung der Ermittlung, gerechnet in `clusterWerteinheiten`
@nicht-modelliert p207n/abs3/s1: Stichtag der Schulstatistik als Datenquelle
@nicht-modelliert p207n/abs4/satz1: Zuweisung der Bereichsleitungs-Werteinheiten nach den Bandbreiten des BLVG, Ermessen der Cluster-Leitung
@nicht-modelliert p207n/abs5/satz1: Einleitung der Zuweisungsmöglichkeiten
@nicht-modelliert p207n/abs5/z1: Kann-Verwendung für die Minderung der Unterrichtsverpflichtung der Cluster-Leitung (§ 2a BLVG)
@nicht-modelliert p207n/abs5/z3: Kann-Verwendung für Agenden nach § 9 Abs 1d BLVG
@nicht-modelliert p207n/abs5/z4: Kann-Verwendung für die Cluster-Administration
@nicht-modelliert p207n/abs5/s1: Schlussteil zu den Z 1 bis 4
@nicht-modelliert p207n/abs7/satz1: Betrauung mit der Schuladministration unter den Voraussetzungen des § 9 Abs 2 BLVG
@nicht-modelliert p207n/abs8: Umwidmung der Administrations-Werteinheiten auf Sekretariat oder Cluster-Administration nach Ermessen
@nicht-modelliert p207n/abs10: Dienststelle im reisegebührenrechtlichen Sinn und Wahlrecht zur Personalvertretung
@nicht-modelliert p207o/abs2/satz1: Verweis auf die Bestimmungen über die Schulleitung
@nicht-modelliert p207o/abs2/satz2: Ernennungserfordernisse gelten durch die Erfordernisse für eine Schule des Clusters als erfüllt
@nicht-modelliert p207o/abs5: Aufgaben der Cluster-Leitung ohne eigene Rechnung
@nicht-modelliert p207o/abs6: Zuweisung der Werteinheiten, Zuständigkeit
@nicht-modelliert p207p/abs1: Umschreibung der Cluster-Administration
@nicht-modelliert p207p/abs2: Aufgaben der Bereichsleitung nach § 55d SchUG, Verweis
@nicht-modelliert p207p/abs3: Unterstützungspflicht bei überschießender Einrechnung nach § 9 Abs 1c BLVG
@nicht-modelliert p207q/abs1: Verfassungsbestimmung: der gemischte Cluster bildet dienstrechtlich eine Dienststelle
@nicht-modelliert p207q/abs2/satz1: Einleitung der Maßgaben für den gemischten Cluster
@nicht-modelliert p207q/abs2/z1: Zusammensetzung der Kommission im gemischten Cluster (sechs Mitglieder)
@nicht-modelliert p207q/abs2/z2: zusätzliches Mitglied des Schulerhalters
@nicht-modelliert p207q/abs2/z3: Verfassungsbestimmung: Auswahl durch die Bildungsdirektion im Einvernehmen, Zuständigkeit
@nicht-modelliert p207q/abs2/z4: Ressourcen nach § 207n Abs 3 und § 26c LDG, Verweis
@nicht-modelliert p207q/abs2/z5: Kann-Übertragung zusätzlicher Aufgaben; die Zulage rechnet `zulageZehntelCent`
-/

end AustrianLawLean.BDG.LehrerLeitung
