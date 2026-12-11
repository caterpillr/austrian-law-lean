import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.DMSG.Unterschutzstellung
import AustrianLawLean.Bauordnung

/-!
# Erhaltungspflicht, Veränderungsverbot und Bewilligung (§§ 4, 5 DMSG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (BGBl. I Nr. 41/2024). DMSG § 4 (`NOR40261015`), § 5
(`NOR40261016`). Eine Abfrage mit `--datum 2030-01-01` liefert für beide dieselben Dokumentnummern; eine
angekündigte Änderung gibt es im RIS nicht.

Zitate:
* **§ 4 Abs 1 DMSG:** „Eigentümerinnen und Eigentümer sind verpflichtet, geschützte Denkmale so weit in
  einem ordnungsgemäßen Zustand zu halten, soweit dies einem bestehenden Baukonsens entspricht und dies für
  die geschichtliche, künstlerische oder sonstige kulturelle Bedeutung erforderlich und der tatsächlichen
  oder möglichen Ertragsfähigkeit oder sonstigen Verwertbarkeit des Denkmals angemessen ist.“
* **§ 4 Abs 2 DMSG:** „Die Zerstörung und die Veränderung von Denkmalen, die unter Schutz stehen, sind ohne
  Bewilligung des Bundesdenkmalamtes verboten. Eine Zerstörung ist jede Maßnahme, die dem Denkmal seine
  geschichtliche, künstlerische oder sonstige kulturelle Bedeutung soweit nimmt, dass seine Erhaltung nicht
  mehr im öffentlichen Interesse gelegen ist. Eine Veränderung ist jede Maßnahme, die den Bestand (die
  Substanz), die überlieferte (gewachsene) Erscheinung oder künstlerische Wirkung des Denkmals beeinflussen
  kann.“
* **§ 4 Abs 3 DMSG:** „Bei Gefahr in Verzug können unbedingt notwendige Maßnahmen zur Sicherung höherwertiger
  Rechtsgüter (insbesondere Leben, Gesundheit und körperliche Unversehrtheit) ohne Bewilligung des
  Bundesdenkmalamtes vorgenommen werden. Sie sind unverzüglich dem Bundesdenkmalamt anzuzeigen.“
* **§ 5 Abs 1 DMSG:** „Die Zerstörung oder Veränderung eines geschützten Denkmals ist vom Bundesdenkmalamt
  nur zu bewilligen, wenn die von der Antragstellerin oder dem Antragsteller vorgebrachten und
  nachgewiesenen Gründe das öffentliche Interesse an der unveränderten Erhaltung überwiegen.“
* **§ 5 Abs 5 DMSG:** „Die Zerstörung eines geschützten Denkmals ist nur zu bewilligen, wenn 1. die weitere
  Erhaltung aus technischen, statischen oder sonstigen substanziellen Gründen ausgeschlossen ist, 2. die
  weitere Erhaltung wirtschaftlich unzumutbar ist, 3. vom Denkmal eine anders nicht abwendbare Gefahr für
  Leib und Leben ausgeht, oder 4. dies aus anderen, deutlich überwiegenden öffentlichen Interessen geboten
  ist. Vor der Bewilligung ist der Denkmalbeirat zu hören.“
