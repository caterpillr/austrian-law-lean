import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.Auskunft
import AustrianLawLean.UrhG.Urheber

/-!
# Urheberrecht: Folgerechtsvergütung beim Weiterverkauf von Kunst (§ 16b UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 16b (`NOR40115802`, seit 14. Jänner 2010).

Historisch: § 16b (`NOR40074742`), in Kraft vom 1. Jänner 2006 bis 13. Jänner 2010 (Mindestverkaufspreis 3.000 Euro, sonst wie heute); § 60 (`NOR40074748`) mit dem
damaligen Abs 2.

Ergänzend gelesen: Urheberrechtsgesetz-Novelle 2005 (BGBl. I Nr. 22/2006), Art I Z 7, Art III Abs 2 und Art IV Abs 1; Urheberrechtsgesetz-Novelle 2009 (BGBl. I Nr. 2/2010).

Zitate:
* **§ 16b Abs 1 UrhG:** „4% von den ersten 50.000 EUR, 3% von den weiteren 150.000 EUR, 1% von den weiteren 150.000 EUR, 0,5% von den weiteren 150.000 EUR, 0,25% von
  allen weiteren Beträgen; die Vergütung beträgt insgesamt jedoch höchstens 12.500 EUR.“
* **§ 16b Abs 2 Satz 1 UrhG:** „Der Anspruch auf Folgerechtsvergütung steht nur zu, wenn der Verkaufspreis mindestens 2.500 EUR beträgt und an der Veräußerung ein
  Vertreter des Kunstmarkts – wie ein Auktionshaus, eine Kunstgalerie oder ein sonstiger Kunsthändler - als Verkäufer, Käufer oder Vermittler beteiligt ist; diese
  Personen haften als Bürge und Zahler, soweit sie nicht selbst zahlungspflichtig sind.“
* **§ 16b Abs 2 Satz 2 bis 4 UrhG:** „Auf den Anspruch kann im Voraus nicht verzichtet werden. Der Anspruch kann auch durch Verwertungsgesellschaften geltend
  gemacht werden; im Übrigen ist der Anspruch unveräußerlich. § 23 Abs. 1 gilt sinngemäß.“
* **§ 16b Abs 4 UrhG:** „Ein Anspruch auf Folgerechtsvergütung steht nicht zu, wenn der Verkäufer das Werk vor weniger als drei Jahren vom Urheber erworben hat
  und der Verkaufspreis 10.000 EUR nicht übersteigt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §16b" --gericht Justiz`: fünf Rechtssätze, vier davon zur Ausstellungsvergütung in der alten Fassung und einer (RS0118904) zur
Aufhebung des damaligen § 16b durch die Novelle 2000. Zum heutigen Folgerecht ist unter der Norm nichts verzeichnet; auch die Volltextsuche (Justiz) nach ‚Folgerecht
Kunstwerk Weiterveräußerung‘ fand nichts.

## Geltung

* Das Folgerecht des § 16b gibt es für Weiterveräußerungen ab dem 1. Jänner 2006 (BGBl. I Nr. 22/2006, Art III Abs 1). Nach Art IV Abs 1 gilt es auch für früher
  geschaffene Werke. Für frühere Weiterveräußerungen folgt aus § 16b kein Anspruch.
* Vom 1. Jänner 2006 bis zum 31. Dezember 2011 endete das Folgerecht „mit dem Tod des Urhebers“, bei mehreren Urhebern mit dem Tod des letztlebenden
  Miturhebers (§ 60 Abs 2; Außerkrafttreten zuerst mit 31. Dezember 2009, durch BGBl. I Nr. 2/2010 auf 31. Dezember 2011 verschoben). Eine Weiterveräußerung in
  dieser Zeit nach dem Tod brachte den Erben nichts.
* Lücke vom 1. bis 13. Jänner 2010: Die Verlängerung wurde erst am 13. Jänner 2010 kundgemacht, als § 60 Abs 2 mit 31. Dezember 2009 schon außer Kraft getreten war.
  Ob sie zurückwirkt, sagt der Text nicht: Für diese Tage ist der Anspruch nach dem Tod `offen`.
* Mindestverkaufspreis: 3.000 Euro bis 13. Jänner 2010, seither 2.500 Euro.

## Annahmen

* Beträge in Cent; die Vergütung wird in Zehntausendstel Cent gerechnet. Ob und wie auf volle Cent gerundet wird, sagt das Gesetz nicht: `verguetung` gibt dann
  die Spanne vom abgerundeten zum aufgerundeten Cent.
