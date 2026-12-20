import AustrianLawLean.StPO.Bankauskunft
import AustrianLawLean.StPO.Beschlagnahme
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.VerwahrungRechtsschutzDaten
import AustrianLawLean.StPO.ZwangsgewaltBeugemittelOrdnungsstrafen

/-!
# Automationsunterstützter Datenabgleich (§§ 141, 142, 143 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 141 (`NOR40202499`), § 142 (`NOR40202500`), § 143 (`NOR40202501`).

Das Modul rechnet, **was ein Datenabgleich ist** (§ 141 Abs 1), **wann er zulässig ist und welche Daten einbezogen werden dürfen** (§ 141 Abs 2 bis 4), **wer ihn anordnet, was die Anordnung enthalten muss, wem sie zuzustellen ist, wann die Beschwerde zusteht und wann Daten zu vernichten sind** (§ 142) und **was die Verantwortlichen der Datenverarbeitungen leisten müssen** (§ 143). Der Rechtsschutzbeauftragte (§ 147 Abs 1 Z 4, Abs 4 Satz 3) steht im Modul `StPO.UeberwachungDurchfuehrungSchadenersatz`, die Haftung des Bundes (§ 148) ebenfalls.

Zitate:
* **§ 141 StPO:**
  * § 141 Abs 1: „Im Sinne dieses Gesetzes ist … Datenabgleich … der automationsunterstützte Vergleich von Daten (§ 36 Abs. 2 Z 1 DSG) einer Datenverarbeitung, die bestimmte, den mutmaßlichen Täter kennzeichnende oder ausschließende Merkmale enthalten, mit Daten einer anderen Datenverarbeitung, die solche Merkmale enthalten, um Personen festzustellen, die auf Grund dieser Merkmale als Verdächtige in Betracht kommen.“
  * § 141 Abs 2: „Datenabgleich ist zulässig, wenn die Aufklärung eines Verbrechens (§ 17 Abs. 1 StGB) ansonsten wesentlich erschwert wäre und nur solche Daten einbezogen werden, die Gerichte, Staatsanwaltschaften und Sicherheitsbehörden für Zwecke eines bereits anhängigen Strafverfahrens oder sonst auf Grund bestehender Bundes- oder Landesgesetze ermittelt oder verarbeitet haben.“
  * § 141 Abs 3: „Sofern die Aufklärung eines mit mehr als zehn Jahren Freiheitsstrafe bedrohten Verbrechens oder eines Verbrechens nach § 278a oder § 278b StGB ansonsten aussichtslos oder wesentlich erschwert wäre, ist es zulässig, in einen Datenabgleich auch Daten, die Gerichten und Staatsanwaltschaften sowie der Kriminalpolizei nach § 76 Abs. 2 zu übermitteln sind, und Daten über Personen einzubeziehen, die von einem bestimmten Unternehmen bestimmte Waren oder Dienstleistungen bezogen haben oder die Mitglieder von Personenvereinigungen des Privatrechts oder von juristischen Personen des Privatrechts oder des öffentlichen Rechts sind.“
  * § 141 Abs 4 Satz 1: „Besondere Kategorien personenbezogener Daten (§ 39 DSG) dürfen in einen Datenabgleich nicht einbezogen werden.“
  * § 141 Abs 4 Satz 2: „Dies gilt nicht für Daten über die Staatsangehörigkeit, Daten zur tatbildmäßigen Bezeichnung einer Tätergruppe sowie für Daten, die Staatsanwaltschaften oder Sicherheitsbehörden durch erkennungsdienstliche Maßnahmen, durch Durchsuchung einer Person, durch körperliche Untersuchung oder durch molekulargenetische Analyse rechtmäßig ermittelt haben, sofern diese Daten ausschließlich für einen Datenabgleich nach Abs. 2 verwendet werden.“
  * § 141 Abs 4 Satz 3: „Daten von Personenvereinigungen, deren Zweck in unmittelbarem Zusammenhang mit einem der besonders geschützten Merkmale steht, dürfen in einen Datenabgleich in keinem Fall einbezogen werden.“
* **§ 142 StPO:**
  * § 142 Abs 1 Satz 1: „Der Datenabgleich ist von der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen.“
  * § 142 Abs 1 Satz 2: „Die Staatsanwaltschaft oder die Kriminalpolizei hat dieses Ergebnis des Datenabgleichs, soweit es für das Verfahren von Bedeutung ist, in Schriftform zu übertragen.“
  * § 142 Abs 2 Satz 1: „Die Anordnung des Datenabgleichs sowie ihre gerichtliche Bewilligung haben außer den in § 102 Abs. 2 genannten Angaben zu enthalten:“
  * § 142 Abs 2 Z 1: „die Bezeichnung jener Merkmale, nach deren Übereinstimmung gesucht wird,“
  * § 142 Abs 2 Z 2: „die Datenverarbeitung und jene ihrer Daten, welche die gesuchten Merkmale enthalten,“
  * § 142 Abs 2 Z 3: „die zur Datenübermittlung verpflichteten Verantwortlichen.“
  * § 142 Abs 3: „Eine Anordnung nach Abs. 2 ist samt ihrer gerichtlichen Bewilligung der Datenschutzbehörde und allen Personen zuzustellen, welche durch den Datenabgleich ausgeforscht werden; die Zustellung an die ausgeforschten Personen kann jedoch aufgeschoben werden, solange durch sie der Zweck dieses oder eines anderen bereits anhängigen Strafverfahrens gefährdet wäre.“
  * § 142 Abs 4: „Der Datenschutzbehörde steht gegen die gerichtliche Bewilligung einer Anordnung gemäß Abs. 2 das Rechtsmittel der Beschwerde gemäß § 87 zu.“
  * § 142 Abs 5 Satz 1: „Wird einer Beschwerde gegen die Bewilligung einer Anordnung Folge gegeben oder die Anordnung des automationsunterstützten Datenabgleichs aus anderen Gründen widerrufen, so ist zugleich anzuordnen, dass alle in den Datenabgleich einbezogenen und alle durch ihn gewonnenen Daten zu vernichten und personenbezogene Daten, die auf andere Datenträger übertragen wurden, unverzüglich zu löschen sind.“
  * § 142 Abs 5 Satz 2: „Gleiches gilt, wenn der automationsunterstützte Datenabgleich ergibt, dass die Merkmale auf keine Person zutreffen.“
