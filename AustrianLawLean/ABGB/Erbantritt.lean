/-!
# Erbantrittserklärung und Einantwortung (§§ 797 bis 805 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ABGB § 797 (`NOR40173007`), § 798
(`NOR40173008`), § 799 (`NOR40173010`), § 800 (`NOR40173011`), § 801 (`NOR40173012`), § 802
(`NOR40173013`), § 803 (`NOR40173014`), § 804 (`NOR40173015`), § 805 (`NOR40173016`).

Zitate:
* **§ 797 Abs 1 ABGB:** „Niemand darf eine Erbschaft eigenmächtig in Besitz nehmen. Der Erwerb einer
  Erbschaft erfolgt in der Regel nach Durchführung des Verlassenschaftsverfahrens durch die
  Einantwortung der Verlassenschaft, das ist die Übergabe in den rechtlichen Besitz der Erben.“
* **§ 798 ABGB:** „Überlässt das Gericht eine überschuldete Verlassenschaft an Zahlungs statt, so
  bildet der Überlassungsbeschluss den Titel zum Erwerb. Das Gleiche gilt für die gerichtlich erteilte
  Ermächtigung, Verlassenschaftsvermögen zu übernehmen.“
* **§ 799 ABGB:** „Wer eine Erbschaft erwerben will, muss dem Gericht den Rechtstitel (Erbvertrag,
  letztwillige Verfügung oder Gesetz) nachweisen und ausdrücklich erklären, die Erbschaft
  anzutreten.“
* **§ 800 ABGB:** „Die Erbantrittserklärung kann unbedingt oder bedingt, also unter dem Vorbehalt der
  Errichtung eines Inventars, abgegeben werden.“
* **§ 801 ABGB:** „Die unbedingte Erbantrittserklärung bewirkt, dass der Erbe persönlich allen
  Gläubigern des Verstorbenen für ihre Forderungen und allen Vermächtnisnehmern für ihre Vermächtnisse
  haftet, selbst wenn die Verlassenschaft zur Deckung dieser Lasten nicht hinreicht.“
* **§ 802 ABGB:** „Wird die Erbschaft mit Vorbehalt des Inventars angetreten, so hat das Gericht auf
  Kosten der Verlassenschaft ein Inventar zu errichten. Ein solcher Erbe haftet den Gläubigern und
  Vermächtnisnehmern nur so weit, als die Verlassenschaft für ihre und auch seine eigenen Forderungen,
  das Erbrecht ausgenommen, hinreicht.“
* **§ 803 Abs 1 ABGB:** „Letztwillige Anordnungen, wonach der Erbe die Erbschaft nur unbedingt antreten
  darf oder bei Abgabe einer bedingten Erbantrittserklärung oder bei Antragstellung auf
  Inventarisierung der Verlassenschaft verliert, sind ungültig und gelten als nicht beigesetzt.“
* **§ 803 Abs 2 ABGB:** „Auf das Recht, eine Erbschaft bedingt oder unbedingt anzutreten, sie
  auszuschlagen oder die Errichtung eines Inventars zu verlangen, kann im Voraus nicht verzichtet
  werden.“
* **§ 804 ABGB:** „Auch ein Pflichtteilsberechtigter kann die Errichtung des Inventars beantragen.“
* **§ 805 ABGB:** „Der Erbe kann die Erbschaft auch ausschlagen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ABGB §800" --gericht Justiz` am 4. Dezember 2026.
* **OGH RS0025116** (`ECLI:AT:OGH0002:1994:RS0025116`): „Die Erbsentschlagung bewirkt, dass die
  Erbschaft dem Ausschlagenden als nicht angefallen gilt, sodass anzunehmen ist, das Recht sei schon
  mit dem Tod des Erblassers den Nachberufenen angefallen.“ Im Modell: `Entscheidung.ausschlagen`
  lässt den Anteil an die Nachberufenen fallen (`ausschlagung_laesst_anteil_nachberufenen`).

## Befunde

* **Bedingt haftet nie mehr als unbedingt (`bedingt_haftet_nie_mehr`):** Bei überschuldeter
  Verlassenschaft zahlt der bedingt antretende Erbe höchstens, was der Nachlass hergibt, der unbedingt
  antretende die ganze Forderung aus dem eigenen Vermögen (`ueberschuldet_bedingt_vs_unbedingt`). Ist
  die Verlassenschaft werthaltig, macht die Art der Erklärung keinen Unterschied
  (`werthaltig_kein_unterschied`).
* **Die Klausel „nur unbedingt“ wirkt nicht (`klausel_unerheblich`):** Der Erblasser kann den Erben
  nicht an eine Art der Erbantrittserklärung binden (§ 803 Abs 1); der Erbteil bleibt gleich.