* Der Verkaufspreis ist der ohne Steuern (Abs 1).
* Das Werk ist eines, dessen Urheber oder Rechtsnachfolger in Österreich Schutz genießt; bei ausländischen Urhebern hängt er nach §§ 94 ff von Erscheinungsort,
  Staatsvertrag oder Gegenseitigkeit ab (nicht gerechnet).
* Abs 4: „vor weniger als drei Jahren“ gerechnet ab dem Tag des Erwerbs; am dritten Jahrestag sind es nicht mehr weniger als drei Jahre.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16b UrhG, § 60 Abs 2 in der Fassung 2006 bis 2011 | `urhg_hoechstbetrag_ab_zwei_millionen`, `urhg_unter_2500_kein_anspruch`, `urhg_folgerecht_tod_vor_2012`, `urhg_auskunft_bei_anspruch`

namespace AustrianLawLean.UrhG.Folgerecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn)
open AustrianLawLean.UrhG.Geldansprueche (Betrag)

/-- Höchstbetrag in Zehntausendstel Cent (12.500 Euro). -/
def hoechstbetrag : Nat := 12500 * 100 * 10000

/-- § 16b Abs 2 Satz 1: Mindestverkaufspreis in Cent (2.500 Euro), seit 14. Jänner 2010. -/
def mindestpreisCent : Nat := 250000

/-- Mindestverkaufspreis in Cent nach der Fassung 2006 bis 13. Jänner 2010 (3.000 Euro). -/
def mindestpreisAltCent : Nat := 300000

/-- Der am Verkaufstag geltende Mindestverkaufspreis. -/
def mindestpreisAm (tag : Datum) : Nat := if tag.toTag < (Datum.mk 2010 1 14).toTag then mindestpreisAltCent else mindestpreisCent

/-- § 16b Abs 1: die Staffel in Zehntausendstel Cent, gedeckelt. Stufen in Cent: 50.000, dann je 150.000 Euro weiter.
    @key 10001848/p16b/abs1 -/
def staffel (preisCent : Nat) : Nat :=
  min hoechstbetrag
    (min preisCent 5000000 * 400 + min (preisCent - 5000000) 15000000 * 300 + min (preisCent - 20000000) 15000000 * 100 +
     min (preisCent - 35000000) 15000000 * 50 + (preisCent - 50000000) * 25)

/-- Die Stufengrenzen: 50.000, 200.000, 350.000, 500.000 und 2.000.000 Euro. -/
theorem urhg_folgerecht_staffel_stufen :
    staffel 250000 = 100000000 ∧ staffel 5000000 = 2000000000 ∧ staffel 5000100 = 2000030000 ∧ staffel 20000000 = 6500000000 ∧ staffel 20000100 = 6500010000 ∧
    staffel 35000000 = 8000000000 ∧ staffel 35000100 = 8000005000 ∧ staffel 50000000 = 8750000000 ∧ staffel 50000100 = 8750002500 ∧
    staffel 200000000 = 12500000000 := by decide +kernel

theorem urhg_hoechstbetrag_ab_zwei_millionen :
    staffel 199999900 < hoechstbetrag ∧ staffel 200000000 = hoechstbetrag ∧ staffel 300000000 = hoechstbetrag := by decide +kernel

/-- Der Verkauf. `erwerbVomUrheber`: Tag, an dem der Verkäufer das Werk vom Urheber erworben hat (`none`: nicht vom Urheber erworben). -/
structure Verkauf where
  preisCent : Nat
  /-- § 16b Abs 1: Werk der bildenden Künste (nicht etwa ein Noten- oder Romanmanuskript). -/
  werkDerBildendenKunst : Wertung
  /-- Original im Sinn des Abs 3 (`original`). -/
  original : Wertung
  /-- Weiterveräußerung nach der ersten Veräußerung durch den Urheber. -/
  nachErsterVeraeusserungDurchUrheber : Wertung
  schutzLaeuft : Wertung
  /-- War am Verkaufstag der Urheber, bei mehreren der letztlebende Miturheber, schon gestorben? Wirkt nur bei Verkäufen von 2006 bis 2011. -/
  letzterUrheberVerstorben : Wertung
  kunstmarktBeteiligt : Wertung
  tag : Datum
  erwerbVomUrheber : Option Datum

/-- § 16b Abs 4: Verkäufer hat vor weniger als drei Jahren vom Urheber erworben und der Preis übersteigt 10.000 Euro nicht.
    @key 10001848/p16b/abs4 -/
