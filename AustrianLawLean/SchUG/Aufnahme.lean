import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Aufnahme in die Schule, Einstufungs- und Aufnahmsprüfung (§§ 3, 5 bis 8 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 3 (`NOR40247608`), § 5 (`NOR40240070`), § 6 (`NOR40074687`), § 7 (`NOR40196937`), § 8 (`NOR40196938`).

* **Aufnahme als ordentlicher Schüler:** Das Kind erfüllt die Voraussetzungen der Schulart, versteht den Unterricht in der Unterrichtssprache und ist für die Schulart geeignet.
* **Ohne passendes Zeugnis**, etwa nach dem Schulbesuch im Ausland, gibt es die Einstufungsprüfung. Wer sie nicht besteht, darf sie einmal binnen zwei Monaten wiederholen, und zwar nur in den Gebieten mit „Nicht genügend“.
* **Eine bestandene Aufnahmsprüfung gilt** für das geplante Schuljahr und die zwei folgenden, und zwar an allen Schulen derselben Schulart.
* **Antreten zur Aufnahmsprüfung** darf, wer alles andere erfüllt. Nur der Abschluss der letzten Schulstufe darf noch fehlen.
* **Ablehnung:** nur schriftlich und mit Gründen. Privatschulen nehmen durch Vertrag auf, für sie gilt das nicht.

Welche Noten für AHS, Mittelschule und mittlere Schulen nötig sind, rechnen `SchOG.Zugang` und `SchOG.Uebertritt`. Wer nicht ordentlich aufgenommen werden kann, steht in `SchUG.AusserordentlicheAufnahme`.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). Treffer beim VwGH: § 3: 12, § 5: 16, §§ 6 und 8: 0; viele davon betreffen Verordnungen zum SchUG. Beim VfGH: § 3: 1, sonst 0. Beim BVwG: § 3: 22, § 5: 13, § 6: 2, § 8: 3, davon eine Entscheidung zur Eignungsprüfung gelesen, ohne neue Rechtsfrage.

* **VwGH 2004/10/0015, 27. 1. 2004** (`ECLI:AT:VWGH:2004:2004100015.X01`): Mit der Aufnahme darf ein Schüler alle Schulstufen derselben Schulart an dieser Schule besuchen. Auch ein »"sprengelfremder" Schüler« braucht dafür keine zusätzliche Zustimmung des Schulerhalters.
* **VwGH 93/10/0071, 28. 6. 1993** (`ECLI:AT:VWGH:1993:1993100071.X02`): »Die Gründe, aus denen die Aufnahme in eine bestimmte Schule verweigert werden kann, sind im SchUG und im SchOG 1962 erschöpfend aufgezählt.«
* **VwGH Ro 2021/10/0019, 24. 3. 2022** (`ECLI:AT:VWGH:2022:RO2021100019.J01`): Die Aufnahme darf nicht daran scheitern, dass ein Kind mit Behinderung von einem Pflichtgegenstand nicht befreit werden kann, der für die Reife- und Diplomprüfung nötig ist.

## Zweifel

* **Zwei Monate für die Wiederholung (§ 3 Abs 7a):** Das Gesetz sagt nicht, ab wann sie laufen. Das Modell rechnet deshalb keinen Tag aus.
* **Wie oft wiederholen?** § 3 Abs 7a spricht von „einer Wiederholung“. Ob nach zwei Fehlschlägen eine neue Einstufungsprüfung möglich ist, steht dort nicht (`offen`).
* **Schuljahr im Ausland (§ 3 Abs 6 lit c):** Zur Einstufungsprüfung kommt nicht, wer im Schuljahr davor schon eine Stufe besucht hat, „deren erfolgreicher Abschluß zur Aufnahme in die angestrebte Schulstufe berechtigt“. Ob das auch für eine Schule im Ausland gilt, sagt der Text nicht (`offen`).
* **Privatschule (§ 5 Abs 6):** Unwirksam ist der Vertrag, wenn die „schulrechtlichen Aufnahmsvoraussetzungen“ fehlen. Das Modell liest das so, dass auch die Aufnahme als außerordentlicher Schüler nach § 4 genügt.
* **Späterer Antritt zur Aufnahmsprüfung (§ 8 Abs 5):** Das Recht auf einen neuen Antritt ist für die beiden folgenden Schuljahre geregelt. Für später sagt der Text nichts (`offen`).

