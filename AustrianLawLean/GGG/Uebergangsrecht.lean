import AustrianLawLean.ZPO.Uebergang1994Bis2001
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsbestimmungen zum GGG

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 7 (`NOR40137632`),
Art. 5 § 1 (`NOR40144777`), Art. 10 (`NOR40130218`), Art. 1 (`NOR40200805`), Art. 4 (`NOR40192716`), Art. 8 (`NOR40248546`),
Art. 9 (`NOR40254327`), Art. 12 (`NOR40229314`), Art. 17 § 6 (`NOR40155725`), Art. 3 (`NOR12160273`), Art. 3 (`NOR40047086`),
Art. 4 § 2 (`NOR12160264`), Art. 5 (`NOR12160315`), Art. 5 (`NOR40114603`), Art. 7 (`NOR12160313`), Art. 8 (`NOR12160300`),
Art. 10 § 2 (`NOR12160304`), Art. 12 (`NOR12160363`), Art. 13 (`NOR40024004`), Art. 17 (`NOR12160383`), Art. 18 § 1
(`NOR40109629`), Art. 18 § 4 (`NOR40109630`), Art. 18 § 8 (`NOR40013513`), Art. 23 (`NOR12160272`), Art. 31 (`NOR40047085`),
Art. 32 (`NOR12160364`), Art. 33 (`NOR40007698`), Art. 41 (`NOR12160260`).

Jede Übergangsregel knüpft an ein eigenes Ereignis an (Anspruch begründet, Klage eingelangt, Eintragung vorgenommen, Antrag
gestellt). `Regel` nennt je Regel das Ereignis, `neueFassung` sagt, ob die neue Fassung für das Ereignis am Tag `tag` gilt. Der Tag
des Anspruchs ist der nach § 2 (Modul `Gebuehrenpflicht`).

Zitate:
* **Art. 41 Z 7 GGG (BGBl. Nr. 343/1989):** „Anzuwenden sind auf Verfahren, in denen die Klagen bei Gericht angebracht werden“,
  lit a „nach dem 31. Juli 1989 … XXXVI Z 5 (§ 31 GGG) und 7 (Anmerkungen zu den TP 1, 2, 3 und 4 GGG)“, lit c „nach dem
  30. Juni 1991 … XXXVI Z 6 (Anm. 2a zur TP 1 GGG)“.
* **Art. 12 Abs 12 GGG (BGBl. I Nr. 114/1997):** „Art. VIII Z 7 (Tarifpost 10 GGG) ist anzuwenden, wenn das Firmenbuchgericht die
  Eintragung nach dem 31. Dezember 1994 vorgenommen hat; ist zudem die Eingabe vor dem 1. Oktober 1997 beim Firmenbuchgericht
  eingelangt, so dürfen die Gebühren insgesamt den Betrag nicht übersteigen“, der nach der früheren Fassung zu entrichten war.
* **Art. 3 (BGBl. Nr. 694/1991):** „Es ist auf alle Schriften und Amtshandlungen anzuwenden, bezüglich deren der Anspruch auf die
  Gebühr nach dem Inkrafttreten dieses Bundesgesetzes begründet wird.“

## Befunde

**Befund:** Die alte TP 14 Z 1 gilt für Verfahren zur Anerkennung ausländischer Ehescheidungen, die vor März 2001 eingeleitet
wurden; zwischen März und Juni 2001 ist es offen (`ggg_art18p8_zwischenraum_offen`).

## Lesarten

* Art. 18 § 8 (BGBl. I Nr. 135/2000) spricht vom Verfahren, das vor dem Inkrafttreten „dieses Bundesgesetzes“ eingeleitet wurde.
  Das Gesetz tritt am 1. Juli 2001 in Kraft, die Änderung des GGG aber schon am 1. März 2001 (Art. XVIII § 1 Abs 2). Für
  Verfahren dazwischen ist `alteTarifpost14Z1` offen.
