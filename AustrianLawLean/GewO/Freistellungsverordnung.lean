import AustrianLawLean.GewO.Genehmigungspflicht74

/-!
# 2. Genehmigungsfreistellungsverordnung: welche Betriebsanlagen ohne Genehmigung auskommen

Nach § 74 Abs 7 GewO kann der Minister Arten von Betriebsanlagen bezeichnen, die jedenfalls keine Genehmigung brauchen. Die 2. Genehmigungsfreistellungsverordnung tut das unter Bedingungen: nur
bestimmte Arten (§ 1 Abs 1), nur innerhalb bestimmter Betriebszeiten (§ 1 Abs 2), und nicht, wenn § 2 sie ausschließt.

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, 2. Genehmigungsfreistellungsverordnung (Gesetzesnummer `20009134`): § 1 (`NOR40204703`), § 2 (`NOR40204704`), § 3 (`NOR40204705`), jeweils seit 7. Juli 2018
(BGBl. II Nr. 172/2018). Am 1. Jänner 2027 unverändert. Davor gibt das Modul keine Antwort.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Zweifel

* Der Sonntag steht in § 1 Abs 2 nicht unter den Werktagen. Ob ein Betrieb der Z 1 bis 7 am Sonntag die Freistellung verliert, liest das Modul aus dem Wortlaut („innerhalb folgender Betriebszeiten“); es
  rechnet keine Uhrzeiten, sondern nimmt „Zeiten eingehalten“ als Eingabe.
* § 2 Z 5 nimmt bloße Hintergrundmusik aus, die leiser als der Gesprächston der Kunden ist: Eingabe.

## Nicht modelliert

* Die Einordnung in eine Art (etwa Friseur), die Berechnung der Betriebsfläche, die Bewilligungen der Z 12.
* @nicht-modelliert 20009134/p1/abs2/satz1: Betriebs- und Lieferzeiten: das Modul rechnet keine Uhrzeiten, `zeitenEingehalten` ist Eingabe von `frei`.
* @nicht-modelliert 20009134/p1/abs2/z1: Betriebs- und Lieferzeiten: das Modul rechnet keine Uhrzeiten, `zeitenEingehalten` ist Eingabe von `frei`.
* @nicht-modelliert 20009134/p1/abs2/z2: Betriebs- und Lieferzeiten: das Modul rechnet keine Uhrzeiten, `zeitenEingehalten` ist Eingabe von `frei`.
* @nicht-modelliert 20009134/p1/abs2/z3: Betriebs- und Lieferzeiten: das Modul rechnet keine Uhrzeiten, `zeitenEingehalten` ist Eingabe von `frei`.
* @nicht-modelliert 20009134/p1/abs2/z4/satz1: Betriebs- und Lieferzeiten: das Modul rechnet keine Uhrzeiten, `zeitenEingehalten` ist Eingabe von `frei`.
* @nicht-modelliert 20009134/p1/abs2/z4/satz2: Betriebs- und Lieferzeiten: das Modul rechnet keine Uhrzeiten, `zeitenEingehalten` ist Eingabe von `frei`.
* @nicht-modelliert 20009134/p1/abs2/z4/satz3: Betriebs- und Lieferzeiten: das Modul rechnet keine Uhrzeiten, `zeitenEingehalten` ist Eingabe von `frei`.
* @nicht-modelliert 20009134/p1/abs2/z4/satz4: Betriebs- und Lieferzeiten: das Modul rechnet keine Uhrzeiten, `zeitenEingehalten` ist Eingabe von `frei`.
* @nicht-modelliert 20009134/p3/abs1: Inkrafttreten.
* @nicht-modelliert 20009134/p3/abs2: Inkrafttreten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 2. Genehmigungsfreistellungsverordnung | `buero_frei`, `flaechengrenze_einzelhandel`, `lueftung_aussen_schliesst_aus`, `gefahrstoffe_nur_beim_lager`

set_option autoImplicit false

namespace AustrianLawLean.GewO.Freistellungsverordnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung (BGBl. II Nr. 172/2018). -/
def fassung : Datum := ⟨2018, 7, 7⟩

