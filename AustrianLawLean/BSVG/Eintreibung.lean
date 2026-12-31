import AustrianLawLean.GSVG.Eintreibung
import AustrianLawLean.GSVG.Nachentrichtung
import AustrianLawLean.ASVG.Beitragshaftung67
import AustrianLawLean.ASVG.Faelligkeit58

/-!
# BSVG: Beitragszuschlag, Eintreibung, Haftung, Verjährung, Nachentrichtung und Rückforderung (§§ 34 bis 40)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 34 (`NOR40071172`), § 35
(`NOR40006053`), § 36 (`NOR40120833`), § 37 (`NOR40120159`), § 38 (`NOR40246538`), § 39 (`NOR40120161`), § 39a
(`NOR40167815`), § 40 (`NOR40211470`).

Zitate:
* **§ 34 Abs 1 BSVG:** „Der Beitragszuschlag darf jedoch die Höhe der Verzugszinsen gemäß § 59 Abs. 1 des Allgemeinen
  Sozialversicherungsgesetzes nicht unterschreiten.“
* **§ 34 Abs 3 BSVG:** „Nach erfolgloser Mahnung gemäß Abs. 2 hat der Versicherungsträger einen Beitragszuschlag im Ausmaß
  von 5 v. H. des eingemahnten Beitrages vorzuschreiben. Der Beitragszuschlag kann bis zum Ausmaß des eingemahnten
  Beitrages erhöht werden.“
* **§ 38 Abs 2 BSVG:** „für die Zeit von höchstens zwölf Monaten vom Tag des Erwerbes zurückgerechnet.“
* **§ 39 Abs 1 BSVG:** „binnen drei Jahren vom Tag der Fälligkeit der Beiträge“; „verlängert sich jedoch auf fünf Jahre“.
* **§ 39a Abs 1 BSVG:** „von Pflichtversicherten nach § 2 Abs. 1 Z 1 jedoch nur soweit nicht Beiträge im Sinne des § 33
  rückständig sind.“
* **§ 40 Abs 1 BSVG:** „Das Recht auf Rückforderung verjährt nach Ablauf von fünf Jahren nach deren Zahlung.“

## Rechtsprechung

VwGH-Rechtssätze abgefragt am 31. Dezember 2026 für „BSVG §34“ (7), „BSVG §38“ (12), „BSVG §39“ (13), „BSVG §40“ (6, alle
gelesen), teils nur die Rechtssätze gelesen. VwGH 93/08/0188: Der Beitragszuschlag setzt dem Grunde nach kein Verschulden
voraus. VwGH 2005, 2003/08/0204 (`ECLI:AT:VWGH:2005:2003080204.X01`): Untergrenze des Zuschlags sind die Verzugszinsen; die
wirtschaftlichen Verhältnisse wirken auf die Höhe. VwGH 93/08/0205: Rückforderung, fünf Jahre ab Zahlung. VwGH 88/08/0002:
Solange eine rechtskräftige Vorschreibung besteht, ist die Entrichtung nicht ungebührlich (Eingabe in `rueckforderbar`). VwGH
2013/08/0243: Die Unterbrechung der Einforderung setzt keine Kenntnis des Schuldners voraus. VwGH 97/08/0652: fünf Jahre nur
bei Verschulden. Justiz, VfGH, BVwG nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Stundung und Verzugszinsen:** §§ 34 bis 40 enthalten keine eigene Regel darüber (siehe `BSVG.Faelligkeit`).

## Befunde

* **Nach erfolgloser Mahnung sind 5 Prozent Zuschlag Pflicht, bis zur vollen Höhe möglich (`mahnzuschlag_grenzen`).**
* **Betriebsübernahme: Haftung für höchstens zwölf Monate (`erwerber_zwoelf_monate`).**
* **Bezahlte, nicht geschuldete Beiträge sind fünf Jahre ab der Zahlung rückforderbar (`bsvg_rueckforderung_fuenf_jahre`).**

## Annahmen

(1) Die Verzugszinsen nach § 59 Abs 1 ASVG und die Höchstgrenzen des Zuschlags sind Eingaben in Cent. (2) Das Ende der
Zwei-Wochen-Frist verschiebt sich an Wochenenden und Feiertagen: offen, wenn es das Ergebnis ändert. (3) Ob der Samstag für
§ 34 Abs 3a als Werktag zählt, ist offen und als Eingabe geführt. (4) Die Haftung (§ 38 Abs 2 bis 8) folgt dem gleich
gebauten § 67 ASVG (`ASVG.Beitragshaftung67`); Abweichungen wurden beim Vergleich der Sätze nicht gefunden.

