import AustrianLawLean.GSVG.PvAusgleichszulage

/-!
# BSVG: Ausgleichszulage, Anspruch, Richtsätze und Anrechnung (§§ 140 Abs 1 bis 4 und 13, 141, 142)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 140 (`NOR40270632`), § 141 (`NOR40270633`), § 142 (`NOR40270634`).
Die Fassungen gelten seit 25. Juli 2025 (rechtmäßiger Aufenthalt des Partners); für frühere Zeiten rechnet das Modell nicht.
BGBl. I Nr. 146/2026 ändert keinen dieser Paragraphen. Beträge 2026 (RIS-Anmerkungen) und 2027 (BGBl. II Nr. 386/2026, Art 1:
freie Station 399,57 Euro, Lehrlingsfreibetrag 312,16 Euro, Zinsenschwelle 82 Euro, Richtsätze und Kinderzuschlag wie beim
ASVG).

Personenkreis: Bezieher einer Pension nach dem BSVG; kein Geburtsjahrgang. Einkommen aus dem Betrieb (Abs 5 bis 12):
`BSVG/PvAusgleichszulageBetrieb.lean`.

**Wortvergleich mit §§ 149 bis 151 GSVG:** Die §§ 140 bis 142 stimmen bis auf die Verweise überein. Das Kind ist das nach
§ 119 (GSVG: § 128). § 142 Abs 4 verweist auf die Höchstbeitragsgrundlage „gemäß § 48 des Gewerblichen
Sozialversicherungsgesetzes“ (das GSVG auf seinen § 48): dieselbe Größe. Gerechnet ist deshalb über die GSVG- und ASVG-Regeln;
die Gleichheit zeigt `bsvg_az_wie_gsvg`.

Zitate:
* **§ 140 Abs 1 BSVG:** „solange er seinen rechtmäßigen, gewöhnlichen Aufenthalt im Inland hat“
* **§ 140 Abs 4 lit l BSVG:** „Leistungen auf Grund der Aufgabe, Übergabe, Verpachtung oder anderweitigen Überlassung eines
  land(forst)wirtschaftlichen Betriebes, wenn Abs. 7 bzw. Abs. 8 zur Anwendung gelangt;“
* **§ 140 Abs 4 lit m BSVG:** „diese auch bei Abfindung oder Abfertigung (§ 148j dieses Bundesgesetzes)“
* **§ 141 Abs 1 Schlussteil BSVG:** „Der Richtsatz nach lit. a erhöht sich um 171,31 € (Anm. 6) für jedes Kind (§ 119)“
* **§ 142 Abs 1 Schlussteil BSVG:** „12,5 vH des monatlichen Nettoeinkommens der dort genannten Personen zuzurechnen sind.“
* **§ 142 Abs 4 BSVG:** „in der Höhe der Höchstbeitragsgrundlage gemäß § 48 des Gewerblichen Sozialversicherungsgesetzes
  anzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz): `BSVG §140` 47 Treffer (Rechtssätze zu den Abs 7 bis 10 in
`BSVG/PvAusgleichszulageBetrieb.lean`), `§141` 8 Treffer, `§142` 8 Treffer. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0085101** (`ECLI:AT:OGH0002:1992:RS0085101`): »Nur die tatsächlich bezogenen Einkünfte vermindern seinen Anspruch auf Ausgleichszulage.«
* **OGH RS0085406** (`ECLI:AT:OGH0002:1992:RS0085406`): »Die Benützung einer Wohnung durch den Pensionisten im eigenen Haus wird ausgleichslagenrechtlich nicht berücksichtigt«.
* **OGH RS0057922** (`ECLI:AT:OGH0002:1988:RS0057922`): Ein Verlustvortrag (§ 18 Abs 1 Z 4 EStG) mindert nicht die Summe der Einkünfte nach § 140 Abs 3 (Eingabe `verluste` meint Verluste des laufenden Zeitraums).
* **OGH RS0124744** (`ECLI:AT:OGH0002:2009:RS0124744`): »Eine nach § 148j Abs 2 BSVG abgefundene Betriebsrente ist bei der Bemessung der Ausgleichszulage zu berücksichtigen.« Der Satz betrifft die damalige Fassung der lit m, die nur das Versehrtengeld nannte (Fassung vom 1. Juni 2009 im RIS gelesen); nach der geltenden bleibt die Betriebsrente auch bei Abfindung außer Betracht. Nicht angewandt.
* **OGH RS0106543** (`ECLI:AT:OGH0002:1996:RS0106543`): Den höheren Richtsatz gibt es nur bei tatsächlich gemeinsamem Haushalt,
  aus welchem Grund er auch aufgelöst ist; **RS0117967** (`ECLI:AT:OGH0002:2003:RS0117967`): Wohn- und Wirtschaftsgemeinschaft
  (Eingabe wie `ASVG.Richtsatz293.gemeinsamerHaushalt`).
