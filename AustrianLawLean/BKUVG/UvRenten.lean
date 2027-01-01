import AustrianLawLean.ASVG.Gesamtrente210
import AustrianLawLean.ASVG.Rentenanfall204
import AustrianLawLean.BKUVG.UvAllgemein
import AustrianLawLean.BKUVG.Versehrtenrente

/-!
# B-KUVG Unfallversicherung: Anfall, Ruhen, vorläufige Rente, Gesamtrente, Versehrtengeld, Witwenbeihilfe (§§ 102, 106 bis 110)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 102 (`NOR12095588`), § 106 (`NOR12095592`), § 107 (`NOR12095593`), § 108 (`NOR40021532`), § 109 (`NOR12095595`), § 110 (`NOR12095596`).

Zitate:
* **§ 102:** „Die Versehrtenrente fällt mit dem Tag nach dem Wegfall der durch den Dienstunfall oder die Berufskrankheit verursachten Arbeitsunfähigkeit, spätestens nach Ablauf des dritten Monates nach dem Eintritt des Versicherungsfalles an.“
* **§ 106 Satz 1:** „so ruht während dieser Zeit die auf Grund dieses Versicherungsfalles gebührende Versehrtenrente einschließlich allfälliger Kinderzuschüsse.“
* **§ 108 Abs 5 Satz 2:** „wenn er zum Zeitpunkt der Feststellung der Gesamtrente zu einer Erhöhung der Gesamtminderung der Erwerbsfähigkeit um mindestens 5% geführt hat.“
* **§ 109 Abs 2 Satz 1:** „Das tägliche Versehrtengeld beträgt den 60. Teil der Bemessungsgrundlage.“
* **§ 110 Abs 1:** „so ist ihr (ihm) als einmalige Witwen(Witwer)beihilfe das Sechsfache der Bemessungsgrundlage zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz, Rechtssätze) abgefragt zu § 108 (4 Treffer) und § 110 (keine); §§ 102, 106, 107 und 109 nicht mit der richtigen Normbezeichnung abgefragt; VwGH nicht abgefragt.
Gelesen sind die Rechtssatztexte, nicht die Entscheidungen.
* OGH RS0084362 (ECLI:AT:OGH0002:1993:RS0084362): »Versäumt der Versicherungsträger die Zweijahresfrist zur Bildung einer Gesamtrente, so überdauern die gesonderten Rentenleistungen als Dauerrenten den Zweijahreszeitraum; die Bildung einer Gesamtrente ist dann gemäß § 94 B-KUVG (§ 183 ASVG) nur mehr bei einer Änderung der Verhältnisse zulässig.«
  Gerechnet als `nachFristBildbar`.
* OGH RS0115821 (ECLI:AT:OGH0002:2001:RS0115821): »Dennoch setzt § 108 Abs 1 B-KUVG eine durch die neuerliche Schädigung verursachte Minderung der Erwerbsfähigkeit voraus.« Eingabe `neueSchaedigungMindert`.
* OGH RS0084343 (ECLI:AT:OGH0002:1989:RS0084343): eine Gesamtrente ist nur zu bilden, wenn sie Gegenstand des Verfahrens war (Verfahrensrecht, nicht gerechnet). RS0084366: Fehlt der Ausspruch des Trägers, entscheidet das Gericht trotzdem.

## Befunde

* **Die Versehrtenrente fällt spätestens nach Ablauf des dritten Monats an (`bkuvg_102_spaetestens`).**
* **Während Anstaltspflege aus der Unfallversicherung ruht die Rente, soweit sie nicht schon vorher gebührte (`bkuvg_106_ruhen`).**
* **Ab zwei Versicherungsfällen mit zusammen 20 v. H. (50 v. H. bei einer Berufskrankheit im Einzelfall) ist eine Gesamtrente zu bilden (`bkuvg_108_schwelle`).**
* **Das Versehrtengeld ist höchstens für das erste Jahr möglich und beträgt ein Sechzigstel der Bemessungsgrundlage je Tag (`bkuvg_109_hoehe`).**

