import AustrianLawLean.ASVG.Heilbehelfe137
import AustrianLawLean.ASVG.RehaKur154a
import AustrianLawLean.ASVG.Zahn153
import AustrianLawLean.BKUVG.Kostenerstattung
import AustrianLawLean.BKUVG.Leistungen
import AustrianLawLean.BKUVG.Pflichtversicherung

/-!
# B-KUVG: Heilbehelfe, medizinische Rehabilitation, Zahnbehandlung, Kieferregulierung, Festigung der Gesundheit (§§ 65 bis 65b, 69 bis 70b, 72)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 65 (`NOR40062239`), § 65a (`NOR40211647`), § 65b (`NOR40150981`), § 69 (`NOR40146681`), § 69a (`NOR40161895`), § 70 (`NOR40094922`),
§ 70a (`NOR40211594`), § 70b (`NOR12095550`), § 72 (`NOR40150982`).

Dazu ergänzend gelesen: § 100 Abs 3 (NOR12095586) zum Ersatz vor Ablauf der Gebrauchsdauer und BGBl. II Nr. 386/2026 § 8 zu den Zuzahlungen 2027.

Zitate:
* **§ 65 Abs 2 Satz 1:** „Die Kosten der Heilbehelfe und Hilfsmittel werden von der Versicherungsanstalt nur dann übernommen, wenn sie höher sind als 20% der Höchstbeitragsgrundlage (§ 108 Abs. 3 ASVG).“
* **§ 65 Abs 2 Satz 2:** „10% der Kosten, gerundet auf Cent, mindestens jedoch 20% der Höchstbeitragsgrundlage, sind vom Versicherten zu tragen.“
* **§ 65 Abs 2a Satz 3:** „Die Kosten für Dreistärkengläser (Gleitsicht- und Trifokalgläser) werden nicht übernommen.“
* **§ 65a Abs 5 Satz 1:** „Werden Versicherte (Angehörige) für Rechnung der Versicherungsanstalt in einer der in Abs. 2 Z 1 angeführten Einrichtungen untergebracht, so haben diese eine Zuzahlung zu leisten.“
* **§ 69 Abs 2:** „Die Versicherungsanstalt hat den unentbehrlichen Zahnersatz zu gewähren.“
* **§ 69a Abs 1 Satz 3:** „Behandlungsbedürftigkeit liegt vor, wenn eine erhebliche Zahn- oder Kieferfehlstellung besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt beim OGH (Rechtssätze zu §§ 65 und 69, nicht an den Entscheidungstexten nachgeprüft) und beim VwGH (ohne Treffer zu §§ 65, 69).
* **OGH RS0105188, RS0112295, RS0110814** (ECLI:AT:OGH0002:1996:RS0105188, ECLI:AT:OGH0002:1999:RS0112295, ECLI:AT:OGH0002:1998:RS0110814): Kein Anspruch auf eine nicht medizinisch unentbehrliche
  Zahnersatzversorgung; schließt eine wirksame Verordnung (Satzung, Krankenordnung) den Anspruch aus, darf er nicht unmittelbar auf das Gesetz gestützt werden. Das Modell rechnet den Ausschluss als Eingabe in `zahnersatz`.
* **OGH RS0109537** (ECLI:AT:OGH0002:1998:RS0109537): Heilbehelf oder Hilfsmittel hängt vom Zweck im Einzelfall ab; im B-KUVG regelt § 65 beide, die Schwellen sind dieselben.
* **OGH RS0083786** (ECLI:AT:OGH0002:1990:RS0083786): eine Orthese zur Nachbehandlung als Heilbehelf; ohne eigene Funktion.

## Spannungen

* **Zahnersatz: Anspruch statt Ermessen.** § 69 Abs 2 verlangt die Gewährung des unentbehrlichen Zahnersatzes, ohne die im ASVG (§ 153 Abs 2) erlaubte Kostenbeteiligung und Zuschussform. Das Modell folgt dem Wortlaut.
**Reine Wortlautfragen**
* § 70a Abs 2 Z 3 und Abs 3 nennen ‚Z 1 bis 3‘, obwohl Z 3 selbst die Reisekosten sind und keine Einrichtung; § 155 ASVG nennt ‚Z 1 und 2‘. Das Modell zieht aus Z 3 keine zusätzliche Folge.

* **Kur und 28 Tage.** § 70a Abs 3 verweist für die Zuzahlung auf § 65a Abs 5 zweiten bis vierten Satz; die Höchstzahl von 28 Tagen steht im fünften Satz. Beide Lesarten sind gerechnet (`festigungZuzahlungTage`).

## Befunde

* **Heilbehelfe und Brillen: erst über der Schwelle** (`bkuvg_heilbehelf_2027`): 2027 zahlt die Anstalt erst über 20 % der täglichen Höchstbeitragsgrundlage, bei Brillen über 60 %.
* **Gleitsichtgläser zahlen auch Befreite selbst** (`bkuvg_dreistaerken_auch_befreite`): Die Befreiung des § 65 Abs 4 nennt den ersten und zweiten Satz der Abs 2 und 2a, nicht den dritten des Abs 2a.

