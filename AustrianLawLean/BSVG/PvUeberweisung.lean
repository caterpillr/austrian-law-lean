import AustrianLawLean.GSVG.PvUeberweisung
import AustrianLawLean.BSVG.Auszahlung

/-!
# BSVG: Wechsel in ein pensionsversicherungsfreies Dienstverhältnis und Ausscheiden (§§ 164 bis 169)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 164 (`NOR40120845`), § 165 (`NOR40034980`), § 166 (`NOR40027154`), § 167 (`NOR40146706`), § 168
(`NOR40050096`), § 169 (`NOR40006266`). Ergänzend gelesen: § 4a Abs 2 und § 73 BSVG, § 311 ASVG (geltende Fassung und die
Fassungen vom 1. Jänner 2007 und 1. August 2010) und aus den Schlussbestimmungen des BSVG die Übergangsregel zu § 164
Abs 3. BGBl. I Nr. 146/2026 ändert diese Paragraphen nicht.

Personenkreis: Versicherte der Pensionsversicherung der Bauern, die in ein pensionsversicherungsfreies Dienstverhältnis
wechseln oder daraus ausscheiden; kein Geburtsjahrgang.

**Vergleich mit dem GSVG:** §§ 164 bis 169 gleichen §§ 172 bis 177 GSVG bis auf die Verweise und die Liste der anrechenbaren
Monate. Zwei Verweise weichen ab: § 164 Abs 1a schließt Fälle des § 4a Abs 2 BSVG aus, § 164 Abs 3 verweist für die
Erstattung auf § 73 (Bezugsberechtigung beim Tod), den das Modell über `BSVG.Auszahlung.bezugsrang` rechnet. Gerechnetes ist
aus `GSVG.PvUeberweisung` importiert.

Zitate:
* **§ 164 Abs 1 BSVG:** „in der Höhe von je 7 v. H. der Berechnungsgrundlage gemäß Abs. 6 für jeden in der
  Pensionsversorgung bedingt oder unbedingt angerechneten Beitragsmonat“
* **§ 164 Abs 6 BSVG:** „35 vH der am Stichtag (Abs. 7) gemäß § 23 Abs. 9 geltenden Höchstbeitragsgrundlage“
* **§ 167 Abs 3 BSVG:** „In den Fällen des § 311 Abs. 3 lit. b und c des Allgemeinen Sozialversicherungsgesetzes kann der
  Dienstnehmer oder sein anspruchsberechtigter Hinterbliebener innerhalb der im § 168 angegebenen Frist“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze): `BSVG §164` bis `§169` je 0 Treffer. Volltext, VwGH, VfGH und BVwG nicht
abgefragt.

## Spannungen

### § 164 Abs 1a letzter Satz und § 4a Abs 2

**Art:** Ergänzung. **Wortlaut:** § 164 Abs 1a schließt seine ersten beiden Sätze ‚in den Fällen des § 4a Abs. 2‘ aus. § 4a
Abs 2 nennt die vor 2005 aufgenommenen nach 1954 Geborenen (Z 1) und gerade die nach 2004 oder nach § 136b BDG in ein solches
Dienstverhältnis Aufgenommenen (Z 2), betrifft aber nur die Pflichtversicherung aus Wehr- und Zivildienst und
Kindererziehung. Wörtlich gelesen bliebe vom Abs 1a nichts. **Rechtsprechung:** keine gefunden. **Modell:** ob ein Fall des
§ 4a Abs 2 vorliegt, ist Eingabe (offen als Voreinstellung).

### § 167 Abs 3 Satz 2: Verweis ins Leere

**Art:** Novelle. **Wortlaut:** „In den Fällen des § 311 Abs. 3 lit. b und c des Allgemeinen Sozialversicherungsgesetzes“.
§ 311 Abs 3 ASVG hat seit 1. August 2010 (BGBl. I Nr. 62/2010) keine Buchstaben mehr; die Fälle lit b und c (Austritt mit
Abfertigung, Abfertigung der Versorgungsansprüche) sind dort entfallen. **Modell:** wer danach zurückzahlen darf, ist nicht
gerechnet.

**Wortlautfragen ohne eigenen Rechtssatz**
* Bei Abs 1a nennt § 164 keinen eigenen Hundertsatz; der Betrag wird nur für Abs 1 gerechnet.
* § 164 Abs 5 nennt bei Gleichstand ‚den letzten Versicherungsmonat‘; das Modell nimmt den zuletzt erworbenen Monat
  überhaupt, auch wenn er nicht bei einem der gleichstehenden Träger liegt.

## Befunde