* „Nach dem“ eines Stichtags: der Stichtag selbst zählt nicht. „Nach dem Inkrafttreten“ (BGBl. Nr. 694/1991): ab dem 1. Jänner 1992
  einschließlich.

## Rechtsprechung

Zu den Übergangsartikeln wurde keine eigene Abfrage beim RIS gemacht.

## Nicht modelliert

Reine Umsetzungshinweise, Vollziehungs-, Gleichbehandlungs-, Verweisungs- und Ausgangsgrundlagen-Klauseln tragen keine
Gebührenfolge; je Stelle unten begründet. Die mehrfach vergebenen Artikelnummern (Art. 3, 4, 5, 7, 8, 12) sind nur durch die
Dokumentnummer zu unterscheiden.

* @nicht-modelliert art7@NOR40137632/t1: Vollziehungsklausel
* @nicht-modelliert art10/t1: Umsetzungshinweis (Richtlinie 2009/109/EG)
* @nicht-modelliert art1/t1: Umsetzungshinweis (Richtlinie (EU) 2015/2366)
* @nicht-modelliert art4/t1: Umsetzungshinweis (Richtlinie 2012/17/EU)
* @nicht-modelliert art8@NOR40248546/t1: Umsetzungshinweis (Richtlinie (EU) 2019/1151)
* @nicht-modelliert art9/t1: Umsetzungshinweis (Richtlinie (EU) 2019/2121)
* @nicht-modelliert art12@NOR40229314/t1: Notifikationshinweis
* @nicht-modelliert art17p6/t1: geschlechtsneutrale Ausdrücke
* @nicht-modelliert art5@NOR40114603/z1/satz1: geschlechtsneutrale Ausdrücke
* @nicht-modelliert art5@NOR40114603/z1/satz2: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art18p1/t1: geschlechtsneutrale Ausdrücke
* @nicht-modelliert art18p4/t1: Übergangsregel zu Ehepakten ohne Gebührenfolge im GGG
* @nicht-modelliert art4p2/t1: dynamische Verweisung
* @nicht-modelliert art5@NOR12160315/t1/satz1: Anmerkung (Inkrafttreten)
* @nicht-modelliert art5@NOR12160315/abs3: Ausgangsgrundlage der Indexierung (§ 31a), ohne Betrag oder Verfahrensfolge
* @nicht-modelliert art5@NOR12160315/abs4/satz1: dynamische Verweisung
* @nicht-modelliert art5@NOR12160315/abs4/satz2: Anmerkung (Vollziehung)
* @nicht-modelliert art8@NOR12160300/abs4: Konkursrecht (§ 147 KO), keine Gebühr
* @nicht-modelliert art8@NOR12160300/abs5: Handels- und Gesellschaftsrecht (Geschäftsjahre), keine Gebühr
* @nicht-modelliert art8@NOR12160300/abs6: Ausgangsgrundlage der Indexierung, ohne Betrag
* @nicht-modelliert art12@NOR12160363/t1/satz1: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art12@NOR12160363/abs13: Ausgangsgrundlage der Indexierung, ohne Betrag
* @nicht-modelliert art13/z1/satz2: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art3@NOR40047086/t1: Ermächtigung zu organisatorischen und personellen Maßnahmen vor dem Inkrafttreten, ohne
  Gebührenfolge
