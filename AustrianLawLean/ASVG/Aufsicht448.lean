import AustrianLawLean.ASVG.Verwaltungskoerper420
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Aufsicht des Bundes, Satzung, Krankenordnung und Geschäftsordnungen (§§ 448 bis 456a ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 448 (`NOR40211177`), § 449 (`NOR40261470`), § 450 (`NOR40211179`), § 451 (`NOR40211180`), § 452 (`NOR40211181`), § 452a (`NOR40211182`), § 453 (`NOR40211183`), § 454 (`NOR40211184`), § 455 (`NOR40264372`), § 456 (`NOR40211186`), § 456a (`NOR40220382`).

Zitate:
* **§ 448 Abs 1 Satz 1 ASVG:** „Die Versicherungsträger und der Dachverband samt ihren Anstalten und Einrichtungen unterliegen der Aufsicht des Bundes.“
* **§ 449 Abs 1 Satz 4 ASVG:** „Die Aufsichtsbehörde kann in Ausübung des Aufsichtsrechtes Beschlüsse der Verwaltungskörper aufheben.“
* **§ 451 Abs 1 Satz 1 ASVG:** „wenn sie ungeachtet zweimaliger schriftlicher Verwarnung gesetzliche oder satzungsmäßige Bestimmungen außer Acht lassen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz, unter der Norm: § 448 ein, § 453 zwei, § 455 zwei, § 456 zwei Rechtssätze; VwGH nicht abgefragt).
VfGH, abgefragt am 29. Dezember 2026 unter §§ 448, 449 und 456a, nur die Rechtssätze gelesen:
* **G 78/2019 ua** (13. 12. 2019, `ECLI:AT:VFGH:2019:G78.2019`): In § 449 Abs 2 ist die Wortfolge über Beschlüsse mit Auswirkungen über 10 Millionen Euro aufgehoben, in § 449 Abs 4 der vorletzte und letzte Satz (Vertagung von Tagesordnungspunkten). Die Bindung der Genehmigung nach § 456a Abs 2 an die Mustergeschäftsordnung hält er für verfassungswidrig. Die Bedenken gegen den Einspruch des Finanzvertreters (§ 448 Abs 4 Satz 2) teilt er nicht. Keine dieser aufgehobenen Regeln ist gerechnet.
* G 95/2021 (4. 10. 2023) betrifft den Vorsitz der Hauptversammlung (§ 430 Abs 3a letzter Satz aF), siehe `Vorsitz430`.
Die älteren Treffer (B 121/72 zu § 448) sind nicht gelesen.
* OGH RS0129819 (`ECLI:AT:OGH0002:2014:RS0129819`): Die Krankenordnung hat den Rang einer Verordnung; ein Verstoß kann zum Verlust des Behandlungsanspruchs führen. Leistungsrecht, hier nicht gerechnet.
* OGH RS0126042 (`ECLI:AT:OGH0002:2010:RS0126042`): Die Verlautbarung der Satzung nach § 455 Abs 1 ist durch die SV-InternetKV näher geregelt. Nicht gerechnet.
* OGH RS0029693 (`ECLI:AT:OGH0002:1991:RS0029693`): Eine Entlassung ohne die nötige Befassung der Organe ist auch durch nachträgliche Genehmigung nicht sanierbar. Frühere Organisation, als **Lehre** nicht auf § 453 Abs 2 übertragen.
* RS0053701 (Kundmachung in der Fachzeitschrift, frühere Fassung), RS0042009 (Zahnambulatorien) und RS0129818 (Gültigkeit von Kassenrezepten) betreffen andere Fragen.

## Befunde

* **Rechtswidrigkeit allein trägt nur den Einspruch des Sozialressorts (`asvg_au_einspruch_rechtswidrig`):** Der Vertreter des Finanzministers kann Einspruch nur bei finanziellen Interessen des Bundes oder in wichtigen Fragen der Zweckmäßigkeit, Wirtschaftlichkeit und Sparsamkeit.
* **Die Auflösung eines Verwaltungskörpers setzt zwei schriftliche Verwarnungen voraus (`asvg_au_aufloesung_verwarnungen`):** Anders ist es, wenn der Körper seine Geschäfte nicht ausführt.

## Annahmen und Lesarten