## Annahmen und Lesarten

* Der Personenkreis sind die nach diesem Gesetz Unfallversicherten; für § 1 Abs 1 Z 25 bis 37 antworten die Funktionen `offen` oder `none` (§ 117).
* Geld in Cent je Monat; `versehrtengeld` rundet nicht und gibt beide Lesarten.
* § 102 „nach Ablauf des dritten Monates“: offen zwischen dem Ende der Dreimonatsfrist ab dem Versicherungsfall und dem Ende des dritten Kalendermonats nach dessen Monat.
* § 108 Abs 4: Der Ersatzanspruch zwischen Trägern ist nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 10008215/p108/abs4/satz1: Ersatzanspruch zwischen Versicherungsträgern, ohne Folge für die versicherte Person.
* @nicht-modelliert 10008215/p108/abs4/satz2: Höhe dieses Ersatzanspruchs nach § 184 Abs 4 und 5 ASVG, ohne Folge für die versicherte Person.
* @nicht-modelliert 10008215/p108/abs2/satz2: Zuständigkeit bei mehreren Trägern der Unfallversicherung; ändert die Höhe nicht.
* @nicht-modelliert 10008215/p108/abs2/satz3: Der zuständige Träger erbringt auch die übrigen Leistungen; Zuständigkeitsregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 102, 106 bis 110 B-KUVG, OGH RS0084362, RS0115821 | `bkuvg_102_spaetestens`, `bkuvg_106_ruhen`, `bkuvg_107_vorlaeufig`, `bkuvg_108_schwelle`, `bkuvg_108_zwischen`, `bkuvg_109_hoehe`, `bkuvg_110_sechsfach`

namespace AustrianLawLean.BKUVG.UvRenten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.BKUVG.Pflichtversicherung (Nr)
open AustrianLawLean.BKUVG.UvAllgemein (regime fuerDiesesGesetz)

/-! ## Anfall (§ 102) -/

/-- Die Arbeitsunfähigkeit durch den Versicherungsfall. -/
inductive Arbeitsunfaehigkeit where
  /-- Es gab keine. -/
  | keine
  /-- Sie dauert noch an. -/
  | dauert
  /-- Sie ist weggefallen; letzter Tag der Arbeitsunfähigkeit. -/
  | endete (letzterTag : Datum)
  deriving DecidableEq, Repr

/-- „spätestens nach Ablauf des dritten Monates“: offen zwischen den beiden Zählweisen (Tag nach der Dreimonatsfrist ab dem Versicherungsfall; Erster des vierten Monats). -/
def spaetesterAnfall (versFall : Datum) : Ende :=
  Ende.aus (Datum.toTag (Datum.plusMonate versFall 3) + 1) (Datum.toTag (Datum.plusMonate ⟨versFall.jahr, versFall.monat, 1⟩ 4))

/-- § 102: Anfallstag (als Tageszahl, `Datum.toTag`) der Versehrtenrente: der Tag nach dem Wegfall der Arbeitsunfähigkeit, spätestens nach Ablauf des dritten Monats. `none`, wenn es keine
    Arbeitsunfähigkeit gab (der Text regelt den Fall nicht) oder das ASVG gilt.
    @key p102/t1 -/
def anfall (nr : Nr) (versFall : Datum) (au : Arbeitsunfaehigkeit) : Option Ende :=
  if regime nr ≠ .dieses then none
  else match au with
    | .keine => none
    | .dauert => some (spaetesterAnfall versFall)
    | .endete d =>
      let s := spaetesterAnfall versFall
      some (Ende.aus (min (Datum.toTag d + 1) s.frueh) (min (Datum.toTag d + 1) s.spaet))