* **§ 143 StPO:**
  * § 143 Abs 1 Satz 1: „Jeder Verantwortliche einer Datenverarbeitung, deren Daten in einen Abgleich nach § 141 einbezogen werden sollen, ist verpflichtet, die Datenverarbeitung auf die gesuchten Merkmale hin zu durchsuchen und alle Daten, die diese Merkmale enthalten, auf einem elektronischen Datenträger in einem allgemein gebräuchlichen Dateiformat zu übermitteln.“
  * § 143 Abs 1 Satz 2: „Hierbei hat er sich neben den gesuchten Merkmalen auf die Übermittlung der Namen, der Geburtsdaten und der Anschriften zu beschränken.“
  * § 143 Abs 1 Satz 3: „Danach hat er allfällige Ergebnisse des Suchvorganges zu vernichten und – abweichend von den § 50 Abs. 1 und 2 DSG – lediglich die Daten der Übermittlung und die Anordnung nach Abs. 2 zu protokollieren.“
  * § 143 Abs 2 Satz 1: „Die Verpflichtung nach Abs. 1 hat die Staatsanwaltschaft dem Verantwortlichen mit gesonderter Anordnung aufzutragen; diese Anordnung hat die entsprechende gerichtliche Bewilligung anzuführen.“
  * § 143 Abs 2 Satz 2: „Die §§ 93 Abs. 2 und 112 sowie die Bestimmungen über die Durchsuchung gelten sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 141: 5 Treffer, § 142: 2 Treffer, § 143: 38 Treffer). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: § 143 (28 Rechtssätze nicht abgefragt). Der Datenabgleich (Rasterfahndung) ist in der Rechtsprechung des Zwischenspeichers nicht zu finden: Alle zwanzig gelesenen Rechtssätze betreffen die §§ 139 bis 143 der früheren Strafprozessordnung (Hausdurchsuchung, Beschlagnahme).
Gelesen und nicht übernommen: RS0116050, RS0114279, RS0108095, RS0108094 und RS0097366 (§ 141 alt: Hausdurchsuchung durch die Polizei, vorläufige Beschlagnahme), RS0114278 und RS0097367 (§ 142 alt: Verstöße gegen die Hausdurchsuchung), RS0122580, RS0130933, RS0097381, RS0071437, RS0027491, RS0118018, RS0012629, RS0121836, RS0120335 und RS0059634 (§ 143 alt: Beschlagnahme, Gewahrsame, Briefe, Datenträger; RS0122580 ist eine Entscheidung des EGMR zur Beschlagnahme eines Pkw). Kein Rechtssatz betrifft den Datenabgleich nach den §§ 141 bis 143 heute; es gibt daher keine Spannung zu einem Rechtssatz.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sofern diese Daten ausschließlich für einen Datenabgleich nach Abs. 2 verwendet werden‘ (§ 141 Abs 4 Satz 2):** Der Nebensatz kann sich auf die letzte der drei Gruppen (die von Staatsanwaltschaften oder Sicherheitsbehörden rechtmäßig ermittelten Daten) oder auf alle drei Gruppen beziehen (Staatsangehörigkeit, Bezeichnung einer Tätergruppe, ermittelte Daten). Das Modell führt die Lesart als Eingabe (`verbotBesondererKategorien`, Eingabe sofernBezogenAufAlleGruppen: ja alle drei, nein nur die letzte, offen); bei der Lesart ‚nur die letzte‘ gilt die Ausnahme für Staatsangehörigkeit und Tätergruppe ohne diese Bedingung.
* **‚Ausschließlich‘ in Satz 2 und ‚in keinem Fall‘ in Satz 3:** Satz 3 schließt die Daten bestimmter Personenvereinigungen „in keinem Fall“ aus; das Modell lässt ihn jeder Ausnahme des Satzes 2 vorgehen (`verbot_vereinigungen_schlaegt_ausnahme`).
* **‚Zulässig, wenn‘ (§ 141 Abs 2) und ‚zulässig, in einen Datenabgleich auch … einzubeziehen‘ (Abs 3):** Beide Absätze nennen eine hinreichende Bedingung, kein ‚nur‘. Fehlt sie, ist der Datenabgleich daher nicht ausgeschlossen, sondern ‚nicht geregelt‘ (`datenabgleichZulaessig`). Ausgeschlossen ist nur, was der Text als Verbot nennt (Abs 4).
* **‚Ansonsten wesentlich erschwert‘ und ‚aussichtslos oder wesentlich erschwert‘:** Wertungen als Eingaben (`ja`, `nein`, `offen`); ob der Abs 3 zusätzlich zu den Voraussetzungen des Abs 2 verlangt, dass die Aufklärung wesentlich erschwert wäre, sagt der Text nicht; Abs 3 nennt eine eigene Voraussetzung (‚aussichtslos oder wesentlich erschwert‘).
* **‚Bundes- oder Landesgesetze‘ (Abs 2) und ‚Kriminalpolizei nach § 76 Abs. 2‘ (Abs 3):** Welche Daten zu übermitteln sind, regeln § 76 und die dortigen Verweise; das Modell nimmt die Zuordnung der Daten zu einer Gruppe als Eingabe (`Datenquelle`).
* **‚Zustellen‘ an die Datenschutzbehörde (§ 142 Abs 3):** Der Text nennt keine Frist, bis wann zuzustellen ist; das Modell rechnet nur die Pflicht und den Aufschub gegenüber den ausgeforschten Personen.
* **‚Sinngemäß‘ in § 143 Abs 2 Satz 2:** § 93 Abs 2 (Ersetzung, Beugemittel) und § 112 (Widerspruch) gelten sinngemäß für die Verpflichtung des Verantwortlichen; das Modell rechnet beide über die Bausteine `ZwangsgewaltBeugemittelOrdnungsstrafen.beugemittelZulaessig` und `Beschlagnahme.widerspruchLegitimiert` (Brücken `mitwirkung_beugemittel_wie_93` und `mitwirkung_widerspruch_wie_112`); die Bestimmungen über die Durchsuchung sind in `StPO.Durchsuchung` modelliert und werden hier nicht noch einmal gerechnet.

## Befunde