## Annahmen

* Die Höchstbeitragsgrundlage ist der Tageswert des § 108 Abs 3 ASVG des Jahres (`ASVG.Heilbehelfe137.hbgTag`, belegt 2026 und 2027).
* Die Aufzählung des § 65 Abs 4 lit a und b ist eine Aufzählung von Fällen, nicht eine Häufung: Jeder Fall allein befreit (wie § 137 Abs 4 ASVG).
* Beim Höchstbetrag (§ 65 Abs 5) setzt der Aufrufer den Satzungsbetrag ein; er wird gegen die gesetzliche Grenze geprüft.
* § 69 Abs 6 rechnet `zahnErstattung` mit `Kostenerstattung.kostenersatz` (§ 59): Vertragstarif minus Behandlungsbeitrag, nichts bei einem Vertragspartner im selben Versicherungsfall, offen bei Kosten unter dem Tarif.

## Nicht modelliert

* @nicht-modelliert 10008215/p65/abs7/satz1: Leihweise Abgabe kann zur Verfügung gestellt werden; Ermessen ohne Rechtsfolge für die Beträge.
* @nicht-modelliert 10008215/p65/abs9/satz1: Die Satzung kann eine Gebrauchsdauer festsetzen; ihre Werte sind nicht Teil des Gesetzes.
* @nicht-modelliert 10008215/p65a/abs3: Verweis auf § 99e über Vereinbarungen zur Durchführung (Organisation, Paket Unfallversicherung).
* @nicht-modelliert 10008215/p65a/abs5/z3/satz5: Anmerkung mit früheren Beträgen; die Beträge stehen in `ASVG.RehaKur154a.zuzahlungTag`.
* @nicht-modelliert 10008215/p65b/abs1/satz1: Aufgabe der Gesundheitsförderung ohne Anspruch.
* @nicht-modelliert 10008215/p65b/abs1/satz2: Angebot von Programmen ohne Anspruch.
* @nicht-modelliert 10008215/p65b/abs2: Vereinbarungen mit anderen Einrichtungen.
* @nicht-modelliert 10008215/p65b/abs3: Beteiligung an Einrichtungen.
* @nicht-modelliert 10008215/p69/abs1/satz1: Zahnbehandlung nach der Satzung; Inhalt dort.
* @nicht-modelliert 10008215/p69/abs3/satz1: Aufzählung der Erbringer ohne eigene Rechtsfolge.
* @nicht-modelliert 10008215/p69/abs3/satz2: Verweis auf die freie Wahl des § 63 Abs 2; Organisationspflicht.
* @nicht-modelliert 10008215/p69/abs3/satz5: Kostendeckende Festsetzung und Veröffentlichung der Beiträge.
* @nicht-modelliert 10008215/p69/abs3a/satz2: Anmerkung zum aufgehobenen Abs 4.
* @nicht-modelliert 10008215/p69a/abs2: Regelung von Bedürftigkeit und Qualität in der Satzung.
* @nicht-modelliert 10008215/p69a/abs4/satz1: Höhe und Voraussetzungen des Kostenzuschusses in der Satzung.
* @nicht-modelliert 10008215/p70a/abs3/satz2: Zahlung im Voraus; Zeitpunkt der Zahlung.
* @nicht-modelliert 10008215/p70a/abs4: Zuschüsse nach Richtlinien, ‚können‘; Höhe dort.
* @nicht-modelliert 10008215/p70b/abs2/satz2: Anmerkung zum aufgehobenen Abs 3.
* @nicht-modelliert 10008215/p72/abs2: Vereinbarungen mit anderen Einrichtungen.
* @nicht-modelliert 10008215/p72/abs3: Beteiligung an Einrichtungen.

Mutationsprüfung (1. Jänner 2027): die überlebenden Mutanten vertauschen Argumente symmetrischer Verknüpfungen (`und`, `oder`, `min`), sie sind gleichwertig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 65 bis 65b, 69 bis 70b, 72 B-KUVG (Heilbehelfe, Rehabilitation, Zahnbehandlung, Kieferregulierung, Festigung), OGH RS0105188, RS0112295, RS0110814 | `bkuvg_heilbehelf_2027`, `bkuvg_dreistaerken_auch_befreite`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.KvBehelfe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Heilbehelfe137 (Aufteilung)

/-! ## Heilbehelfe und Hilfsmittel (§ 65) -/

/-- § 65 Abs 1 Satz 1: zu gewähren, wenn der Behelf notwendig ist und die Ausführung einfach und zweckentsprechend.
    @key 10008215/p65/abs1/satz1 -/
def behelfGewaehrung (notwendig einfachUndZweckentsprechend : Wertung) : Wertung :=
  ASVG.Heilbehelfe137.gewaehrung notwendig einfachUndZweckentsprechend