* **Der Überweisungsbetrag beträgt 7 vH je Beitragsmonat und 1 vH je Ersatzmonat (`bsvg_ueberweisung_satz`).**
* **Beiträge zurück gibt es auf Antrag (`bsvg_ueberweisung_erstattung`).**
* **Ausscheiden ohne Versorgung: der Dienstgeber zahlt zurück (`bsvg_ueberweisung_rueckzahlung`).**

## Annahmen und Lesarten

* Welche Monate nach lit a bis c anrechenbar sind, ist Eingabe: gezählt werden die vom Dienstgeber angerechneten.
* Die Höchstbeitragsgrundlage nach § 23 Abs 9 lit a ist der nach § 48 GSVG festgesetzte Betrag; Eingabe ist der Tageswert.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Die aus dem GSVG übernommenen Regeln tragen keine eigenen Mutanten.
Überlebend nur die Vertauschung in `aufgewertet` (Produkt), gleichwertig.

## Nicht modelliert

* @nicht-modelliert p164/abs1/lita: Aufzählung der Monate nach dem BSVG; die Anrechnung durch den Dienstgeber ist Eingabe.
* @nicht-modelliert p164/abs1/litb: Aufzählung der Monate nach dem ASVG; ebenso Eingabe.
* @nicht-modelliert p164/abs1/litc: Aufzählung der Monate nach dem GSVG; ebenso Eingabe.
* @nicht-modelliert p164/abs1/s1/satz2: Antragsrecht von Dienstgeber und Dienstnehmer; der Antrag ist Eingabe.
* @nicht-modelliert p164/abs2: Verweis auf den Begriff des § 308 Abs 2 ASVG; wer in ein solches Dienstverhältnis wechselt, ist Eingabe.
* @nicht-modelliert p167/abs3/satz2: Verweis auf § 311 Abs 3 lit b und c ASVG, die es seit 2010 nicht mehr gibt; wer zurückzahlen darf, ist offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 164 bis 169 BSVG (Überweisungsbetrag, Erstattung, Rückzahlung) | `bsvg_ueberweisung_satz`, `bsvg_ueberweisung_erstattung`, `bsvg_ueberweisung_rueckzahlung`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvUeberweisung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG (Ueberweisungsbetrag308.Versicherung)
open AustrianLawLean.ASVG.Ueberweisungsbetrag308 (Ueberweisungsstand)
open AustrianLawLean.GSVG.PvUeberweisung (Monate Beitragsart Faelligkeit Ausscheiden Rueckzahlung)
open AustrianLawLean.BSVG.Auszahlung (Rang)

/-! ## Überweisungsbetrag bei der Aufnahme (§ 164) -/

/-- § 164 Abs 1a Sätze 1 bis 3: Gilt die Regel für alle erworbenen Versicherungsmonate? Aufnahme nach 2004 mit ASVG- oder
    APG-Dienstrecht, oder Bundesbedienstete nach § 136b BDG; in den Fällen des § 4a Abs 2 nicht (Eingabe, siehe Spannungen).
    @key p164/abs1a/satz1
    @key p164/abs1a/satz2
    @key p164/abs1a/satz3 -/
def abs1a (aufnahme : Datum) (dienstrechtAsvgOderApg bdg136b : Bool) (fall4aAbs2 : Wertung) : Wertung :=
  GSVG.PvUeberweisung.abs1a aufnahme dienstrechtAsvgOderApg bdg136b fall4aAbs2

/-- § 164 Abs 1 und 1a: Für welche Monate zu leisten ist. Nach Abs 1 nur für die angerechneten und nur auf Antrag, nach Abs 1a
    für alle erworbenen.
    @key p164/abs1/satz1
    @key p164/abs1/s1/satz1 -/
def monate (a : Wertung) (antrag : Bool) (angerechnetB angerechnetE erworbenB erworbenE : Nat) : Monate :=
  GSVG.PvUeberweisung.monate a antrag angerechnetB angerechnetE erworbenB erworbenE

/-- § 164 Abs 6: Berechnungsgrundlage in Hundertsteln eines Cents: 35 vH der monatlichen Höchstbeitragsgrundlage am Stichtag
    (`hbgTag` in Cent, § 48 GSVG, § 23 Abs 9 lit a BSVG).
    @key p164/abs6 -/
def berechnungsgrundlage (hbgTag : Nat) : Nat := GSVG.PvUeberweisung.berechnungsgrundlage hbgTag

/-- § 164 Abs 1: Überweisungsbetrag je angerechnetem Beitragsmonat 7 vH, je Ersatzmonat 1 vH der Berechnungsgrundlage; in
    Zehntausendsteln eines Cents. -/