* **Begriff (`datenabgleich_begriff_beispiele`):** Alle drei Merkmale des Datenabgleichs müssen vorliegen; fehlt eines, sagt § 141 Abs 1 nichts über den Vorgang.
* **Zulässigkeit (`datenabgleich_zulaessigkeit_beispiele`):** Ein Verbrechen und die wesentliche Erschwerung der Aufklärung machen den Datenabgleich mit den Daten der Behörden zulässig; die Daten über Kunden und Mitglieder brauchen die Voraussetzungen des Abs 3 (mehr als zehn Jahre Freiheitsstrafe oder § 278a und § 278b StGB). Fehlt die Voraussetzung, bleibt der Satz stumm.
* **Besondere Kategorien (`datenabgleich_besondere_kategorien_beispiele`, `verbot_vereinigungen_schlaegt_ausnahme`):** Daten besonderer Kategorien sind ausgeschlossen, außer die drei Gruppen des Satzes 2 (mit der Bedingung ‚ausschließlich für einen Datenabgleich nach Abs 2‘); Daten von Vereinigungen mit Zweck im Zusammenhang mit einem geschützten Merkmal sind in keinem Fall einbezogen.
* **Anordnung (`datenabgleich_anordnung_beispiele`, `anordnung_wie_116`):** Anordnung durch die Staatsanwaltschaft auf Grund gerichtlicher Bewilligung; ohne Bewilligung oder von einer anderen Stelle ausgeschlossen (wie bei § 116 Abs 4 Satz 1, Brücke).
* **Inhalt und Zustellung (`datenabgleich_inhalt_beispiele`, `datenabgleich_zustellung_beispiele`):** Fehlende Angaben sind Mängel; die Zustellung an die Datenschutzbehörde kann nicht aufgeschoben werden, die an die ausgeforschten Personen nur bei Zweckgefährdung.
* **Beschwerde und Vernichtung (`datenabgleich_beschwerde_beispiele`, `beschwerdefrist_wie_88`, `datenabgleich_vernichtung_beispiele`, `vernichtung_nach_beschwerde_wie_89`):** Der Datenschutzbehörde steht gegen die Bewilligung Beschwerde nach § 87 zu (Frist 14 Tage, Brücke `beschwerdefrist_wie_88` zu `Beschluesse.beschwerdefristEnde`); wird ihr Folge gegeben, widerrufen oder trifft kein Treffer zu, sind die Daten zu vernichten und zu löschen.
* **Mitwirkung (`datenabgleich_mitwirkung_beispiele`):** Der Verantwortliche übermittelt neben den gesuchten Merkmalen nur Namen, Geburtsdaten und Anschriften, vernichtet die Ergebnisse des Suchvorgangs und protokolliert nur die Daten der Übermittlung und die Anordnung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. ‚Verbrechen‘ (§ 17 Abs 1 StGB), die Strafdrohung und die besonderen Kategorien (§ 39 DSG) liegen außerhalb des Moduls. Die Pflicht zur Zustellung an die ausgeforschten Personen ist hier ohne Frist gerechnet, weil der Text keine nennt.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 64 Mutanten, 62 gültig, 59 getötet, 3 überlebt, 2 ungültig. Die 3 Überlebenden vertauschen nur die Operanden oder die Klammerung von `Wertung.und` oder `Wertung.oder` (gleichwertig). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten oder der Satz ist eine Brücke zu einem Baustein außerhalb des Moduls): `beschwerdefrist_wie_88`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen:

* Der Begriff ‚Verbrechen‘ (§ 17 Abs 1 StGB), die Daten ‚nach § 36 Abs. 2 Z 1 DSG‘ und die ‚besonderen Kategorien‘ nach § 39 DSG im Einzelnen (Eingaben).
* Der Inhalt der Angaben nach § 102 Abs 2 (Modul `StPO.StaatsanwaltschaftErmittlungsverfahren`).
* Die Bestimmungen über die Durchsuchung (§ 143 Abs 2 Satz 2), die in `StPO.Durchsuchung` stehen.
* Der Inhalt der Protokollierung nach § 50 Abs 1 und 2 DSG, von dem § 143 Abs 1 Satz 3 abweicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 141, 142, 143 StPO | `datenabgleich_begriff_beispiele`, `datenabgleich_zulaessigkeit_beispiele`, `datenabgleich_besondere_kategorien_beispiele`, `verbot_vereinigungen_schlaegt_ausnahme`, `anordnung_wie_116`, `datenabgleich_anordnung_beispiele`, `datenabgleich_inhalt_beispiele`, `datenabgleich_zustellung_beispiele`, `beschwerdefrist_wie_88`, `datenabgleich_beschwerde_beispiele`, `datenabgleich_vernichtung_beispiele`, `vernichtung_nach_beschwerde_wie_89`, `mitwirkung_beugemittel_wie_93`, `mitwirkung_widerspruch_wie_112`, `datenabgleich_mitwirkung_beispiele`

namespace AustrianLawLean.StPO.Datenabgleich

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 141 Abs 1: Der Begriff Datenabgleich -/

/-- § 141 Abs 1: Datenabgleich ist der automationsunterstützte Vergleich von Daten einer Datenverarbeitung, die bestimmte, den mutmaßlichen Täter kennzeichnende oder ausschließende Merkmale enthalten, mit Daten einer anderen Datenverarbeitung, die solche Merkmale enthalten, um Personen festzustellen, die auf Grund dieser Merkmale als Verdächtige in Betracht kommen.
    Alle drei Merkmale der Begriffsbestimmung (automationsunterstützt; Vergleich der Merkmale zweier Datenverarbeitungen; Zweck, Verdächtige festzustellen) müssen vorliegen: dann `besteht` der Begriff; fehlt eines, sagt die Begriffsbestimmung nichts (`nichtGeregelt`, kein Umkehrschluss).
    * @key p141/abs1 -/
def istDatenabgleich (automationsunterstuetzt vergleichtMerkmaleZweierDatenverarbeitungen zweckFeststellungVonVerdaechtigen : Bool) : Ausgang :=
  if automationsunterstuetzt && vergleichtMerkmaleZweierDatenverarbeitungen && zweckFeststellungVonVerdaechtigen then .besteht else .nichtGeregelt

/-- Beispiele: nur der vollständige Vorgang ist ein Datenabgleich; fehlt eines der drei Merkmale, ist der Begriff nicht geregelt. -/
theorem datenabgleich_begriff_beispiele :
    istDatenabgleich true true true = .besteht ∧ istDatenabgleich false true true = .nichtGeregelt ∧
    istDatenabgleich true false true = .nichtGeregelt ∧ istDatenabgleich true true false = .nichtGeregelt := by
  decide

/-! ## § 141 Abs 2 und 3: Zulässigkeit und einbeziehbare Daten -/

/-- Die Gruppen von Daten, die in einen Datenabgleich einbezogen werden können: die Daten der Gerichte, Staatsanwaltschaften und Sicherheitsbehörden (Abs 2), die Daten, die Gerichten, Staatsanwaltschaften und der Kriminalpolizei nach § 76 Abs 2 zu übermitteln sind (Abs 3), die Daten über Kunden eines Unternehmens (Abs 3), die Daten über Mitglieder von Personenvereinigungen oder juristischen Personen (Abs 3) und alle anderen Daten. -/
inductive Datenquelle where
  | behoerdenDatenParagraph2
  | zuUebermittelndeDatenParagraph3
  | kundenEinesUnternehmens
  | mitgliederVonVereinigungen
  | sonstige
  deriving DecidableEq, Repr

/-- Die Freiheitsstrafdrohung eines Verbrechens: lebenslang oder zeitlich (in Monaten). -/
inductive Freiheitsstrafdrohung where
  | lebenslang
  | zeitlich (monate : Nat)
  deriving DecidableEq, Repr

/-- ‚Mit mehr als zehn Jahren Freiheitsstrafe bedroht‘ (Abs 3): Die lebenslange Freiheitsstrafe ist mehr als zehn Jahre; bei zeitlicher Drohung entscheiden mehr als 120 Monate (Grenzfall: zehn Jahre sind nicht ‚mehr als zehn‘). -/
def mehrAlsZehnJahre : Freiheitsstrafdrohung → Bool
  | .lebenslang => true
  | .zeitlich m => decide (120 < m)

