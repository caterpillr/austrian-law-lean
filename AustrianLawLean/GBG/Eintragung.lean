import AustrianLawLean.ABGB.Kauf

/-!
# Grundbuch: Eintragungsgrundsatz, Arten der Eintragung und Urkunden (GBG §§ 4, 8, 9, 26, 27, 31, 32, 33)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Allgemeines Grundbuchsgesetz 1955 (Gesetzesnummer
10001941). § 4 (`NOR12025520`), § 8 (`NOR12025524`), § 9 (`NOR12025525`), § 26 (`NOR12025542`),
§ 27 (`NOR40138273`), § 31 (`NOR40204928`), § 32 (`NOR12025548`), § 33 (`NOR40173191`).

Zitate:
* **§ 4 GBG:** „Die Erwerbung, Übertragung, Beschränkung und Aufhebung der bücherlichen Rechte (§ 9)
  wird nur durch ihre Eintragungen in das Hauptbuch erwirkt.“
* **§ 8 GBG:** „Die grundbücherlichen Eintragungen sind: 1. Einverleibungen (unbedingte
  Rechtserwerbungen oder Löschungen – Intabulationen oder Extabulationen), die ohne weitere
  Rechtfertigung oder 2. Vormerkungen (bedingte Rechtserwerbungen oder Löschungen – Pränotationen),
  die nur unter der Bedingung ihrer nachfolgenden Rechtfertigung die Erwerbung, Übertragung,
  Beschränkung oder Erlöschung bücherlicher Rechte bewirken, oder 3. bloße Anmerkungen.“
* **§ 9 GBG:** „Im Grundbuch können nur dingliche Rechte und Lasten, ferner das Wiederkaufs- und das
  Vorkaufsrecht (§§ 1070 und 1073 ABGB.) sowie das Bestandrecht (§ 1095 ABGB.) eingetragen werden.“
* **§ 26 GBG:** „(1) Einverleibungen und Vormerkungen können nur auf Grund von Urkunden bewilligt
  werden, die in der zu ihrer Gültigkeit vorgeschriebenen Form ausgefertigt sind. (2) Diese Urkunden
  müssen, wenn es sich um die Erwerbung oder Umänderung eines dinglichen Rechtes handelt, einen
  gültigen Rechtsgrund enthalten.“
* **§ 27 GBG:** „(1) Die Urkunden, auf Grund deren eine bücherliche Eintragung geschehen soll, müssen
  frei von solchen sichtbaren Mängeln sein, durch die ihre Glaubwürdigkeit geschwächt wird, und, wenn
  sie aus mehreren Bogen bestehen, so geheftet sein, daß kein Bogen unterschoben werden kann. Sie
  müssen ferner einwandfrei lesbar und zur Aufnahme in die Urkundendatenbank (§ 2 Abs. 4 GUG)
  geeignet sein. (2) Sie müssen auch eine solche Bezeichnung der an dem Rechtsgeschäft beteiligten
  Personen enthalten, dass diese nicht mit anderen verwechselt werden können; bei natürlichen
  Personen muss das Geburtsdatum angegeben werden, bei Rechtsträgern, die im Firmenbuch eingetragen
  sind, die Firmenbuchnummer, und bei inländischen Vereinen die Vereinsregisterzahl (ZVR-Zahl). (3)
  Diese Urkunden müssen überdies die Angabe des Ortes, Tages, Monates und Jahres der Ausfertigung der
  Urkunde enthalten.“
* **§ 31 Abs 1 und 2 GBG:** „(1) Die Einverleibung (§ 8 Z 1) kann nur auf Grund öffentlicher
  Urkunden oder solcher Privaturkunden geschehen, auf denen die Unterschriften der Parteien
  gerichtlich oder notariell beglaubigt sind und der Beglaubigungsvermerk bei natürlichen Personen
  auch das Geburtsdatum enthält. (2) Die gerichtliche oder notarielle Beglaubigung der Unterschrift
  auf einer Privaturkunde ist nicht erforderlich, wenn diese Urkunde mit der genehmigenden Erklärung
  einer Behörde des Bundes oder eines Landes versehen ist, die berufen erscheint, die Interessen
  desjenigen wahrzunehmen, dessen Recht beschränkt, belastet, aufgehoben oder auf eine andere Person
  übertragen werden soll.“