* @nicht-modelliert art13/s1/satz1: Vorschreibung in Euro (Währung, keine Gebührenfolge)
* @nicht-modelliert art13/t1: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art23/t1/satz1: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art23/abs14/satz2: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art32/t1/satz1: Anmerkung (Inkrafttreten)
* @nicht-modelliert art32/z3: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art32/z9/satz2: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art41/z1/satz2: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art41/z5/satz2: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art41/z7/litb: andere Gesetze (JN, ZPO)
* @nicht-modelliert art41/z7/litd: andere Gesetze (JN, ZPO)
* @nicht-modelliert art41/z7/lite/satz1: andere Gesetze (JN, ZPO)
* @nicht-modelliert art41/z7/lite/satz2: Anmerkung zu anderen Vorschriften
* @nicht-modelliert art33/abs1/z2: Gerichtliches Einbringungsgesetz, nicht GGG (Modul `ZPO.Uebergang1994Bis2001`)
* @nicht-modelliert art33/abs1/z3: andere Gesetze (Modul `ZPO.Uebergang1994Bis2001`)
* @nicht-modelliert art33/abs2: Ausgangsgrundlage der Indexierung, ohne Betrag oder Verfahrensfolge
* @nicht-modelliert art33/abs4/satz1: Auflassung der Einbringungsstellen (Organisation)
* @nicht-modelliert art33/abs4/satz2: Zuständigkeit der Einbringungsstelle (Organisation)
* @nicht-modelliert art33/abs4/satz3: anhängige Einbringungsverfahren (Organisation)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 5, Art. 41 GGG, Übergangsbestimmungen | `ggg_art41_anm2a_spaeter`, `ggg_art33_wie_zpo`, `ggg_art18p8_zwischenraum_offen`

namespace AustrianLawLean.GGG.Uebergangsrecht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Die Übergangsregeln des GGG mit ihrem Ereignis. -/
inductive Regel where
  /-- BGBl. Nr. 343/1989 (in Kraft 1. August 1989), Art. 41 Z 5: § 25 GGG, Datum der Entscheidung zweiter Instanz. -/
  | paragraph25
  /-- Art. 41 Z 7 lit a: § 31 und Anmerkungen zu TP 1 bis 4, Klage angebracht. -/
  | paragraph31UndAnmerkungen1989
  /-- Art. 41 Z 7 lit c: Anm 2a zur TP 1, Klage angebracht. -/
  | anmerkung2a
  /-- BGBl. Nr. 10/1991 (Art. 23 Abs 14): Art. XX, Anspruch begründet. -/
  | artikel20Von1991
  /-- BGBl. Nr. 694/1991 (Art. 3): Anspruch begründet. -/
  | novelle694
  /-- BGBl. Nr. 153/1994 (Art. 8 Abs 3 und 7): Verfahren eingeleitet (bei Wiederaufnahme des Konkurses der Beschlusstag). -/
  | novelle153
  /-- BGBl. Nr. 624/1994 (Art. 10 § 2): Klage eingelangt. -/
  | novelle624
  /-- BGBl. Nr. 25/1995 (Art. 7 Z 1): in Kraft 1. Mai 1995. -/
  | novelle25von1995
  /-- BGBl. I Nr. 114/1997 Art. VIII Z 1 bis 6 und 8: Anspruch begründet. -/
  | novelle114Insolvenz
  /-- BGBl. I Nr. 114/1997 Art. VIII Z 7 (TP 10): Eintragung vorgenommen. -/
  | novelle114Firmenbuch
  /-- BGBl. I Nr. 140/1997 (§ 31): Verfahrenshilfeantrag gestellt. -/
  | verfahrenshilfe140
  /-- BGBl. I Nr. 140/1997 (TP 10 I lit b Z 6 bis 8): Antrag beim Firmenbuchgericht eingelangt. -/
  | firmenbuch140
  /-- BGBl. I Nr. 106/1999 (§ 10): Klage, Antrag, Rechtsmittel, Exekutionsantrag oder Grundbuchsgesuch angebracht. -/
  | paragraph10von1999
  /-- BGBl. I Nr. 106/1999 (Art. 17 Z 1): die Änderungen außer Z 4, 5 und 11 (diese ab 1. Oktober 1999). -/
  | novelle106Rest
  /-- BGBl. Nr. 153/1994 (Art. 8 Abs 2): Art. I Z 3 lit b und Z 6, ab 1. Jänner 1995. -/
  | novelle153Z3bZ6
  /-- BGBl. I Nr. 26/2000 (Art. 33 Abs 1 Z 1): § 21 Abs 4. -/
  | paragraph21Abs4
  /-- BGBl. I Nr. 26/2000 (Art. 33 Abs 3): Anspruch begründet. -/
  | novelle26von2000
  /-- BGBl. I Nr. 131/2001 (Art. 13 Z 1): in Kraft 1. Jänner 2002 (Euro). -/
  | euro2002
  deriving DecidableEq, Repr

