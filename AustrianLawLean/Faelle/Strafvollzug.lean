import AustrianLawLean.StVG.BedingteEntlassung
import AustrianLawLean.StVG.Hausarrest
import AustrianLawLean.StVG.Ausgang
import AustrianLawLean.StVG.Arbeitsverguetung
import AustrianLawLean.BewHG.Anordnung
import AustrianLawLean.BewHG.Bewaehrungshelfer

/-!
# Fall: Achtzehn Monate Freiheitsstrafe, von der Hälfte bis zur Bewährungshilfe

**Fiktiver Fall.** Alle Personen, Orte und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall und kein Aktenzeichen.

## Sachverhalt

Jakob wird wegen Betrugs zu einer unbedingten Freiheitsstrafe von 18 Monaten verurteilt und tritt sie am 4. Jänner 2027 an; Vorhaft gibt es nicht. Er fragt sich:

1. Ab wann kommt eine bedingte Entlassung zeitlich in Betracht (Hälfte, zwei Drittel), und wann endet die Strafzeit?
2. Wäre elektronisch überwachter Hausarrest möglich, und was kostete er für einen Monat zu 30 Tagen?
3. Am 12. Oktober 2027 stirbt seine Großmutter. Welche Unterbrechung kann er für das Begräbnis bekommen, und was geschieht mit dem Strafende, wenn er nach drei Tagen außerhalb die Unterbrechung
   missbraucht und sie widerrufen wird?
4. Er arbeitet in der Anstalt 160 Stunden im Monat in leichter Hilfsarbeit. Was bekommt er?
5. Er wird am 5. Oktober 2027 bedingt entlassen. Muss das Gericht Bewährungshilfe anordnen, bis wann gilt sie höchstens, wann ist erstmals zu berichten und wann zu überprüfen? Die Probezeit wird mit drei
   Jahren bemessen, das Gericht ordnet Bewährungshilfe bis 5. Oktober 2031 an.
6. Nora (22) will ehrenamtliche Bewährungshelferin werden. Geht das, und was bekäme sie für drei Schützlinge im Monat?

## Was der Fall zeigt

* **Zeit (Teil 1):** Die Strafe von 18 Monaten dauert vom 4. Jänner 2027 bis zum 3. Juli 2028 (547 Tage; die Strafzeit endet mit Ablauf des 3. Juli 2028, der erste Tag nach der Strafzeit ist der 4. Juli 2028; Lesart der Monatsrechnung,
  `strafzeit_beispiel`). Die Hälfte (274 Tage verbüßt) ist am 5. Oktober 2027 erreicht, am 4. Oktober nicht; zwei Drittel (365 Tage) am 4. Jänner 2028 (`haelfte_und_zwei_drittel`). Bei günstiger Prognose ist die bedingte Entlassung ab
  dem 5. Oktober 2027 zu bewilligen, bei ungünstiger nicht (`bedingte_entlassung_zeit`).
* **Hausarrest (Teil 2):** 18 Monate liegen unter der Grenze von 24 Monaten (`hausarrest_moeglich`); 30 Tage kosten nach dem Wortlaut der Verordnung höchstens 660 Euro, sofern Einkommen über dem einfachen Unterhalt verfügbar ist
  (`hausarrest_kosten`). Ob Jakob eine Wohnung, Arbeit, Einkommen und Versicherung hat und ob er den Hausarrest nicht missbrauchen wird, ist angenommen.
* **Unterbrechung (Teil 3):** Für das Begräbnis darf die Unterbrechung höchstens acht Tage dauern: sieben Tage sind zu gewähren, neun Tage nicht (`begraebnis_unterbrechung`). Wird sie nach drei Tagen widerrufen, zählen diese drei Tage nicht zur
  Strafzeit, und das Strafende rückt vom 4. Juli 2028 auf den 7. Juli 2028 (`widerruf_strafende`).