* **§ 32 Abs 1 GBG:** „Privaturkunden, auf Grund deren eine Einverleibung stattfinden soll, müssen
  außer den Erfordernissen der §§ 26, 27 enthalten: a) die genaue Angabe der Liegenschaft oder des
  Rechtes, in betreff deren die Einverleibung erfolgen soll; b) die ausdrückliche Erklärung
  desjenigen, dessen Recht beschränkt, belastet, aufgehoben oder auf eine andere Person übertragen
  werden soll, daß er in die Einverleibung einwillige.“
* **§ 33 Abs 1 lit a GBG:** „Öffentliche Urkunden, auf Grund deren Einverleibungen stattfinden
  können, sind: a) die über Rechtsgeschäfte von einer öffentlichen Behörde oder von einem Notar
  innerhalb der Grenzen ihrer Amtsbefugnisse aufgenommenen Urkunden, wenn sie mit den im § 32
  vorgeschriebenen Erfordernissen versehen sind;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **RS0010950** (ECLI:AT:OGH0002:1977:RS0010950, zuletzt 5 Ob 22/26k): „Eine Grundbuchsurkunde ist in
  ihrer Gesamtheit zu beurteilen. Auch die Aufsandungserklärung ist ein Teil des Konsensualvertrages.“
  Im Modell: Eine einzige `Urkunde` trägt Rechtsgrund und Aufsandungserklärung (Abs 2 des § 32 lässt
  die Erklärung auch in einer besonderen Urkunde zu; das ist nicht modelliert).
* **RS0060642** (ECLI:AT:OGH0002:1989:RS0060642, zuletzt 5 Ob 88/24p): „Bleiben Zweifel daran offen,
  ob eine ausdrückliche Aufsandungserklärung desjenigen, dessen Recht beschränkt, belastet oder
  aufgehoben werden soll, vorhanden ist, kann in der Abweisung des Antrages auf lastenfreie
  Abschreibung von Liegenschaftsteilstücken kein Rechtsirrtum erblickt werden.“ Als Satz (Anwendung auf
  die Einverleibung des Eigentums, Analogie): `ohne_aufsandung_nicht_einverleibbar`.

## Befunde

* **Ohne Aufsandungserklärung keine Einverleibung (`ohne_aufsandung_nicht_einverleibbar`):** Egal wie
  vollständig die übrige Urkunde ist, fehlt die ausdrückliche Einwilligung des Verkäufers in die
  Einverleibung, kann das Eigentum nicht eingetragen werden (§ 32 Abs 1 lit b, auch für öffentliche
  Urkunden nach § 33 Abs 1 lit a).
* **Beglaubigung nur für Privaturkunden (`oeffentliche_urkunde_ohne_beglaubigung`):** Eine
  öffentliche Urkunde (Notariatsakt) braucht keine Beglaubigung der Unterschriften; eine Privaturkunde
  (der übliche Kaufvertrag) schon, samt Geburtsdatum im Beglaubigungsvermerk
  (`privaturkunde_braucht_beglaubigung`).
* **Eintragung statt Vertrag (`ohne_eintragung_kein_erwerb`):** Ohne jede Eintragung ändert sich das
  bücherliche Recht nicht, mit Einverleibung unbedingt, mit Vormerkung nur bedingt (§§ 4, 8).
* **Jeder einzelne Mangel genügt (`jeder_mangel_verhindert`):** Die Mängelliste enthält genau die
  Erfordernisse der §§ 26, 27, 31, 32; fehlt eines, ist die Urkunde nicht einverleibungsfähig.

**Annahme:** Die „Form“ nach § 26 Abs 1, der „gültige Rechtsgrund“ nach § 26 Abs 2 und das Fehlen
„sichtbarer Mängel“ (§ 27 Abs 1) sind Parameter (Bool). Dass Anmerkungen keine Rechtsänderung
bewirken, ist eine Lesart: § 8 Z 1 und 2 beschreiben die Wirkung für Einverleibung und Vormerkung,
Z 3 nennt „bloße Anmerkungen“.

## Nicht modelliert