* ‚Vermögensanlage im Wert von mehr als 14 534,57 Euro‘, Bindung über sechs Monate und Kündigungsfrist über drei Monate sind ‚insbesondere‘-Beispiele; außerhalb ist offen, ob die Verfügung über die laufende Geschäftsführung hinausgeht.
* Die vier Wochen des § 456a Abs 2 werden nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben (Aufsichtsbehörde).
* Die Mustergeschäftsordnungen des § 456a Abs 4 sind die der Ministerin bis längstens 1. April 2019; ob sie erlassen wurden, ist nicht geprüft.

## Geltung

Laut RIS gelten §§ 448, 450 bis 454, 456 seit 1. Jänner 2020, § 449 und § 456a seit 3. Jänner 2020, § 455 seit 1. Jänner 2020. Frühere Fassungen sind nicht gelesen.

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig.

## Nicht modelliert

* @nicht-modelliert 10008147/p448/abs1/satz2: Bezeichnung der Aufsichtsbehörde (in `aufsichtsbehoerde` genannt).
* @nicht-modelliert 10008147/p449/abs1/satz3: Sollvorschrift zur Zurückhaltung der Aufsicht.
* @nicht-modelliert 10008147/p449/abs2/satz1: Beispiele wichtiger Fragen ("insbesondere"), Eingabe.
* @nicht-modelliert 10008147/p455/abs2/satz2: Bedachtnahme bei der Verbindlicherklärung.
* @nicht-modelliert 10008147/p455/abs2/satz3: Inhalt der Mustersatzung (Bandbreite der Mehrleistungen).
* @nicht-modelliert 10008147/p456a/abs4/satz1: Verordnungsauftrag mit abgelaufener Frist.
* @nicht-modelliert 10008147/p456a/abs5: sinngemäße Anwendung auf den Dachverband ohne eigene Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 448 bis 456a ASVG | `asvg_au_einspruch_rechtswidrig`, `asvg_au_aufloesung_verwarnungen`, `asvg_au_krankenversicherung_satzung`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Aufsicht448

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## § 448: Aufsicht -/

/-- § 448 Abs 1 Satz 2: die Aufsichtsbehörde. -/
def aufsichtsbehoerde : String := "Bundesministerin für Arbeit, Soziales, Gesundheit und Konsumentenschutz"

/-- § 448 Abs 1 Satz 1 und Abs 2: Unterliegt die Einrichtung der Bundesaufsicht? Träger, Dachverband samt Anstalten immer; Vereine, Fonds und
    Gesellschaften der Finanzierungs- und Betreibermodelle, die der Dachverband oder ein Träger trägt oder beteiligt ist; jedenfalls bei mindestens
    50 % Beteiligung oder Anteilen.
    @key 10008147/p448/abs1/satz1
    @key 10008147/p448/abs2/satz1
    @key 10008147/p448/abs2/satz2 -/
def aufsichtUnterliegt (traegerOderDachverband modellEinrichtung : Bool) (beteiligungProzent : Nat) : Wertung :=
  if traegerOderDachverband then ja
  else if modellEinrichtung && decide (50 ≤ beteiligungProzent) then ja
  else offen

/-- § 448 Abs 2 Satz 3: Bei Minderheitsbeteiligung sind die Aufsichtsrechte geeignet sicherzustellen.
    @key 10008147/p448/abs2/satz3 -/
def aufsichtsrechteSicherzustellen (modellEinrichtung : Bool) (beteiligungProzent : Nat) : Bool :=
  modellEinrichtung && decide (0 < beteiligungProzent) && decide (beteiligungProzent < 50)

/-- § 448 Abs 3 Satz 1: Wer betraut Bedienstete mit der Aufsicht, wer entsendet einen Vertreter zu den Sitzungen?
    @key 10008147/p448/abs3/satz1 -/
def aufsichtsVertreter : List (String × String) :=
  [("betraute Bedienstete der Aufsicht", "Sozialministerium"), ("Vertreter zur Wahrung der finanziellen Interessen", "Finanzminister")]

/-- § 448 Abs 3 Satz 2 und 3: Aufwandsentschädigung in Prozent des Gehalts eines Nationalratsabgeordneten: 14, für Stellvertreter 7; bei mehrfacher
    Aufsichtstätigkeit nur die höhere.
    @key 10008147/p448/abs3/satz2
    @key 10008147/p448/abs3/satz3 -/