/-- § 65 Abs 1 Satz 2 und lit a, b: Hilfsmittel übernehmen die Funktion fehlender oder unzulänglicher Körperteile oder mildern oder beseitigen die Beeinträchtigung.
    @key 10008215/p65/abs1/satz2
    @key 10008215/p65/abs1/lita
    @key 10008215/p65/abs1/litb -/
def istHilfsmittel (ersetztKoerperteil mildertBeeintraechtigung : Wertung) : Wertung :=
  ASVG.Heilbehelfe137.istHilfsmittel ersetztKoerperteil mildertBeeintraechtigung

/-- Die Art des Behelfs für die Kostenteilung nach § 65 Abs 2 bis 3. -/
inductive Art where
  /-- Heilbehelf oder Hilfsmittel (Abs 2). -/
  | behelf
  /-- Brille oder Kontaktlinsen (Abs 2a); `angehoeriger`: Leistung für Angehörige nach § 56 Abs 2 Z 2 bis 6 oder Abs 3. -/
  | brille (angehoeriger : Bool)
  /-- Dreistärkengläser (Gleitsicht- und Trifokalgläser, Abs 2a Satz 3). -/
  | dreistaerken
  /-- Ständig benötigt, nur einmal oder kurzfristig verwendbar (Abs 3). -/
  | dauerbedarf
  deriving DecidableEq, Repr

/-- § 65 Abs 2, 2a und 3 ohne Befreiung und ohne Höchstbetrag: die Aufteilung der Kosten in Cent (`none`: Jahr nicht belegt).
    @key 10008215/p65/abs2/satz1
    @key 10008215/p65/abs2/satz2
    @key 10008215/p65/abs2a/satz1
    @key 10008215/p65/abs2a/satz2
    @key 10008215/p65/abs2a/satz3
    @key 10008215/p65/abs3/satz1
    @key 10008215/p65/abs3/satz2 -/
def grundaufteilung (art : Art) (jahr kosten : Nat) : Option Aufteilung :=
  match art with
  | .behelf => ASVG.Heilbehelfe137.heilbehelf jahr kosten
  | .brille a => ASVG.Heilbehelfe137.brille a jahr kosten
  | .dreistaerken => some ⟨0, kosten⟩
  | .dauerbedarf => some (ASVG.Heilbehelfe137.dauerbedarf kosten)

/-- § 65 Abs 4 lit a und b: Die Anstalt trägt auch den Anteil nach Abs 2, 2a (jeweils Satz 1 und 2) und Abs 3, wenn die Person unter 15 ist, Anspruch auf die erhöhte Familienbeihilfe hat
    oder besonders sozial schutzbedürftig ist (wie § 137 Abs 4 ASVG).
    @key 10008215/p65/abs4/satz1
    @key 10008215/p65/abs4/lita
    @key 10008215/p65/abs4/litb -/
def befreit (geburtstag tag : Datum) (erhoehteFamilienbeihilfe sozialSchutzbeduerftig : Bool) : Bool :=
  ASVG.Heilbehelfe137.befreit geburtstag tag erhoehteFamilienbeihilfe sozialSchutzbeduerftig

/-- § 65 Abs 5: der Höchstbetrag der Satzung ist zulässig, wenn er bei Körperersatz und Krankenfahrstühlen höchstens das 25fache, sonst das 10fache der Höchstbeitragsgrundlage beträgt.
    @key 10008215/p65/abs5/satz1 -/
def hoechstbetragZulaessig (ersetztKoerperteil krankenfahrstuhl : Bool) (jahr satzungsBetrag : Nat) : Option Bool :=
  ASVG.Heilbehelfe137.hoechstbetragZulaessig (ASVG.Heilbehelfe137.hoechstfaktor ersetztKoerperteil krankenfahrstuhl) jahr satzungsBetrag

/-- § 65 Abs 2 bis 5 und 8: Was Anstalt und versicherte Person von den Kosten tragen. `ausgeschlossenNachAbs8`: Körperersatzstück, orthopädischer Behelf oder anderes Hilfsmittel, auf das ein
    Anspruch aus der Unfallversicherung, Rehabilitation oder einem Versorgungsgesetz besteht: dann zahlt die Anstalt nichts. Dreistärkengläser tragen auch Befreite (Abs 4 nennt sie nicht).
    Die Anstalt zahlt höchstens den Höchstbetrag der Satzung (`satzungsBetrag`, Cent; bei Dauerbedarf für den Monatsbedarf). `none`, wenn Jahr oder Höchstbetrag nicht taugen.
    @key 10008215/p65/abs5/satz2
    @key 10008215/p65/abs8 -/