/-- Befund: Endet die Arbeitsunfähigkeit früh, fällt die Rente am Tag danach an, sonst spätestens nach drei Monaten (hier beide Zählweisen). -/
theorem bkuvg_102_spaetestens :
    anfall (.z 1) ⟨2027, 1, 15⟩ (.endete ⟨2027, 2, 10⟩) = some (.am (Datum.toTag ⟨2027, 2, 11⟩)) ∧
    anfall (.z 1) ⟨2027, 1, 15⟩ (.endete ⟨2027, 9, 1⟩) = some (.offen (Datum.toTag ⟨2027, 4, 16⟩) (Datum.toTag ⟨2027, 5, 1⟩)) ∧
    anfall (.z 1) ⟨2027, 1, 15⟩ .dauert = some (.offen (Datum.toTag ⟨2027, 4, 16⟩) (Datum.toTag ⟨2027, 5, 1⟩)) ∧
    anfall (.z 1) ⟨2027, 1, 15⟩ (.endete ⟨2027, 4, 20⟩) = some (.offen (Datum.toTag ⟨2027, 4, 16⟩) (Datum.toTag ⟨2027, 4, 21⟩)) ∧
    anfall (.z 1) ⟨2027, 1, 15⟩ .keine = none ∧ anfall (.z 25) ⟨2027, 1, 15⟩ .dauert = none := by decide +kernel

/-! ## Ruhen bei Anstaltspflege (§ 106) -/

/-- § 106: Der ruhende Teil (Cent) der Versehrtenrente samt Kinderzuschüssen während Anstaltspflege aus der Unfallversicherung wegen der Folgen dieses Versicherungsfalles;
    `vorher`: die Rente unmittelbar vor der Pflege oder vor Beginn der Dienstunfähigkeit. `none`, wenn keine solche Pflege besteht (§ 106 ordnet dann kein Ruhen an) oder das ASVG gilt.
    @key p106/t1/satz1 @key p106/t1/satz2 -/
def ruhenderTeil (nr : Nr) (tag : Datum) (anstaltspflegeAusUnfallversicherung : Bool) (rente vorher : Nat) : Option Nat :=
  if regime nr ≠ .dieses then none
  else ASVG.Rentenanfall204.ruht tag anstaltspflegeAusUnfallversicherung rente vorher

/-- Befund: Was vorher gebührte, ruht nicht; der Mehrbetrag ruht. -/
theorem bkuvg_106_ruhen :
    ruhenderTeil (.z 1) ⟨2027, 1, 1⟩ true 90000 60000 = some 30000 ∧ ruhenderTeil (.z 1) ⟨2027, 1, 1⟩ true 90000 100000 = some 0 ∧
    ruhenderTeil (.z 1) ⟨2027, 1, 1⟩ false 90000 60000 = none ∧ ruhenderTeil (.z 25) ⟨2027, 1, 1⟩ true 90000 60000 = none := by decide

/-! ## Vorläufige Rente und Gesamtvergütung (§ 107) -/

/-- § 107 Abs 1 Satz 1: Muss während der ersten zwei Jahre eine vorläufige Rente gewährt werden? `rentenanspruch`: Die Versehrtenrente gebührt dem Grunde nach (§ 101).
    @key p107/abs1/satz1 -/
def vorlaeufigPflicht (nr : Nr) (versFall tag : Datum) (rentenanspruch nichtAbsehbar : Wertung) : Wertung :=
  fuerDiesesGesetz nr (ASVG.Rentenanfall204.vorlaeufigPflicht versFall tag rentenanspruch nichtAbsehbar)

/-- § 107 Abs 1 Satz 2: Bis zum Ablauf der zwei Jahre ist die Rente als Dauerrente festzustellen; am zweiten Jahrestag selbst offen.
    @key p107/abs1/satz2 -/
def dauerrenteFaellig (versFall tag : Datum) : Wertung := ASVG.Rentenaenderung183.nachJahrestag versFall 2 tag

/-- § 107 Abs 2 Satz 1: Gesamtvergütung („kann“), wenn nur eine vorläufige Rente zu erwarten ist.
    @key p107/abs2/satz1 -/
