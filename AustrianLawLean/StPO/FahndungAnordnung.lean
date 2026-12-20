import AustrianLawLean.StPO.Diversion
import AustrianLawLean.StPO.FahndungDefinitionen
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Fahndung: Zulässigkeit und Anordnung (§§ 168, 169 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 168 (`NOR40050627`), § 169 (`NOR40123717`).

Das Modul rechnet, **wann Personenfahndung zur Aufenthaltsermittlung, Personenfahndung zur Festnahme und Sachenfahndung zulässig sind** (§ 168), **wer die Fahndung anordnet**, unter welchen
Voraussetzungen die Ausschreibung **öffentlich bekannt gemacht** und **Abbildungen veröffentlicht** werden dürfen, wie das bei einem in Untersuchungshaft angehaltenen Beschuldigten ist (§ 169 Abs 1a, mit der Rechtsprechung
des OLG Linz zum Namen) und was die Kriminalpolizei bei der Sachenfahndung von sich aus tun darf und muss (§ 169 Abs 2). Die Begriffe ‚Personenfahndung‘ und ‚Sachenfahndung‘ stehen in `StPO.FahndungDefinitionen` (§ 167);
das Modul verbindet sich mit ihnen im Satz `personenfahndung_anordnung_167_169`. Die Festnahme selbst (§§ 170 bis 172) behandeln `StPO.Haft` (Gründe, § 170) und `StPO.FestnahmeAnordnungDurchfuehrung` (Anordnung und Durchführung).

Zitate:
* **§ 168 StPO:**
  * § 168 Abs 1: „Personenfahndung zur Aufenthaltsermittlung ist zulässig, wenn der Aufenthalt des Beschuldigten oder einer Person, deren Identität festgestellt oder die als Zeuge vernommen werden soll, unbekannt ist.“
  * § 168 Abs 2: „Personenfahndung zur Festnahme ist zulässig, wenn eine solche nicht vollzogen werden kann, weil der Beschuldigte flüchtig oder sein Aufenthalt unbekannt ist, oder weil er einer Ladung keine Folge geleistet hat und zu einer Vernehmung, einer anderen Beweisaufnahme oder zur Hauptverhandlung vorgeführt werden soll.“
  * § 168 Abs 3: „Sachenfahndung ist zulässig, wenn ein Gegenstand, der sichergestellt werden soll, nicht aufgefunden werden kann.“
* **§ 169 StPO:**
  * § 169 Abs 1 Satz 1: „Personenfahndung durch Ausschreibung zur Aufenthaltsermittlung oder zur Festnahme ist von der Staatsanwaltschaft anzuordnen.“
  * § 169 Abs 1 Satz 2: „Über weitere Anordnung der Staatsanwaltschaft kann sie öffentlich bekannt gemacht werden, wenn die Ausforschung des Beschuldigten, weiterer Opfer oder die Auffindung einer anderen Person andernfalls wenig erfolgversprechend wäre und der Beschuldigte einer vorsätzlich begangenen Straftat, die mit einer Freiheitsstrafe von mehr als einem Jahr bedroht ist, dringend verdächtig ist.“
  * § 169 Abs 1 Satz 3: „Abbildungen von Personen dürfen jedoch nur dann veröffentlicht oder zur Veröffentlichung in Medien oder sonst öffentlich zugänglichen Dateien freigegeben werden, wenn der damit angestrebte Vorteil den mit der Veröffentlichung verbundenen Eingriff in die Intimsphäre deutlich überwiegt oder die Veröffentlichung zum Schutz der Rechte und Interessen von durch den Beschuldigten gefährdeten Personen erforderlich scheint.“
  * § 169 Abs 1a: „Eine Veröffentlichung von Abbildungen eines in Untersuchungshaft angehaltenen Beschuldigten ist auf Grund einer Anordnung der Staatsanwaltschaft unter den Voraussetzungen des Abs. 1 letzter Satz zulässig, soweit anderenfalls die Aufklärung weiterer Straftaten, deren Begehung er verdächtig ist, wesentlich erschwert wäre.“
  * § 169 Abs 2: „Sachenfahndung kann die Kriminalpolizei von sich aus anordnen und durchführen; sie hat die erforderlichen Veröffentlichungen und anderen notwendigen Maßnahmen zu veranlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 168: 1 Treffer, § 169: 4 Treffer; alle Treffer gelesen. Nicht abgefragt: VwGH und VfGH.

* **OLG Linz RL0000199** (`ECLI:AT:OLG0459:2019:RL0000199`, 9Bs69/19i; 2019-04-10; zu § 169 Abs 1a): »Die Veröffentlichung des Vor- und Familiennamens des in Untersuchungshaft angehaltenen Beschuldigten ist in §169 Abs 1a StPO nicht vorgesehen. Eine entsprechende Anordnung der Staatsanwaltschaft verletzt das subjektive Recht des Beschuldigten in den Bestimmungen der §§ 12 Abs 1 zweiter Satz, 169 Abs 1a StPO auf nichtöffentliche Führung des Ermittlungsverfahrens.«
  Gerechnet in `veroeffentlichungInHaft`: Der Name steht in Abs 1a nicht, die Anordnung seiner Veröffentlichung ist ausgeschlossen; Abbildungen sind unter den Voraussetzungen des Abs 1a zulässig. Der Rechtssatz stammt von einem Gericht zweiter Instanz (Linz) und ist ein einzelner Rechtssatz.

Gelesen und nicht übernommen:
* RS0097652 (OGH, zur Beweiswürdigung bei der Zeugenaussage über das Wiedererkennen des Angeklagten): betrifft die Begründung des Urteils, nicht die Fahndung.
* RS0096223 und RS0097654 (OGH, Eid und unbeeidete Vernehmung eines Zeugen im Vorverfahren): zur Eidesformel und zu § 281 Z 3 in älterer Gliederung (Vereidigung der Zeugen); mit der Fahndung des heutigen § 169 nichts zu tun.
* RG0000055 (OLG Graz, Auslegung von ‚nach Ausforschung eines Beschuldigten‘ in § 516 Abs 5): betrifft die Übergangsbestimmung des § 516 Abs 5 und nicht die Fahndung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Weil‘ in § 168 Abs 2:** Die Personenfahndung zur Festnahme ist zulässig, wenn die Festnahme nicht vollzogen werden kann, weil einer der genannten Gründe vorliegt. Das Modell verlangt beides (Nichtvollziehbarkeit und Grund); ob ein flüchtiger Beschuldigter auch dann Gegenstand der Fahndung ist, wenn die Festnahme vollziehbar wäre, sagt der Text nicht.
* **‚Ist zulässig, wenn‘ (§ 168, § 169 Abs 1 Satz 2, Abs 1a):** Die Bedingung ist hinreichend, aber nicht ausdrücklich ausschließlich. Fehlt sie, ist das Ergebnis ‚nicht geregelt‘, nicht ‚ausgeschlossen‘; nur § 169 Abs 1 Satz 3 („nur dann“) nennt eine notwendige Bedingung.
* **‚Über weitere Anordnung der Staatsanwaltschaft‘ (§ 169 Abs 1 Satz 2):** Das Modell rechnet die weitere Anordnung als eine der Voraussetzungen der öffentlichen Bekanntmachung. Ob es Satz 1 oder einen Ausnahmefall braucht, sagt der Text nicht.
* **‚Von der Staatsanwaltschaft anzuordnen‘ (§ 169 Abs 1 Satz 1):** Der Satz nennt kein ‚nur‘ und keine Rechtsfolge einer Anordnung durch eine andere Stelle; für andere Stellen ist das Ergebnis ‚nicht geregelt‘.
* **‚Mehr als einem Jahr bedroht‘ (§ 169 Abs 1 Satz 2):** Das Modell vergleicht mit dem Höchstmaß der Strafdrohung (`Diversion.hoechstmassUeber`), 12 Monate genügen nicht, 13 genügen.
* **‚Deutlich überwiegt‘, ‚erforderlich scheint‘, ‚wesentlich erschwert‘, ‚wenig erfolgversprechend‘, ‚dringend verdächtig‘:** Wertungen als Eingabe mit der Voreinstellung offen.
* **Der Name in Untersuchungshaft (§ 169 Abs 1a):** Abs 1a nennt nur Abbildungen. Der Rechtssatz RL0000199 (OLG Linz) wertet die Anordnung der Veröffentlichung des Namens als Verletzung des Rechts des Beschuldigten; ob das auch für die Bekanntmachung nach Abs 1 Satz 2 gilt (Beschuldigter nicht in Haft), ist nicht Gegenstand des Rechtssatzes.

## Befunde

* **Zulässigkeit (`fahndung_zulaessigkeit_beispiele`):** Aufenthaltsermittlung bei unbekanntem Aufenthalt des Beschuldigten, einer Person zur Identitätsfeststellung oder eines Zeugen; Festnahmefahndung nur mit nicht vollziehbarer Festnahme und einem der Gründe; Sachenfahndung bei einem nicht auffindbaren, sicherzustellenden Gegenstand.
* **Anordnung (`anordnung_beispiele_169`, `personenfahndung_anordnung_167_169`):** Die Staatsanwaltschaft ordnet die Personenfahndung an; die Kriminalpolizei ordnet die Sachenfahndung von sich aus an.
* **Bekanntmachung (`bekanntmachung_fahndung_beispiele`):** Über ein Jahr Höchstmaß (13 Monate ja, 12 Monate nicht), vorsätzlich und dringend verdächtig; sonst ‚nicht geregelt‘, bei offener Wertung ‚offen‘.
* **Abbildungen (`abbildung_beispiele`, `abbildung_nie_hinreichend`, `veroeffentlichung_haft_beispiele`):** Satz 3 ist eine notwendige Bedingung und nie allein hinreichend; in Untersuchungshaft gilt Abs 1a; der Name bleibt auch bei erfüllten Voraussetzungen ausgeschlossen (RL0000199).

**Annahmen:** Alle Tatsachen und Wertungen sind Eingaben. Die Voraussetzungen der Festnahme selbst (§ 170) und der Sicherstellung gehören nicht in dieses Modul.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 38 Mutanten, 37 gültig, 33 getötet, 4 überlebt, 1 ungültig. Die 4 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig). Definitionen ohne Killer (der einzige Mutant ist gleichwertig): `abbildungVeroeffentlichung`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 168, 169 StPO, OLG Linz RL0000199 | `fahndung_zulaessigkeit_beispiele`, `anordnung_beispiele_169`, `personenfahndung_anordnung_167_169`, `bekanntmachung_fahndung_beispiele`, `abbildung_beispiele`, `abbildung_nie_hinreichend`, `veroeffentlichung_haft_beispiele`, `sachenfahndung_kriminalpolizei_beispiele`

