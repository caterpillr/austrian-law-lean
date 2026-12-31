import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.Wiedereingliederung143d
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.AVRAG.Kuendigungsschutz15

/-!
# Entscheidungsbaum ‚Wiedereingliederungsteilzeit: Schrittweise zurück?‘

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 143d (`NOR40270810`); AVRAG
(`10008872`): § 13a (`NOR40268857`), § 15 (`NOR40260836`), § 11 Abs 4.

Drei Bilder: (1) geht es (§ 13a Abs 1 und 8 AVRAG), (2) verlängern und wieder einmal (§ 13a Abs 1 und 4 AVRAG, § 143d Abs 1 und 5 ASVG), (3) was
ist, wenn man früher zurück will, wieder krank wird oder gekündigt wird. Die Weichen kommen aus `ASVG.Wiedereingliederung143d` und
`AVRAG.Kuendigungsschutz15`.

## Befunde

* **Befund:** Ohne sechs Wochen ununterbrochene Arbeitsunfähigkeit, außerhalb von einem Viertel bis zur Hälfte oder ohne drei Monate Dauer des
  Arbeitsverhältnisses gibt es keine wirksame Vereinbarung (`wied_voraussetzungen_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Gefragt ist ein privates Arbeitsverhältnis. Die zwei Monate in befristeten Verträgen in Saisonbetrieben (§ 13a Abs 8 mit § 14c Abs 4 AVRAG) stehen nur
  im Kastentext; das Modell rechnet die drei Monate als Eingabe.

## Nicht modelliert

Die Einzelheiten des Wiedereingliederungsplans und der Beratung, die abweichende Verteilung der Arbeitszeit, Kollektivverträge, Teilzeit nach Landesrecht.

Mutation (30. Dezember 2026, `-j 1`, nach der Nacharbeit): 115 gültige Mutanten, 79 getötet, 36 überlebt. Die Überlebenden sind vertauschte Verweisziele, Kastentexte (kein Satz hält sie fest)
und Testdaten der Proben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wiedereingliederungsteilzeit als Entscheidungsbaum (§ 13a AVRAG, § 143d ASVG) | `wied_voraussetzungen_wie_modell`, `wied_ende_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammWiedereingliederung

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.Wiedereingliederung143d (vereinbarungWirksam antrittRechtzeitig ausgeschlossen anspruch sperreVorbei tagesbetrag beiErkrankung)
open AVRAG.Kuendigungsschutz15 (anfechtung15)

def lW (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Wiedereingliederung143d (`AustrianLawLean.ASVG.Wiedereingliederung143d ++ n)
def lK (n : Lean.Name) : String := docs `AustrianLawLean.AVRAG.Kuendigungsschutz15 (`AustrianLawLean.AVRAG.Kuendigungsschutz15 ++ n)

/-! ## Erstes Bild: Geht das? -/

structure LageG where
  /-- Mindestens sechs Wochen ununterbrochen arbeitsunfähig? -/
  sechsWochen : Wertung
  /-- Arbeitsverhältnis seit mindestens drei Monaten (im Saisonbetrieb zwei)? -/
  dauer : Wertung
  /-- Altersteilzeit, Teilpension nach dem AlVG, Rehabilitationsgeld oder Eigenpension (außer Teilpension nach APG)? -/
  gesperrt : Wertung
  /-- Ein Viertel bis die Hälfte weniger, mindestens zwölf Stunden und Entgelt über der Geringfügigkeitsgrenze? -/
  ausmass : Wertung
  /-- Antritt spätestens einen Monat nach dem Ende der Arbeitsunfähigkeit? -/
  antritt : Wertung
  /-- Stimmt der Arbeitgeber zu? -/
  zustimmung : Wertung

inductive BlattG where
  | nochNicht
  | zuKurz
  | gesperrt
  | ausmass
  | zuSpaet
  | keinAnspruch
  | vereinbaren
  | offen
  deriving DecidableEq, Repr

def gehtBaum : Baum LageG BlattG :=
  .fragen2 "au" "Waren Sie mindestens 6 Wochen ununterbrochen\nwegen Krankheit oder Unfall arbeitsunfähig?" LageG.sechsWochen "NOR40268857" (lW `vereinbarungWirksam) .offen
    (.fragen2 "dauer" "Dauert Ihr Arbeitsverhältnis seit 3 Monaten\nununterbrochen? (Befristet im Saisonbetrieb:\n2 Monate und früher 3 Monate dort)" LageG.dauer "NOR40268857" (lW `vereinbarungWirksam) .offen
      (.fragen2 "sperr" "Altersteilzeit, Teilpension nach dem AlVG,\nRehabilitationsgeld oder Eigenpension\n(außer Teilpension nach dem APG)?" LageG.gesperrt "NOR40270810" (lW `ausgeschlossen) .offen
        (.blatt .gesperrt)
        (.fragen2 "mass" "Wollen Sie ein Viertel bis die Hälfte weniger,\nmind. 12 Std./Woche und mehr als 551,10 €\nim Monat (2026, 2027)?" LageG.ausmass "NOR40268857" (lW `vereinbarungWirksam) .offen
          (.fragen2 "antritt" "Können Sie spätestens 1 Monat nach dem\nEnde der Arbeitsunfähigkeit beginnen?" LageG.antritt "NOR40268857" (lW `antrittRechtzeitig) .offen
            (.fragen3 "ag" "Ist der Arbeitgeber einverstanden?" LageG.zustimmung "NOR40268857" (lW `vereinbarungWirksam)
              (.blatt .vereinbaren) (.blatt .keinAnspruch) (.blatt .offen))
            (.blatt .zuSpaet))
          (.blatt .ausmass)))
      (.blatt .zuKurz))
    (.blatt .nochNicht)

def BlattG.kasten : BlattG → Kasten
  | .nochNicht => ⟨"g-noch", "Noch nicht: erst nach 6 Wochen ohne\nUnterbrechung. Dauert der Krankenstand\nan, dann wieder prüfen.", .ende, "NOR40268857", lW `vereinbarungWirksam⟩
  | .zuKurz => ⟨"g-kurz", "Erst, wenn die 3 Monate voll sind.\nDas kann auch während des Kranken-\nstands eintreten. Dann neu prüfen.", .ende, "NOR40268857", lW `vereinbarungWirksam⟩
  | .gesperrt => ⟨"g-sperr", "Nein: in Altersteilzeit oder AlVG-\nTeilpension keine Vereinbarung; mit\nReha-Geld oder Eigenpension kein\nGeld. Andere Teilzeit mit dem\nArbeitgeber vereinbaren.", .ende, "NOR40270810", lW `ausgeschlossen⟩
  | .ausmass => ⟨"g-mass", "So nicht: ein Viertel bis die Hälfte\nweniger, mindestens 12 Stunden und\nEntgelt über der Grenze. Ändern Sie\ndas Ausmaß und prüfen Sie erneut.", .ende, "NOR40268857", lW `vereinbarungWirksam⟩
  | .zuSpaet => ⟨"g-spaet", "Nicht mehr für diesen Krankenstand,\nnur nach einem neuen von 6 Wochen.\nAusnahme: Arbeitsunfähigkeit erst durch\nUrteil festgestellt (rückwirkend möglich).", .ende, "NOR40268857", lW `antrittRechtzeitig⟩
  | .keinAnspruch => ⟨"g-kein", "Kein Anspruch: beide müssen wollen.\nKündigung, weil Sie sie wollten oder\nablehnten: sofort zur Arbeiterkammer\n(Anfechtung).", .ende, "NOR40268857", lK `anfechtung15⟩
  | .vereinbaren => ⟨"g-ja", "Ja: schriftlich vereinbaren (1 bis 6\nMonate, Ausmaß, Lage), mit Bestätigung\nder Arbeitsfähigkeit, Plan und Beratung\n(fit2work). Antrag bei der Kasse; los\nerst am Tag nach der Zustellung der\nBewilligung. Entgelt anteilig; Abfertigung\nund Urlaubsersatz nach dem Entgelt\nvor Beginn.", .ende, "NOR40268857", lW `anspruch⟩
  | .offen => ⟨"g-offen", "Offen: Fragen Sie vor dem Ende des\nKrankenstands die Kasse, die Arbeiter-\nkammer oder fit2work.", .ende, "NOR40268857", lW `vereinbarungWirksam⟩

/-! ## Zweites Bild: Verlängern und noch einmal -/

structure LageV where
  /-- Läuft die Teilzeit noch? -/
  laeuft : Wertung
  /-- Wurde sie schon einmal verlängert oder zweimal geändert? -/
  verlaengert : Wertung
  /-- Ist es weiter arbeitsmedizinisch zweckmäßig? -/
  zweckmaessig : Wertung
  /-- Sind seit dem Ende der letzten Teilzeit mehr als 18 Monate vergangen? -/
  achtzehn : Wertung

inductive BlattV where
  | verlaengern
  | keineVerlaengerung
  | wiederMoeglich
  | sperre
  | offen
  deriving DecidableEq, Repr

def verlaengernBaum : Baum LageV BlattV :=
  .fragen2 "laeuft" "Läuft Ihre Wiedereingliederungsteilzeit noch?" LageV.laeuft "NOR40268857" (lW `anspruch) .offen
    (.fragen2 "schon" "Wurde sie schon einmal verlängert, oder\nschon zweimal geändert?" LageV.verlaengert "NOR40268857" (lW `anspruch) .offen
      (.blatt .keineVerlaengerung)
      (.fragen3 "zweck" "Ist sie arbeitsmedizinisch weiter zweckmäßig?" LageV.zweckmaessig "NOR40268857" (lW `anspruch)
        (.blatt .verlaengern) (.blatt .keineVerlaengerung) (.blatt .offen)))
    (.fragen2 "achtzehn" "Ist das Ende der letzten Teilzeit mehr als\n18 Monate her?" LageV.achtzehn "NOR40270810" (lW `sperreVorbei) .offen
      (.blatt .wiederMoeglich) (.blatt .sperre))

def BlattV.kasten : BlattV → Kasten
  | .verlaengern => ⟨"v-ja", "Ja: einmal um 1 bis 3\nMonate schriftlich\nvereinbaren; die Kasse\nbewilligt neu. Höchstens\n9 Monate. Vor dem Ende\nbeantragen.", .ende, "NOR40268857", lW `anspruch⟩
  | .keineVerlaengerung => ⟨"v-nein", "Keine Verlängerung\n(schon einmal verlängert,\nzweimal geändert oder\nnicht mehr zweckmäßig).\nDann alte Arbeitszeit;\nbei Krankheit melden.", .ende, "NOR40268857", lW `anspruch⟩
  | .wiederMoeglich => ⟨"v-wieder", "Sperre vorbei. Nötig sind\nwieder 6 Wochen Kranken-\nstand und die übrigen\nVoraussetzungen (Bild 1).", .ende, "NOR40270810", lW `sperreVorbei⟩
  | .sperre => ⟨"v-sperre", "Neues Geld erst 18 Monate\nnach dem Ende der letzten\nTeilzeit. Tag ausrechnen;\nbis dahin andere Teilzeit.", .ende, "NOR40270810", lW `sperreVorbei⟩
  | .offen => ⟨"v-offen", "Offen: Fragen Sie\nKasse und\nArbeiterkammer.", .ende, "NOR40270810", lW `anspruch⟩

/-! ## Drittes Bild: Ende vor der Zeit -/

inductive Ereignis where
  | frueher
  | krank
  | gekuendigt
  deriving DecidableEq, Repr

def Ereignis.stelle : Ereignis → Fin 3
  | .frueher => 0
  | .krank => 1
  | .gekuendigt => 2

structure LageE where
  was : Ereignis
  /-- Ist die Teilzeit nicht mehr zweckmäßig? -/
  nichtMehrZweckmaessig : Wertung
  /-- Werden noch mehr als 50 % des Entgelts weitergezahlt? -/
  mehrAlsHalb : Wertung

inductive BlattE where
  | zurueck
  | bleiben
  | wgeldWeiter
  | krankengeld
  | anfechten
  | offen
  deriving DecidableEq, Repr

abbrev ereignisFrage : Frage LageE :=
  { id := "was", text := "Was ist in der Teilzeit passiert?", zahl := 3,
    antwort := fun i => if i = 0 then "früher zurück" else if i = 1 then "wieder krank" else "gekündigt",
    wert := fun l => l.was.stelle, nor := "NOR40268857", url := lW `anspruch }

def endeBaum : Baum LageE BlattE :=
  .frage ereignisFrage fun (i : Fin 3) =>
    if i = 0 then
      .fragen3 "zw" "Ist die Teilzeit arbeitsmedizinisch nicht\nmehr zweckmäßig?" LageE.nichtMehrZweckmaessig "NOR40268857" (lW `anspruch)
        (.blatt .zurueck) (.blatt .bleiben) (.blatt .offen)
    else if i = 1 then
      .fragen3 "fz" "Zahlt der Arbeitgeber noch mehr als die\nHälfte des vollen Entgelts weiter?" LageE.mehrAlsHalb "NOR40270810" (lW `beiErkrankung)
        (.blatt .wgeldWeiter) (.blatt .krankengeld) (.blatt .offen)
    else .blatt .anfechten

def BlattE.kasten : BlattE → Kasten
  | .zurueck => ⟨"e-zurueck", "Schriftlich verlangen. Zurück\nfrühestens 3 Wochen danach. Das\nGeld endet mit der Teilzeit; Entgelt\nwird nicht zurückgefordert.", .ende, "NOR40268857", lW `anspruch⟩
  | .bleiben => ⟨"e-bleiben", "Kein Anspruch auf frühere Rückkehr;\nmit dem Arbeitgeber reden.\nÄnderungen höchstens zweimal.", .ende, "NOR40268857", lW `anspruch⟩
  | .wgeldWeiter => ⟨"e-weiter", "Sofort krankmelden. Das Wieder-\neingliederungsgeld läuft unverändert\nweiter.", .ende, "NOR40270810", lW `beiErkrankung⟩
  | .krankengeld => ⟨"e-kg", "Sofort krankmelden. Dann Wiederein-\ngliederungsgeld in Höhe des erhöhten\nKrankengeldes; es ruht in Höhe des\nweitergezahlten Entgelts.", .ende, "NOR40270810", lW `beiErkrankung⟩
  | .anfechten => ⟨"e-anf", "Wegen der Teilzeit, oder weil Sie sie\nwollten oder ablehnten, anfechtbar. Sofort zur\nArbeiterkammer, am sichersten binnen\n2 Wochen. Ersatz rechnet mit dem\nvollen Entgelt (§ 13a Abs 7).", .ende, "NOR40260836", lK `anfechtung15⟩
  | .offen => ⟨"e-offen", "Offen: Fragen Sie die Kasse und die\nArbeiterkammer.", .ende, "NOR40270810", lW `anspruch⟩

def gehtDiagramm : Diagramm :=
  zeichnen "Schrittweise zurück nach langer Krankheit?\nFür private Arbeitsverhältnisse.\nUnsicher? Kasse oder Arbeiterkammer fragen." BlattG.kasten gehtBaum

def verlaengernDiagramm : Diagramm :=
  zeichnen "Wiedereingliederungsteilzeit: verlängern\noder noch einmal?\nUnsicher? Die Kasse fragen." BlattV.kasten verlaengernBaum

def endeDiagramm : Diagramm :=
  zeichnen "Wiedereingliederungsteilzeit: früher zurück,\nwieder krank, gekündigt?" BlattE.kasten endeBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Zu den Weichen des ersten Bildes: 41 Tage, 24,9 und 50,1 % oder keine drei Monate sind keine wirksame Vereinbarung; Rehabilitationsgeld und Eigenpension
    schließen das Geld aus; der Antritt nach einem Monat ist zu spät. Jede Weiche führt in den passenden Kasten. -/
theorem wied_voraussetzungen_wie_modell :
    vereinbarungWirksam ⟨42, 250, true, .ja⟩ = .ja ∧ vereinbarungWirksam ⟨41, 250, true, .ja⟩ = .nein ∧ vereinbarungWirksam ⟨42, 249, true, .ja⟩ = .nein ∧
    vereinbarungWirksam ⟨42, 501, true, .ja⟩ = .nein ∧ vereinbarungWirksam ⟨42, 500, false, .ja⟩ = .nein ∧
    ausgeschlossen ⟨2027, 1, 4⟩ true false false = true ∧ ausgeschlossen ⟨2027, 1, 4⟩ false true true = false ∧
    antrittRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 5, 1⟩ = .ja ∧ antrittRechtzeitig ⟨2026, 4, 1⟩ ⟨2026, 5, 5⟩ = .nein ∧
    auswerten ⟨.ja, .ja, .nein, .ja, .ja, .ja⟩ gehtBaum = .vereinbaren ∧ auswerten ⟨.nein, .ja, .nein, .ja, .ja, .ja⟩ gehtBaum = .nochNicht ∧
    auswerten ⟨.ja, .nein, .nein, .ja, .ja, .ja⟩ gehtBaum = .zuKurz ∧ auswerten ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ gehtBaum = .gesperrt ∧
    auswerten ⟨.ja, .ja, .nein, .nein, .ja, .ja⟩ gehtBaum = .ausmass ∧ auswerten ⟨.ja, .ja, .nein, .ja, .nein, .ja⟩ gehtBaum = .zuSpaet ∧
    auswerten ⟨.ja, .ja, .nein, .ja, .ja, .nein⟩ gehtBaum = .keinAnspruch := by
  decide +kernel

/-- **Satz:** Die Sperre von 18 Monaten zählt ab dem Ende der Teilzeit. -/
theorem wied_verlaengern_wie_modell :
    sperreVorbei ⟨2026, 3, 31⟩ ⟨2027, 9, 30⟩ = false ∧ sperreVorbei ⟨2026, 3, 31⟩ ⟨2027, 10, 1⟩ = true ∧
    auswerten ⟨.ja, .nein, .ja, .nein⟩ verlaengernBaum = .verlaengern ∧ auswerten ⟨.ja, .ja, .ja, .nein⟩ verlaengernBaum = .keineVerlaengerung ∧
    auswerten ⟨.ja, .nein, .nein, .nein⟩ verlaengernBaum = .keineVerlaengerung ∧ auswerten ⟨.nein, .nein, .nein, .ja⟩ verlaengernBaum = .wiederMoeglich ∧
    auswerten ⟨.nein, .nein, .nein, .nein⟩ verlaengernBaum = .sperre := by
  decide +kernel

/-- **Satz:** Bei Krankheit bleibt die Höhe bei mehr als 50 % Fortzahlung, sonst erhöhtes Krankengeld abzüglich der Fortzahlung; eine Kündigung wegen
    der Teilzeit ist anfechtbar. -/
theorem wied_ende_wie_modell :
    beiErkrankung 3000 6000 51 4000 = 3000 ∧ beiErkrankung 3000 6000 50 4000 = 2000 ∧
    anfechtung15 .andereMassnahme11bis14 .ja .nein = .ja ∧ anfechtung15 .ablehnungWiedereingliederung .ja .nein = .ja ∧
    auswerten ⟨.frueher, .ja, .nein⟩ endeBaum = .zurueck ∧ auswerten ⟨.frueher, .nein, .nein⟩ endeBaum = .bleiben ∧
    auswerten ⟨.krank, .nein, .ja⟩ endeBaum = .wgeldWeiter ∧ auswerten ⟨.krank, .nein, .nein⟩ endeBaum = .krankengeld ∧
    auswerten ⟨.gekuendigt, .nein, .nein⟩ endeBaum = .anfechten := by
  decide +kernel

theorem wied_offen_sichtbar : offeneGezeichnet BlattG.kasten [gehtBaum] = true ∧ offeneGezeichnet BlattV.kasten [verlaengernBaum] = true ∧ offeneGezeichnet BlattE.kasten [endeBaum] = true := by decide +kernel

theorem wied_verlinkt : alleKnotenVerlinkt gehtDiagramm = true ∧ alleKnotenVerlinkt verlaengernDiagramm = true ∧ alleKnotenVerlinkt endeDiagramm = true := by decide +kernel

theorem wied_wohlgeformt : gehtDiagramm.Wohlgeformt ∧ verlaengernDiagramm.Wohlgeformt ∧ endeDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem wied_pfeile_eindeutig :
    (gehtDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (verlaengernDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (endeDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]

def probenG : List LageG := werte.flatMap fun w =>
  [⟨w, .ja, .nein, .ja, .ja, .ja⟩, ⟨.ja, w, .nein, .ja, .ja, .ja⟩, ⟨.ja, .ja, w, .ja, .ja, .ja⟩, ⟨.ja, .ja, .nein, w, .ja, .ja⟩, ⟨.ja, .ja, .nein, .ja, w, .ja⟩, ⟨.ja, .ja, .nein, .ja, .ja, w⟩]

def probenV : List LageV := werte.flatMap fun w =>
  [⟨w, .nein, .ja, .ja⟩, ⟨.ja, w, .ja, .nein⟩, ⟨.ja, .nein, w, .nein⟩, ⟨.nein, .nein, .nein, w⟩]

def probenE : List LageE := [Ereignis.frueher, .krank, .gekuendigt].flatMap fun e => werte.map fun w => ⟨e, w, w⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem wied_proben :
    (probenG.map fun l => auswerten l gehtBaum) = [.vereinbaren, .vereinbaren, .gesperrt, .vereinbaren, .vereinbaren, .vereinbaren, .nochNicht, .zuKurz, .vereinbaren, .ausmass, .zuSpaet, .keinAnspruch, .offen, .offen, .offen, .offen, .offen, .offen] ∧
    (probenV.map fun l => auswerten l verlaengernBaum) = [.verlaengern, .keineVerlaengerung, .verlaengern, .wiederMoeglich, .wiederMoeglich, .verlaengern, .keineVerlaengerung, .sperre, .offen, .offen, .offen, .offen] ∧
    (probenE.map fun l => auswerten l endeBaum) = [.zurueck, .bleiben, .offen, .wgeldWeiter, .krankengeld, .offen, .anfechten, .anfechten, .anfechten] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem wied_kanten :
    (gehtDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["au|ja|dauer", "dauer|ja|sperr", "sperr|ja|g-sperr", "sperr|nein|mass", "mass|ja|antritt", "antritt|ja|ag", "ag|ja|g-ja", "ag|nein|g-kein", "ag|unklar|g-offen", "antritt|nein|g-spaet", "mass|nein|g-mass", "dauer|nein|g-kurz", "au|nein|g-noch"] ∧
    (verlaengernDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["laeuft|ja|schon", "schon|ja|v-nein", "schon|nein|zweck", "zweck|ja|v-ja", "zweck|nein|v-nein", "zweck|unklar|v-offen", "laeuft|nein|achtzehn", "achtzehn|ja|v-wieder", "achtzehn|nein|v-sperre"] ∧
    (endeDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["was|früher zurück|zw", "zw|ja|e-zurueck", "zw|nein|e-bleiben", "zw|unklar|e-offen", "was|wieder krank|fz", "fz|ja|e-weiter", "fz|nein|e-kg", "fz|unklar|e-offen", "was|gekündigt|e-anf"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammWiedereingliederung
