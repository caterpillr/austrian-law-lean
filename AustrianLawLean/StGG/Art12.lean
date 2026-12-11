import AustrianLawLean.StGG.Grundrechte
import AustrianLawLean.VersG.Untersagung
import AustrianLawLean.VerG.Gruendung

/-!
# Versammlungs- und Vereinsfreiheit: Eingriffe, Kernbereich, Personenkreis (Art 12 StGG, Art 11 EMRK)

Verbindet die Eingriffsschablone (`EMRK/Eingriff.lean`, `StGG/Grundrechte.lean`) mit den Eingriffen des VersG und
des VerG: Untersagung, Auflösung und Bestrafung von Versammlungen (`VersG/Untersagung.lean`, `VersG/Ordnung.lean`),
Erklärung „Gründung nicht gestattet“ und behördliche Auflösung eines Vereins (`VerG/Gruendung.lean`). Die Prüfung
selbst (`pruefe`, `art12`) wird nicht wiederholt; ihre Anwendung auf eine Untersagung steht in
`Untersagung.Untersagungsbescheid.pruefeArt11` und im Fall 7.2 (`Faelle/Versammlung.lean`).

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. StGG über die allgemeinen Rechte der Staatsbürger, RGBl. Nr. 142/1867, Art 12
(`NOR12000052`); EMRK, BGBl. Nr. 210/1958, Art 11 (`NOR12016942`), Art 16 (`NOR12016947`).

Zitate:
* **Art 12 StGG:** „Die österreichischen Staatsbürger haben das Recht, sich zu versammeln und Vereine zu bilden.
  Die Ausübung dieser Rechte wird durch besondere Gesetze geregelt.“
* **Art 11 EMRK:** „(1) Alle Menschen haben das Recht, sich friedlich zu versammeln und sich frei mit anderen
  zusammenzuschließen, einschließlich des Rechts, zum Schutze ihrer Interessen Gewerkschaften zu bilden und diesen
  beizutreten. (2) Die Ausübung dieser Rechte darf keinen anderen Einschränkungen unterworfen werden als den vom
  Gesetz vorgesehenen, die in einer demokratischen Gesellschaft im Interesse der nationalen und öffentlichen
  Sicherheit, der Aufrechterhaltung der Ordnung und der Verbrechensverhütung, des Schutzes der Gesundheit und der
  Moral oder des Schutzes der Rechte und Freiheiten anderer notwendig sind. Dieser Artikel verbietet nicht, daß die
  Ausübung dieser Rechte durch Mitglieder der Streitkräfte, der Polizei oder der Staatsverwaltung gesetzlichen
  Einschränkungen unterworfen wird.“
* **Art 16 EMRK:** „Keine der Bestimmungen der Artikel 10, 11 und 14 darf so ausgelegt werden, daß sie den Hohen
  Vertragschließenden Parteien verbietet, die politische Tätigkeit von Ausländern Beschränkungen zu unterwerfen.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen.

* **Ausübungsvorbehalt.** VwGH 23. 9. 1998, 97/01/1065 (Rechtssatz `JWR_1997011065_19980923X05`): Der
  „"Ausübungsvorbehalt" des Art 12 Abs 2 StGG ändert nichts am Grundsatz der vollen Versammlungsfreiheit sowie
  daran, daß es sich verbietet, a) den Geltungsbereich dieses Grundrechtes mit dem des VersammlungsG
  gleichzusetzen und b) nur dieses Gesetz als "Besonderes Gesetz" iSd Art 12 StGG anzusehen.“ Ebenso (Rechtssatz
  `JWR_1997011065_19980923X06`): „Die Versammlung kann jeden rechtlich nicht verbotenen Zweck verfolgen.“
* **Kernbereich der Versammlungsfreiheit.** VwGH 29. 9. 2021, Ra 2021/01/0181 (Rechtssatz
  `JWR_2021010181_20210929L06`): „Der VfGH betonte in seiner jüngeren Rechtsprechung mehrfach, dass Maßnahmen, welche
  die Freiheit der Versammlung in besonders gravierender Weise beeinträchtigen und bei denen daher eine strengere
  Kontrolle geboten ist, den Kernbereich des Grundrechts auf Versammlungsfreiheit berühren. Dazu zählt der VfGH die
  Auflösung der Versammlung selbst, die auf § 6 VersammlungsG 1953 gestützte Untersagung im Vorfeld des Stattfindens
  einer Versammlung und die Frage, ob eine Versammlung iSd Art. 11 MRK vorliegt“.