Mutationstest: 93 Mutanten, 82 gültig, 80 getötet. Die zwei Überlebenden vertauschen Glieder einer Konjunktion und sind
gleichwertig.

## Nicht modelliert

@nicht-modelliert p34/abs1/satz1: Einleitung: Zuschlag bei nicht oder verspätet erstatteter Anmeldung, gerechnet in `zuschlagZulaessig`
@nicht-modelliert p34/abs1/s1/satz1: Ermessen bei der Höhe: wirtschaftliche Verhältnisse und Art des Meldeverstoßes, ohne Zahl
@nicht-modelliert p35/t1: Auskunft über Rückstände auf Verlangen, ohne eigene Rechnung
@nicht-modelliert p36/abs1: Verwaltungsvollstreckung nach dem VVG
@nicht-modelliert p36/abs2/satz4: Zusammenfassung der Beiträge und Zuschläge im Ausweis, Ermessen der Darstellung
@nicht-modelliert p36/abs4/satz4: Anwaltskosten nur im Rechtsmittelverfahren, keine Höhe bestimmt
@nicht-modelliert p36/abs4/satz5: Verbleib der Kostenersätze beim Träger
@nicht-modelliert p37/abs1: Insolvenz nach der Insolvenzordnung
@nicht-modelliert p38/abs4/satz1: Einleitung der Z 1 bis 3, gerechnet in `nachfolgerHaftet`
@nicht-modelliert p38/abs5/satz1: Einleitung der Z 1 bis 6, gerechnet in `istAngehoerig`
@nicht-modelliert p38/abs6/satz3: Verweis auf §§ 22 bis 24 BAO
@nicht-modelliert p39/abs1/satz5: Anmerkung zum aufgehobenen Abs 2
@nicht-modelliert p39/abs3/satz3: Bei Insolvenz gelten die Vorschriften der Insolvenzordnung, `einforderungNochMoeglich` sagt dann offen
@nicht-modelliert p39a/abs1/satz3: Beitragsschuldnerin ist die versicherte Person, ohne eigene Rechnung
@nicht-modelliert p39a/abs2/satz2: Ausnahme bei nachgewiesener Unerlässlichkeit, als Eingabe in `ausgeschlossenKindZeiten`
@nicht-modelliert p40/abs2/satz1: Sperre bei Formalversicherung oder Leistungsbezug, gerechnet in `GSVG.Nachentrichtung.ausgeschlossen`
@nicht-modelliert p40/abs2/satz2: Sperre bei später zuerkannter Leistung, gerechnet in `GSVG.Nachentrichtung.ausgeschlossen`
@nicht-modelliert p40/abs4: Ausnahme von der Sperre bei zu hoher Grundlage, gerechnet in `GSVG.Nachentrichtung.ausgeschlossen`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34 bis 40 BSVG (Beitragszuschlag, Mahnung, Eintreibung, Haftung, Verjährung, Nachentrichtung, Rückforderung), VwGH 2003/08/0204, 88/08/0002, 97/08/0652 | `mahnzuschlag_grenzen`, `erwerber_zwoelf_monate`, `bsvg_rueckforderung_fuenf_jahre`, `bsvg_nachentrichtung`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Eintreibung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## § 34: Beitragszuschlag und Mahnung -/

/-- Wie die Anmeldung zur Pflichtversicherung ausblieb. -/
inductive Meldeverstoss where
  | nicht
  | verspaetet
  deriving DecidableEq, Repr

/-- § 34 Abs 1 Z 1 und 2: Höchstbetrag: ohne Anmeldung der nachzuzahlende Beitrag (`nachzuzahlen`), bei verspäteter die
    Beiträge vom Beginn der Pflichtversicherung bis zum Eintreffen der Meldung (`bisMeldung`).
    @key p34/abs1/z1
    @key p34/abs1/z2 -/
def zuschlagObergrenze (v : Meldeverstoss) (nachzuzahlen bisMeldung : Nat) : Nat :=
  match v with
  | .nicht => nachzuzahlen
  | .verspaetet => bisMeldung

