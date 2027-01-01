import AustrianLawLean.BDG.Verwaltungsdienst
import AustrianLawLean.BDG.Teilzeit
import AustrianLawLean.BDG.Ernennung
import AustrianLawLean.BDG.Ruhestand

/-!
# Bundesbeamte: Exekutivdienst und Militärischer Dienst (§§ 142 bis 152d BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Beamtinnen und Beamte des Bundes im Exekutivdienst (Polizei, Justizwache) und Militärpersonen (Berufsmilitärpersonen und Militärpersonen
auf Zeit). Nicht Vertragsbedienstete, Landes- und Gemeindebedienstete und Richterinnen und Richter.
§ 142 (`NOR40038984`), § 143 (`NOR40274179`), § 144 (`NOR40034433`), § 145 (`NOR40159610`), § 145a (`NOR40250373`), § 145b (`NOR40250374`),
§ 145d (`NOR40145341`), § 145e (`NOR40114901`), § 146 (`NOR40189190`), § 147 (`NOR40274180`), § 148 (`NOR40211991`), § 149 (`NOR40265555`),
§ 150 (`NOR12115502`), § 151 (`NOR40206340`), § 152 (`NOR40206341`), § 152b (`NOR40211992`), § 152c (`NOR40250375`), § 152d (`NOR40215924`).
Eine am 1. Juni 2029 abweichende Fassung dieser Paragrafen zeigt das RIS nicht.

Zitate:
* **§ 145 Abs 1 BDG:** „Wird ein Beamter des Exekutivdienstes auf Grund einer in Ausübung des Exekutivdienstes getroffenen Wahrnehmung zu einer
  Einvernahme als Zeuge vor Gericht oder vor eine Verwaltungsbehörde geladen, so gilt die Zeit der notwendigen Anwesenheit bei der betreffenden
  Behörde als Dienstzeit. Diese Zeit beginnt 60 Minuten vor dem festgesetzten Ladungstermin und endet 60 Minuten nach Beendigung der Zeugeneinvernahme.“
* **§ 151 Abs 5 BDG:** „Die Kündigungsfrist hat mit Ablauf eines Kalendermonates zu enden und beträgt nach einer Dauer des Dienstverhältnisses von
  weniger als zwei Jahren einen Monat, von zwei Jahren zwei Monate und von vier Jahren drei Monate. Der Dauer des Dienstverhältnisses ist die Dauer
  des Präsenz- oder Ausbildungsdienstes zuzurechnen.“
* **§ 152d BDG:** „Die §§ 91 Abs. 1, 92 bis 97, 103 und 105 bis 135 sind auf die dem Anwendungsbereich des HDG 2014 unterliegenden Militärpersonen
  nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §151" --gericht Vwgh --text` (4 Treffer, alle gelesen) und "BDG 1979 §145b" (5 Treffer, Kopfdaten gelesen).
* **VwGH Ra 2016/12/0072 (ECLI:AT:VWGH:2019:RA2016120072.L03):** Das Ende des Dienstverhältnisses einer Militärperson auf Zeit (§ 151 Abs 2 und 3)
  ist eine Beendigung des Dienstverhältnisses, nicht ein Übertritt in den Ruhestand. Die Fassung des § 151 war die aus 1995.
* **VwGH Ra 2023/12/0006 (ECLI:AT:VWGH:2024:RA2023120006.L04):** Zu §§ 145b, 152c (zusammen mit § 141a), siehe `BDG.Verwaltungsdienst`.
* Zu den übrigen Paragrafen nicht abgefragt.

## Spannungen

Keine belegte Spannung gefunden; Rechtsprechung nur wie oben abgefragt.

## Befunde

* **Zeugenladung (`bdg_zeugenzeit_mindestens_zwei_stunden`):** Die Dienstzeit der Polizistin oder des Polizisten als Zeugin oder Zeuge umfasst mit den
  je 60 Minuten davor und danach mindestens zwei Stunden.
* **Militärperson auf Zeit (`bdg_kuendigungsfrist_staffel`):** Die Kündigungsfrist wächst mit der Dauer (samt Präsenzdienst) auf höchstens drei Monate.

## Annahmen

* § 145 Abs 2 Satz 2 (Freizeitausgleich 1 zu 1) gilt nach dem Wortlaut „Eine solche Dienstzeit“ für die Dienstzeit der Beschuldigtenladung; für die
  Zeugenladung sagt er nichts (`.offen`).
* § 151 Abs 3 Z 1: Das ‚Jahr, in dem die Militärperson auf Zeit das 40. Lebensjahr vollendet‘ ist das Kalenderjahr des Tages vor dem 40. Geburtstag.
* § 151 Abs 2 Satz 3: „einem Jahr oder einem Jahr und sechs Monaten oder einem Vielfachen dieser Zeiträume“ heißt Vielfache von 12 oder von 18 Monaten,
  nicht Summen aus beiden. Die Gesamtdauer zählt samt der neuen Bestellung und darf 180 Monate nicht übersteigen.
* § 151 Abs 5: „von zwei Jahren“ ab 24 vollendeten Monaten, „von vier Jahren“ ab 48.

## Nicht modelliert