/-- Die Art der Betriebsanlage nach § 1 Abs 1, mit den Angaben, von denen sie abhängt. Flächen in Quadratmetern. -/
inductive Art where
  | einzelhandel (flaecheQm : Nat)
  | buero
  | lager (inGeschlossenenGebaeuden : Bool) (flaecheQm : Nat)
  | koerperpflege
  | schneidereiOderSchuhservice
  | fotograf
  | zahntechnik (schmelzofenOhneKaminanschluss : Bool)
  | beherbergung (gaestebetten : Nat) (gebaeudeZulaessig ohneBadeeinrichtungen hoechstensImbiss : Bool)
  | eissalon
  | textiluebernahme
  | rechenzentrum (ohneFeuerungsanlage motorenNurNotstrom : Bool)
  | innerhalbEinrichtung (bewilligtNachZ12 : Bool)
  | inGesamtanlage (flaecheQm : Nat)
  | andere
  deriving DecidableEq, Repr

/-- **§ 1 Abs 1:** Gehört die Anlage zu einer der freigestellten Arten?
    * @key 20009134/p1/abs1/satz1
    * @key 20009134/p1/abs1/z1
    * @key 20009134/p1/abs1/z2
    * @key 20009134/p1/abs1/z3
    * @key 20009134/p1/abs1/z4
    * @key 20009134/p1/abs1/z5
    * @key 20009134/p1/abs1/z6
    * @key 20009134/p1/abs1/z7
    * @key 20009134/p1/abs1/z8/satz1
    * @key 20009134/p1/abs1/z8/lita
    * @key 20009134/p1/abs1/z8/litb
    * @key 20009134/p1/abs1/z8/litc
    * @key 20009134/p1/abs1/z8/litd
    * @key 20009134/p1/abs1/z9
    * @key 20009134/p1/abs1/z10
    * @key 20009134/p1/abs1/z11
    * @key 20009134/p1/abs1/z12/satz1
    * @key 20009134/p1/abs1/z12/lita
    * @key 20009134/p1/abs1/z12/litb
    * @key 20009134/p1/abs1/z12/litc
    * @key 20009134/p1/abs1/z12/litd
    * @key 20009134/p1/abs1/z13 -/
def artErfasst : Art → Bool
  | .einzelhandel f => decide (f ≤ 600)
  | .buero => true
  | .lager geschlossen f => geschlossen && decide (f ≤ 600)
  | .koerperpflege => true
  | .schneidereiOderSchuhservice => true
  | .fotograf => true
  | .zahntechnik ohneKamin => !ohneKamin
  | .beherbergung betten gebaeude ohneBad imbiss => decide (betten ≤ 30) && gebaeude && ohneBad && imbiss
  | .eissalon => true
  | .textiluebernahme => true
  | .rechenzentrum ohneFeuerung nurNotstrom => ohneFeuerung && nurNotstrom
  | .innerhalbEinrichtung bewilligt => bewilligt
  | .inGesamtanlage f => decide (f ≤ 400)
  | .andere => false

/-- Die Umstände des § 2, die die Verordnung ausschließen. -/
structure Ausschluesse where
  /-- Z 2: mechanische Anlagenteile zur Be- oder Entlüftung oder Wärmeübertragung außerhalb der Gebäudehülle. -/
  lueftungAussen : Wertung
  /-- Z 3: Lagerungen, für die andere Vorschriften ab einer Menge spezielle Aufbewahrung vorschreiben. -/
  spezielleLagerform : Wertung
  /-- Z 4: kennzeichnungspflichtige gefährliche Stoffe ohne festgelegte Lagermengen (zählt nur beim Lager nach § 1 Abs 1 Z 3). -/
  gefahrstoffe : Wertung
  /-- Z 5: es wird musiziert oder Musik wiedergegeben, mehr als leise Hintergrundmusik. -/
  musik : Wertung
  /-- Z 6: Lagerungen im Sinn der Anlagen 3 oder 5 der GewO. -/
  ippcOderStoerfall : Wertung

/-- Kein Ausschlussgrund. -/
def keineAusschluesse : Ausschluesse := ⟨.nein, .nein, .nein, .nein, .nein⟩

/-- **§ 2:** Gilt die Verordnung für diese Anlage nicht?
    * @key 20009134/p2
    * @key 20009134/p2/z2
    * @key 20009134/p2/z3
    * @key 20009134/p2/z4
    * @key 20009134/p2/z5
    * @key 20009134/p2/z6 -/
def ausgeschlossen (a : Art) (s : Ausschluesse) : Wertung :=
  Wertung.oder s.lueftungAussen (Wertung.oder s.spezielleLagerform
    (Wertung.oder (match a with | .lager .. => s.gefahrstoffe | _ => .nein) (Wertung.oder s.musik s.ippcOderStoerfall)))