/-- § 34 Abs 1: Ist ein Beitragszuschlag dieser Höhe (Cent) zulässig? Nur gegen Meldepflichtige nach § 16, höchstens die
    Obergrenze, mindestens die Verzugszinsen nach § 59 Abs 1 ASVG; 0 heißt kein Zuschlag (Ermessen, »kann«). Übersteigen die
    Verzugszinsen die Obergrenze, ist die Folge offen.
    @key p34/abs1/s1/satz2 -/
def zuschlagZulaessig (meldepflichtig : Bool) (zuschlag obergrenze verzugszinsen : Nat) : Wertung :=
  if !meldepflichtig then .nein
  else if zuschlag = 0 then .ja
  else if obergrenze < verzugszinsen then .offen
  else if verzugszinsen ≤ zuschlag ∧ zuschlag ≤ obergrenze then .ja else .nein

/-- § 34 Abs 2 Satz 1: Zu mahnen ist, wenn nicht binnen zwei Wochen nach der Fälligkeit gezahlt wurde. `gezahlt` ist der
    Tag der Zahlung.
    @key p34/abs2/satz1 -/
def mahnungErforderlich (k : Fristkalender) (faellig : Datum) (gezahlt : Option Datum) : Wertung :=
  match gezahlt with
  | none => .ja
  | some g => (inFristVerschiebungOffen k (faellig.plusTage 14) g).nicht

/-- § 34 Abs 2 Satz 2 und 3: Der Zustelltag ist ohne Nachweis am dritten Tag nach Aufgabe zur Post vermutet
    (`GSVG.Eintreibung.zustelltag`).
    @key p34/abs2/satz3 -/
def zustelltag (aufgabe : Datum) (nachgewiesen : Option Datum) : Datum := GSVG.Eintreibung.zustelltag aufgabe nachgewiesen

/-- § 34 Abs 2 Satz 2: Zahlung binnen zwei Wochen ab Zustellung.
    @key p34/abs2/satz2 -/
def zahlungInMahnfrist (k : Fristkalender) (zustellung tag : Datum) : Wertung :=
  GSVG.Eintreibung.zahlungInMahnfrist k zustellung tag

/-- § 34 Abs 3a: Bei Vorschreibung nach § 39a Abs 1 beginnt die Zwei-Wochen-Frist mit Ablauf des zweiten Werktages nach der
    Aufgabe zur Post; die Vorschreibung ist die Zahlungsaufforderung.
    @key p34/abs3a -/
def nachentrichtungFristbeginn (samstagZaehlt : Bool) (aufgabe : Datum) : Datum :=
  ASVG.Faelligkeit58.faelligVorgeschrieben samstagZaehlt (.post aufgabe)

/-- § 34 Abs 3: Zuschlag nach erfolgloser Mahnung: mindestens 5 % (Pflicht) und höchstens der eingemahnte Beitrag.
    @key p34/abs3/satz1
    @key p34/abs3/satz2 -/
def mahnzuschlagZulaessig (erfolglosGemahnt : Bool) (eingemahnt zuschlag : Nat) : Bool :=
  if erfolglosGemahnt then decide (5 * eingemahnt ≤ 100 * zuschlag ∧ zuschlag ≤ eingemahnt) else decide (zuschlag = 0)

/-- § 34 Abs 4: Bei verspäteter Bekanntgabe der Einnahmen (§ 20 Abs 2 Z 2) kann der Träger 5 % des nachzuzahlenden Betrags
    vorschreiben; der Betrag in Hundertstel Cent, ohne Vorschreibung 0.
    @key p34/abs4 -/
def einnahmenZuschlagMal100 (verspaetet vorgeschrieben : Bool) (nachzuzahlen : Nat) : Nat :=
  if verspaetet && vorgeschrieben then 5 * nachzuzahlen else 0

/-! ## §§ 36, 37: Rückstandsausweis und Rang -/

/-- § 36 Abs 2 Satz 2: Enthält der Ausweis alle Angaben (`GSVG.Eintreibung.ausweisVollstaendig`)?
    @key p36/abs2/satz2 -/
def ausweisVollstaendig (a : ASVG.Eintreibung64.Ausweis) : Bool := GSVG.Eintreibung.ausweisVollstaendig a

/-- § 36 Abs 2 Satz 1 und 3, Abs 3: Exekutionstitel ist der vollständige Ausweis, erst nach erfolgloser Mahnung.
    @key p36/abs2/satz1
    @key p36/abs2/satz3
    @key p36/abs3 -/
def exekutionstitel (a : ASVG.Eintreibung64.Ausweis) (vorherGemahnt : Bool) : Wertung :=
  GSVG.Eintreibung.exekutionstitel a vorherGemahnt