def ausnahmeJungerErwerb (tag : Datum) (erwerbVomUrheber : Option Datum) (preisCent : Nat) : Bool :=
  match erwerbVomUrheber with
  | some e => decide (tag.toTag < (e.plusJahre 3).toTag) && decide (preisCent ≤ 1000000)
  | none => false

theorem urhg_junger_erwerb_ausnahme :
    ausnahmeJungerErwerb ⟨2027, 3, 1⟩ (some ⟨2025, 3, 2⟩) 1000000 = true ∧ ausnahmeJungerErwerb ⟨2027, 3, 1⟩ (some ⟨2025, 3, 2⟩) 1000001 = false ∧
    ausnahmeJungerErwerb ⟨2027, 3, 1⟩ (some ⟨2024, 3, 1⟩) 500000 = false ∧ ausnahmeJungerErwerb ⟨2027, 2, 28⟩ (some ⟨2024, 3, 1⟩) 500000 = true ∧
    ausnahmeJungerErwerb ⟨2027, 3, 1⟩ none 500000 = false := by decide +kernel

/-- § 60 Abs 2 (Fassung 2006 bis 2011): War das Folgerecht am Verkaufstag durch den Tod des (letzten) Urhebers beendet? Vom 1. bis 13. Jänner 2010 nach dem Tod
    offen (Abschnitt Geltung). -/
def durchTodBeendet (tag : Datum) (letzterUrheberVerstorben : Wertung) : Wertung :=
  if (Datum.mk 2011 12 31).toTag < tag.toTag then nein
  else if (Datum.mk 2010 1 1).toTag ≤ tag.toTag ∧ tag.toTag ≤ (Datum.mk 2010 1 13).toTag then und offen letzterUrheberVerstorben
  else letzterUrheberVerstorben

/-- § 16b Abs 1, 2 Satz 1 und 4, § 60 Abs 2 (Fassung 2006 bis 2011): Besteht der Anspruch? Vor 2006 folgt aus § 16b keiner. Fehlt der Mindestpreis oder die
    Beteiligung des Kunstmarkts, greift Abs 4 oder war der (letzte) Urheber bei einem Verkauf bis 2011 schon gestorben, ist er ausgeschlossen.
    @key 10001848/p16b/abs2/satz1
    * @key 10001848/art4@NOR40074752/abs1 -/
def anspruch (v : Verkauf) : Anspruchsfolge :=
  if v.tag.toTag < (Datum.mk 2006 1 1).toTag then .nichtAusDieser
  else if v.preisCent < mindestpreisAm v.tag then .ausgeschlossen
  else if ausnahmeJungerErwerb v.tag v.erwerbVomUrheber v.preisCent then .ausgeschlossen
  else
    match durchTodBeendet v.tag v.letzterUrheberVerstorben, v.kunstmarktBeteiligt with
    | .ja, _ => .ausgeschlossen
    | _, .nein => .ausgeschlossen
    | t, m => folgtWenn (und v.werkDerBildendenKunst (und v.original (und v.nachErsterVeraeusserungDurchUrheber (und v.schutzLaeuft (und m (nicht t))))))

/-- Die Vergütung in Cent. -/
def verguetung (v : Verkauf) : Betrag :=
  match anspruch v with
  | .besteht =>
    if staffel v.preisCent % 10000 = 0 then .betrag (staffel v.preisCent / 10000)
    else .spanne (staffel v.preisCent / 10000) (staffel v.preisCent / 10000 + 1)
  | .ausgeschlossen | .nichtAusDieser => .nichtAusDieser
  | .offen => .offen

/-- Ein Bild, Verkauf in einer Galerie, Werk geschützt. -/
def galerieverkauf (preisCent : Nat) : Verkauf :=
  ⟨preisCent, ja, ja, ja, ja, nein, ja, ⟨2027, 2, 1⟩, none⟩

theorem urhg_unter_2500_kein_anspruch :
    anspruch (galerieverkauf 249999) = .ausgeschlossen ∧ anspruch (galerieverkauf 250000) = .besteht ∧ verguetung (galerieverkauf 249999) = .nichtAusDieser := by
  decide +kernel

