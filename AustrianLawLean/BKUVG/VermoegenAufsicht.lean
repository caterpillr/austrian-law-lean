import AustrianLawLean.ASVG.Vermoegen446
import AustrianLawLean.ASVG.Aufsicht448
import AustrianLawLean.ASVG.Bedienstete460
import AustrianLawLean.BKUVG.Pflichtversicherung
import AustrianLawLean.BKUVG.Verwaltungskoerper

/-!
# Beamten-Kranken- und Unfallversicherung: Vermögen, Aufsicht, Satzung und Bedienstete (§§ 150 bis 159 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 150 (`NOR40211615`), § 151 (`NOR40261482`), § 151a (`NOR40243382`), § 152 (`NOR40211617`), § 153 (`NOR40264456`),
§ 153a (`NOR40211619`), § 154 (`NOR40264457`), § 155 (`NOR40261483`), § 156 (`NOR40211622`), § 157 (`NOR40211623`),
§ 157a (`NOR40211624`), § 158 (`NOR40211625`), § 159 (`NOR40211626`).

Die Vorschriften folgen den §§ 443 bis 460 ASVG. Zahlen und Fristen sind importiert (`ASVG.Vermoegen446`, `ASVG.Aufsicht448`,
`ASVG.Bedienstete460`). Abweichung: Nach § 152 braucht jede Anlage außerhalb der Aufzählung die Genehmigung; nach § 155 Abs 3 sind Unterlagen der
Aufsicht und dem Finanzminister vorzulegen.

Zitate:
* **§ 155 Abs 3 Satz 1:** „Der Aufsichtsbehörde und dem Bundesminister für Finanzen sind auf Verlangen alle Bücher“
* **§ 156 Abs 3:** „über den Abschluss von Verträgen, die die Versicherungsanstalt für länger als sechs Monate verpflichten“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Für §§ 150 bis 159 am 1. Jänner 2027 nicht abgefragt.

## Spannungen

### § 156 Abs 1 Satz 3: der Verweis auf §§ 132 und 143

**Art:** Wortlaut. **Wortlaut:** Die „§§ 132 Abs. 2 bis 7 und 143“ sollen für den Beirat entsprechend gelten. § 132 hat keinen Abs 7, und § 143 regelt die
Landesstellenausschüsse, nicht den Verwaltungsrat, dem § 451 ASVG den § 432 zuordnet. **Rechtsprechung:** keine gefunden. **Modell:** Für den Beirat
gilt § 132 Abs 2 bis 6 (`beiratEignung`); welche Aufgabenregel gemeint ist, bleibt offen.

## Annahmen

1. § 151a Satz 2 und 3: Die Personen nach Z 38 und Abs 6 werden nach der Gruppe zugeordnet, der sie als Dienstnehmer angehören würden (Eingabe).
2. Für Z 40 und andere nicht genannte Personen sagt § 151a nichts.

## Nicht modelliert

* Die Weisungen zur Rechnungsführung (§ 151 Abs 5) und die Aufsichtsgebühr (§ 157 Satz 3): ihr Inhalt steht in Weisungen und Verordnungen.
* Der Genehmigungsinhalt (Anlagensicherheit, Liquidität, Ertrag) ist Ermessen.

## Mutationsprüfung