/-- § 36 Abs 4 Satz 1 bis 3: Pauschalierter Kostenersatz: 0,5 %, mindestens 1,45 Euro, für dieselbe Schuldigkeit nur einmal.
    @key p36/abs4/satz1
    @key p36/abs4/satz2
    @key p36/abs4/satz3 -/
def kostenersatz (betragCent : Nat) (schonVorgeschrieben : Bool) : Option Nat :=
  GSVG.Eintreibung.kostenersatz betragCent schonVorgeschrieben

/-- § 37 Abs 2: Rang bei Zwangsverwaltung oder -verpachtung (`GSVG.Eintreibung.rang`).
    @key p37/abs2/satz1
    @key p37/abs2/satz2 -/
def rang (ausDemBetrieb ausDemLetztenJahr liegenschaft : Bool) : GSVG.Eintreibung.Rang :=
  GSVG.Eintreibung.rang ausDemBetrieb ausDemLetztenJahr liegenschaft

/-! ## § 38: Sicherstellung und Haftung -/

/-- § 38 Abs 1 Satz 1: §§ 232 und 233 BAO mit dem Versicherungsträger.
    @key p38/abs1/satz1 -/
def sicherstellung (l : BAO.Einbringung222.Lage232) : BAO.Nachsicht235.Ausgang := GSVG.Eintreibung.sicherstellung l

/-- § 38 Abs 1 Satz 2: Beschwerde nach § 414 ASVG.
    @key p38/abs1/satz2 -/
def rechtsmittelSicherstellung : GSVG.Eintreibung.Rechtsmittel := GSVG.Eintreibung.rechtsmittelSicherstellung

/-- § 38 Abs 2 Satz 1: Fällt die geschuldete Zeit in die zwölf Monate vor dem Erwerb?
    @key p38/abs2/satz1 -/
def imHaftungszeitraum (zeit erwerb : Datum) : Wertung := ASVG.Beitragshaftung67.imHaftungszeitraum zeit erwerb

/-- § 38 Abs 2 Satz 2 und Abs 3: Haftungsbetrag des Erwerbers, mit Anfrage höchstens der ausgewiesene Rückstand; nicht bei
    Erwerb in Vollstreckung, Insolvenz oder durch Treuhänder.
    @key p38/abs2/satz2
    @key p38/abs3 -/
def erwerberHaftungsbetrag (art : ASVG.Beitragshaftung67.Erwerbsart) (rueckstandImZeitraum : Nat) (ausgewiesen : Option Nat) :
    Nat := ASVG.Beitragshaftung67.erwerberHaftungsbetrag art rueckstandImZeitraum ausgewiesen

/-- § 38 Abs 4: Angehörige, wesentlich Beteiligte und Personen mit wesentlichem Einfluss haften wie Erwerber, außer sie
    weisen die Unkenntnis nach. Die Funktion rechnet nur Abs 4: Wird der Betrieb übereignet, haften sie daneben wie jeder
    Erwerber nach Abs 2 (`erwerberHaftungsbetrag`), und dort hilft Unkenntnis nicht.
    @key p38/abs4/z1
    @key p38/abs4/z2
    @key p38/abs4/z3
    @key p38/abs4/s1 -/
def nachfolgerHaftet (art : ASVG.Beitragshaftung67.Erwerbsart) (angehoerig wesentlich einfluss : Bool)
    (unkenntnisNachgewiesen : Wertung) : Wertung :=
  ASVG.Beitragshaftung67.nachfolgerHaftet art angehoerig wesentlich einfluss unkenntnisNachgewiesen

/-- § 38 Abs 5 Z 1 bis 6.
    @key p38/abs5/z1
    @key p38/abs5/z2
    @key p38/abs5/z3
    @key p38/abs5/z4
    @key p38/abs5/z5
    @key p38/abs5/z6 -/
def istAngehoerig (v : ASVG.Beitragshaftung67.Verwandtschaft) : Bool := ASVG.Beitragshaftung67.istAngehoerig v

/-- § 38 Abs 6 Satz 1 und 2: Wesentlich beteiligt ist, wer mehr als ein Viertel am Kapital hat (wirtschaftlicher Gehalt).
    @key p38/abs6/satz1
    @key p38/abs6/satz2 -/
def wesentlichBeteiligt (anteil kapital : Nat) : Bool := ASVG.Beitragshaftung67.wesentlichBeteiligt anteil kapital