/-- Ab welchem Tag (einschließlich) die neue Fassung für das Ereignis gilt.
    @key 10002667/art41/z1/satz1, art41/z5/satz1, art41/z7/satz1, art41/z7/lita, art41/z7/litc, art23/abs14/satz1
    @key 10002667/art3@NOR12160273/t1/satz1, art3@NOR12160273/t1/satz2, art8@NOR12160300/abs1, art8@NOR12160300/abs2, art8@NOR12160300/abs3/satz1
    @key 10002667/art8@NOR12160300/abs3/satz2, art8@NOR12160300/abs7, art10p2/t1, art7@NOR12160313/z1, art12@NOR12160363/abs12/satz1
    @key 10002667/art32/z9/satz1, art32/z19, art17/z1, art17/z2, art13/z1/satz1, art33/abs1/satz1, art33/abs1/z1, art33/abs3 -/
def ab : Regel → Datum
  | .paragraph25 => ⟨1990, 1, 1⟩
  | .paragraph31UndAnmerkungen1989 => ⟨1989, 8, 1⟩
  | .anmerkung2a => ⟨1991, 7, 1⟩
  | .artikel20Von1991 => ⟨1991, 1, 2⟩
  | .novelle694 => ⟨1992, 1, 1⟩
  | .novelle153 => ⟨1994, 3, 1⟩
  | .novelle624 => ⟨1995, 1, 1⟩
  | .novelle25von1995 => ⟨1995, 5, 1⟩
  | .novelle114Insolvenz => ⟨1997, 10, 1⟩
  | .novelle114Firmenbuch => ⟨1995, 1, 1⟩
  | .verfahrenshilfe140 => ⟨1998, 1, 1⟩
  | .firmenbuch140 => ⟨1998, 1, 1⟩
  | .paragraph10von1999 => ⟨1999, 10, 1⟩
  | .novelle106Rest => ⟨2000, 1, 1⟩
  | .novelle153Z3bZ6 => ⟨1995, 1, 1⟩
  | .paragraph21Abs4 => ⟨2001, 1, 1⟩
  | .novelle26von2000 => ⟨2000, 6, 1⟩
  | .euro2002 => ⟨2002, 1, 1⟩

/-- Gilt die neue Fassung für das Ereignis am Tag `tag`? -/
def neueFassung (r : Regel) (tag : Datum) : Bool := Datum.le (ab r) tag

/-- Art. 13 Z 4 und 5 und Schlussteil (BGBl. I Nr. 131/2001): Bis 30. Juni 2002 (einschließlich) konnten Kostenmarken
    rückverkauft, Freistempelmaschinen vorgeführt und Wertkarten zurückgestellt werden; die Kostenmarken mussten bis Ende 2001
    unverwendet sein.
    @key 10002667/art13/z4, art13/z5, art13/s1/satz2 -/
def eurofristRechtzeitig (vorgang : Datum) (unverwendetBisEnde2001 : Bool) (kostenmarke : Bool) : Bool :=
  Datum.le vorgang ⟨2002, 6, 30⟩ && (!kostenmarke || unverwendetBisEnde2001)

/-- Art. 12 Abs 12 Satz 2 (BGBl. I Nr. 114/1997): TP 10 neu bei Eintragung nach dem 31. Dezember 1994; ist die Eingabe vor dem
    1. Oktober 1997 eingelangt, höchstens der nach der früheren Fassung geschuldete Betrag. Ohne neue Fassung die alte Gebühr.
    @key 10002667/art12@NOR12160363/abs12/satz2 -/
def firmenbuchGebuehr1997 (eintragung eingabe : Datum) (neu alt : Nat) : Nat :=
  if neueFassung .novelle114Firmenbuch eintragung then (if Datum.lt eingabe ⟨1997, 10, 1⟩ then min neu alt else neu) else alt