def aufteilung (art : Art) (jahr kosten : Nat) (befreitAbs4 ersetztKoerperteil krankenfahrstuhl ausgeschlossenNachAbs8 : Bool) (satzungsBetrag : Nat) :
    Option Aufteilung :=
  if ausgeschlossenNachAbs8 then some ⟨0, kosten⟩
  else if hoechstbetragZulaessig ersetztKoerperteil krankenfahrstuhl jahr satzungsBetrag = some true then
    (grundaufteilung art jahr kosten).map (fun a =>
      let kasse := if befreitAbs4 && art != .dreistaerken then kosten else a.kasse
      ⟨min kasse satzungsBetrag, kosten - min kasse satzungsBetrag⟩)
  else none

/-- § 65 Abs 6 und 8: Instandsetzung, wenn zweckentsprechend; Abs 2, 4 und 5 gelten entsprechend (also die 20-%-Regel auch bei Brillen). Die Kosten trägt die Anstalt nicht, wenn ein Anspruch
    nach Abs 8 besteht (`ausgeschlossenNachAbs8`).
    @key 10008215/p65/abs6/satz1
    @key 10008215/p65/abs6/satz2 -/
def instandsetzung (zweckentsprechend : Wertung) (jahr kosten : Nat) (befreitAbs4 ersetztKoerperteil krankenfahrstuhl ausgeschlossenNachAbs8 : Bool) (satzungsBetrag : Nat) :
    Option Aufteilung :=
  match zweckentsprechend with
  | ja => aufteilung .behelf jahr kosten befreitAbs4 ersetztKoerperteil krankenfahrstuhl ausgeschlossenNachAbs8 satzungsBetrag
  | nein => some ⟨0, kosten⟩
  | offen => none

/-- § 65 Abs 7 Satz 2: Für Leihgebühren, die nicht über Anstalt oder Vertragspartner angefallen sind, kann Kostenersatz bis zum Vertragstarif geleistet werden (Obergrenze); Abs 2 gilt nicht.
    @key 10008215/p65/abs7/satz2 -/
def leihersatzHoechstens (leihgebuehr vertragstarif : Nat) : Nat := ASVG.Heilbehelfe137.leihersatzHoechstens leihgebuehr vertragstarif

/-- § 65 Abs 9 Satz 2 mit § 100 Abs 3: Ein schadhaft, unbrauchbar oder verloren gegangenes Hilfsmittel wird auf Kosten der Anstalt ersetzt; vor Ablauf der Gebrauchsdauer nur, wenn die Person
    glaubhaft macht, dass sie kein Verschulden trifft.
    @key 10008215/p65/abs9/satz2 -/
def ersatzVerlorenesHilfsmittel (gebrauchsdauerAbgelaufen keinVerschuldenGlaubhaft : Bool) : Bool := gebrauchsdauerAbgelaufen || keinVerschuldenGlaubhaft

/-- § 65 Abs 9 Satz 3: Für Brillen darf die Gebrauchsdauer drei Jahre nicht unterschreiten.
    @key 10008215/p65/abs9/satz3 -/
def gebrauchsdauerZulaessig (brillen : Bool) (monate : Nat) : Bool := ASVG.Heilbehelfe137.gebrauchsdauerZulaessig brillen monate

/-- 2027: Höchstbeitragsgrundlage täglich 247,00 €; 20 % sind 49,40 €, 60 % sind 148,20 €. Ein Heilbehelf um 49,40 € bleibt bei der Person, um 49,41 € trägt die Anstalt einen Cent;
    ein Brillenglas bleibt bis 148,20 € bei der Person, bei Angehörigen gilt die Grenze 49,40 €. -/
theorem bkuvg_heilbehelf_2027 :
    grundaufteilung .behelf 2027 4940 = some ⟨0, 4940⟩ ∧ grundaufteilung .behelf 2027 4941 = some ⟨1, 4940⟩ ∧
    grundaufteilung .behelf 2027 100000 = some ⟨90000, 10000⟩ ∧ grundaufteilung (.brille false) 2027 14820 = some ⟨0, 14820⟩ ∧
    grundaufteilung (.brille false) 2027 14821 = some ⟨1, 14820⟩ ∧ grundaufteilung (.brille true) 2027 14820 = some ⟨9880, 4940⟩ ∧
    grundaufteilung .dauerbedarf 2027 1000 = some ⟨900, 100⟩ ∧ grundaufteilung .behelf 2028 100 = none := by
  decide

/-- Befreite tragen bei Behelf und Brille nichts, bei Dreistärkengläsern aber alles. -/
theorem bkuvg_dreistaerken_auch_befreite :
    aufteilung (.brille false) 2027 30000 true false false false 100000 = some ⟨30000, 0⟩ ∧
    aufteilung .dreistaerken 2027 30000 true false false false 100000 = some ⟨0, 30000⟩ ∧
    aufteilung .behelf 2027 100000 false false false false 100000 = some ⟨90000, 10000⟩ ∧
    aufteilung .behelf 2027 100000 false false false false 80000 = some ⟨80000, 20000⟩ ∧
    aufteilung .behelf 2027 100000 false false false true 80000 = some ⟨0, 100000⟩ ∧
    aufteilung .behelf 2027 100000 false false false false 300000 = none := by
  decide

