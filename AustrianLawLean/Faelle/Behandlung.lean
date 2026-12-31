import AustrianLawLean.AerzteG.Dokumentation
import AustrianLawLean.AerzteG.Verschwiegenheit
import AustrianLawLean.AerzteG.Heilbehandlung
import AustrianLawLean.KAKuG.Aufnahme
import AustrianLawLean.KAKuG.Kostenbeitrag
import AustrianLawLean.KAKuG.Krankengeschichte
import AustrianLawLean.GuKG.Kompetenz

/-!
# Fall: Ein Spitalsaufenthalt in Wien, von der Aufnahme bis zur Krankengeschichte

**Fiktiver Fall.** Alle Personen, Anstalten und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall.

## Sachverhalt

Jonas (40, sozialversichert, Wien) wird am 3. März 2026 bewusstlos in ein Wiener Fondsspital gebracht. Er wird ohne
Zustimmung behandelt und bleibt zwölf Tage in der allgemeinen Gebührenklasse. In diesem Kalenderjahr waren für frühere
Spitalsaufenthalte bei ihm schon 20 Verpflegstage verrechnet worden. Später fragt er sich:

1. Muss das Spital ihn aufnehmen, auch wenn Zweck und Umfang der Anstalt es sonst nicht zuließen?
2. Die Ärztin hat ohne seine Einwilligung operiert, weil sie Gefahr im Verzug annahm, die tatsächlich bestand. Ist das strafbar?
3. Was zahlt er für die zwölf Tage?
4. Auf der Station will eine diplomierte Pflegeperson eine Infusion anhängen. Darf sie das ohne ärztliche Anordnung, mit einer Anordnung für den Einzelfall?
5. Sein Arbeitgeber ruft an und fragt nach der Diagnose. Darf das Spital sie nennen? Und wenn Jonas es erlaubt?
6. Jonas verlangt später von seinem niedergelassenen Arzt eine Kopie der Dokumentation, zuerst die erste, dann die zweite. Wie lange muss das Spital die Krankengeschichte
   aufbewahren? Ein niedergelassener Arzt, bei dem er Ende 2026 war: Ab wann darf er die Unterlagen vernichten?

## Was der Fall zeigt

* **Aufnahme:** Wer untersucht und unabweisbar ist (hier: sofortige Behandlung erforderlich), muss von einem öffentlichen Spital aufgenommen werden, auch wenn Zweck und Umfang der Anstalt nicht passen
  (`aufnahme_unabweisbar`).
* **Behandlung ohne Zustimmung:** Bestand die angenommene Gefahr im Verzug tatsächlich, ist die Behandlung ohne wirksame Einwilligung nach § 110 Abs 2 StGB nicht zu bestrafen
  (`operation_straflos`); wäre keine Gefahr gewesen und der Irrtum erkennbar, wäre sie eigenmächtig (`operation_ohne_gefahr`).
* **Kostenbeitrag:** Ein Tag kostet in Wien (Beträge 2026, Spitalsaufenthalt im März 2026) 15,59 Euro; von den zwölf Tagen sind wegen der 20 schon verrechneten nur acht einhebbar (höchstens 28 Tage im Jahr), also 124,72 Euro
  (`kostenbeitrag_acht_tage`). Wären im Jahr schon 28 Tage verrechnet gewesen, gäbe es nichts mehr (`kostenbeitrag_ausgeschoepft`).
* **Pflege:** Die Infusion ist medizinische Therapie: ohne Anordnung nicht zulässig, mit Einzelanordnung zulässig (`infusion_anordnung`).
* **Verschwiegenheit:** Ohne Grund darf die Diagnose dem Arbeitgeber nicht genannt werden, mit Entbindung durch Jonas ja (`arbeitgeber_diagnose`).
* **Kopien:** Beim niedergelassenen Arzt ist die erste Kopie der Dokumentation unentgeltlich, die zweite gegen Kostenersatz (`kopien`, § 51 Abs 1 ÄrzteG);
  für die Krankengeschichte im Spital gilt § 10 Abs 1 Z 4a KAKuG mit Art 15 Abs 3 DSGVO (nicht modelliert).