## Nicht modelliert

* @nicht-modelliert 10009600/p3/abs3: Eltern sollen dafür sorgen, dass das Kind bei der Einschreibung die Unterrichtssprache versteht; keine eigene Folge.
* @nicht-modelliert 10009600/p3/abs4/satz2: Anmerkung des RIS, kein Gesetzestext.
* @nicht-modelliert 10009600/p3/abs6/s1/satz2: Zweck der Einstufungsprüfung.
* @nicht-modelliert 10009600/p3/abs6/s1/satz4: Wer die Leistungen im Unterricht feststellt.
* @nicht-modelliert 10009600/p3/abs6/s1/satz6: Verordnung über die Einstufungsprüfung.
* @nicht-modelliert 10009600/p5/abs1: Verordnung über das Aufnahmsverfahren, Reihung und Anmeldefristen.
* @nicht-modelliert 10009600/p5/abs2/satz1: Der Schulleiter entscheidet über die Aufnahme.
* @nicht-modelliert 10009600/p5/abs2/satz2: Bekanntgabe der Aufnahme durch Anschlag.
* @nicht-modelliert 10009600/p5/abs3/satz2: Anmerkung des RIS, kein Gesetzestext.
* @nicht-modelliert 10009600/p5/abs7: Für die Volksschule und die Sonderschule gelten das Schulpflichtgesetz und Landesrecht.
* @nicht-modelliert 10009600/p7: Form der Prüfungen, Prüfer und Aufgaben.
* @nicht-modelliert 10009600/p8/abs1: Benotung der einzelnen Prüfungsgebiete wie im Zeugnis.
* @nicht-modelliert 10009600/p8/abs3/satz1: Bekanntgabe der Gesamtbeurteilung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 5 bis 8 SchUG: Aufnahme als ordentlicher Schüler, Einstufungsprüfung, wie lange eine Aufnahmsprüfung gilt | `aufnahme_voraussetzungen`, `einstufung_zulassung`, `aufnahmspruefung_drei_jahre`, `aufnahmspruefung_nochmals`

namespace AustrianLawLean.SchUG.Aufnahme

open Grundlagen
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Aufnahme als ordentlicher Schüler (§ 3) -/

/-- Wer in die Schule aufgenommen werden will. -/
structure Bewerbung where
  /-- Die gesetzlichen Voraussetzungen für Schulart und Schulstufe sind erfüllt, etwa durch das Zeugnis. -/
  voraussetzungen : Wertung
  /-- Das Kind versteht die Unterrichtssprache gut genug, um dem Unterricht zu folgen. -/
  unterrichtssprache : Wertung
  /-- An dieser Schule wird überwiegend auf Englisch unterrichtet. -/
  ueberwiegendEnglisch : Bool
  /-- Das Kind versteht eine andere der dort verwendeten Unterrichtssprachen gut genug. Zählt nur bei `ueberwiegendEnglisch`. -/
  andereUnterrichtssprache : Wertung
  /-- Aufnahme in eine Schule der Volksgruppen in Kärnten oder im Burgenland. -/
  volksgruppenschule : Bool
  /-- Das Kind war davor außerordentlicher Schüler (§ 4 Abs 3). -/
  nachAusserordentlichemBesuch : Bool
  /-- Gesundheitlich und körperlich geeignet. -/
  gesundheitlichGeeignet : Wertung
  /-- Diese Eignung war schon Teil des Verfahrens über den sonderpädagogischen Förderbedarf. -/
  imFoerderverfahrenGeprueft : Bool
  /-- Sonst für die Schulart geeignet. -/
  sonstGeeignet : Wertung
  deriving DecidableEq, Repr