* **§ 5 Abs 6 DMSG:** „Eine Bewilligung zur Zerstörung oder Veränderung erlischt, wenn von ihr nicht
  innerhalb von drei Jahren tatsächlich Gebrauch gemacht wurde. Verlängerungen bis zu insgesamt weiteren
  zwei Jahren sind auf Antrag möglich, wenn die Verzögerung durch andere behördliche Verfahren verursacht
  wird oder wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "DMSG §5"` beim VwGH (112 Treffer, die ersten zehn gesichtet). Die Rechtssätze
beziehen sich teils auf die Fassung vor 2024.
* **VwGH Ra 2025/09/0024** (ECLI:AT:VWGH:2025:RA2025090024.L05, Norm §§ 3, 4, 5 DMSG): „Der in den §§ 4 und
  5 DMSG enthaltene Gesetzesbefehl, die Zerstörung oder Veränderung von Denkmalen zu unterlassen, richtet
  sich ausschließlich gegen den Eigentümer oder Besitzer eines solchen Denkmals“. Im Modell ist der
  Adressat nicht abgebildet (**Nicht modelliert**: auch die Handwerkerfirma ist nicht Adressat des Verbots,
  anders als bei § 8 Abs 3 für die Meldung).
* **VwGH Ra 2023/09/0125** (ECLI:AT:VWGH:2023:RA2023090125.L02): Fragen der Wirtschaftlichkeit sind im
  Verfahren nach § 5 DMSG relevant, nicht in dem nach §§ 1 und 3 (siehe `Unterschutzstellung.lean`); im
  Modell als Parameter `ueberwiegen` (Gründe überwiegen das öffentliche Interesse) und `wirtschaftlichUnzumutbar`.

## Befunde

Annahme: Ob eine Maßnahme den Bestand beeinflussen kann, ob sie dem Denkmal die Bedeutung nimmt, und ob die
vorgebrachten Gründe überwiegen, sind Parameter (Ermessen und Sachverständigenfragen).
* **Ohne Schutz kein Verbot (`ungeschuetzt_nie_verboten`):** Nur ein Denkmal unter Schutz (§ 1 Abs 2) ist
  geschützt; sonst ist `beurteile` immer `keineDenkmalBewilligung`.
* **Ohne Bewilligung verboten (`veraenderung_ohne_bewilligung_verboten`):** Eine Maßnahme, die den Bestand
  beeinflussen kann, an einem Denkmal unter Schutz ist ohne Bewilligung verboten, außer bei einer
  Notmaßnahme nach Abs 3. Fenstertausch an einem geschützten Bauernhaus ist (Annahme) eine Veränderung.
* **Die Baubewilligung ersetzt die Bewilligung nach § 5 nicht (`baurecht_ersetzt_denkmal_nicht`) und
  umgekehrt (`denkmal_ersetzt_baurecht_nicht`):** Zulässig ist ein Vorhaben nur, wenn beides vorliegt
  (`ausfuehrbar_iff`). Auch wenn die Bauordnung nichts verlangt (Verfahren `frei`, etwa das kleine Gartenhaus
  in Wien, `wien_gartenhaus_denkmal`), bleibt die Bewilligung des Bundesdenkmalamtes nötig. **Anwendung:**
  § 4 Abs 2 verlangt ausdrücklich die „Bewilligung des Bundesdenkmalamtes“; die Bauordnungen sind
  Landesrecht und kennen keine Verfahrenskonzentration (die Konzentration nach § 5 Abs 8 betrifft
  Bundesverfahren, die dort genannten Sachverständigen sind nur beizuziehen).
* **Zerstörung ist strenger als Veränderung (`zerstoerung_strenger`):** Wo die Zerstörung bewilligt werden
  kann, kann auch die Veränderung bewilligt werden (gleiche Gründe); umgekehrt nicht
  (`veraenderung_bewilligbar_zerstoerung_nicht`). Die Zerstörung braucht zusätzlich einen der vier Gründe
  des Abs 5 und die Anhörung des Denkmalbeirats.
* **Wirtschaftliche Unzumutbarkeit ist eine Wertung (`bewilligbarW_wie_bisher`, `bewilligbarW_zerstoerung_monoton_exakt`,
  `bewilligbar_offen_beispiele`):** Ob die weitere Erhaltung „wirtschaftlich unzumutbar“ ist (§ 5 Abs 5 Z 2), ist ein unbestimmter
  Rechtsbegriff, kein Faktum; die Wertung steht im Modell auf `offen`, bis jemand sie entscheidet (früher `Bool := false`, also
  stillschweigend „zumutbar“). `bewilligbarW` liefert dafür eine `Wertung`: `offen` heißt „hängt an der Wirtschaftlichkeit“, nie
  „nicht bewilligbar“. Steht aus den Tatsachen schon fest, dass die Zerstörung nicht bewilligbar ist (kein überwiegender Grund,
  kein Beirat), bleibt es bei `nein`; steht ein anderer Grund des Abs 5 fest, bei `ja`, jeweils auch bei offener Wirtschaftlichkeit.
* **Höchstens fünf Jahre (`bewilligung_hoechstens_60_monate`):** Eine Bewilligung bleibt nie länger als 36 plus
  24 Monate, auch bei beliebiger Verlängerung; ohne Gebrauch erlischt sie nach 36 Monaten
  (`bewilligung_erlischt_nach_drei_jahren`).
* **Erhaltungspflicht hat eine Grenze (`keine_pflicht_ohne_angemessenheit`):** Die Pflicht zur Erhaltung
  besteht nur, soweit sie dem bestehenden Baukonsens entspricht, für die Bedeutung erforderlich und der
  Ertragsfähigkeit angemessen ist (alle drei zugleich).

## Nicht modelliert

* Antrag, Pläne, Konzepte (§ 5 Abs 2), Abwägungskriterien (§ 5 Abs 2a Z 1 bis 6), Gottesdienst (Abs 2b),
  ergänzende Festlegung von Detailmaßnahmen (Abs 3), Denkmalpflegeplan (Abs 4), Aufhebung des Denkmalschutzes
  (Abs 7), Verfahrenskonzentration (Abs 8), Haftungsfragen (§ 4a).
* Wer Adressat des Verbots ist (VwGH Ra 2025/09/0024), Wiederherstellung (§ 36), Sicherungsmaßnahmen (§ 31),
  Rechtsfolgen der Zerstörung für das Verfahren (kein Rechtsschutzinteresse nach Untergang, VwGH
  Ra 2025/09/0024, L01).
* Die Verfahren der Bauordnungen im Einzelnen (nur das Ergebnis `Bauordnung.verfahren` für die dort
  modellierten Vorhaben, Fenstertausch und Umbau gehören nicht dazu); Abbruchbewilligungen.
* Fristen nach Tagen (Monate sind ganze Monate seit der Bewilligung, kein Stichtag).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DMSG.Veraenderung

open Unterschutzstellung Grundlagen Grundlagen.Bauen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Eingriff und Verbot (§ 4) -/

/-- Art des Eingriffs nach § 4 Abs 2. -/
inductive Eingriff where
  /-- Weder Zerstörung noch Veränderung (etwa reine Instandhaltung ohne Einfluss auf den Bestand). -/
  | keiner
  /-- § 4 Abs 2 Satz 3: Maßnahme, die Bestand, überlieferte Erscheinung oder künstlerische Wirkung
      beeinflussen kann. -/
  | veraenderung
  /-- § 4 Abs 2 Satz 2: Maßnahme, die dem Denkmal die Bedeutung so weit nimmt, dass die Erhaltung nicht
      mehr im öffentlichen Interesse liegt. -/
  | zerstoerung
  deriving DecidableEq, Repr

/-- Die Maßnahme am Denkmal. -/
structure Massnahme where
  /-- § 4 Abs 2 Satz 3: kann Bestand, Erscheinung oder künstlerische Wirkung beeinflussen. -/
  beeinflusstBestand : Bool
  /-- § 4 Abs 2 Satz 2: nimmt dem Denkmal die Bedeutung so weit, dass die Erhaltung nicht mehr im
      öffentlichen Interesse liegt. -/
  nimmtBedeutung : Bool := false
  /-- § 4 Abs 3: Gefahr in Verzug für höherwertige Rechtsgüter (Leben, Gesundheit, körperliche
      Unversehrtheit). -/
  gefahrInVerzug : Bool := false
  /-- § 4 Abs 3: Die Maßnahme ist unbedingt notwendig. -/
  unbedingtNotwendig : Bool := false
  deriving DecidableEq, Repr

/-- § 4 Abs 2: Einordnung. Zerstörung geht vor Veränderung. -/
def eingriff (m : Massnahme) : Eingriff :=
  if m.nimmtBedeutung then .zerstoerung
  else if m.beeinflusstBestand then .veraenderung
  else .keiner

/-- Beurteilung der Maßnahme nach dem DMSG. Es gibt kein „erlaubt“ ohne Grund: Jeder Ausgang nennt, warum. -/
inductive Beurteilung where
  /-- Das Denkmal steht nicht unter Schutz oder die Maßnahme ist kein Eingriff: § 4 Abs 2 greift nicht. -/
  | keineDenkmalBewilligung
  /-- § 4 Abs 3: Notmaßnahme bei Gefahr in Verzug; unverzügliche Anzeige an das Bundesdenkmalamt nötig. -/
  | notmassnahmeMitAnzeige
  /-- Das Bundesdenkmalamt hat bewilligt (§ 5). -/
  | bewilligt
  /-- § 4 Abs 2: ohne Bewilligung verboten. -/
  | verboten
  deriving DecidableEq, Repr

/-- Darf die Maßnahme nach dem DMSG vorgenommen werden? -/
def Beurteilung.erlaubt : Beurteilung → Bool
  | .verboten => false
  | _ => true

/-- § 4 Abs 2 und 3: Ein Eingriff in ein Denkmal unter Schutz ist ohne Bewilligung verboten, außer bei einer
    unbedingt notwendigen Maßnahme bei Gefahr in Verzug. `bewilligt`: Es liegt eine wirksame (nicht
    erloschene) Bewilligung nach § 5 vor. -/
def beurteile (s : Schutzstatus) (m : Massnahme) (bewilligt : Bool) : Beurteilung :=
  match s with
  | .nichtGeschuetzt => .keineDenkmalBewilligung
  | _ =>
    if eingriff m = .keiner then .keineDenkmalBewilligung
    else if m.gefahrInVerzug && m.unbedingtNotwendig then .notmassnahmeMitAnzeige
    else if bewilligt then .bewilligt
    else .verboten

/-- Befund (§ 1 Abs 2, § 4 Abs 2): Ohne Schutz verbietet das DMSG nichts. -/
theorem ungeschuetzt_nie_verboten (m : Massnahme) (b : Bool) :
    beurteile .nichtGeschuetzt m b = .keineDenkmalBewilligung := rfl

/-- Befund (§ 4 Abs 2): Eine Veränderung an einem geschützten Denkmal ohne Bewilligung und ohne
    Notmaßnahme ist verboten, gleich ob der Schutz auf Bescheid oder Vermutung beruht. -/
theorem veraenderung_ohne_bewilligung_verboten (s : Schutzstatus) (m : Massnahme)
    (hs : s ≠ .nichtGeschuetzt) (he : eingriff m ≠ .keiner)
    (hn : (m.gefahrInVerzug && m.unbedingtNotwendig) = false) :
    beurteile s m false = .verboten := by
  cases s <;> simp_all [beurteile]

/-- Befund (§ 4 Abs 2 und 3): Nur wer einen Eingriff an einem geschützten Denkmal vornimmt und weder
    bewilligt ist noch eine Notmaßnahme setzt, verstößt gegen das Verbot. -/
theorem verboten_nur_ohne_bewilligung (s : Schutzstatus) (m : Massnahme) (b : Bool)
    (h : beurteile s m b = .verboten) :
    s ≠ .nichtGeschuetzt ∧ eingriff m ≠ .keiner ∧ b = false := by
  revert h
  unfold beurteile
  cases s <;> simp
  all_goals
    intro h1
    by_cases a : eingriff m = .keiner <;> by_cases c : (m.gefahrInVerzug = true ∧ m.unbedingtNotwendig = true)
      <;> by_cases d : b = true <;> simp_all

/-! ## Baurecht und Denkmalschutz: beides nötig -/

/-- Hat die Bauordnung ihr Verfahren erledigt? Bei `frei` braucht es nichts, sonst muss die Bewilligung,
    Anzeige oder Mitteilung erledigt sein (`erledigt`). -/
def baurechtOk (v : Verfahren) (erledigt : Bool) : Bool :=
  match v with
  | .frei => true
  | _ => erledigt

/-- Darf das Vorhaben ausgeführt werden? Verlangt wird beides: das Verfahren nach der Bauordnung und die
    Beurteilung nach dem DMSG (Anwendung von § 4 Abs 2, siehe Dateikopf). -/
def ausfuehrbar (v : Verfahren) (baurechtErledigt : Bool) (d : Beurteilung) : Bool :=
  baurechtOk v baurechtErledigt && d.erlaubt

/-- Befund: Ausführbar ist ein Vorhaben genau dann, wenn Baurecht und Denkmalschutz es beide erlauben. -/
theorem ausfuehrbar_iff (v : Verfahren) (e : Bool) (d : Beurteilung) :
    ausfuehrbar v e d = true ↔ baurechtOk v e = true ∧ d.erlaubt = true := by
  simp [ausfuehrbar]

/-- Befund: Die Baubewilligung (oder jedes andere Verfahren nach der Bauordnung) ersetzt die Bewilligung
    nach § 5 DMSG nicht: Ist der Eingriff nach dem DMSG verboten, bleibt das Vorhaben unzulässig, auch wenn
    das Baurecht erledigt ist oder nichts verlangt. -/
theorem baurecht_ersetzt_denkmal_nicht (v : Verfahren) (e : Bool) :
    ausfuehrbar v e .verboten = false := by
  simp [ausfuehrbar, Beurteilung.erlaubt]

/-- Befund: Die Bewilligung des Bundesdenkmalamtes ersetzt die Baubewilligung nicht: Verlangt die
    Bauordnung eine Bewilligung, Anzeige oder Mitteilung und fehlt sie, ist das Vorhaben unzulässig, auch
    wenn das DMSG es erlaubt. -/
theorem denkmal_ersetzt_baurecht_nicht (v : Verfahren) (hv : v ≠ .frei) (d : Beurteilung) :
    ausfuehrbar v false d = false := by
  cases v <;> simp_all [ausfuehrbar, baurechtOk]

/-- Das kleine Gartenhaus in Wien (10 m², 2,50 m): nach der Bauordnung `frei`. -/
theorem wien_gartenhaus_frei :
    Bauordnung.verfahren .wien Bauordnung.gartenhaus10 Lage.hausgarten = some .frei := by
  decide

/-- Beispiel: Auf dem geschützten Grund in Wien beeinflusst das Gartenhaus (Annahme) die überlieferte
    Erscheinung. Die Bauordnung verlangt nichts, das Vorhaben ist ohne Bewilligung des Bundesdenkmalamtes
    trotzdem verboten und damit nicht ausführbar; mit der Bewilligung ist es ausführbar. -/
theorem wien_gartenhaus_denkmal :
    ausfuehrbar .frei true
      (beurteile (status { bauernhaus with bescheid := .erhaltungImInteresse })
        { beeinflusstBestand := true } false) = false ∧
    ausfuehrbar .frei true
      (beurteile (status { bauernhaus with bescheid := .erhaltungImInteresse })
        { beeinflusstBestand := true } true) = true := by
  decide

/-! ## Bewilligung (§ 5) -/

/-- Die Gründe des § 5 Abs 5 für eine Zerstörung. -/
structure Zerstoerungsgrund where
  /-- Z 1: Erhaltung aus technischen, statischen oder sonstigen substanziellen Gründen ausgeschlossen. -/
  technischAusgeschlossen : Bool := false
  /-- Z 2: weitere Erhaltung wirtschaftlich unzumutbar. Ein unbestimmter Rechtsbegriff (Wertung der Wirtschaftlichkeit; sie ist im
      Verfahren nach § 5 relevant, VwGH Ra 2023/09/0125), kein Faktum; Voreinstellung offen. -/
  wirtschaftlichUnzumutbar : Wertung := .offen
  /-- Z 3: anders nicht abwendbare Gefahr für Leib und Leben. -/
  gefahrLeibLeben : Bool := false
  /-- Z 4: aus anderen, deutlich überwiegenden öffentlichen Interessen geboten. -/
  anderesInteresse : Bool := false
  deriving DecidableEq, Repr

/-- § 5 Abs 5 Satz 1: mindestens einer der vier Gründe. Z 1, 3 und 4 sind Tatsachen-Parameter (`ofBool`), Z 2 ist die Wertung
    `wirtschaftlichUnzumutbar`; Kleene-`oder`: Steht ein anderer Grund fest, ist das Ergebnis `ja`, auch bei offener Wirtschaftlichkeit. -/
def Zerstoerungsgrund.liegtVorW (z : Zerstoerungsgrund) : Wertung :=
  Wertung.oder (Wertung.ofBool (z.technischAusgeschlossen || z.gefahrLeibLeben || z.anderesInteresse))
    z.wirtschaftlichUnzumutbar

/-- § 5 Abs 1 und 5: Darf das Bundesdenkmalamt bewilligen? `ueberwiegen`: Die nachgewiesenen Gründe des
    Antragstellers überwiegen das Interesse an der unveränderten Erhaltung (Abs 1). Für die Zerstörung
    zusätzlich einer der Gründe des Abs 5 und die Anhörung des Denkmalbeirats (Abs 5 Satz 2). Das Ergebnis
    sagt nur, ob eine Bewilligung rechtlich möglich ist, nicht, dass sie erteilt wird. `offen` heißt: Es hängt an der nicht
    entschiedenen Wirtschaftlichkeit (Abs 5 Z 2); Feststehendes (kein Beirat, kein Grund) schlägt das Offene. -/
def bewilligbarW (e : Eingriff) (ueberwiegen : Bool) (z : Zerstoerungsgrund) (beiratGehoert : Bool) : Wertung :=
  match e with
  | .keiner => .ja
  | .veraenderung => Wertung.ofBool ueberwiegen
  | .zerstoerung => Wertung.und (Wertung.ofBool (ueberwiegen && beiratGehoert)) z.liegtVorW

/-- Befund (§ 5 Abs 1 und 5): Wo die Zerstörung bewilligt werden kann, kann auch die Veränderung bewilligt
    werden; die Zerstörung ist strenger. -/
theorem zerstoerung_strenger (u : Bool) (z : Zerstoerungsgrund) (b : Bool) :
    bewilligbarW .zerstoerung u z b = .ja → bewilligbarW .veraenderung u z b = .ja := by
  cases u <;> cases b <;> cases hz : z.liegtVorW <;> simp [bewilligbarW, hz, Wertung.und, Wertung.ofBool]

/-- Befund: Die Umkehrung gilt nicht. Überwiegen die Gründe, aber liegt kein Grund des Abs 5 vor (Annahme: auch nicht
    wirtschaftlich unzumutbar, `.nein`), ist die Veränderung bewilligbar, die Zerstörung nicht. Bei offener Wirtschaftlichkeit
    (der Voreinstellung) bleibt die Zerstörung offen. -/
theorem veraenderung_bewilligbar_zerstoerung_nicht :
    bewilligbarW .veraenderung true {} true = .ja ∧
    bewilligbarW .zerstoerung true { wirtschaftlichUnzumutbar := .nein } true = .nein ∧
    bewilligbarW .zerstoerung true {} true = .offen := by
  decide

/-- Befund (§ 5 Abs 5 Satz 2): Ohne Anhörung des Denkmalbeirats ist die Zerstörung nicht bewilligbar, auch
    wenn die Gründe überwiegen und ein Grund vorliegt, und auch bei offener Wirtschaftlichkeit (feststehend schlägt offen). -/
theorem zerstoerung_braucht_beirat (z : Zerstoerungsgrund) :
    bewilligbarW .zerstoerung true z false = .nein := by
  simp [bewilligbarW, Wertung.und, Wertung.ofBool]

/-- § 5 Abs 6: Geltungsdauer in Monaten: drei Jahre, dazu auf Antrag Verlängerungen bis zu insgesamt
    weiteren zwei Jahren (`verlaengert` Monate bewilligt, höchstens 24 zählen). -/
def geltungMonate (verlaengert : Nat) : Nat := 36 + min verlaengert 24

/-- § 5 Abs 6 Satz 1: Die Bewilligung ist erloschen, wenn sie nicht innerhalb der Frist tatsächlich gebraucht
    wurde. `heute`: Monate seit der Bewilligung; `gebrauch`: Monat des tatsächlichen Gebrauchs, falls er
    schon stattfand. -/
def erloschen (heute verlaengert : Nat) (gebrauch : Option Nat) : Bool :=
  match gebrauch with
  | some m => decide (geltungMonate verlaengert < m)
  | none => decide (geltungMonate verlaengert < heute)

/-- Befund (§ 5 Abs 6): Auch bei beliebiger Verlängerung bleibt die Bewilligung höchstens 60 Monate offen. -/
theorem bewilligung_hoechstens_60_monate (v : Nat) : geltungMonate v ≤ 60 := by
  simp [geltungMonate]
  omega

/-- Befund (§ 5 Abs 6): Ohne Verlängerung und ohne Gebrauch ist die Bewilligung nach 36 Monaten (ab dem
    37. Monat) erloschen, vorher nicht. -/
theorem bewilligung_erlischt_nach_drei_jahren (h : Nat) :
    (erloschen h 0 none = true ↔ 36 < h) := by
  simp [erloschen, geltungMonate]

/-- Befund: Rechtzeitiger Gebrauch hält die Bewilligung am Leben, unabhängig davon, wie viel Zeit
    seither vergangen ist. -/
theorem gebrauch_haelt_bewilligung (h v m : Nat) (hm : m ≤ geltungMonate v) :
    erloschen h v (some m) = false := by
  simp [erloschen]
  omega

/-! ## Erhaltungspflicht (§ 4 Abs 1) -/

/-- § 4 Abs 1: Die Erhaltungspflicht besteht, soweit die Maßnahme einem bestehenden Baukonsens entspricht,
    für die Bedeutung erforderlich und der Ertragsfähigkeit oder Verwertbarkeit angemessen ist (alle drei
    Bedingungen zugleich, ein Wertungsparameter jeweils). -/
def erhaltungspflicht (baukonsens erforderlich angemessen : Bool) : Bool :=
  baukonsens && erforderlich && angemessen

/-- Befund (§ 4 Abs 1): Ist die Maßnahme der Ertragsfähigkeit nicht angemessen, besteht keine
    Erhaltungspflicht, egal wie bedeutend das Denkmal ist. -/
theorem keine_pflicht_ohne_angemessenheit (b e : Bool) :
    erhaltungspflicht b e false = false := by
  simp [erhaltungspflicht]

/-- Beispiele: Schutz auf Bescheid; Fenstertausch (Veränderung) ohne Bewilligung verboten, mit Bewilligung
    bewilligt, als Notmaßnahme (Sturmschaden, unbedingt notwendig) mit Anzeige; reine Instandhaltung ohne
    Einfluss auf den Bestand keine Bewilligung; ungeschützt: nichts. Zerstörung ohne Bewilligung verboten. -/
theorem beurteilung_beispiele :
    let s := status { bauernhaus with bescheid := .erhaltungImInteresse }
    let fenster : Massnahme := { beeinflusstBestand := true }
    beurteile s fenster false = .verboten ∧
    beurteile s fenster true = .bewilligt ∧
    beurteile s { fenster with gefahrInVerzug := true, unbedingtNotwendig := true } false
      = .notmassnahmeMitAnzeige ∧
    beurteile s { fenster with gefahrInVerzug := true } false = .verboten ∧
    beurteile s { beeinflusstBestand := false } false = .keineDenkmalBewilligung ∧
    beurteile (status bauernhaus) fenster false = .keineDenkmalBewilligung ∧
    beurteile s { fenster with nimmtBedeutung := true } false = .verboten ∧
    eingriff { fenster with nimmtBedeutung := true } = .zerstoerung ∧
    eingriff fenster = .veraenderung := by
  decide

/-- Beispiele: Fristen und Erhaltungspflicht. Mit 12 Monaten Verlängerung dauert die Bewilligung 48 Monate;
    nach 40 Monaten ohne Gebrauch ist sie ohne Verlängerung erloschen, mit Verlängerung nicht; Gebrauch im
    Monat 10 genügt. Die Erhaltungspflicht verlangt alle drei Bedingungen. -/
theorem frist_beispiele :
    geltungMonate 12 = 48 ∧ geltungMonate 100 = 60 ∧
    erloschen 40 0 none = true ∧ erloschen 40 12 none = false ∧ erloschen 100 0 (some 10) = false ∧
    erhaltungspflicht true true true = true ∧ erhaltungspflicht true false true = false ∧
    erhaltungspflicht false true true = false := by
  decide

/-! ## Offene Wertung: wirtschaftliche Unzumutbarkeit -/

/-- **Satz (Verhalten wie bisher):** Ist die Wertung entschieden, rechnet `bewilligbarW` wie die frühere Bool-Fassung (`ja` als
    `true`): Veränderung bei überwiegenden Gründen, Zerstörung zusätzlich mit einem der vier Gründe und Anhörung des Beirats. -/
theorem bewilligbarW_wie_bisher (e : Eingriff) (u : Bool) (z : Zerstoerungsgrund) (b : Bool)
    (h : z.wirtschaftlichUnzumutbar ≠ .offen) :
    bewilligbarW e u z b = Wertung.ofBool
      (match e with
       | .keiner => true
       | .veraenderung => u
       | .zerstoerung =>
         u && (z.technischAusgeschlossen || decide (z.wirtschaftlichUnzumutbar = .ja) || z.gefahrLeibLeben ||
           z.anderesInteresse) && b) := by
  cases e
  · rfl
  · rfl
  · unfold bewilligbarW Zerstoerungsgrund.liegtVorW
    cases hw : z.wirtschaftlichUnzumutbar <;> rw [hw] at h <;> try exact absurd rfl h
    all_goals
      cases u <;> cases b <;> cases z.technischAusgeschlossen <;> cases z.gefahrLeibLeben <;>
        cases z.anderesInteresse <;> simp [Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Die Gründe als Eingabe: `z'` verfeinert `z`, wenn es sich nur in der Wertung `wirtschaftlichUnzumutbar` unterscheidet und diese
    verfeinert; entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Zerstoerungsgrund :=
  ⟨fun z z' => ∃ w, z' = { z with wirtschaftlichUnzumutbar := w } ∧ Wertung.Verfeinert z.wirtschaftlichUnzumutbar w,
   fun z => z.wirtschaftlichUnzumutbar ≠ .offen⟩