/-- Die Voraussetzung für eine Gruppe von Daten: Abs 2 (Verbrechen und wesentliche Erschwerung) für die Daten der Behörden; Abs 3 (Strafdrohung von mehr als zehn Jahren oder Verbrechen nach § 278a oder § 278b StGB, und aussichtslos oder wesentlich erschwert) für alle drei weiteren Gruppen; für andere Daten gibt es keine Voraussetzung (`nein`). -/
def quelleVoraussetzung (q : Datenquelle) (verbrechenNachParagraph17Abs1StGB : Bool) (wesentlichErschwert : Wertung)
    (drohung : Freiheitsstrafdrohung) (verbrechenNach278aOder278b : Bool) (aussichtslosOderWesentlichErschwert : Wertung) : Wertung :=
  match q with
  | .behoerdenDatenParagraph2 => Wertung.und (Wertung.ofBool verbrechenNachParagraph17Abs1StGB) wesentlichErschwert
  | .zuUebermittelndeDatenParagraph3 | .kundenEinesUnternehmens | .mitgliederVonVereinigungen =>
      Wertung.und (Wertung.ofBool (mehrAlsZehnJahre drohung || verbrechenNach278aOder278b)) aussichtslosOderWesentlichErschwert
  | .sonstige => .nein

/-- § 141 Abs 2 und 3: Ein Datenabgleich ist zulässig, wenn die Aufklärung eines Verbrechens ansonsten wesentlich erschwert wäre und nur Daten der Behörden einbezogen werden (Abs 2); sofern die Aufklärung eines mit mehr als zehn Jahren Freiheitsstrafe bedrohten Verbrechens oder eines Verbrechens nach § 278a oder § 278b StGB ansonsten aussichtslos oder wesentlich erschwert wäre, dürfen auch die übermittlungspflichtigen Daten sowie Daten über Kunden und Mitglieder einbezogen werden (Abs 3).
    Beide Absätze nennen eine hinreichende Bedingung (kein ‚nur‘ bei der Zulässigkeit): Sind alle einbezogenen Gruppen von der Voraussetzung ihrer Gruppe gedeckt, `besteht` die Zulässigkeit; sonst sagt der Text nichts (`nichtGeregelt`, nie `ausgeschlossen`); ist eine Wertung offen, bleibt es `offen`.
    * @key p141/abs2
    * @key p141/abs3 -/
def datenabgleichZulaessig (quellen : List Datenquelle) (verbrechenNachParagraph17Abs1StGB : Bool) (wesentlichErschwert : Wertung)
    (drohung : Freiheitsstrafdrohung) (verbrechenNach278aOder278b : Bool) (aussichtslosOderWesentlichErschwert : Wertung) : Ausgang :=
  vonWertungHinreichend (quellen.foldl (fun w q => Wertung.und w (quelleVoraussetzung q verbrechenNachParagraph17Abs1StGB wesentlichErschwert drohung verbrechenNach278aOder278b aussichtslosOderWesentlichErschwert)) .ja)

/-- Beispiele: Nur Behördendaten: Verbrechen und Erschwerung genügen. Kundendaten brauchen die Voraussetzung des Abs 3: Zehn Jahre sind nicht ‚mehr als zehn Jahre‘ (120 Monate: nicht geregelt), elf Jahre und § 278a-Verbrechen genügen, lebenslang genügt. Eine andere Datenquelle wird nie gedeckt; ist die Erschwerung offen, bleibt das Ergebnis offen. -/
theorem datenabgleich_zulaessigkeit_beispiele :
    datenabgleichZulaessig [.behoerdenDatenParagraph2] true .ja (.zeitlich 0) false .nein = .besteht ∧
    datenabgleichZulaessig [.behoerdenDatenParagraph2] false .ja (.zeitlich 0) false .nein = .nichtGeregelt ∧
    datenabgleichZulaessig [.behoerdenDatenParagraph2] true .nein (.zeitlich 0) false .nein = .nichtGeregelt ∧
    datenabgleichZulaessig [.behoerdenDatenParagraph2] true .offen (.zeitlich 0) false .nein = .offen ∧
    datenabgleichZulaessig [.kundenEinesUnternehmens] true .ja (.zeitlich 120) false .ja = .nichtGeregelt ∧
    datenabgleichZulaessig [.kundenEinesUnternehmens] true .ja (.zeitlich 121) false .ja = .besteht ∧
    datenabgleichZulaessig [.kundenEinesUnternehmens] true .ja (.zeitlich 12) true .ja = .besteht ∧
    datenabgleichZulaessig [.mitgliederVonVereinigungen] true .ja .lebenslang false .ja = .besteht ∧
    datenabgleichZulaessig [.behoerdenDatenParagraph2, .sonstige] true .ja .lebenslang true .ja = .nichtGeregelt ∧
    datenabgleichZulaessig [.behoerdenDatenParagraph2, .zuUebermittelndeDatenParagraph3] true .ja (.zeitlich 36) false .ja = .nichtGeregelt := by
  decide

/-! ## § 141 Abs 4: Besondere Kategorien -/

/-- Die Gruppen des § 141 Abs 4 Satz 2, für die das Verbot des Satzes 1 nicht gilt: Staatsangehörigkeit, Bezeichnung einer Tätergruppe (tatbildmäßig) und von Staatsanwaltschaften oder Sicherheitsbehörden durch erkennungsdienstliche Maßnahmen, Durchsuchung einer Person, körperliche Untersuchung oder molekulargenetische Analyse rechtmäßig ermittelte Daten. -/
inductive Ausnahmegruppe where
  | staatsangehoerigkeit
  | taetergruppe
  | rechtmaessigErmittelteDaten
  | keine
  deriving DecidableEq, Repr

/-- § 141 Abs 4: Besondere Kategorien personenbezogener Daten dürfen nicht einbezogen werden (Satz 1: Verbot, `ausgeschlossen`). Das gilt nicht für Daten über die Staatsangehörigkeit, zur Bezeichnung einer Tätergruppe und für rechtmäßig ermittelte Daten, sofern diese Daten ausschließlich für einen Datenabgleich nach Abs 2 verwendet werden (Satz 2: Das Verbot greift nicht, `nichtGeregelt`: Die Zulässigkeit folgt allein aus Abs 2). Daten von Personenvereinigungen, deren Zweck in unmittelbarem Zusammenhang mit einem besonders geschützten Merkmal steht, dürfen in keinem Fall einbezogen werden (Satz 3: `ausgeschlossen`, geht jeder Ausnahme vor).
    **Lesart:** Ob ‚sofern diese Daten ausschließlich für einen Datenabgleich nach Abs. 2 verwendet werden‘ alle drei Gruppen oder nur die dritte betrifft, sagt der Text nicht: Die Eingabe sofernBezogenAufAlleGruppen führt beide Lesarten (`ja` alle drei, `nein` nur die letzte, `offen`). Für die dritte Gruppe gilt die Bedingung nach beiden Lesarten.
    Keine besondere Kategorie und keine Vereinigung des Satzes 3: Satz 1 sagt nichts (`nichtGeregelt`).
    * @key p141/abs4/satz1
    * @key p141/abs4/satz2
    * @key p141/abs4/satz3 -/