/-- Reicht die Sprache für die Aufnahme als ordentlicher Schüler?
    * @key 10009600/p3/abs1/litb
    * @key 10009600/p3/abs2/satz1
    * @key 10009600/p3/abs2/lita
    * @key 10009600/p3/abs2/litb
    * @key 10009600/p3/abs4/satz1 -/
def spracheGenuegt (b : Bewerbung) : Wertung :=
  if b.volksgruppenschule || b.nachAusserordentlichemBesuch then ja
  else if b.ueberwiegendEnglisch then oder b.unterrichtssprache b.andereUnterrichtssprache
  else b.unterrichtssprache

/-- Ist das Kind für die Schulart geeignet?
    * @key 10009600/p3/abs1/litc
    * @key 10009600/p3/abs7b -/
def eignung (b : Bewerbung) : Wertung :=
  und (if b.imFoerderverfahrenGeprueft then ja else b.gesundheitlichGeeignet) b.sonstGeeignet

/-- § 3 Abs 1: Sind die Voraussetzungen für die Aufnahme als ordentlicher Schüler erfüllt? Ob ein Platz frei ist, entscheidet das Aufnahmsverfahren nach § 5.
    * @key 10009600/p3/abs1/satz1
    * @key 10009600/p3/abs1/lita -/
def ordentlichAufzunehmen (b : Bewerbung) : Wertung := und b.voraussetzungen (und (spracheGenuegt b) (eignung b))

/-- § 3 Abs 8: Muss man sich an derselben Schule für die nächste Schulstufe neu anmelden? Nicht, solange Schulart und Schule gleich bleiben und der Schulbesuch nicht beendet ist.
    * @key 10009600/p3/abs8 -/
def neueAnmeldungNoetig (gleicheSchule gleicheSchulart schulbesuchBeendet : Bool) : Bool := !(gleicheSchule && gleicheSchulart && !schulbesuchBeendet)

/-! ### Einstufungsprüfung (§ 3 Abs 6 bis 7a) -/

/-- In welche Schule und Schulstufe das Kind will. -/
inductive Ziel where
  /-- 1. bis 3. Stufe der Volksschule. -/
  | grundschuleBis3
  | grundschule4
  /-- Jede Schulstufe einer Schule nach der Volksschule, außer der Berufsschule. -/
  | sekundarschule
  /-- Berufsschule. `ausnahme`: zwei Lehrberufe in anderer Fachrichtung oder verkürzte Lehrzeit. -/
  | berufsschule (hoehereAlsErste ausnahme : Bool)
  deriving DecidableEq, Repr

/-- § 3 Abs 6 und 7: Gibt es für dieses Ziel eine Einstufungsprüfung?
    * @key 10009600/p3/abs6/satz1
    * @key 10009600/p3/abs7/satz1
    * @key 10009600/p3/abs7/z1
    * @key 10009600/p3/abs7/z2
    * @key 10009600/p3/abs7/s1 -/
def Ziel.pruefungVorgesehen : Ziel → Bool
  | .grundschuleBis3 => false
  | .grundschule4 | .sekundarschule => true
  | .berufsschule hoehereAlsErste ausnahme => hoehereAlsErste && ausnahme

/-- § 3 Abs 6: Muss die Schule das Kind zur Einstufungsprüfung zulassen? `imVorjahrStufeDavor`: Es hat im Schuljahr unmittelbar davor eine Schulstufe besucht, deren erfolgreicher Abschluss zur Aufnahme berechtigt. Bei einer Schule im Ausland ist das `offen`.
    * @key 10009600/p3/abs6/lita
    * @key 10009600/p3/abs6/litb
    * @key 10009600/p3/abs6/litc
    * @key 10009600/p3/abs6/s1/satz1 -/