theorem bkuvg_behelf_weitere_beispiele :
    instandsetzung ja 2027 100000 false false false false 100000 = some ⟨90000, 10000⟩ ∧
    instandsetzung ja 2027 100000 false false false true 100000 = some ⟨0, 100000⟩ ∧
    instandsetzung nein 2027 100000 false false false false 100000 = some ⟨0, 100000⟩ ∧
    instandsetzung offen 2027 100000 false false false false 100000 = none ∧
    befreit ⟨2012, 3, 4⟩ ⟨2027, 3, 3⟩ false false = true ∧ befreit ⟨2012, 3, 4⟩ ⟨2027, 3, 4⟩ false false = false ∧
    leihersatzHoechstens 3000 2000 = 2000 ∧ ersatzVerlorenesHilfsmittel false false = false ∧ ersatzVerlorenesHilfsmittel false true = true ∧
    ersatzVerlorenesHilfsmittel true false = true ∧ gebrauchsdauerZulaessig true 35 = false ∧ gebrauchsdauerZulaessig true 36 = true ∧
    behelfGewaehrung nein ja = nein ∧ istHilfsmittel ja nein = ja := by
  decide

/-- Der Höchstbetrag darf bei Krankenfahrstühlen das 25fache, sonst das 10fache der täglichen Höchstbeitragsgrundlage (247,00 € für 2027) sein. -/
theorem bkuvg_hoechstfaktor :
    hoechstbetragZulaessig false true 2027 617500 = some true ∧ hoechstbetragZulaessig false true 2027 617501 = some false ∧
    hoechstbetragZulaessig false false 2027 247000 = some true ∧ hoechstbetragZulaessig false false 2027 247001 = some false := by
  decide

/-! ## Medizinische Rehabilitation (§ 65a) -/

/-- § 65a Abs 1: Rehabilitation im Anschluss an die Krankenbehandlung nach pflichtgemäßem Ermessen; ohne zeitlichen Zusammenhang nicht, sonst kein Anspruch, der feststeht.
    @key 10008215/p65a/abs1 -/
def rehabilitation (anschlussAnKrankenbehandlung : Wertung) : Wertung := ASVG.RehaKur154a.reha anschlussAnKrankenbehandlung

/-- Die Maßnahmen des § 65a Abs 2 und die Abgrenzung des Abs 4. -/
inductive Massnahme where
  | rehaKrankenanstalt
  | ambulanteRehaUndTele
  | koerperersatzUndHilfsmittel
  | aerztlicheHilfeHeilmittel
  | reisekosten
  /-- Festigung der Gesundheit (§ 70a). -/
  | festigung
  deriving DecidableEq, Repr

/-- § 65a Abs 2 und 4: Gehört die Maßnahme zur medizinischen Rehabilitation? Z 3 (ärztliche Hilfe, Heilmittel, Heilbehelfe) nur unmittelbar im Anschluss oder im Zusammenhang mit Z 1 oder 2
    (`zusammenhang`); die Festigung der Gesundheit zählt nicht.
    @key 10008215/p65a/abs2/satz1
    @key 10008215/p65a/abs2/z1
    @key 10008215/p65a/abs2/z1a
    @key 10008215/p65a/abs2/z2
    @key 10008215/p65a/abs2/z3
    @key 10008215/p65a/abs4 -/
def gehoertZurReha (m : Massnahme) (zusammenhang : Bool) : Bool :=
  match m with
  | .rehaKrankenanstalt | .ambulanteRehaUndTele | .koerperersatzUndHilfsmittel | .reisekosten => true
  | .aerztlicheHilfeHeilmittel => zusammenhang
  | .festigung => false

/-- § 65a Abs 5: Zuzahlung für den ganzen Aufenthalt in Cent: Tagesbetrag der Einkommensstufe (2027: 11,57 €, 19,83 €, 28,11 €) für höchstens 28 Tage je Kalenderjahr und Person.
    `none`, wenn das Jahr fehlt oder besondere soziale Schutzbedürftigkeit vorliegt (dann absehen oder herabsetzen nach Richtlinien).
    @key 10008215/p65a/abs5/satz1
    @key 10008215/p65a/abs5/satz2
    @key 10008215/p65a/abs5/z1
    @key 10008215/p65a/abs5/z2
    @key 10008215/p65a/abs5/z3/satz1
    @key 10008215/p65a/abs5/z3/satz2
    @key 10008215/p65a/abs5/z3/satz3
    @key 10008215/p65a/abs5/z3/satz4 -/
def zuzahlungReha (jahr einkommenMonat tageAufenthalt tageSchonImJahr : Nat) (aufKassenrechnung sozialSchutzbeduerftig : Bool) : Option Nat :=
  (ASVG.RehaKur154a.zuzahlung jahr einkommenMonat aufKassenrechnung sozialSchutzbeduerftig).map
    (fun t => t * ASVG.RehaKur154a.zuzahlungspflichtigeTage tageSchonImJahr tageAufenthalt)

