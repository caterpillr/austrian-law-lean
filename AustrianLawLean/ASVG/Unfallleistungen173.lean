import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Aufgaben, Leistungen und Eintritt des Versicherungsfalles der Unfallversicherung (§§ 172 bis 174 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 172 (`NOR40061156`), § 173 (`NOR40061159`), § 174 (`NOR12093661`).

Zitate:
* **§ 172 ASVG:**
  * § 172 Abs 1 Satz 1: „Die Unfallversicherung trifft Vorsorge für die Verhütung von Arbeitsunfällen und Berufskrankheiten, für die erste Hilfeleistung bei Arbeitsunfällen sowie für die Unfallheilbehandlung, die Rehabilitation von Versehrten und die Entschädigung nach Arbeitsunfällen und Berufskrankheiten.“
  * § 172 Abs 1 Satz 2: „Die Vorsorge umfaßt auch die Forschung nach den wirksamsten Methoden und Mitteln zur Erfüllung dieser Aufgaben sowie der sonstigen Aufgaben im Bereich der arbeitsmedizinischen Betreuung der Versicherten, soweit deren Durchführung der Unfallversicherung übertragen ist.“
  * § 172 Abs 1 Satz 3: „Darüber hinaus hat sie nach pflichtgemäßem Ermessen Kosten an der arbeitsmedizinischen Betreuung im Sinne des 7. Abschnittes des ArbeitnehmerInnenschutzgesetzes – ASchG und Zuschüsse zur teilweisen Vergütung des Aufwandes für die Entgeltfortzahlung nach § 53b zu übernehmen.“
  * § 172 Abs 2: „Die Rehabilitation umfaßt die im Rahmen der Unfallheilbehandlung vorgesehenen medizinischen Maßnahmen, berufliche Maßnahmen und, soweit dies zu ihrer Ergänzung erforderlich ist, soziale Maßnahmen mit dem Ziel, Versehrte bis zu einem solchen Grad ihrer Leistungsfähigkeit wiederherzustellen, der sie in die Lage versetzt, im beruflichen und wirtschaftlichen Leben und in der Gemeinschaft einen ihnen angemessenen Platz möglichst dauernd einnehmen zu können.“
* **§ 173 ASVG:**
  * § 173 Satz 1: „Als Leistungen der Unfallversicherung werden nach Maßgabe der Bestimmungen dieses Bundesgesetzes gewährt:“
  * § 173 Z 1 Satz 1: „im Falle einer durch einen Arbeitsunfall oder eine Berufskrankheit verursachten körperlichen Schädigung des Versicherten:“
  * § 173 Z 1 lit a: „Unfallheilbehandlung (§§ 189 bis 194 und 197);“
  * § 173 Z 1 lit b: „Familien- und Taggeld sowie besondere Unterstützung (§§ 195, 196);“
  * § 173 Z 1 lit c: „berufliche und soziale Maßnahmen der Rehabilitation (§§ 198 bis 201);“
  * § 173 Z 1 lit d: „Beistellung von Körperersatzstücken, orthopädischen Behelfen und anderen Hilfsmitteln (§ 202);“
  * § 173 Z 1 lit e: „Versehrtenrente (§§ 203 bis 205a, 207 bis 210);“
  * § 173 Z 1 lit f: „Übergangsrente und Übergangsbetrag (§ 211);“
  * § 173 Z 1 lit g: „Versehrtengeld (§ 212);“
  * § 173 Z 1 lit h: „Witwen(Witwer)beihilfe (§ 213);“
  * § 173 Z 1 lit i: „Integritätsabgeltung (§ 213a);“
  * § 173 Z 2 Satz 1: „im Falle des durch einen Arbeitsunfall oder eine Berufskrankheit verursachten Todes des Versicherten:“
  * § 173 Z 2 lit a: „Teilersatz der Bestattungskosten (§ 214);“
  * § 173 Z 2 lit b: „Hinterbliebenenrenten (§§ 215 bis 220);“
  * § 173 Z 3: „im Falle einer durch eine Krankheit oder einen Unfall verursachten Arbeitsverhinderung des/der Versicherten: Zuschüsse zur teilweisen Vergütung des Aufwandes für die Entgeltfortzahlung nach § 53b.“
* **§ 174 ASVG:**
  * § 174 Satz 1: „Der Versicherungsfall gilt als eingetreten:“
  * § 174 Z 1: „bei Arbeitsunfällen mit dem Unfallereignis;“
  * § 174 Z 2: „bei Berufskrankheiten mit dem Beginn der Krankheit (§ 120 Abs. 1 Z. 1) oder, wenn dies für den Versicherten günstiger ist, mit dem Beginn der Minderung der Erwerbsfähigkeit (§ 203).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, OGH (Justiz), Rechtssätze im Wortlaut gelesen; VwGH und VfGH nicht abgefragt.
* OGH **RS0084136** (9ObS7/87): »§ 172 Abs 1 ASVG ist eine programmatische Erklärung über die Aufgaben, die der Gesetzgeber der gesetzlichen Unfallversicherung überträgt und keine Rechtsquelle, aus der unmittelbar ein Leistungsanspruch abgeleitet werden kann.« Darum wird § 172 Abs 1 nicht gerechnet.
* OGH **RS0124866** (2Ob170/08a; 10ObS128/25h): Anders als die sonstigen Leistungen nach § 173 hängt der Zuschuss nicht an Arbeitsunfall oder Berufskrankheit: Der Rechtssatz: »gebührt der Zuschuss nach §53b ASVG darüber hinaus bei Arbeitsverhinderung durch jeglichen Unfall bzw bei Krankheiten aller Art.« (`asvg_entgeltfortzahlung_auch_ohne_arbeitsunfall`)
* OGH **RS0084146** (10ObS104/91 u. a.): »Da der Zeitpunkt des Eintrittes des Versicherungsfalles nach § 174 ASVG insbesondere auch für die Berechnung der Bemessungsgrundlage von Bedeutung ist, ist der Begriff "günstiger" im Sinne von wirtschaftlich vorteilhafter zu verstehen.«
* OGH **RS0084700** (10ObS104/91 u. a.): »Unter dem Begriff "Beginn der Minderung der Erwerbsfähigkeit" ist nicht schon das Erreichen irgend einer Minderung der Erwerbsfähigkeit zu verstehen, sondern eine Minderung der Erwerbsfähigkeit in rentenberechtigendem Grad.«

## Spannungen

Keine festgestellt.

## Befunde

* Bei einer Berufskrankheit hat der Versicherungsfall zwei mögliche Tage: den Beginn der Krankheit oder, wenn das für die versicherte Person günstiger ist, den Beginn der rentenberechtigenden Minderung der Erwerbsfähigkeit. Ist offen, was günstiger ist, und liegen die Tage auseinander, bleibt der Eintritt offen.

## Nicht modelliert

* @nicht-modelliert 10008147/p172/abs1/satz1: Aufgaben der Träger, programmatisch ohne Anspruch (RS0084136).
* @nicht-modelliert 10008147/p172/abs1/satz2: Forschung und arbeitsmedizinische Betreuung, Aufgabe der Träger.
* @nicht-modelliert 10008147/p172/abs1/satz3: Kostenübernahme und Zuschüsse, Finanzierungsaufgabe der Träger; die Höhe richtet sich nach § 53b und dem ASchG.
* @nicht-modelliert 10008147/p172/abs2: Zweck der Rehabilitation; die Maßnahmen rechnen die Module zu §§ 189 und 198 bis 201.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 172 bis 174 ASVG, OGH RS0084136, RS0124866, RS0084146, RS0084700 | `asvg_entgeltfortzahlung_auch_ohne_arbeitsunfall`, `asvg_berufskrankheit_guenstiger`, `asvg_leistung173_tod`

namespace AustrianLawLean.ASVG.Unfallleistungen173

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Anlass nach § 173: Z 1 körperliche Schädigung, Z 2 Tod, jeweils durch Arbeitsunfall oder
    Berufskrankheit, Z 3 Arbeitsverhinderung durch eine Krankheit oder einen Unfall (auch ohne
    Arbeitsunfall). -/
inductive Anlass where
  | schaedigungAuBk
  | todAuBk
  | verhinderungDurchKrankheitOderUnfall
  deriving DecidableEq, Repr

/-- Die in § 173 genannten Leistungen. -/
inductive Leistung where
  | unfallheilbehandlung
  | familienTaggeldUnterstuetzung
  | rehabilitationBeruflichSozial
  | hilfsmittel
  | versehrtenrente
  | uebergangsrente
  | versehrtengeld
  | witwenbeihilfe
  | integritaetsabgeltung
  | bestattungskostenTeilersatz
  | hinterbliebenenrente
  | entgeltfortzahlungsZuschuss
  deriving DecidableEq, Repr

/-- § 173: die Leistungen je Anlass, „nach Maßgabe der Bestimmungen dieses Bundesgesetzes“ (die
    Voraussetzungen der einzelnen Leistungen stehen in den genannten Paragrafen).
    @key 10008147/p173/t1/satz1
    @key 10008147/p173/z1/satz1
    @key 10008147/p173/z1/lita
    @key 10008147/p173/z1/litb
    @key 10008147/p173/z1/litc
    @key 10008147/p173/z1/litd
    @key 10008147/p173/z1/lite
    @key 10008147/p173/z1/litf
    @key 10008147/p173/z1/litg
    @key 10008147/p173/z1/lith
    @key 10008147/p173/z1/liti
    @key 10008147/p173/z2/satz1
    @key 10008147/p173/z2/lita
    @key 10008147/p173/z2/litb
    @key 10008147/p173/z3 -/
def leistungen173 : Anlass → List Leistung
  | .schaedigungAuBk => [.unfallheilbehandlung, .familienTaggeldUnterstuetzung,
      .rehabilitationBeruflichSozial, .hilfsmittel, .versehrtenrente, .uebergangsrente,
      .versehrtengeld, .witwenbeihilfe, .integritaetsabgeltung]
  | .todAuBk => [.bestattungskostenTeilersatz, .hinterbliebenenrente]
  | .verhinderungDurchKrankheitOderUnfall => [.entgeltfortzahlungsZuschuss]

/-- Der Zuschuss zur Entgeltfortzahlung steht in § 173 nur unter Z 3, also nicht unter der
    Voraussetzung eines Arbeitsunfalles oder einer Berufskrankheit (RS0124866). -/
theorem asvg_entgeltfortzahlung_auch_ohne_arbeitsunfall :
    Leistung.entgeltfortzahlungsZuschuss ∈ leistungen173 .verhinderungDurchKrankheitOderUnfall ∧
    Leistung.entgeltfortzahlungsZuschuss ∉ leistungen173 .schaedigungAuBk := by decide

/-- Im Todesfall nennt § 173 Z 2 keine Rente für die verstorbene Person, sondern Bestattungskosten
    und Hinterbliebenenrenten. -/
theorem asvg_leistung173_tod :
    leistungen173 .todAuBk = [.bestattungskostenTeilersatz, .hinterbliebenenrente] := rfl

/-- Der Beginn der rentenberechtigenden Minderung der Erwerbsfähigkeit (§ 203; RS0084700). -/
inductive MdeBeginn where
  | unbekannt
  /-- Es gibt (noch) keine Minderung in rentenberechtigendem Grad. -/
  | keiner
  | am (d : Datum)
  deriving DecidableEq, Repr

/-- Arbeitsunfall (Tag des Unfallereignisses) oder Berufskrankheit (Beginn der Krankheit, Beginn der
    Minderung, ob der Tag der Minderung für die versicherte Person günstiger ist). -/
inductive Ereignis where
  | arbeitsunfall (unfall : Datum)
  | berufskrankheit (krankheitsbeginn : Datum) (minderung : MdeBeginn) (minderungGuenstiger : Wertung)

/-- § 174 Z 1: bei Arbeitsunfällen mit dem Unfallereignis; § 174 Z 2: bei Berufskrankheiten mit dem
    Beginn der Krankheit (§ 120 Abs 1 Z 1, Eingabe) oder, wenn dies für den Versicherten günstiger
    ist (wirtschaftlich vorteilhafter, RS0084146), mit dem Beginn der Minderung der Erwerbsfähigkeit.
    Vor dem 1. 1. 1973 (Fassung des § 174) keine Antwort.
    @key 10008147/p174/t1/satz1
    @key 10008147/p174/z1
    @key 10008147/p174/z2 -/
def eintritt : Ereignis → Option Datum
  | .arbeitsunfall u => if Datum.le ⟨1973, 1, 1⟩ u then some u else none
  | .berufskrankheit krank mde guenstiger =>
    if Datum.lt krank ⟨1973, 1, 1⟩ then none else
    match mde with
    | .keiner => some krank
    | .unbekannt => if guenstiger = .nein then some krank else none
    | .am d =>
      match guenstiger with
      | .ja => some d
      | .nein => some krank
      | .offen => if d = krank then some krank else none

theorem asvg_arbeitsunfall_unfalltag :
    eintritt (.arbeitsunfall ⟨2026, 3, 4⟩) = some ⟨2026, 3, 4⟩ := by decide

theorem asvg_berufskrankheit_guenstiger :
    eintritt (.berufskrankheit ⟨2024, 1, 10⟩ (.am ⟨2025, 6, 1⟩) .ja) = some ⟨2025, 6, 1⟩ ∧
    eintritt (.berufskrankheit ⟨2024, 1, 10⟩ (.am ⟨2025, 6, 1⟩) .nein) = some ⟨2024, 1, 10⟩ ∧
    eintritt (.berufskrankheit ⟨2024, 1, 10⟩ (.am ⟨2025, 6, 1⟩) .offen) = none ∧
    eintritt (.berufskrankheit ⟨2024, 1, 10⟩ .keiner .offen) = some ⟨2024, 1, 10⟩ ∧
    eintritt (.berufskrankheit ⟨2024, 1, 10⟩ .unbekannt .offen) = none ∧
    eintritt (.berufskrankheit ⟨2024, 1, 10⟩ .unbekannt .nein) = some ⟨2024, 1, 10⟩ := by decide

theorem asvg_eintritt_vor_fassung :
    eintritt (.arbeitsunfall ⟨1972, 12, 31⟩) = none ∧
    eintritt (.arbeitsunfall ⟨1973, 1, 1⟩) = some ⟨1973, 1, 1⟩ ∧
    eintritt (.berufskrankheit ⟨1972, 12, 31⟩ .keiner .nein) = none ∧
    eintritt (.berufskrankheit ⟨1973, 1, 1⟩ .keiner .nein) = some ⟨1973, 1, 1⟩ := by decide

/-- Die neun Leistungen bei körperlicher Schädigung (§ 173 Z 1 lit a bis i). -/
theorem asvg_leistung173_schaedigung :
    leistungen173 .schaedigungAuBk = [.unfallheilbehandlung, .familienTaggeldUnterstuetzung,
      .rehabilitationBeruflichSozial, .hilfsmittel, .versehrtenrente, .uebergangsrente,
      .versehrtengeld, .witwenbeihilfe, .integritaetsabgeltung] := rfl

/-- Fallen beide Tage zusammen, kommt es auf die Günstigkeit nicht an. -/
theorem asvg_beide_tage_gleich :
    eintritt (.berufskrankheit ⟨2024, 1, 10⟩ (.am ⟨2024, 1, 10⟩) .offen) = some ⟨2024, 1, 10⟩ := by decide

end AustrianLawLean.ASVG.Unfallleistungen173