def zurEinstufungspruefung (z : Ziel) (durchZeugnisBerechtigt juengerAlsStufe : Bool) (imVorjahrStufeDavor : Wertung) : Wertung :=
  und (ofBool (z.pruefungVorgesehen && !durchZeugnisBerechtigt && !juengerAlsStufe)) (nicht imVorjahrStufeDavor)

/-- § 3 Abs 6: Entfällt die Prüfung in einem Gegenstand, weil das Kind im Unterricht genug zeigt? Darauf gibt es keinen Rechtsanspruch, das Ergebnis ist deshalb nie `ja`.
    * @key 10009600/p3/abs6/s1/satz3
    * @key 10009600/p3/abs6/s1/satz5 -/
def pruefungEntfaellt (bildungszielUeberwiegendErfuellt : Wertung) : Wertung := und bildungszielUeberwiegendErfuellt offen

/-- § 3 Abs 7a: Darf man die Prüfung nach so vielen nicht bestandenen Versuchen wiederholen? Ohne Fehlversuch gibt es nichts zu wiederholen.
    * @key 10009600/p3/abs7a/satz1 -/
def einstufungWiederholen (fehlversuche : Nat) : Wertung := if fehlversuche = 0 then nein else if fehlversuche = 1 then ja else offen

/-- § 3 Abs 7a: Diese Prüfungsgebiete sind zu wiederholen, nämlich die mit der Note 5. Der Schulleiter lässt die Wiederholung binnen zwei Monaten zu.
    * @key 10009600/p3/abs7a/satz2 -/
def zuWiederholen (noten : List (String × Nat)) : List String := (noten.filter (·.2 == 5)).map (·.1)

/-! ### Aufnahmsverfahren (§ 5) -/

/-- § 5 Abs 3 und 6: Ab welchem Tag gehört das Kind zur neuen Schule? Ab dem Tag nach dem letzten Unterrichtstag, wenn es dort alle Voraussetzungen erfüllt. Bei Privatschulen bestimmt das der Vertrag (`none`).
    * @key 10009600/p5/abs3/satz1
    * @key 10009600/p5/abs6/satz1 -/
def neueSchuleAb (privatschule erfuelltAmLetztenTag : Bool) (letzterUnterrichtstag : Datum) : Option Datum :=
  if privatschule || !erfuelltAmLetztenTag then none else some (letzterUnterrichtstag.plusTage 1)

/-- § 5 Abs 2 und 6: Muss die Schule eine Ablehnung schriftlich begründen?
    * @key 10009600/p5/abs2/satz3 -/
def ablehnungSchriftlichBegruenden (privatschule : Bool) : Bool := !privatschule

/-- § 5 Abs 6: Ist der Aufnahmevertrag mit einer Privatschule wirksam? Nicht, wenn die schulrechtlichen Voraussetzungen fehlen. `ausserordentlichZulaessig`: Das Kind darf nach § 4 als außerordentlicher Schüler aufgenommen werden, etwa weil es noch zu wenig Deutsch kann.
    * @key 10009600/p5/abs6/satz2
    * @key 10009600/p5/abs6/satz3 -/
def privatschulvertragWirksam (b : Bewerbung) (vertragGeschlossen : Bool) (ausserordentlichZulaessig : Wertung) : Wertung :=
  und (ofBool vertragGeschlossen) (oder (ordentlichAufzunehmen b) ausserordentlichZulaessig)

/-! ### Aufnahms- und Eignungsprüfung (§§ 6, 8) -/

/-- § 6 Abs 1: Ist das Kind zur Aufnahms- oder Eignungsprüfung zuzulassen? Alle anderen Voraussetzungen müssen erfüllt sein. `nurAbschlussFehlt`: Von den Voraussetzungen für Schulart und Schulstufe fehlt nur der Abschluss der Stufe davor. `b.sonstGeeignet` meint hier die Eignung, soweit nicht erst die Prüfung sie klärt.
    * @key 10009600/p6/abs1 -/