def ueberweisungsbetrag (grundlageHundertstel beitrag ersatz : Nat) : Nat :=
  GSVG.PvUeberweisung.ueberweisungsbetrag grundlageHundertstel beitrag ersatz

theorem bsvg_ueberweisung_satz :
    ueberweisungsbetrag (berechnungsgrundlage 23100) 10 3 = 73 * (35 * (35 * 23100)) ∧
    abs1a ⟨2004, 12, 31⟩ true false nein = nein ∧ abs1a ⟨2005, 1, 1⟩ true false nein = ja ∧
    abs1a ⟨2005, 1, 1⟩ true false offen = offen ∧ abs1a ⟨1999, 1, 1⟩ false true nein = ja ∧
    monate ja false 0 0 5 2 = .fuer 5 2 ∧ monate nein true 5 2 9 9 = .fuer 5 2 ∧ monate nein false 5 2 9 9 = .keine ∧
    monate offen true 5 2 9 9 = .offen := by decide

/-- § 164 Abs 7: Stichtag: der Aufnahmetag am Monatsersten, sonst der folgende Monatserste.
    @key p164/abs7 -/
def stichtag164 (aufnahme : Datum) : Datum := GSVG.PvUeberweisung.stichtag172 aufnahme

/-- § 164 Abs 8: Ein mehrfach geltender Monat zählt einmal (ASVG vor GSVG vor BSVG).
    @key p164/abs8 -/
def zugeordnet164 (imAsvg imGsvg imBsvg : Bool) : Option Ueberweisungsbetrag308.Versicherung :=
  GSVG.PvUeberweisung.zugeordnet172 imAsvg imGsvg imBsvg

/-- § 164 Abs 4: Endet eine Beurlaubung gegen Entfall des Entgelts, ohne dass gleichzeitig das Dienstverhältnis endet, steht das
    für die währenddessen erworbenen Beitragsmonate einer Aufnahme gleich.
    @key p164/abs4 -/
def beurlaubungsendeWieAufnahme (dienstverhaeltnisEndetZugleich : Bool) : Wertung :=
  GSVG.PvUeberweisung.beurlaubungsendeWieAufnahme172 dienstverhaeltnisEndetZugleich

/-- § 164 Abs 5: Zuständiger Träger: ohne jeden Versicherungsmonat jener, bei dem der Antrag eingebracht wurde; sonst der mit den
    meisten Monaten der letzten 15 Jahre vor dem Stichtag, bei Gleichstand oder ohne Monate darin der mit dem letzten Monat.
    @key p164/abs5/satz1
    @key p164/abs5/satz2
    @key p164/abs5/satz3 -/
def zustaendig (jeMonat : Bool) (asvg gsvg bsvg : Nat) (letzter antragBei : Ueberweisungsbetrag308.Versicherung) :
    Ueberweisungsbetrag308.Versicherung :=
  GSVG.PvUeberweisung.zustaendig jeMonat asvg gsvg bsvg letzter antragBei

theorem bsvg_ueberweisung_stichtag_zustaendigkeit :
    stichtag164 ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ stichtag164 ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ ∧
    zugeordnet164 true true true = some .asvg ∧ zugeordnet164 false true true = some .gsvg ∧
    zugeordnet164 false false true = some .bsvg ∧ beurlaubungsendeWieAufnahme false = ja ∧
    beurlaubungsendeWieAufnahme true = offen ∧ zustaendig false 0 0 0 .asvg .bsvg = .bsvg ∧
    zustaendig true 10 20 30 .asvg .asvg = .bsvg ∧ zustaendig true 30 30 10 .gsvg .asvg = .gsvg := by decide

/-! ## Beiträge zurück (§ 164 Abs 3) -/

/-- § 164 Abs 3 Z 1 und 2: Ist der Beitrag seiner Art nach erstattbar? Höherversicherung nach BSVG, ASVG oder GSVG (nicht nur
    nach § 118b entrichtet) oder nachgekaufte Zeiten (§ 107 Abs 9 BSVG, § 227 ASVG, § 116 GSVG), die vor dem Stichtag liegen.
    @key p164/abs3/z1
    @key p164/abs3/z2 -/
def erstattungsfaehig (art : Beitragsart) (zeitVorStichtag : Bool) : Wertung :=
  GSVG.PvUeberweisung.erstattungsfaehig art zeitVorStichtag