* **Keine Eigenmacht (`eigenmaechtig_kein_erwerb`):** Wer den Nachlass ohne Einantwortung oder
  anderen gerichtlichen Titel in Besitz nimmt, erwirbt nichts (§ 797 Abs 1); Titel sind Einantwortung
  und Beschluss nach § 798.
* **Antritt braucht beides (`antritt_braucht_titel_und_erklaerung`):** Nachweis des Rechtstitels und
  ausdrückliche Erklärung (§ 799).

**Annahmen:** „Haftung“ ist der Betrag, den der Erbe über die Verlassenschaft hinaus aus eigenem
Vermögen zu zahlen hat, in Cent; sie bezieht sich auf die Summe aller Nachlassverbindlichkeiten
(Gläubiger und Vermächtnisnehmer). Aufteilung unter mehrere Erben und Rangfolge der Gläubiger sind
nicht modelliert.

## Nicht modelliert

* § 802 letzter Halbsatz (eigene Forderungen des Erben gegen die Verlassenschaft), Inventarisierung
  im Einzelnen (siehe `AussStrG/Verlassenschaftsverfahren`), Nacherbschaft, Erbschaftserwerb von
  Todes wegen vor Einantwortung (Anfall, §§ 536 ff), Frist zur Erklärung (AußStrG § 157).