def zurAufnahmspruefung (b : Bewerbung) (nurAbschlussFehlt : Bool) : Wertung :=
  und (if nurAbschlussFehlt then ja else b.voraussetzungen) (und (spracheGenuegt b) (eignung b))

/-- § 8 Abs 2: Ist die Prüfung bestanden? Es entscheidet die Mehrheit der Prüfer, bei Gleichstand der Schulleiter.
    * @key 10009600/p8/abs2/satz1
    * @key 10009600/p8/abs2/satz2 -/
def bestanden (dafuer dagegen : Nat) (schulleiterDafuer : Bool) : Bool :=
  if dafuer = dagegen then schulleiterDafuer else decide (dagegen < dafuer)

/-- Schulart, für die eine Aufnahms- oder Eignungsprüfung abgelegt wird. -/
inductive Schulart where
  | ahs | berufsbildendeHoehere | berufsbildendeMittlere
  deriving DecidableEq, Repr

/-- Gilt die Prüfung für eine Schulart auch für die andere?
    * @key 10009600/p8/abs4/satz1 -/
def Schulart.giltAuchFuer : Schulart → Schulart → Bool
  | .berufsbildendeHoehere, .berufsbildendeMittlere => true
  | a, b => a == b

/-- § 8 Abs 4: Berechtigt die bestandene Prüfung zur Aufnahme in diesem Schuljahr? Schuljahre nach dem Jahr, in dem sie beginnen. `eigeneEignungspruefung`: Die Fachrichtung der berufsbildenden Schule verlangt zusätzlich eine eigene Überprüfung der Eignung. Die übrigen Voraussetzungen müssen weiter erfüllt sein.
    * @key 10009600/p8/abs4/satz2 -/
def pruefungBerechtigt (abgelegtFuer angestrebt : Schulart) (fuerSchuljahr schuljahr : Nat) (eigeneEignungspruefung : Bool) : Bool :=
  abgelegtFuer.giltAuchFuer angestrebt && decide (fuerSchuljahr ≤ schuljahr ∧ schuljahr ≤ fuerSchuljahr + 2) &&
    !(eigeneEignungspruefung && angestrebt != .ahs)

/-- §§ 6 Abs 2 und 8 Abs 5: Darf man noch einmal antreten? Nicht für dasselbe Schuljahr, wohl aber für die beiden folgenden.
    * @key 10009600/p6/abs2
    * @key 10009600/p8/abs5 -/
def nochmalsAntreten (fuerSchuljahr neuesSchuljahr : Nat) : Wertung :=
  if neuesSchuljahr = fuerSchuljahr then nein
  else if fuerSchuljahr < neuesSchuljahr ∧ neuesSchuljahr ≤ fuerSchuljahr + 2 then ja else offen

/-- § 8 Abs 5: Nach einem neuen Antritt zählt das bessere Ergebnis. -/
def giltAlsBestanden (ersterAntritt neuerAntritt : Bool) : Bool := ersterAntritt || neuerAntritt

/-- § 8 Abs 3: Bekommt man auf Verlangen ein Zeugnis über die Prüfung? Ja, wenn die Aufnahme am Platz scheitert. Für andere Fälle sagt der Text nichts (`offen`).
    * @key 10009600/p8/abs3/satz2 -/
def zeugnisAufVerlangen (keinPlatz verlangt : Bool) : Wertung := if !verlangt then nein else if keinPlatz then ja else offen

/-! ### Sätze -/

/-- Ein Kind, das alles erfüllt. -/
def muster : Bewerbung := ⟨ja, ja, false, nein, false, false, ja, false, ja⟩

/-- Ordentlicher Schüler wird, wer alle drei Voraussetzungen erfüllt. Fehlt eine, reichen die anderen nicht. -/
theorem aufnahme_voraussetzungen :
    ordentlichAufzunehmen muster = ja ∧ ordentlichAufzunehmen { muster with voraussetzungen := nein } = nein ∧ ordentlichAufzunehmen { muster with unterrichtssprache := nein } = nein ∧
    ordentlichAufzunehmen { muster with gesundheitlichGeeignet := nein } = nein ∧ ordentlichAufzunehmen { muster with sonstGeeignet := nein } = nein ∧ ordentlichAufzunehmen { muster with unterrichtssprache := offen } = offen := by
  decide