theorem bkuvg_zuzahlung_reha_2027 :
    zuzahlungReha 2027 150000 21 0 true false = some (1157 * 21) ∧ zuzahlungReha 2027 300000 30 0 true false = some (2811 * 28) ∧
    zuzahlungReha 2027 300000 14 21 true false = some (2811 * 7) ∧ zuzahlungReha 2027 300000 14 0 false false = some 0 ∧
    zuzahlungReha 2027 300000 14 0 true true = none ∧ zuzahlungReha 2028 300000 14 0 true false = none := by
  decide

theorem bkuvg_reha_umfang :
    gehoertZurReha .aerztlicheHilfeHeilmittel true = true ∧ gehoertZurReha .aerztlicheHilfeHeilmittel false = false ∧
    gehoertZurReha .festigung true = false ∧ gehoertZurReha .reisekosten false = true ∧ rehabilitation nein = nein ∧
    rehabilitation ja = offen := by
  decide

/-! ## Zahnbehandlung und Zahnersatz (§ 69) -/

/-- § 69 Abs 1 Satz 2: chirurgische und konservierende Behandlung, Kieferregulierung nur zur Verhütung schwerer Gesundheitsschäden oder berufsstörender Verunstaltungen.
    @key 10008215/p69/abs1/satz2 -/
def zahnbehandlungInBetracht (a : ASVG.Zahn153.Art) (verhuetungOderVerunstaltung : Wertung) : Wertung :=
  ASVG.Zahn153.inBetracht a verhuetungOderVerunstaltung

/-- § 69 Abs 2: Der unentbehrliche Zahnersatz ist zu gewähren; schließt eine wirksame Satzung oder Krankenordnung den Anspruch aus, besteht er nicht (OGH RS0105188).
    @key 10008215/p69/abs2 -/
def zahnersatz (unentbehrlich : Wertung) (satzungSchliesstAus : Bool) : Wertung := if satzungSchliesstAus then nein else unentbehrlich

/-- § 69 Abs 3 Satz 3: Behandlungsbeiträge müssen in Zahnambulatorien, bei Vertragszahnärzten und -dentisten und Vertrags-Gruppenpraxen gleich hoch sein.
    @key 10008215/p69/abs3/satz3 -/
def zahnbeitraegeGleich (ambulatorium vertragspartner gruppenpraxis : Nat) : Bool :=
  ambulatorium == vertragspartner && vertragspartner == gruppenpraxis

/-- § 69 Abs 3 Satz 4: Für Leistungen in Zahnambulatorien, die nicht Gegenstand des Gesamtvertrags oder der Satzung sind oder waren, und für Vorbeugung sind Kostenbeiträge vorzusehen; sonst sagt der
    Satz nichts.
    @key 10008215/p69/abs3/satz4 -/
def kostenbeitragImAmbulatorium (imZahnambulatorium gegenstandVertragOderSatzung vorbeugung : Bool) : Wertung :=
  if imZahnambulatorium && (!gegenstandVertragOderSatzung || vorbeugung) then ja else offen

/-- § 69 Abs 3a Satz 1: In Zahnambulatorien keine kosmetischen Luxusleistungen und keine umfangreichen festsitzenden Konstruktionen mit außergewöhnlichem Risiko.
    @key 10008215/p69/abs3a/satz1 -/
def ambulatoriumDarf (festsitzend kosmetischerLuxus grossesRisiko : Bool) : Bool := ASVG.Zahn153.ambulatoriumDarf festsitzend kosmetischerLuxus grossesRisiko

/-- § 69 Abs 5 Satz 1: Bei Zahnbehandlung oder Zahnersatz als Sachleistung ist ein Behandlungsbeitrag zu entrichten; sonst (Kostenersatz) sagt der Satz nichts.
    @key 10008215/p69/abs5/satz1 -/
def zahnBehandlungsbeitragPflicht (alsSachleistung : Bool) : Wertung := if alsSachleistung then ja else offen

/-- § 69 Abs 5 Satz 2: § 63 Abs 4 gilt entsprechend (Höchstgrenze 20 % der Kosten, Monatsfrist, Zuschlag); bei skelettierten Metallprothesen und kieferorthopädischen Behandlungen darf die Satzung höher gehen.
    @key 10008215/p69/abs5/satz2 -/
def zahnBeitragZulaessig (metallOderKieferorthopaedie : Bool) (beitrag kosten : Nat) : Wertung :=
  if metallOderKieferorthopaedie then offen else ofBool (Leistungen.zulaessig beitrag kosten)

