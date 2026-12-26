import AustrianLawLean.FSVG.Pflichtversicherung
import AustrianLawLean.GSVG.Beitrag
import AustrianLawLean.Grundlagen.Datum

/-!
# Beginn und Ende, Beitragsgrundlage und Beitrag in der Pensionsversicherung (§§ 6, 7, 8 FSVG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Freiberuflichen-Sozialversicherungsgesetz, Gesetzesnummer
10008423: § 6 (`NOR40146606`), § 7 (`NOR12098443`), § 8 bis 31. Dezember 2026 (`NOR40060190`), § 8 ab 1. Jänner 2027
(`NOR40280819`, Fassung vom 2. Jänner 2027 abgefragt; die Änderung ordnet § 38 `NOR40280820` an). Beide Fassungen von § 8 sind
modelliert (Muster `Aenderungen`).

Zitate:
* **§ 6 Abs 1 FSVG:** „Die Pflichtversicherung beginnt 1. mit dem Ersten des Kalendermonates, in dem der für die Versicherung
  maßgebliche Sachverhalt eingetreten ist; 2. mit dem Tag des Wegfalles des Ausnahmegrundes nach § 5 Z 1 oder 4; 3. mit dem
  Tag des Wegfalles des Ausnahmegrundes nach § 5 Z 2, wenn er auf einen Monatsersten fällt, sonst mit dem dem Wegfall des
  Ausnahmegrundes folgenden Monatsersten.“
* **§ 6 Abs 2 FSVG:** „Die Pflichtversicherung endet 1. mit dem Letzten des Kalendermonates, in dem der für die Versicherung
  maßgebliche Sachverhalt weggefallen ist; 2. bei Eintritt des Ausnahmegrundes nach § 5 Z 1 oder 4 mit dem Letzten des
  Kalendermonates, in dem der Ausnahmegrund eingetreten ist; 3. bei Eintritt des Ausnahmegrundes nach § 5 Z 2 mit dem Letzten
  des Kalendermonates, der dem Eintritt des Ausnahmegrundes vorangeht.“
* **§ 7 FSVG:** „Übt ein in der Pensionsversicherung nach § 2 Pflichtversicherter zugleich auch eine Erwerbstätigkeit aus, die
  die Pflichtversicherung in der Pensionsversicherung nach dem Gewerblichen Sozialversicherungsgesetz begründet und übersteigt
  die Summe der Beitragsgrundlagen die Höchstbeitragsgrundlage, so ist Beitragsgrundlage in der Pensionsversicherung nach § 2
  nur der Betrag, der im Rahmen der Höchstbeitragsgrundlage verhältnismäßig dem Anteil der Einkünfte aus der die
  Pflichtversicherung in der Pensionsversicherung nach § 2 begründenden Erwerbstätigkeit an den Gesamteinkünften entspricht.“
* **§ 8 FSVG bis 31. Dezember 2026:** „Als Beitrag zur Pensionsversicherung haben für die Dauer der Versicherung die
  Pflichtversicherten und die Weiterversicherten 22,8% der Beitragsgrundlage zu leisten. Davon entfallen auf die Versicherten
  20% und auf den Bund 2,8% als Partnerleistung. § 33 Abs. 9 GSVG ist anzuwenden.“
* **§ 8 FSVG ab 1. Jänner 2027:** die drei Sätze wie zuvor und dazu: „§ 27 Abs. 6 GSVG ist mit der Maßgabe anzuwenden, dass der
  auf die pflichtversicherte Person entfallende Beitragsteil in der Höhe von 11,01% der Beitragsgrundlage durch Leistungen der
  pflichtversicherten Person und in der Höhe von 8,99% der Beitragsgrundlage aus Mitteln der Pensionsversicherung zu zahlen
  ist.“
* **§ 33 Abs 9 GSVG (`NOR40248159`), Satz 1:** „Für Weiterversicherte nach § 12, die aus der Pflichtversicherung ausgeschieden
  sind, um einen nahen Angehörigen oder eine nahe Angehörige mit Anspruch auf Pflegegeld zumindest in Höhe der Stufe 3 nach
  § 5 des Bundespflegegeldgesetzes oder nach den Landespflegegeldgesetzen unter gänzlicher Beanspruchung ihrer Arbeitskraft in
  häuslicher Umgebung zu pflegen, sind die Beiträge zur Gänze aus Mitteln des Bundes zu tragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfragen `ris.py judikatur "FSVG §6"` und `"FSVG §8"` (jeweils Vwgh): 0 Treffer, also keine Entscheidung zu diesen