def verbotBesondererKategorien (besondereKategorieNachParagraph39DSG : Bool) (g : Ausnahmegruppe) (ausschliesslichFuerAbgleichNachAbs2 : Bool)
    (sofernBezogenAufAlleGruppen : Wertung) (vereinigungMitZweckImZusammenhangMitGeschuetztemMerkmal : Bool) : Ausgang :=
  if vereinigungMitZweckImZusammenhangMitGeschuetztemMerkmal then .ausgeschlossen
  else if !besondereKategorieNachParagraph39DSG then .nichtGeregelt
  else match g with
    | .keine => .ausgeschlossen
    | .rechtmaessigErmittelteDaten => if ausschliesslichFuerAbgleichNachAbs2 then .nichtGeregelt else .ausgeschlossen
    | .staatsangehoerigkeit | .taetergruppe =>
        match sofernBezogenAufAlleGruppen with
        | .nein => .nichtGeregelt
        | .ja => if ausschliesslichFuerAbgleichNachAbs2 then .nichtGeregelt else .ausgeschlossen
        | .offen => if ausschliesslichFuerAbgleichNachAbs2 then .nichtGeregelt else .offen

/-- Beispiele: Besondere Kategorie ohne Ausnahme ist ausgeschlossen; die rechtmäßig ermittelten Daten nur bei ausschließlicher Verwendung für Abs 2; die Staatsangehörigkeit je nach Lesart (Bedingung nur bei ‚alle drei‘, offen bleibt offen); keine besondere Kategorie: Satz 1 sagt nichts. -/
theorem datenabgleich_besondere_kategorien_beispiele :
    verbotBesondererKategorien true .keine true .ja false = .ausgeschlossen ∧
    verbotBesondererKategorien true .rechtmaessigErmittelteDaten true .nein false = .nichtGeregelt ∧
    verbotBesondererKategorien true .rechtmaessigErmittelteDaten false .nein false = .ausgeschlossen ∧
    verbotBesondererKategorien true .staatsangehoerigkeit false .ja false = .ausgeschlossen ∧
    verbotBesondererKategorien true .staatsangehoerigkeit false .nein false = .nichtGeregelt ∧
    verbotBesondererKategorien true .taetergruppe false .offen false = .offen ∧
    verbotBesondererKategorien true .taetergruppe true .offen false = .nichtGeregelt ∧
    verbotBesondererKategorien false .keine false .ja false = .nichtGeregelt := by
  decide

/-- Satz 3 geht jeder Ausnahme des Satzes 2 vor: Für Daten von Personenvereinigungen mit Zweck im Zusammenhang mit einem geschützten Merkmal ist das Ergebnis immer `ausgeschlossen`, gleichgültig, welche Gruppe, Lesart oder Verwendung vorliegt. -/
theorem verbot_vereinigungen_schlaegt_ausnahme (k : Bool) (g : Ausnahmegruppe) (a : Bool) (w : Wertung) :
    verbotBesondererKategorien k g a w true = .ausgeschlossen := by
  simp [verbotBesondererKategorien]

/-! ## § 142: Durchführung -/

/-- § 142 Abs 1 Satz 1: Der Datenabgleich ist von der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen: Beides ist notwendig (`ausgeschlossen`, wenn die Anordnung von einer anderen Stelle stammt oder die Bewilligung fehlt; sonst sagt der Satz nichts weiter, `nichtGeregelt`).
    * @key p142/abs1/satz1 -/
def anordnungDatenabgleich (anordnendeStelle : Stelle) (gerichtlicheBewilligung : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.und (Wertung.ofBool (decide (anordnendeStelle = .staatsanwaltschaft))) (Wertung.ofBool gerichtlicheBewilligung))

/-- Brücke zu § 116 Abs 4 Satz 1: Die Anordnung des Datenabgleichs und die Anordnung der Bankauskunft sind gleich aufgebaut (Staatsanwaltschaft auf Grund gerichtlicher Bewilligung). -/
theorem anordnung_wie_116 (s : Stelle) (b : Bool) :
    anordnungDatenabgleich s b = AustrianLawLean.StPO.Bankauskunft.anordnungBankauskunft s b := by
  rfl

/-- Beispiele zu Abs 1 Satz 1: Die Staatsanwaltschaft mit Bewilligung erfüllt die notwendige Bedingung; ohne Bewilligung oder durch die Kriminalpolizei ist die Anordnung ausgeschlossen. -/
theorem datenabgleich_anordnung_beispiele :
    anordnungDatenabgleich .staatsanwaltschaft true = .nichtGeregelt ∧ anordnungDatenabgleich .staatsanwaltschaft false = .ausgeschlossen ∧
    anordnungDatenabgleich .kriminalpolizei true = .ausgeschlossen ∧ anordnungDatenabgleich .gericht true = .ausgeschlossen := by
  decide

/-- § 142 Abs 1 Satz 2: Die Staatsanwaltschaft oder die Kriminalpolizei hat das Ergebnis des Datenabgleichs, soweit es für das Verfahren von Bedeutung ist, in Schriftform zu übertragen: für diese beiden Stellen `besteht` die Pflicht, wenn das Ergebnis von Bedeutung ist (hinreichende Bedingung: ‚soweit‘ ohne ‚nur‘); ist es nicht von Bedeutung, sagt der Satz nichts (`nichtGeregelt`); andere Stellen werden nicht angesprochen (`nichtGeregelt`).
    * @key p142/abs1/satz2 -/
def uebertragungInSchriftform (s : Stelle) (fuerVerfahrenVonBedeutung : Wertung) : Ausgang :=
  match s with
  | .staatsanwaltschaft | .kriminalpolizei => vonWertungHinreichend fuerVerfahrenVonBedeutung
  | _ => .nichtGeregelt

/-- Mängel einer Anordnung oder Bewilligung des Datenabgleichs: Es fehlen die in § 102 Abs 2 genannten Angaben, die Bezeichnung der gesuchten Merkmale, die Bezeichnung der Datenverarbeitung und ihrer Daten oder die zur Datenübermittlung verpflichteten Verantwortlichen. -/
inductive Anordnungsmangel where
  | angabenNachParagraph102Abs2
  | gesuchteMerkmale
  | datenverarbeitungUndDaten
  | verpflichteteVerantwortliche
  deriving DecidableEq, Repr

/-- Was Anordnung und Bewilligung enthalten: die Angaben nach § 102 Abs 2 und die drei weiteren Angaben des § 142 Abs 2 (Z 1 bis 3). -/
structure Anordnungsinhalt where
  angabenNachParagraph102Abs2 : Bool
  gesuchteMerkmale : Bool
  datenverarbeitungUndDaten : Bool
  verpflichteteVerantwortliche : Bool
  deriving DecidableEq, Repr