* Die Beschränkung der Haftung nach Einantwortung durch Trennung der Vermögen (§ 812 ABGB).
* Erbschaftsklage, Erbunwürdigkeit (siehe `Erbunwuerdigkeit`), Pflichtteil (siehe `Erbrecht`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Erbantritt

/-- Art der Erbantrittserklärung (§ 800 ABGB). -/
inductive Art where
  /-- Unbedingt (§ 801). -/
  | unbedingt
  /-- Bedingt, unter dem Vorbehalt der Errichtung eines Inventars (§ 802). -/
  | bedingt
  deriving DecidableEq, Repr

/-- Entscheidung eines Berufenen (§§ 799, 805). -/
inductive Entscheidung where
  /-- Antreten, mit der angegebenen Art. -/
  | antreten (art : Art)
  /-- Ausschlagen (§ 805). -/
  | ausschlagen
  /-- Noch keine Erklärung abgegeben. -/
  | keineErklaerung
  deriving DecidableEq, Repr

/-- Titel zum Erwerb der Erbschaft (§§ 797, 798). -/
inductive Titel where
  /-- Einantwortung (§ 797 Abs 1). -/
  | einantwortung
  /-- Überlassung an Zahlungs statt oder Ermächtigung zur Übernahme (§ 798). -/
  | gerichtlicherBeschluss
  deriving DecidableEq, Repr

/-- § 797 Abs 1 ABGB: Erwirbt jemand die Erbschaft? Nur mit einem Titel; eigenmächtige Inbesitznahme
    allein genügt nie. -/
def erwirbt (titel : Option Titel) (_eigenmaechtigInBesitz : Bool) : Bool :=
  titel.isSome

/-- § 799 ABGB: Gültige Erbantrittserklärung: Rechtstitel (Erbvertrag, letztwillige Verfügung oder
    Gesetz) nachgewiesen und ausdrücklich erklärt. -/
def antrittWirksam (titelNachgewiesen ausdruecklichErklaert : Bool) : Bool :=
  titelNachgewiesen && ausdruecklichErklaert

/-- §§ 801, 802 ABGB: Betrag in Cent, den der Erbe aus eigenem Vermögen zahlen muss. Unbedingt: alle
    Nachlassverbindlichkeiten, soweit der Nachlass nicht reicht. Bedingt: nur soweit die
    Verlassenschaft reicht, also nie aus eigenem Vermögen. -/
def eigenesVermoegen (art : Art) (nachlassAktiven verbindlichkeiten : Nat) : Nat :=
  match art with
  | .unbedingt => verbindlichkeiten - nachlassAktiven
  | .bedingt => 0

/-- §§ 801, 802 ABGB: Gesamtleistung an die Gläubiger und Vermächtnisnehmer in Cent. -/
def gezahlt (art : Art) (nachlassAktiven verbindlichkeiten : Nat) : Nat :=
  match art with
  | .unbedingt => verbindlichkeiten
  | .bedingt => min verbindlichkeiten nachlassAktiven

/-- § 803 Abs 1 ABGB: Die letztwillige Anordnung, nur unbedingt anzutreten oder bei bedingter
    Erklärung das Erbe zu verlieren, gilt als nicht beigesetzt; der Erbteil (Cent) bleibt. Der
    Parameter `klausel` ist, ob die Anordnung im Testament steht. -/
def erbteilBeiKlausel (_klausel : Bool) (_art : Art) (erbteilCent : Nat) : Nat := erbteilCent

/-- § 804 ABGB mit AußStrG § 165 Abs 1 Z 6: Wer kann die Errichtung des Inventars beantragen? -/
def kannInventarBeantragen (erbe pflichtteilsberechtigter : Bool) : Bool :=
  erbe || pflichtteilsberechtigter

/-- § 805 mit RS0025116: Anteil (Cent) beim Berufenen und Anteil (Cent), der den Nachberufenen
    zusteht, in dieser Reihenfolge. Die Ausschlagung lässt den Anteil beim Ausschlagenden nicht
    entstehen, er fällt den Nachberufenen an. -/
def anteilAmEnde (e : Entscheidung) (anteilCent : Nat) : Nat × Nat :=
  match e with
  | .ausschlagen => (0, anteilCent)
  | _ => (anteilCent, 0)

/-! ## Sätze -/

/-- § 797 Abs 1: Eigenmächtige Inbesitznahme ohne Titel begründet keinen Erwerb. -/
theorem eigenmaechtig_kein_erwerb (b : Bool) : erwirbt none b = false := rfl

/-- Mit Titel (§§ 797, 798) erwirbt der Erbe, gleichgültig ob er eigenmächtig Besitz ergriffen hat. -/
theorem mit_titel_erwerb (t : Titel) (b : Bool) : erwirbt (some t) b = true := rfl

/-- § 799: Der Antritt braucht den Nachweis des Titels und die ausdrückliche Erklärung. -/
theorem antritt_braucht_titel_und_erklaerung (a b : Bool) :
    antrittWirksam a b = true ↔ a = true ∧ b = true := by
  simp [antrittWirksam]

/-- §§ 801, 802: Bedingt zahlt der Erbe nie mehr als unbedingt. -/
theorem bedingt_haftet_nie_mehr (n v : Nat) : gezahlt .bedingt n v ≤ gezahlt .unbedingt n v := by
  simp only [gezahlt]
  exact Nat.min_le_left _ _

/-- Beim unbedingt antretenden Erben decken der Nachlass (soweit er reicht) und das eigene Vermögen
    zusammen die Forderung ganz (§ 801). -/
theorem unbedingt_deckt_ganz (n v : Nat) :
    min v n + eigenesVermoegen .unbedingt n v = gezahlt .unbedingt n v := by
  simp only [eigenesVermoegen, gezahlt]
  omega

/-- Überschuldet (Verbindlichkeiten 80 000 Euro, Aktiven 50 000 Euro): bedingt kein eigenes
    Vermögen und 50 000 Euro an die Gläubiger; unbedingt 30 000 Euro aus eigener Tasche. -/
theorem ueberschuldet_bedingt_vs_unbedingt :
    eigenesVermoegen .bedingt 5000000 8000000 = 0 ∧
    gezahlt .bedingt 5000000 8000000 = 5000000 ∧
    eigenesVermoegen .unbedingt 5000000 8000000 = 3000000 ∧
    gezahlt .unbedingt 5000000 8000000 = 8000000 := by
  decide

/-- Werthaltig (Verbindlichkeiten 20 000 Euro, Aktiven 50 000 Euro): kein Unterschied. -/
theorem werthaltig_kein_unterschied :
    gezahlt .bedingt 5000000 2000000 = gezahlt .unbedingt 5000000 2000000 ∧
    eigenesVermoegen .unbedingt 5000000 2000000 = 0 := by
  decide

/-- § 803 Abs 1: Die Klausel ändert den Erbteil nicht. -/
theorem klausel_unerheblich (b : Bool) (a : Art) (e : Nat) : erbteilBeiKlausel b a e = e := rfl

/-- § 804: Auch der Pflichtteilsberechtigte kann das Inventar beantragen. -/
theorem pflichtteilsberechtigter_kann_inventar :
    kannInventarBeantragen false true = true ∧ kannInventarBeantragen true false = true ∧
    kannInventarBeantragen false false = false := by
  decide

/-- RS0025116: Die Ausschlagung lässt den Anteil beim Ausschlagenden nicht entstehen. -/
theorem ausschlagung_laesst_anteil_nachberufenen (a : Nat) :
    anteilAmEnde .ausschlagen a = (0, a) ∧ anteilAmEnde (.antreten .bedingt) a = (a, 0) ∧
    anteilAmEnde .keineErklaerung a = (a, 0) := by
  simp [anteilAmEnde]

end AustrianLawLean.ABGB.Erbantritt