def aufwandsentschaedigung (stellvertreterJeTaetigkeit : List Bool) : Nat :=
  stellvertreterJeTaetigkeit.foldl (fun m s => max m (if s then 7 else 14)) 0

/-- Wer den Einspruch erhebt. -/
inductive Vertreter where
  | sozial
  | finanzen
  deriving DecidableEq, Repr

/-- § 448 Abs 4 Satz 1 und 2: Kann Einspruch mit aufschiebender Wirkung erhoben werden? Sozialressort: Rechtswidrigkeit, Zweckmäßigkeit, Wirtschaftlichkeit
    und Sparsamkeit in wichtigen Fragen oder finanzielle Interessen des Bundes; Finanzen: finanzielle Interessen oder wichtige Fragen der Wirtschaftlichkeit.
    @key 10008147/p448/abs4/satz1
    @key 10008147/p448/abs4/satz2 -/
def einspruch (v : Vertreter) (rechtswidrig wichtigeFrageUnzweckmaessig finanzielleInteressen : Wertung) : Wertung :=
  match v with
  | .sozial => oder rechtswidrig (oder wichtigeFrageUnzweckmaessig finanzielleInteressen)
  | .finanzen => oder finanzielleInteressen wichtigeFrageUnzweckmaessig

/-- **Die Rechtswidrigkeit allein trägt nur den Einspruch des Sozialressorts.** -/
theorem asvg_au_einspruch_rechtswidrig :
    einspruch .sozial .ja .nein .nein = .ja ∧ einspruch .finanzen .ja .nein .nein = .nein := by decide

/-- § 448 Abs 4 Satz 3 und 4: Der Vorsitz schiebt die Durchführung auf und holt die Aufsichtsentscheidung ein; beim Einspruch des Finanzvertreters
    entscheidet die Aufsichtsbehörde im Einvernehmen mit dem Finanzminister.
    @key 10008147/p448/abs4/satz3
    @key 10008147/p448/abs4/satz4 -/
def entscheidetImEinvernehmenMitBmf (v : Vertreter) : Bool := v == .finanzen

/-! ## § 449: Aufgaben der Aufsicht -/

/-- § 449 Abs 1 Satz 1 und 2 und Abs 2 Satz 2: Wann prüft die Aufsicht? Auf Rechtsverstöße; in Zweckmäßigkeitsfragen kann sie, sie soll sich auf wichtige
    beschränken; alle Angelegenheiten des § 432 Abs 3 sind wichtig.
    @key 10008147/p449/abs1/satz1
    @key 10008147/p449/abs1/satz2
    @key 10008147/p449/abs2/satz2 -/
def wichtigeFrage (angelegenheit432Abs3 : Bool) (sonstWichtig : Wertung) : Wertung := if angelegenheit432Abs3 then ja else sonstWichtig

/-- § 449 Abs 1 Satz 4: Aufhebung von Beschlüssen: Befugnis, keine Pflicht. Ohne Verstoß und ohne wichtige Frage fehlt der Anlass; sonst bleibt es
    Ermessen (offen).
    @key 10008147/p449/abs1/satz4 -/
def aufhebungDurchAufsicht (rechtswidrig wichtigeFrageUnzweckmaessig : Wertung) : Wertung :=
  if oder rechtswidrig wichtigeFrageUnzweckmaessig = nein then nein else offen

/-- § 449 Abs 3 Satz 1 und 2: Ist etwas vorzulegen? Unterlagen und Mitteilungen auf Verlangen; Verlautbarungen auch ohne Verlangen unverzüglich. Gegenüber
    dem Finanzminister gilt das nach Satz 2 für die Pensionsversicherungsträger (Lesart: „diese Verpflichtung“ meint den ganzen Satz 1). `offen`: diese
    Sätze verlangen es nicht; andere Normen sind damit nicht beurteilt.
    @key 10008147/p449/abs3/satz1
    @key 10008147/p449/abs3/satz2 -/
def vorlagepflichtig (empfaenger : Vertreter) (pensionsversicherungstraeger aufVerlangen verlautbarung : Bool) : Wertung :=
  if (aufVerlangen || verlautbarung) && (empfaenger == .sozial || pensionsversicherungstraeger) then ja else offen