/-- § 69 Abs 6 mit § 59: Wer nicht die Vertragspartner oder eigenen Einrichtungen nimmt, bekommt den Betrag, der bei ihnen aufzuwenden gewesen wäre, ohne den Behandlungsbeitrag (Cent).
    Zahnersatz nur, wenn er unentbehrlich ist (`unentbehrlichOderBehandlung`: Zahnbehandlung oder unentbehrlicher Zahnersatz). Ausschluss und offene Fälle wie § 59.
    @key 10008215/p69/abs6/satz1
    @key 10008215/p69/abs6/satz2 -/
def zahnErstattung (unentbehrlichOderBehandlung vertragspartnerImSelbenFall vertragspartnerKoenntenErbringen : Bool) (kosten tarif behandlungsbeitrag : Nat) :
    Kostenerstattung.Erstattung :=
  if unentbehrlichOderBehandlung then
    Kostenerstattung.kostenersatz true vertragspartnerImSelbenFall vertragspartnerKoenntenErbringen kosten tarif behandlungsbeitrag
  else .ausgeschlossen

theorem bkuvg_zahn_beispiele :
    zahnbehandlungInBetracht .chirurgisch nein = ja ∧ zahnbehandlungInBetracht .kieferregulierung nein = nein ∧
    zahnersatz ja false = ja ∧ zahnersatz nein false = nein ∧ zahnersatz ja true = nein ∧ zahnersatz offen false = offen ∧
    zahnbeitraegeGleich 10 10 10 = true ∧ zahnbeitraegeGleich 10 10 11 = false ∧
    kostenbeitragImAmbulatorium true false false = ja ∧ kostenbeitragImAmbulatorium true true true = ja ∧
    kostenbeitragImAmbulatorium true true false = offen ∧ kostenbeitragImAmbulatorium false false true = offen ∧
    ambulatoriumDarf true true false = false ∧ ambulatoriumDarf true false false = true ∧
    zahnBehandlungsbeitragPflicht true = ja ∧ zahnBehandlungsbeitragPflicht false = offen ∧
    zahnBeitragZulaessig false 1000 5000 = ja ∧ zahnBeitragZulaessig false 1001 5000 = nein ∧ zahnBeitragZulaessig true 3000 5000 = offen ∧
    zahnErstattung true false true 3000 2000 400 = .betrag 1600 ∧ zahnErstattung true true true 3000 2000 400 = .ausgeschlossen ∧
    zahnErstattung false false true 3000 2000 400 = .ausgeschlossen ∧ zahnErstattung true false false 3000 2000 400 = .nichtNachAbs1 := by
  decide

/-! ## Kieferregulierungen für Kinder und Jugendliche (§ 69a) -/

/-- § 69a Abs 1 Satz 1 und 3: Sachleistung bis zur Vollendung des 18. Lebensjahres bei erheblicher Zahn- oder Kieferfehlstellung (wie § 153a ASVG, `ASVG.Zahn153.spange`).
    @key 10008215/p69a/abs1/satz1
    @key 10008215/p69a/abs1/satz3 -/
def spange (geburtstag beginn tag : Datum) (erheblicheFehlstellung : Wertung) : Wertung :=
  ASVG.Zahn153.spange geburtstag beginn tag erheblicheFehlstellung

/-- § 69a Abs 1 Satz 2: § 69 Abs 3 dritter und vierter Satz gelten bei dieser Sachleistung nicht.
    @key 10008215/p69a/abs1/satz2 -/
def abs3SatzGiltBeiSpange (satz : Nat) : Bool := ASVG.Zahn153.abs3SatzGiltBeiSpange satz

/-- § 69a Abs 3 Satz 1: Kostenerstattung nach § 59 nur dann und solange, als der Gesamtvertrag eine flächendeckende Sachleistungsversorgung nach § 343e ASVG sicherstellt.
    @key 10008215/p69a/abs3/satz1 -/
def spangeErstattung (gesamtvertrag343e : Bool) (flaechendeckendSichergestellt : Wertung) : Wertung :=
  if gesamtvertrag343e then flaechendeckendSichergestellt else nein

/-- Die Bestimmungen über die Erstattung, deren Anwendung § 69a Abs 3 und 4 ausschließt. -/
inductive Ausschlussnorm where
  /-- § 60 (bei Wegfall eines Gesamtvertrags). -/
  | p60
  /-- § 60a (bei Fehlen einer flächendeckenden Sachleistungsversorgung). -/
  | p60a
  deriving DecidableEq, Repr

/-- § 69a Abs 3 Satz 2 und Abs 4 Satz 2: § 60 ist nicht anzuwenden, wenn ein Gesamtvertrag nach § 343e wegfällt; § 60a nicht, wenn die flächendeckende Versorgung fehlt. Sonst sagen die Sätze nichts.
    @key 10008215/p69a/abs3/satz2
    @key 10008215/p69a/abs4/satz2 -/
def erstattungsnormAnzuwenden (n : Ausschlussnorm) (gesamtvertragWeggefallen versorgungFehlt : Bool) : Wertung :=
  match n with
  | .p60 => if gesamtvertragWeggefallen then nein else offen
  | .p60a => if versorgungFehlt then nein else offen