theorem urhg_folgerecht_verguetung_beispiele :
    verguetung (galerieverkauf 250000) = .betrag 10000 ∧ verguetung (galerieverkauf 10000000) = .betrag 350000 ∧ verguetung (galerieverkauf 250001) = .spanne 10000 10001 ∧
    verguetung (galerieverkauf 300000000) = .betrag 1250000 ∧
    anspruch { galerieverkauf 300000 with kunstmarktBeteiligt := nein } = .ausgeschlossen ∧
    anspruch { galerieverkauf 300000 with kunstmarktBeteiligt := offen } = .offen ∧
    anspruch { galerieverkauf 300000 with original := nein } = .nichtAusDieser ∧
    anspruch { galerieverkauf 300000 with nachErsterVeraeusserungDurchUrheber := nein } = .nichtAusDieser ∧
    anspruch { galerieverkauf 300000 with schutzLaeuft := nein } = .nichtAusDieser ∧
    verguetung { galerieverkauf 300000 with original := offen } = .offen ∧
    anspruch { galerieverkauf 300000 with erwerbVomUrheber := some ⟨2026, 1, 1⟩ } = .ausgeschlossen ∧
    anspruch { galerieverkauf 300000 with werkDerBildendenKunst := nein } = .nichtAusDieser ∧
    anspruch { galerieverkauf 300000 with werkDerBildendenKunst := offen } = .offen := by
  decide +kernel

/-- Vorfassung und Tod: Grenzen am 31. Dezember 2005, 31. Dezember 2009, 13. und 14. Jänner 2010, 31. Dezember 2011. -/
theorem urhg_folgerecht_tod_vor_2012 :
    anspruch { galerieverkauf 300000 with tag := ⟨2005, 12, 31⟩ } = .nichtAusDieser ∧ anspruch { galerieverkauf 300000 with tag := ⟨2006, 1, 1⟩ } = .besteht ∧
    anspruch { galerieverkauf 299999 with tag := ⟨2006, 1, 1⟩ } = .ausgeschlossen ∧ anspruch { galerieverkauf 299999 with tag := ⟨2010, 1, 13⟩ } = .ausgeschlossen ∧
    anspruch { galerieverkauf 250000 with tag := ⟨2010, 1, 14⟩ } = .besteht ∧ anspruch { galerieverkauf 250000 with tag := ⟨2010, 1, 13⟩ } = .ausgeschlossen ∧
    anspruch { galerieverkauf 300000 with letzterUrheberVerstorben := ja, tag := ⟨2006, 1, 1⟩ } = .ausgeschlossen ∧
    anspruch { galerieverkauf 300000 with letzterUrheberVerstorben := ja, tag := ⟨2009, 12, 31⟩ } = .ausgeschlossen ∧
    anspruch { galerieverkauf 300000 with letzterUrheberVerstorben := ja, tag := ⟨2010, 1, 1⟩ } = .offen ∧
    anspruch { galerieverkauf 300000 with letzterUrheberVerstorben := ja, tag := ⟨2010, 1, 13⟩ } = .offen ∧
    anspruch { galerieverkauf 300000 with tag := ⟨2010, 1, 13⟩ } = .besteht ∧
    anspruch { galerieverkauf 300000 with letzterUrheberVerstorben := ja, tag := ⟨2010, 1, 14⟩ } = .ausgeschlossen ∧
    anspruch { galerieverkauf 300000 with letzterUrheberVerstorben := ja, tag := ⟨2011, 12, 31⟩ } = .ausgeschlossen ∧
    anspruch { galerieverkauf 300000 with letzterUrheberVerstorben := ja, tag := ⟨2012, 1, 1⟩ } = .besteht ∧
    anspruch { galerieverkauf 300000 with letzterUrheberVerstorben := offen, tag := ⟨2011, 12, 31⟩ } = .offen ∧
    anspruch { galerieverkauf 300000 with letzterUrheberVerstorben := offen, tag := ⟨2012, 1, 1⟩ } = .besteht := by
  decide +kernel

/-- § 16b Abs 3: Als Original gilt das selbst geschaffene Werkstück (Z 1), das Stück einer begrenzten, autorisierten Auflage (Z 2) oder ein sonst als Original
    angesehenes (Z 3).
    @key 10001848/p16b/abs3/satz1
    @key 10001848/p16b/abs3/z1
    @key 10001848/p16b/abs3/z2
    @key 10001848/p16b/abs3/z3 -/
def original (selbstGeschaffen begrenzteAutorisierteAuflage sonstAlsOriginalAngesehen : Wertung) : Wertung :=
  oder selbstGeschaffen (oder begrenzteAutorisierteAuflage sonstAlsOriginalAngesehen)

theorem urhg_original_beispiele :
    original ja nein nein = ja ∧ original nein ja nein = ja ∧ original nein nein ja = ja ∧ original nein nein nein = nein ∧ original nein offen nein = offen := by decide