Paragraphen. `"FSVG §7"` (Vwgh): ein Rechtssatz.
* **VwGH 24. 4. 2014, 2013/08/0264** (ECLI:AT:VWGH:2014:2013080264.X01), Rechtssatz: »Die Bemessung der Beitragsgrundlagen auf
  Grund einer Pflichtversicherung nach § 2 Abs. 1 Z 1 GSVG (Gewerbeberechtigung für das technische Zeichnen) und der
  Beitragsgrundlagen auf Grund einer Pflichtversicherung nach § 2 Abs. 1 Z 3 FSVG (Mitgliedschaft in der Architekten- und
  Ingenieurkonsulentenkammer) hat grundsätzlich unabhängig voneinander zu erfolgen (Mehrfachversicherung), wobei allerdings in § 7
  FSVG eine dem Verhältnis der Einkünfte aus der Pflichtversicherung in der Pensionsversicherung nach § 2 FSVG zu den
  Gesamteinkünften proportionale Deckelung der Beitragsgrundlage nach dem FSVG vorgesehen ist.« Das stützt die Lesart in Annahme 3
  (Verhältnis der Einkünfte, nicht der Beitragsgrundlagen); über Rundung sagt der Rechtssatz nichts.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Auf eine Novelle weist der Befund `abs6_2027_summe` hin.

## Befunde

* **Pensionsversicherung nach FSVG: Die Pflichtversicherten tragen 20 statt 18,5 Prozent selbst (Modell, ohne Pflegefall nach
  § 33 Abs 9 GSVG; `selbst_mindestens_gsvg`):** Das FSVG gilt nur für die Berufsgruppen des § 2 (Apotheker, Patentanwälte,
  Ziviltechniker, Ärzte, Zahnärzte; siehe `FSVG.Pflichtversicherung`), nicht für andere freie Berufe. Beide Gesamtsätze sind 22,8
  Prozent (`gesamt_gleich_gsvg`), aber § 8 FSVG gibt dem Bund nur 2,8 Prozent, § 27 Abs 2 GSVG 4,3 Prozent (`bund_nie_mehr_als_gsvg`).
  Auf die Höchstbeitragsgrundlage 2026 von 8 085 Euro im Monat zahlen die Pflichtversicherten nach dem FSVG 1 617 Euro, nach dem
  GSVG 1 495,72 Euro (`hbg2026_beispiel`).
* **Zahlen die Teile mehr als das Ganze? Nie (`teile_nie_mehr_als_ganzes`):** Für die Zweiteilung (Versicherte und Bund, bis 2026 und ab 2027
  ohne § 27 Abs 6 GSVG) ergeben die auf Cent abgerundeten Teile nie mehr als 22,8 Prozent und höchstens einen Cent weniger
  (`teile_hoechstens_ein_cent_weniger`, Annahme 2). Für die Dreiteilung ab 2027 nach § 27 Abs 6 GSVG ist nur das Beispiel
  `dreiteilung_zwei_cent` bewiesen (zwei Cent weniger bei 71 Cent Beitragsgrundlage); die allgemeine Ober- und Untergrenze dafür (höchstens zwei Cent)
  steht in `FSVG.BeitragAllaussagen.dreiteilung_hoechstens_zwei_cent`.
* **Ab 2027 zahlen die Pflichtversicherten nach § 27 Abs 6 GSVG 11,01 Prozent, 8,99 Prozent kommen aus Mitteln der
  Pensionsversicherung (`abs6_2027_summe`):** zusammen weiter 20 Prozent. Nach dem GSVG sind es 10,18 und 8,32 Prozent (Prozentsätze
  des Wortlauts, nicht Gegenstand des Satzes); bewiesen ist nur, dass die Personen nach dem FSVG nie weniger zahlen
  (`abs6_2027_mindestens_gsvg`, schwache Ungleichung; die Differenz von 0,83 Prozentpunkten bis auf einen Cent steht in `FSVG.BeitragAllaussagen.abs6_abstand_person`).