/-- § 449 Abs 3 Satz 3 und 4: Darf die Aufsicht die Verfügung von Amts wegen treffen? Wenn das Änderungsverlangen zu Satzung oder Krankenordnung nicht
    binnen drei Monaten erfüllt ist.
    @key 10008147/p449/abs3/satz3
    @key 10008147/p449/abs3/satz4 -/
def amtsVerfuegungZulaessig (verlangt : Datum) (entsprochen : Bool) (tag : Datum) : Bool :=
  !entsprochen && (fristendeAvg33 (verlangt.plusMonate 3)).lt tag

/-- § 449 Abs 4: Sitzungen: die Aufsicht kann eine Einberufung verlangen, sie selbst anberaumen, wenn dem nicht entsprochen wird, und Vertreter mit
    beratender Stimme entsenden; diese sind wie Mitglieder zu verständigen.
    @key 10008147/p449/abs4/satz1
    @key 10008147/p449/abs4/satz2
    @key 10008147/p449/abs4/satz3
    @key 10008147/p449/abs4/satz4 -/
def aufsichtDarfAnberaumen (einberufungVerlangt entsprochen : Bool) : Bool := einberufungVerlangt && !entsprochen

/-- § 449 Abs 5: Amtliche Untersuchung: die Aufsicht darf sie anordnen, muss sie aber, wenn der Finanzminister sie zur Wahrung der finanziellen Interessen
    verlangt.
    @key 10008147/p449/abs5/satz1
    @key 10008147/p449/abs5/satz2
    @key 10008147/p449/abs5/satz3 -/
def untersuchungPflicht (bmfVerlangt : Bool) : Wertung := if bmfVerlangt then ja else offen

/-! ## § 450: Entscheidungsbefugnis -/

/-- § 450 Abs 1: Entscheidet die Aufsicht über den Streit? Über Rechte und Pflichten der Verwaltungskörper und Mitglieder und die Auslegung der Satzung,
    soweit nicht andere Stellen zuständig sind.
    @key 10008147/p450/abs1 -/
def aufsichtEntscheidet (streitUeberOrganrechteOderSatzung andereStelleZustaendig : Bool) : Bool :=
  streitUeberOrganrechteOderSatzung && !andereStelleZustaendig

/-- § 450 Abs 2: Bei Nichtabfuhr von Beiträgen für andere Stellen darf die Aufsicht namens des säumigen Krankenversicherungsträgers handeln.
    @key 10008147/p450/abs2 -/
def aufsichtHandeltStattKv (krankenversicherungstraeger saeumigBeiFremdenBeitraegen : Bool) : Bool :=
  krankenversicherungstraeger && saeumigBeiFremdenBeitraegen

/-! ## § 451: Vorläufige Geschäftsführung -/

/-- § 451 Abs 1 Satz 1 und Abs 2: Darf die Aufsicht den Verwaltungskörper auflösen? Nach zwei schriftlichen Verwarnungen bei weiterer Missachtung, oder
    solange und soweit er seine Geschäfte nicht ausführt.
    @key 10008147/p451/abs1/satz1
    @key 10008147/p451/abs2 -/
def aufloesungZulaessig (schriftlicheVerwarnungen : Nat) (weiterAusserAcht fuehrtGeschaefteNichtAus : Bool) : Bool :=
  (decide (2 ≤ schriftlicheVerwarnungen) && weiterAusserAcht) || fuehrtGeschaefteNichtAus

/-- **Eine Verwarnung reicht nicht.** -/
theorem asvg_au_aufloesung_verwarnungen (n : Nat) (w : Bool) (h : n < 2) : aufloesungZulaessig n w false = false := by
  have : ¬ 2 ≤ n := by omega
  simp [aufloesungZulaessig, this]

/-- § 451 Abs 1 Satz 2 und 3: Dem vorläufigen Verwalter steht ein Beirat zur Seite; auf dessen Mitglieder gelten die §§ 420 Abs 2 bis 6 und 432.
    @key 10008147/p451/abs1/satz2
    @key 10008147/p451/abs1/satz3 -/
def beiratImVerhaeltnis (dgImAufgeloesten dnImAufgeloesten beiratDg beiratDn : Nat) : Bool :=
  decide (beiratDg * dnImAufgeloesten = beiratDn * dgImAufgeloesten)