/-- § 38 Abs 7: Sachhaftung des Eigentümers dem Betrieb dienender Güter (nur Z 2 und 3 des Abs 4).
    @key p38/abs7 -/
def sachhaftungEigentuemer (dientDemBetrieb fremdesEigentum wesentlich einfluss : Bool) (unkenntnisNachgewiesen : Wertung) :
    Wertung :=
  ASVG.Beitragshaftung67.sachhaftungEigentuemer dientDemBetrieb fremdesEigentum wesentlich einfluss unkenntnisNachgewiesen

/-- § 38 Abs 8: Haftung der Vertreter und Vermögensverwalter bei schuldhafter Pflichtverletzung, soweit uneinbringlich.
    @key p38/abs8/satz1
    @key p38/abs8/satz2 -/
def vertreterHaftet (v : ASVG.Beitragshaftung67.Vertreter) (imRahmen : Bool)
    (uneinbringlich pflichtverletzung verschulden ursaechlich : Wertung) : Wertung :=
  ASVG.Beitragshaftung67.vertreterHaftet v imRahmen uneinbringlich pflichtverletzung verschulden ursaechlich

/-! ## § 39: Verjährung -/

/-- § 39 Abs 1 Satz 1 und 2: Drei oder fünf Jahre Feststellungsverjährung (`GSVG.Eintreibung.feststellungsJahre`).
    @key p39/abs1/satz1
    @key p39/abs1/satz2 -/
def feststellungsJahre (a : GSVG.Eintreibung.Angaben) : Option Nat := GSVG.Eintreibung.feststellungsJahre a

/-- § 39 Abs 1 Satz 3 und 4: Ist die Feststellung am Tag noch möglich, mit Unterbrechung und Hemmung?
    @key p39/abs1/satz3
    @key p39/abs1/satz4 -/
def feststellungNochMoeglich (k : Fristkalender) (beginn : Datum) (a : GSVG.Eintreibung.Angaben) (unterbrechung : Option Datum)
    (hemmung : Option (Datum × Option Datum)) (tag : Datum) : Wertung :=
  GSVG.Eintreibung.feststellungNochMoeglich k beginn a unterbrechung hemmung tag

/-- § 39 Abs 3 Satz 1 und 2: Einforderung verjährt zwei Jahre nach Verständigung, unterbrochen durch Mahnung, gehemmt durch
    Zahlungserleichterung.
    @key p39/abs3/satz1
    @key p39/abs3/satz2 -/
def einforderungNochMoeglich (k : Fristkalender) (festgestellt : Bool) (verstaendigung : Datum) (massnahme : Option Datum)
    (hemmung : Option (Datum × Option Datum)) (insolvenzEroeffnet : Bool) (tag : Datum) : Wertung :=
  GSVG.Eintreibung.einforderungNochMoeglich k festgestellt verstaendigung massnahme hemmung insolvenzEroeffnet tag

/-- § 39 Abs 4: 30 Jahre ab der grundbücherlichen Eintragung keine Verjährungseinrede gegen das Pfandrecht.
    @key p39/abs4 -/
def einredeGegenPfandrechtAusgeschlossen (k : Fristkalender) (eintragung geltendmachung : Datum) : Wertung :=
  GSVG.Eintreibung.einredeGegenPfandrechtAusgeschlossen k eintragung geltendmachung

/-! ## § 39a: Nachentrichtung verjährter Beiträge -/

/-- § 39a Abs 1 Satz 1: Nachentrichtung zur Pensionsversicherung auf Antrag; nur für Pflichtversicherte nach § 2 Abs 1 Z 1
    hindert ein Rückstand nach § 33.
    @key p39a/abs1/satz1 -/
def nachentrichtungMoeglich (pensionsversicherung verjaehrt antrag nachZ1 rueckstand : Wertung) : Wertung :=
  GSVG.Nachentrichtung.nachentrichtungMoeglich pensionsversicherung verjaehrt antrag
    (if nachZ1 = .nein then .nein else rueckstand)

/-- § 39a Abs 1 Satz 2: Antrag bis zum Stichtag nach § 104 Abs 2.
    @key p39a/abs1/satz2 -/
def antragBisStichtag (stichtag antragstag : Datum) : Wertung := GSVG.Nachentrichtung.antragBisStichtag stichtag antragstag