* **Kernbereich der Vereinsfreiheit, Zuständigkeit.** VwGH 27. 2. 2018, Ra 2017/01/0105 (Rechtssatz
  `JWR_2017010105_20180227L02`): Die behördliche Auflösung eines Vereins (§ 29 VerG) und die Erklärung nach § 12 VerG
  „sind […] Entscheidungen, die den Kernbereich der Vereinsfreiheit betreffen. Eingriffe sind nur zulässig, wenn sie
  zur Erreichung der in Art. 11 Abs. 2 EMRK genannten Ziele zwingend notwendig sind. Eine Entscheidung darüber
  obliegt (Anm: wie bisher) dem VfGH […]. Fragen des Eingriffs in den Kernbereich der Grundrechte auf Versammlungs- und
  Vereinsfreiheit betreffen sohin Rechtssachen, die gemäß Art. 133 Abs. 5 B-VG (nach wie vor) von der Zuständigkeit
  des VwGH ausgeschlossen sind“.
* **Ausländischer Veranstalter.** VfGH 9. 3. 2001, B333/99 (Rechtssatz `JFR_09989691_99B00333_01`): Der Schweizer
  Staatsangehörige „vermag sich auf die Verfassungsbestimmung des Art12 StGG nicht zu berufen. Für ihn kommt Art11
  EMRK zum Tragen.“
* **Bestrafung als Eingriff.** VfGH 30. 11. 1995, B1495/94 (Rechtssatz `JFR_10048870_94B01495_01`): „Auch eine
  Bestrafung wegen Übertretung des VersammlungsG greift in das verfassungsgesetzlich gewährleistete Recht auf
  Versammlungsfreiheit ein“.

## Befunde

* **Zwei Grundrechte, zwei Personenkreise (`doppelpruefung_*`):** Art 11 EMRK gilt für „alle Menschen“, Art 12 StGG
  nur für Staatsbürger. Ein Drittstaatsangehöriger ist nach Art 12 StGG stets `nichtBetroffen`
  (`drittstaat_art12_nie_betroffen`), nach Art 11 EMRK wie jeder andere zu prüfen.
* **Kernbereich (`kernbereich_*`, `vwgh_*`):** Untersagung nach § 6, Auflösung der Versammlung, Erklärung nach § 12 VerG
  und Auflösung eines Vereins sind Kernbereichsentscheidungen; für sie ist die Zuständigkeit des VwGH nach
  Art 133 Abs 5 B-VG ausgeschlossen (nach den Rechtssätzen); bei Bestrafung und Bannmeile liefern die gelesenen
  Entscheidungen dazu keine Aussage (`offen`).
* **Vereinsgründung und -auflösung als Eingriff (`erklaerung_*`, `aufloesung_*`):** Das Modell setzt die Gründe des
  § 12 Abs 1 bzw. § 29 Abs 1 VerG als gesetzliche Grundlage und die Voraussetzungen des Art 11 Abs 2 EMRK als
  Notwendigkeit. Steht fest, dass kein Gesetzwidrigkeitsgrund vorliegt, ist der Eingriff ohne Grundlage verletzt
  (`erklaerung_ohne_grund_verletzt`; bei offenem Grund folgt daraus nichts); mit Grund, Ziel aus dem Katalog und notwendigem Eingriff gerechtfertigt
  (`erklaerung_geboten_gerechtfertigt`).

**Annahmen:** (1) Der Schutzbereich (friedliche Versammlung, Verein im Sinn des Art 11) ist eine Wertung und kommt
als Eingabe. (2) Wie Art 16 EMRK (Beschränkung der politischen Tätigkeit von Ausländern) auf § 6 Abs 2 und § 8 VersG
wirkt, wurde nicht untersucht; das Modell prüft Ausländer wie Inländer nach Art 11 EMRK und sagt zu Art 16
nichts. (3) Die Zuordnung „Kernbereich“ folgt den zitierten Rechtssätzen; für alle anderen Eingriffsarten ist sie
`offen`. (4) Das Ziel steht in der Schablone als öffentliches Interesse für Art 12 StGG; das ist die Übertragung der
Schablone (Analogie), keine Aussage des VfGH.

## Nicht modelliert

* Art 16 EMRK, Art 11 Abs 2 Satz 2 (Streitkräfte, Polizei, Staatsverwaltung), das Parteienrecht und besondere
  Vereinigungen (Gewerkschaften, Kammern, Religionsgesellschaften).