/-- Ausnahmen bei der Sprache: Volksgruppenschulen, überwiegend englischer Unterricht und die Zeit nach dem außerordentlichen Schulbesuch. -/
theorem aufnahme_sprache_ausnahmen :
    ordentlichAufzunehmen { muster with unterrichtssprache := nein, volksgruppenschule := true } = ja ∧
    ordentlichAufzunehmen { muster with unterrichtssprache := nein, nachAusserordentlichemBesuch := true } = ja ∧
    ordentlichAufzunehmen { muster with unterrichtssprache := nein, ueberwiegendEnglisch := true, andereUnterrichtssprache := ja } = ja ∧
    ordentlichAufzunehmen { muster with unterrichtssprache := nein, ueberwiegendEnglisch := true } = nein ∧
    ordentlichAufzunehmen { muster with unterrichtssprache := nein, andereUnterrichtssprache := ja } = nein := by
  decide

/-- Bei Kindern mit Behinderung wird die gesundheitliche Eignung nicht noch einmal geprüft, wenn das Förderverfahren sie schon geprüft hat. -/
theorem aufnahme_foerderbedarf :
    ordentlichAufzunehmen { muster with gesundheitlichGeeignet := nein, imFoerderverfahrenGeprueft := true } = ja ∧
    ordentlichAufzunehmen { muster with sonstGeeignet := nein, imFoerderverfahrenGeprueft := true } = nein := by
  decide

/-- An derselben Schule und in derselben Schulart ist keine neue Anmeldung nötig. -/
theorem aufnahme_gilt_weiter :
    neueAnmeldungNoetig true true false = false ∧ neueAnmeldungNoetig false true false = true ∧ neueAnmeldungNoetig true false false = true ∧ neueAnmeldungNoetig true true true = true := by
  decide

/-- Wer kein passendes Zeugnis hat, muss zur Einstufungsprüfung zugelassen werden, außer er ist zu jung oder hat die Stufe davor gerade erst besucht. Lag das Schuljahr davor im Ausland, ist es offen. -/
theorem einstufung_zulassung :
    zurEinstufungspruefung .sekundarschule false false nein = ja ∧ zurEinstufungspruefung .grundschule4 false false nein = ja ∧ zurEinstufungspruefung .sekundarschule true false nein = nein ∧
    zurEinstufungspruefung .sekundarschule false true offen = nein ∧ zurEinstufungspruefung .sekundarschule false false ja = nein ∧ zurEinstufungspruefung .sekundarschule false false offen = offen := by
  decide

/-- Für die ersten drei Stufen der Volksschule gibt es keine Einstufungsprüfung, in der Berufsschule nur in zwei Fällen. -/
theorem einstufung_ziele :
    [Ziel.grundschuleBis3, .berufsschule true true, .berufsschule true false, .berufsschule false true].map (zurEinstufungspruefung · false false nein) = [nein, ja, nein, nein] := by
  decide

/-- Eine Wiederholung steht zu, und zwar nur in den Gebieten mit „Nicht genügend“. Auf den Entfall der Prüfung gibt es kein Recht. -/
theorem einstufung_wiederholung :
    einstufungWiederholen 0 = nein ∧ einstufungWiederholen 1 = ja ∧ einstufungWiederholen 2 = offen ∧ zuWiederholen [("Deutsch", 4), ("Mathematik", 5), ("Englisch", 5)] = ["Mathematik", "Englisch"] ∧
    pruefungEntfaellt ja = offen ∧ pruefungEntfaellt nein = nein := by
  decide