/-- § 142 Abs 2 Satz 1 mit Z 1 bis 3: Anordnung und gerichtliche Bewilligung haben außer den Angaben des § 102 Abs 2 die Merkmale, nach deren Übereinstimmung gesucht wird, die Datenverarbeitung und jene ihrer Daten, welche die Merkmale enthalten, und die zur Datenübermittlung verpflichteten Verantwortlichen zu bezeichnen. Der Text nennt keine Rechtsfolge eines Mangels; das Ergebnis ist die Liste der fehlenden Angaben.
    * @key p142/abs2/satz1
    * @key p142/abs2/z1
    * @key p142/abs2/z2
    * @key p142/abs2/z3 -/
def anordnungsMaengel (a : Anordnungsinhalt) : List Anordnungsmangel :=
  (if a.angabenNachParagraph102Abs2 then [] else [.angabenNachParagraph102Abs2]) ++
  (if a.gesuchteMerkmale then [] else [.gesuchteMerkmale]) ++
  (if a.datenverarbeitungUndDaten then [] else [.datenverarbeitungUndDaten]) ++
  (if a.verpflichteteVerantwortliche then [] else [.verpflichteteVerantwortliche])

/-- Beispiele zu Abs 2: Eine vollständige Anordnung hat keinen Mangel; fehlen die Merkmale und die Verantwortlichen, sind es genau diese zwei. -/
theorem datenabgleich_inhalt_beispiele :
    anordnungsMaengel ⟨true, true, true, true⟩ = [] ∧
    anordnungsMaengel ⟨true, false, true, false⟩ = [.gesuchteMerkmale, .verpflichteteVerantwortliche] ∧
    anordnungsMaengel ⟨false, true, true, true⟩ = [.angabenNachParagraph102Abs2] ∧
    anordnungsMaengel ⟨true, true, false, true⟩ = [.datenverarbeitungUndDaten] := by
  decide

/-- Die Empfänger der Anordnung samt Bewilligung nach Abs 3: die Datenschutzbehörde, die durch den Datenabgleich ausgeforschten Personen und andere. -/
inductive Zustellungsempfaenger where
  | datenschutzbehoerde
  | ausgeforschtePerson
  | andere
  deriving DecidableEq, Repr

/-- § 142 Abs 3 erster Teil: Die Anordnung samt Bewilligung ist der Datenschutzbehörde und allen Personen zuzustellen, die durch den Datenabgleich ausgeforscht werden (Pflicht, `besteht`); anderen Empfängern gegenüber sagt der Satz nichts (`nichtGeregelt`). Eine Frist nennt der Text nicht.
    * @key p142/abs3 -/
def zustellungPflicht : Zustellungsempfaenger → Ausgang
  | .datenschutzbehoerde | .ausgeforschtePerson => .besteht
  | .andere => .nichtGeregelt

/-- § 142 Abs 3 zweiter Teil: Die Zustellung an die ausgeforschten Personen kann aufgeschoben werden, solange durch sie der Zweck dieses oder eines anderen bereits anhängigen Strafverfahrens gefährdet wäre. Gefährdet die Zustellung den Zweck dieses Verfahrens oder eines bereits anhängigen anderen Verfahrens (Wertungen, Kleene-„oder“), `besteht` die Befugnis zum Aufschub; sonst sagt der Satz nichts (`nichtGeregelt`: ‚solange‘ ohne ‚nur‘). Für die Datenschutzbehörde sieht der Text keinen Aufschub vor (`nichtGeregelt`; aus dem Schweigen folgt kein Ausschluss).
    * @key p142/abs3 -/
def zustellungAufschiebbar (e : Zustellungsempfaenger) (zweckDiesesVerfahrensGefaehrdet : Wertung) (anderesVerfahrenBereitsAnhaengig : Bool)
    (zweckDesAnderenVerfahrensGefaehrdet : Wertung) : Ausgang :=
  match e with
  | .ausgeforschtePerson =>
      vonWertungHinreichend (Wertung.oder zweckDiesesVerfahrensGefaehrdet (Wertung.und (Wertung.ofBool anderesVerfahrenBereitsAnhaengig) zweckDesAnderenVerfahrensGefaehrdet))
  | _ => .nichtGeregelt

/-- Beispiele zu Abs 3: Zustellungspflicht für die Datenschutzbehörde und die Ausgeforschten; Aufschub gegenüber Ausgeforschten bei Zweckgefährdung dieses oder eines anderen anhängigen Verfahrens (ein nicht anhängiges anderes Verfahren zählt nicht), nie ein Aufschub gegenüber der Datenschutzbehörde. -/
theorem datenabgleich_zustellung_beispiele :
    zustellungPflicht .datenschutzbehoerde = .besteht ∧ zustellungPflicht .ausgeforschtePerson = .besteht ∧ zustellungPflicht .andere = .nichtGeregelt ∧
    zustellungAufschiebbar .ausgeforschtePerson .ja false .nein = .besteht ∧
    zustellungAufschiebbar .ausgeforschtePerson .nein true .ja = .besteht ∧
    zustellungAufschiebbar .ausgeforschtePerson .nein false .ja = .nichtGeregelt ∧
    zustellungAufschiebbar .ausgeforschtePerson .nein true .nein = .nichtGeregelt ∧
    zustellungAufschiebbar .ausgeforschtePerson .offen false .nein = .offen ∧
    zustellungAufschiebbar .datenschutzbehoerde .ja true .ja = .nichtGeregelt := by
  decide

/-- Wer eine Beschwerde gegen die gerichtliche Bewilligung erheben kann (Abs 4): die Datenschutzbehörde oder eine andere Person. -/
inductive Beschwerdeberechtigter where
  | datenschutzbehoerde
  | andere
  deriving DecidableEq, Repr

/-- § 142 Abs 4: Der Datenschutzbehörde steht gegen die gerichtliche Bewilligung einer Anordnung nach Abs 2 das Rechtsmittel der Beschwerde nach § 87 zu (`besteht`, wenn eine Bewilligung vorliegt); ohne Bewilligung oder für andere Personen sagt Abs 4 nichts (`nichtGeregelt`; die Beschwerdeberechtigung anderer Personen regelt § 87 selbst).
    * @key p142/abs4 -/
def beschwerdeGegenBewilligung (b : Beschwerdeberechtigter) (gerichtlicheBewilligungVorhanden : Bool) : Ausgang :=
  match b with
  | .datenschutzbehoerde => if gerichtlicheBewilligungVorhanden then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-- Brücke zu § 88 Abs 1 Satz 2 (`Beschluesse.beschwerdefristEnde`): Gegen die Bewilligung beschwert sich die Datenschutzbehörde nach § 87 (Abs 4); die Frist von 14 Tagen ab der Zustellung rechnet der bestehende Baustein; das Ende rückt von einem Samstag auf den nächsten Werktag (§ 84 Abs 1 Z 5). Ein eigener Baustein ist nicht nötig, weil Abs 4 nur auf § 87 verweist. -/