def gesamtverguetung (nr : Nr) (nurVorlaeufigZuErwarten : Wertung) : ASVG.Rentenanfall204.Befugnis :=
  if regime nr = .dieses then ASVG.Rentenanfall204.gesamtverguetung nurVorlaeufigZuErwarten else .offen

/-- § 107 Abs 2 Satz 2: Ab wann gebührt nach Ablauf des abgefundenen Zeitraums (`ende`) die Rente (Fristrechnung wie `ASVG.Rentenanfall204.renteNachVerguetung`).
    @key p107/abs2/satz2 -/
def renteNachVerguetung (r : Fristende.Regel) (k : Fristende.Fristkalender) (ende antrag : Datum) (voraussetzungen101 : Wertung) : Option Datum :=
  ASVG.Rentenanfall204.renteNachVerguetung r k ende antrag voraussetzungen101

/-- Befund: Zwischen dem Versicherungsfall und dem zweiten Jahrestag ist bei nicht absehbarer Entwicklung die vorläufige Rente Pflicht. -/
theorem bkuvg_107_vorlaeufig :
    vorlaeufigPflicht (.z 1) ⟨2027, 1, 10⟩ ⟨2028, 1, 1⟩ ja ja = ja ∧ vorlaeufigPflicht (.z 1) ⟨2027, 1, 10⟩ ⟨2028, 1, 1⟩ ja nein = nein ∧
    vorlaeufigPflicht (.z 25) ⟨2027, 1, 10⟩ ⟨2028, 1, 1⟩ ja ja = offen ∧
    dauerrenteFaellig ⟨2027, 1, 10⟩ ⟨2029, 1, 9⟩ = nein ∧ dauerrenteFaellig ⟨2027, 1, 10⟩ ⟨2029, 1, 11⟩ = ja ∧
    gesamtverguetung (.z 1) ja = .kann ∧ gesamtverguetung (.z 25) ja = .offen ∧
    renteNachVerguetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2024, 6, 3⟩ ⟨2026, 6, 3⟩ ja = some ⟨2024, 6, 4⟩ ∧
    renteNachVerguetung Fristende.Regel.zivilrecht Fristende.kalender2026 ⟨2024, 6, 3⟩ ⟨2026, 6, 4⟩ ja = some ⟨2026, 6, 4⟩ := by decide +kernel

/-! ## Gesamtrente (§ 108) -/

/-- § 108 Abs 1 Satz 1: Ist eine Gesamtrente festzustellen? `anzahlFaelle`: Versicherungsfälle nach diesem Gesetz (ohne §§ 148c bis 148e BSVG); `gesamtminderung` in v. H.; `mitBerufskrankheit92Abs3`:
    erhöht die Schwelle auf 50 v. H.; `neueSchaedigungMindert`: Die neuerliche Schädigung hat selbst die Erwerbsfähigkeit gemindert (RS0115821).
    @key p108/abs1/satz1 -/
def gesamtrenteFestzustellen (nr : Nr) (anzahlFaelle gesamtminderung : Nat) (mitBerufskrankheit92Abs3 neueSchaedigungMindert : Bool) : Wertung :=
  fuerDiesesGesetz nr (ofBool (decide (2 ≤ anzahlFaelle) && neueSchaedigungMindert &&
    decide (BKUVG.Versehrtenrente.schwelle mitBerufskrankheit92Abs3 ≤ gesamtminderung)))

/-- § 108 Abs 1 Satz 1: Spätestens vom Beginn des dritten Jahres nach dem letzten Versicherungsfall (Tageszahlen, offen zwischen Jahrestag und Folgetag). -/
def spaetestensAb (letzterFall : Datum) : Nat × Nat := ASVG.Gesamtrente210.beginnDrittesJahr letzterFall

/-- § 108 Abs 1 Satz 2: Die Gesamtrente (Cent je Monat), gekürzt um den Betrag, der der Minderung der abgefundenen Rente entspricht.
    @key p108/abs1/satz2 -/