* **OGH RS0084862** (`ECLI:AT:OGH0002:1988:RS0084862`): Bei gesetzlichem Unterhaltsanspruch wird pauschal angerechnet; ein Verzicht ändert nichts (Eingabe `gesetzlicherAnspruch`).
* **OGH RS0084870** (`ECLI:AT:OGH0002:1993:RS0084870`): Auch der Anspruch gegen nur einen Elternteil zählt (die Zurechnung wird je Elternteil gerechnet).
* **OGH RS0119112** (`ECLI:AT:OGH0002:2004:RS0119112`, zu § 149 GSVG, **Analogie**): »Wenn sich ein Pensionsberechtigter mehr als die Hälfte des Jahres im Ausland aufhält, kann nicht davon ausgegangen werden, dass er noch einen gewöhnlichen Aufenthalt im Inland hat.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 141 Abs 2 Satz 2 verweist für die Erhöhung der Verbraucherpreise auf § 147a Abs 2; dort steht die Höhe des Bonus. Die
  Richtsätze 2026 und 2027 sind aus der Kundmachung, die Weiche wird nicht gerechnet (wie im GSVG-Modell).
* § 142 nennt für die 12,5 vH und das Vierzehntel keine Rundung; das Modell rechnet ungerundet.

## Befunde

* **Das Partnereinkommen ohne Nachweis (`bsvg_az_partner_hbg`):** Es gilt die Höchstbeitragsgrundlage, 2027 8 645 Euro.
* **Richtsätze wie beim ASVG (`bsvg_az_richtsaetze`).**

## Annahmen und Lesarten

* Das Kind (§ 119) zählt mit rechtmäßigem Aufenthalt und Nettoeinkommen unter dem Halbwaisen-Richtsatz bis 24; ob es ein Kind
  im Sinne des § 119 ist, entscheidet `BSVG/PvKinder.lean`.
* Lit a und b des § 142 Abs 1 sind aufgehoben; gerechnet ist der Unterhalt gegen Eltern im Haushalt (lit c). Der Richtsatz „lit. b“
  ist der für Witwen und Witwer.
* Die Betriebsrente (§§ 149d bis 149f, 149k, 149l), auch abgefunden oder abgefertigt, ist die Einkunftsart Versehrtenrente.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Die importierten Regeln tragen keine eigenen Mutanten; die Beispiele sichern die
Werte. Ein Überlebender vertauscht in `nettoeinkommen` Verluste und Abzüge: beide werden abgezogen (gleichwertig), daher hat
die Funktion keinen Killer.

## Nicht modelliert

* @nicht-modelliert p140/abs13/satz3: RIS-Anmerkung mit den aufgewerteten Beträgen; die Werte sind in den Funktionen.
* @nicht-modelliert p141/abs2/satz2: Vergleich mit der Verbraucherpreiserhöhung; der Verweis auf § 147a Abs 2 führt zur Bonushöhe (Spannung), die Richtsätze kommen aus der Kundmachung.
* @nicht-modelliert p141/abs4/satz2: RIS-Anmerkung mit den Richtsätzen; die Werte sind in `ASVG.Richtsatz293.grundrichtsatz`.
* @nicht-modelliert p142/abs4/satz2: Aufhebungsvermerk zu Abs 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 140 bis 142 BSVG (Ausgleichszulage: Anspruch, Richtsatz, Nettoeinkommen, Unterhalt, Partner), OGH RS0106543 | `bsvg_az_partner_hbg`, `bsvg_az_anspruch_faelle`, `bsvg_az_richtsaetze`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvAusgleichszulage

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG
open AustrianLawLean.ASVG.AusgleichszulageAnspruch (Haushaltspartner Antragspension Anrechnung)

/-! ## § 140 Abs 1 und 2: Anspruch -/

/-- § 140 Abs 1: rechtmäßiger, gewöhnlicher Aufenthalt im Inland (Wortlaut), dazu als Analogie RS0119112: wer sich mehr als die
    Hälfte des Jahres im Ausland aufhält, hat keinen gewöhnlichen Aufenthalt mehr. -/
def aufenthalt (rechtmaessigGewoehnlich mehrAlsHalbesJahrImAusland : Wertung) : Wertung :=
  GSVG.PvAusgleichszulage.aufenthalt rechtmaessigGewoehnlich mehrAlsHalbesJahrImAusland