* @nicht-modelliert 10008470/p142: Aufzählung der Verwendungs- und Funktionsgruppen des Exekutivdienstes; als Typ im Modul.
* @nicht-modelliert 10008470/p143/abs1: Zuständigkeit für die Bewertung und Bedachtnahme auf Anlage 1; Folge: die Einstufung ist Eingabe.
* @nicht-modelliert 10008470/p143/abs2: Begriff der Richtverwendungen; ohne Rechtsfolge im Modell.
* @nicht-modelliert 10008470/p143/abs3: Bewertungsmerkmale; wertende Maßstäbe.
* @nicht-modelliert 10008470/p143/abs4: Neubewertung bei Verlust der Identität des Arbeitsplatzes; Folge: neues Verfahren, Eingabe gleicherSachverhalt.
* @nicht-modelliert 10008470/p144/abs2: Grundausbildungen nach dienstlichem Bedarf, Zulassung nach § 4 Abs 3; kein Anspruch bestimmter Höhe.
* @nicht-modelliert 10008470/p144/abs4: Weitere Ausbildung als Ernennungsbedingung bestimmt die Ministerin oder der Minister.
* @nicht-modelliert 10008470/p145a/abs3: Verordnung über das Führen der Dienstgrade; nicht gelesen.
* @nicht-modelliert 10008470/p145a/abs4: Höhere Verwendungsbezeichnung bei Auslandsentsendung nach KSE-BVG; Verordnung nicht gelesen.
* @nicht-modelliert 10008470/p145a/abs5: Rechtsfolgen knüpfen bei Auslandsentsandten an den Inlandstitel; Folge: kein höherer Bezug durch die Auslandsbezeichnung.
* @nicht-modelliert 10008470/p145a/abs6: Eigene Bezeichnung für die Leitung der Bundespolizeidirektion; Name ohne Rechtsfolge.
* @nicht-modelliert 10008470/p145b/abs4: Nicht zu vertretende Gründe, wortgleich § 141a Abs 4; `BDG.Verwaltungsdienst.vertretenNach141a`.
* @nicht-modelliert 10008470/p145b/abs10: Abberufung jederzeit ohne Gründe aus der Kabinettsverwendung; Folge: kein Versetzungsschutz.
* @nicht-modelliert 10008470/p147/abs1: Zuständigkeit für die Bewertung und Bedachtnahme auf Anlage 1; Folge: die Einstufung ist Eingabe.
* @nicht-modelliert 10008470/p147/abs2: Begriff der Richtverwendungen.
* @nicht-modelliert 10008470/p147/abs3: Bewertungsmerkmale, einschließlich Führungsverantwortung; wertende Maßstäbe.
* @nicht-modelliert 10008470/p147/abs4: Neubewertung bei Identitätsverlust; Folge: neues Verfahren, Eingabe gleicherSachverhalt.
* @nicht-modelliert 10008470/p151/abs1/satz2: §§ 13 und 15b bis 16 (Ruhestand) gelten nicht; Folge: kein Übertritt mit 65 und keine Korridorpension für Militärpersonen auf Zeit.
* @nicht-modelliert 10008470/p151/abs5/satz3: §§ 10 bis 12 (provisorisches Dienstverhältnis) gelten nicht; Folge: keine Definitivstellung.
* @nicht-modelliert 10008470/p151/abs6: Ernennung in eine andere Verwendungsgruppe ändert nur das Dienstverhältnis; Folge: keine Beendigung.
* @nicht-modelliert 10008470/p151/abs8: Verordnung der Bundesregierung über vorbehaltene Planstellen; nicht gelesen.
* @nicht-modelliert 10008470/p152/abs3: Zusätze zum Dienstgrad je Verwendung; Namen ohne Rechtsfolge.
* @nicht-modelliert 10008470/p152/abs4: Bezeichnungen für Militärärzte; Ermessen („können“), Namen.
* @nicht-modelliert 10008470/p152/abs5: Verordnung über Bezeichnungen der Militärseelsorger; nicht gelesen.
* @nicht-modelliert 10008470/p152/abs6: Verordnung über das Führen der Dienstgrade; nicht gelesen.
* @nicht-modelliert 10008470/p152/abs7: Verwendungsbezeichnung bei Auslandsentsendung nach KSE-BVG durch Verordnung.
* @nicht-modelliert 10008470/p152/abs8: Rechtsfolgen knüpfen an den Inlandstitel.
* @nicht-modelliert 10008470/p152/abs9: Abs 7 und 8 auch im militärdiplomatischen Dienst und bei Entsendung nach § 39a; Bezeichnung je Einzelfall.
* @nicht-modelliert 10008470/p152b/abs3/satz2: Dienstzuteilung bei Personalstand einer anderen Dienststelle; Folge: Betrauung gilt als Dienstzuteilung.
* @nicht-modelliert 10008470/p152b/abs4: Abberufung jederzeit ohne Gründe; kein Versetzungsschutz.
* @nicht-modelliert 10008470/p152b/abs5: Weiterbestellungen zulässig; kein Anspruch.
* @nicht-modelliert 10008470/p152c/abs4: Nicht zu vertretende Gründe, wortgleich § 141a Abs 4; `BDG.Verwaltungsdienst.vertretenNach141a`.
* @nicht-modelliert 10008470/p152c/abs13: Abberufung jederzeit ohne Gründe aus der Kabinettsverwendung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 142 bis 152d BDG (Exekutivdienst und Militärischer Dienst: Dienstzeit bei Zeugenladung, Dienstgrade, Militärpersonen auf Zeit, Wahrung), VwGH Ra 2016/12/0072 | `bdg_zeugenzeit_mindestens_zwei_stunden`, `bdg_kuendigungsfrist_staffel`, `bdg_ausschluss_hdg`

namespace AustrianLawLean.BDG.ExekutivMilitaer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.Verwaltungsdienst

/-- Die Verwendungsgruppen des Exekutivdienstes (§ 142 Abs 1). -/
inductive EGruppe | e1 | e2a | e2b | e2c
  deriving DecidableEq, Repr

/-- Die alten Wachebeamten-Gruppen des § 144 Abs 1: W 2 nach Dienststufe oder Grundstufe, W 3 vor und nach der Grundausbildung. -/
inductive WGruppe | w1 | w2Dienststufe | w2Grundstufe | w3NachGrundausbildung | w3VorGrundausbildung
  deriving DecidableEq, Repr

/-! ## Gleichwertigkeit (§§ 144, 149) -/

/-- § 144 Abs 1: Welche Verwendungsgruppe des Exekutivdienstes entspricht? @key p144/abs1 -/
def entsprichtE : WGruppe → EGruppe
  | .w1 => .e1 | .w2Dienststufe => .e2a | .w2Grundstufe | .w3NachGrundausbildung => .e2b | .w3VorGrundausbildung => .e2c

/-- § 144 Abs 3: Wer während des Lehrgangs die persönliche Eignung verliert und deshalb ausscheidet, kann bei wiedererlangter Eignung auf Antrag ein
    zweites Mal zugewiesen werden (Ermessen: `.offen`); ohne Antrag oder Eignung .nein. Zu anderen Gründen des Ausscheidens sagt der Absatz
    nichts (`.offen`). @key p144/abs3 -/
def zweiterLehrgang (ausgeschiedenWegenEignungsverlust eignungWieder antrag : Bool) : Wertung :=
  if ausgeschiedenWegenEignungsverlust && !(eignungWieder && antrag) then .nein else .offen