* **Zusammentreffen mit gewerblicher Pflichtversicherung (`bglPv_hoechstens_hoechst`, `anteile_summe_hoechstens_hoechst`):** Die
  Beitragsgrundlage nach dem FSVG ist nie höher als die Höchstbeitragsgrundlage (wenn die Beitragsgrundlage der freiberuflichen
  Tätigkeit allein sie nicht übersteigt), und die zwei Anteile zusammen überschreiten sie nicht. Beispiel: Höchstbeitragsgrundlage 2026, Einkünfte 6 000 und 4 000 Euro im Monat: Anteil nach dem FSVG 4 851 Euro
  (`bglPv_beispiel`).
* **Ende der Pflichtversicherung bei Eintritt der Ausnahme nach § 5 Z 2 (`ende_z3_beispiele`):** Der ganze Monat des Eintritts ist
  schon nicht mehr versichert (Ende am Letzten des Vormonats), bei Eintritt der Ausnahme nach Z 1 oder Z 4 dagegen bis zum Letzten
  des Eintrittsmonats (ebenfalls `ende_z3_beispiele`); fällt der Sachverhalt weg, endet sie am Letzten dieses Monats
  (`ende_z1_beispiele`). Der Beginn nach Wegfall der Ausnahme Z 2 ist der Wegfalltag nur, wenn er ein
  Monatserster ist, sonst der nächste (`beginn_z3_beispiele`).

**Annahmen:** (1) Beträge in Cent, Sätze in Hundertstel Prozent. (2) Jeder Beitragsteil wird für sich auf Cent abgerundet (wie im
Modell der gewerblich Selbständigen, `GSVG.Beitrag`); der Normtext regelt die Rundung nicht. (3) § 7: der Anteil der Einkünfte aus der freiberuflichen Tätigkeit an den
Gesamteinkünften ist als Quotient der Einkünfte aus der freiberuflichen Tätigkeit durch die Summe der Einkünfte gelesen, abgerundet
(Lesart; der Normtext nennt Rundung und Rechenweg nicht). Die Beitragsgrundlagen und Einkünfte sind Eingaben (nicht berechnet,
siehe `GSVG.Beitragsgrundlage`). (4) § 8 Satz 3 (Anwendung von § 33 Abs 9 GSVG, die vollständige Tragung durch den Bund bei Pflege
eines nahen Angehörigen) ist als Tatsachenfeld `pflegeAbs9` eingegeben (Anwendung der GSVG-Norm auf die Weiterversicherten nach
dem FSVG). (5) § 8 Satz 4 ab 2027: Die Fälle des § 27 Abs 6 GSVG (Aufschub der Alterspension, Erwerbstätigkeit neben einer Pension
nach dem Regelpensionsalter) sind Eingabe (`abs6`).

## Nicht modelliert

* § 27 Abs 6 GSVG in der Fassung bis 31. Dezember 2026 im Verhältnis zum FSVG: § 8 FSVG ordnet bis dahin keine Maßgabe an; ob die
  Hälfte-Regel über § 3 Abs 1 FSVG gilt, ist nicht gelesen, das Modell gibt dafür `none`.
* Die Beitragsgrundlage selbst (§ 3 Abs 1 FSVG verweist auf das GSVG, `GSVG.Beitragsgrundlage`), Fälligkeit, Vorschreibung und
  Verzugszinsen; die Weiterversicherung; § 9 (Beitrag des Bundes), § 11 (Versicherungszeiten), § 19 (Beitragsgrundlage zu Beginn). § 12
  (Bemessungsgrundlage eingekaufter Zeiten) steht in `FSVG.Einbeziehung`.
* Welcher „für die Versicherung maßgebliche Sachverhalt“ wann eintritt oder wegfällt (Eingabe als Datum).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 8 FSVG (beide Fassungen von § 8), VwGH 2013/08/0264 | `selbst_mindestens_gsvg`, `anteile_summe_hoechstens_hoechst`, `teile_nie_mehr_als_ganzes`

namespace AustrianLawLean.FSVG.Beitrag

open AustrianLawLean.Grundlagen (Datum)

/-! ## § 8: Beitrag in der Pensionsversicherung -/