/-- § 164 Abs 3 Satz 1 und Schlussteil Satz 1: Wird der Beitrag erstattet? Auf Antrag, wenn ein Überweisungsbetrag zu leisten ist
    oder nur deshalb nicht, weil der Dienstgeber keinen Monat anrechnet. Vor dem 1. Juli 1996 Aufgenommene: offen
    (Übergangsbestimmungen). `nachAbs1a` (Ergebnis von `abs1a`): gilt Abs 1a, ist eine sonst zustehende Erstattung offen.
    @key p164/abs3/satz1
    @key p164/abs3/s1/satz1 -/
def erstattung (aufnahme : Datum) (nachAbs1a : Wertung) (art : Beitragsart) (zeitVorStichtag antrag : Bool)
    (stand : Ueberweisungsstand) : Wertung :=
  GSVG.PvUeberweisung.erstattung aufnahme nachAbs1a art zeitVorStichtag antrag stand

/-- § 164 Abs 3: Erstattungsbetrag: jeder Beitrag mit dem Aufwertungsfaktor seines Entrichtungsjahres (Tausendstel). -/
def erstattungsbetrag (beitraege : List (Nat × Nat)) : Nat := GSVG.PvUeberweisung.erstattungsbetrag172 beitraege

/-- § 164 Abs 3 Schlussteil Satz 2 mit § 73 Abs 1: Wer bekommt die Erstattung nach dem Tod des Versicherten? Der erste Rang mit
    jemandem im gemeinsamen Haushalt, sonst (`none`) Verlassenschaft oder Erben.
    @key p164/abs3/s1/satz2 -/
def erstattungsberechtigtNachTod (imHaushalt : Rang → Nat) : Option Rang := BSVG.Auszahlung.bezugsrang imHaushalt

theorem bsvg_ueberweisung_erstattung :
    erstattung ⟨2000, 1, 1⟩ nein .nachkauf true true .zuLeisten = ja ∧
    erstattung ⟨1996, 6, 30⟩ nein .nachkauf true true .zuLeisten = offen ∧
    erstattung ⟨2000, 1, 1⟩ ja .nachkauf true true .zuLeisten = offen ∧
    erstattung ⟨2000, 1, 1⟩ nein .nachkauf true false .zuLeisten = nein ∧
    erstattungsfaehig (.hoeherversicherung true) true = nein ∧ erstattungsfaehig .nachkauf false = nein ∧
    erstattungsfaehig .anderer true = offen ∧ erstattungsbetrag [(1000, 1200)] = 1200000 ∧
    erstattungsberechtigtNachTod (fun r => if r = .wahlkinder then 1 else 0) = some .wahlkinder ∧
    erstattungsberechtigtNachTod (fun _ => 0) = none := by decide +kernel

/-! ## Fälligkeit und Wirkung (§§ 165, 166) -/

/-- § 165 Sätze 1 bis 3: 18 Monate nach Einlangen des Anrechnungsbescheides (bei Erstattung ohne Überweisungsbetrag des Antrags)
    beim Träger; bei eingeleitetem Ruhestandsverfahren unverzüglich.
    @key p165/t1/satz1
    @key p165/t1/satz2
    @key p165/t1/satz3 -/
def faelligkeit165 (einlangen : Datum) (ruhestandsverfahren : Bool) : Faelligkeit :=
  GSVG.PvUeberweisung.faelligkeit173 einlangen ruhestandsverfahren

/-- Ob eine Zahlung am Tag `zahlung` rechtzeitig ist; ‚unverzüglich‘ ohne Tag bleibt offen. -/
def rechtzeitigBis (f : Faelligkeit) (zahlung : Datum) : Wertung := GSVG.PvUeberweisung.rechtzeitigBis f zahlung

/-- § 165 Satz 4: Bei verspäteter Zahlung wird mit dem Faktor des Jahres aufgewertet, in dem der Anrechnungsbescheid oder Antrag
    einlangt (Tausendstel).
    @key p165/t1/satz4 -/
def verspaetetAufgewertet (betrag faktorEinlangjahr : Nat) (verspaetet : Bool) : Nat :=
  GSVG.PvUeberweisung.verspaetetAufgewertet betrag faktorEinlangjahr verspaetet

/-- § 166: Mit der Leistung erlöschen die Ansprüche aus den Monaten (unbeschadet § 64 Abs 1 lit c).
    @key p166/t1 -/
def anspruecheAusMonat166 (ueberwiesenOderErstattet : Bool) : Wertung :=
  GSVG.PvUeberweisung.anspruecheAusMonat174 ueberwiesenOderErstattet