/-- Art. 12 Abs 12 Satz 3: Kein Eingabengebühr-Anfall für ein Rechtsmittel in Firmenbuchsachen, wenn die Entscheidung auf einem
    vor dem 1. Oktober 1997 eingebrachten Antrag beruht. Für spätere Anträge und andere Rechtsmittel sagt die Regel nichts
    (keine Antwort).
    @key 10002667/art12@NOR12160363/abs12/satz3 -/
def rechtsmittelEingabenfrei (rechtsmittelInFirmenbuchsache : Bool) (antrag : Datum) : Option Bool :=
  if rechtsmittelInFirmenbuchsache && Datum.lt antrag ⟨1997, 10, 1⟩ then some true else none

/-- Art. 32 Z 20 (BGBl. I Nr. 140/1997): Zu viel entrichtete Gebühren aus der rückwirkenden Anwendung der TP 10
    (`uebermassAusRueckwirkendemTarif`) für Ansprüche vor dem 1. Oktober 1997 gibt es nur auf Antrag zurück (auch nach
    Zahlungsauftrag). Sonst keine Antwort.
    @key 10002667/art32/z20 -/
def rueckzahlungNurAufAntrag (uebermassAusRueckwirkendemTarif : Bool) (anspruch : Datum) : Option Bool :=
  if uebermassAusRueckwirkendemTarif && Datum.lt anspruch ⟨1997, 10, 1⟩ then some true else none

/-- Art. 7 Z 3 (BGBl. Nr. 25/1995): § 65 EheG und TP 12 lit c Z 3 GGG gelten weiter für vor dem 7. November 1994 anhängig
    gemachte Verfahren.
    @key 10002667/art7@NOR12160313/z3 -/
def altesEheRechtWeiter (anhaengig : Datum) : Bool := Datum.lt anhaengig ⟨1994, 11, 7⟩

/-- Art. 18 § 8 (BGBl. I Nr. 135/2000): TP 14 Z 1 alt für Verfahren zur Anerkennung einer ausländischen Entscheidung über den
    Bestand einer Ehe (`anerkennungsverfahren`), die vor dem Inkrafttreten eingeleitet wurden. Vor dem 1. März 2001: ja; ab dem
    1. Juli 2001: nein; dazwischen offen (siehe Lesarten). Für andere Verfahren keine Antwort.
    @key 10002667/art18p8/t1 -/
def alteTarifpost14Z1 (anerkennungsverfahren : Bool) (eingeleitet : Datum) : Option Wertung :=
  if !anerkennungsverfahren then none
  else if Datum.lt eingeleitet ⟨2001, 3, 1⟩ then some .ja
  else if Datum.le ⟨2001, 7, 1⟩ eingeleitet then some .nein
  else some .offen

theorem ggg_art18p8_zwischenraum_offen : alteTarifpost14Z1 true ⟨2001, 3, 1⟩ = some .offen := by decide

/-- Art. 5 Abs 2 (BGBl. Nr. 521/1995): § 31a Abs 2 für die Stufe über 5 Millionen Schilling nicht für Ansprüche vor dem
    Inkrafttreten der ersten Durchführungsverordnung (`verordnung`: dieser Tag, `none`: unbekannt).
    @key 10002667/art5@NOR12160315/abs2/satz1 -/
def indexierungStufeUeber5Mio (anspruch : Datum) (verordnung : Option Datum) : Option Bool :=
  verordnung.map (fun v => Datum.le v anspruch)