* Die Entscheidung des VfGH im Einzelfall und der EGMR (keine Rechtssätze gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Art12

open Grundlagen.Wertung EMRK.Eingriff Grundrechte VersG.Untersagung VerG.Gruendung

/-- Die Eingriffe des Staates in die Versammlungs- und Vereinsfreiheit, die die Module modellieren. -/
inductive Eingriffsart where
  | untersagungVersammlung
  | aufloesungVersammlung
  | bestrafungVersammlung
  | bannmeileVerbot
  | erklaerungGruendungNichtGestattet
  | aufloesungVerein
  deriving DecidableEq, Repr

/-- Gehört der Eingriff zum Kernbereich des Grundrechts? `ja` für die Fälle, die die Rechtssätze nennen
    (Ra 2021/01/0181: Auflösung der Versammlung, Untersagung nach § 6; Ra 2017/01/0105: Erklärung nach § 12 VerG,
    Auflösung nach § 29 VerG). Für die Bestrafung und die Bannmeile sagen die gelesenen Entscheidungen nichts:
    `offen`. -/
def kernbereich : Eingriffsart → Wertung
  | .untersagungVersammlung => .ja
  | .aufloesungVersammlung => .ja
  | .erklaerungGruendungNichtGestattet => .ja
  | .aufloesungVerein => .ja
  | .bestrafungVersammlung => .offen
  | .bannmeileVerbot => .offen

/-- Ist der VwGH zuständig? Bei einem Kernbereichseingriff `nein` (Art 133 Abs 5 B-VG, Ra 2017/01/0105); sonst
    `offen`, nie `ja` (das Modell kennt keine Entscheidung, die die Zuständigkeit bejaht). -/
def vwghZustaendig (e : Eingriffsart) : Wertung :=
  match kernbereich e with
  | .ja => .nein
  | _ => .offen

/-- Kernbereichseingriffe sind der Zuständigkeit des VwGH entzogen. -/
theorem vwgh_kernbereich_nein (e : Eingriffsart) (h : kernbereich e = .ja) : vwghZustaendig e = .nein := by
  simp [vwghZustaendig, h]

/-- Der VwGH ist nie als zuständig ausgewiesen: Das Modell sagt höchstens `offen`. -/
theorem vwgh_nie_ja (e : Eingriffsart) : vwghZustaendig e ≠ .ja := by
  cases e <;> simp [vwghZustaendig, kernbereich]

/-- Die vier Kernbereichsfälle und die zwei offenen. -/
theorem kernbereich_beispiele :
    kernbereich .untersagungVersammlung = .ja ∧ kernbereich .aufloesungVerein = .ja ∧
    kernbereich .bestrafungVersammlung = .offen ∧ vwghZustaendig .bannmeileVerbot = .offen ∧
    vwghZustaendig .erklaerungGruendungNichtGestattet = .nein := by
  decide

/-! ## Zwei Grundrechte, zwei Personenkreise -/

/-- Dieselbe Sachlage für Art 12 StGG: Das genannte Ziel zählt als öffentliches Interesse (Analogie, Annahme 4). -/
def alsStGG (s : Sachverhalt Ziel) : Sachverhalt Interesse :=
  { schutzbereich := s.schutzbereich, eingriff := s.eingriff, gesetzlicheGrundlage := s.gesetzlicheGrundlage,
    ziel := s.ziel.map (fun _ => .oeffentlich), zielVerfolgt := s.zielVerfolgt,
    verhaeltnismaessig := s.verhaeltnismaessig }

/-- Das Ergebnis beider Prüfungen. -/
structure Doppelpruefung where
  /-- Art 11 EMRK („Alle Menschen“). -/
  emrk : Ergebnis
  /-- Art 12 StGG („Die österreichischen Staatsbürger“). -/
  stgg : Ergebnis
  deriving DecidableEq, Repr

/-- Prüfung nach beiden Grundrechten. `staatsbuerger`: Der Betroffene ist österreichischer Staatsbürger. -/
def pruefeBeide (staatsbuerger : Bool) (s : Sachverhalt Ziel) : Doppelpruefung :=
  { emrk := pruefe art11 s, stgg := art12 staatsbuerger (alsStGG s) }

/-- Ein Nicht-Staatsbürger ist nach Art 12 StGG stets `nichtBetroffen` (VfGH B333/99), gleich wie die Sachlage
    ist; nach Art 11 EMRK bleibt die Prüfung unverändert. -/
theorem drittstaat_art12_nie_betroffen (s : Sachverhalt Ziel) :
    (pruefeBeide false s).stgg = .nichtBetroffen := by
  exact (staatsbuerger_rechte (alsStGG s)).2.1

/-- Staatsbürger und Nicht-Staatsbürger haben nach Art 11 EMRK dasselbe Ergebnis. -/
theorem emrk_unabhaengig_von_staatsbuergerschaft (b b' : Bool) (s : Sachverhalt Ziel) :
    (pruefeBeide b s).emrk = (pruefeBeide b' s).emrk := rfl

/-- Der Unterschied am Beispiel: Alles bestanden; der Staatsbürger ist gerechtfertigt nach beiden, der Drittstaatsangehörige
    nur nach Art 11 EMRK geprüft. -/
theorem doppelpruefung_beispiel :
    pruefeBeide true (vollstaendig .oeffentlicheSicherheit) = ⟨.gerechtfertigt, .gerechtfertigt⟩ ∧
    pruefeBeide false (vollstaendig .oeffentlicheSicherheit) = ⟨.gerechtfertigt, .nichtBetroffen⟩ := by
  decide

/-! ## Vereinsgründung und Vereinsauflösung als Eingriff -/

/-- Die Erklärung nach § 12 Abs 1 VerG als Eingriff in Art 11 EMRK: Der Verein ist der Träger des Rechts
    (Schutzbereich: Wertung), die Gründe sind die gesetzliche Grundlage, die Voraussetzungen des Art 11 Abs 2 EMRK
    die Notwendigkeit. -/
def sachverhaltErklaerung (verein : Wertung) (g : Gesetzwidrigkeit) (ziel : Option Ziel) (zielVerfolgt : Wertung) :
    Sachverhalt Ziel :=
  { schutzbereich := verein, eingriff := true, gesetzlicheGrundlage := g.wuerdeGesetzwidrigSein, ziel := ziel,
    zielVerfolgt := zielVerfolgt, verhaeltnismaessig := g.art11Abs2 }

/-- Die behördliche Auflösung nach § 29 Abs 1 VerG als Eingriff. -/
def sachverhaltAufloesung (verein : Wertung) (a : Aufloesungsgrund) (ziel : Option Ziel) (zielVerfolgt : Wertung) :
    Sachverhalt Ziel :=
  { schutzbereich := verein, eingriff := true, gesetzlicheGrundlage := a.grund, ziel := ziel,
    zielVerfolgt := zielVerfolgt, verhaeltnismaessig := a.art11Abs2 }

/-- Steht fest, dass kein Gesetzwidrigkeitsgrund vorliegt (`= .nein`), ist die Erklärung ohne Grundlage
    verletzt, bevor die Abwägung stattfindet. Bei offenem Grund sagt der Satz nichts. -/
theorem erklaerung_ohne_grund_verletzt (g : Gesetzwidrigkeit) (z : Option Ziel) (w : Wertung)
    (h : g.wuerdeGesetzwidrigSein = .nein) :
    pruefe art11 (sachverhaltErklaerung .ja g z w) = .verletzt .keineGesetzlicheGrundlage :=
  ohne_grundlage_verletzt art11 _ rfl rfl h

/-- Ist die Erklärung nach § 12 Abs 1 geboten (Grund und Voraussetzungen des Art 11 Abs 2 `ja`), das Ziel im
    Katalog des Art 11 Abs 2 und verfolgt, ist sie gerechtfertigt. -/
theorem erklaerung_geboten_gerechtfertigt (g : Gesetzwidrigkeit) (z : Ziel) (hz : z ∈ art11.ziele)
    (h : erklaerung g = .geboten) :
    pruefe art11 (sachverhaltErklaerung .ja g (some z) .ja) = .gerechtfertigt := by
  rw [gerechtfertigt_iff]
  have h1 : Wertung.und g.wuerdeGesetzwidrigSein g.art11Abs2 = .ja := by
    unfold erklaerung at h
    cases hh : Wertung.und g.wuerdeGesetzwidrigSein g.art11Abs2 <;> simp [hh] at h
    rfl
  have h2 : g.wuerdeGesetzwidrigSein = .ja ∧ g.art11Abs2 = .ja := by
    cases hg : g.wuerdeGesetzwidrigSein <;> cases ha : g.art11Abs2 <;> simp [hg, ha, Wertung.und] at h1 ⊢
  exact ⟨rfl, rfl, h2.1, ⟨z, rfl, hz⟩, rfl, h2.2⟩

/-- Notwendigkeit verneint (Voraussetzungen des Art 11 Abs 2 `nein`): Auch bei feststehendem Grund ist die
    Auflösung unverhältnismäßig verletzt (Kernbereich: nur zulässig, wenn zwingend notwendig). -/
theorem aufloesung_ohne_notwendigkeit_verletzt (a : Aufloesungsgrund) (z : Ziel) (hz : z ∈ art11.ziele)
    (hg : a.grund = .ja) (hn : a.art11Abs2 = .nein) :
    pruefe art11 (sachverhaltAufloesung .ja a (some z) .ja) = .verletzt .unverhaeltnismaessig :=
  (entscheidet_verhaeltnismaessig art11 _ z rfl rfl hg rfl hz rfl).2.1 hn

/-- Ist der Grund offen, ist die Auflösung nie als gerechtfertigt ausgewiesen. -/
theorem aufloesung_offener_grund_nie_gerechtfertigt (a : Aufloesungsgrund) (z : Option Ziel) (w : Wertung)
    (h : a.grund = .offen) : pruefe art11 (sachverhaltAufloesung .ja a z w) ≠ .gerechtfertigt := by
  intro hg
  have := ((gerechtfertigt_iff art11 _).1 hg).2.2.1
  simp [sachverhaltAufloesung, h] at this

end AustrianLawLean.StGG.Art12