/-- § 451 Abs 1 Satz 4 und 5: Binnen acht Wochen ab Bestellung die Verfügungen für die Neubestellung; er beruft die Körper erstmals ein.
    @key 10008147/p451/abs1/satz4
    @key 10008147/p451/abs1/satz5 -/
def neubestellungVerfuegtBis (bestellung : Datum) : Datum := fristendeAvg33 (bestellung.plusTage 56)

/-- § 451 Abs 3: Braucht die Verfügung des vorläufigen Verwalters die Genehmigung? Ja bei den genannten Fällen (Kündigungsfrist über drei Monate oder
    Unkündbarkeit nur bei Dienstverträgen); im Übrigen, soweit sie über die laufende Geschäftsführung hinausgeht.
    @key 10008147/p451/abs3 -/
def verfuegungGenehmigungNoetig (anlageCent vertragBindungMonate kuendigungsfristMonate : Nat) (dauerndeAnlage dienstvertrag unkuendbar : Bool)
    (ueberLaufendeGeschaeftsfuehrung : Wertung) : Wertung :=
  if (dauerndeAnlage && decide (1453457 < anlageCent)) || decide (6 < vertragBindungMonate)
      || (dienstvertrag && (decide (3 < kuendigungsfristMonate) || unkuendbar)) then ja
  else ueberLaufendeGeschaeftsfuehrung

/-! ## §§ 452, 452a: Kosten und Beschwerde -/

/-- § 452 Satz 1 bis 3: Wer trägt die Kosten? Die Kosten angeordneter Maßnahmen der Träger; die sonstigen Aufsichtskosten tragen die Träger und der
    Dachverband über eine Aufsichtsgebühr, die die Ministerin nach Anhörung bestimmt.
    @key 10008147/p452/t1/satz1
    @key 10008147/p452/t1/satz2
    @key 10008147/p452/t1/satz3 -/
def kostentragung (angeordneteMassnahme : Bool) : String := if angeordneteMassnahme then "unmittelbar der Träger" else "Aufsichtsgebühr"

/-- § 452a: Beschwerde an das Bundesverwaltungsgericht gegen Bescheide der Aufsichtsbehörde und wegen Verletzung der Entscheidungspflicht.
    @key 10008147/p452a/t1 -/
def beschwerdeBvwg (bescheid entscheidungspflichtVerletzt : Bool) : Bool := bescheid || entscheidungspflichtVerletzt

/-! ## §§ 453 bis 455: Satzung -/

/-- § 453 Abs 1 und § 454: Mindestinhalt der Satzung (für den Dachverband Abs 1 Z 2 und die Aufbringung der Mittel).
    @key 10008147/p453/abs1/satz1
    @key 10008147/p453/abs1/z1
    @key 10008147/p453/abs1/z2
    @key 10008147/p453/abs1/z3
    @key 10008147/p454/t1 -/
def satzungsInhalt (dachverband : Bool) : List String :=
  if dachverband then ["Form der Kundmachungen", "Aufbringung der Mittel für Verbandszwecke"]
  else ["Rechte und Pflichten der Versicherten und Beitragsschuldner", "Form der Kundmachungen", "Informationsveranstaltungen"]

/-- § 453 Abs 2: Eine vorläufige Verfügung des Vorsitzes bei Gefahr im Verzug, wenn die Satzung es vorsieht und der Körper nicht rechtzeitig zusammentreten
    kann; sie gilt nur im Einvernehmen mit dem Stellvertreter, außer dieser ist abwesend oder verhindert.
    @key 10008147/p453/abs2/satz1
    @key 10008147/p453/abs2/satz2 -/
def eilverfuegungGueltig (satzungSieht gefahrImVerzug koerperRechtzeitig einvernehmen stellvertreterVerhindert : Bool) : Bool :=
  satzungSieht && gefahrImVerzug && !koerperRechtzeitig && (einvernehmen || stellvertreterVerhindert)

/-- § 453 Abs 2 Satz 3: Nach einer gültigen Eilverfügung ist die nachträgliche Genehmigung des zuständigen Körpers einzuholen.
    @key 10008147/p453/abs2/satz3 -/
def nachEilverfuegung (gueltig : Bool) : List String := if gueltig then ["nachträgliche Genehmigung des Verwaltungskörpers"] else []