/-- Beitrag in Cent aus Beitragsgrundlage und Satz in Hundertstel Prozent, abgerundet (`GSVG.Beitrag.beitrag`). -/
def beitrag (bgl bp : Nat) : Nat := GSVG.Beitrag.beitrag bgl bp

/-- § 8 Satz 1: Gesamtsatz 22,8 %. -/
def pvGesamt : Nat := 2280
/-- § 8 Satz 2: Anteil der Versicherten 20 %. -/
def pvVersicherte : Nat := 2000
/-- § 8 Satz 2: Anteil des Bundes („Partnerleistung“) 2,8 %. -/
def pvBund : Nat := 280

/-- Die Aufteilung des Beitrags in Cent: die Versicherten, die Pensionsversicherung (nur ab 2027 nach § 27 Abs 6 GSVG) und
    der Bund. -/
structure Teile where
  /-- Zahlt die versicherte Person selbst. -/
  versicherte : Nat
  /-- Zahlt die Pensionsversicherung für die Person („aus Mitteln der Pensionsversicherung“). -/
  pensionsversicherung : Nat
  /-- Zahlt der Bund (Partnerleistung; bei `pflegeAbs9` den ganzen Beitrag). -/
  bund : Nat
  deriving DecidableEq, Repr

/-- § 8 bis 31. Dezember 2026: Beitrag aus der Beitragsgrundlage `bgl` (Cent). Bei `pflegeAbs9` (§ 33 Abs 9 GSVG: Beiträge „zur
    Gänze aus Mitteln des Bundes“) trägt der Bund den Gesamtbeitrag von 22,8 %; sonst 20 % die Versicherten, 2,8 % der Bund. -/
def teile2026 (pflegeAbs9 : Bool) (bgl : Nat) : Teile :=
  if pflegeAbs9 then ⟨0, 0, beitrag bgl pvGesamt⟩ else ⟨beitrag bgl pvVersicherte, 0, beitrag bgl pvBund⟩

/-- § 8 ab 1. Jänner 2027: Zusätzlich gilt § 27 Abs 6 GSVG mit der Maßgabe, dass der auf die Person entfallende Teil (20 %) in
    der Höhe von 11,01 % von der Person und in der Höhe von 8,99 % aus Mitteln der Pensionsversicherung zu zahlen ist
    (`abs6`: Aufschub der Alterspension oder Erwerbstätigkeit neben einer Pension nach dem Regelpensionsalter). Der Anteil des
    Bundes bleibt (Lesart, wie bei `GSVG.Beitrag.pvPerson2027`). -/
def teile2027 (pflegeAbs9 abs6 : Bool) (bgl : Nat) : Teile :=
  if pflegeAbs9 then ⟨0, 0, beitrag bgl pvGesamt⟩
  else if abs6 then ⟨beitrag bgl 1101, beitrag bgl 899, beitrag bgl pvBund⟩
  else ⟨beitrag bgl pvVersicherte, 0, beitrag bgl pvBund⟩

/-- Die Fassung bis 31. Dezember 2026 hat für die Fälle des § 27 Abs 6 GSVG keine Maßgabe; das Modell gibt dafür keinen Wert
    (`none`), nicht den Regelbeitrag. -/
def teile2026Abs6 (pflegeAbs9 abs6 : Bool) (bgl : Nat) : Option Teile :=
  if abs6 && !pflegeAbs9 then none else some (teile2026 pflegeAbs9 bgl)

/-- § 8 Satz 1 und 2: 20 % und 2,8 % ergeben 22,8 % (ausgewiesen). -/
theorem saetze_summe : pvVersicherte + pvBund = pvGesamt := by decide

/-- § 8 FSVG und § 27 Abs 1 Z 2 GSVG haben denselben Gesamtsatz von 22,8 %. -/
theorem gesamt_gleich_gsvg : pvGesamt = GSVG.Beitrag.pvGesamt := by decide

/-- Befund: Die Pflichtversicherten zahlen nach dem FSVG nie weniger als nach dem GSVG: 20 % statt 18,5 % (für jede
    Beitragsgrundlage, ohne Pflegefall nach § 33 Abs 9 GSVG). -/