theorem bkuvg_spange_beispiele :
    spange ⟨2012, 5, 5⟩ ⟨2027, 1, 4⟩ ⟨2030, 5, 4⟩ ja = ja ∧ spange ⟨2012, 5, 5⟩ ⟨2027, 1, 4⟩ ⟨2030, 5, 5⟩ ja = offen ∧
    spange ⟨2012, 5, 5⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ nein = nein ∧ abs3SatzGiltBeiSpange 3 = false ∧ abs3SatzGiltBeiSpange 2 = true ∧
    spangeErstattung true ja = ja ∧ spangeErstattung true nein = nein ∧ spangeErstattung false ja = nein ∧
    erstattungsnormAnzuwenden .p60 true false = nein ∧ erstattungsnormAnzuwenden .p60 false true = offen ∧
    erstattungsnormAnzuwenden .p60a false true = nein ∧ erstattungsnormAnzuwenden .p60a true false = offen := by
  decide +kernel

/-! ## Erweiterte Heilbehandlung, Festigung und Krankheitsverhütung (§§ 70, 70a, 70b, 72) -/

/-- §§ 70, 70a Abs 1, 72 Abs 1: Maßnahmen zur Festigung der Gesundheit, der erweiterten Rehabilitation und der Krankheitsverhütung können nach der finanziellen Leistungsfähigkeit gewährt werden:
    nie ein feststehender Anspruch. Die Aufzählungen (§ 70a Abs 2, § 72 Abs 1) sind Beispiele (‚insbesondere‘).
    @key 10008215/p70/t1
    @key 10008215/p70a/abs1
    @key 10008215/p70a/abs2/satz1
    @key 10008215/p70a/abs2/z1
    @key 10008215/p70a/abs2/z2/satz1
    @key 10008215/p70a/abs2/z2/lita
    @key 10008215/p70a/abs2/z2/litb
    @key 10008215/p72/abs1/satz1
    @key 10008215/p72/abs1/z1
    @key 10008215/p72/abs1/z2
    @key 10008215/p72/abs1/z3 -/
def freiwilligeLeistung (finanziellVertretbar : Wertung) : Wertung := ASVG.RehaKur154a.kur finanziellVertretbar

/-- § 70a Abs 3 Satz 1: Zuzahlungspflichtige Kur- oder Aufenthaltstage (kein Tag bei bloßem Zuschuss). `wortlaut`: die 28-Tage-Grenze (§ 65a Abs 5 letzter Satz) ist nicht mitverwiesen.
    @key 10008215/p70a/abs3/satz1 -/
def festigungZuzahlungTage (l : ASVG.RehaKur154a.KurLesart) (tageSchonImJahr tageNeu : Nat) (nurZuschuss : Bool) : Nat :=
  ASVG.RehaKur154a.kurTage l tageSchonImJahr tageNeu nurZuschuss

/-- § 70b Abs 1: Berufliche und soziale Maßnahmen der erweiterten Rehabilitation für Versicherte mit körperlicher, geistiger oder psychischer Behinderung, ausgenommen die Personen nach § 1 Abs 1
    Z 7, 12 und 14 lit b: für diese nicht, für die anderen ‚können‘.
    @key 10008215/p70b/abs1 -/
def erweiterteReha (nr : Pflichtversicherung.Nr) (behindert : Wertung) : Wertung :=
  if nr = .z 7 ∨ nr = .z 12 ∨ nr = .z14b then nein else if behindert = nein then nein else offen

theorem bkuvg_freiwillige_und_erweiterte :
    freiwilligeLeistung nein = nein ∧ freiwilligeLeistung ja = offen ∧ festigungZuzahlungTage .wortlaut 21 14 false = 14 ∧
    festigungZuzahlungTage .entsprechend 21 14 false = 7 ∧ festigungZuzahlungTage .wortlaut 0 14 true = 0 ∧
    erweiterteReha (.z 7) ja = nein ∧ erweiterteReha (.z 12) ja = nein ∧ erweiterteReha .z14b ja = nein ∧ erweiterteReha .z14a ja = offen ∧
    erweiterteReha (.z 17) ja = offen ∧ erweiterteReha (.z 17) nein = nein := by
  decide

/-- § 65 Abs 5 bei der Instandsetzung: Ein Satzungsbetrag zwischen dem Zehn- und dem 25fachen der Höchstbeitragsgrundlage taugt nur bei Körperersatz und Krankenfahrstühlen. -/
theorem bkuvg_instandsetzung_hoechstbetrag :
    instandsetzung ja 2027 10000 false false false false 500000 = none ∧
    (instandsetzung ja 2027 10000 false true false false 500000).map (·.versicherte) = some 4940 ∧
    (instandsetzung ja 2027 10000 false false true false 500000).map (·.versicherte) = some 4940 := by decide

end AustrianLawLean.BKUVG.KvBehelfe