/-- § 39a Abs 2: Ausgeschlossen für Zeiten als hauptberuflich mitarbeitendes Kind (auch Enkel, Wahl-, Stief-, Schwiegerkind),
    die sich mit ab 1971 als Ersatzzeit geltenden Schul- oder Ausbildungszeiten decken, außer die Mitarbeit war
    nachweislich wegen außergewöhnlicher Umstände unerlässlich.
    @key p39a/abs2/satz1 -/
def ausgeschlossenKindZeiten (hauptberufMitarbeitendesKind decktErsatzzeitAb1971 unerlaesslichNachgewiesen : Bool) : Bool :=
  hauptberufMitarbeitendesKind && decktErsatzzeitAb1971 && !unerlaesslichNachgewiesen

/-- § 39a Abs 3: Vervielfachung mit den Aufwertungszahlen (Tausendstel; Ergebnis als Zähler und Nenner).
    @key p39a/abs3 -/
def nachzuentrichten (betragCent : Nat) (aufwertungszahlen : List Nat) : Nat × Nat :=
  GSVG.Nachentrichtung.nachzuentrichten betragCent aufwertungszahlen

/-- § 39a Abs 4: Einbringungsmaßnahmen sind für nachzuentrichtende Beiträge ausgeschlossen.
    @key p39a/abs4 -/
def zwangsweiseEinbringung (s : GSVG.Nachentrichtung.Schuld) : Wertung := GSVG.Nachentrichtung.zwangsweiseEinbringung s

/-! ## § 40: Rückforderung -/

/-- § 40 Abs 1: Rückforderbar, was zu Ungebühr entrichtet wurde, solange keine rechtskräftige Vorschreibung besteht
    (88/08/0002), keine Sperre des Abs 2 und 4 greift und die fünf Jahre ab Zahlung (mit Unterbrechung) nicht abgelaufen
    sind.
    @key p40/abs1/satz1
    @key p40/abs1/satz2
    @key p40/abs1/satz3 -/
def rueckforderbar (zuUngebuehr rechtskraeftigeVorschreibung : Wertung) (sperre : GSVG.Nachentrichtung.Sperre)
    (zahlung : Datum) (verfahren : Option GSVG.Nachentrichtung.Verfahren) (tag : Datum) : Wertung :=
  Wertung.und zuUngebuehr (Wertung.und rechtskraeftigeVorschreibung.nicht
    (Wertung.und (GSVG.Nachentrichtung.ausgeschlossen sperre).nicht
      (GSVG.Nachentrichtung.nichtVerjaehrt zahlung verfahren tag)))

/-- Die Teile, die bei rückwirkender Zuordnung einer Nebentätigkeit zum ASVG überwiesen werden. -/
structure Ueberweisung where
  krankenversicherung : Bool
  pensionsversicherung : Bool
  unfallversicherung : Bool
  /-- Nur die personenbezogenen Teile. -/
  nurPersonenbezogen : Bool
  deriving DecidableEq, Repr

/-- § 40 Abs 3 Satz 1 und 2: Betriebsführer: alle Teile; hauptberuflich beschäftigte Angehörige: nur die personenbezogenen
    Teile der Kranken- und Pensionsversicherung. Abs 1 gilt nicht.
    @key p40/abs3/satz1
    @key p40/abs3/satz2 -/
def ueberweisung (betriebsfuehrer : Bool) : Ueberweisung :=
  if betriebsfuehrer then ⟨true, true, true, false⟩ else ⟨true, true, false, true⟩

/-- § 40 Abs 3 Satz 3 und 4: Anrechnung auf die geschuldeten Beiträge: offene Schuld und zu erstattender Überschuss.
    @key p40/abs3/satz3
    @key p40/abs3/satz4 -/
def anrechnenUeberwiesenes (ueberwiesen geschuldet : Nat) : Nat × Nat :=
  GSVG.Nachentrichtung.anrechnenNachWechsel ueberwiesen geschuldet

/-- Wem die Rückforderung zusteht. -/
inductive Berechtigter where
  | beitragsschuldner
  | verlassenschaft
  deriving DecidableEq, Repr

/-- § 40 Abs 5: Dem Beitragsschuldner nach § 33 Abs 2, in den Fällen der §§ 2 Abs 5 und 3 Abs 3 der Verlassenschaft.
    @key p40/abs5 -/
def rueckforderungsBerechtigt (fortgefuehrtNachTod : Bool) : Berechtigter :=
  if fortgefuehrtNachTod then .verlassenschaft else .beitragsschuldner

/-! ## Sätze -/