def gekuerzteGesamtrente (bgl gesamtminderung abgefunden : Nat) : Nat :=
  BKUVG.Versehrtenrente.teilrente bgl gesamtminderung - BKUVG.Versehrtenrente.teilrente bgl abgefunden

/-- RS0084362: Ist die Zweijahresfrist zur Bildung versäumt, ist die Gesamtrente nur noch bei einer Änderung der Verhältnisse zu bilden (Rechtsprechung, nicht Wortlaut). -/
def nachFristBildbar (nr : Nr) (fristVersaeumt aenderung : Wertung) : Wertung :=
  fuerDiesesGesetz nr (ASVG.Gesamtrente210.bildungNachFrist fristVersaeumt aenderung)

/-- § 108 Abs 2 Satz 1: die höchste der in Betracht kommenden Bemessungsgrundlagen.
    @key p108/abs2/satz1 -/
def bemessungsgrundlage (bgl : List Nat) : Option Nat := ASVG.Gesamtrente210.bemessungsgrundlage bgl

/-- Befund: Zwei Fälle mit zusammen 20 v. H. genügen, mit einer Berufskrankheit im Einzelfall 50; die abgefundene Minderung wird abgezogen. -/
theorem bkuvg_108_schwelle :
    gesamtrenteFestzustellen (.z 1) 2 20 false true = ja ∧ gesamtrenteFestzustellen (.z 1) 2 19 false true = nein ∧
    gesamtrenteFestzustellen (.z 1) 1 60 false true = nein ∧ gesamtrenteFestzustellen (.z 1) 2 49 true true = nein ∧
    gesamtrenteFestzustellen (.z 1) 2 50 true true = ja ∧ gesamtrenteFestzustellen (.z 1) 2 50 false false = nein ∧
    gesamtrenteFestzustellen (.z 25) 2 50 false true = offen ∧
    spaetestensAb ⟨2027, 1, 10⟩ = (Datum.toTag ⟨2029, 1, 10⟩, Datum.toTag ⟨2029, 1, 11⟩) ∧
    nachFristBildbar (.z 1) ja nein = nein ∧ nachFristBildbar (.z 1) ja ja = ja ∧ nachFristBildbar (.z 1) nein nein = ja ∧
    nachFristBildbar (.z 25) nein nein = offen ∧
    gekuerzteGesamtrente 300000 40 25 = 30000 ∧ gekuerzteGesamtrente 300000 20 25 = 0 ∧
    bemessungsgrundlage [200000, 350000, 300000] = some 350000 ∧ bemessungsgrundlage [] = none := by decide

/-- Andere Schädigungen des § 108 Abs 3 lit a bis g. -/
inductive Schaedigung where
  | asvgUnfall
  | bsvgUnfall
  | kovgHvgOpferfuersorge
  | verbrechensopfer
  | strafvollzug
  | impfschaden
  | landesUnfallfuersorge
  deriving DecidableEq, Repr

/-- § 108 Abs 3: Wird das rentenbegründende Ausmaß erst mit einer anderen Schädigung erreicht, sind die Fälle nach diesem Gesetz auf Antrag gesondert zu entschädigen. `ohne`, `mit`: Gesamtminderung
    ohne und mit den anderen; `dauerrente`: Es geht um die erstmalige Feststellung einer Dauer- oder Gesamtrente.
    @key p108/abs3/satz1 @key p108/abs3/lita @key p108/abs3/litb @key p108/abs3/litc @key p108/abs3/litd @key p108/abs3/lite
    @key p108/abs3/litf @key p108/abs3/litg @key p108/abs3/s1 -/
def gesondert (nr : Nr) (andere : List Schaedigung) (ohne mit_ : Nat) (mitBerufskrankheit92Abs3 antrag dauerrente : Bool) : Wertung :=
  let grenze := BKUVG.Versehrtenrente.schwelle mitBerufskrankheit92Abs3
  fuerDiesesGesetz nr (ofBool (dauerrente && !andere.isEmpty && decide (ohne < grenze) && decide (grenze ≤ mit_) && antrag))