theorem bsvg_az_aufenthalt :
    aufenthalt ja nein = ja ∧ aufenthalt ja ja = nein ∧ aufenthalt nein nein = nein ∧ aufenthalt ja offen = offen ∧
    aufenthalt offen nein = offen := by decide

/-- § 142 Abs 4 Satz 1: Nettoeinkommen des Partners im Haushalt (Cent je Monat): der nachgewiesene Betrag, sonst die
    Höchstbeitragsgrundlage nach § 48 GSVG (35 mal die Höchstbeitragsgrundlage je Tag `hbgTag`).
    @key p142/abs4/satz1 -/
def partnerEinkommen (nachgewiesen : Option Nat) (hbgTag : Nat) : Nat :=
  GSVG.PvAusgleichszulage.partnerEinkommen nachgewiesen hbgTag

theorem bsvg_az_partner_hbg :
    partnerEinkommen none ASVG.Beitragsgrundlage.hbgTag2027 = 864500 ∧
    partnerEinkommen none ASVG.Beitragsgrundlage.hbgTag2026 = 808500 ∧ partnerEinkommen (some 90000) 24700 = 90000 ∧
    partnerEinkommen (some 0) 24700 = 0 := by decide

/-- § 140 Abs 1 und 2 mit § 141 Abs 4 (Cent je Monat): Pension, Nettoeinkommen (Abs 3 bis 12), Beträge nach § 142 und das
    Einkommen des Partners im Haushalt mit rechtmäßigem Aufenthalt bleiben zusammen unter dem Richtsatz; der Aufenthalt im Inland
    besteht; bei zwei Pensionen im Haushalt zählt, wo der Anspruch früher entstanden ist.
    @key p140/abs1
    @key p140/abs2
    @key p141/abs4/satz1 -/
def anspruch (pension netto unterhalt richtsatz : Nat) (aufenthaltImInland : Wertung) (partner : Haushaltspartner) : Wertung :=
  GSVG.PvAusgleichszulage.anspruch pension netto unterhalt richtsatz aufenthaltImInland partner

/-! ## § 141: Richtsätze -/

/-- § 141 Abs 1 (Grundbetrag, Cent je Monat; 2026 und 2027, sonst `none`): eigene Pension mit oder ohne Partner, Witwen(Witwer)pension
    und Waisen nach Alter und Verwaisung.
    @key p141/abs1/satz1
    @key p141/abs1/lita
    @key p141/abs1/litc/satz1
    @key p141/abs1/litc/litaa/s1
    @key p141/abs1/litc/litbb/s1
    @key p141/abs2/satz1 -/
def grundrichtsatz (jahr : Nat) (art : Richtsatz293.Pensionsart) : Option Nat := Richtsatz293.grundrichtsatz jahr art

/-- § 141 Abs 1 Schlussteil: Richtsatz mit der Erhöhung für `kinder` zählende Kinder (nur bei eigener Pension).
    @key p141/abs1/s1 -/
def richtsatz (jahr : Nat) (art : Richtsatz293.Pensionsart) (kinder : Nat) : Option Nat := Richtsatz293.richtsatz jahr art kinder

/-- § 141 Abs 1 Schlussteil: Ein Kind (§ 119) zählt mit rechtmäßigem Aufenthalt im Inland und Nettoeinkommen unter dem
    Halbwaisen-Richtsatz bis 24. -/
def kindZaehlt (jahr netto : Nat) (rechtmaessigImInland : Bool) : Option Bool :=
  Richtsatz293.kindZaehlt jahr netto rechtmaessigImInland

theorem bsvg_az_richtsaetze :
    grundrichtsatz 2027 (.eigene false) = some 135157 ∧ grundrichtsatz 2027 (.eigene true) = some 213224 ∧
    grundrichtsatz 2026 .witwe = some 130839 ∧ grundrichtsatz 2027 (.waise false false) = some 49711 ∧
    grundrichtsatz 2027 (.waise false true) = some 74643 ∧ grundrichtsatz 2027 (.waise true false) = some 88338 ∧
    grundrichtsatz 2028 .witwe = none ∧ richtsatz 2027 (.eigene false) 1 = some 156011 ∧
    richtsatz 2026 (.eigene true) 1 = some 226600 ∧ kindZaehlt 2027 49710 true = some true ∧
    kindZaehlt 2027 49711 true = some false ∧ kindZaehlt 2027 0 false = some false := by decide