* **Arbeit (Teil 4):** 160 Stunden zu 7,79 Euro sind 1 246,40 Euro; 75 vH (934,80 Euro) sind Vollzugskostenbeitrag, je 155,80 Euro werden Hausgeld und Rücklage (`arbeit_monat`), ohne Anteil am Arbeitslosenversicherungsbeitrag. Das gilt nach § 52 Abs 1 StVG in der Fassung
  seit 1. Juli 2026; die Verordnung BGBl. II Nr. 340/2025 nennt für 2026 höhere Beträge (siehe Dateikopf von `StVG.Arbeitsverguetung`; die Materialien zur Novelle BGBl. I Nr. 43/2026 wollen diese Beträge nicht mehr gelten lassen, entschieden ist das Verhältnis beider aber nicht: Lesart).
* **Bewährungshilfe (Teil 5):** Die Entlassung nach der Hälfte liegt vor zwei Dritteln, das ist Z 1 des § 50 Abs 2 StGB: Bewährungshilfe ist anzuordnen, außer das Gericht nimmt an, dass Jakob auch ohne Anordnung keine strafbaren Handlungen mehr begeht
  (`bewaehrungshilfe_pflicht`). Ordnet das Gericht bis 5. Oktober 2031 an, wirkt sie wegen der Probezeit nur bis 5. Oktober 2030 (`bewaehrungshilfe_dauer`); der erste Bericht ist am 5. April 2028 fällig, die Jahresprüfung am 5. Oktober 2028
  (`bewaehrungshilfe_fristen`). Die Probezeit von drei Jahren liegt im Rahmen von einem bis drei Jahren (`probezeit_rahmen`); der Strafrest beträgt rund neun Monate.
* **Ehrenamt (Teil 6):** Mit 22 Jahren darf Nora nur ausnahmsweise aus besonderen Gründen aufgenommen werden; ohne solche Gründe ist sie zu jung (`ehrenamt_alter`). Für drei Schützlinge gebühren 192 Euro im Monat, bei Erhöhung 255,99 Euro (`ehrenamt_entschaedigung`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut und die NOR-Nummern stehen in den Dateiköpfen der importierten Module: `StVG.Strafzeit`, `StVG.BedingteEntlassung`, `StVG.Hausarrest`, `StVG.Ausgang`,
`StVG.Arbeitsverguetung`, `BewHG.Anordnung` und `BewHG.Bewaehrungshelfer`. Alle Daten liegen nach dem Fassungsstichtag; für die verwendeten Bestimmungen ist keine künftige Fassung kundgemacht, die Beispiele mischen daher keine Fassungen.

## Nicht modelliert

* Ob die Prognose günstig ist, ob Jakob Hausarrest „nicht missbrauchen wird“, ob Bewährungshilfe wegen günstiger Entwicklung entbehrlich ist (Wertungen des Gerichts, Parameter).
* Anrechnung von Zeiten nach Strafantritt außerhalb des Vollzugs bei Hausarrest, Rücklage und Hausgeld im Einzelnen (§ 54a StVG), Ersatz von Kosten bei Verzug, der Vollzugskostenbeitrag nach der Entlassung, Weisungen (§ 51 StGB), die Eignung Noras (§ 12 Abs 3 BewHG).
* Die Bestimmung der Probezeit innerhalb des Rahmens ist Sache des Gerichts; der Fall nimmt drei Jahre an.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Strafvollzug

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.StVG.Strafzeit

/-- Jakobs Vollzug: 18 Monate ab 4. Jänner 2027, keine Vorhaft. -/
def vollzug : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 } }

/-- Teil 1: Die Strafzeit dauert 547 Tage; der erste Tag danach ist der 4. Juli 2028. -/
theorem strafzeit_beispiel : vollzug.gesamtTage = 547 ∧ vollzug.endeTag = tagNr 2028 7 4 := by
  decide