/-- Die Ermächtigungen, Verordnungen schon vorher zu erlassen. -/
inductive Ermaechtigung where
  /-- Art. 5 § 1 (BGBl. I Nr. 1/2013). -/
  | bgbl2013
  /-- Art. 5 Abs 2 Satz 2 (BGBl. Nr. 521/1995): Wirkung frühestens 1. Oktober 1995. -/
  | bgbl521von1995
  /-- Art. 7 Z 2 (BGBl. Nr. 25/1995): ab der Kundmachung, Wirkung frühestens mit dem Gesetz. -/
  | bgbl25von1995
  /-- Art. 31 (BGBl. I Nr. 112/2003): ab dem Folgetag der Kundmachung, Wirkung frühestens 1. Jänner 2005. -/
  | bgbl112von2003
  deriving DecidableEq, Repr

/-- Darf die Verordnung erlassen am `erlassen` und wirksam am `wirksam` sein? `kundmachung`: Kundmachung des Gesetzes,
    `inKraft`: dessen Inkrafttreten.
    @key 10002667/art5p1/t1/satz1, art5p1/t1/satz2, art5p1/t1/satz3, art31/t1/satz1, art31/t1/satz2
    @key 10002667/art7@NOR12160313/z2/satz1, art7@NOR12160313/z2/satz2, art5@NOR12160315/abs2/satz2 -/
def verordnungZulaessig (e : Ermaechtigung) (kundmachung inKraft erlassen wirksam : Datum) : Bool :=
  match e with
  | .bgbl2013 => Datum.lt kundmachung erlassen && Datum.le inKraft wirksam
  | .bgbl521von1995 => Datum.le ⟨1995, 10, 1⟩ wirksam
  | .bgbl25von1995 => Datum.le kundmachung erlassen && Datum.le inKraft wirksam
  | .bgbl112von2003 => Datum.lt kundmachung erlassen && Datum.le ⟨2005, 1, 1⟩ wirksam

theorem ggg_art41_anm2a_spaeter : ab .paragraph31UndAnmerkungen1989 = ⟨1989, 8, 1⟩ ∧ ab .anmerkung2a = ⟨1991, 7, 1⟩ :=
  ⟨rfl, rfl⟩

open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang) in
open AustrianLawLean.ZPO.UebergangRegel AustrianLawLean.ZPO.Uebergang1994Bis2001 in
/-- Die Regel zu Art. 33 Abs 3 ist dieselbe, die für die ZPO (`ZPO.Uebergang1994Bis2001`) gerechnet ist. -/
theorem ggg_art33_wie_zpo (t : KalenderTag) :
    (art33Abs3.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .gebuehrenanspruchBegruendet t .nein =
      if neueFassung .novelle26von2000 t.1 then .besteht else .nichtGeregelt) := by
  have : neueFassung .novelle26von2000 t.1 = Datum.lt ⟨2000, 5, 31⟩ t.1 := by
    have h := t.2
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
    have tage : t.1.tag ≤ 31 := Nat.le_trans h.2 (by
      unfold Datum.tageImMonat
      split <;> (try split) <;> omega)
    rw [Bool.eq_iff_iff, neueFassung, ab, Datum.le_iff_schluessel _ _ (by decide) t.2,
      Datum.lt_iff_schluessel _ _ (by decide) t.2]
    simp only [Datum.schluessel]
    omega
  rw [this]
  simp [art33Abs3, Regel.geltung, Regel.nennt, Bereich.erfasst, Fenster.enthaelt, Fenster.nach, Regel.mitZusatz]