* **Krankengeschichte:** Für die Krankengeschichte im Spital gilt nach dem Grundsatzgesetz eine Frist
  von mindestens 30 Jahren, kürzer nur für Teile ohne dauerhafte Beweiskraft und ambulante Behandlung (`spital_frist`). Der niedergelassene Arzt mit Behandlungsende am 15. Dezember 2026 darf am
  15. Dezember 2036 noch nicht, am 16. Dezember 2036 vernichten (`vernichtung_niedergelassen`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: §§ 22 und 24 sowie §§ 9, 10 und 27a KAKuG; § 46a Wr. KAG mit Kostenbeitragsverordnung; §§ 48, 51 und 54 ÄrzteG 1998;
§ 15 GuKG; § 110 StGB. Die NOR-Nummern stehen in den Dateiköpfen von `KAKuG.Aufnahme`, `KAKuG.Krankengeschichte`, `KAKuG.Kostenbeitrag`, `AerzteG.Heilbehandlung`,
`AerzteG.Dokumentation`, `AerzteG.Verschwiegenheit` und `GuKG.Kompetenz`.

## Nicht modelliert

* Ob Gefahr im Verzug tatsächlich bestand, ob die Pflegeperson die Infusion im Einzelfall beherrscht, ob die Ärztin sorgfältig aufgeklärt hat (Wertungen, Bool-Eingaben).
* Die Schadenersatz- und Haftungsfragen nach einem Behandlungsfehler und die Beweislast (`AerzteG.Dokumentation.beweislast` bildet nur die Umkehr ab).
* Die Kostenbeiträge anderer Länder, die ermäßigte Wiener Stufe und die Sonderklasse im Einzelnen; die Beträge des Jahres 2027 (die
  Verordnung zum 1. Jänner 2027 liegt im RIS noch nicht vor).
* Die Kopie der Krankengeschichte im Spital (§ 10 Abs 1 Z 4a KAKuG, Art 15 Abs 3 DSGVO).
* Die Wiener Landesvorschriften über die Krankengeschichte und ihre Aufbewahrung; hier gilt nur die Untergrenze des Grundsatzgesetzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Spitalsaufenthalt in Wien (Aufnahme, Notfall, Kostenbeitrag, Pflege, Verschwiegenheit, Krankengeschichte) | `aufnahme_unabweisbar`, `operation_straflos`, `operation_ohne_gefahr`, `kostenbeitrag_acht_tage`, `kostenbeitrag_ausgeschoepft`, `infusion_anordnung`, `arbeitgeber_diagnose`, `kopien`, `spital_frist`, `vernichtung_niedergelassen`

namespace AustrianLawLean.Faelle.Behandlung

open AerzteG KAKuG

/-- Der Antrag: bewusstlos eingeliefert, untersucht, sofortige Behandlung nötig, Zweck und Umfang der Anstalt passen nicht. -/
def antrag : Aufnahme.Antrag :=
  { untersucht := true, anstaltsbeduerftigOderOperation := true, sofortigeBehandlungErforderlich := true,
    entbindungUnmittelbar := false, behoerdlichEingewiesen := false, haus := .oeffentlich,
    leistungsanspruchSozialversicherung := true, zweckUndUmfangPassen := false }

/-- Teil 1: Unabweisbar, also Aufnahme. -/
theorem aufnahme_unabweisbar : Aufnahme.aufnahme antrag = .muss := by
  decide

/-- Die Operation: keine Einwilligung, Gefahr im Verzug angenommen und tatsächlich vorhanden. -/
def operation : Heilbehandlung.Behandlung :=
  { einwilligungErklaert := false, aufgeklaert := false, annahmeGefahrImVerzug := true, gefahrBestanden := true,
    haetteIrrtumErkennenKoennen := false }

/-- Teil 2: Straflos nach Abs 2. -/
theorem operation_straflos : Heilbehandlung.pruefung operation = .straflosNachAbs2 := by
  decide

/-- Ohne tatsächliche Gefahr und bei erkennbarem Irrtum wäre sie eigenmächtig. -/
theorem operation_ohne_gefahr :
    Heilbehandlung.pruefung { operation with gefahrBestanden := false, haetteIrrtumErkennenKoennen := true } = .eigenmaechtig := by
  decide

/-- Jonas als Pflegling. -/
def jonas : Kostenbeitrag.Pflegling :=
  { alter := 40, klasse := .allgemein, sozialversichert := true, sachleistungGetragen := true,
    fondskrankenanstalt := true, ausgenommen := false }

/-- Teil 3: 15,59 Euro je Tag; bei zwölf Tagen und 20 schon verrechneten sind acht einhebbar: 124,72 Euro (in Cent). -/
theorem kostenbeitrag_acht_tage :
    Kostenbeitrag.wienTagessatz Kostenbeitrag.wien jonas = 1559 ∧ Kostenbeitrag.einhebbareTage 12 20 = 8 ∧
    Kostenbeitrag.betrag 1559 12 20 = 12472 := by
  decide

/-- Waren im Jahr schon 28 Tage verrechnet, ist nichts mehr einzuheben. -/
theorem kostenbeitrag_ausgeschoepft : Kostenbeitrag.betrag 1559 12 28 = 0 := by
  decide

/-- Teil 4: Ohne Anordnung nicht zulässig, mit Anordnung im Einzelfall zulässig. -/
theorem infusion_anordnung :
    GuKG.Kompetenz.zulaessigkeit { GuKG.Kompetenz.infusion with anordnung := .keine } = .anordnungFehlt ∧
    GuKG.Kompetenz.zulaessigkeit GuKG.Kompetenz.infusion = .nachAnordnung := by
  decide

/-- Teil 5: Ohne Grund gilt die Verschwiegenheit; mit Entbindung durch den Patienten ist die Auskunft erlaubt. -/
theorem arbeitgeber_diagnose :
    Verschwiegenheit.offenbarung Verschwiegenheit.keinGrund = .verschwiegenheitGilt ∧
    Verschwiegenheit.offenbarung { Verschwiegenheit.keinGrund with entbunden := true } = .erlaubt .entbindung := by
  decide

/-- Teil 6: Beim niedergelassenen Arzt: erste Kopie unentgeltlich, zweite gegen Kostenersatz (§ 51 Abs 1 ÄrzteG). -/
theorem kopien : Dokumentation.kopieEntgelt 1 = .unentgeltlich ∧ Dokumentation.kopieEntgelt 2 = .kostenersatz := by
  decide

/-- Im Spital: Für die Krankengeschichte sind mindestens 30 Jahre vorgesehen, für eine ambulante Behandlung mindestens zehn. -/
theorem spital_frist :
    Krankengeschichte.fristZulaessig .krankengeschichte 10 = false ∧ Krankengeschichte.fristZulaessig .krankengeschichte 30 = true ∧
    Krankengeschichte.fristZulaessig .ambulanteBehandlung 10 = true := by
  decide

/-- Der niedergelassene Arzt: Behandlungsende am 15. Dezember 2026; am 15. Dezember 2036 noch nicht, am 16. Dezember 2036 darf vernichtet werden. -/
theorem vernichtung_niedergelassen :
    Dokumentation.vernichtungZulaessig ⟨2026, 12, 15⟩ ⟨2036, 12, 15⟩ = false ∧
    Dokumentation.vernichtungZulaessig ⟨2026, 12, 15⟩ ⟨2036, 12, 16⟩ = true := by
  decide

end AustrianLawLean.Faelle.Behandlung
