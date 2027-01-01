import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UrhG.Schutzdauer

/-!
# Wer ist in Österreich geschützt? Werke, Ausländer, Staatsverträge, Schutzdauervergleich (§§ 94 bis 96, 99b UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 94 (`NOR12024502`), § 95 (`NOR12024503`), § 96 (`NOR12024504`), § 99b (`NOR12038428`), § 101 (`NOR12024510`).

Ergänzend gelesen: Berner Übereinkunft, Pariser Fassung (Gesetzesnummer `10002575`), Art. 3 (`NOR12032923`), Art. 5 (`NOR12032925`), Art. 7 Abs 8 (`NOR12032928`), Art. 18 (`NOR12032945`), Ratifikationsliste in § 0 (`NOR40272415`);
Welturheberrechtsabkommen, Pariser Fassung (Gesetzesnummer `10002576`), Art. IV (`NOR12032914`); EuGH 20. Oktober 1993, C-92/92 und C-326/92 (Phil Collins); EuGH 30. Juni 2005, C-28/04 (Tod's); 4 Ob 173/19y im Volltext.

Zitate:
* **§ 94 UrhG:** „Ein Werk genießt ohne Rücksicht darauf, ob und wo es erschienen ist, den urheberrechtlichen Schutz dieses Gesetzes, wenn der Urheber (§ 10, Absatz 1) oder ein Miturheber österreichischer Staatsbürger ist.“
* **§ 95 UrhG:** „Den urheberrechtlichen Schutz dieses Gesetzes genießen ferner alle nicht schon nach § 94 geschützten Werke, die im Inland erschienen sind, sowie die Werke der bildenden Künste, die Bestandteile oder Zugehör einer inländischen Liegenschaft sind.“
* **§ 96 Abs 1 Satz 1 UrhG:** „Für Werke ausländischer Urheber (§ 10 Abs. 1), die nicht nach § 94 oder nach § 95 geschützt sind, besteht der urheberrechtliche Schutz unbeschadet von Staatsverträgen unter der Voraussetzung, daß die Werke österreichischer Urheber auch in dem Staat, dem der ausländische Urheber angehört, in annähernd gleicher Weise geschützt sind, jedenfalls aber im selben Ausmaß wie die Werke der Angehörigen dieses Staates.“
* **§ 96 Abs 1 Satz 2 und 3 UrhG:** „Diese Gegenseitigkeit ist dann anzunehmen, wenn sie in einer Kundmachung des Bundesministers für Justiz im Hinblick auf die in dem betreffenden Staat bestehende Rechtslage festgestellt worden ist.“ „Darüber hinaus können die zuständigen Behörden die Gegenseitigkeit mit einem anderen Staat vertraglich vereinbaren, wenn dies zur Wahrung der Interessen von österreichischen Urhebern geboten erscheint.“
* **§ 96 Abs 2 UrhG:** „Für die Berechnung der Dauer des Schutzes, den ausländische Urheber für ihre Werke in Österreich nach dem Welturheberrechtsabkommen vom 6. September 1952, BGBl. Nr. 108/1957, oder nach dem Welturheberrechtsabkommen, revidiert am 24. Juli 1971, BGBl. Nr. 293/1982, genießen, sind ihre Art. IV Z 4 Abs. 1 bzw. Art. IV Abs. 4 lit. a anzuwenden.“
* **§ 99b UrhG:** „Für den Schutz nachgelassener Werke (§ 76b) gelten die Vorschriften der §§ 94 bis 96 entsprechend.“
* **§ 101 Abs 3 UrhG:** „Der durch Verordnung gewährte Gegenseitigkeitsschutz im Verhältnis zu fremden Staaten erstreckt sich auch auf den Schutz nach diesem Gesetze.“
* **Art. 7 Abs 8 Berner Übereinkunft:** „In allen Fällen richtet sich die Dauer nach dem Gesetz des Landes, in dem der Schutz beansprucht wird; jedoch überschreitet sie, sofern die Rechtsvorschriften dieses Landes nichts anderes bestimmen, nicht die im Ursprungsland des Werkes festgesetzte Dauer.“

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

**Art:** Unionsrecht. **Wortlaut:** § 94 nennt nur die österreichische Staatsbürgerschaft. **Rechtsprechung:** RS0121119 (EuGH Phil Collins): Angehörige anderer EU- und EWR-Staaten erhalten denselben Schutz. **Modell:** EWR-Angehörige wie Österreicher (`staatsbuergerschaftGenuegt`).

**Lesarten des Wortlauts**

* Staatsvertrag: § 96 Abs 1 sagt „unbeschadet von Staatsverträgen“. Ein Staatsvertrag und die Gegenseitigkeit stehen gleichrangig (RS0077127); beides genügt. Fehlen beide und die anderen Anknüpfungen, besteht der Schutz nicht, denn § 96 verlangt eine Voraussetzung. Ein unbekannter Staatsvertrag ergibt `offen`.
* Schutzfristenvergleich: Für EWR-Angehörige wäre ein Vergleich eine Ungleichbehandlung (C-92/92, C-28/04); er entfällt. Für andere gilt er, wenn der Schutz nur auf der Berner Übereinkunft oder dem Welturheberrechtsabkommen beruht. Beruht er auf dem Erscheinen in Österreich (§ 95), wird nicht verglichen (Lesart: Österreich ist dann Ursprungsland, Art. 5 Abs 4 RBÜ).
* § 99b verweist „entsprechend“ auf §§ 94 bis 96; auf den Veröffentlicher eines nachgelassenen Werkes ist `werkGeschuetzt` ebenso anzuwenden.

## Befunde

* Die Schutzdauer nach dem Vergleich ist nie länger als die österreichische (`urhg_vergleich_nie_laenger`).

## Annahmen

(1) Die Eingaben zur Staatsbürgerschaft meinen alle Urheber und Miturheber; leere Liste ergibt `offen`. (2) Das Ende des Ursprungslands wird als Jahr angegeben; die Schutzdauer des Auslands rechnet das Modul nicht. (3) Maßgebend ist das heutige Recht; Handlungen vor dem EWR-Beitritt (1. Jänner 1994) sind nicht geprüft.

## Nicht modelliert

* Welche Staaten welchen Verträgen angehören (außer dem Beispiel USA in der Ratifikationsliste), ob eine Kundmachung nach § 96 Abs 1 Satz 2 besteht, TRIPS, WIPO-Urheberrechtsvertrag, Rom-Abkommen.
* Was „annähernd gleicher Weise“ im Einzelfall verlangt (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 94 bis 96, 99b, 101 Abs 3 UrhG, Art. 3, 5, 7, 18 Berner Übereinkunft, OGH RS0121119, RS0073497 | `urhg_deutsche_wie_oesterreicher`, `urhg_us_roman`, `urhg_vergleich_nie_laenger`, `urhg_ohne_anknuepfung_kein_schutz`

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

/-- Berner Übereinkunft Art 3 Abs 1 und 2, Art 5 Abs 1 und Art 18 Abs 1: Schützt die Übereinkunft dieses Werk in Österreich? Verbandsangehöriger Urheber, gewöhnlicher Aufenthalt in einem Verbandsland oder erste
    (auch gleichzeitige) Veröffentlichung in einem Verbandsland; im Ursprungsland beim Inkrafttreten noch nicht gemeinfrei; Österreich ist nicht Ursprungsland. `nein` heißt nur: Die Übereinkunft hilft nicht. -/
def berneSchutz (verbandsAngehoeriger aufenthaltImVerband zuerstImVerbandVeroeffentlicht nochNichtGemeinfrei oesterreichIstUrsprungsland : Wertung) : Wertung :=
  und (und (oder verbandsAngehoeriger (oder aufenthaltImVerband zuerstImVerbandVeroeffentlicht)) nochNichtGemeinfrei) (nicht oesterreichIstUrsprungsland)

/-- Die Anknüpfungen für ein Werk. `staatsvertrag`: Ein Staatsvertrag verschafft den Schutz (etwa `berneSchutz`). `bildendeKunstAnLiegenschaft`: Werk der bildenden Künste, Bestandteil oder Zugehör einer inländischen Liegenschaft. -/
structure Werkfall where
  urheber : List Angehoerigkeit
  imInlandErschienen : Wertung
  bildendeKunstAnLiegenschaft : Wertung
  staatsvertrag : Wertung
  gegenseitigkeit : Wertung
  deriving DecidableEq, Repr

/-- §§ 94 bis 96: Ist das Werk in Österreich geschützt? Eine Anknüpfung genügt; fehlen alle, so besteht kein Schutz (§ 96 Abs 1 verlangt eine Voraussetzung). § 99b wendet das auf nachgelassene Werke entsprechend an.
    * @key 10001848/p95/t1
    * @key 10001848/p96/abs1/satz1
    * @key 10001848/p99b/t1 -/
def werkGeschuetzt (f : Werkfall) : Wertung :=
  oder (einUrheberGenuegt f.urheber) (oder f.imInlandErschienen (oder f.bildendeKunstAnLiegenschaft (oder f.staatsvertrag f.gegenseitigkeit)))

/-- § 96 Abs 2 mit Art. IV Z 4 WUA und Art. 7 Abs 8 RBÜ: Wann endet in Österreich der Schutz eines ausländischen Werkes? `ewrOderOesterreicher`: ein Urheber hat diese Staatsangehörigkeit (dann kein Vergleich).
    `nurDurchStaatsvertrag`: Der Schutz beruht allein auf einem der beiden Abkommen (nicht auf § 95). Dann endet er spätestens mit der Dauer im Ursprungsland (bei Art. IV WUA: im Staat der ersten Veröffentlichung).
    * @key 10001848/p96/abs2 -/
def endeNachVergleich (oesterreichEnde ursprungEnde : Nat) (ewrOderOesterreicher nurDurchStaatsvertrag : Wertung) : Spanne :=
  let kurz := min oesterreichEnde ursprungEnde
  match ewrOderOesterreicher, nurDurchStaatsvertrag with
  | .ja, _ => ⟨oesterreichEnde, oesterreichEnde⟩
  | .nein, .ja => ⟨kurz, kurz⟩
  | .nein, .nein => ⟨oesterreichEnde, oesterreichEnde⟩
  | .nein, .offen => ⟨kurz, oesterreichEnde⟩
  | .offen, .nein => ⟨oesterreichEnde, oesterreichEnde⟩
  | .offen, _ => ⟨kurz, oesterreichEnde⟩

/-- Der Schutz endet nie später als nach dem österreichischen Recht. -/
theorem urhg_vergleich_nie_laenger (a u : Nat) (x y : Wertung) :
    (endeNachVergleich a u x y).spaetestens ≤ a ∧ (endeNachVergleich a u x y).fruehestens ≤ a := by
  cases x <;> cases y <;> simp only [endeNachVergleich] <;> omega

/-- **Eine Deutsche in Wien:** Ein Werk, das nirgends erschienen ist, ist wie das eines Österreichers geschützt; Österreicher ebenso. -/
theorem urhg_deutsche_wie_oesterreicher :
    werkGeschuetzt ⟨[.ewr], nein, nein, nein, nein⟩ = ja ∧ werkGeschuetzt ⟨[.oesterreich], nein, nein, nein, nein⟩ = ja ∧
    werkGeschuetzt ⟨[.drittstaat, .ewr], nein, nein, nein, nein⟩ = ja ∧ werkGeschuetzt ⟨[.drittstaat, .drittstaat], nein, nein, nein, nein⟩ = nein ∧
    staatsbuergerschaftGenuegt .unbekannt = offen ∧ einUrheberGenuegt [] = offen ∧ einUrheberGenuegt [.unbekannt, .drittstaat] = offen := by decide

/-- **Ohne Anknüpfung kein Schutz,** jede für sich genügt. -/
theorem urhg_ohne_anknuepfung_kein_schutz :
    werkGeschuetzt ⟨[.drittstaat], nein, nein, nein, nein⟩ = nein ∧ werkGeschuetzt ⟨[.drittstaat], ja, nein, nein, nein⟩ = ja ∧
    werkGeschuetzt ⟨[.drittstaat], nein, ja, nein, nein⟩ = ja ∧ werkGeschuetzt ⟨[.drittstaat], nein, nein, ja, nein⟩ = ja ∧
    werkGeschuetzt ⟨[.drittstaat], nein, nein, nein, ja⟩ = ja ∧ werkGeschuetzt ⟨[.drittstaat], nein, nein, offen, nein⟩ = offen ∧
    gegenseitigkeit ja nein nein nein nein = ja ∧ gegenseitigkeit nein ja nein nein nein = ja ∧ gegenseitigkeit nein nein ja nein nein = ja ∧
    gegenseitigkeit nein nein nein ja ja = ja ∧ gegenseitigkeit nein nein nein ja nein = nein ∧ gegenseitigkeit nein nein nein nein ja = nein ∧
    gegenseitigkeit nein nein nein offen ja = offen := by decide

/-- **Roman aus den USA:** Die USA stehen in der Ratifikationsliste der Berner Übereinkunft; das Werk ist geschützt. Bei Österreich als Ursprungsland, gemeinfrei im Ursprungsland beim Beitritt oder ohne Verbandsbezug
    hilft die Übereinkunft nicht. Stirbt die Autorin 1970 und endet der US-Schutz 2000, endet er in Österreich mit 2000 statt 2040. -/
theorem urhg_us_roman :
    werkGeschuetzt ⟨[.drittstaat], nein, nein, berneSchutz ja nein nein ja nein, nein⟩ = ja ∧ berneSchutz nein ja nein ja nein = ja ∧ berneSchutz nein nein ja ja nein = ja ∧ berneSchutz nein nein nein ja nein = nein ∧
    berneSchutz ja nein nein nein nein = nein ∧ berneSchutz ja nein nein ja ja = nein ∧
    endeNachVergleich (Schutzdauer.endeNachTod 1970) 2000 nein ja = ⟨2000, 2000⟩ ∧ endeNachVergleich 2040 2000 ja ja = ⟨2040, 2040⟩ ∧
    endeNachVergleich 2040 2000 nein nein = ⟨2040, 2040⟩ ∧ endeNachVergleich 2040 2000 nein offen = ⟨2000, 2040⟩ ∧ endeNachVergleich 2040 2000 offen ja = ⟨2000, 2040⟩ ∧
    endeNachVergleich 2040 2000 offen offen = ⟨2000, 2040⟩ ∧ endeNachVergleich 2040 2000 offen nein = ⟨2040, 2040⟩ ∧ endeNachVergleich 2040 2050 nein ja = ⟨2040, 2040⟩ := by decide

end AustrianLawLean.UrhG.Geltungsbereich