example : neueFassung .paragraph25 ⟨1990, 1, 1⟩ = true := by decide
example : neueFassung .paragraph25 ⟨1989, 12, 31⟩ = false := by decide
example : neueFassung .paragraph31UndAnmerkungen1989 ⟨1989, 8, 1⟩ = true := by decide
example : neueFassung .paragraph31UndAnmerkungen1989 ⟨1989, 7, 31⟩ = false := by decide
example : neueFassung .anmerkung2a ⟨1991, 7, 1⟩ = true := by decide
example : neueFassung .anmerkung2a ⟨1991, 6, 30⟩ = false := by decide
example : neueFassung .artikel20Von1991 ⟨1991, 1, 2⟩ = true := by decide
example : neueFassung .artikel20Von1991 ⟨1991, 1, 1⟩ = false := by decide
example : neueFassung .novelle694 ⟨1992, 1, 1⟩ = true := by decide
example : neueFassung .novelle694 ⟨1991, 12, 31⟩ = false := by decide
example : neueFassung .novelle153 ⟨1994, 3, 1⟩ = true := by decide
example : neueFassung .novelle153 ⟨1994, 2, 28⟩ = false := by decide
example : neueFassung .novelle624 ⟨1995, 1, 1⟩ = true := by decide
example : neueFassung .novelle624 ⟨1994, 12, 31⟩ = false := by decide
example : neueFassung .novelle25von1995 ⟨1995, 5, 1⟩ = true := by decide
example : neueFassung .novelle25von1995 ⟨1995, 4, 30⟩ = false := by decide
example : neueFassung .novelle114Insolvenz ⟨1997, 10, 1⟩ = true := by decide
example : neueFassung .novelle114Insolvenz ⟨1997, 9, 30⟩ = false := by decide
example : neueFassung .novelle114Firmenbuch ⟨1995, 1, 1⟩ = true := by decide
example : neueFassung .novelle114Firmenbuch ⟨1994, 12, 31⟩ = false := by decide
example : neueFassung .verfahrenshilfe140 ⟨1998, 1, 1⟩ = true := by decide
example : neueFassung .verfahrenshilfe140 ⟨1997, 12, 31⟩ = false := by decide
example : neueFassung .firmenbuch140 ⟨1998, 1, 1⟩ = true := by decide
example : neueFassung .firmenbuch140 ⟨1997, 12, 31⟩ = false := by decide
example : neueFassung .paragraph10von1999 ⟨1999, 10, 1⟩ = true := by decide
example : neueFassung .paragraph10von1999 ⟨1999, 9, 30⟩ = false := by decide
example : neueFassung .novelle26von2000 ⟨2000, 6, 1⟩ = true := by decide
example : neueFassung .novelle26von2000 ⟨2000, 5, 31⟩ = false := by decide
example : neueFassung .euro2002 ⟨2002, 1, 1⟩ = true := by decide
example : neueFassung .euro2002 ⟨2001, 12, 31⟩ = false := by decide
example : eurofristRechtzeitig ⟨2002, 6, 30⟩ true true = true := by decide
example : eurofristRechtzeitig ⟨2002, 7, 1⟩ true true = false := by decide
example : eurofristRechtzeitig ⟨2002, 6, 30⟩ false true = false := by decide
example : eurofristRechtzeitig ⟨2002, 6, 30⟩ false false = true := by decide
example : firmenbuchGebuehr1997 ⟨1995, 1, 1⟩ ⟨1997, 9, 30⟩ 500 300 = 300 := by decide
example : firmenbuchGebuehr1997 ⟨1995, 1, 1⟩ ⟨1997, 10, 1⟩ 500 300 = 500 := by decide
example : firmenbuchGebuehr1997 ⟨1995, 1, 1⟩ ⟨1997, 9, 30⟩ 300 500 = 300 := by decide
example : firmenbuchGebuehr1997 ⟨1994, 12, 31⟩ ⟨1997, 9, 30⟩ 500 300 = 300 := by decide
example : firmenbuchGebuehr1997 ⟨1994, 12, 31⟩ ⟨1998, 1, 1⟩ 500 700 = 700 := by decide
example : rechtsmittelEingabenfrei true ⟨1997, 9, 30⟩ = some true := by decide
example : rechtsmittelEingabenfrei true ⟨1997, 10, 1⟩ = none := by decide
example : rechtsmittelEingabenfrei false ⟨1997, 9, 30⟩ = none := by decide
example : rueckzahlungNurAufAntrag true ⟨1997, 9, 30⟩ = some true := by decide
example : rueckzahlungNurAufAntrag true ⟨1997, 10, 1⟩ = none := by decide
example : rueckzahlungNurAufAntrag false ⟨1997, 9, 30⟩ = none := by decide
example : altesEheRechtWeiter ⟨1994, 11, 6⟩ = true := by decide
example : altesEheRechtWeiter ⟨1994, 11, 7⟩ = false := by decide
example : alteTarifpost14Z1 true ⟨2001, 2, 28⟩ = some .ja := by decide
example : alteTarifpost14Z1 true ⟨2001, 6, 30⟩ = some .offen := by decide
example : alteTarifpost14Z1 true ⟨2001, 7, 1⟩ = some .nein := by decide
example : alteTarifpost14Z1 false ⟨2000, 1, 1⟩ = none := by decide
example : neueFassung .novelle106Rest ⟨2000, 1, 1⟩ = true := by decide
example : neueFassung .novelle106Rest ⟨1999, 12, 31⟩ = false := by decide
example : neueFassung .novelle153Z3bZ6 ⟨1995, 1, 1⟩ = true := by decide
example : neueFassung .novelle153Z3bZ6 ⟨1994, 12, 31⟩ = false := by decide
example : neueFassung .paragraph21Abs4 ⟨2001, 1, 1⟩ = true := by decide
example : neueFassung .paragraph21Abs4 ⟨2000, 12, 31⟩ = false := by decide
example : indexierungStufeUeber5Mio ⟨1995, 10, 1⟩ (some ⟨1995, 10, 1⟩) = some true := by decide
example : indexierungStufeUeber5Mio ⟨1995, 9, 30⟩ (some ⟨1995, 10, 1⟩) = some false := by decide
example : indexierungStufeUeber5Mio ⟨1995, 10, 1⟩ none = none := by decide
example : verordnungZulaessig .bgbl2013 ⟨2013, 1, 1⟩ ⟨2013, 6, 1⟩ ⟨2013, 1, 2⟩ ⟨2013, 6, 1⟩ = true := by decide
example : verordnungZulaessig .bgbl2013 ⟨2013, 1, 1⟩ ⟨2013, 6, 1⟩ ⟨2013, 1, 1⟩ ⟨2013, 6, 1⟩ = false := by decide
example : verordnungZulaessig .bgbl2013 ⟨2013, 1, 1⟩ ⟨2013, 6, 1⟩ ⟨2013, 1, 2⟩ ⟨2013, 5, 31⟩ = false := by decide
example : verordnungZulaessig .bgbl521von1995 ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ ⟨1995, 10, 1⟩ = true := by decide
example : verordnungZulaessig .bgbl521von1995 ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ ⟨1995, 1, 1⟩ ⟨1995, 9, 30⟩ = false := by decide
example : verordnungZulaessig .bgbl25von1995 ⟨1995, 2, 1⟩ ⟨1995, 5, 1⟩ ⟨1995, 2, 1⟩ ⟨1995, 5, 1⟩ = true := by decide
example : verordnungZulaessig .bgbl25von1995 ⟨1995, 2, 1⟩ ⟨1995, 5, 1⟩ ⟨1995, 1, 31⟩ ⟨1995, 5, 1⟩ = false := by decide
example : verordnungZulaessig .bgbl25von1995 ⟨1995, 2, 1⟩ ⟨1995, 5, 1⟩ ⟨1995, 2, 1⟩ ⟨1995, 4, 30⟩ = false := by decide
example : verordnungZulaessig .bgbl112von2003 ⟨2003, 12, 1⟩ ⟨2003, 12, 1⟩ ⟨2003, 12, 2⟩ ⟨2005, 1, 1⟩ = true := by decide
example : verordnungZulaessig .bgbl112von2003 ⟨2003, 12, 1⟩ ⟨2003, 12, 1⟩ ⟨2003, 12, 1⟩ ⟨2005, 1, 1⟩ = false := by decide
example : verordnungZulaessig .bgbl112von2003 ⟨2003, 12, 1⟩ ⟨2003, 12, 1⟩ ⟨2003, 12, 2⟩ ⟨2004, 12, 31⟩ = false := by decide

end AustrianLawLean.GGG.Uebergangsrecht