theorem selbst_mindestens_gsvg (bgl : Nat) :
    GSVG.Beitrag.beitrag bgl GSVG.Beitrag.pvSelbst ≤ (teile2026 false bgl).versicherte := by
  simp only [teile2026, Bool.false_eq_true, ↓reduceIte, GSVG.Beitrag.pvSelbst, beitrag, GSVG.Beitrag.beitrag, pvVersicherte]
  simp only [ASVG.Beitragsgrundlage.beitrag]
  omega

/-- Befund: Der Bund trägt nach dem FSVG nie mehr als nach dem GSVG: 2,8 % statt 4,3 % (für jede Beitragsgrundlage, ohne Pflegefall nach § 33 Abs 9 GSVG; mit Pflegefall trägt der Bund alles). -/
theorem bund_nie_mehr_als_gsvg (bgl : Nat) :
    (teile2026 false bgl).bund ≤ GSVG.Beitrag.beitrag bgl GSVG.Beitrag.pvBund := by
  simp only [teile2026, Bool.false_eq_true, ↓reduceIte, GSVG.Beitrag.pvBund, beitrag, GSVG.Beitrag.beitrag, pvBund]
  simp only [ASVG.Beitragsgrundlage.beitrag]
  omega

/-- Befund: Auf Cent abgerundet ergeben die Teile (Versicherte und Bund) nie mehr als 22,8 % (für jede Beitragsgrundlage). -/
theorem teile_nie_mehr_als_ganzes (bgl : Nat) :
    (teile2026 false bgl).versicherte + (teile2026 false bgl).bund ≤ beitrag bgl pvGesamt := by
  simp only [teile2026, Bool.false_eq_true, ↓reduceIte, beitrag, GSVG.Beitrag.beitrag, ASVG.Beitragsgrundlage.beitrag, pvVersicherte, pvBund, pvGesamt]
  omega

/-- Befund: Bei der Zweiteilung ergeben die abgerundeten Teile höchstens einen Cent weniger als der abgerundete Gesamtbeitrag. -/
theorem teile_hoechstens_ein_cent_weniger (bgl : Nat) :
    beitrag bgl pvGesamt ≤ (teile2026 false bgl).versicherte + (teile2026 false bgl).bund + 1 := by
  simp only [teile2026, Bool.false_eq_true, ↓reduceIte, beitrag, GSVG.Beitrag.beitrag, ASVG.Beitragsgrundlage.beitrag,
    pvVersicherte, pvBund, pvGesamt]
  omega

/-- Beispiel: Bei der Dreiteilung ab 2027 (§ 27 Abs 6 GSVG) können es zwei Cent sein: auf 0,71 Euro ergibt der Gesamtbeitrag 16 Cent,
    die drei Teile 7, 6 und 1 Cent, zusammen 14 Cent. -/
theorem dreiteilung_zwei_cent :
    beitrag 71 pvGesamt = 16 ∧ teile2027 false true 71 = ⟨7, 6, 1⟩ := by decide

/-- Beispiel: Auf der Höchstbeitragsgrundlage 2026 (8 085,00 Euro im Monat) zahlen die Pflichtversicherten nach dem FSVG
    1 617,00 Euro und der Bund 226,38 Euro; nach dem GSVG zahlen die Pflichtversicherten 1 495,72 Euro. -/
theorem hbg2026_beispiel :
    teile2026 false GSVG.Beitragsgrundlage.hbgMonat2026 = ⟨161700, 0, 22638⟩ ∧
    (GSVG.Beitrag.pvPerson2026 false GSVG.Beitragsgrundlage.hbgMonat2026).selbst = 149572 := by decide

/-- Beispiel zu `selbst_mindestens_gsvg` auf der Mindestbeitragsgrundlage 2026 (551,10 Euro): 110,22 gegenüber 101,95 Euro. -/
example : (teile2026 false GSVG.Beitragsgrundlage.mindest2026).versicherte = 11022 ∧
    GSVG.Beitrag.beitrag GSVG.Beitragsgrundlage.mindest2026 GSVG.Beitrag.pvSelbst = 10195 := by decide

/-- Ausgewiesen (Entfaltung von `teile2026`): § 33 Abs 9 GSVG: Bei Pflege eines nahen Angehörigen zahlt der Bund den ganzen
    Beitrag, die versicherte Person nichts (Anwendung auf die Weiterversicherten nach dem FSVG, Eingabe `pflegeAbs9`). -/