/-- Die Hälfte ist am 5. Oktober 2027 erreicht, am 4. Oktober noch nicht; zwei Drittel am 4. Jänner 2028 (am 3. Jänner noch nicht). -/
theorem haelfte_und_zwei_drittel :
    StVG.BedingteEntlassung.stufe vollzug (tagNr 2027 10 4) = .nochNicht ∧ StVG.BedingteEntlassung.stufe vollzug (tagNr 2027 10 5) = .haelfte ∧
    StVG.BedingteEntlassung.stufe vollzug (tagNr 2028 1 3) = .haelfte ∧ StVG.BedingteEntlassung.stufe vollzug (tagNr 2028 1 4) = .zweiDrittel := by
  decide

/-- Bei günstiger Prognose ist die bedingte Entlassung ab dem 5. Oktober 2027 zu bewilligen, bei ungünstiger nicht; am 4. Oktober fehlt die Zeit. -/
theorem bedingte_entlassung_zeit :
    StVG.BedingteEntlassung.pruefe vollzug (tagNr 2027 10 4) true = .zeitNichtErreicht ∧
    StVG.BedingteEntlassung.pruefe vollzug (tagNr 2027 10 5) true = .bedingtNachzusehen ∧
    StVG.BedingteEntlassung.pruefe vollzug (tagNr 2027 10 5) false = .prognoseNichtGuenstig := by
  decide

/-- Teil 2: Jakobs Antrag, unter der Annahme, dass Wohnung, Beschäftigung, Einkommen, Versicherung und Einwilligung gegeben sind und keine Missbrauchsgefahr besteht. -/
def antrag : StVG.Hausarrest.Antrag := { StVG.Hausarrest.antragBeispiel with strafzeit := { monate := 18 } }

/-- 18 Monate allgemeines Delikt: Hausarrest zu bewilligen; mit Verurteilung nach der Liste des § 156c Abs 1 Z 1 (zwölf Monate) wäre er es nicht. -/
theorem hausarrest_moeglich :
    StVG.Hausarrest.pruefe antrag = .zuBewilligen ∧
    StVG.Hausarrest.pruefe { antrag with delikt := .kurzeListe } = .nichtZuBewilligen .strafzeit := by
  decide

/-- 30 Kalendertage kosten höchstens 66 000 Cent (660 Euro); stehen nur 20 000 Cent über dem Unterhalt zur Verfügung, sind 20 000 Cent zu ersetzen. -/
theorem hausarrest_kosten : StVG.Hausarrest.kostenCent 30 = 66000 ∧ StVG.Hausarrest.kostenersatzCent 30 20000 = 20000 := by
  decide

/-- Teil 3: Das Begräbnis der Großmutter am 12. Oktober 2027 (Jakob ist nicht besonders gefährlich, die Unterkunft ist gesichert): sieben Tage sind zu gewähren, neun nicht. -/
theorem begraebnis_unterbrechung :
    StVG.Ausgang.unterbrechung vollzug (tagNr 2027 10 12) .begraebnis false 7 true = .zuGewaehren ∧
    StVG.Ausgang.unterbrechung vollzug (tagNr 2027 10 12) .begraebnis false 9 true = .dauerZuLang := by
  decide

/-- Wird die Unterbrechung nach drei Tagen widerrufen, rückt das Strafende vom 4. Juli 2028 auf den 7. Juli 2028; endet sie ordnungsgemäß, bleibt es. -/
theorem widerruf_strafende :
    vollzug.endeTag = tagNr 2028 7 4 ∧ (StVG.Ausgang.nachUnterbrechung vollzug 3 true).endeTag = tagNr 2028 7 7 ∧
    (StVG.Ausgang.nachUnterbrechung vollzug 3 false).endeTag = tagNr 2028 7 4 := by
  decide

