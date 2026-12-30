import AustrianLawLean.ASVG.Versehrtenrente
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gesamtrente bei mehreren Versicherungsfällen (§§ 210 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 210 (`NOR40121024`).

Zitate:
* **§ 210 ASVG:**
  * § 210 Abs 1 Satz 1: „Wird ein Versehrter neuerlich durch einen Arbeitsunfall oder eine Berufskrankheit geschädigt und erreicht die Gesamtminderung der Erwerbsfähigkeit aus Versicherungsfällen nach diesem Bundesgesetz mindestens 20% (bei den nach § 8 Abs. 1 Z 3 lit. h, i und l Teilversicherten, außer in den Fällen des § 175 Abs. 5 Z 2, ferner bei Mitberücksichtigung einer Berufskrankheit im Sinne des § 177 Abs. 2 mindestens 50%), so ist spätestens vom Beginn des dritten Jahres nach dem Eintritt des letzten Versicherungsfalles an eine Gesamtrente festzustellen.“
  * § 210 Abs 1 Satz 2: „Eine abgefundene Versehrtenrente ist bei der Bildung der Gesamtrente so zu berücksichtigen, dass die Gesamtrente um den Betrag gekürzt wird, der dem Grad der der abgefundenen Rente zugrunde gelegten Minderung der Erwerbsfähigkeit entspricht.“
  * § 210 Abs 2 Satz 1: „Die Gesamtrente ist nach der höchsten für die einzelnen Versicherungsfälle in Betracht kommenden Bemessungsgrundlage zu bestimmen.“
  * § 210 Abs 2 Satz 2: „Sie ist, wenn zur Entschädigung der einzelnen Versicherungsfälle verschiedene Träger der Unfallversicherung nach diesem Bundesgesetz zuständig sind, von dem für den letzten Versicherungsfall zuständigen Versicherungsträger zu erbringen.“
  * § 210 Abs 2 Satz 3: „Der für die Leistung der Gesamtrente zuständige Versicherungsträger hat auch alle anderen in Betracht kommenden Leistungen aus der Unfallversicherung zu erbringen.“
  * § 210 Abs 2 Satz 4: „Ist die Gesamtrente nach dem B-KUVG zu bilden, so gilt § 108 Abs. 4 B-KUVG.“
  * § 210 Abs 3 Satz 1: „Wird das rentenbegründende Gesamtausmaß der Minderung der Erwerbsfähigkeit für die erstmalige Feststellung einer Dauerrente oder einer Gesamtrente zwar nicht aus Versicherungsfällen nach diesem Bundesgesetz, aber unter Berücksichtigung“
  * § 210 Abs 3 lit a: „eines Dienstunfalles oder einer Berufskrankheit nach den §§ 90 bis 92 B-KUVG oder“
  * § 210 Abs 3 lit b: „einer anerkannten Schädigung nach dem KOVG 1957 oder nach dem HVG oder nach dem Opferfürsorgegesetz oder“
  * § 210 Abs 3 lit c: „einer anerkannten Schädigung nach dem Verbrechensopfergesetz oder“
  * § 210 Abs 3 lit d: „eines Unfalles oder einer Krankheit nach § 76 Abs. 2 bis 4 des Strafvollzugsgesetzes oder“
  * § 210 Abs 3 lit e: „von Schäden, für die nach Maßgabe des Impfschadengesetzes Entschädigung zu leisten ist, oder“
  * § 210 Abs 3 lit f: „von Schädigungen, die von einer auf landesgesetzlichen Vorschriften beruhenden Unfallfürsorgeeinrichtung anerkannt sind, oder“
  * § 210 Abs 3 lit g: „eines Arbeitsunfalles oder einer Berufskrankheit nach den §§ 148c bis 148e BSVG“
  * § 210 Abs 3 Schlussteil: „erreicht, so sind solche Versicherungsfälle nach diesem Bundesgesetz auf Antrag ab dem Zeitpunkt, in dem eine Dauerrente (Gesamtrente) spätestens festzustellen gewesen wäre, gesondert zu entschädigen.“
  * § 210 Abs 4 Satz 1: „Bis zur Feststellung einer Gesamtrente nach Abs. 1 ist der letzte Versicherungsfall gesondert zu entschädigen, wenn und solange er eine Minderung der Erwerbsfähigkeit im rentenbegründenden Ausmaß (§ 203) verursacht hat.“
  * § 210 Abs 4 Satz 2: „Hat der neuerliche Versicherungsfall für sich allein keine Minderung der Erwerbsfähigkeit im rentenbegründenden Ausmaß verursacht, so ist dieser Versicherungsfall rückwirkend unter Bedachtnahme auf § 204 zu entschädigen, wenn er zum Zeitpunkt der Feststellung der Gesamtrente zu einer Erhöhung der Gesamtminderung der Erwerbsfähigkeit um mindestens 5% geführt hat.“
  * § 210 Abs 4 Satz 3: „Dies gilt jeweils auch, wenn nur ein Versicherungsfall (Arbeitsunfall oder Berufskrankheit) vorliegt und diesem eine anerkannte Schädigung nach einer der im Abs. 3 angeführten gesetzlichen Vorschriften vorangegangen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, Justiz, 24 Treffer zu § 210, die ersten 10 geholt. VwGH und VfGH nicht abgefragt.

* **OGH RS0123628** (`ECLI:AT:OGH0002:2008:RS0123628`): »Eine Gesamtrente nach § 210 ASVG ist nur bei Vorliegen mehrerer Versicherungsfälle (Arbeitsunfall oder Berufskrankheit) nach dem ASVG zu bilden.«
* **OGH RS0123629** (`ECLI:AT:OGH0002:2008:RS0123629`): Dass Versicherungsfälle nach dem ASVG und dem BSVG nicht zusammengefasst werden, ist verfassungsrechtlich unbedenklich.
* **OGH RS0084384** (`ECLI:AT:OGH0002:1988:RS0084384`): Die Gesamtminderung bemisst sich nach der Auswirkung aller Verletzungen auf dem Arbeitsmarkt; sie ist keine Summe und hier Eingabe.
* **OGH RS0130357** (`ECLI:AT:OGH0002:2015:RS0130357`): Zu Abs 3 lit g: »Es kann aber immer nur der neuerliche, also der zeitlich letzte Versicherungsfall, durch eine gestützte kleine Rente entschädigt werden.«
* **OGH RS0084362** (`ECLI:AT:OGH0002:1993:RS0084362`) und **RS0123199** (`ECLI:AT:OGH0002:2008:RS0123199`): Wird die Zweijahresfrist versäumt, bleiben die gesonderten Renten als Dauerrenten; eine Gesamtrente gibt es dann nur noch bei einer Änderung der Verhältnisse.
* **OGH RS0084357** (`ECLI:AT:OGH0002:1995:RS0084357`), **RS0084296** (`ECLI:AT:OGH0002:1989:RS0084296`) und **RS0084382** (`ECLI:AT:OGH0002:1994:RS0084382`): Die Gesamtrente kommt bei früherer Konsolidierung auch vor Ablauf der Zweijahresfrist; dann braucht es deren Feststellung.
* **OGH RS0127238** (`ECLI:AT:OGH0002:2011:RS0127238`): Die erste Bemessung der Gesamtrente läuft ohne die Schranke des § 183.

## Befunde

* Schwellen 20 und 50 vom Hundert wie bei § 203 (`ASVG.Versehrtenrente.mindestgrad`); gezählt wird die Gesamtminderung aus Versicherungsfällen nach dem ASVG.
* Ein zweiter Unfall unter der Schwelle wird bei der Gesamtrente rückwirkend entschädigt, wenn er die Gesamtminderung um mindestens fünf Punkte erhöht und eine Gesamtrente festzustellen ist (`asvg_210_rueckwirkend`).

## Spannungen

* **‚Beginn des dritten Jahres‘.** Ob der zweite Jahrestag selbst schon zum dritten Jahr gehört, sagt der Text nicht: offen zwischen Jahrestag und Folgetag.

## Annahmen

* ‚Um mindestens 5%‘ sind fünf Prozentpunkte der Gesamtminderung.
* § 210 Abs 4 Satz 2 knüpft an die Feststellung der Gesamtrente: Ohne erreichte Schwelle keine rückwirkende Entschädigung; beim Fall des Satzes 3 ist dieselbe Schwelle angenommen.
* Gerechnet ab 1. September 2010 (BGBl. I Nr. 61/2010) und nur, wenn der letzte Versicherungsfall nach dem 31. Juli 2001 eingetreten ist (§ 545 Abs 3a idF BGBl. I Nr. 99/2001); sonst offen. § 526 (Versicherungsfälle vor 1956) ist nicht gerechnet.

## Nicht modelliert

* Die Verrechnung und Zuständigkeit zwischen den Trägern (Abs 2 Satz 2 bis 4) als Rahmen.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p210/abs2/satz2: Zuständiger Träger bei mehreren Trägern (Verrechnung zwischen Trägern, nur Rahmen).
* @nicht-modelliert 10008147/p210/abs2/satz3: Der zuständige Träger erbringt auch die anderen Leistungen (Zuständigkeit, nur Rahmen).
* @nicht-modelliert 10008147/p210/abs2/satz4: Verweis auf § 108 Abs 4 B-KUVG (Zuständigkeit nach dem B-KUVG, nur Rahmen).
-/

-- Modultabelle: § 210 ASVG, OGH RS0123628, RS0130357 | `asvg_210_schwelle`, `asvg_210_abgefunden`, `asvg_210_rueckwirkend`

namespace AustrianLawLean.ASVG.Gesamtrente210

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Die anderen Schädigungen des Abs 3 lit a bis g. -/
inductive Schaedigung where
  | bkuvg | versorgungsgesetze | verbrechensopfer | strafvollzug | impfschaden | landesUnfallfuersorge | bsvg
  deriving DecidableEq, Repr

/-- ‚Beginn des dritten Jahres‘ nach dem Eintritt eines Versicherungsfalles: offen zwischen dem zweiten Jahrestag und dem
    Folgetag (`Datum.toTag`). -/
def beginnDrittesJahr (letzterFall : Datum) : Nat × Nat :=
  let j := Datum.toTag (Datum.plusJahre letzterFall 2)
  (j, j + 1)

/-- Ab wann Abs 1 idF BGBl. I Nr. 61/2010 gerechnet wird, und nur für letzte Versicherungsfälle nach dem 31. 7. 2001 (§ 593 Abs 3a).
    @key 10008147/p593/abs3a -/
def anwendbar (stichtag letzterFall : Datum) : Bool :=
  Datum.le ⟨2010, 9, 1⟩ stichtag && Datum.lt ⟨2001, 7, 31⟩ letzterFall

/-- § 210 Abs 1 Satz 1: Ist eine Gesamtrente festzustellen? `anzahlAsvg`: Versicherungsfälle nach dem ASVG; `gesamt`: die
    Gesamtminderung aus ihnen (Gutachten, v. H.); `streng`: Teilversicherte nach § 8 Abs 1 Z 3 lit h, i, l (außer § 175
    Abs 5 Z 2) oder eine Berufskrankheit nach § 177 Abs 2 ist mitberücksichtigt.
    @key 10008147/p210/abs1/satz1 -/
def gesamtrente (stichtag letzterFall : Datum) (anzahlAsvg gesamt : Nat) (streng : Bool) : Wertung :=
  if !(anwendbar stichtag letzterFall) then .offen
  else Wertung.ofBool (decide (2 ≤ anzahlAsvg) && decide (Versehrtenrente.mindestgrad streng ≤ gesamt))

/-- § 210 Abs 1 Satz 1: Der Tag, ab dem die Gesamtrente spätestens festzustellen ist. Ohne Gesamtrente (`gesamtrente` nicht
    `ja`) gibt es keinen Beginn (`none`). -/
def spaetestensAb (stichtag letzterFall : Datum) (anzahlAsvg gesamt : Nat) (streng : Bool) : Option (Nat × Nat) :=
  if gesamtrente stichtag letzterFall anzahlAsvg gesamt streng = .ja then some (beginnDrittesJahr letzterFall) else none

/-- RS0084362, RS0123199: Ist die Zweijahresfrist zur Bildung versäumt, ist die Gesamtrente nur noch bei einer Änderung der
    Verhältnisse zu bilden; sonst steht der Fristablauf nicht entgegen. -/
def bildungNachFrist (fristVersaeumt aenderung : Wertung) : Wertung :=
  Wertung.oder (Wertung.nicht fristVersaeumt) aenderung

/-- § 210 Abs 1 Satz 2: die Gesamtrente in Cent je Jahr bei Minderung `gesamt`, gekürzt um den Betrag, der der Minderung
    der abgefundenen Rente entspricht.
    @key 10008147/p210/abs1/satz2 -/
def gekuerzteGesamtrente (bgl gesamt abgefunden : Nat) : Nat :=
  Versehrtenrente.jahresrente bgl gesamt - Versehrtenrente.jahresrente bgl abgefunden

/-- § 210 Abs 2 Satz 1: die höchste der in Betracht kommenden Bemessungsgrundlagen; `none` ohne eine.
    @key 10008147/p210/abs2/satz1 -/
def bemessungsgrundlage : List Nat → Option Nat
  | [] => none
  | b :: rest => some (rest.foldl max b)

/-- § 210 Abs 3: Sind die Versicherungsfälle nach dem ASVG allein unter der Schwelle, erreichen sie aber mit einer
    anderen anerkannten Schädigung die Schwelle, ist auf Antrag gesondert zu entschädigen (nach RS0130357 nur der letzte
    Versicherungsfall). `ohne`, `mit`: Gesamtminderung ohne und mit den anderen Schädigungen. `ja`: gesondert zu
    entschädigen; `nein`: Die Voraussetzung fehlt.
    @key 10008147/p210/abs3/satz1
    @key 10008147/p210/abs3/lita
    @key 10008147/p210/abs3/litb
    @key 10008147/p210/abs3/litc
    @key 10008147/p210/abs3/litd
    @key 10008147/p210/abs3/lite
    @key 10008147/p210/abs3/litf
    @key 10008147/p210/abs3/litg
    @key 10008147/p210/abs3/s1 -/
def gestuetzt (stichtag letzterFall : Datum) (andere : List Schaedigung) (ohne mit_ : Nat) (streng antrag : Bool) : Wertung :=
  let grenze := Versehrtenrente.mindestgrad streng
  if !(anwendbar stichtag letzterFall) then .offen
  else Wertung.ofBool (!andere.isEmpty && decide (ohne < grenze) && decide (grenze ≤ mit_) && antrag)

/-- Der Zeitpunkt, ab dem nach Abs 3 gesondert zu entschädigen ist: als eine Dauerrente spätestens festzustellen gewesen
    wäre (hier wie `beginnDrittesJahr`). -/
def gestuetztAb (versFall : Datum) : Nat × Nat := beginnDrittesJahr versFall

/-- Wie der letzte Versicherungsfall nach Abs 4 zu entschädigen ist. -/
inductive Zwischen where
  /-- Gesondert, solange die Minderung im rentenbegründenden Ausmaß besteht. -/
  | gesondertLaufend
  /-- Rückwirkend (unter Bedachtnahme auf § 204). -/
  | rueckwirkend
  /-- Abs 4 ordnet nichts an. -/
  | keineAusAbs4
  | offen
  deriving DecidableEq, Repr

/-- § 210 Abs 4: Bis zur Gesamtrente ist der letzte Versicherungsfall gesondert zu entschädigen. `mdeLetzterAllein`: seine
    Minderung für sich allein; `ohne`, `mit`: Gesamtminderung ohne und mit ihm, festgestellt bei der Gesamtrente.
    `vorangegangeneSchaedigung`: eine anerkannte Schädigung nach Abs 3 ging voran (Abs 4 gilt dann auch bei nur einem
    Versicherungsfall). Die rückwirkende Entschädigung setzt voraus, dass zum Zeitpunkt ‚der Feststellung der Gesamtrente‘
    die Gesamtschwelle erreicht ist; ohne Gesamtrente gibt es keine (beim Satz 3 wird dieselbe Schwelle verlangt, Annahme).
    @key 10008147/p210/abs4/satz1
    @key 10008147/p210/abs4/satz2
    @key 10008147/p210/abs4/satz3 -/
def zwischenEntschaedigung (stichtag letzterFall : Datum) (anzahlAsvg : Nat) (vorangegangeneSchaedigung : Bool)
    (mdeLetzterAllein ohne mit_ : Nat) (streng : Bool) : Zwischen :=
  if !(anwendbar stichtag letzterFall) then .offen
  else if !(decide (2 ≤ anzahlAsvg) || (decide (anzahlAsvg = 1) && vorangegangeneSchaedigung)) then .keineAusAbs4
  else if Versehrtenrente.mindestgrad streng ≤ mdeLetzterAllein then .gesondertLaufend
  else if decide (Versehrtenrente.mindestgrad streng ≤ mit_) && decide (ohne + 5 ≤ mit_) then .rueckwirkend
  else .keineAusAbs4

/-! ## Sätze -/

/-- § 210 Abs 1: zwei Versicherungsfälle und 20 v. H. (streng 50) Gesamtminderung; ein einziger Fall genügt nicht. -/
theorem asvg_210_schwelle :
    gesamtrente ⟨2026, 1, 1⟩ ⟨2024, 1, 1⟩ 2 20 false = .ja ∧
    gesamtrente ⟨2026, 1, 1⟩ ⟨2024, 1, 1⟩ 2 19 false = .nein ∧
    gesamtrente ⟨2026, 1, 1⟩ ⟨2024, 1, 1⟩ 1 80 false = .nein ∧
    gesamtrente ⟨2026, 1, 1⟩ ⟨2024, 1, 1⟩ 2 49 true = .nein ∧
    gesamtrente ⟨2026, 1, 1⟩ ⟨2024, 1, 1⟩ 2 50 true = .ja ∧
    gesamtrente ⟨2010, 8, 31⟩ ⟨2009, 1, 1⟩ 2 50 false = .offen ∧
    gesamtrente ⟨2010, 9, 1⟩ ⟨2009, 1, 1⟩ 2 50 false = .ja ∧
    gesamtrente ⟨2026, 1, 1⟩ ⟨2001, 7, 31⟩ 2 50 false = .offen ∧
    gesamtrente ⟨2026, 1, 1⟩ ⟨2001, 8, 1⟩ 2 50 false = .ja := by decide

/-- Der späteste Feststellungstag liegt beim zweiten Jahrestag; die versäumte Frist braucht eine Änderung. -/
theorem asvg_210_frist :
    spaetestensAb ⟨2026, 1, 1⟩ ⟨2024, 3, 1⟩ 2 20 false = some (Datum.toTag ⟨2026, 3, 1⟩, Datum.toTag ⟨2026, 3, 2⟩) ∧
    spaetestensAb ⟨2026, 1, 1⟩ ⟨2024, 3, 1⟩ 2 19 false = none ∧
    spaetestensAb ⟨2026, 1, 1⟩ ⟨2024, 3, 1⟩ 1 40 false = none ∧
    bildungNachFrist .nein .nein = .ja ∧ bildungNachFrist .ja .nein = .nein ∧ bildungNachFrist .ja .ja = .ja ∧
    bildungNachFrist .ja .offen = .offen := by decide

/-- § 210 Abs 1 Satz 2 und Abs 2 Satz 1: Kürzung um die abgefundene Rente; höchste Bemessungsgrundlage. -/
theorem asvg_210_abgefunden :
    gekuerzteGesamtrente 3000000 40 25 = 300000 ∧
    bemessungsgrundlage [2000000, 3600000, 2500000] = some 3600000 ∧
    bemessungsgrundlage [3000000] = some 3000000 ∧ bemessungsgrundlage [] = none := by decide

/-- § 210 Abs 3: Nur die Stützung durch eine andere Schädigung hebt über die Schwelle, und nur auf Antrag. -/
theorem asvg_210_stuetzung :
    let d : Datum := ⟨2024, 1, 1⟩
    let s : Datum := ⟨2026, 1, 1⟩
    gestuetzt s d [.bsvg] 15 20 false true = .ja ∧
    gestuetzt s d [.bsvg] 15 19 false true = .nein ∧
    gestuetzt s d [.bsvg] 20 30 false true = .nein ∧
    gestuetzt s d [] 15 25 false true = .nein ∧
    gestuetzt s d [.bkuvg] 15 25 false false = .nein ∧
    gestuetzt s d [.bkuvg] 40 49 true true = .nein ∧
    gestuetzt s d [.bkuvg] 40 50 true true = .ja ∧
    gestuetzt ⟨2010, 8, 31⟩ d [.bkuvg] 15 25 false true = .offen ∧
    gestuetztAb ⟨2024, 3, 1⟩ = (Datum.toTag ⟨2026, 3, 1⟩, Datum.toTag ⟨2026, 3, 2⟩) := by decide

/-- § 210 Abs 4: gesondert laufend bei eigener Rentenschwelle, sonst rückwirkend ab fünf Punkten Zuwachs und nur bei erreichter
    Gesamtschwelle. -/
theorem asvg_210_rueckwirkend :
    let d : Datum := ⟨2024, 1, 1⟩
    let s : Datum := ⟨2026, 1, 1⟩
    zwischenEntschaedigung s d 2 false 20 10 25 false = .gesondertLaufend ∧
    zwischenEntschaedigung s d 2 false 19 15 20 false = .rueckwirkend ∧
    zwischenEntschaedigung s d 2 false 19 10 15 false = .keineAusAbs4 ∧
    zwischenEntschaedigung s d 2 false 19 16 20 false = .keineAusAbs4 ∧
    zwischenEntschaedigung s d 2 false 49 44 49 true = .keineAusAbs4 ∧
    zwischenEntschaedigung s d 2 false 49 44 50 true = .rueckwirkend ∧
    zwischenEntschaedigung s d 2 false 19 10 14 false = .keineAusAbs4 ∧
    zwischenEntschaedigung s d 1 false 19 10 40 false = .keineAusAbs4 ∧
    zwischenEntschaedigung s d 1 true 19 15 20 false = .rueckwirkend ∧
    zwischenEntschaedigung s d 1 true 19 10 15 false = .keineAusAbs4 ∧
    zwischenEntschaedigung s d 0 true 30 0 30 false = .keineAusAbs4 ∧
    zwischenEntschaedigung ⟨2010, 8, 31⟩ d 2 false 30 0 30 false = .offen := by decide

end AustrianLawLean.ASVG.Gesamtrente210