theorem pflege_bund_traegt_alles (bgl : Nat) :
    (teile2026 true bgl).versicherte = 0 ∧ (teile2026 true bgl).bund = beitrag bgl pvGesamt := by
  simp [teile2026]

/-- Beispiel zu `pflege_bund_traegt_alles`: Auf 8 085,00 Euro trägt der Bund bei Pflege den Gesamtbeitrag von 1 843,38 Euro. -/
example : teile2026 true GSVG.Beitragsgrundlage.hbgMonat2026 = ⟨0, 0, 184338⟩ := by decide

/-- § 8 Satz 4 ab 2027: 11,01 % und 8,99 % ergeben 20 % (ausgewiesen). -/
theorem abs6_2027_summe : 1101 + 899 = pvVersicherte := by decide

/-- Beispiel zu `abs6_2027_summe`: Auf 8 085,00 Euro zahlt die Person ab 2027 in den Fällen des § 27 Abs 6 GSVG 890,15 Euro,
    die Pensionsversicherung 726,84 Euro, der Bund unverändert 226,38 Euro. -/
example : teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026 = ⟨89015, 72684, 22638⟩ := by decide

/-- Befund: In den Fällen des § 27 Abs 6 GSVG zahlt die Person ab 2027 nach dem FSVG nie weniger als nach dem GSVG
    (11,01 % statt 10,18 %; ohne Pflegefall nach § 33 Abs 9 GSVG). -/
theorem abs6_2027_mindestens_gsvg (bgl : Nat) :
    (GSVG.Beitrag.pvPerson2027 true bgl).selbst ≤ (teile2027 false true bgl).versicherte := by
  simp only [teile2027, GSVG.Beitrag.pvPerson2027, GSVG.Beitrag.beitrag, beitrag, ASVG.Beitragsgrundlage.beitrag]
  simp
  omega

/-- Beispiel: Bis 31. Dezember 2026 gibt das Modell für die Fälle des § 27 Abs 6 GSVG keinen Wert (`none`); ohne diese Fälle
    den Regelbeitrag. -/
example : teile2026Abs6 false true 100000 = none ∧
    teile2026Abs6 false false 100000 = some ⟨20000, 0, 2800⟩ := by decide

/-! ## § 7: Beitragsgrundlage bei zugleich gewerblicher Pflichtversicherung -/

/-- § 7: Beitragsgrundlage in der Pensionsversicherung nach § 2 (Cent) bei zugleich gewerblicher Pflichtversicherung.
    `bglFsvg` und `bglGewerbe` sind die Beitragsgrundlagen der beiden Tätigkeiten, `eFsvg` und `eGewerbe` die Einkünfte (Cent,
    nicht negativ). Übersteigt die Summe der Beitragsgrundlagen die Höchstbeitragsgrundlage `hoechst`, ist es der
    verhältnismäßige Anteil der Einkünfte an den Gesamteinkünften von `hoechst` (abgerundet, Lesart); sonst die
    Beitragsgrundlage selbst. `none`, wenn die Gesamteinkünfte null sind und ein Anteil nicht bestimmt ist. -/
def bglPv (hoechst bglFsvg bglGewerbe eFsvg eGewerbe : Nat) : Option Nat :=
  if bglFsvg + bglGewerbe ≤ hoechst then some bglFsvg
  else if eFsvg + eGewerbe = 0 then none
  else some (hoechst * eFsvg / (eFsvg + eGewerbe))

/-- Beispiel (§ 7, VwGH 2013/08/0264): das Verhältnis der *Einkünfte* bestimmt den Anteil, nicht das der Beitragsgrundlagen
    (Beitragsgrundlagen 6 000 und 4 000 Euro, Einkünfte 3 000 und 7 000 Euro: Anteil 2 425,50 Euro); sind beide Einkünfte null
    und die Summe der Beitragsgrundlagen über der Höchstbeitragsgrundlage, bestimmt das Modell keinen Anteil (`none`). -/
theorem bglPv_einkuenfte_beispiel :
    bglPv GSVG.Beitragsgrundlage.hbgMonat2026 600000 400000 300000 700000 = some 242550 ∧
    bglPv GSVG.Beitragsgrundlage.hbgMonat2026 600000 400000 0 0 = none := by decide