/-- Befund: Nach erfolgloser Mahnung mindestens 5 % und höchstens der eingemahnte Betrag; ohne Mahnung keiner. -/
theorem mahnzuschlag_grenzen :
    mahnzuschlagZulaessig true 100000 5000 = true ∧ mahnzuschlagZulaessig true 100000 4999 = false ∧
    mahnzuschlagZulaessig true 100000 100000 = true ∧ mahnzuschlagZulaessig true 100000 100001 = false ∧
    mahnzuschlagZulaessig false 100000 5000 = false ∧ mahnzuschlagZulaessig false 100000 0 = true := by
  decide

/-- Befund: Der Erwerber eines Betriebes haftet für die zwölf Monate vor dem Erwerb, der Grenztag ist offen. -/
theorem erwerber_zwoelf_monate :
    imHaftungszeitraum ⟨2025, 6, 2⟩ ⟨2026, 6, 1⟩ = .ja ∧ imHaftungszeitraum ⟨2025, 6, 1⟩ ⟨2026, 6, 1⟩ = .offen ∧
    imHaftungszeitraum ⟨2025, 5, 31⟩ ⟨2026, 6, 1⟩ = .nein ∧ erwerberHaftungsbetrag .rechtsgeschaeft 900 (some 500) = 500 ∧
    erwerberHaftungsbetrag .rechtsgeschaeft 900 none = 900 ∧ erwerberHaftungsbetrag .insolvenzmasse 900 none = 0 := by
  decide

/-- Befund: Fünf Jahre ab der Zahlung; mit rechtskräftiger Vorschreibung oder Sperre nicht. -/
theorem bsvg_rueckforderung_fuenf_jahre :
    rueckforderbar .ja .nein ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2021, 6, 1⟩ none ⟨2026, 6, 1⟩ = .ja ∧
    rueckforderbar .ja .nein ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2021, 6, 1⟩ none ⟨2026, 6, 10⟩ = .nein ∧
    rueckforderbar .ja .ja ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2024, 6, 1⟩ none ⟨2026, 6, 1⟩ = .nein ∧
    rueckforderbar .ja .nein ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ ⟨2024, 6, 1⟩ none ⟨2026, 6, 1⟩ = .nein := by
  decide

/-- Befund: Die Nachentrichtung hindert ein Rückstand nur bei Pflichtversicherten nach § 2 Abs 1 Z 1; mitarbeitende Kinder
    sind für Schulzeiten ab 1971 ausgeschlossen, außer die Mitarbeit war unerlässlich. -/
theorem bsvg_nachentrichtung :
    nachentrichtungMoeglich .ja .ja .ja .ja .ja ≠ .ja ∧ nachentrichtungMoeglich .ja .ja .ja .nein .ja = .ja ∧
    nachentrichtungMoeglich .ja .ja .ja .ja .nein = .ja ∧ ausgeschlossenKindZeiten true true false = true ∧
    ausgeschlossenKindZeiten true true true = false ∧ ausgeschlossenKindZeiten true false false = false ∧
    ausgeschlossenKindZeiten false true false = false := by
  decide

/-- Beispiele: Zuschlag bei Meldeverstoß, Mahnung, Kostenersatz, Rang, Verjährung. -/
example :
    zuschlagObergrenze .nicht 900 400 = 900 ∧ zuschlagObergrenze .verspaetet 900 400 = 400 ∧
    zuschlagZulaessig true 100 900 50 = .ja ∧ zuschlagZulaessig true 49 900 50 = .nein ∧
    zuschlagZulaessig true 901 900 50 = .nein ∧ zuschlagZulaessig true 0 900 50 = .ja ∧
    zuschlagZulaessig true 30 40 50 = .offen ∧ zuschlagZulaessig false 100 900 50 = .nein ∧
    mahnungErforderlich (argKalender .offen) ⟨2026, 4, 30⟩ none = .ja ∧
    mahnungErforderlich (argKalender .offen) ⟨2026, 4, 30⟩ (some ⟨2026, 5, 13⟩) = .nein ∧
    mahnungErforderlich (argKalender .offen) ⟨2026, 4, 30⟩ (some ⟨2026, 6, 1⟩) = .ja ∧
    einnahmenZuschlagMal100 true true 1000 = 5000 ∧ einnahmenZuschlagMal100 false true 1000 = 0 ∧
    einnahmenZuschlagMal100 true false 1000 = 0 ∧ rang true true false = .vorAbgaben ∧ rang true false true = .wieAbgaben ∧
    feststellungsJahre .ordnungsgemaess = some 3 ∧ feststellungsJahre (.unrichtig .ja) = some 5 ∧
    rueckforderungsBerechtigt true = .verlassenschaft ∧ rueckforderungsBerechtigt false = .beitragsschuldner ∧
    (ueberweisung true).unfallversicherung = true ∧ (ueberweisung false).unfallversicherung = false ∧
    anrechnenUeberwiesenes 100 60 = (0, 40) ∧ rechtsmittelSicherstellung = .beschwerde ∧
    wesentlichBeteiligt 26 100 = true ∧ wesentlichBeteiligt 25 100 = false ∧ istAngehoerig .lebensgefaehrte = true ∧
    istAngehoerig .sonstige = false ∧ zwangsweiseEinbringung .nachentrichtet = .nein := by
  decide