/-- § 140 Abs 1 mit §§ 140 Abs 3 und 4 und 141 Abs 1: Anspruch aus den Einkunftsposten; das Einkommen aus dem Betrieb ist ein
    sonstiger Posten. `none` für Jahre ohne belegte Beträge.
    @key p140/abs1 -/
def anspruchMitRichtsatz (jahr : Nat) (art : Antragspension) (kinder pension : Nat) (posten : List Nettoeinkommen292.Posten)
    (verluste abzuege unterhalt : Nat) (aufenthaltImInland : Wertung) (partner : Haushaltspartner) : Option Wertung :=
  GSVG.PvAusgleichszulage.anspruchMitRichtsatz jahr art kinder pension posten verluste abzuege unterhalt aufenthaltImInland partner

theorem bsvg_az_anspruch_faelle :
    anspruchMitRichtsatz 2027 .eigene 0 135156 [] 0 0 0 ja .keiner = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 135157 [] 0 0 0 ja .keiner = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [⟨.koerperlich, 60000⟩] 0 0 0 ja .keiner = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [⟨.sonstige, 50000⟩] 0 0 0 ja .keiner = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 ja (.imHaushalt true none 24700 .keine) = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 ja (.imHaushalt true (some 100000) 24700 .keine) = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 ja (.imHaushalt false none 24700 .keine) = some ja ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 ja (.imHaushalt true (some 0) 24700 (.pension nein)) = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 nein .keiner = some nein ∧
    anspruchMitRichtsatz 2027 .eigene 0 90000 [] 0 0 0 offen .keiner = some offen ∧
    anspruchMitRichtsatz 2028 .eigene 0 90000 [] 0 0 0 ja .keiner = none := by decide

/-! ## § 140 Abs 3 und 4: Nettoeinkommen -/

/-- § 140 Abs 3 Satz 2: Wert der vollen freien Station (Cent je Monat).
    @key p140/abs3/satz2 -/
def freieStation (jahr : Nat) : Option Nat := Nettoeinkommen292.freieStation jahr

/-- § 140 Abs 3 Satz 3: Verminderter Wert für Hinterbliebene unter 4 400 Euro Einheitswert.
    @key p140/abs3/satz3 -/
def freieStationHinterbliebene (wert einheitswertEuro : Nat) (hinterbliebenenpension abs7BeimVerstorbenen
    warEigentuemer : Bool) : Nat :=
  Nettoeinkommen292.freieStationHinterbliebene wert einheitswertEuro hinterbliebenenpension abs7BeimVerstorbenen warEigentuemer

/-- § 140 Abs 4: Was von einem Einkunftsposten zählt (Ausnahmen lit a bis t; lit m auch die Betriebsrente, lit s der Bonus nach
    § 147a).
    @key p140/abs4/satz1
    @key p140/abs4/lita
    @key p140/abs4/litb
    @key p140/abs4/litc
    @key p140/abs4/litd
    @key p140/abs4/lite
    @key p140/abs4/litf
    @key p140/abs4/litg
    @key p140/abs4/lith
    @key p140/abs4/liti
    @key p140/abs4/litk
    @key p140/abs4/litl
    @key p140/abs4/litm
    @key p140/abs4/litn
    @key p140/abs4/lito
    @key p140/abs4/litp
    @key p140/abs4/litr
    @key p140/abs4/lits
    @key p140/abs4/litt -/
def angerechnet (jahr : Nat) (art : Nettoeinkommen292.Einkunftsart) (betrag : Nat) : Option Nat :=
  Nettoeinkommen292.angerechnet jahr art betrag

/-- § 140 Abs 3 Satz 1: Nettoeinkommen: angerechnete Einkünfte nach Ausgleich mit Verlusten, vermindert um gesetzliche Abzüge.
    @key p140/abs3/satz1 -/
def nettoeinkommen (jahr : Nat) (posten : List Nettoeinkommen292.Posten) (verluste abzuege : Nat) : Option Nat :=
  Nettoeinkommen292.nettoeinkommen jahr posten verluste abzuege

theorem bsvg_az_netto :
    nettoeinkommen 2027 [⟨.koerperlich, 60000⟩, ⟨.sonstige, 40000⟩] 10000 5000 = some 25000 ∧
    angerechnet 2027 .versehrtenrente 9000 = some 0 ∧ angerechnet 2027 .pensionsbonus 20000 = some 0 ∧
    angerechnet 2027 .lehrling 100000 = some 68784 ∧ freieStation 2027 = some 39957 ∧ freieStation 2026 = some 38643 ∧
    freieStationHinterbliebene 39957 2200 true true false = 19979 ∧
    freieStationHinterbliebene 39957 4400 true true false = 39957 := by decide