/-- § 453 Abs 3 und § 456 Abs 3: Rückwirkende Änderung bis zum Zeitpunkt, in dem sich die zusammenhängende Rechts- oder Vertragslage änderte.
    @key 10008147/p453/abs3
    @key 10008147/p456/abs3 -/
def rueckwirkungZulaessig (aenderungDerLage wirksamAb : Datum) : Bool := aenderungDerLage.le wirksamAb

/-- § 455 Abs 1 Satz 1 und Abs 2 Satz 4: Satzung, Mustersatzung und Verbindlicherklärung sind erst mit Genehmigung wirksam und unverzüglich zu
    verlautbaren.
    @key 10008147/p455/abs1/satz1
    @key 10008147/p455/abs2/satz4 -/
def satzungWirksam (genehmigt : Bool) : Wertung := if genehmigt then offen else nein

/-- § 455 Abs 1 Satz 2: Nach jeder fünften Änderung ist die Satzung neu zu beschließen, frühestens zu Beginn der Amtsdauer.
    @key 10008147/p455/abs1/satz2 -/
def neubeschlussFaellig (aenderungen : Nat) (amtsdauerBegonnen : Bool) : Bool := decide (5 ≤ aenderungen) && amtsdauerBegonnen

/-- § 455 Abs 2 Satz 1 und § 456 Abs 2: Die Konferenz beschließt für die Krankenversicherung eine Mustersatzung, der Dachverband die
    Musterkrankenordnung.
    @key 10008147/p455/abs2/satz1
    @key 10008147/p456/abs2/satz1
    @key 10008147/p456/abs2/satz2 -/
def mustertexte : List (String × String) := [("Mustersatzung", "Konferenz"), ("Musterkrankenordnung", "Dachverband")]

/-- § 455 Abs 3 Satz 1: Geht die Änderungszuständigkeit auf die Konferenz über? Wenn die verbindliche Bestimmung in der nächstfolgenden Hauptversammlung
    nicht übernommen wurde.
    @key 10008147/p455/abs3/satz1 -/
def zustaendigkeitAufKonferenz (naechsteHvVorbei uebernommen : Bool) : Bool := naechsteHvVorbei && !uebernommen

/-- § 455 Abs 3 Satz 2: Der Beschluss der Konferenz tritt außer Kraft, sobald die Satzungsänderung der Hauptversammlung wirksam wird.
    @key 10008147/p455/abs3/satz2 -/
def konferenzBeschlussGilt (hvWirksamAb : Option Datum) (tag : Datum) : Bool :=
  match hvWirksamAb with
  | some d => tag.lt d
  | none => true

/-- **Die Konferenz übernimmt, wenn die Krankenkasse die verbindliche Bestimmung nicht übernimmt, und ihr Beschluss endet mit der eigenen Änderung.** -/
theorem asvg_au_krankenversicherung_satzung :
    zustaendigkeitAufKonferenz true false = true ∧ zustaendigkeitAufKonferenz true true = false ∧
    konferenzBeschlussGilt (some ⟨2027, 7, 1⟩) ⟨2027, 6, 30⟩ = true ∧ konferenzBeschlussGilt (some ⟨2027, 7, 1⟩) ⟨2027, 7, 1⟩ = false := by
  decide +kernel

/-! ## §§ 456, 456a: Krankenordnung und Geschäftsordnungen -/

/-- § 456 Abs 1 Satz 1: Was regelt die Krankenordnung jedes Krankenversicherungsträgers insbesondere?
    @key 10008147/p456/abs1/satz1 -/
def krankenordnungRegelt : List String :=
  ["Pflichten im Leistungsfall", "Verfahren bei Inanspruchnahme", "Kontrolle der Kranken"]

/-- § 456 Abs 1 Satz 2: Wer genehmigt die Krankenordnung und jede ihrer Änderungen?
    @key 10008147/p456/abs1/satz2 -/
def krankenordnungGenehmigtVon : String := aufsichtsbehoerde

/-- § 456a Abs 1: Jeder Verwaltungskörper beschließt eine Geschäftsordnung; Abs 4 Satz 2: bis dahin gilt die Mustergeschäftsordnung (für Verwaltungsrat und
    Hauptversammlung).
    @key 10008147/p456a/abs1
    @key 10008147/p456a/abs4/satz2 -/