/-- **§ 1 und § 2:** Ist die Anlage nach der Verordnung genehmigungsfrei? `zeitenEingehalten` meint die Betriebs- und Lieferzeiten, die § 1 Abs 2 für diese Art verlangt. -/
def frei (tag : Datum) (a : Art) (zeitenEingehalten : Wertung) (s : Ausschluesse) : Option Wertung :=
  seit fassung tag (Wertung.und (Wertung.ofBool (artErfasst a)) (Wertung.und zeitenEingehalten (Wertung.nicht (ausgeschlossen a s))))

/-! ## Sätze -/

/-- Ein Büro in den erlaubten Zeiten ohne Ausschlussgrund braucht keine Genehmigung. -/
theorem buero_frei : frei ⟨2026, 12, 30⟩ .buero .ja keineAusschluesse = some .ja := by decide

/-- Der Einzelhandel ist bis einschließlich 600 m² erfasst. -/
theorem flaechengrenze_einzelhandel : artErfasst (.einzelhandel 600) = true ∧ artErfasst (.einzelhandel 601) = false := by decide

/-- Ein Außengerät für Lüftung oder Wärme nimmt jeder Art die Freistellung. -/
theorem lueftung_aussen_schliesst_aus :
    frei ⟨2026, 12, 30⟩ .buero .ja { keineAusschluesse with lueftungAussen := .ja } = some .nein := by decide

/-- Kennzeichnungspflichtige Stoffe zählen nach § 2 Z 4 nur beim Lager. -/
theorem gefahrstoffe_nur_beim_lager :
    frei ⟨2026, 12, 30⟩ .buero .ja { keineAusschluesse with gefahrstoffe := .ja } = some .ja ∧
    frei ⟨2026, 12, 30⟩ (.lager true 100) .ja { keineAusschluesse with gefahrstoffe := .ja } = some .nein := by decide

/-- **Satz:** Die Arten ohne weitere Bedingung sind erfasst, andere nicht. -/
theorem arten_ohne_bedingung :
    [Art.buero, .koerperpflege, .schneidereiOderSchuhservice, .fotograf, .eissalon, .textiluebernahme, .innerhalbEinrichtung true].all artErfasst = true ∧
    [Art.andere, .innerhalbEinrichtung false].any artErfasst = false := by decide

/-- **Satz:** Die Grenzen und Bedingungen je Art: Lager bis 600 m² in geschlossenen Gebäuden, Gesamtanlage bis 400 m², Zahntechnik nicht mit Schmelzofen ohne Kamin, Beherbergung bis 30 Betten mit allen drei
    Bedingungen, Rechenzentrum ohne Feuerung und nur mit Notstrommotoren. -/
theorem grenzen_je_art :
    [Art.lager true 600, .lager true 601, .lager false 1, .inGesamtanlage 400, .inGesamtanlage 401, .zahntechnik false, .zahntechnik true,
      .beherbergung 30 true true true, .beherbergung 31 true true true, .beherbergung 30 false true true, .beherbergung 30 true false true, .beherbergung 30 true true false,
      .rechenzentrum true true, .rechenzentrum false true, .rechenzentrum true false].map artErfasst =
    [true, false, false, true, false, true, false, true, false, false, false, false, true, false, false] := by decide

/-- **Satz:** Jeder Ausschlussgrund des § 2 für sich nimmt die Freistellung; ohne Grund bleibt sie. -/
theorem jeder_ausschluss_zaehlt :
    ausgeschlossen .buero keineAusschluesse = .nein ∧ ausgeschlossen (.lager true 1) keineAusschluesse = .nein ∧
    [{ keineAusschluesse with lueftungAussen := .ja }, { keineAusschluesse with spezielleLagerform := .ja }, { keineAusschluesse with musik := .ja },
      { keineAusschluesse with ippcOderStoerfall := .ja }].map (ausgeschlossen .buero) = [.ja, .ja, .ja, .ja] ∧
    ausgeschlossen (.lager true 1) { keineAusschluesse with gefahrstoffe := .ja } = .ja := by decide

/-- Vor der Fassung gibt das Modul keine Antwort, ab ihrem ersten Tag schon. -/
theorem vor_der_fassung : frei ⟨2018, 7, 6⟩ .buero .ja keineAusschluesse = none ∧ frei fassung .buero .ja keineAusschluesse = some .ja ∧
    fassung = ⟨2018, 7, 7⟩ := by decide

end AustrianLawLean.GewO.Freistellungsverordnung