/-- § 140 Abs 13: Bei begründeten Zweifeln am gewöhnlichen Aufenthalt Entziehungsverfahren; den Beweis führt, wer die Pension
    bezieht.
    @key p140/abs13/satz1
    @key p140/abs13/satz2 -/
def aufenthaltsverfahren (begruendeteZweifel : Bool) : AusgleichszulageAnspruch.Aufenthaltsverfahren :=
  AusgleichszulageAnspruch.aufenthaltsverfahren begruendeteZweifel

theorem bsvg_az_beweislast :
    aufenthaltsverfahren true = .einleitenBeweisBeimBezieher ∧ aufenthaltsverfahren false = .keines := by decide

/-! ## § 141 Abs 3: mehrere Pensionen -/

/-- § 141 Abs 3 Satz 1: Der höchste der in Betracht kommenden Richtsätze.
    @key p141/abs3/satz1 -/
def hoechsterRichtsatz (richtsaetze : List Nat) : Option Nat := Richtsatz293.hoechsterRichtsatz richtsaetze

/-- § 141 Abs 3 Satz 2: Zu welcher der zwei Pensionen die Zulage gebührt (`true`: zur zweiten).
    @key p141/abs3/satz2 -/
def zulageZurZweiten (a b : Richtsatz293.PensionMitZulage) : Option Bool := Richtsatz293.zulageZurZweiten a b

theorem bsvg_az_mehrere_pensionen :
    hoechsterRichtsatz [49711, 135157] = some 135157 ∧ zulageZurZweiten ⟨100000, true⟩ ⟨120000, false⟩ = some false ∧
    zulageZurZweiten ⟨100000, false⟩ ⟨80000, true⟩ = some true := by decide

/-! ## § 142: Unterhalt -/

/-- § 142 Abs 1 Schlussteil und Abs 2: Zurechnung je Elternteil im Haushalt (Tausendstelcent): 12,5 vH, je weiteren
    Unterhaltsberechtigten 2 Prozentpunkte weniger, gemindert, soweit ihm sonst weniger als der Richtsatz für Witwen und Witwer
    bliebe; `none` für Jahre ohne Richtsatz.
    @key p142/abs1/litc
    @key p142/abs1/s1/satz1
    @key p142/abs1/s1/satz2
    @key p142/abs2 -/
def zurechnung (jahr netto weitere : Nat) : Option Nat := GSVG.PvAusgleichszulage.zurechnung jahr netto weitere

/-- § 142 Abs 1 und 3: Ohne gesetzlichen Anspruch gegen die Eltern nichts; uneinbringlich, aussichtslos oder unzumutbar: ein
    Vierzehntel des tatsächlich Zugeflossenen.
    @key p142/abs1/satz1
    @key p142/abs3 -/
def anrechnung (gesetzlicherAnspruch : Wertung) (pauschal : Nat) (uneinbringlich aussichtslos unzumutbar : Wertung)
    (jahresZufluss : Nat) : Option Anrechnung :=
  AusgleichszulageAnspruch.anrechnung gesetzlicherAnspruch pauschal uneinbringlich aussichtslos unzumutbar jahresZufluss

theorem bsvg_az_unterhalt :
    zurechnung 2027 200000 0 = some 25000000 ∧ zurechnung 2027 150000 0 = some ((150000 - 135157) * 1000) ∧
    zurechnung 2027 200000 1 = some 21000000 ∧ zurechnung 2028 200000 0 = none ∧
    anrechnung ja 25000000 ja nein nein 140000 = some (.vierzehntel 10000 0) ∧
    anrechnung nein 25000000 ja nein nein 140000 = some .keine ∧
    anrechnung ja 25000000 nein nein nein 140000 = some (.pauschal 25000000) := by decide

/-- Befund: Anspruch, Richtsatz und Partnereinkommen sind für BSVG und GSVG dieselbe Rechnung. -/
theorem bsvg_az_wie_gsvg :
    (∀ p n u r a h, anspruch p n u r a h = GSVG.PvAusgleichszulage.anspruch p n u r a h) ∧
    (∀ j art k, richtsatz j art k = GSVG.PvAusgleichszulage.richtsatz j art k) ∧
    (∀ n h, partnerEinkommen n h = GSVG.PvAusgleichszulage.partnerEinkommen n h) :=
  ⟨fun _ _ _ _ _ _ => rfl, fun _ _ _ => rfl, fun _ _ => rfl⟩

end AustrianLawLean.BSVG.PvAusgleichszulage