/-- § 16b Abs 2 Satz 1 zweiter Halbsatz: Der beteiligte Vertreter des Kunstmarkts haftet als Bürge und Zahler, soweit er nicht selbst zahlungspflichtig ist. Ohne
    Anspruch (`anspruch`) keine Haftung.
    @key 10001848/p16b/abs2/satz1 -/
def haftetAlsBuerge (a : Anspruchsfolge) (vertreterBeteiligt selbstZahlungspflichtig : Wertung) : Wertung :=
  match a with
  | .besteht => und vertreterBeteiligt (nicht selbstZahlungspflichtig)
  | .offen => und offen (und vertreterBeteiligt (nicht selbstZahlungspflichtig))
  | .ausgeschlossen | .nichtAusDieser => nein

theorem urhg_buergschaft_beispiele :
    haftetAlsBuerge .besteht ja nein = ja ∧ haftetAlsBuerge .besteht ja ja = nein ∧ haftetAlsBuerge .besteht nein nein = nein ∧
    haftetAlsBuerge .offen ja nein = offen ∧ haftetAlsBuerge .offen ja ja = nein ∧ haftetAlsBuerge .ausgeschlossen ja nein = nein ∧
    haftetAlsBuerge .nichtAusDieser ja nein = nein := by decide

/-- § 16b Abs 2 Satz 2: Kann auf den Anspruch verzichtet werden? Für den Verzicht im Nachhinein sagt die Norm nichts.
    @key 10001848/p16b/abs2/satz2 -/
def verzichtWirksam (imVoraus : Bool) : Wertung := if imVoraus then nein else offen

theorem urhg_kein_verzicht_im_voraus : verzichtWirksam true = nein ∧ verzichtWirksam false = offen := by decide

/-- Ein Übergang von Todes wegen (§ 23 Abs 1). -/
inductive Todesfall where
  | erbfolge
  /-- Sondernachfolger in Erfüllung einer auf den Todesfall getroffenen Anordnung. -/
  | sondernachfolgeVonTodesWegen
  deriving DecidableEq, Repr

/-- Wie der Anspruch weitergehen soll. -/
inductive Weitergabe where
  | geltendmachungDurchVerwertungsgesellschaft
  | veraeusserung
  | todesfall (t : Todesfall)
  deriving DecidableEq, Repr

/-- § 16b Abs 2 Satz 3 und 4: Über Verwertungsgesellschaften geltend zu machen; im Übrigen unveräußerlich; § 23 Abs 1 (Vererbung) sinngemäß.
    @key 10001848/p16b/abs2/satz3
    @key 10001848/p16b/abs2/satz4 -/
def uebertragbar : Weitergabe → Wertung
  | .geltendmachungDurchVerwertungsgesellschaft => ja
  | .veraeusserung => nein
  | .todesfall _ => ja

theorem urhg_uebertragbar_beispiele :
    uebertragbar .geltendmachungDurchVerwertungsgesellschaft = ja ∧ uebertragbar .veraeusserung = nein ∧ uebertragbar (.todesfall .erbfolge) = ja ∧
    uebertragbar (.todesfall .sondernachfolgeVonTodesWegen) = ja := by decide

/-- § 87b Abs 4: Berechtigt ist, wem der Folgerechtsanspruch zusteht. -/
def auskunftBerechtigt : Anspruchsfolge → Wertung
  | .besteht => ja
  | .ausgeschlossen | .nichtAusDieser => nein
  | .offen => offen

/-- Besteht der Anspruch, ist ein Vertreter des Kunstmarkts beteiligt und wird rechtzeitig verlangt, besteht auch die Auskunft nach § 87b Abs 4. -/
theorem urhg_auskunft_bei_anspruch (v : Verkauf) (h : anspruch v = .besteht) (hm : v.kunstmarktBeteiligt = ja) :
    Auskunft.folgerechtAuskunft v.kunstmarktBeteiligt (auskunftBerechtigt (anspruch v)) ja = .besteht := by
  rw [h, hm]; rfl

theorem urhg_auskunft_ohne_anspruch_beispiel :
    Auskunft.folgerechtAuskunft ja (auskunftBerechtigt (anspruch (galerieverkauf 249999))) ja = .nichtAusDieser ∧
    anspruch (galerieverkauf 300000) = .besteht ∧ auskunftBerechtigt .offen = offen ∧ auskunftBerechtigt .ausgeschlossen = nein ∧ auskunftBerechtigt .nichtAusDieser = nein := by
  decide +kernel

end AustrianLawLean.UrhG.Folgerecht