/-- **Satz (Monotonie, Exaktheit und Vollständigkeit der Zerstörung, Schnittstelle):** Für die Zerstörung ist `bewilligbarW` monoton
    (Verfeinern der Wirtschaftlichkeit verfeinert das Ergebnis, Entschiedenes bleibt), exakt (ist das Ergebnis offen, gibt es zwei
    Verfeinerungen mit `ja` und `nein`) und vollständig (bei entschiedener Wirtschaftlichkeit nie offen). Der Beweis zerlegt die
    Funktion in die Tatsachen (`Exakt.ofBool_und`, `Exakt.ofBool_oder`) und die Wertung (`exakt_wertung`, `Exakt.zerlegt`). -/
theorem bewilligbarW_zerstoerung_monoton_exakt (u b : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun z : Zerstoerungsgrund => bewilligbarW .zerstoerung u z b) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun z : Zerstoerungsgrund => bewilligbarW .zerstoerung u z b) ∧
    Grundlagen.WertungSchnittstelle.Vollstaendig (fun z : Zerstoerungsgrund => bewilligbarW .zerstoerung u z b) := by
  have hfix : ∀ z z' : Zerstoerungsgrund, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert z z' →
      (fun c => Wertung.und (Wertung.ofBool (u && b))
        (Wertung.oder (Wertung.ofBool (z'.technischAusgeschlossen || z'.gefahrLeibLeben || z'.anderesInteresse)) c)) =
      (fun c => Wertung.und (Wertung.ofBool (u && b))
        (Wertung.oder (Wertung.ofBool (z.technischAusgeschlossen || z.gefahrLeibLeben || z.anderesInteresse)) c)) := by
    rintro z _ ⟨w, rfl, _⟩; rfl
  have hex : Grundlagen.WertungSchnittstelle.Exakt (fun z : Zerstoerungsgrund => bewilligbarW .zerstoerung u z b) :=
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (z : Zerstoerungsgrund) (c : Wertung) => Wertung.und (Wertung.ofBool (u && b))
        (Wertung.oder (Wertung.ofBool (z.technischAusgeschlossen || z.gefahrLeibLeben || z.anderesInteresse)) c))
      (r := fun (z : Zerstoerungsgrund) => z.wirtschaftlichUnzumutbar)
      (fun z => Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _
        (Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _ Grundlagen.WertungSchnittstelle.exakt_wertung))
      hfix (fun z c h => ⟨{ z with wirtschaftlichUnzumutbar := c }, ⟨c, rfl, h⟩, rfl⟩)
  refine ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (z : Zerstoerungsgrund) (c : Wertung) => Wertung.und (Wertung.ofBool (u && b))
        (Wertung.oder (Wertung.ofBool (z.technischAusgeschlossen || z.gefahrLeibLeben || z.anderesInteresse)) c))
      (r := fun (z : Zerstoerungsgrund) => z.wirtschaftlichUnzumutbar)
      (fun z c c' h => Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono (Wertung.verfeinert_refl _) h))
      hfix (by rintro z _ ⟨w, rfl, hw⟩; exact hw),
    hex,
    Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
      (by rintro z _ hz ⟨w, rfl, hw⟩; rw [← Wertung.gleich_wenn_bestimmt hw hz]) hex⟩

/-- **Beispiel (offene Wertung, AP 209c):** Bei der Voreinstellung (Wirtschaftlichkeit offen) ist die Zerstörung ohne feststehenden
    Grund offen, die Veränderung davon unabhängig bewilligbar. Mit `ja` liegt Z 2 vor, mit `nein` nicht. Ein anderer Grund
    (hier Z 1) schlägt die offene Wirtschaftlichkeit (`ja`); ohne Beirat oder ohne überwiegende Gründe ist die Zerstörung
    feststehend nicht bewilligbar (`nein`), auch bei offener Wirtschaftlichkeit. -/
theorem bewilligbar_offen_beispiele :
    ({} : Zerstoerungsgrund).wirtschaftlichUnzumutbar = .offen ∧
    bewilligbarW .zerstoerung true {} true = .offen ∧
    bewilligbarW .zerstoerung true { wirtschaftlichUnzumutbar := .ja } true = .ja ∧
    bewilligbarW .zerstoerung true { wirtschaftlichUnzumutbar := .nein } true = .nein ∧
    bewilligbarW .zerstoerung true { technischAusgeschlossen := true } true = .ja ∧
    bewilligbarW .zerstoerung true { gefahrLeibLeben := true } true = .ja ∧
    bewilligbarW .zerstoerung true { anderesInteresse := true } true = .ja ∧
    bewilligbarW .zerstoerung true {} false = .nein ∧
    bewilligbarW .zerstoerung false {} true = .nein ∧
    bewilligbarW .veraenderung true {} true = .ja ∧
    bewilligbarW .veraenderung false {} true = .nein ∧
    bewilligbarW .keiner false {} false = .ja := by
  decide

end AustrianLawLean.DMSG.Veraenderung