Die Prüfung durch das Grundbuchsgericht im Verfahren (§§ 94 ff), Vormerkung im Einzelnen (§§ 35 ff),
Rechtfertigung, Berichtigung, Löschung, Urkundensammlung, ausländische Urkunden (§ 31 Abs 3 bis 5)
und Urkunden eines Machthabers (§ 31 Abs 6), die Aufsandungserklärung in einer besonderen Urkunde
oder im Gesuch (§ 32 Abs 2), sonstige öffentliche Urkunden (§ 33 Abs 1 lit b bis d, Abs 2), die
Rangordnung (siehe `GBG.Rangordnung`), Gebühren (siehe `GGG`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GBG.Eintragung

/-- Arten der Eintragung (§ 8). -/
inductive Eintragungsart where
  /-- Einverleibung (Intabulation): unbedingte Rechtserwerbung (§ 8 Z 1). -/
  | einverleibung
  /-- Vormerkung (Pränotation): bedingte Rechtserwerbung (§ 8 Z 2). -/
  | vormerkung
  /-- Bloße Anmerkung (§ 8 Z 3). -/
  | anmerkung
  deriving DecidableEq, Repr

/-- Wirkung einer Eintragung auf das bücherliche Recht. -/
inductive Wirkung where
  /-- Das Recht wird unbedingt erworben (Einverleibung). -/
  | unbedingterErwerb
  /-- Das Recht wird nur unter der Bedingung der Rechtfertigung erworben (Vormerkung). -/
  | bedingterErwerb
  /-- Keine Änderung des bücherlichen Rechts (keine Eintragung oder bloße Anmerkung; Lesart zu § 8
      Z 3, siehe Dateikopf). -/
  | keineRechtsaenderung
  deriving DecidableEq, Repr

/-- § 4 mit § 8: Wirkung einer (möglichen) Eintragung; `none` heißt: nicht eingetragen. -/
def wirkung : Option Eintragungsart → Wirkung
  | some .einverleibung => .unbedingterErwerb
  | some .vormerkung => .bedingterErwerb
  | some .anmerkung => .keineRechtsaenderung
  | none => .keineRechtsaenderung

/-- Befund (§ 4): Ohne Eintragung ändert sich das bücherliche Recht nicht. -/
theorem ohne_eintragung_kein_erwerb : wirkung none = .keineRechtsaenderung := rfl

/-- Gegenstände, die im Grundbuch stehen können (§ 9). -/
inductive Recht where
  | dingRecht
  | dingLast
  | wiederkaufsrecht
  | vorkaufsrecht
  | bestandrecht
  /-- Etwa eine bloße Geldforderung ohne Pfandrecht. -/
  | persoenlicheForderung
  deriving DecidableEq, Repr

/-- § 9: Eintragbar sind dingliche Rechte und Lasten, Wiederkaufs-, Vorkaufs- und Bestandrecht. -/
def eintragbar : Recht → Bool
  | .persoenlicheForderung => false
  | _ => true

/-- Art der Urkunde (§ 31 Abs 1, § 33 Abs 1 lit a). -/
inductive Urkundenart where
  /-- Öffentliche Urkunde, etwa Notariatsakt (§ 33 Abs 1 lit a). -/
  | oeffentlich
  /-- Privaturkunde, etwa der übliche schriftliche Kaufvertrag. -/
  | privat
  deriving DecidableEq, Repr

/-- Beglaubigung der Unterschriften der Parteien (§ 31 Abs 1). -/
inductive Beglaubigung where
  | keine
  | gerichtlich
  | notariell
  deriving DecidableEq, Repr

/-- Eine Urkunde, auf Grund derer die Einverleibung des Eigentums begehrt wird. -/
structure Urkunde where
  /-- Öffentliche Urkunde oder Privaturkunde. -/
  art : Urkundenart
  /-- § 26 Abs 1: in der zur Gültigkeit vorgeschriebenen Form ausgefertigt. -/
  formGueltig : Bool
  /-- § 26 Abs 2: enthält einen gültigen Rechtsgrund (hier: gültiger Kaufvertrag). -/
  rechtsgrundGueltig : Bool
  /-- § 27 Abs 1: frei von sichtbaren Mängeln, geheftet. -/
  ohneSichtbareMaengel : Bool
  /-- § 27 Abs 1 Satz 2: einwandfrei lesbar und für die Urkundendatenbank geeignet. -/
  lesbar : Bool
  /-- § 27 Abs 2: Personen unverwechselbar bezeichnet; bei natürlichen Personen mit Geburtsdatum,
      bei Firmen mit Firmenbuchnummer, bei Vereinen mit ZVR-Zahl. -/
  personenBezeichnet : Bool
  /-- § 27 Abs 3: Ort, Tag, Monat und Jahr der Ausfertigung. -/
  ortUndDatum : Bool
  /-- § 31 Abs 1: Beglaubigung der Unterschriften der Parteien. -/
  beglaubigung : Beglaubigung
  /-- § 31 Abs 1: Der Beglaubigungsvermerk enthält bei natürlichen Personen das Geburtsdatum. -/
  vermerkMitGeburtsdatum : Bool
  /-- § 31 Abs 2: Die Privaturkunde trägt die genehmigende Erklärung einer Behörde. -/
  behoerdlicheGenehmigung : Bool
  /-- § 32 Abs 1 lit a: genaue Angabe der Liegenschaft. -/
  liegenschaftBezeichnet : Bool
  /-- § 32 Abs 1 lit b: ausdrückliche Erklärung des Verkäufers, in die Einverleibung
      einzuwilligen (Aufsandungserklärung). -/
  aufsandungserklaerung : Bool
  deriving DecidableEq, Repr

/-- Die Mängel, an denen eine Einverleibung scheitert. -/
inductive Mangel where
  | form
  | rechtsgrund
  | sichtbareMaengel
  | nichtLesbar
  | personenNichtBezeichnet
  | ortUndDatumFehlt
  | unterschriftenNichtBeglaubigt
  | beglaubigungsvermerkOhneGeburtsdatum
  | liegenschaftNichtBezeichnet
  | aufsandungserklaerungFehlt
  deriving DecidableEq, Repr

/-- Eine Beglaubigung der Unterschriften ist erforderlich: bei Privaturkunden ohne behördliche
    Genehmigung (§ 31 Abs 1 und 2). -/
def beglaubigungNoetig (u : Urkunde) : Bool :=
  u.art == .privat && !u.behoerdlicheGenehmigung

/-- Die Mängel einer Urkunde nach §§ 26, 27, 31 Abs 1 und 2, 32 Abs 1 und 33 Abs 1 lit a. -/
def maengel (u : Urkunde) : List Mangel :=
  (if u.formGueltig then [] else [.form]) ++
  (if u.rechtsgrundGueltig then [] else [.rechtsgrund]) ++
  (if u.ohneSichtbareMaengel then [] else [.sichtbareMaengel]) ++
  (if u.lesbar then [] else [.nichtLesbar]) ++
  (if u.personenBezeichnet then [] else [.personenNichtBezeichnet]) ++
  (if u.ortUndDatum then [] else [.ortUndDatumFehlt]) ++
  (if beglaubigungNoetig u && u.beglaubigung == .keine
    then [.unterschriftenNichtBeglaubigt] else []) ++
  (if beglaubigungNoetig u && u.beglaubigung != .keine && !u.vermerkMitGeburtsdatum
    then [.beglaubigungsvermerkOhneGeburtsdatum] else []) ++
  (if u.liegenschaftBezeichnet then [] else [.liegenschaftNichtBezeichnet]) ++
  (if u.aufsandungserklaerung then [] else [.aufsandungserklaerungFehlt])

/-- Die Urkunde genügt für die Einverleibung des Eigentums (keine Mängel). -/
def einverleibbar (u : Urkunde) : Bool := (maengel u).isEmpty

/-- Befund (§ 32 Abs 1 lit b): Ohne Aufsandungserklärung ist die Urkunde nicht einverleibungsfähig,
    gleichgültig, was sonst darin steht. -/
theorem ohne_aufsandung_nicht_einverleibbar (u : Urkunde) (h : u.aufsandungserklaerung = false) :
    einverleibbar u = false ∧ Mangel.aufsandungserklaerungFehlt ∈ maengel u := by
  simp [einverleibbar, maengel, h]

/-- Befund (§ 31 Abs 1): Eine Privaturkunde ohne Beglaubigung (und ohne behördliche Genehmigung)
    ist nicht einverleibungsfähig. -/
theorem privaturkunde_braucht_beglaubigung (u : Urkunde) (hp : u.art = .privat)
    (hb : u.beglaubigung = .keine) (hg : u.behoerdlicheGenehmigung = false) :
    einverleibbar u = false := by
  simp [einverleibbar, maengel, beglaubigungNoetig, hp, hb, hg]

/-- Befund (§ 31 Abs 1, § 33 Abs 1 lit a): Bei einer öffentlichen Urkunde ist nie die Beglaubigung
    der Unterschriften der Grund für die Abweisung. -/
theorem oeffentliche_urkunde_ohne_beglaubigung (u : Urkunde) (ho : u.art = .oeffentlich) :
    Mangel.unterschriftenNichtBeglaubigt ∉ maengel u ∧
    Mangel.beglaubigungsvermerkOhneGeburtsdatum ∉ maengel u := by
  simp [maengel, beglaubigungNoetig, ho]

/-- Eine vollständige Urkunde: Privaturkunde, notariell beglaubigt (mit Geburtsdatum), mit
    Aufsandungserklärung. -/
def musterUrkunde : Urkunde where
  art := .privat
  formGueltig := true
  rechtsgrundGueltig := true
  ohneSichtbareMaengel := true
  lesbar := true
  personenBezeichnet := true
  ortUndDatum := true
  beglaubigung := .notariell
  vermerkMitGeburtsdatum := true
  behoerdlicheGenehmigung := false
  liegenschaftBezeichnet := true
  aufsandungserklaerung := true

/-- Nicht-Leerheit: Die Musterurkunde ist einverleibungsfähig, und ein Notariatsakt ohne
    Beglaubigung ebenfalls. -/
theorem muster_einverleibbar :
    einverleibbar musterUrkunde = true ∧
    einverleibbar { musterUrkunde with art := .oeffentlich, beglaubigung := .keine,
                                       vermerkMitGeburtsdatum := false } = true ∧
    einverleibbar { musterUrkunde with art := .privat, beglaubigung := .keine,
                                       behoerdlicheGenehmigung := true } = true := by
  decide

/-- Befund: Jedes einzelne Erfordernis ist notwendig; fehlt eines der zehn, scheitert die
    Einverleibung, und die Mängelliste nennt genau diesen Mangel. -/
theorem jeder_mangel_verhindert :
    maengel { musterUrkunde with formGueltig := false } = [.form] ∧
    maengel { musterUrkunde with rechtsgrundGueltig := false } = [.rechtsgrund] ∧
    maengel { musterUrkunde with ohneSichtbareMaengel := false } = [.sichtbareMaengel] ∧
    maengel { musterUrkunde with lesbar := false } = [.nichtLesbar] ∧
    maengel { musterUrkunde with personenBezeichnet := false } = [.personenNichtBezeichnet] ∧
    maengel { musterUrkunde with ortUndDatum := false } = [.ortUndDatumFehlt] ∧
    maengel { musterUrkunde with beglaubigung := .keine } = [.unterschriftenNichtBeglaubigt] ∧
    maengel { musterUrkunde with vermerkMitGeburtsdatum := false }
      = [.beglaubigungsvermerkOhneGeburtsdatum] ∧
    maengel { musterUrkunde with liegenschaftBezeichnet := false }
      = [.liegenschaftNichtBezeichnet] ∧
    maengel { musterUrkunde with aufsandungserklaerung := false }
      = [.aufsandungserklaerungFehlt] := by
  decide

/-- Beispiele zu §§ 4, 8, 9: alle Ausgänge von `wirkung` und `eintragbar`. -/
example : wirkung (some .einverleibung) = .unbedingterErwerb ∧
    wirkung (some .vormerkung) = .bedingterErwerb ∧
    wirkung (some .anmerkung) = .keineRechtsaenderung ∧
    eintragbar .vorkaufsrecht = true ∧ eintragbar .persoenlicheForderung = false := by
  decide

end AustrianLawLean.GBG.Eintragung