/-- Wie der letzte Versicherungsfall bis zur Gesamtrente entschädigt wird. -/
inductive Zwischen where
  /-- Gesondert, solange er allein das rentenbegründende Ausmaß hat. -/
  | gesondertLaufend
  /-- Rückwirkend (Bedachtnahme auf § 102). -/
  | rueckwirkend
  /-- Abs 5 ordnet nichts an. -/
  | keine
  deriving DecidableEq, Repr

/-- § 108 Abs 5: `letzterAllein` Minderung durch den letzten Fall allein, `ohne`, `mit`: Gesamtminderung ohne und mit ihm. `vorangegangeneSchaedigung`: eine Schädigung nach Abs 3 ging voran (dann gilt Abs 5
    auch bei nur einem Versicherungsfall). `anzahlFaelle`: Versicherungsfälle nach diesem Gesetz.
    @key p108/abs5/satz1 @key p108/abs5/satz2 @key p108/abs5/satz3 -/
def zwischenEntschaedigung (anzahlFaelle : Nat) (vorangegangeneSchaedigung : Bool) (letzterAllein ohne mit_ : Nat) (berufskrankheit92Abs3 : Bool) : Zwischen :=
  if !(decide (2 ≤ anzahlFaelle) || vorangegangeneSchaedigung) then .keine
  else if BKUVG.Versehrtenrente.schwelle berufskrankheit92Abs3 ≤ letzterAllein then .gesondertLaufend
  else if ohne + 5 ≤ mit_ then .rueckwirkend else .keine

/-- Befund: Rentenbegründend allein: laufend; sonst rückwirkend, wenn die Gesamtminderung um mindestens 5 Punkte steigt. Auch ein einzelner Fall nach einer anderen Schädigung. -/
theorem bkuvg_108_zwischen :
    zwischenEntschaedigung 2 false 20 30 45 false = .gesondertLaufend ∧ zwischenEntschaedigung 2 false 19 30 35 false = .rueckwirkend ∧
    zwischenEntschaedigung 2 false 10 30 34 false = .keine ∧ zwischenEntschaedigung 1 false 20 30 45 false = .keine ∧
    zwischenEntschaedigung 1 true 20 30 45 false = .gesondertLaufend ∧ zwischenEntschaedigung 2 false 20 30 45 true = .rueckwirkend ∧
    gesondert (.z 1) [.asvgUnfall] 15 25 false true true = ja ∧ gesondert (.z 1) [.asvgUnfall] 20 30 false true true = nein ∧
    gesondert (.z 1) [.bsvgUnfall] 15 19 false true true = nein ∧ gesondert (.z 1) [] 15 25 false true true = nein ∧
    gesondert (.z 1) [.impfschaden] 15 25 false false true = nein ∧ gesondert (.z 1) [.impfschaden] 15 25 false true false = nein ∧
    gesondert (.z 1) [.strafvollzug] 15 49 true true true = nein ∧ gesondert (.z 1) [.landesUnfallfuersorge] 15 50 true true true = ja ∧
    gesondert (.z 25) [.asvgUnfall] 15 25 false true true = offen := by decide

/-! ## Versehrtengeld (§ 109) -/

/-- § 109 Abs 1: Die Anstalt kann bis zum Ablauf eines Jahres nach dem Versicherungsfall anstelle der Rente Versehrtengeld gewähren, wenn darüber hinaus voraussichtlich keine Rente gebührt. `tag`: Tag, an dem es gewährt
    werden soll; der Jahrestag selbst ist offen.
    @key p109/abs1 -/
def versehrtengeldMoeglich (nr : Nr) (versFall tag : Datum) (keineRenteDanach : Wertung) : Wertung :=
  fuerDiesesGesetz nr (und (nicht (ASVG.Rentenaenderung183.nachJahrestag versFall 1 tag)) keineRenteDanach)