/-- Das Kind gehört ab dem Tag nach Schulschluss zur neuen Schule. Endet der Unterricht am 2. Juli 2027, ist es der 3. Juli. -/
theorem neue_schule_ab_ferienbeginn :
    neueSchuleAb false true ⟨2027, 7, 2⟩ = some ⟨2027, 7, 3⟩ ∧ neueSchuleAb true true ⟨2027, 7, 2⟩ = none ∧ neueSchuleAb false false ⟨2027, 7, 2⟩ = none := by
  decide +kernel

/-- Befund: Eine Privatschule muss eine Ablehnung nach dem SchUG nicht begründen. Ihr Vertrag ist aber unwirksam, wenn das Kind die Voraussetzungen nicht erfüllt. Ein Kind mit zu wenig Deutsch darf sie als außerordentlichen Schüler aufnehmen. -/
theorem privatschule_vertrag :
    ablehnungSchriftlichBegruenden false = true ∧ ablehnungSchriftlichBegruenden true = false ∧ privatschulvertragWirksam muster true nein = ja ∧
    privatschulvertragWirksam { muster with voraussetzungen := nein } true nein = nein ∧ privatschulvertragWirksam { muster with unterrichtssprache := nein } true ja = ja ∧ privatschulvertragWirksam muster false ja = nein := by
  decide

/-- Zur Aufnahmsprüfung darf man antreten, bevor die letzte Schulstufe abgeschlossen ist. Fehlt etwas anderes, etwa die Unterrichtssprache, reicht das nicht. -/
theorem aufnahmspruefung_zulassung :
    zurAufnahmspruefung { muster with voraussetzungen := nein } true = ja ∧ zurAufnahmspruefung { muster with voraussetzungen := nein } false = nein ∧ zurAufnahmspruefung muster false = ja ∧
    zurAufnahmspruefung { muster with unterrichtssprache := nein } true = nein ∧ zurAufnahmspruefung { muster with gesundheitlichGeeignet := nein } true = nein := by
  decide

/-- Bei Gleichstand der Prüfer entscheidet der Schulleiter, sonst nicht. -/
theorem aufnahmspruefung_abstimmung :
    bestanden 2 1 false = true ∧ bestanden 1 2 true = false ∧ bestanden 2 2 true = true ∧ bestanden 2 2 false = false := by
  decide

/-- Befund: Eine bestandene Aufnahmsprüfung gilt drei Schuljahre. Die Prüfung für die HTL oder HAK gilt auch für die mittlere Schule, umgekehrt nicht. -/
theorem aufnahmspruefung_drei_jahre :
    [2025, 2026, 2027, 2028, 2029].map (pruefungBerechtigt .ahs .ahs 2026 · false) = [false, true, true, true, false] ∧
    pruefungBerechtigt .berufsbildendeHoehere .berufsbildendeMittlere 2026 2026 false = true ∧ pruefungBerechtigt .berufsbildendeMittlere .berufsbildendeHoehere 2026 2026 false = false ∧
    pruefungBerechtigt .berufsbildendeHoehere .ahs 2026 2026 false = false ∧ pruefungBerechtigt .berufsbildendeHoehere .berufsbildendeHoehere 2026 2026 true = false ∧ pruefungBerechtigt .ahs .ahs 2026 2026 true = true := by
  decide

/-- Für dasselbe Schuljahr darf man nicht noch einmal antreten, für die zwei folgenden schon. Dann zählt das bessere Ergebnis. -/
theorem aufnahmspruefung_nochmals :
    [2025, 2026, 2027, 2028, 2029].map (nochmalsAntreten 2026) = [offen, nein, ja, ja, offen] ∧ giltAlsBestanden true false = true ∧ giltAlsBestanden false true = true ∧ giltAlsBestanden false false = false ∧
    zeugnisAufVerlangen true true = ja ∧ zeugnisAufVerlangen false true = offen ∧ zeugnisAufVerlangen true false = nein := by
  decide

end AustrianLawLean.SchUG.Aufnahme