`tools/mutiere.py`: Die Verneinungen in `kostentragung` und `satzungWirksam` sind durch Beispiele getötet. Gleichwertig sind die Vertauschungen in
`weisungOrdnungsgemaess`, `genehmigungErteilt`, `einspruch`, `aufhebungDurchAufsicht` und `beschwerdeBvwg` (symmetrisch, `einspruch` und
`aufhebungDurchAufsicht` deshalb ohne Killer) und die Grenze 25 gegen 24 in `gebarungsgruppe` (24 wird vorher abgefangen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 150 bis 159 B-KUVG | `bkuvg_aufloesung_zwei_verwarnungen`, `bkuvg_bestandvertrag_freigrenzen`, `bkuvg_gruppe_z37`

namespace AustrianLawLean.BKUVG.VermoegenAufsicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Vermoegen446 (Anlage Zulaessigkeit)
open AustrianLawLean.ASVG.Aufsicht448 (Vertreter)
open AustrianLawLean.BKUVG.Pflichtversicherung (Nr)

/-! ## Voranschlag, Abschluss, Aufzeichnungen (§§ 150 bis 151a) -/

/-- § 150: Voranschlag je Kalenderjahr, dazu vierteljährlich eine rollierende Gebarungsvorschau.
    @key p150/abs1
    @key p150/abs2/satz1 -/
def gebarungsvorschauen (jeQuartal : Nat) : Bool := ASVG.Vermoegen446.gebarungsvorschauen jeQuartal

/-- § 150 Abs 2 Satz 2: Planungszeitraum sind die vier folgenden Geschäftsjahre.
    @key p150/abs2/satz2 -/
def planungsjahre (geschaeftsjahr : Nat) : List Nat := ASVG.Vermoegen446.planungsjahre geschaeftsjahr

/-- § 151 Abs 1: Erfolgsrechnung, Schlussbilanz, Wirtschaftsprüfung, Geschäftsbericht, Vorlage an das Ministerium.
    @key p151/abs1 -/
def abschlussVollstaendig (erfolgsrechnung schlussbilanz geprueft geschaeftsbericht vorgelegt : Bool) : Bool :=
  ASVG.Vermoegen446.abschlussVollstaendig erfolgsrechnung schlussbilanz geprueft geschaeftsbericht vorgelegt

/-- § 151 Abs 2 bis 4 und 6 Satz 1: statistische Nachweisungen, jährliche Zielevaluierung, Jahresbericht im Internet.
    @key p151/abs2
    @key p151/abs3
    @key p151/abs4
    @key p151/abs6/satz1 -/
def berichtsPflichten : List String := ASVG.Vermoegen446.berichtsPflichten

/-- § 151 Abs 5: Weisungen des Bundesministers nach Anhörung des Dachverbandes und Abstimmung mit dem Finanzminister.
    @key p151/abs5/satz1
    @key p151/abs5/z1
    @key p151/abs5/z2 -/
def weisungOrdnungsgemaess (dachverbandGehoert mitFinanzministerAbgestimmt : Bool) : Bool :=
  ASVG.Vermoegen446.weisungOrdnungsgemaess dachverbandGehoert mitFinanzministerAbgestimmt

/-- § 151 Abs 6 Satz 2: Die beschlossene Erfolgsrechnung binnen vier Monaten im Internet.
    @key p151/abs6/satz2 -/
def erfolgsrechnungRechtzeitig (beschluss tag : Datum) : Wertung := ASVG.Vermoegen446.erfolgsrechnungRechtzeitig beschluss tag

/-- Die zwei Gebarungsgruppen des § 151a. -/
inductive Gebarungsgruppe where
  | z1
  | z2
  deriving DecidableEq, Repr

/-- § 151a: In welcher Gruppe ist die Gebarung für eine Person zu führen (`kvZweig`: Krankenversicherung, sonst Pension oder Unfall)? Z 1 bis 24 und 39:
    Gruppe Z 1; Z 25 bis 36 (samt Z 34): Gruppe Z 2; Z 37 in der KV in Gruppe 1, sonst in 2; Z 38 und Abs 6 nach der Gruppe, der sie als
    Dienstnehmer angehören würden (`wuerdeAlsDienstnehmer`). Sonst `none`.
    @key p151a/t1/satz1
    @key p151a/z1
    @key p151a/z2
    @key p151a/s1/satz1
    @key p151a/s1/satz2
    @key p151a/s1/satz3 -/
def gebarungsgruppe (kvZweig : Bool) (wuerdeAlsDienstnehmer : Option Gebarungsgruppe) : Nr → Option Gebarungsgruppe
  | .z n =>
    if (decide (1 ≤ n) && decide (n ≤ 24)) || decide (n = 39) then some .z1
    else if decide (25 ≤ n) && decide (n ≤ 36) then some .z2
    else if decide (n = 37) then some (if kvZweig then .z1 else .z2)
    else if decide (n = 38) then wuerdeAlsDienstnehmer
    else none
  | .z14a | .z14b => some .z1
  | .z34ab | .z34c => some .z2
  | .abs6 => wuerdeAlsDienstnehmer

/-! ## Vermögensverwaltung (§§ 152 bis 153a) -/

/-- § 152 Abs 1 Satz 1 bis 3: Grundsätze des § 2a BFinG, zinsbringende Anlage, Sicherheit und Liquidität vor Ertrag.
    @key p152/abs1/satz1
    @key p152/abs1/satz2
    @key p152/abs1/satz3 -/
def vorrangSicherheitUndLiquiditaet : List String := ["Anlagesicherheit", "Liquidität", "angemessener Ertrag"]

/-- § 152 Abs 1 und 3 Satz 1: Ist die Anlage ohne Genehmigung zulässig? Nachrangige nie; die Arten der Z 1 bis 6 mit zweifelsfreier Bonität frei;
    alle anderen Anlagen brauchen die Genehmigung (Mindestrating darf herangezogen werden).
    @key p152/abs1/satz4
    @key p152/abs1/z1
    @key p152/abs1/z2
    @key p152/abs1/z3
    @key p152/abs1/z4
    @key p152/abs1/z5
    @key p152/abs1/z6
    @key p152/abs1/s1/satz1
    @key p152/abs1/s1/satz2
    @key p152/abs3/satz1 -/
def veranlagung (a : Anlage) : Zulaessigkeit := ASVG.Vermoegen446.veranlagung .oegk a

/-- § 152 Abs 2: Derivate nur nachweislich zur Absicherung bestehender Positionen; sonst braucht der Beschluss die Genehmigung.
    @key p152/abs2 -/
def derivat (dientNachweislichDerAbsicherung : Bool) : Zulaessigkeit := ASVG.Vermoegen446.derivat .oegk dientNachweislichDerAbsicherung

/-- § 152 Abs 3 Satz 2 bis 4: Genehmigung durch das Sozialressort im Einvernehmen mit dem Finanzminister; Kriterien Sicherheit, Liquidität, Ertrag;
    auch für Gruppen gleichartiger Anlagen.
    @key p152/abs3/satz2
    @key p152/abs3/satz3
    @key p152/abs3/satz4 -/
def genehmigungErteilt (sozialressort einvernehmenBmf : Bool) : Bool := ASVG.Vermoegen446.genehmigungErteilt sozialressort einvernehmenBmf

/-- § 152 Abs 4: geeignete und erfahrene Personen, Risikomanagement, Funktionstrennung.
    @key p152/abs4/satz1
    @key p152/abs4/satz2
    @key p152/abs4/satz3 -/
def veranlagungOrganisiert (geeignetUndErfahren risikomanagement funktionstrennung : Bool) : Bool :=
  ASVG.Vermoegen446.veranlagungOrganisiert geeignetUndErfahren risikomanagement funktionstrennung

/-- § 153 Abs 1 und 2: Genehmigung (mit BMF) für Liegenschaften, Errichtung, Erweiterung und Umbau mit Änderung des Zwecks, nicht bis zum
    Dreitausendfachen der Höchstbeitragsgrundlage und nicht bei Erhaltung ohne Zusammenhang. `none`: Grundlage des Jahres unbekannt.
    @key p153/abs1/satz1
    @key p153/abs1/satz2
    @key p153/abs2/satz1
    @key p153/abs2/z1
    @key p153/abs2/z2 -/
def liegenschaftGenehmigungNoetig (jahr betragCent : Nat) (erhaltungOhneZusammenhang : Bool) : Option Bool :=
  ASVG.Vermoegen446.liegenschaftGenehmigungNoetig jahr betragCent erhaltungOhneZusammenhang

/-- § 153 Abs 1a und 2a: Bestandvertrag ohne Genehmigung nur, wenn alle drei Bedingungen gelten (unter 500 m², Jahresbruttozins höchstens das
    Tausendfache der Höchstbeitragsgrundlage, Kündigungsverzicht höchstens zehn Jahre).
    @key p153/abs1a
    @key p153/abs2a/satz1
    @key p153/abs2a/z1
    @key p153/abs2a/z2
    @key p153/abs2a/z3 -/
def bestandGenehmigungNoetig (jahr flaecheQm jahresbruttozinsCent kuendigungsverzichtMonate : Nat) : Option Bool :=
  ASVG.Vermoegen446.bestandGenehmigungNoetig jahr flaecheQm jahresbruttozinsCent kuendigungsverzichtMonate

/-- § 153a: Beteiligungen an fremden Einrichtungen (§ 9 Abs 3) und Finanzierungs- und Betreibermodelle (§ 27 Abs 2) brauchen die Genehmigung
    (mit BMF); für anderes sagt § 153a nichts.
    @key p153a/t1/satz1
    @key p153a/t1/satz2 -/
def beteiligungGenehmigungNoetig (beteiligungOderModell : Bool) : Wertung := if beteiligungOderModell then ja else offen

/-! ## Aufsicht (§§ 154 bis 157a) -/

/-- § 154 Abs 1 und 1a: Aufsicht des Bundes über die Anstalt samt Einrichtungen, über die Finanzierungs- und Betreibermodelle jedenfalls ab 50 %
    Beteiligung; bei Minderheit sind die Rechte geeignet sicherzustellen.
    @key p154/abs1/satz1
    @key p154/abs1/satz2
    @key p154/abs1a/satz1
    @key p154/abs1a/satz2 -/
def aufsichtUnterliegt (anstalt modellEinrichtung : Bool) (beteiligungProzent : Nat) : Wertung :=
  ASVG.Aufsicht448.aufsichtUnterliegt anstalt modellEinrichtung beteiligungProzent

/-- @key p154/abs1a/satz3 -/
def aufsichtsrechteSicherzustellen (modellEinrichtung : Bool) (beteiligungProzent : Nat) : Bool :=
  ASVG.Aufsicht448.aufsichtsrechteSicherzustellen modellEinrichtung beteiligungProzent

/-- § 154 Abs 2: Bedienstete mit der Aufsicht, Finanzvertreter; Entschädigung 14 bzw 7 % des Abgeordnetengehalts, bei mehrfacher Tätigkeit nur die höhere.
    @key p154/abs2/satz1
    @key p154/abs2/satz2
    @key p154/abs2/satz3 -/
def aufwandsentschaedigung (stellvertreterJeTaetigkeit : List Bool) : Nat := ASVG.Aufsicht448.aufwandsentschaedigung stellvertreterJeTaetigkeit

/-- § 154 Abs 3 Satz 1 und 2: Einspruch mit aufschiebender Wirkung: Sozialressort bei Rechtswidrigkeit, wichtiger Unzweckmäßigkeit oder
    finanziellen Interessen des Bundes; Finanzen bei den letzten beiden.
    @key p154/abs3/satz1
    @key p154/abs3/satz2 -/
def einspruch (v : Vertreter) (rechtswidrig wichtigeFrageUnzweckmaessig finanzielleInteressen : Wertung) : Wertung :=
  ASVG.Aufsicht448.einspruch v rechtswidrig wichtigeFrageUnzweckmaessig finanzielleInteressen

/-- § 154 Abs 3 Satz 3 und 4: Aufschub, Entscheidung der Aufsicht, beim Finanzeinspruch im Einvernehmen mit dem Finanzminister.
    @key p154/abs3/satz3
    @key p154/abs3/satz4 -/
def entscheidetImEinvernehmenMitBmf (v : Vertreter) : Bool := ASVG.Aufsicht448.entscheidetImEinvernehmenMitBmf v

/-- § 155 Abs 2: Wichtige Fragen sind insbesondere Zielsteuerung, ausgeglichene Gebarung und die Angelegenheiten des § 432 Abs 3 ASVG; bei anderen
    ist es offen (`sonstWichtig`).
    @key p155/abs1/satz2
    @key p155/abs1/satz3
    @key p155/abs2/satz1
    @key p155/abs2/satz2 -/
def wichtigeFrage (zielsteuerungOderGebarungOder432Abs3 : Bool) (sonstWichtig : Wertung) : Wertung :=
  ASVG.Aufsicht448.wichtigeFrage zielsteuerungOderGebarungOder432Abs3 sonstWichtig

/-- § 155 Abs 1 Satz 1 und 4: Überwachung der Gebarung; Aufhebung von Beschlüssen ist Befugnis, ohne Anlass (weder rechtswidrig noch wichtig) keine.
    @key p155/abs1/satz1
    @key p155/abs1/satz4 -/
def aufhebungDurchAufsicht (rechtswidrig wichtigeFrageUnzweckmaessig : Wertung) : Wertung :=
  ASVG.Aufsicht448.aufhebungDurchAufsicht rechtswidrig wichtigeFrageUnzweckmaessig

/-- § 155 Abs 3 Satz 1: Unterlagen auf Verlangen und Verlautbarungen unverzüglich, und zwar an Aufsichtsbehörde und Finanzminister (anders als
    beim ASVG für alle Träger).
    @key p155/abs3/satz1 -/
def vorlagepflichtig (aufVerlangen verlautbarung : Bool) : Wertung := if aufVerlangen || verlautbarung then ja else offen

/-- § 155 Abs 3 Satz 2 und 3: Verfügung von Amts wegen, wenn das Änderungsverlangen zu Satzung oder Krankenordnung nicht binnen drei Monaten erfüllt ist.
    @key p155/abs3/satz2
    @key p155/abs3/satz3 -/
def amtsVerfuegungZulaessig (verlangt : Datum) (entsprochen : Bool) (tag : Datum) : Bool :=
  ASVG.Aufsicht448.amtsVerfuegungZulaessig verlangt entsprochen tag

/-- § 155 Abs 4: Einberufung verlangen, sonst selbst anberaumen; Vertreter mit beratender Stimme; Verständigung und Behelfe auch an die Aufsicht.
    @key p155/abs4/satz1
    @key p155/abs4/satz2
    @key p155/abs4/satz3
    @key p155/abs4/satz4 -/
def aufsichtDarfAnberaumen (einberufungVerlangt entsprochen : Bool) : Bool := ASVG.Aufsicht448.aufsichtDarfAnberaumen einberufungVerlangt entsprochen

/-- § 155 Abs 5: Amtliche Untersuchung nach Ermessen, Pflicht auf Verlangen des Finanzministers.
    @key p155/abs5/satz1
    @key p155/abs5/satz2
    @key p155/abs5/satz3 -/
def untersuchungPflicht (bmfVerlangt : Bool) : Wertung := ASVG.Aufsicht448.untersuchungPflicht bmfVerlangt

/-- § 155 Abs 6: Streit über Rechte und Pflichten der Körper und Mitglieder und über die Satzungsauslegung entscheidet die Aufsicht, soweit nicht
    eine andere Stelle zuständig ist.
    @key p155/abs6 -/
def aufsichtEntscheidet (streitUeberOrganrechteOderSatzung andereStelleZustaendig : Bool) : Bool :=
  ASVG.Aufsicht448.aufsichtEntscheidet streitUeberOrganrechteOderSatzung andereStelleZustaendig

/-- § 156 Abs 1 Satz 1 und Abs 2: Auflösung nach zwei schriftlichen Verwarnungen und weiterem Verstoß oder solange Geschäfte nicht ausgeführt werden.
    @key p156/abs1/satz1
    @key p156/abs2 -/
def aufloesungZulaessig (schriftlicheVerwarnungen : Nat) (weiterAusserAcht fuehrtGeschaefteNichtAus : Bool) : Bool :=
  ASVG.Aufsicht448.aufloesungZulaessig schriftlicheVerwarnungen weiterAusserAcht fuehrtGeschaefteNichtAus

/-- § 156 Abs 1 Satz 2: Der Beirat soll im selben Verhältnis wie der aufgelöste Körper aus Dienstnehmern und Dienstgebern bestehen.
    @key p156/abs1/satz2 -/
def beiratImVerhaeltnis (dgImAufgeloesten dnImAufgeloesten beiratDg beiratDn : Nat) : Bool :=
  ASVG.Aufsicht448.beiratImVerhaeltnis dgImAufgeloesten dnImAufgeloesten beiratDg beiratDn

/-- § 156 Abs 1 Satz 3: Für Beiratsmitglieder gelten die Eignungsregeln des § 132 Abs 2 bis 6 (Lesart; der Verweis auf Abs 7 und § 143 geht ins Leere bzw
    auf eine unpassende Regel, siehe Spannungen).
    @key p156/abs1/satz3 -/
def beiratEignung (p : Verwaltungskoerper.Person) : Bool := Verwaltungskoerper.bestellbar p

/-- § 156 Abs 1 Satz 4 und 5: Neubestellung binnen acht Wochen verfügen; erstmalige Einberufung.
    @key p156/abs1/satz4
    @key p156/abs1/satz5 -/
def neubestellungVerfuegtBis (bestellung : Datum) : Datum := ASVG.Aufsicht448.neubestellungVerfuegtBis bestellung

/-- § 156 Abs 3: Genehmigung für Verfügungen über die laufende Geschäftsführung hinaus, insbesondere Anlagen über 14 534,57 €, Bindungen über
    sechs Monate, Dienstverträge mit mehr als drei Monaten Kündigungsfrist oder unkündbare.
    @key p156/abs3 -/
def verfuegungGenehmigungNoetig (anlageCent vertragBindungMonate kuendigungsfristMonate : Nat) (dauerndeAnlage dienstvertrag unkuendbar : Bool)
    (ueberLaufendeGeschaeftsfuehrung : Wertung) : Wertung :=
  ASVG.Aufsicht448.verfuegungGenehmigungNoetig anlageCent vertragBindungMonate kuendigungsfristMonate dauerndeAnlage dienstvertrag unkuendbar
    ueberLaufendeGeschaeftsfuehrung

/-- § 157: Angeordnete Maßnahmen zahlt die Anstalt, die übrigen Kosten über die Aufsichtsgebühr.
    @key p157/t1/satz1
    @key p157/t1/satz2
    @key p157/t1/satz3 -/
def kostentragung (angeordneteMassnahme : Bool) : String := ASVG.Aufsicht448.kostentragung angeordneteMassnahme

/-- § 157a: Beschwerde ans Bundesverwaltungsgericht gegen Bescheide und wegen Säumnis.
    @key p157a/t1 -/
def beschwerdeBvwg (bescheid entscheidungspflichtVerletzt : Bool) : Bool := ASVG.Aufsicht448.beschwerdeBvwg bescheid entscheidungspflichtVerletzt

/-! ## Satzung und Bedienstete (§§ 158, 159) -/

/-- § 158: Für Satzung, Krankenordnung und Geschäftsordnungen gilt Abschnitt VII des Achten Teiles ASVG, etwa die Wirksamkeit mit Genehmigung.
    @key p158/t1 -/
def satzungWirksam (genehmigt : Bool) : Wertung := ASVG.Aufsicht448.satzungWirksam genehmigt

/-- § 159 mit § 460 Abs 3a ASVG: Leitender Angestellter, leitender Arzt und Stellvertreter werden nach öffentlicher Ausschreibung auf die dort
    vorgesehene Dauer bestellt. -/
def leitungEntsprichtAbs3a (oeffentlichAusgeschrieben : Bool) (jahre : Nat) : Bool := ASVG.Bedienstete460.entsprichtAbs3a oeffentlichAusgeschrieben jahre

/-- § 159: Leitender Angestellter und leitender Arzt dürfen erst nach vorheriger Zustimmung der Aufsicht bestellt und entlassen werden.
    @key p159/t1 -/
def bestellungOderEntlassungVerboten (leitendePosition aufsichtZustimmungVorher : Bool) : Bool :=
  ASVG.Bedienstete460.bestellungOderEntlassungVerboten leitendePosition aufsichtZustimmungVorher

/-- § 159: Höchstzahl der Stellvertreter: zwei für den leitenden Angestellten, einer für den leitenden Arzt. -/
def hoechstzahlStellvertreter (arzt : Bool) : Nat := if arzt then 1 else 2

/-! ## Sätze -/

/-- § 156 Abs 1: Eine Verwarnung reicht nicht. -/
theorem bkuvg_aufloesung_zwei_verwarnungen (n : Nat) (h : n < 2) (w : Bool) : aufloesungZulaessig n w false = false := by
  have : ¬ 2 ≤ n := by omega
  simp [aufloesungZulaessig, ASVG.Aufsicht448.aufloesungZulaessig, this]

/-- § 153 Abs 2a: alle drei Bedingungen, sonst Genehmigung. -/
theorem bkuvg_bestandvertrag_freigrenzen :
    bestandGenehmigungNoetig 2027 499 24700000 120 = some false ∧ bestandGenehmigungNoetig 2027 500 24700000 120 = some true ∧
    bestandGenehmigungNoetig 2027 499 24700001 120 = some true ∧ bestandGenehmigungNoetig 2027 499 24700000 121 = some true := by
  decide +kernel

/-- § 151a Satz 2: Die Personen nach Z 37 sind in der Krankenversicherung anders zugerechnet als in Pension und Unfall. -/
theorem bkuvg_gruppe_z37 (x : Option Gebarungsgruppe) :
    gebarungsgruppe true x (.z 37) = some .z1 ∧ gebarungsgruppe false x (.z 37) = some .z2 := by
  exact ⟨rfl, rfl⟩

/-! ## Beispiele -/

/-- §§ 157, 158: Kostenträger und Wirksamkeit mit Genehmigung. -/
example : kostentragung true = "unmittelbar der Träger" ∧ kostentragung false = "Aufsichtsgebühr" ∧ satzungWirksam true = offen ∧
    satzungWirksam false = nein := by decide

example : gebarungsgruppe true none (.z 24) = some .z1 ∧ gebarungsgruppe true none (.z 25) = some .z2 ∧ gebarungsgruppe true none (.z 36) = some .z2 ∧
    gebarungsgruppe true none (.z 39) = some .z1 ∧ gebarungsgruppe true none (.z 1) = some .z1 ∧ gebarungsgruppe true none (.z 0) = none ∧
    gebarungsgruppe true none (.z 40) = none ∧ gebarungsgruppe true (some .z2) (.z 38) = some .z2 ∧ gebarungsgruppe true none (.z 38) = none ∧
    gebarungsgruppe true (some .z1) .abs6 = some .z1 ∧ gebarungsgruppe true none .z14a = some .z1 ∧ gebarungsgruppe true none .z14b = some .z1 ∧
    gebarungsgruppe true none .z34ab = some .z2 ∧ gebarungsgruppe false none .z34c = some .z2 := by decide

example : gebarungsvorschauen 4 = true ∧ gebarungsvorschauen 3 = false ∧ planungsjahre 2027 = [2028, 2029, 2030, 2031] ∧
    abschlussVollstaendig true true true true true = true ∧ abschlussVollstaendig true true false true true = false ∧
    berichtsPflichten.length > 0 ∧ weisungOrdnungsgemaess true true = true ∧ weisungOrdnungsgemaess true false = false ∧
    erfolgsrechnungRechtzeitig ⟨2027, 2, 5⟩ ⟨2027, 6, 7⟩ = ja ∧ erfolgsrechnungRechtzeitig ⟨2027, 2, 5⟩ ⟨2027, 6, 8⟩ = nein := by
  decide +kernel

example : vorrangSicherheitUndLiquiditaet.length = 3 ∧ derivat true = .frei ∧ derivat false = .genehmigungNoetig ∧
    genehmigungErteilt true true = true ∧ genehmigungErteilt true false = false ∧ veranlagungOrganisiert true true true = true ∧
    veranlagungOrganisiert true true false = false ∧ liegenschaftGenehmigungNoetig 2027 74100000 false = some false ∧
    liegenschaftGenehmigungNoetig 2027 74100001 false = some true ∧ liegenschaftGenehmigungNoetig 2027 74100001 true = some false ∧
    beteiligungGenehmigungNoetig true = ja ∧ beteiligungGenehmigungNoetig false = offen := by decide +kernel

example : veranlagung ⟨1, true, true, true, true, ja, false, false⟩ = .frei ∧ veranlagung ⟨1, true, true, true, true, nein, false, false⟩ = .genehmigungNoetig ∧
    veranlagung ⟨9, true, true, true, true, ja, false, false⟩ = .genehmigungNoetig ∧
    veranlagung ⟨1, true, true, true, true, ja, true, false⟩ = .unzulaessig := by decide

example : aufsichtUnterliegt true false 0 = ja ∧ aufsichtUnterliegt false true 50 = ja ∧ aufsichtUnterliegt false true 49 = offen ∧
    aufsichtsrechteSicherzustellen true 49 = true ∧ aufsichtsrechteSicherzustellen true 50 = false ∧ aufwandsentschaedigung [false] = 14 ∧
    aufwandsentschaedigung [true] = 7 ∧ aufwandsentschaedigung [true, false] = 14 ∧ einspruch .sozial ja nein nein = ja ∧
    einspruch .finanzen ja nein nein = nein ∧ einspruch .finanzen nein nein ja = ja ∧ entscheidetImEinvernehmenMitBmf .finanzen = true ∧
    entscheidetImEinvernehmenMitBmf .sozial = false := by decide

example : wichtigeFrage true nein = ja ∧ wichtigeFrage false nein = nein ∧ aufhebungDurchAufsicht nein nein = nein ∧
    aufhebungDurchAufsicht ja nein = offen ∧ vorlagepflichtig true false = ja ∧ vorlagepflichtig false true = ja ∧
    vorlagepflichtig false false = offen ∧ aufsichtDarfAnberaumen true false = true ∧ aufsichtDarfAnberaumen true true = false ∧
    untersuchungPflicht true = ja ∧ aufsichtEntscheidet true false = true ∧ aufsichtEntscheidet true true = false := by decide

example : aufloesungZulaessig 2 true false = true ∧ aufloesungZulaessig 2 false false = false ∧ aufloesungZulaessig 0 false true = true ∧
    beiratImVerhaeltnis 3 7 3 7 = true ∧ beiratImVerhaeltnis 3 7 7 3 = false ∧ beiratEignung Verwaltungskoerper.beispielPerson = true ∧
    beiratEignung { Verwaltungskoerper.beispielPerson with insolvenzEroeffnet := true } = false ∧
    verfuegungGenehmigungNoetig 1453458 0 0 true false false nein = ja ∧ verfuegungGenehmigungNoetig 1453457 6 3 true true false nein = nein ∧
    verfuegungGenehmigungNoetig 0 7 0 false false false nein = ja ∧ verfuegungGenehmigungNoetig 0 0 4 false true false nein = ja ∧
    verfuegungGenehmigungNoetig 0 0 0 false true true nein = ja ∧ verfuegungGenehmigungNoetig 0 0 0 false false false offen = offen := by decide

example : amtsVerfuegungZulaessig ⟨2027, 1, 4⟩ false ⟨2027, 4, 6⟩ = true ∧ amtsVerfuegungZulaessig ⟨2027, 1, 4⟩ false ⟨2027, 4, 2⟩ = false ∧
    amtsVerfuegungZulaessig ⟨2027, 1, 4⟩ true ⟨2027, 4, 6⟩ = false ∧ kostentragung true ≠ kostentragung false ∧
    beschwerdeBvwg true false = true ∧ beschwerdeBvwg false true = true ∧ beschwerdeBvwg false false = false := by decide +kernel

example : satzungWirksam true ≠ satzungWirksam false ∧ leitungEntsprichtAbs3a true 5 = true ∧ leitungEntsprichtAbs3a false 5 = false ∧
    bestellungOderEntlassungVerboten true false = true ∧ bestellungOderEntlassungVerboten true true = false ∧
    bestellungOderEntlassungVerboten false false = false ∧ hoechstzahlStellvertreter false = 2 ∧ hoechstzahlStellvertreter true = 1 := by decide

example : neubestellungVerfuegtBis ⟨2027, 1, 4⟩ = ⟨2027, 3, 1⟩ := by decide +kernel

end AustrianLawLean.BKUVG.VermoegenAufsicht