namespace AustrianLawLean.StPO.FahndungAnordnung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Diversion (hoechstmassUeber)
open AustrianLawLean.StGB.AllgemeinerTeil (Strafdrohung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 168: Zulässigkeit -/

/-- Wer bei der Personenfahndung zur Aufenthaltsermittlung gesucht wird (§ 168 Abs 1): der Beschuldigte, eine Person, deren Identität festgestellt werden soll, oder eine Person, die als Zeuge vernommen werden soll. -/
inductive Gesuchter where
  | beschuldigter
  | personDerenIdentitaetFestgestelltWerdenSoll
  | zeugeDerVernommenWerdenSoll
  | anderePerson
  deriving DecidableEq, Repr

/-- § 168 Abs 1: Personenfahndung zur Aufenthaltsermittlung ist zulässig, wenn der Aufenthalt des Beschuldigten oder einer Person, deren Identität festgestellt oder die als Zeuge vernommen werden soll, unbekannt ist. Hinreichende Bedingung: Bei unbekanntem Aufenthalt einer der drei genannten Personen `besteht` die Zulässigkeit; sonst sagt der Satz nichts (`nichtGeregelt`, kein ‚nur‘).
    * @key p168/abs1 -/
def aufenthaltsermittlungZulaessig (g : Gesuchter) (aufenthaltUnbekannt : Bool) : Ausgang :=
  match g with
  | .anderePerson => .nichtGeregelt
  | _ => if aufenthaltUnbekannt then .besteht else .nichtGeregelt

/-- Wohin die Vorführung des Beschuldigten nach § 168 Abs 2 führen soll: zu einer Vernehmung, zu einer anderen Beweisaufnahme oder zur Hauptverhandlung (sonst ein anderer Zweck). -/
inductive Vorfuehrungszweck where
  | vernehmung
  | andereBeweisaufnahme
  | hauptverhandlung
  | andererZweck
  deriving DecidableEq, Repr

/-- Die Lage bei der Personenfahndung zur Festnahme (§ 168 Abs 2). Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure FestnahmeFahndungLage where
  /-- Die Festnahme kann nicht vollzogen werden. -/
  festnahmeNichtVollziehbar : Bool
  /-- Der Beschuldigte ist flüchtig. -/
  fluechtig : Bool
  /-- Der Aufenthalt des Beschuldigten ist unbekannt. -/
  aufenthaltUnbekannt : Bool
  /-- Der Beschuldigte hat einer Ladung keine Folge geleistet. -/
  ladungNichtBefolgt : Bool
  /-- Wozu er vorgeführt werden soll. -/
  vorfuehrungZu : Vorfuehrungszweck
  deriving DecidableEq, Repr

/-- Der Grund, warum die Festnahme nicht vollzogen werden kann (§ 168 Abs 2): flüchtig oder Aufenthalt unbekannt, oder der Ladung nicht gefolgt und zu einer Vernehmung, anderen Beweisaufnahme oder zur Hauptverhandlung vorzuführen. -/
def FestnahmeFahndungLage.grund (l : FestnahmeFahndungLage) : Bool :=
  l.fluechtig || l.aufenthaltUnbekannt || (l.ladungNichtBefolgt && l.vorfuehrungZu != .andererZweck)

/-- § 168 Abs 2: Personenfahndung zur Festnahme ist zulässig, wenn die Festnahme nicht vollzogen werden kann, weil der Beschuldigte flüchtig oder sein Aufenthalt unbekannt ist, oder weil er einer Ladung keine Folge geleistet hat und zu einer Vernehmung, einer anderen Beweisaufnahme oder zur Hauptverhandlung vorgeführt werden soll. Hinreichend: Nichtvollziehbarkeit und ein Grund zusammen ergeben `besteht`; sonst `nichtGeregelt`.
    * @key p168/abs2 -/
def festnahmeFahndungZulaessig (l : FestnahmeFahndungLage) : Ausgang :=
  if l.festnahmeNichtVollziehbar && l.grund then .besteht else .nichtGeregelt

/-- § 168 Abs 3: Sachenfahndung ist zulässig, wenn ein Gegenstand, der sichergestellt werden soll, nicht aufgefunden werden kann. Hinreichend: beide Tatsachen zusammen ergeben `besteht`, sonst `nichtGeregelt`.
    * @key p168/abs3 -/
def sachenfahndungZulaessig (sicherzustellen nichtAufgefunden : Bool) : Ausgang :=
  if sicherzustellen && nichtAufgefunden then .besteht else .nichtGeregelt

/-- Beispiele zu § 168: Aufenthaltsermittlung für Beschuldigten, Identitätsperson und Zeugen bei unbekanntem Aufenthalt (`besteht`), nicht für eine andere Person und nicht bei bekanntem Aufenthalt; Festnahmefahndung bei Flucht, bei unbekanntem Aufenthalt und bei Ladung ohne Folge mit Vorführung zu einer Vernehmung, aber nicht bei Vorführung zu einem anderen Zweck und nicht ohne Nichtvollziehbarkeit; Sachenfahndung nur mit beiden Merkmalen. -/
theorem fahndung_zulaessigkeit_beispiele :
    aufenthaltsermittlungZulaessig .beschuldigter true = .besteht ∧
    aufenthaltsermittlungZulaessig .personDerenIdentitaetFestgestelltWerdenSoll true = .besteht ∧
    aufenthaltsermittlungZulaessig .zeugeDerVernommenWerdenSoll true = .besteht ∧
    aufenthaltsermittlungZulaessig .anderePerson true = .nichtGeregelt ∧
    aufenthaltsermittlungZulaessig .beschuldigter false = .nichtGeregelt ∧
    festnahmeFahndungZulaessig ⟨true, true, false, false, .andererZweck⟩ = .besteht ∧
    festnahmeFahndungZulaessig ⟨true, false, true, false, .andererZweck⟩ = .besteht ∧
    festnahmeFahndungZulaessig ⟨true, false, false, true, .vernehmung⟩ = .besteht ∧
    festnahmeFahndungZulaessig ⟨true, false, false, true, .andereBeweisaufnahme⟩ = .besteht ∧
    festnahmeFahndungZulaessig ⟨true, false, false, true, .hauptverhandlung⟩ = .besteht ∧
    festnahmeFahndungZulaessig ⟨true, false, false, true, .andererZweck⟩ = .nichtGeregelt ∧
    festnahmeFahndungZulaessig ⟨true, false, false, false, .vernehmung⟩ = .nichtGeregelt ∧
    festnahmeFahndungZulaessig ⟨false, true, true, true, .vernehmung⟩ = .nichtGeregelt ∧
    sachenfahndungZulaessig true true = .besteht ∧ sachenfahndungZulaessig true false = .nichtGeregelt ∧
    sachenfahndungZulaessig false true = .nichtGeregelt := by
  decide

/-! ## § 169 Abs 1 Satz 1: Anordnung -/

/-- Die Art der Fahndung (§ 169 Abs 1 Satz 1 nennt die Personenfahndung durch Ausschreibung zur Aufenthaltsermittlung oder zur Festnahme; die Sachenfahndung steht in Abs 2). -/
inductive Fahndungsart where
  | personAufenthaltsermittlung
  | personFestnahme
  | sache
  deriving DecidableEq, Repr

/-- § 169 Abs 1 Satz 1: Personenfahndung durch Ausschreibung zur Aufenthaltsermittlung oder zur Festnahme ist von der Staatsanwaltschaft anzuordnen: Die Staatsanwaltschaft hat die Zuständigkeit (`besteht`); für andere Stellen und für die Sachenfahndung sagt der Satz nichts (`nichtGeregelt`; der Satz nennt weder ‚nur‘ noch eine Rechtsfolge der Anordnung durch eine andere Stelle).
    * @key p169/abs1/satz1 -/
def anordnungZustaendig (a : Fahndungsart) (s : Stelle) : Ausgang :=
  match a with
  | .sache => .nichtGeregelt
  | _ => if s = .staatsanwaltschaft then .besteht else .nichtGeregelt

/-! ## § 169 Abs 1 Satz 2 und 3: Bekanntmachung und Abbildungen -/

/-- § 169 Abs 1 Satz 2: Über weitere Anordnung der Staatsanwaltschaft kann die Ausschreibung öffentlich bekannt gemacht werden, wenn die Ausforschung des Beschuldigten, weiterer Opfer oder die Auffindung einer anderen Person andernfalls wenig erfolgversprechend wäre und der Beschuldigte einer vorsätzlich begangenen Straftat, die mit einer Freiheitsstrafe von mehr als einem Jahr bedroht ist, dringend verdächtig ist. Hinreichend: Alle Voraussetzungen zusammen (Kleene-„und“) ergeben `besteht`; fehlt eine feststehend, ist es `nichtGeregelt`, bei offener Wertung `offen`. Die Strafdrohung vergleicht das Höchstmaß (mehr als zwölf Monate).
    * @key p169/abs1/satz2 -/
def bekanntmachungZulaessig (weitereAnordnungDerStaatsanwaltschaft : Bool)
    (ausforschungBeschuldigterWenigErfolgversprechend ausforschungWeitererOpferWenigErfolgversprechend auffindungAnderePersonWenigErfolgversprechend : Wertung)
    (vorsaetzlichBegangen : Bool) (drohung : Strafdrohung) (dringendVerdaechtig : Wertung) : Ausgang :=
  vonWertungHinreichend
    (Wertung.und (Wertung.ofBool weitereAnordnungDerStaatsanwaltschaft)
      (Wertung.und (Wertung.oder ausforschungBeschuldigterWenigErfolgversprechend
          (Wertung.oder ausforschungWeitererOpferWenigErfolgversprechend auffindungAnderePersonWenigErfolgversprechend))
        (Wertung.und (Wertung.ofBool (vorsaetzlichBegangen && hoechstmassUeber drohung 12)) dringendVerdaechtig)))

/-- Die Voraussetzung nach § 169 Abs 1 letzter Satz (Satz 3): Der angestrebte Vorteil überwiegt den Eingriff in die Intimsphäre deutlich, oder die Veröffentlichung scheint zum Schutz der Rechte und Interessen von durch den Beschuldigten gefährdeten Personen erforderlich (Kleene-„oder“). -/
def voraussetzungAbs1Satz3 (vorteilUeberwiegtDeutlich schutzGefaehrdeterPersonenErforderlich : Wertung) : Wertung :=
  Wertung.oder vorteilUeberwiegtDeutlich schutzGefaehrdeterPersonenErforderlich

/-- § 169 Abs 1 Satz 3: Abbildungen von Personen dürfen nur dann veröffentlicht oder zur Veröffentlichung freigegeben werden, wenn der damit angestrebte Vorteil den mit der Veröffentlichung verbundenen Eingriff in die Intimsphäre deutlich überwiegt oder die Veröffentlichung zum Schutz der Rechte und Interessen von durch den Beschuldigten gefährdeten Personen erforderlich scheint. „Nur dann“ nennt eine notwendige Bedingung: Fehlt sie (`nein`), ist die Veröffentlichung `ausgeschlossen`; ist sie erfüllt, folgt daraus allein nichts (`nichtGeregelt`); offen bleibt `offen`.
    * @key p169/abs1/satz3 -/
def abbildungVeroeffentlichung (vorteilUeberwiegtDeutlich schutzGefaehrdeterPersonenErforderlich : Wertung) : Ausgang :=
  vonWertungNotwendig (voraussetzungAbs1Satz3 vorteilUeberwiegtDeutlich schutzGefaehrdeterPersonenErforderlich)

/-- Die Voraussetzung des Satzes 3 ist nie allein hinreichend: Die Veröffentlichung ist nicht schon deshalb zulässig. -/
theorem abbildung_nie_hinreichend (v s : Wertung) : abbildungVeroeffentlichung v s ≠ .besteht := by
  unfold abbildungVeroeffentlichung voraussetzungAbs1Satz3
  cases v <;> cases s <;> simp [vonWertungNotwendig, Wertung.oder]

/-- Beispiele zu § 169 Abs 1 Satz 2: Alle Voraussetzungen ergeben `besteht`; 13 Monate Höchstmaß genügen, 12 Monate nicht (Grenzfall); ohne Vorsatz, ohne weitere Anordnung oder ohne dringenden Verdacht ist es `nichtGeregelt`; ein offener dringender Verdacht ist `offen`. -/
theorem bekanntmachung_fahndung_beispiele :
    bekanntmachungZulaessig true .ja .nein .nein true (.freiheitsstrafeMonate 0 13) .ja = .besteht ∧
    bekanntmachungZulaessig true .nein .ja .nein true (.freiheitsstrafeMonate 0 13) .ja = .besteht ∧
    bekanntmachungZulaessig true .nein .nein .ja true (.freiheitsstrafeMonate 0 13) .ja = .besteht ∧
    bekanntmachungZulaessig true .ja .nein .nein true (.freiheitsstrafeMonate 0 12) .ja = .nichtGeregelt ∧
    bekanntmachungZulaessig true .ja .nein .nein true .lebenslang .ja = .besteht ∧
    bekanntmachungZulaessig true .ja .nein .nein false (.freiheitsstrafeMonate 0 13) .ja = .nichtGeregelt ∧
    bekanntmachungZulaessig false .ja .nein .nein true (.freiheitsstrafeMonate 0 13) .ja = .nichtGeregelt ∧
    bekanntmachungZulaessig true .ja .nein .nein true (.freiheitsstrafeMonate 0 13) .nein = .nichtGeregelt ∧
    bekanntmachungZulaessig true .nein .nein .nein true (.freiheitsstrafeMonate 0 13) .ja = .nichtGeregelt ∧
    bekanntmachungZulaessig true .ja .nein .nein true (.freiheitsstrafeMonate 0 13) .offen = .offen ∧
    bekanntmachungZulaessig true .offen .nein .nein true (.freiheitsstrafeMonate 0 13) .ja = .offen := by
  decide

/-- Beispiele zu § 169 Abs 1 Satz 3: Fehlen beide Voraussetzungen, ist die Veröffentlichung ausgeschlossen; eine genügt nicht für `besteht` (`nichtGeregelt`); sind beide offen, ist es offen; eine feststehende Voraussetzung schlägt eine offene. -/
theorem abbildung_beispiele :
    abbildungVeroeffentlichung .nein .nein = .ausgeschlossen ∧ abbildungVeroeffentlichung .ja .nein = .nichtGeregelt ∧
    abbildungVeroeffentlichung .nein .ja = .nichtGeregelt ∧ abbildungVeroeffentlichung .offen .offen = .offen ∧
    abbildungVeroeffentlichung .ja .offen = .nichtGeregelt ∧ abbildungVeroeffentlichung .nein .offen = .offen := by
  decide

/-! ## § 169 Abs 1a: Abbildungen eines Beschuldigten in Untersuchungshaft -/

/-- Was veröffentlicht werden soll: eine Abbildung oder der Vor- und Familienname des in Untersuchungshaft angehaltenen Beschuldigten. -/
inductive Veroeffentlichungsgegenstand where
  | abbildung
  | vorUndFamilienname
  deriving DecidableEq, Repr

/-- § 169 Abs 1a: Eine Veröffentlichung von Abbildungen eines in Untersuchungshaft angehaltenen Beschuldigten ist auf Grund einer Anordnung der Staatsanwaltschaft unter den Voraussetzungen des Abs 1 letzter Satz zulässig, soweit anderenfalls die Aufklärung weiterer Straftaten, deren Begehung er verdächtig ist, wesentlich erschwert wäre. Hinreichend: Haft, Anordnung, die Voraussetzung des Satzes 3 und die Erschwerung zusammen ergeben `besteht`; sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p169/abs1a -/
def abbildungInHaftZulaessig (inUntersuchungshaftAngehalten anordnungDerStaatsanwaltschaft : Bool)
    (vorteilUeberwiegtDeutlich schutzGefaehrdeterPersonenErforderlich aufklaerungWeitererStraftatenWesentlichErschwert : Wertung) : Ausgang :=
  vonWertungHinreichend
    (Wertung.und (Wertung.ofBool (inUntersuchungshaftAngehalten && anordnungDerStaatsanwaltschaft))
      (Wertung.und (voraussetzungAbs1Satz3 vorteilUeberwiegtDeutlich schutzGefaehrdeterPersonenErforderlich) aufklaerungWeitererStraftatenWesentlichErschwert))

/-- RL0000199 (OLG Linz) zu § 169 Abs 1a: Die Veröffentlichung des Vor- und Familiennamens des in Untersuchungshaft angehaltenen Beschuldigten ist in Abs 1a nicht vorgesehen; eine entsprechende Anordnung der Staatsanwaltschaft verletzt das subjektive Recht des Beschuldigten auf nichtöffentliche Führung des Ermittlungsverfahrens. Der Name ist damit nach Abs 1a `ausgeschlossen`, auch wenn alle Voraussetzungen für Abbildungen erfüllt sind; für Abbildungen gilt `abbildungInHaftZulaessig`. Rechtssatz eines Gerichts zweiter Instanz; die Bekanntmachung nach Abs 1 Satz 2 (nicht inhaftierter Beschuldigter) ist nicht Gegenstand des Rechtssatzes.
    * Rechtsprechung zu § 169 Abs 1a (RL0000199). -/
def veroeffentlichungInHaft (g : Veroeffentlichungsgegenstand) (inUntersuchungshaftAngehalten anordnungDerStaatsanwaltschaft : Bool)
    (vorteilUeberwiegtDeutlich schutzGefaehrdeterPersonenErforderlich aufklaerungWeitererStraftatenWesentlichErschwert : Wertung) : Ausgang :=
  match g with
  | .vorUndFamilienname => .ausgeschlossen
  | .abbildung =>
    abbildungInHaftZulaessig inUntersuchungshaftAngehalten anordnungDerStaatsanwaltschaft vorteilUeberwiegtDeutlich schutzGefaehrdeterPersonenErforderlich
      aufklaerungWeitererStraftatenWesentlichErschwert

/-- Beispiele zu Abs 1a und RL0000199: Eine Abbildung ist bei Haft, Anordnung, Satz-3-Voraussetzung und Erschwerung zulässig (`besteht`); fehlt die Haft oder die Anordnung, ist es `nichtGeregelt`; ist die Erschwerung offen, ist es `offen`; der Name ist auch dann `ausgeschlossen`, wenn alle Voraussetzungen erfüllt sind. -/
theorem veroeffentlichung_haft_beispiele :
    veroeffentlichungInHaft .abbildung true true .ja .nein .ja = .besteht ∧
    veroeffentlichungInHaft .abbildung true true .nein .ja .ja = .besteht ∧
    veroeffentlichungInHaft .abbildung false true .ja .nein .ja = .nichtGeregelt ∧
    veroeffentlichungInHaft .abbildung true false .ja .nein .ja = .nichtGeregelt ∧
    veroeffentlichungInHaft .abbildung true true .nein .nein .ja = .nichtGeregelt ∧
    veroeffentlichungInHaft .abbildung true true .ja .nein .nein = .nichtGeregelt ∧
    veroeffentlichungInHaft .abbildung true true .ja .nein .offen = .offen ∧
    veroeffentlichungInHaft .vorUndFamilienname true true .ja .ja .ja = .ausgeschlossen ∧
    veroeffentlichungInHaft .vorUndFamilienname false false .nein .nein .nein = .ausgeschlossen := by
  decide

/-! ## § 169 Abs 2: Sachenfahndung durch die Kriminalpolizei -/

/-- § 169 Abs 2 Satz 1 erster Halbsatz: Sachenfahndung kann die Kriminalpolizei von sich aus anordnen und durchführen: Die Kriminalpolizei ist befugt (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p169/abs2 -/
def sachenfahndungVonSichAus (s : Stelle) : Ausgang :=
  if s = .kriminalpolizei then .besteht else .nichtGeregelt

/-- § 169 Abs 2 zweiter Halbsatz: Die Kriminalpolizei hat die erforderlichen Veröffentlichungen und anderen notwendigen Maßnahmen zu veranlassen. Hinreichend: Ist die Maßnahme erforderlich, `besteht` die Pflicht; ist sie es nicht, sagt der Satz nichts (`nichtGeregelt`); offen bleibt `offen`.
    * @key p169/abs2 -/
def massnahmenZuVeranlassen (erforderlich : Wertung) : Ausgang := vonWertungHinreichend erforderlich

/-- Beispiele zu Abs 2 und Abs 1 Satz 1: Die Kriminalpolizei darf die Sachenfahndung von sich aus anordnen, andere Stellen sind ungeregelt; die erforderliche Maßnahme ist Pflicht, die nicht erforderliche nicht (kein Verbot), die offene bleibt offen. Die Personenfahndung ordnet die Staatsanwaltschaft an; die Kriminalpolizei hat dafür keine Zuständigkeit nach Satz 1 (`nichtGeregelt`). -/
theorem sachenfahndung_kriminalpolizei_beispiele :
    sachenfahndungVonSichAus .kriminalpolizei = .besteht ∧ sachenfahndungVonSichAus .staatsanwaltschaft = .nichtGeregelt ∧
    massnahmenZuVeranlassen .ja = .besteht ∧ massnahmenZuVeranlassen .nein = .nichtGeregelt ∧ massnahmenZuVeranlassen .offen = .offen ∧
    anordnungZustaendig .personFestnahme .kriminalpolizei = .nichtGeregelt := by
  decide

/-- Beispiele zu § 169 Abs 1 Satz 1: Die Staatsanwaltschaft ordnet die Personenfahndung zur Aufenthaltsermittlung und zur Festnahme an; andere Stellen und die Sachenfahndung sind in Satz 1 nicht geregelt. -/
theorem anordnung_beispiele_169 :
    anordnungZustaendig .personAufenthaltsermittlung .staatsanwaltschaft = .besteht ∧
    anordnungZustaendig .personFestnahme .staatsanwaltschaft = .besteht ∧
    anordnungZustaendig .personAufenthaltsermittlung .gericht = .nichtGeregelt ∧
    anordnungZustaendig .sache .staatsanwaltschaft = .nichtGeregelt := by
  decide

/-- Brücke zu `FahndungDefinitionen.istPersonenfahndung` (§ 167 Z 1): Die Begriffsbestimmung der Personenfahndung verlangt die Anordnung der Staatsanwaltschaft; § 169 Abs 1 Satz 1 weist sie der Staatsanwaltschaft zu. Ist eine Maßnahme nach § 167 Z 1 Personenfahndung (`besteht`), ist die Anordnung der Staatsanwaltschaft Teil des Begriffs (für jede Eingabe), und die Zuständigkeit der Staatsanwaltschaft für beide Arten der Ausschreibung steht fest. -/
theorem personenfahndung_anordnung_167_169 :
    (∀ a b c : Bool, FahndungDefinitionen.istPersonenfahndung a b c = .besteht → c = true) ∧
    anordnungZustaendig .personAufenthaltsermittlung .staatsanwaltschaft = .besteht ∧
    anordnungZustaendig .personFestnahme .staatsanwaltschaft = .besteht := by
  refine ⟨?_, by decide, by decide⟩
  intro a b c h
  cases a <;> cases b <;> cases c <;> simp_all [FahndungDefinitionen.istPersonenfahndung]

end AustrianLawLean.StPO.FahndungAnordnung