/-- § 144 Abs 5: Grundausbildungen für Wachebeamte sind denen der vergleichbaren Verwendungsgruppe gleichzuhalten. @key p144/abs5 -/
def grundausbildungWacheGleich (w : WGruppe) (e : EGruppe) : Bool := entsprichtE w == e

example : entsprichtE .w1 = .e1 ∧ entsprichtE .w2Dienststufe = .e2a ∧ entsprichtE .w2Grundstufe = .e2b ∧
    entsprichtE .w3NachGrundausbildung = .e2b ∧ entsprichtE .w3VorGrundausbildung = .e2c ∧
    zweiterLehrgang true true true = .offen ∧ zweiterLehrgang true true false = .nein ∧ zweiterLehrgang true false true = .nein ∧
    zweiterLehrgang false true true = .offen ∧ zweiterLehrgang false false false = .offen ∧ grundausbildungWacheGleich .w1 .e1 = true ∧ grundausbildungWacheGleich .w1 .e2a = false := by decide

/-! ## Dienstzeit bei Ladungen (§ 145) -/

/-- Warum die Beamtin oder der Beamte des Exekutivdienstes geladen wird. -/
inductive Ladung
  | zeugeAusWahrnehmung
  | beschuldigterWegenDienstverhalten (freispruchOderEinstellung : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 145 Abs 1 und Abs 2 Satz 1: Gilt die Anwesenheit als Dienstzeit? Bei Beschuldigten nur, wenn das Verfahren mit Freispruch oder Einstellung endet.
    Für andere Ladungen ist § 145 nicht anwendbar (`.offen`). @key p145/abs1/satz1 @key p145/abs2/satz1 -/
def ladungAlsDienstzeit : Ladung → Wertung
  | .zeugeAusWahrnehmung => .ja
  | .beschuldigterWegenDienstverhalten ende => if ende then .ja else .offen
  | .sonstige => .offen

/-- § 145 Abs 1 Satz 2: Beginn (Minuten seit Tagesbeginn) 60 Minuten vor dem Ladungstermin, Ende 60 Minuten nach der Einvernahme.
    Setzt Ladungstermin nicht vor 1 Uhr voraus (sonst Natürlichsubtraktion). @key p145/abs1/satz2 -/
def zeugenzeit (ladung ende : Nat) : Nat × Nat := (ladung - 60, ende + 60)

/-- § 145 Abs 2 Satz 2: Dienstzeit über den Dienstplan hinaus ist nur im Verhältnis 1 zu 1 durch Freizeit auszugleichen (Beschuldigtenladung).
    Ergebnis: Freizeit in Minuten; für die Zeugenladung sagt der Satz nichts (none). @key p145/abs2/satz2 -/
def freizeitausgleich145 (l : Ladung) (ueberDienstplanMinuten : Nat) : Option Nat :=
  match l with
  | .beschuldigterWegenDienstverhalten true => some ueberDienstplanMinuten
  | _ => none

/-- Befund: Bei einer Ladung ab 1 Uhr, deren Einvernahme nicht vor dem Ladungstermin endet, sind es mindestens 120 Minuten Dienstzeit. -/
theorem bdg_zeugenzeit_mindestens_zwei_stunden (l e : Nat) (h : 60 ≤ l) (he : l ≤ e) :
    (zeugenzeit l e).1 + 120 ≤ (zeugenzeit l e).2 := by
  unfold zeugenzeit; simp; omega

example : ladungAlsDienstzeit .zeugeAusWahrnehmung = .ja ∧ ladungAlsDienstzeit (.beschuldigterWegenDienstverhalten true) = .ja ∧
    ladungAlsDienstzeit (.beschuldigterWegenDienstverhalten false) = .offen ∧ ladungAlsDienstzeit .sonstige = .offen ∧
    zeugenzeit 540 600 = (480, 660) ∧ freizeitausgleich145 (.beschuldigterWegenDienstverhalten true) 90 = some 90 ∧
    freizeitausgleich145 (.beschuldigterWegenDienstverhalten false) 90 = none ∧ freizeitausgleich145 .zeugeAusWahrnehmung 90 = none := by decide

/-! ## Dienstgrade (§§ 145a, 152) -/

/-- § 145a Abs 1 und 2: Dienstgrade als Verwendungsbezeichnungen im Exekutivdienst. Der Amtstitel ist „Exekutivbediensteter“.
    @key p145a/abs1 @key p145a/abs2 -/
def dienstgradeExekutiv : EGruppe → List String
  | .e1 => ["Leutnant", "Oberleutnant", "Hauptmann", "Major", "Oberstleutnant", "Oberst", "Brigadier", "Generalmajor", "Generalleutnant", "General"]
  | .e2a => ["Gruppeninspektor", "Bezirksinspektor", "Abteilungsinspektor", "Kontrollinspektor", "Oberinspektor", "Chefinspektor"]
  | .e2b => ["Inspektor", "Revierinspektor", "Gruppeninspektor"]
  | .e2c => ["Aspirant"]

/-- Die Verwendungsgruppen des Militärischen Dienstes (§ 146 Abs 1). -/
inductive MGruppe | mbo1 | mbo2 | mbuo | mzo1 | mzo2 | mzo3 | mzuo | mzch
  deriving DecidableEq, Repr

/-- § 146 Abs 1: Berufsmilitärperson (M BO 1, M BO 2, M BUO) oder Militärperson auf Zeit. @key p146/abs1 -/
def berufsmilitaerperson : MGruppe → Bool
  | .mbo1 | .mbo2 | .mbuo => true | _ => false

/-- § 146 Abs 2: die höchste Funktionsgruppe je Verwendungsgruppe (neben der Grundlaufbahn); M ZCh hat keine. @key p146/abs2 -/
def hoechsteFunktionsgruppe : MGruppe → Nat
  | .mbo1 | .mbo2 | .mzo2 | .mzo3 => 9 | .mzo1 | .mbuo | .mzuo => 7 | .mzch => 0

/-- § 152 Abs 1 und 2: Dienstgrade je Verwendungsgruppe. Während der Truppenoffiziersausbildung an der Theresianischen Militärakademie
    „Fähnrich“ (offiziersausbildung). @key p152/abs1 @key p152/abs2 -/
def dienstgradeMilitaer (g : MGruppe) (offiziersausbildung : Bool) : List String :=
  if offiziersausbildung then ["Fähnrich"]
  else match g with
  | .mbo1 => ["Oberleutnant", "Hauptmann", "Major", "Oberstleutnant", "Oberst", "Brigadier", "Generalmajor", "Generalleutnant", "General"]
  | .mbo2 => ["Leutnant", "Oberleutnant", "Hauptmann", "Major", "Oberstleutnant", "Oberst", "Brigadier", "Generalmajor", "Generalleutnant"]
  | .mbuo => ["Wachtmeister", "Oberwachtmeister", "Stabswachtmeister", "Oberstabswachtmeister", "Offiziersstellvertreter", "Vizeleutnant"]
  | .mzo1 => ["Oberleutnant", "Hauptmann", "Major", "Oberstleutnant", "Oberst"]
  | .mzo2 | .mzo3 => ["Leutnant", "Oberleutnant", "Hauptmann", "Major"]
  | .mzuo => ["Wachtmeister", "Oberwachtmeister", "Stabswachtmeister", "Oberstabswachtmeister", "Offiziersstellvertreter"]
  | .mzch => ["Gefreiter", "Korporal", "Zugsführer"]

example : (dienstgradeExekutiv .e1).length = 10 ∧ (dienstgradeExekutiv .e2a).head? = some "Gruppeninspektor" ∧
    (dienstgradeExekutiv .e2b).head? = some "Inspektor" ∧ dienstgradeExekutiv .e2c = ["Aspirant"] ∧
    berufsmilitaerperson .mbo1 = true ∧ berufsmilitaerperson .mbo2 = true ∧ berufsmilitaerperson .mbuo = true ∧
    berufsmilitaerperson .mzo1 = false ∧ berufsmilitaerperson .mzch = false ∧
    hoechsteFunktionsgruppe .mbo1 = 9 ∧ hoechsteFunktionsgruppe .mzo1 = 7 ∧ hoechsteFunktionsgruppe .mbuo = 7 ∧
    hoechsteFunktionsgruppe .mzo3 = 9 ∧ hoechsteFunktionsgruppe .mzch = 0 ∧
    (dienstgradeMilitaer .mbo1 false).head? = some "Oberleutnant" ∧ (dienstgradeMilitaer .mbo2 false).length = 9 ∧
    (dienstgradeMilitaer .mzo1 false).length = 5 ∧ (dienstgradeMilitaer .mzo3 false).length = 4 ∧
    (dienstgradeMilitaer .mbuo false).getLast? = some "Vizeleutnant" ∧ (dienstgradeMilitaer .mzuo false).getLast? = some "Offiziersstellvertreter" ∧
    dienstgradeMilitaer .mzch false = ["Gefreiter", "Korporal", "Zugsführer"] ∧ dienstgradeMilitaer .mzo1 true = ["Fähnrich"] := by decide

/-! ## Wahrung der Einstufung (§§ 145b, 152c) und befristete Funktionen (§§ 145d, 152b) -/

/-- § 145b Abs 1: Schwellen E 1: Funktionsgruppe 3, E 2a: Funktionsgruppe 5; für E 2b und E 2c keine.
    Die Untergrenze selbst rechnet `BDG.Verwaltungsdienst.wahrungsUntergrenze` (Abs 2 und 3 wortgleich).
    @key p145b/abs1 @key p145b/abs2 @key p145b/abs3 -/
def schwelle145b : EGruppe → Option Nat
  | .e1 => some 3 | .e2a => some 5 | _ => none

/-- § 152c Abs 1: M BO 1 und M ZO 1: 2; M BO 2, M ZO 2, M ZO 3: 3; M BUO und M ZUO: 3; M ZCh keine.
    @key p152c/abs1 @key p152c/abs2 @key p152c/abs3 -/
def schwelle152c : MGruppe → Option Nat
  | .mbo1 | .mzo1 => some 2 | .mbo2 | .mzo2 | .mzo3 | .mbuo | .mzuo => some 3 | .mzch => none

/-- § 152c Abs 8: Unverschuldete Abberufung als Zugskommandant nach mindestens acht Jahren: solange der Arbeitsplatz der Funktionsgruppe 1 (M BUO, M ZUO)
    zugeordnet ist, Einstufung in Funktionsgruppe 2. @key p152c/abs8 -/
def zugskommandantEinstufung (g : MGruppe) (monateZugskommandant : Nat) (zuVertreten : Bool) (arbeitsplatzFg : Nat) : Option Nat :=
  if (g == .mbuo || g == .mzuo) && !zuVertreten && 96 ≤ monateZugskommandant && arbeitsplatzFg == 1 then some 2 else none

/-- § 152c Abs 9: Unverschuldete Abberufung als Kompanie-, Bataillons- oder Regimentskommandant nach mindestens fünf Jahren: ist der neue
    Arbeitsplatz nur eine Funktionsgruppe niedriger, bleibt die Einstufung der alten. @key p152c/abs9 -/
def kommandantEinstufung (monate : Nat) (zuVertreten : Bool) (alteFg neueFg : Nat) : Option Nat :=
  if !zuVertreten && 60 ≤ monate && neueFg + 1 == alteFg then some alteFg else none

example : schwelle145b .e1 = some 3 ∧ schwelle145b .e2a = some 5 ∧ schwelle145b .e2b = none ∧ schwelle145b .e2c = none ∧
    schwelle152c .mbo1 = some 2 ∧ schwelle152c .mzo1 = some 2 ∧ schwelle152c .mbo2 = some 3 ∧ schwelle152c .mzo2 = some 3 ∧
    schwelle152c .mbuo = some 3 ∧ schwelle152c .mzch = none ∧
    zugskommandantEinstufung .mbuo 96 false 1 = some 2 ∧ zugskommandantEinstufung .mzuo 96 false 1 = some 2 ∧
    zugskommandantEinstufung .mbuo 95 false 1 = none ∧ zugskommandantEinstufung .mbuo 96 true 1 = none ∧
    zugskommandantEinstufung .mbuo 96 false 2 = none ∧ zugskommandantEinstufung .mbo2 96 false 1 = none ∧
    kommandantEinstufung 60 false 5 4 = some 5 ∧ kommandantEinstufung 59 false 5 4 = none ∧ kommandantEinstufung 60 true 5 4 = none ∧
    kommandantEinstufung 60 false 5 3 = none := by decide

/-- § 145b Abs 4a: Nach der Abberufung von der befristeten Funktion (§ 145d) gelten statt Abs 1 Z 1 die Regeln des § 145d Abs 3.
    § 145d Abs 1: Funktionsgruppe 12 von E 1 wird befristet auf fünf Jahre besetzt; endet die Befristung ohne Weiterbestellung, ist ein Arbeitsplatz
    zuzuweisen, ohne Zustimmung nicht unter Funktionsgruppe 7; ohne Zuweisung Überleitung auf Funktionsgruppe 7.
    @key p145b/abs4a @key p145d/abs1/satz1 @key p145d/abs3 -/
def ende145dEinstufung (neu : Option Nat) (zustimmung : Bool) : Nat :=
  match neu with
  | none => 7
  | some f => if zustimmung then f else max 7 f

/-- § 145d Abs 1 und 2: Dauer einer befristeten Ernennung in Funktionsgruppe 12 in Monaten; Weiterbestellungen sind zulässig.
    § 145d Abs 1 Satz 2: Wirkt auf den Tag der Besetzung zurück (`BDG.Verwaltungsdienst.wirksamkeitErnennung`).
    @key p145d/abs1/satz2 @key p145d/abs2 -/
def dauer145dMonate (funktionsgruppeE1 : Nat) : Option Nat := if funktionsgruppeE1 = 12 then some 60 else none

example : ende145dEinstufung none false = 7 ∧ ende145dEinstufung (some 3) false = 7 ∧ ende145dEinstufung (some 3) true = 3 ∧
    ende145dEinstufung (some 10) false = 10 ∧ dauer145dMonate 12 = some 60 ∧ dauer145dMonate 11 = none := by decide

/-- § 145b Abs 5 und 7 (wie § 141a Abs 6 und 8) und § 152c Abs 6 und 10: dieselbe Rechnung wie im Allgemeinen Verwaltungsdienst.
    verfahren38oder40 = true ersetzt nicht die Zustimmung, wenn die geschützte Stufe unterschritten wird.
    Die Absätze zum Kabinett (§ 145b Abs 8 und 9, § 152c Abs 11 und 12) rechnen `BDG.Verwaltungsdienst.einstufungBleibtImKabinett` und
    `dauerndeBetrauungImKabinett`. @key p145b/abs5 @key p145b/abs7 @key p152c/abs6 @key p152c/abs10 -/
def rueckstufungWieVerwaltung (verfahren38oder40 besondereFunktion paragraf41 abs11oder14 geschuetzt nichtZuVertreten : Bool) : Wertung :=
  rueckstufungOhneZustimmung verfahren38oder40 besondereFunktion paragraf41 abs11oder14 geschuetzt nichtZuVertreten

/-- § 145b Abs 11 und § 152c Abs 14: Abberufung aus der Kabinettsverwendung vor der dauernden Betrauung (wie § 141a Abs 12).
    @key p145b/abs11 @key p152c/abs14 -/
def abberufungAusKabinettWieVerwaltung (vorher : Nat) (neu : Option Nat) (zustimmung : Bool) : Nat :=
  abberufungAusKabinettEinstufung vorher neu zustimmung

example : rueckstufungWieVerwaltung false false false false false false = .nein ∧
    rueckstufungWieVerwaltung true false false false true true = .nein ∧
    abberufungAusKabinettWieVerwaltung 7 (some 5) false = 7 := by decide

/-- § 152b Abs 1 und 2: Befristet auf fünf Jahre besetzt werden die Funktionsgruppen 7 bis 9 von M BO 1 und die Funktionsgruppe 7 von M ZO 1.
    Im Kabinett oder Büro: Betrauung auf die Dauer der Verwendung (nur M BO 1); sonst bei anderem Personalstand: Betrauung auf fünf Jahre.
    Abs 9 (im RIS als Abs 8 Satz 2 und 3 gegliedert): Wer die Ernennungserfordernisse nicht erfüllt, wird nur betraut, auf dieselbe Dauer.
    @key p152b/abs1 @key p152b/abs2 @key p152b/abs3/satz1 @key p152b/abs8/satz2 @key p152b/abs8/satz3 -/
def besetzung152b (g : MGruppe) (fg : Nat) (kabinett andererPersonalstand erfordernisseErfuellt : Bool) : Option Besetzung :=
  if g == .mbo1 && 7 ≤ fg then
    some (if kabinett then .betrauungDauerDerVerwendung else if andererPersonalstand || !erfordernisseErfuellt then .betrauungFuenfJahre else .ernennungFuenfJahre)
  else if g == .mzo1 && fg == 7 then some (if erfordernisseErfuellt then .ernennungFuenfJahre else .betrauungFuenfJahre)
  else none

/-- § 152b Abs 6 bis 8: nach der befristeten Funktion wie § 141 Abs 6 bis 8, mit der Funktionsgruppe 4 als Schwelle; bei der Abberufung aus dem Kabinett
    entscheidet die Dreijahresgrenze. @key p152b/abs6 @key p152b/abs7 @key p152b/abs8/satz1 -/
def ende152bEinstufung (zeitInFg7bis9Monate vorher : Nat) (kabinett : Bool) (neu : Option Nat) (zustimmung : Bool) : Nat :=
  nachBefristeterFunktion zeitInFg7bis9Monate vorher kabinett neu zustimmung

/-- § 152c Abs 5: Nach der Abberufung von einer befristeten Funktion nach § 152b gelten statt Abs 1 Z 1 die Regeln des § 152b Abs 6 bis 8.
    @key p152c/abs5 -/
def nachFunktion152c (zeitInFg7bis9Monate vorher : Nat) (kabinett : Bool) (neu : Option Nat) (zustimmung : Bool) : Nat :=
  ende152bEinstufung zeitInFg7bis9Monate vorher kabinett neu zustimmung

example : besetzung152b .mbo1 7 false false true = some .ernennungFuenfJahre ∧
    besetzung152b .mbo1 9 true false true = some .betrauungDauerDerVerwendung ∧
    besetzung152b .mbo1 9 true false false = some .betrauungDauerDerVerwendung ∧
    besetzung152b .mbo1 9 false true true = some .betrauungFuenfJahre ∧ besetzung152b .mbo1 7 false false false = some .betrauungFuenfJahre ∧
    besetzung152b .mbo1 6 false false true = none ∧ besetzung152b .mzo1 7 false false true = some .ernennungFuenfJahre ∧
    besetzung152b .mzo1 7 false false false = some .betrauungFuenfJahre ∧ besetzung152b .mzo1 8 false false true = none ∧
    besetzung152b .mbo2 7 false false true = none ∧ ende152bEinstufung 0 3 false none false = 4 ∧ nachFunktion152c 0 3 true none false = 3 := by decide

/-! ## Ausbildungsphase, gleichwertige Zeiten (§§ 148, 149) und Berufsmilitärpersonen (§ 150) -/

/-- § 148 Abs 2: Ausbildungsphase in Monaten: Offiziere (M BO, M ZO) vier Jahre, Unteroffiziere (M BUO, M ZUO) zwei Jahre; für M ZCh keine genannt.
    @key p148/abs2 -/
def ausbildungsphaseMonate : MGruppe → Option Nat
  | .mbo1 | .mzo1 | .mbo2 | .mzo2 | .mzo3 => some 48
  | .mbuo | .mzuo => some 24
  | .mzch => none

/-- § 148 Abs 1, 3 und 4: Muss in die Grundlaufbahn eingestuft werden? frueherUeberSechsMonate: militärische Dienstleistungen vorher, soweit sie über den
    sechsmonatigen Grundwehr- oder Ausbildungsdienst hinausgehen (Abs 3, verkürzt zwingend); `angerechnet`: Vordienstzeiten (Abs 4, Ermessen,
    tatsächlich angerechnet). Abs 6: nicht bei Leitungsfunktion mit Ausschreibung oder Kabinettsverwendung.
    @key p148/abs1 @key p148/abs3 @key p148/abs4 @key p148/abs6 -/
def mussGrundlaufbahn (g : MGruppe) (dienstmonate frueherUeberSechsMonate angerechnet : Nat) (leitung kabinett : Bool) : Option Bool :=
  if leitung || kabinett then some false
  else (ausbildungsphaseMonate g).map (fun m => decide (dienstmonate + frueherUeberSechsMonate + angerechnet < m))

/-- § 148 Abs 5: In der Ausbildungsphase keine Vertretungstätigkeiten, außer bei zwingenden Gründen; wie § 138 Abs 4. @key p148/abs5 -/
def vertretungMilitaer (inAusbildungsphase nurProbeweise : Bool) (zwingend : Wertung) : Wertung :=
  vertretungZulaessig inAusbildungsphase nurProbeweise zwingend

/-- Die alten Gruppen des § 149 Abs 2. -/
inductive AltMilitaer | h1 | h2 | c | p1
  deriving DecidableEq, Repr

/-- § 149 Abs 1 und 2: gleichwertige Zeiten. @key p149/abs2 -/
def entsprichtM : AltMilitaer → MGruppe
  | .h1 => .mbo1 | .h2 => .mbo2 | .c => .mbuo | .p1 => .mbuo

/-- § 149 Abs 1 und 3: Gilt die verlangte Zeit als erbracht? @key p149/abs1 @key p149/abs3 -/
def zeitAlsErbrachtMilitaer (verlangt : MGruppe) (alt : Option AltMilitaer) (gleichOderHoeher : Wertung) (betrautMitAufgaben : Bool) : Wertung :=
  match alt with
  | some a => if entsprichtM a == verlangt then .ja else gleichOderHoeher
  | none => if betrautMitAufgaben then .ja else gleichOderHoeher

/-- § 150: Bei Berufsmilitärpersonen zählen Präsenz- oder Ausbildungsdienst und die Zeit als Militärperson auf Zeit zur provisorischen Dienstzeit
    (Monate), und in § 12 Abs 5 treten drei statt zwei Jahre.
    @key p150/z1 @key p150/z2 @key p150/t1/satz1 -/
def provisorischeDienstzeitMonate (berufsmilitaer : Bool) (provisorisch praesenz zeitsoldat : Nat) : Nat :=
  if berufsmilitaer then provisorisch + praesenz + zeitsoldat else provisorisch

/-- § 150 Z 2: die Jahre des § 12 Abs 5. -/
def jahreParagraf12Abs5 (berufsmilitaer : Bool) : Nat := if berufsmilitaer then 3 else 2

example : mussGrundlaufbahn .mbo1 47 0 0 false false = some true ∧ mussGrundlaufbahn .mbo1 47 1 0 false false = some false ∧
    mussGrundlaufbahn .mzo3 30 6 12 false false = some false ∧ mussGrundlaufbahn .mbuo 23 0 0 false false = some true ∧
    mussGrundlaufbahn .mzuo 24 0 0 false false = some false ∧ mussGrundlaufbahn .mzch 0 0 0 false false = none ∧
    mussGrundlaufbahn .mbo2 0 0 0 true false = some false ∧ mussGrundlaufbahn .mzo2 0 0 0 false true = some false ∧
    vertretungMilitaer true false .nein = .nein ∧ vertretungMilitaer false false .nein = .offen ∧
    entsprichtM .h1 = .mbo1 ∧ entsprichtM .h2 = .mbo2 ∧ entsprichtM .c = .mbuo ∧ entsprichtM .p1 = .mbuo ∧
    zeitAlsErbrachtMilitaer .mbo1 (some .h1) .nein false = .ja ∧ zeitAlsErbrachtMilitaer .mbo2 (some .h1) .nein false = .nein ∧
    zeitAlsErbrachtMilitaer .mbuo none .offen true = .ja ∧ zeitAlsErbrachtMilitaer .mbuo none .offen false = .offen ∧
    provisorischeDienstzeitMonate true 30 6 12 = 48 ∧ provisorischeDienstzeitMonate false 30 6 12 = 30 ∧
    jahreParagraf12Abs5 true = 3 ∧ jahreParagraf12Abs5 false = 2 := by decide

/-! ## Militärpersonen auf Zeit (§ 151) -/

/-- § 151 Abs 1: Dienstverhältnis von zumindest sechs Monaten; Abs 9: bei Militärpiloten neun Jahre ohne Weiterbestellung.
    @key p151/abs1/satz1 @key p151/abs9 -/
def bestellungsdauerZulaessig (monate : Nat) (militaerpilot : Bool) : Bool :=
  if militaerpilot then decide (monate = 108) else decide (6 ≤ monate)

/-- § 151 Abs 2: Weiterbestellung nach Vereinbarung um 12 oder 18 Monate oder ein Vielfaches davon, bis zu insgesamt 180 Monaten;
    nicht bei Militärpiloten. @key p151/abs2/satz3 -/
def weiterbestellungZulaessig (bisherigeDauer neueDauer : Nat) (vereinbart militaerpilot : Bool) : Bool :=
  vereinbart && !militaerpilot && 0 < neueDauer && (neueDauer % 12 == 0 || neueDauer % 18 == 0) && bisherigeDauer + neueDauer ≤ 180

/-- § 151 Abs 3 Z 1: Das Dienstverhältnis endet spätestens mit Ablauf des Jahres, in dem das 40. Lebensjahr vollendet wird. Eine begonnene
    Kaderanwärterausbildung darf bis zu ihrem Abschluss fortgesetzt werden (Abs 3a: `.offen`, Ermessen „kann“).
    @key p151/abs3/satz1 @key p151/abs3/z1 @key p151/abs3a -/
def hoechstalterEnde (geburt : Datum) : Datum := ⟨(BDG.Ruhestand.vollendungstag geburt 40).jahr, 12, 31⟩

/-- Darf das Dienstverhältnis am Tag `d` noch bestehen (Alter, Abs 3 Z 1, Abs 3a, ohne Ruhestand)? -/
def nochBestehend40 (geburt d : Datum) (kaderanwaerterAusbildungLaeuft ruhestandWegenDienstunfaehigkeit : Bool) : Wertung :=
  if Datum.le d (hoechstalterEnde geburt) then .offen
  else if kaderanwaerterAusbildungLaeuft || ruhestandWegenDienstunfaehigkeit then .offen else .nein

/-- § 151 Abs 2 und 3: Das Dienstverhältnis endet durch Ablauf der Bestellungsdauer (sofern nicht wegen Dienstunfähigkeit im Ruhestand), durch
    Übernahme in ein vertragliches Dienstverhältnis oder aus den Gründen des § 20 Abs 1 Z 1, 3 bis 5 und 7. Der Ablauf der Bestelldauer wird durch
    ein Beschäftigungsverbot nach dem MSchG gehemmt (Verlängerung um dessen Tage).
    @key p151/abs2/satz1 @key p151/abs2/satz2 @key p151/abs3/z2 @key p151/abs3/z3 -/
def endeDurchBeendigung (ruhestandDienstunfaehig ablaufBestellungsdauer uebernahmeVertrag gruendeParagraf20 : Bool) : Bool :=
  (ablaufBestellungsdauer && !ruhestandDienstunfaehig) || uebernahmeVertrag || gruendeParagraf20

/-- § 151 Abs 2 Satz 2: Die Bestellungsdauer verlängert sich um die Tage des Beschäftigungsverbots. -/
def endeBestellungTag (ablaufTag beschaeftigungsverbotTage : Nat) : Nat := ablaufTag + beschaeftigungsverbotTage

/-- § 151 Abs 4: Die Kündigungsgründe. -/
inductive Kuendigungsgrund
  | gesundheitlicheEignung | arbeitserfolg | pflichtwidrig | bedarfsmangel | pruefungZweimalWiederholt | sonstiger
  deriving DecidableEq, Repr

/-- § 151 Abs 4: Ist die Kündigung durch die Dienstbehörde mit Bescheid aus dem Grund möglich? .nein: kein genannter Grund; `.offen`: ein genannter
    Grund (die Dienstbehörde „kann“). Bei gesundheitlicher Eignung braucht es ein militärärztliches Gutachten.
    @key p151/abs4 -/
def kuendigungMoeglich (g : Kuendigungsgrund) (militaeraerztlichesGutachten : Bool) : Wertung :=
  match g with
  | .sonstiger => .nein
  | .gesundheitlicheEignung => if militaeraerztlichesGutachten then .offen else .nein
  | _ => .offen

/-- § 151 Abs 5: Kündigungsfrist in Monaten nach der Dauer des Dienstverhältnisses samt Präsenz- oder Ausbildungsdienst.
    @key p151/abs5/satz1 @key p151/abs5/satz2 -/
def kuendigungsfristMonate (dauerMonate praesenzMonate : Nat) : Nat :=
  let d := dauerMonate + praesenzMonate
  if d < 24 then 1 else if d < 48 then 2 else 3

/-- Das Ende der Kündigungsfrist: ein Monatsletzter (wie § 10 Abs 2 BDG, `BDG.Ernennung.kuendigungsende`). -/
def kuendigungsende151 (zustellung : Datum) (dauerMonate praesenzMonate : Nat) : Datum :=
  BDG.Ernennung.kuendigungsende zustellung (kuendigungsfristMonate dauerMonate praesenzMonate)

/-- § 151 Abs 7: Vorzugsweise Berücksichtigung bei einer Bewerbung (gleiche Eignung vorausgesetzt) in den ersten vier Jahren nach Beendigung, wenn die
    Höchstdauer abgelaufen ist oder aus gesundheitlichen Gründen gekündigt wurde; Planstelle, die nicht für Militärpersonen auf Zeit vorgesehen ist.
    @key p151/abs7 -/
def vorzugBewerbung (hoechstdauerAbgelaufen gesundheitlichGekuendigt fremdePlanstelle gleichGeeignet : Bool) (monateSeitEnde : Nat) : Bool :=
  (hoechstdauerAbgelaufen || gesundheitlichGekuendigt) && fremdePlanstelle && gleichGeeignet && monateSeitEnde ≤ 48

/-- Befund: Die Kündigungsfrist steigt mit der Dauer auf höchstens drei Monate. -/
theorem bdg_kuendigungsfrist_staffel (d p : Nat) : 1 ≤ kuendigungsfristMonate d p ∧ kuendigungsfristMonate d p ≤ 3 := by
  unfold kuendigungsfristMonate
  simp only []
  split
  · omega
  · split <;> omega

example : bestellungsdauerZulaessig 5 false = false ∧ bestellungsdauerZulaessig 6 false = true ∧
    bestellungsdauerZulaessig 108 true = true ∧ bestellungsdauerZulaessig 120 true = false ∧
    weiterbestellungZulaessig 60 12 true false = true ∧ weiterbestellungZulaessig 60 18 true false = true ∧
    weiterbestellungZulaessig 60 36 true false = true ∧ weiterbestellungZulaessig 60 30 true false = false ∧
    weiterbestellungZulaessig 60 0 true false = false ∧ weiterbestellungZulaessig 168 12 true false = true ∧
    weiterbestellungZulaessig 169 12 true false = false ∧ weiterbestellungZulaessig 60 12 false false = false ∧
    weiterbestellungZulaessig 60 12 true true = false ∧
    hoechstalterEnde ⟨1987, 5, 10⟩ = ⟨2027, 12, 31⟩ ∧ hoechstalterEnde ⟨1987, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧
    nochBestehend40 ⟨1987, 5, 10⟩ ⟨2027, 12, 31⟩ false false = .offen ∧ nochBestehend40 ⟨1987, 5, 10⟩ ⟨2028, 1, 1⟩ false false = .nein ∧ nochBestehend40 ⟨1987, 5, 10⟩ ⟨2028, 1, 1⟩ false true = .offen ∧
    nochBestehend40 ⟨1987, 5, 10⟩ ⟨2028, 1, 1⟩ true false = .offen ∧
    endeDurchBeendigung false true false false = true ∧ endeDurchBeendigung true true false false = false ∧
    endeDurchBeendigung true false true false = true ∧ endeDurchBeendigung false false false true = true ∧
    endeDurchBeendigung false false false false = false ∧ endeBestellungTag 100 56 = 156 ∧
    kuendigungMoeglich .sonstiger true = .nein ∧ kuendigungMoeglich .gesundheitlicheEignung false = .nein ∧
    kuendigungMoeglich .gesundheitlicheEignung true = .offen ∧ kuendigungMoeglich .bedarfsmangel false = .offen ∧
    kuendigungsfristMonate 23 0 = 1 ∧ kuendigungsfristMonate 24 0 = 2 ∧ kuendigungsfristMonate 47 0 = 2 ∧
    kuendigungsfristMonate 48 0 = 3 ∧ kuendigungsfristMonate 18 6 = 2 ∧
    kuendigungsende151 ⟨2027, 3, 15⟩ 30 0 = ⟨2027, 5, 31⟩ ∧ kuendigungsende151 ⟨2027, 3, 15⟩ 50 0 = ⟨2027, 6, 30⟩ ∧
    vorzugBewerbung true false true true 48 = true ∧ vorzugBewerbung true false true true 49 = false ∧
    vorzugBewerbung false true true true 1 = true ∧ vorzugBewerbung false false true true 1 = false ∧
    vorzugBewerbung true false false true 1 = false ∧ vorzugBewerbung true false true false 1 = false := by decide +kernel

/-! ## Herabsetzung mit Nebenbeschäftigung (§ 145e) und Disziplinarrecht (§ 152d) -/

/-- § 145e: Wer im Exekutivdienst während der Herabsetzung nach § 50a erwerbsmäßig nebenbeschäftigt ist, für den gilt § 50c Abs 3 (Mehrdienst nur zur
    Schadensabwehr) nicht; dann sagt dieses Modul nichts (`.offen`, allgemeine Regeln), sonst gilt § 50c Abs 3.
    Das Modul `BDG.Teilzeit` kennt diese Ausnahme nicht. @key p145e -/
def mehrdienstBeiHerabsetzung (exekutivNebenbeschaeftigung : Bool) (unverzueglichNotwendig vollzeitkraftVerfuegbar : Bool) : Wertung :=
  if exekutivNebenbeschaeftigung then .offen
  else Wertung.ofBool (BDG.Teilzeit.mehrdienstZulaessig .p50a unverzueglichNotwendig vollzeitkraftVerfuegbar)

/-- § 152d: Ist die Bestimmung (Paragraf `n`, bei § 91 zusätzlich Absatz abs) auf Militärpersonen im Anwendungsbereich des HDG 2014 nicht anzuwenden?
    @key p152d -/
def ausgeschlossen152d (n abs : Nat) : Bool :=
  (n == 91 && abs == 1) || (92 ≤ n && n ≤ 97) || n == 103 || (105 ≤ n && n ≤ 135)

/-- Befund: Für Militärpersonen unter dem HDG gilt nicht das Disziplinarverfahren des BDG, aber § 91 Abs 2 und § 98 bis § 102 und § 104 bleiben. -/
theorem bdg_ausschluss_hdg :
    ausgeschlossen152d 91 1 = true ∧ ausgeschlossen152d 91 2 = false ∧ ausgeschlossen152d 98 1 = false ∧ ausgeschlossen152d 102 1 = false ∧
    ausgeschlossen152d 104 1 = false ∧ ausgeschlossen152d 103 1 = true := by decide

example : ausgeschlossen152d 92 1 = true ∧ ausgeschlossen152d 97 1 = true ∧ ausgeschlossen152d 105 1 = true ∧
    ausgeschlossen152d 135 1 = true ∧ ausgeschlossen152d 136 1 = false ∧ ausgeschlossen152d 90 1 = false ∧
    mehrdienstBeiHerabsetzung true true false = .offen ∧ mehrdienstBeiHerabsetzung false true false = .ja ∧
    mehrdienstBeiHerabsetzung false false false = .nein := by decide

example : dienstgradeExekutiv .e2a =
      ["Gruppeninspektor", "Bezirksinspektor", "Abteilungsinspektor", "Kontrollinspektor", "Oberinspektor", "Chefinspektor"] ∧
    dienstgradeExekutiv .e2b = ["Inspektor", "Revierinspektor", "Gruppeninspektor"] ∧
    dienstgradeMilitaer .mbo1 false =
      ["Oberleutnant", "Hauptmann", "Major", "Oberstleutnant", "Oberst", "Brigadier", "Generalmajor", "Generalleutnant", "General"] ∧
    dienstgradeMilitaer .mbuo false =
      ["Wachtmeister", "Oberwachtmeister", "Stabswachtmeister", "Oberstabswachtmeister", "Offiziersstellvertreter", "Vizeleutnant"] ∧
    dienstgradeMilitaer .mzuo false =
      ["Wachtmeister", "Oberwachtmeister", "Stabswachtmeister", "Oberstabswachtmeister", "Offiziersstellvertreter"] ∧
    ende152bEinstufung 0 3 false (some 2) true = 2 ∧ nachFunktion152c 0 3 false (some 2) true = 2 := by decide

end AustrianLawLean.BDG.ExekutivMilitaer