def geltendeGeschaeftsordnung (eigeneBeschlossen verwaltungsratOderHauptversammlung : Bool) : Option String :=
  if eigeneBeschlossen then some "eigene Geschäftsordnung"
  else if verwaltungsratOderHauptversammlung then some "Mustergeschäftsordnung"
  else none

/-- § 456a Abs 2: Vorlage zur Genehmigung binnen vier Wochen nach der Beschlussfassung.
    @key 10008147/p456a/abs2 -/
def vorlageFrist (beschluss : Datum) : Datum := fristendeAvg33 (beschluss.plusTage 28)

/-- § 456a Abs 3: Die Geschäftsordnung des Verwaltungsrates hat Anhänge mit den Übertragungsbeschlüssen, die den Versicherungsvertretern und der Ministerin
    bekanntzugeben und zu verlautbaren sind.
    @key 10008147/p456a/abs3/satz1
    @key 10008147/p456a/abs3/satz2 -/
def anhangVollstaendig (uebertragen anhangEnthaelt bekanntgegeben verlautbart : Bool) : Bool :=
  !uebertragen || (anhangEnthaelt && bekanntgegeben && verlautbart)

/-! ## Beispiele -/

theorem asvg_au_aufsicht_beispiele :
    aufsichtsbehoerde.length > 0 ∧ aufsichtUnterliegt true false 0 = .ja ∧ aufsichtUnterliegt false true 50 = .ja ∧
    aufsichtUnterliegt false true 49 = .offen ∧ aufsichtUnterliegt false false 100 = .offen ∧
    aufsichtsrechteSicherzustellen true 49 = true ∧ aufsichtsrechteSicherzustellen true 1 = true ∧ aufsichtsrechteSicherzustellen true 50 = false ∧ aufsichtsrechteSicherzustellen true 0 = false ∧
    aufsichtsrechteSicherzustellen false 10 = false ∧ aufsichtsVertreter.length = 2 ∧ aufwandsentschaedigung [true] = 7 ∧
    aufwandsentschaedigung [false] = 14 ∧ aufwandsentschaedigung [true, false] = 14 ∧ aufwandsentschaedigung [] = 0 ∧
    einspruch .finanzen .nein .ja .nein = .ja ∧ einspruch .finanzen .nein .nein .ja = .ja ∧ einspruch .sozial .nein .nein .nein = .nein ∧
    einspruch .sozial .nein .ja .nein = .ja ∧ einspruch .sozial .nein .nein .ja = .ja ∧ einspruch .sozial .offen .nein .nein = .offen ∧
    entscheidetImEinvernehmenMitBmf .finanzen = true ∧ entscheidetImEinvernehmenMitBmf .sozial = false ∧
    wichtigeFrage true .nein = .ja ∧ wichtigeFrage false .offen = .offen ∧ aufhebungDurchAufsicht .nein .nein = .nein ∧ aufhebungDurchAufsicht .ja .nein = .offen ∧ aufhebungDurchAufsicht .nein .ja = .offen ∧
    vorlagepflichtig .sozial false true false = .ja ∧ vorlagepflichtig .finanzen false true false = .offen ∧
    vorlagepflichtig .finanzen true true false = .ja ∧ vorlagepflichtig .sozial true false false = .offen ∧
    vorlagepflichtig .sozial false false true = .ja ∧ vorlagepflichtig .finanzen true false true = .ja ∧
    vorlagepflichtig .finanzen false false true = .offen := by decide

theorem asvg_au_fristen_beispiele :
    amtsVerfuegungZulaessig ⟨2027, 1, 4⟩ false ⟨2027, 4, 5⟩ = false ∧ amtsVerfuegungZulaessig ⟨2027, 1, 4⟩ false ⟨2027, 4, 6⟩ = true ∧
    amtsVerfuegungZulaessig ⟨2027, 1, 4⟩ true ⟨2027, 4, 6⟩ = false ∧
    neubestellungVerfuegtBis ⟨2027, 3, 1⟩ = ⟨2027, 4, 26⟩ ∧ neubestellungVerfuegtBis ⟨2027, 3, 6⟩ = ⟨2027, 5, 3⟩ ∧
    vorlageFrist ⟨2027, 3, 1⟩ = ⟨2027, 3, 30⟩ ∧ vorlageFrist ⟨2027, 3, 2⟩ = ⟨2027, 3, 30⟩ ∧ vorlageFrist ⟨2027, 6, 1⟩ = ⟨2027, 6, 29⟩ := by decide +kernel

