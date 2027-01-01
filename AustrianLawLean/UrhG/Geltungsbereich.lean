import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UrhG.Schutzdauer

/-!
# Wer ist in Österreich geschützt? Werke, Ausländer, Staatsverträge, Schutzdauervergleich (§§ 94 bis 96, 99b UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 94 (`NOR12024502`), § 95 (`NOR12024503`), § 96 (`NOR12024504`), § 99b (`NOR12038428`), § 101 (`NOR12024510`).

Ergänzend gelesen: Berner Übereinkunft, Pariser Fassung (Gesetzesnummer `10002575`), Art. 3, Art. 4, Art. 5, Art. 7 Abs 8, Art. 18 und die Ratifikationsliste in § 0 (darunter USA, China, Schweiz, Brasilien);
Welturheberrechtsabkommen, Pariser Fassung (Gesetzesnummer `10002576`), Art. IV; EuGH 20. Oktober 1993, C-92/92 und C-326/92 (Phil Collins); EuGH 30. Juni 2005, C-28/04 (Tod's); EuGH 6. Juni 2002, C-360/00 (Ricordi); EuGH 24. Oktober 2024, C-227/23 (Kwantum, Tenor); RL 2001/29/EG Art. 2 bis 4, RL 2001/84/EG Art. 7, RL 2006/116/EG Art. 6 und 7 (`tools/cellar.py`);
4 Ob 173/19y und 4 Ob 166/25b (OGH 2026) im Volltext.

Zitate:
* **§ 94 UrhG:** „Ein Werk genießt ohne Rücksicht darauf, ob und wo es erschienen ist, den urheberrechtlichen Schutz dieses Gesetzes, wenn der Urheber (§ 10, Absatz 1) oder ein Miturheber österreichischer Staatsbürger ist.“
* **§ 95 UrhG:** „Den urheberrechtlichen Schutz dieses Gesetzes genießen ferner alle nicht schon nach § 94 geschützten Werke, die im Inland erschienen sind, sowie die Werke der bildenden Künste, die Bestandteile oder Zugehör einer inländischen Liegenschaft sind.“
* **§ 96 Abs 1 Satz 1 UrhG:** „Für Werke ausländischer Urheber (§ 10 Abs. 1), die nicht nach § 94 oder nach § 95 geschützt sind, besteht der urheberrechtliche Schutz unbeschadet von Staatsverträgen unter der Voraussetzung, daß die Werke österreichischer Urheber auch in dem Staat, dem der ausländische Urheber angehört, in annähernd gleicher Weise geschützt sind, jedenfalls aber im selben Ausmaß wie die Werke der Angehörigen dieses Staates.“
* **§ 96 Abs 1 Satz 2 und 3 UrhG:** „Diese Gegenseitigkeit ist dann anzunehmen, wenn sie in einer Kundmachung des Bundesministers für Justiz im Hinblick auf die in dem betreffenden Staat bestehende Rechtslage festgestellt worden ist.“ „Darüber hinaus können die zuständigen Behörden die Gegenseitigkeit mit einem anderen Staat vertraglich vereinbaren, wenn dies zur Wahrung der Interessen von österreichischen Urhebern geboten erscheint.“
* **§ 96 Abs 2 UrhG:** „Für die Berechnung der Dauer des Schutzes, den ausländische Urheber für ihre Werke in Österreich nach dem Welturheberrechtsabkommen vom 6. September 1952, BGBl. Nr. 108/1957, oder nach dem Welturheberrechtsabkommen, revidiert am 24. Juli 1971, BGBl. Nr. 293/1982, genießen, sind ihre Art. IV Z 4 Abs. 1 bzw. Art. IV Abs. 4 lit. a anzuwenden.“
* **§ 99b UrhG:** „Für den Schutz nachgelassener Werke (§ 76b) gelten die Vorschriften der §§ 94 bis 96 entsprechend.“
* **§ 101 Abs 3 UrhG:** „Der durch Verordnung gewährte Gegenseitigkeitsschutz im Verhältnis zu fremden Staaten erstreckt sich auch auf den Schutz nach diesem Gesetze.“
* **Art. 7 Abs 8 Berner Übereinkunft** (sinngemäß): Die Dauer richtet sich nach dem Recht des Schutzlandes; sofern dieses nichts anderes bestimmt, überschreitet sie nicht die Dauer im Ursprungsland.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen unter „UrhG §94“ (2 Treffer), „UrhG §95“ (2), „UrhG §96“ (9), „UrhG §98“ (2), `ris.py judikatur`, Justiz, am 29. Dezember 2026 und 1. Jänner 2027; alle Rechtssätze gelesen. VwGH und VfGH nicht abgefragt.
* **RS0121119** (4 Ob 47/06z; 4 Ob 173/19y, Volltext 2019 gelesen): »Die §§ 94 und 98 UrhG werden durch das unmittelbar anwendbare Diskriminierungsverbot nach Art 12 EG-V bzw Art 4 EWR-Abkommen modifiziert.« Urheber aus EU- und EWR-Staaten werden wie Österreicher behandelt.
* **RS0035088** (4 Ob 317/78): »Für die Klagslegitimation des Urhebers ist die Frage der Staatsbürgerschaft unerheblich, wenn das Werk im Inland erschienen ist.«
* **RS0073497** (4 Ob 413/81, Othello): Art. 7 RBÜ (Schutzfristenvergleich) ist in Österreich »unmittelbar anzuwendendes Recht«. RS0073507 und RS0077127 aus derselben Entscheidung; RS0077706 (Italien: nur die Staatsverträge) und RS0077130.
* **RS0105255, RS0077135** (3 Ob 462/54, 4 Ob 309/86), ebenso RS0077123: ein US-Bürger, ohne Prüfung im Einzelfall, ob der Schutz auch in den USA gewährt wird. Alte Entscheidungen zu einem Altfall; als Regel nicht gerechnet.
* **RS0077029** (4 Ob 3/92, Nintendo): Gegenseitigkeit ist im Provisorialverfahren vom Kläger zu bescheinigen.

## Spannungen

### EU-Gleichbehandlung gegen den Wortlaut „österreichischer Staatsbürger“

**Art:** Unionsrecht. **Wortlaut:** § 94 nennt nur die österreichische Staatsbürgerschaft. **Rechtsprechung:** RS0121119 (EuGH Phil Collins; Ricordi: auch wenn der Urheber vor dem Beitritt seines Staates gestorben ist): Angehörige anderer EU- und EWR-Staaten erhalten denselben Schutz. **Modell:** EWR-Angehörige wie Österreicher (`staatsbuergerschaftGenuegt`).

### Gegenseitigkeit und Staatsvertrag (§ 96) gegen die Richtlinie 2001/29/EG

**Art:** Unionsrecht. **Wortlaut:** § 96 Abs 1 schützt ausländische Werke, die weder nach § 94 noch nach § 95 geschützt sind, nur nach Staatsverträgen oder bei Gegenseitigkeit. **Rechtsprechung:** EuGH C-227/23 (Kwantum): Die Mitgliedstaaten dürfen die materielle Gegenseitigkeit des Art. 2 Abs 7 RBÜ nicht auf ein Werk der angewandten Kunst eines Drittstaatsangehörigen aus einem Drittstaat anwenden; die harmonisierten Rechte (Art. 2 und 4 der Richtlinie) kann nur der Unionsgesetzgeber beschränken. 4 Ob 166/25b (Rn 19) wendet die Richtlinie auf einen Kläger mit Wohnsitz in China an, ohne die §§ 94 bis 96 zu erörtern. **Modell:** Dass dasselbe für die Gegenseitigkeit nach § 96 und für das Recht der öffentlichen Wiedergabe gilt, ist ein Schluss daraus, keine entschiedene Frage: Wo die Anknüpfungen fehlen und es um ein harmonisiertes Recht (Vervielfältigung, Verbreitung, öffentliche Wiedergabe und Zugänglichmachung) geht, steht `offen` (`werkGeschuetzt`). Beim Folgerecht (RL 2001/84 Art. 7 Abs 1 erlaubt die Gegenseitigkeit) und bei anderen Rechten bleibt es beim Wortlaut.

### Schutzfristenvergleich gegen § 95 und Gegenseitigkeit

**Art:** Unionsrecht. **Wortlaut:** § 95 und § 96 Abs 1 sehen keinen Vergleich vor. RL 2006/116 Art. 7 Abs 1 verlangt ihn für Werke, deren Ursprungsland ein Drittland ist und deren Urheber kein Unionsbürger ist; eine Umsetzung im UrhG ist nicht gefunden, und eine Richtlinie allein verkürzt den Schutz zwischen Privaten nicht ohne Weiteres. **Modell:** Spanne zwischen der Dauer im Ursprungsland und der österreichischen. Abs 2 (Leistungsschutzrechte von Nicht-Unionsbürgern) und Abs 3 (Bestand vom 29. Oktober 1993) sind nicht gerechnet.

**Lesarten des Wortlauts**

* Staatsvertrag: § 96 Abs 1 sagt „unbeschadet von Staatsverträgen“. Ein Staatsvertrag und die Gegenseitigkeit stehen gleichrangig (RS0077127); beides genügt. RS0077706 betraf Italien: Dort richtete sich der Schutz nur nach den Verträgen, weil das Recht inhaltsgleich war. Ein unbekannter Staatsvertrag ergibt `offen`.
* Schutzfristenvergleich: Für EWR-Angehörige wäre ein Vergleich eine Ungleichbehandlung (C-92/92, C-28/04, C-360/00); er entfällt. Beruht der Schutz nur auf der Berner Übereinkunft oder dem Welturheberrechtsabkommen, wird verglichen (Art. 7 Abs 8 RBÜ ist unmittelbar anzuwenden, RS0073497). Ob auch bei Schutz nach § 95 oder Gegenseitigkeit verglichen wird, wenn das Ursprungsland ein Drittstaat ist, sagt das UrhG nicht (Spanne). RS0077127 betrifft nur das Nebeneinander, nicht die Dauer. Gleichzeitiges Erscheinen macht Österreich nicht notwendig zum Ursprungsland: Nach Art. 5 Abs 4 lit a ist es das Verbandsland mit der kürzesten Dauer.
* Art. 18 Abs 2 RBÜ (in Österreich durch Fristablauf frei: kein neuer Schutz) ist über die Abs 3 und 4 in der Durchführung den Ländern und Abkommen überlassen; ein Wiederaufleben nach Art VIII Abs 2 der UrhG-Novelle 1996 geht vor (`UrhG.Uebergang.fristNach1996`).
* Art. 4 RBÜ knüpft auch an den Hersteller eines Filmwerks und an Bauwerke und Werke an Grundstücken an; ein Österreich-Bezug sperrt nicht, weil Art. 5 Abs 3 Satz 2 dem, der nicht dem Ursprungsland angehört, dort die Inländerrechte gibt.
* § 99b verweist „entsprechend“ auf §§ 94 bis 96; auf den Veröffentlicher eines nachgelassenen Werkes ist `werkGeschuetzt` ebenso anzuwenden.

## Befunde

* Die Schutzdauer nach dem Vergleich ist nie länger als die österreichische (`urhg_vergleich_nie_laenger`).

## Annahmen

(1) Die Eingaben zur Staatsbürgerschaft meinen alle Urheber und Miturheber; leere Liste ergibt `offen`. (2) Das Ende im Ursprungsland wird als Jahr angegeben; welches Land das Ursprungsland ist (Art. 5 Abs 4) und wie lange dort geschützt wird, rechnet das Modul nicht. (3) Maßgebend ist das heutige Recht; Handlungen vor dem EWR-Beitritt (1. Jänner 1994) sind nicht geprüft.

## Nicht modelliert

* Welche Staaten welchen Verträgen angehören (außer dem Beispiel USA in der Ratifikationsliste), ob eine Kundmachung nach § 96 Abs 1 Satz 2 besteht, TRIPS, WIPO-Urheberrechtsvertrag, Rom-Abkommen.
* Was „annähernd gleicher Weise“ im Einzelfall verlangt (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 94 bis 96, 99b, 101 Abs 3 UrhG, Art. 3, 4, 5, 7, 18 Berner Übereinkunft, RL 2001/29, EuGH C-227/23, OGH RS0121119, RS0073497, 4 Ob 166/25b | `urhg_deutsche_wie_oesterreicher`, `urhg_us_roman`, `urhg_vergleich_nie_laenger`, `urhg_ohne_anknuepfung`

namespace AustrianLawLean.UrhG.Geltungsbereich

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.UrhG.Schutzdauer (Spanne)

/-- Staatsangehörigkeit eines Urhebers oder Miturhebers. `ewr`: ein anderer EU- oder EWR-Staat (nicht die Schweiz). -/
inductive Angehoerigkeit | oesterreich | ewr | drittstaat | unbekannt
  deriving DecidableEq, Repr

/-- § 94 mit RS0121119: Genügt diese Staatsangehörigkeit für den Schutz ohne Rücksicht auf das Erscheinen? EWR-Angehörige stehen Österreichern gleich (Art 4 EWR-Abkommen, Art 18 AEUV).
    * @key 10001848/p94/t1 -/
def staatsbuergerschaftGenuegt : Angehoerigkeit → Wertung
  | .oesterreich => ja
  | .ewr => ja
  | .drittstaat => nein
  | .unbekannt => offen

/-- § 94: Urheber oder ein Miturheber. Leere Liste: `offen`. -/
def einUrheberGenuegt : List Angehoerigkeit → Wertung
  | [] => offen
  | a :: [] => staatsbuergerschaftGenuegt a
  | a :: rest => oder (staatsbuergerschaftGenuegt a) (einUrheberGenuegt rest)

/-- § 96 Abs 1 Satz 1 bis 3 und § 101 Abs 3: Besteht Gegenseitigkeit mit dem Staat des ausländischen Urhebers? Eine Kundmachung (Satz 2), eine vertragliche Vereinbarung (Satz 3) oder eine ältere Verordnung
    (§ 101 Abs 3) genügt; sonst müssen österreichische Werke dort annähernd gleich und jedenfalls wie die der Angehörigen dieses Staates geschützt sein (Satz 1).
    * @key 10001848/p96/abs1/satz1
    * @key 10001848/p96/abs1/satz2
    * @key 10001848/p96/abs1/satz3
    * @key 10001848/p101/abs3 -/
def gegenseitigkeit (kundgemacht vertraglichVereinbart altVerordnung annaeherndGleich wieDortigeAngehoerige : Wertung) : Wertung :=
  oder kundgemacht (oder vertraglichVereinbart (oder altVerordnung (und annaeherndGleich wieDortigeAngehoerige)))

/-- Merkmale nach der Berner Übereinkunft. `artVier`: Filmwerk, dessen Hersteller Sitz oder gewöhnlichen Aufenthalt in einem Verbandsland hat, oder Bauwerk oder Kunst an einem Grundstück dort (Art 4).
    `fristInOesterreichAbgelaufen`: Eine dem Werk in Österreich früher zustehende Schutzfrist ist abgelaufen (nicht: es war hier nie geschützt). `wiederaufgelebt`: Art VIII Abs 2 UrhG-Novelle 1996 hat es wieder geschützt. -/
structure Berne where
  verbandsAngehoeriger : Wertung
  aufenthaltImVerband : Wertung
  zuerstImVerbandVeroeffentlicht : Wertung
  artVier : Wertung
  nichtGemeinfreiImUrsprungsland : Wertung
  fristInOesterreichAbgelaufen : Wertung
  wiederaufgelebt : Wertung
  deriving DecidableEq, Repr

/-- Berner Übereinkunft Art 3 Abs 1 und 2, Art 4, Art 5 Abs 1 und 3 und Art 18 Abs 1 und 2: Schützt die Übereinkunft dieses Werk in Österreich? Eine Anknüpfung (Art 3 oder 4), im Ursprungsland beim Inkrafttreten noch nicht
    gemeinfrei, und in Österreich nicht durch Fristablauf frei geworden (außer es lebt wieder auf). Dass Österreich Ursprungsland ist, sperrt nicht: Art 5 Abs 3 Satz 2 gibt dem Ausländer dort Inländerrechte, Österreicher schützt § 94.
    `nein` heißt nur: Die Übereinkunft hilft nicht. -/
def berneSchutz (f : Berne) : Wertung :=
  und (und (oder f.verbandsAngehoeriger (oder f.aufenthaltImVerband (oder f.zuerstImVerbandVeroeffentlicht f.artVier))) f.nichtGemeinfreiImUrsprungsland)
    (oder (nicht f.fristInOesterreichAbgelaufen) f.wiederaufgelebt)

/-- Die Anknüpfungen für ein Werk. `staatsvertrag`: Ein Staatsvertrag verschafft den Schutz (etwa `berneSchutz`). `bildendeKunstAnLiegenschaft`: Werk der bildenden Künste, Bestandteil oder Zugehör einer inländischen Liegenschaft. -/
structure Werkfall where
  urheber : List Angehoerigkeit
  imInlandErschienen : Wertung
  bildendeKunstAnLiegenschaft : Wertung
  staatsvertrag : Wertung
  gegenseitigkeit : Wertung
  deriving DecidableEq, Repr

/-- Welches Recht wird geltend gemacht? `harmonisiert`: Vervielfältigung, Verbreitung, öffentliche Wiedergabe oder Zugänglichmachung (RL 2001/29 Art 2 bis 4). `folgerecht` (RL 2001/84 erlaubt Gegenseitigkeit). `sonstiges`: alles andere. -/
inductive Recht | harmonisiert | folgerecht | sonstiges
  deriving DecidableEq, Repr

/-- Bei einem harmonisierten Recht ist eine Verneinung wegen fehlender Anknüpfung offen (C-227/23, Schluss auf § 96), sonst bleibt sie. -/
def unionsVorbehalt (harmonisiert : Bool) : Wertung → Wertung
  | .nein => if harmonisiert then offen else nein
  | w => w

/-- §§ 94 bis 96 nach dem Wortlaut: Besteht eine Anknüpfung (Staatsbürgerschaft, Erscheinen, Liegenschaft, Staatsvertrag, Gegenseitigkeit)? Eine genügt.
    * @key 10001848/p95/t1
    * @key 10001848/p96/abs1/satz1 -/
def anknuepfung (f : Werkfall) : Wertung :=
  oder (einUrheberGenuegt f.urheber) (oder f.imInlandErschienen (oder f.bildendeKunstAnLiegenschaft (oder f.staatsvertrag f.gegenseitigkeit)))

/-- §§ 94 bis 96 mit RL 2001/29: Ist das Werk für das Recht `r` in Österreich geschützt? Fehlt jede Anknüpfung, so besteht nach dem Wortlaut kein Schutz; für harmonisierte Rechte steht `offen`.
    § 99b wendet die §§ 94 bis 96 auf nachgelassene Werke entsprechend an.
    * @key 10001848/p99b/t1 -/
def werkGeschuetzt (r : Recht) (f : Werkfall) : Wertung := unionsVorbehalt (r == .harmonisiert) (anknuepfung f)

/-- § 96 Abs 2 mit Art. IV Z 4 WUA und Art. 7 Abs 8 RBÜ sowie RL 2006/116 Art 7 Abs 1: Wann endet in Österreich der Schutz eines ausländischen Werkes? `ewrOderOesterreicher`: ein Urheber hat diese Staatsangehörigkeit (dann kein Vergleich).
    `nurDurchStaatsvertrag`: Der Schutz beruht allein auf einem der beiden Abkommen; dann endet er spätestens mit der Dauer im Ursprungsland (bei Art. IV WUA: im Staat der ersten Veröffentlichung).
    `ursprungDrittstaat`: Ursprungsland außerhalb des EWR und nicht Österreich; dann ist bei Schutz nach § 95 oder Gegenseitigkeit die Spanne bis zur österreichischen Dauer offen (RL 2006/116 ist im UrhG nicht umgesetzt gefunden).
    * @key 10001848/p96/abs2 -/
def endeNachVergleich (oesterreichEnde ursprungEnde : Nat) (ewrOderOesterreicher nurDurchStaatsvertrag ursprungDrittstaat : Wertung) : Spanne :=
  let kurz := min oesterreichEnde ursprungEnde
  let voll : Spanne := ⟨oesterreichEnde, oesterreichEnde⟩
  let spanne : Spanne := ⟨kurz, oesterreichEnde⟩
  match ewrOderOesterreicher, nurDurchStaatsvertrag, ursprungDrittstaat with
  | .ja, _, _ => voll
  | .nein, .ja, _ => ⟨kurz, kurz⟩
  | _, .nein, .nein => voll
  | _, _, _ => spanne

/-- Der Schutz endet nie später als nach dem österreichischen Recht. -/
theorem urhg_vergleich_nie_laenger (a u : Nat) (x y z : Wertung) :
    (endeNachVergleich a u x y z).spaetestens ≤ a ∧ (endeNachVergleich a u x y z).fruehestens ≤ a := by
  cases x <;> cases y <;> cases z <;> simp only [endeNachVergleich] <;> omega

/-- **Eine Deutsche in Wien:** Ein Werk, das nirgends erschienen ist, ist wie das eines Österreichers geschützt. -/
theorem urhg_deutsche_wie_oesterreicher :
    werkGeschuetzt .sonstiges ⟨[.ewr], nein, nein, nein, nein⟩ = ja ∧ werkGeschuetzt .sonstiges ⟨[.oesterreich], nein, nein, nein, nein⟩ = ja ∧
    werkGeschuetzt .sonstiges ⟨[.drittstaat, .ewr], nein, nein, nein, nein⟩ = ja ∧ werkGeschuetzt .sonstiges ⟨[.drittstaat, .drittstaat], nein, nein, nein, nein⟩ = nein ∧
    staatsbuergerschaftGenuegt .unbekannt = offen ∧ einUrheberGenuegt [] = offen ∧ einUrheberGenuegt [.unbekannt, .drittstaat] = offen := by decide

/-- **Ohne Anknüpfung** besteht nach dem Wortlaut kein Schutz; jede für sich genügt. Bei harmonisierten Rechten ist die Verneinung offen. -/
theorem urhg_ohne_anknuepfung :
    anknuepfung ⟨[.drittstaat], nein, nein, nein, nein⟩ = nein ∧ anknuepfung ⟨[.drittstaat], ja, nein, nein, nein⟩ = ja ∧
    anknuepfung ⟨[.drittstaat], nein, ja, nein, nein⟩ = ja ∧ anknuepfung ⟨[.drittstaat], nein, nein, ja, nein⟩ = ja ∧
    anknuepfung ⟨[.drittstaat], nein, nein, nein, ja⟩ = ja ∧ anknuepfung ⟨[.drittstaat], nein, nein, offen, nein⟩ = offen ∧
    werkGeschuetzt .harmonisiert ⟨[.drittstaat], nein, nein, nein, nein⟩ = offen ∧ werkGeschuetzt .folgerecht ⟨[.drittstaat], nein, nein, nein, nein⟩ = nein ∧
    werkGeschuetzt .sonstiges ⟨[.drittstaat], nein, nein, nein, nein⟩ = nein ∧ werkGeschuetzt .harmonisiert ⟨[.drittstaat], ja, nein, nein, nein⟩ = ja ∧
    werkGeschuetzt .sonstiges ⟨[.drittstaat], nein, nein, offen, nein⟩ = offen ∧
    gegenseitigkeit ja nein nein nein nein = ja ∧ gegenseitigkeit nein ja nein nein nein = ja ∧ gegenseitigkeit nein nein ja nein nein = ja ∧
    gegenseitigkeit nein nein nein ja ja = ja ∧ gegenseitigkeit nein nein nein ja nein = nein ∧ gegenseitigkeit nein nein nein nein ja = nein ∧
    gegenseitigkeit nein nein nein offen ja = offen := by decide

/-- **Roman aus den USA:** Die USA stehen in der Ratifikationsliste; das Werk ist geschützt. Anknüpfungen sind auch Aufenthalt, erste Veröffentlichung und Art 4. Ist das Werk in Österreich durch Fristablauf frei und lebt es
    nicht wieder auf, hilft die Übereinkunft nicht. Stirbt die Autorin 1970 und endet der US-Schutz 2000, endet er bei Schutz nur nach dem Abkommen mit 2000 statt 2040. -/
theorem urhg_us_roman :
    werkGeschuetzt .sonstiges ⟨[.drittstaat], nein, nein, berneSchutz ⟨ja, nein, nein, nein, ja, nein, nein⟩, nein⟩ = ja ∧
    berneSchutz ⟨nein, ja, nein, nein, ja, nein, nein⟩ = ja ∧ berneSchutz ⟨nein, nein, ja, nein, ja, nein, nein⟩ = ja ∧ berneSchutz ⟨nein, nein, nein, ja, ja, nein, nein⟩ = ja ∧
    berneSchutz ⟨nein, nein, nein, nein, ja, nein, nein⟩ = nein ∧ berneSchutz ⟨ja, nein, nein, nein, nein, nein, nein⟩ = nein ∧
    berneSchutz ⟨ja, nein, nein, nein, ja, ja, nein⟩ = nein ∧ berneSchutz ⟨ja, nein, nein, nein, ja, ja, ja⟩ = ja ∧ berneSchutz ⟨ja, nein, nein, nein, ja, ja, offen⟩ = offen ∧
    endeNachVergleich (Schutzdauer.endeNachTod 1970) 2000 nein ja ja = ⟨2000, 2000⟩ ∧ endeNachVergleich 2040 2000 ja ja ja = ⟨2040, 2040⟩ ∧
    endeNachVergleich 2040 2000 nein nein nein = ⟨2040, 2040⟩ ∧ endeNachVergleich 2040 2000 nein nein ja = ⟨2000, 2040⟩ ∧ endeNachVergleich 2040 2000 nein nein offen = ⟨2000, 2040⟩ ∧
    endeNachVergleich 2040 2000 nein offen nein = ⟨2000, 2040⟩ ∧ endeNachVergleich 2040 2000 offen nein nein = ⟨2040, 2040⟩ ∧ endeNachVergleich 2040 2000 offen ja nein = ⟨2000, 2040⟩ ∧
    endeNachVergleich 2040 2000 offen nein ja = ⟨2000, 2040⟩ ∧ endeNachVergleich 2040 2050 nein ja ja = ⟨2040, 2040⟩ := by decide

end AustrianLawLean.UrhG.Geltungsbereich