/-- Teil 4: 160 Stunden (9 600 Minuten) leichte Hilfsarbeit ergeben 124 640 Cent; 93 480 Cent Kostenbeitrag, je 15 580 Cent Hausgeld und Rücklage. -/
theorem arbeit_monat :
    StVG.Arbeitsverguetung.verguetungCent .leichteHilfsarbeit 9600 = 124640 ∧
    StVG.Arbeitsverguetung.abrechnung 124640 0 = { verguetung := 124640, kostenbeitrag := 93480, alv := 0, hausgeld := 15580, ruecklage := 15580 } := by
  decide

/-- Teil 5: Jakobs Entlassung. Z 1 trifft zu, weil die Entlassung (5. Oktober 2027) vor den zwei Dritteln liegt. -/
def entlassung : BewHG.Anordnung.Entlassung :=
  { strafe := .zeitlich { monate := 18 },
    vorZweiDrittel := decide (StVG.BedingteEntlassung.stufe vollzug (tagNr 2027 10 5) = .haelfte) }

/-- Bewährungshilfe ist anzuordnen, außer wenn das Gericht sie für entbehrlich hält (nur Z 1: Absehen möglich). -/
theorem bewaehrungshilfe_pflicht :
    BewHG.Anordnung.pflicht entlassung = .stetsAusserEntbehrlich ∧
    BewHG.Anordnung.anordnung entlassung false false = .anzuordnen ∧
    BewHG.Anordnung.anordnung entlassung true false = .nichtAnzuordnen := by
  decide

/-- Ordnet das Gericht Bewährungshilfe bis 5. Oktober 2031 an, wirkt sie nur bis zum Ende der Probezeit am 5. Oktober 2030 (erster Tag ohne Anordnung). Eine Mindestdauer gibt es hier nicht. -/
theorem bewaehrungshilfe_dauer :
    BewHG.Anordnung.mindestEnde entlassung ⟨2027, 10, 5⟩ = none ∧
    BewHG.Anordnung.pruefeDauer entlassung ⟨2027, 10, 5⟩ (tagNr 2031 10 5) (tagNr 2030 10 5) = .zulaessig (tagNr 2030 10 5) := by
  decide

/-- Der erste Bericht ist am 5. April 2028 fällig (sechs Monate nach der Anordnung am 5. Oktober 2027); die Jahresprüfung gilt bei Z 1 und fällt auf den 5. Oktober 2028. -/
theorem bewaehrungshilfe_fristen :
    BewHG.Anordnung.ersterBericht ⟨2027, 10, 5⟩ = tagNr 2028 4 5 ∧ BewHG.Anordnung.jahrespruefung entlassung = true ∧
    BewHG.Anordnung.jahrespruefungTag ⟨2027, 10, 5⟩ = tagNr 2028 10 5 := by
  decide

/-- Die Probezeit ist bei einer Strafe von 18 Monaten und einem Strafrest von neun Monaten mit einem bis drei Jahren zu bemessen. -/
theorem probezeit_rahmen :
    BewHG.Anordnung.probezeit (.zeitlich { monate := 18 }) { monate := 9 } false false = .rahmen 1 3 := by
  decide

/-- Teil 6: Mit 22 Jahren ist Nora ohne besondere Gründe zu jung; mit ihnen kann sie aufgenommen werden (Schöffenfähigkeit und Staatsbürgerschaft vorausgesetzt, keine Polizeiverwendung). -/
theorem ehrenamt_alter :
    BewHG.Bewaehrungshelfer.aufnahme 22 false false true true false = .ausgeschlossen .alter ∧
    BewHG.Bewaehrungshelfer.aufnahme 22 true false true true false = .moeglich := by
  decide

/-- Für drei Schützlinge gebühren 19 200 Cent im Monat, bei Erhöhung um ein Drittel 25 599 Cent. -/
theorem ehrenamt_entschaedigung :
    BewHG.Bewaehrungshelfer.entschaedigungCent 3 false = 19200 ∧ BewHG.Bewaehrungshelfer.entschaedigungCent 3 true = 25599 := by
  decide

end AustrianLawLean.Faelle.Strafvollzug