theorem asvg_au_entscheidung_beispiele :
    aufsichtDarfAnberaumen true false = true ∧ aufsichtDarfAnberaumen true true = false ∧ aufsichtDarfAnberaumen false false = false ∧
    untersuchungPflicht true = .ja ∧ untersuchungPflicht false = .offen ∧ aufsichtEntscheidet true false = true ∧
    aufsichtEntscheidet true true = false ∧ aufsichtEntscheidet false false = false ∧ aufsichtHandeltStattKv true true = true ∧
    aufsichtHandeltStattKv false true = false ∧ aufsichtHandeltStattKv true false = false ∧ aufloesungZulaessig 2 true false = true ∧ aufloesungZulaessig 2 false false = false ∧
    aufloesungZulaessig 0 false true = true ∧ beiratImVerhaeltnis 6 6 3 3 = true ∧ beiratImVerhaeltnis 6 6 3 4 = false ∧
    kostentragung true = "unmittelbar der Träger" ∧ kostentragung false = "Aufsichtsgebühr" ∧ beschwerdeBvwg true false = true ∧
    beschwerdeBvwg false true = true ∧ beschwerdeBvwg false false = false := by decide

theorem asvg_au_verwalter_beispiele :
    verfuegungGenehmigungNoetig 1453458 0 0 true false false .nein = .ja ∧ verfuegungGenehmigungNoetig 1453457 0 0 true false false .nein = .nein ∧
    verfuegungGenehmigungNoetig 1453458 0 0 false false false .nein = .nein ∧ verfuegungGenehmigungNoetig 0 7 0 false false false .nein = .ja ∧
    verfuegungGenehmigungNoetig 0 6 0 false false false .nein = .nein ∧ verfuegungGenehmigungNoetig 0 0 4 false true false .nein = .ja ∧
    verfuegungGenehmigungNoetig 0 0 4 false false false .nein = .nein ∧ verfuegungGenehmigungNoetig 0 0 3 false true false .offen = .offen ∧
    verfuegungGenehmigungNoetig 0 0 0 false true true .nein = .ja ∧ verfuegungGenehmigungNoetig 0 0 0 false false true .nein = .nein := by decide

theorem asvg_au_satzung_beispiele :
    satzungsInhalt true = ["Form der Kundmachungen", "Aufbringung der Mittel für Verbandszwecke"] ∧ (satzungsInhalt false).length = 3 ∧
    eilverfuegungGueltig true true false true false = true ∧ eilverfuegungGueltig true true false false true = true ∧
    eilverfuegungGueltig true true false false false = false ∧ eilverfuegungGueltig false true false true true = false ∧
    eilverfuegungGueltig true false false true true = false ∧ eilverfuegungGueltig true true true true true = false ∧
    (nachEilverfuegung true).length = 1 ∧ nachEilverfuegung false = [] ∧
    rueckwirkungZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = true ∧ rueckwirkungZulaessig ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = false ∧
    satzungWirksam true = .offen ∧ satzungWirksam false = .nein ∧ neubeschlussFaellig 5 true = true ∧ neubeschlussFaellig 4 true = false ∧
    neubeschlussFaellig 5 false = false ∧ mustertexte.length = 2 ∧ konferenzBeschlussGilt none ⟨2027, 1, 1⟩ = true ∧
    zustaendigkeitAufKonferenz false false = false ∧ krankenordnungRegelt.length = 3 ∧ krankenordnungGenehmigtVon = aufsichtsbehoerde ∧
    geltendeGeschaeftsordnung true false = some "eigene Geschäftsordnung" ∧ geltendeGeschaeftsordnung false true = some "Mustergeschäftsordnung" ∧
    geltendeGeschaeftsordnung false false = none ∧ anhangVollstaendig false false false false = true ∧ anhangVollstaendig true true true true = true ∧
    anhangVollstaendig true false true true = false ∧ anhangVollstaendig true true false true = false ∧ anhangVollstaendig true true true false = false := by
  decide +kernel

end AustrianLawLean.ASVG.Aufsicht448