/-- Beispiel: Höchstbeitragsgrundlage 2026 (8 085 Euro), Beitragsgrundlagen und Einkünfte 6 000 und 4 000 Euro im Monat: der Anteil
    nach dem FSVG ist 4 851 Euro; liegt die Summe genau auf der Höchstbeitragsgrundlage, bleibt es bei der Beitragsgrundlage
    (beide Seiten der Grenze). -/
theorem bglPv_beispiel :
    bglPv GSVG.Beitragsgrundlage.hbgMonat2026 600000 400000 600000 400000 = some 485100 ∧
    bglPv GSVG.Beitragsgrundlage.hbgMonat2026 600000 208500 600000 208500 = some 600000 ∧
    bglPv GSVG.Beitragsgrundlage.hbgMonat2026 600000 208501 600000 208501 = some 599999 := by decide

/-- § 7: Die Beitragsgrundlage nach dem FSVG ist nie höher als die Höchstbeitragsgrundlage, wenn die Beitragsgrundlage der
    freiberuflichen Tätigkeit selbst sie nicht übersteigt. -/
theorem bglPv_hoechstens_hoechst (hoechst bf bg ef eg x : Nat) (hb : bf ≤ hoechst)
    (h : bglPv hoechst bf bg ef eg = some x) : x ≤ hoechst := by
  unfold bglPv at h
  split at h
  · simp at h; omega
  · split at h
    · simp at h
    · simp at h
      subst h
      exact Nat.div_le_of_le_mul (by
        have : 0 < ef + eg := by omega
        calc hoechst * ef ≤ hoechst * (ef + eg) := Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
          _ = (ef + eg) * hoechst := Nat.mul_comm _ _)

/-- § 7: Die Anteile nach dem FSVG und nach dem Gewerblichen Sozialversicherungsgesetz zusammen überschreiten die
    Höchstbeitragsgrundlage nicht (jeder Anteil abgerundet; Lesart des Rechenwegs, siehe Annahme 3). -/
theorem anteile_summe_hoechstens_hoechst (hoechst ef eg : Nat) :
    hoechst * ef / (ef + eg) + hoechst * eg / (ef + eg) ≤ hoechst := by
  by_cases h : ef + eg = 0
  · have h1 : ef = 0 := by omega
    have h2 : eg = 0 := by omega
    subst h1; subst h2; simp
  · calc hoechst * ef / (ef + eg) + hoechst * eg / (ef + eg)
        ≤ (hoechst * ef + hoechst * eg) / (ef + eg) := Nat.div_add_div_le_add_div
      _ = hoechst * (ef + eg) / (ef + eg) := by rw [Nat.mul_add]
      _ = hoechst := Nat.mul_div_cancel _ (by omega)

/-! ## § 6: Beginn und Ende der Pflichtversicherung -/

/-- Der Monatserste des Monats von `d` (§ 6 Abs 1 Z 1). -/
def monatserster (d : Datum) : Datum := ⟨d.jahr, d.monat, 1⟩