/-- § 109 Abs 2 Satz 1: das tägliche Versehrtengeld, ein Sechzigstel der Bemessungsgrundlage (Cent, abgerundet und aufgerundet; der Text regelt keine Rundung).
    @key p109/abs2/satz1 -/
def versehrtengeld (bgl : Nat) : Nat × Nat := (bgl / 60, (bgl + 59) / 60)

/-- § 109 Abs 2 Satz 2: § 106 gilt entsprechend: Auch das Versehrtengeld ruht während Anstaltspflege aus der Unfallversicherung.
    @key p109/abs2/satz2 -/
def versehrtengeldRuht (nr : Nr) (tag : Datum) (anstaltspflegeAusUnfallversicherung : Bool) (geld vorher : Nat) : Option Nat :=
  ruhenderTeil nr tag anstaltspflegeAusUnfallversicherung geld vorher

/-- Befund: Ein Sechzigstel der Bemessungsgrundlage je Tag, nur im ersten Jahr und bei voraussichtlich keiner weiteren Rente. -/
theorem bkuvg_109_hoehe :
    versehrtengeld 300000 = (5000, 5000) ∧ versehrtengeld 300001 = (5000, 5001) ∧
    versehrtengeldMoeglich (.z 1) ⟨2027, 1, 10⟩ ⟨2028, 1, 9⟩ ja = ja ∧ versehrtengeldMoeglich (.z 1) ⟨2027, 1, 10⟩ ⟨2028, 1, 10⟩ ja = offen ∧
    versehrtengeldMoeglich (.z 1) ⟨2027, 1, 10⟩ ⟨2028, 1, 11⟩ ja = nein ∧ versehrtengeldMoeglich (.z 1) ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ nein = nein ∧
    versehrtengeldMoeglich (.z 25) ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ ja = offen ∧
    versehrtengeldRuht (.z 1) ⟨2027, 2, 1⟩ true 5000 0 = some 5000 := by decide

/-! ## Witwen- und Witwerbeihilfe (§ 110) -/

/-- § 110 Abs 1 bis 3: Einmalige Beihilfe (Cent) an die Witwe oder den Witwer einer schwerversehrten Person, deren Tod nicht Folge eines Dienstunfalls oder einer Berufskrankheit war: das Sechsfache der
    Bemessungsgrundlage, bei mehreren Renten der höchsten. `ausschluss114`: Ausschluss nach § 114 (Ehe nach dem Versicherungsfall). `none`: offen, oder keine Grundlage, oder das ASVG gilt.
    @key p110/abs1 @key p110/abs2 @key p110/abs3 -/
def witwenbeihilfe (nr : Nr) (warSchwerversehrt : Bool) (todDurchVersicherungsfall ausschluss114 : Wertung) (bgls : List Nat) : Option Nat :=
  if regime nr ≠ .dieses then none
  else if !warSchwerversehrt then some 0
  else match und (nicht todDurchVersicherungsfall) (nicht ausschluss114) with
    | .ja => (ASVG.Gesamtrente210.bemessungsgrundlage bgls).map (6 * ·)
    | .nein => some 0
    | .offen => none

/-- Befund: Sechsmal die höchste Grundlage, nur wenn der Tod nicht durch den Unfall kam und die Person schwerversehrt war. -/
theorem bkuvg_110_sechsfach :
    witwenbeihilfe (.z 1) true nein nein [300000] = some 1800000 ∧ witwenbeihilfe (.z 1) true nein nein [200000, 300000] = some 1800000 ∧
    witwenbeihilfe (.z 1) false nein nein [300000] = some 0 ∧ witwenbeihilfe (.z 1) true ja nein [300000] = some 0 ∧
    witwenbeihilfe (.z 1) true nein ja [300000] = some 0 ∧ witwenbeihilfe (.z 1) true offen nein [300000] = none ∧
    witwenbeihilfe (.z 25) true nein nein [300000] = none := by decide

end AustrianLawLean.BKUVG.UvRenten