theorem beschwerdefrist_wie_88 :
    AustrianLawLean.StPO.Beschluesse.beschwerdefristEnde (argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 10) = AustrianLawLean.AVG.Fristen.tagNr 2026 12 24 ∧
    AustrianLawLean.StPO.Beschluesse.beschwerdefristEnde (argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 12) = AustrianLawLean.AVG.Fristen.tagNr 2026 12 28 := by
  decide +kernel

/-- Beispiele zu Abs 4: Die Datenschutzbehörde hat die Beschwerde, wenn eine Bewilligung vorliegt (die Frist rechnet `beschwerdefrist_wie_88`). -/
theorem datenabgleich_beschwerde_beispiele :
    beschwerdeGegenBewilligung .datenschutzbehoerde true = .besteht ∧ beschwerdeGegenBewilligung .datenschutzbehoerde false = .nichtGeregelt ∧
    beschwerdeGegenBewilligung .andere true = .nichtGeregelt := by
  decide

/-- § 142 Abs 5: Wird einer Beschwerde gegen die Bewilligung Folge gegeben oder die Anordnung aus anderen Gründen widerrufen (Satz 1), oder ergibt der Datenabgleich, dass die Merkmale auf keine Person zutreffen (Satz 2: ‚Gleiches gilt‘), ist zugleich anzuordnen, dass alle in den Datenabgleich einbezogenen und alle durch ihn gewonnenen Daten zu vernichten und auf andere Datenträger übertragene personenbezogene Daten unverzüglich zu löschen sind (`besteht`); sonst sagt Abs 5 nichts (`nichtGeregelt`).
    * @key p142/abs5/satz1
    * @key p142/abs5/satz2 -/
def vernichtungUndLoeschungAnzuordnen (beschwerdeStattgegeben anordnungAusAnderenGruendenWiderrufen merkmaleTreffenAufKeinePersonZu : Bool) : Ausgang :=
  if beschwerdeStattgegeben || anordnungAusAnderenGruendenWiderrufen || merkmaleTreffenAufKeinePersonZu then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 5: jeder der drei Anlässe genügt; ohne Anlass ist nichts geregelt. -/
theorem datenabgleich_vernichtung_beispiele :
    vernichtungUndLoeschungAnzuordnen true false false = .besteht ∧ vernichtungUndLoeschungAnzuordnen false true false = .besteht ∧
    vernichtungUndLoeschungAnzuordnen false false true = .besteht ∧ vernichtungUndLoeschungAnzuordnen false false false = .nichtGeregelt := by
  decide

/-- Brücke zu § 89 Abs 4: Gibt das Gericht einer Beschwerde gegen den Datenabgleich (§ 142 ist eine Maßnahme der §§ 134 bis 143) Folge, ordnet schon § 89 Abs 4 die Vernichtung der Ergebnisse an; § 142 Abs 5 ergänzt sie um die Löschung übertragener Daten und gilt auch bei Widerruf und fehlendem Treffer. Beide Bausteine liefern bei Stattgabe `besteht`. -/
theorem vernichtung_nach_beschwerde_wie_89 :
    vernichtungUndLoeschungAnzuordnen true false false = AustrianLawLean.StPO.Beschluesse.vernichtungAnzuordnen true 142 := by
  decide

/-! ## § 143: Mitwirkungspflicht der Verantwortlichen -/

/-- Welches Feld eines Datensatzes übermittelt wird: ein gesuchtes Merkmal, Name, Geburtsdatum, Anschrift oder ein sonstiges Datum. -/
inductive Datenfeld where
  | gesuchtesMerkmal
  | name
  | geburtsdatum
  | anschrift
  | sonstiges
  deriving DecidableEq, Repr

/-- § 143 Abs 1 Satz 1 und 2: Der Verantwortliche ist verpflichtet, alle Daten, die die gesuchten Merkmale enthalten, zu übermitteln (Satz 1, Pflicht), und hat sich hierbei neben den gesuchten Merkmalen auf die Übermittlung der Namen, der Geburtsdaten und der Anschriften zu beschränken (Satz 2: ‚auf … beschränken‘ nennt nur die Grenze, keine Pflicht zur Übermittlung dieser drei Felder).
    Enthält der Datensatz die gesuchten Merkmale, ist die Übermittlung der Merkmale Pflicht (`besteht`); Name, Geburtsdatum und Anschrift liegen innerhalb der Grenze, eine Pflicht folgt aus Satz 2 nicht (`nichtGeregelt`, zulässig, aber nicht verlangt); jedes andere Feld ist `ausgeschlossen`. Enthält der Datensatz die Merkmale nicht, sagt Satz 1 nichts über ihn (`nichtGeregelt`).
    * @key p143/abs1/satz1
    * @key p143/abs1/satz2 -/
def uebermittlungDesFeldes (datensatzEnthaeltGesuchteMerkmale : Bool) (f : Datenfeld) : Ausgang :=
  if datensatzEnthaeltGesuchteMerkmale then
    (match f with
     | .gesuchtesMerkmal => .besteht
     | .name | .geburtsdatum | .anschrift => .nichtGeregelt
     | .sonstiges => .ausgeschlossen)
  else .nichtGeregelt

/-- Mängel der Mitwirkung des Verantwortlichen: Die Daten sind nicht auf einem elektronischen Datenträger oder nicht in einem allgemein gebräuchlichen Dateiformat übermittelt, die Ergebnisse des Suchvorgangs sind nicht vernichtet, die Daten der Übermittlung oder die Anordnung sind nicht protokolliert, oder es ist mehr als das protokolliert. -/
inductive Mitwirkungsmangel where
  | keinElektronischerDatentraeger
  | keinGebraeuchlichesDateiformat
  | ergebnisseNichtVernichtet
  | uebermittlungsdatenNichtProtokolliert
  | anordnungNichtProtokolliert
  | mehrAlsErlaubtProtokolliert
  deriving DecidableEq, Repr

/-- Die Lage der Mitwirkung. -/
structure Mitwirkung where
  elektronischerDatentraeger : Bool
  gebraeuchlichesDateiformat : Bool
  ergebnisseNachDemSuchvorgangVernichtet : Bool
  uebermittlungsdatenProtokolliert : Bool
  anordnungProtokolliert : Bool
  weitereDatenProtokolliert : Bool
  deriving DecidableEq, Repr

/-- § 143 Abs 1 Satz 1 und 3: Die Daten sind auf einem elektronischen Datenträger in einem allgemein gebräuchlichen Dateiformat zu übermitteln; danach sind die Ergebnisse des Suchvorganges zu vernichten und ‚lediglich‘ die Daten der Übermittlung und die Anordnung nach Abs 2 zu protokollieren (abweichend von § 50 Abs 1 und 2 DSG). Der Text nennt keine Rechtsfolge eines Verstoßes; das Ergebnis ist die Liste der Mängel.
    * @key p143/abs1/satz3 -/