theorem bsvg_ueberweisung_faellig :
    faelligkeit165 ⟨2025, 9, 2⟩ false = .bis ⟨2027, 3, 2⟩ ∧ faelligkeit165 ⟨2025, 9, 2⟩ true = .unverzueglich ∧
    rechtzeitigBis (.bis ⟨2027, 3, 2⟩) ⟨2027, 3, 2⟩ = ja ∧ rechtzeitigBis (.bis ⟨2027, 3, 2⟩) ⟨2027, 3, 3⟩ = nein ∧
    verspaetetAufgewertet 1000 1031 true = 1031000 ∧ verspaetetAufgewertet 1000 1031 false = 1000000 ∧
    anspruecheAusMonat166 true = nein ∧ anspruecheAusMonat166 false = offen := by decide +kernel

/-! ## Ausscheiden (§§ 167 bis 169) -/

/-- § 167 Abs 1 bis 4: Was der Dienstgeber bei einem Ausscheiden zurückzahlt.
    @key p167/abs1
    @key p167/abs1a
    @key p167/abs2/satz1
    @key p167/abs3/satz1
    @key p167/abs4 -/
def rueckzahlung (tag : Datum) (geleistet : Bool) (art : Ausscheiden) (todOhneHinterbliebene aoWiderruflich uebertritt : Bool) :
    Rueckzahlung :=
  GSVG.PvUeberweisung.rueckzahlung tag geleistet art todOhneHinterbliebene aoWiderruflich uebertritt

/-- § 167 Abs 2 Satz 2: Rechnet der neue Dienstgeber überwiesene Monate nicht an, geht der darauf entfallende Teil an den
    Versicherungsträger.
    @key p167/abs2/satz2 -/
def teilAnTraeger (betrag monate nichtAngerechnet : Nat) : Nat := GSVG.PvUeberweisung.teilAnTraeger betrag monate nichtAngerechnet

/-- § 167 Abs 1 und 3 Satz 3: Aufwertung mit dem Faktor des Jahres, in dem der Betrag an den Dienstgeber gezahlt wurde
    (Tausendstel).
    @key p167/abs3/satz3 -/
def aufgewertet (betrag faktorZahljahr : Nat) : Nat := GSVG.PvUeberweisung.aufgewertet betrag faktorZahljahr

/-- § 168: 18 Monate nach dem Ausscheiden, bei einem Antrag auf eine Pension aus der gesetzlichen Pensionsversicherung
    unverzüglich; § 165 letzter Satz gilt entsprechend.
    @key p168/t1/satz1
    @key p168/t1/satz2 -/
def faelligkeit168 (ausscheiden : Datum) (pensionsantrag : Bool) : Faelligkeit :=
  GSVG.PvUeberweisung.faelligkeit176 ausscheiden pensionsantrag

/-- § 169: Die im zurückgezahlten Überweisungsbetrag berücksichtigten vollen Monate gelten als Versicherungsmonate nach dem
    BSVG, wenn sie dort als solche berücksichtigt worden waren.
    @key p169/t1 -/
def wiederVersicherungsmonat (zurueckgezahlt alsBsvgMonatBeruecksichtigt vollerMonat : Bool) : Wertung :=
  GSVG.PvUeberweisung.wiederVersicherungsmonat zurueckgezahlt alsBsvgMonatBeruecksichtigt vollerMonat

theorem bsvg_ueberweisung_rueckzahlung :
    rueckzahlung ⟨2027, 1, 1⟩ true (.aktiv false false) false false false = .anTraeger ∧
    rueckzahlung ⟨2027, 1, 1⟩ true (.aktiv true false) false false false = .keine ∧
    rueckzahlung ⟨2027, 1, 1⟩ true (.aktiv false false) true false false = .keine ∧
    rueckzahlung ⟨2027, 1, 1⟩ true (.aktiv false false) false true false = .erstNachWegfall ∧
    rueckzahlung ⟨2027, 1, 1⟩ true (.aktiv false false) false false true = .anNeuenDienstgeber ∧
    rueckzahlung ⟨2012, 12, 31⟩ true .pension false false false = .offen ∧
    rueckzahlung ⟨2027, 1, 1⟩ false .pension false false false = .keine ∧
    teilAnTraeger 1200 12 3 = 300 ∧ aufgewertet 1000 1031 = 1031000 ∧
    faelligkeit168 ⟨2027, 3, 15⟩ false = .bis ⟨2028, 9, 15⟩ ∧ faelligkeit168 ⟨2027, 3, 15⟩ true = .unverzueglich ∧
    wiederVersicherungsmonat true true true = ja ∧ wiederVersicherungsmonat true false true = offen := by decide +kernel

end AustrianLawLean.BSVG.PvUeberweisung