/-- Grenztage von Mahnung, Stichtag und Pfandrecht; jede Voraussetzung der Haftungen und der Einforderung wirkt. -/
example :
    zuschlagZulaessig true 50 50 50 = .ja ∧ zuschlagZulaessig true 50 900 50 = .ja ∧
    zuschlagZulaessig true 900 900 50 = .ja ∧
    mahnungErforderlich (argKalender .offen) ⟨2026, 6, 1⟩ (some ⟨2026, 6, 15⟩) = .nein ∧
    mahnungErforderlich (argKalender .offen) ⟨2026, 6, 1⟩ (some ⟨2026, 6, 16⟩) = .ja ∧
    zahlungInMahnfrist (argKalender .offen) ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = .nein ∧
    nachentrichtungFristbeginn true ⟨2026, 6, 5⟩ = ⟨2026, 6, 8⟩ ∧
    nachentrichtungFristbeginn false ⟨2026, 6, 5⟩ = ⟨2026, 6, 9⟩ ∧
    kostenersatz 100000 false = some 500 ∧ kostenersatz 100000 true = some 0 ∧
    antragBisStichtag ⟨2026, 6, 1⟩ ⟨2026, 5, 4⟩ = .ja ∧ antragBisStichtag ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = .nein ∧
    einredeGegenPfandrechtAusgeschlossen (argKalender .offen) ⟨2000, 1, 10⟩ ⟨2029, 1, 10⟩ = .ja ∧
    einredeGegenPfandrechtAusgeschlossen (argKalender .offen) ⟨2000, 1, 10⟩ ⟨2031, 1, 10⟩ = .nein := by
  decide +kernel

/-- Haftung des Nachfolgers, Sachhaftung, Vertreter, Einforderung und Überweisung. -/
example :
    nachfolgerHaftet .rechtsgeschaeft false false false .nein = .nein ∧
    nachfolgerHaftet .rechtsgeschaeft true false false .nein = .ja ∧
    nachfolgerHaftet .rechtsgeschaeft false true false .nein = .ja ∧
    nachfolgerHaftet .rechtsgeschaeft false false true .nein = .ja ∧
    sachhaftungEigentuemer true true true false .nein = .ja ∧ sachhaftungEigentuemer true true false true .nein = .ja ∧
    sachhaftungEigentuemer false true true false .nein = .nein ∧ sachhaftungEigentuemer true false true false .nein = .nein ∧
    sachhaftungEigentuemer true true false false .nein = .nein ∧
    vertreterHaftet .juristischePerson true .ja .ja .ja .ja = .ja ∧
    vertreterHaftet .juristischePerson false .ja .ja .ja .ja = .nein ∧
    einforderungNochMoeglich (argKalender .offen) true ⟨2026, 1, 10⟩ none none false ⟨2026, 6, 1⟩ = .ja ∧
    einforderungNochMoeglich (argKalender .offen) false ⟨2026, 1, 10⟩ none none false ⟨2026, 6, 1⟩ = .offen ∧
    einforderungNochMoeglich (argKalender .offen) true ⟨2026, 1, 10⟩ none none true ⟨2026, 6, 1⟩ = .offen ∧
    ueberweisung true = ⟨true, true, true, false⟩ ∧ ueberweisung false = ⟨true, true, false, true⟩ := by
  decide +kernel

/-- Der Exekutionstitel braucht die Mahnung. -/
example :
    exekutionstitel ⟨true, true, true, true, false, false, true⟩ true = .ja ∧
    exekutionstitel ⟨true, true, true, true, false, false, true⟩ false ≠ .ja := by
  decide

end AustrianLawLean.BSVG.Eintreibung