def mitwirkungsMaengel (m : Mitwirkung) : List Mitwirkungsmangel :=
  (if m.elektronischerDatentraeger then [] else [.keinElektronischerDatentraeger]) ++
  (if m.gebraeuchlichesDateiformat then [] else [.keinGebraeuchlichesDateiformat]) ++
  (if m.ergebnisseNachDemSuchvorgangVernichtet then [] else [.ergebnisseNichtVernichtet]) ++
  (if m.uebermittlungsdatenProtokolliert then [] else [.uebermittlungsdatenNichtProtokolliert]) ++
  (if m.anordnungProtokolliert then [] else [.anordnungNichtProtokolliert]) ++
  (if m.weitereDatenProtokolliert then [.mehrAlsErlaubtProtokolliert] else [])

/-- Mängel der gesonderten Anordnung nach Abs 2 Satz 1. -/
inductive Anordnungsmangel2 where
  | nichtVonStaatsanwaltschaft
  | nichtGesondert
  | bewilligungNichtAngefuehrt
  deriving DecidableEq, Repr

/-- § 143 Abs 2 Satz 1: Die Verpflichtung nach Abs 1 hat die Staatsanwaltschaft dem Verantwortlichen mit gesonderter Anordnung aufzutragen; diese Anordnung hat die entsprechende gerichtliche Bewilligung anzuführen. Der Text nennt keine Rechtsfolge eines Mangels; das Ergebnis ist die Liste der Mängel.
    * @key p143/abs2/satz1 -/
def mitwirkungsanordnungMaengel (anordnendeStelle : Stelle) (gesondert bewilligungAngefuehrt : Bool) : List Anordnungsmangel2 :=
  (if anordnendeStelle = .staatsanwaltschaft then [] else [.nichtVonStaatsanwaltschaft]) ++
  (if gesondert then [] else [.nichtGesondert]) ++
  (if bewilligungAngefuehrt then [] else [.bewilligungNichtAngefuehrt])

/-- § 143 Abs 2 Satz 2 (sinngemäß § 93 Abs 2): Verweigert der Verantwortliche die Mitwirkung, gelten die Voraussetzungen des § 93 Abs 2 für Ersetzung und Beugemittel: Beugemittel nur, wenn die Ersetzung nicht möglich ist und der Verantwortliche weder selbst der Straftat verdächtig noch von der Aussagepflicht befreit ist (`ZwangsgewaltBeugemittelOrdnungsstrafen.beugemittelZulaessig`).
    * @key p143/abs2/satz2 -/
def mitwirkungBeugemittelZulaessig (ersetzungMoeglich verdaechtig vonAussagepflichtBefreit : Wertung) : Ausgang :=
  AustrianLawLean.StPO.ZwangsgewaltBeugemittelOrdnungsstrafen.beugemittelZulaessig ersetzungMoeglich verdaechtig vonAussagepflichtBefreit

/-- Brücke zu § 93 Abs 2: Die sinngemäße Anwendung liefert für den Verantwortlichen dasselbe Ergebnis wie für jede andere verpflichtete Person. -/
theorem mitwirkung_beugemittel_wie_93 (e v b : Wertung) :
    mitwirkungBeugemittelZulaessig e v b = AustrianLawLean.StPO.ZwangsgewaltBeugemittelOrdnungsstrafen.beugemittelZulaessig e v b := by
  rfl

/-- § 143 Abs 2 Satz 2 (sinngemäß § 112): Wer als Verantwortlicher die Mitwirkung unter Berufung auf ein Verschwiegenheitsrecht verweigert, ist als betroffene Person zum Widerspruch legitimiert (`Beschlagnahme.widerspruchLegitimiert`); die Lesarten der Eingaben sind dort beschrieben.
    * @key p143/abs2/satz2 -/
def mitwirkungWiderspruchLegitimiert (w : AustrianLawLean.StPO.Beschlagnahme.Widersprechender) (anwesendeLegitimiert : Wertung) (beschuldigterOhneEigenesRecht : Bool) (rgSichtGilt : Wertung) : Ausgang :=
  AustrianLawLean.StPO.Beschlagnahme.widerspruchLegitimiert w anwesendeLegitimiert beschuldigterOhneEigenesRecht rgSichtGilt

/-- Brücke zu § 112: Der Widerspruch des Verantwortlichen wird wie der bei einer Sicherstellung gerechnet. -/
theorem mitwirkung_widerspruch_wie_112 (w : AustrianLawLean.StPO.Beschlagnahme.Widersprechender) (a : Wertung) (b : Bool) (r : Wertung) :
    mitwirkungWiderspruchLegitimiert w a b r = AustrianLawLean.StPO.Beschlagnahme.widerspruchLegitimiert w a b r := by
  rfl

/-- Beispiele zu § 143: Bei einem Datensatz mit den gesuchten Merkmalen sind diese zu übermitteln (Pflicht), Name, Geburtsdatum und Anschrift liegen in der Grenze von Satz 2 (keine Pflicht), ein sonstiges Feld ist ausgeschlossen; ohne Merkmale ist die Übermittlung nicht geregelt. Die Mängelliste zeigt die fehlenden Schritte; die gesonderte Anordnung braucht die Staatsanwaltschaft, die Gesondertheit und die Bewilligung. -/
theorem datenabgleich_mitwirkung_beispiele :
    uebermittlungDesFeldes true .gesuchtesMerkmal = .besteht ∧ uebermittlungDesFeldes true .name = .nichtGeregelt ∧ uebermittlungDesFeldes true .geburtsdatum = .nichtGeregelt ∧
    uebermittlungDesFeldes true .anschrift = .nichtGeregelt ∧ uebermittlungDesFeldes true .sonstiges = .ausgeschlossen ∧
    uebermittlungDesFeldes false .name = .nichtGeregelt ∧ uebermittlungDesFeldes false .sonstiges = .nichtGeregelt ∧
    mitwirkungsMaengel ⟨true, true, true, true, true, false⟩ = [] ∧
    mitwirkungsMaengel ⟨false, true, false, true, false, true⟩ =
      [.keinElektronischerDatentraeger, .ergebnisseNichtVernichtet, .anordnungNichtProtokolliert, .mehrAlsErlaubtProtokolliert] ∧
    mitwirkungsMaengel ⟨true, false, true, false, true, false⟩ = [.keinGebraeuchlichesDateiformat, .uebermittlungsdatenNichtProtokolliert] ∧
    mitwirkungsanordnungMaengel .staatsanwaltschaft true true = [] ∧
    mitwirkungsanordnungMaengel .kriminalpolizei false true = [.nichtVonStaatsanwaltschaft, .nichtGesondert] ∧
    mitwirkungsanordnungMaengel .staatsanwaltschaft true false = [.bewilligungNichtAngefuehrt] := by
  decide

end AustrianLawLean.StPO.Datenabgleich