/-- Der dem Tag `d` folgende Monatserste (§ 6 Abs 1 Z 3). -/
def folgemonatserster (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- Der Letzte des Kalendermonats von `d` (§ 6 Abs 2 Z 1 und 2). -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Der Letzte des Kalendermonats, der dem Monat von `d` vorangeht (§ 6 Abs 2 Z 3). -/
def vormonatsletzter (d : Datum) : Datum := Datum.vortag (monatserster d)

/-- § 6 Abs 1 Z 1: Beginn mit dem Ersten des Kalendermonats, in dem der maßgebliche Sachverhalt eingetreten ist. -/
def beginnZ1 (sachverhalt : Datum) : Datum := monatserster sachverhalt

/-- § 6 Abs 1 Z 2: Beginn mit dem Tag des Wegfalls des Ausnahmegrundes nach § 5 Z 1 oder 4. -/
def beginnZ2 (wegfall : Datum) : Datum := wegfall

/-- § 6 Abs 1 Z 3: Beginn mit dem Tag des Wegfalls des Ausnahmegrundes nach § 5 Z 2, wenn er auf einen Monatsersten fällt, sonst
    mit dem folgenden Monatsersten. -/
def beginnZ3 (wegfall : Datum) : Datum := if wegfall.tag = 1 then wegfall else folgemonatserster wegfall

/-- § 6 Abs 2 Z 1: Ende mit dem Letzten des Kalendermonats, in dem der Sachverhalt weggefallen ist. -/
def endeZ1 (wegfall : Datum) : Datum := monatsletzter wegfall

/-- § 6 Abs 2 Z 2: Ende bei Eintritt des Ausnahmegrundes nach § 5 Z 1 oder 4 mit dem Letzten des Eintrittsmonats. -/
def endeZ2 (eintritt : Datum) : Datum := monatsletzter eintritt

/-- § 6 Abs 2 Z 3: Ende bei Eintritt des Ausnahmegrundes nach § 5 Z 2 mit dem Letzten des Vormonats. -/
def endeZ3 (eintritt : Datum) : Datum := vormonatsletzter eintritt

/-- § 6 Abs 1 Z 3: Fällt der Wegfall auf einen Monatsersten, beginnt die Pflichtversicherung an diesem Tag; fällt er auf den
    zweiten Tag des Monats, erst am nächsten Monatsersten (beide Seiten der Grenze). -/
theorem beginn_z3_beispiele :
    beginnZ3 ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ beginnZ3 ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ ∧
    beginnZ3 ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ ∧ beginnZ3 ⟨2027, 1, 1⟩ = ⟨2027, 1, 1⟩ := by decide

/-- § 6 Abs 1 Z 1: Beginn am Monatsersten, auch bei Eintritt am Monatsletzten. -/
theorem beginn_z1_beispiele :
    beginnZ1 ⟨2027, 3, 31⟩ = ⟨2027, 3, 1⟩ ∧ beginnZ1 ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ := by decide

/-- § 6 Abs 2 Z 2 und Z 3 im Vergleich: Tritt die Ausnahme am 15. März 2028 (Schaltjahr) ein, endet die Pflichtversicherung bei
    Z 1 oder 4 am 31. März, bei Z 2 aber schon am 29. Februar; Eintritt am 1. Jänner 2027: 31. Jänner gegenüber 31. Dezember 2026. -/
theorem ende_z3_beispiele :
    endeZ2 ⟨2028, 3, 15⟩ = ⟨2028, 3, 31⟩ ∧ endeZ3 ⟨2028, 3, 15⟩ = ⟨2028, 2, 29⟩ ∧
    endeZ2 ⟨2027, 1, 1⟩ = ⟨2027, 1, 31⟩ ∧ endeZ3 ⟨2027, 1, 1⟩ = ⟨2026, 12, 31⟩ := by decide

/-- § 6 Abs 2 Z 1 im Beispiel: Wegfall des Sachverhalts am 1. oder am 28. Februar 2027 endet am 28. Februar. -/
theorem ende_z1_beispiele : endeZ1 ⟨2027, 2, 1⟩ = ⟨2027, 2, 28⟩ ∧ endeZ1 ⟨2027, 2, 28⟩ = ⟨2027, 2, 28⟩ := by decide

/-- § 6 Abs 1: Der Beginn nach Z 1 und nach Z 3 ist für jeden Tag ein Monatserster (bei Z 3 fällt der Wegfall entweder selbst auf
    einen Monatsersten oder der Beginn ist der folgende). -/
theorem beginn_ist_monatserster (d : Datum) : (beginnZ1 d).tag = 1 ∧ (beginnZ3 d).tag = 1 := by
  refine ⟨rfl, ?_⟩
  unfold beginnZ3 folgemonatserster
  split
  · assumption
  · split <;> rfl

/-- § 6 Abs 1 Z 3 gegenüber Z 2: Für denselben Tag (der kein Monatserster ist) beginnt die Pflichtversicherung nach Wegfall
    der Ausnahme Z 2 später als nach Wegfall der Ausnahme Z 1 oder 4 (Beispiel: 15. Mai 2027). -/
example : beginnZ2 ⟨2027, 5, 15⟩ = ⟨2027, 5, 15⟩ ∧ beginnZ3 ⟨2027, 5, 15⟩ = ⟨2027, 6, 1⟩ := by decide

end AustrianLawLean.FSVG.Beitrag
