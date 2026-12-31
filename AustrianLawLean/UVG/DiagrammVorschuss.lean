import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.UVG.Voraussetzungen
import AustrianLawLean.UVG.Hoehe
import AustrianLawLean.AussStrG.Rekurs

/-!
# Entscheidungsbaum Unterhaltsvorschuss (§§ 2 bis 8 und 18 UVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Unterhaltsvorschußgesetz 1985 (UVG, Gesetzesnummer `10002710`): § 2 (`NOR40047133`), § 3 (`NOR40108897`), § 4 (`NOR40108912`), § 5 (`NOR40047135`), § 6 (`NOR40108913`), § 7 (`NOR40108914`), § 8 (`NOR40108915`), § 9 (`NOR40108916`), § 15 (`NOR40047141`), § 18 (`NOR40108921`), § 21 (`NOR40108923`).

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Außerstreitgesetz (AußStrG, Gesetzesnummer `20003047`): § 46 (`NOR40124991`).

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Allgemeines Sozialversicherungsgesetz (ASVG, Gesetzesnummer `10008147`): § 293 (`NOR40270820`).

Sechs Bilder: (1, 2) Kommt der Vorschuss in Frage? (3, 4) Welcher Vorschussgrund? (5) Wie viel im Monat? (6) Ab wann und wie lange?

## Befunde

* **Ein frischer Beschluss geht vor (Bild 1):** Wurde in den letzten 14 Tagen ein Beschluss über den Vorschuss zugestellt (oder ist das unsicher), zeigt das Bild nur die Rekursfrist (§ 15 Abs 1 UVG, § 46 AußStrG). Ein älterer Beschluss gilt; das Bild prüft dann weiter.
* **Haft zuerst (Bild 3):** Der Grund des § 4 Z 3 braucht keinen Titel und wird vor dem Titel gefragt. Das Modell kann zugleich weitere Gründe bejahen; die Sätze sagen nur, dass der gezeigte Grund vorliegt.

## Annahmen

* Wie `UVG.Voraussetzungen` und `UVG.Hoehe` (Alter in Monaten, Volljährigkeit beendet den Vorschuss).
* Ein Titel und ein offenes Vaterschaftsverfahren (§ 4 Z 4) kommen nicht zusammen vor (Voraussetzung des Vergleichssatzes).
* Die Frage nach dem veralteten Titel (§ 4 Z 2) steht vor der Zahlung, weil der Grund nicht von der Zahlung abhängt; bei „ja“ zur vollen Zahlung bleibt es beim Kasten „derzeit kein Vorschuss“. Dass § 4 Z 1 (Exekution aussichtslos) auch bei voller Zahlung greifen könnte, sieht das Bild nicht vor.
* Die Exekution muss tauglich sein und auch den Antragsmonat erfassen (OGH RS0126246, RS0135229, nur Rechtssätze gelesen).

## Rechtsprechung

* OGH 10 Ob 47/26y (Volltext gelesen): Vorschuss nach § 4 Z 2 auch bei unbekanntem Aufenthalt; der Bund muss beweisen, dass der Elternteil offenbar nichts leisten kann; das Zumutbare zur Festsetzung (auch Ausforschung) ist vorher zu tun.
* OGH 10 Ob 42/22g (Volltext gelesen): In den ersten sechs Monaten einer Haft kann ein laufender Titelvorschuss weiterlaufen oder auf Haftvorschuss umgestellt werden (§ 7 Abs 2); die Umstellung wird neu geprüft.
* OGH 10 Ob 47/10z (Volltext gelesen, Teile zum Exekutionsantrag): Der Exekutionsantrag muss mit dem Vorschussantrag zusammenhängen; ist die Exekution aussichtslos, ist sie nicht nötig.

## Nicht modelliert

* Auslandsfälle des § 3 Z 2, die Wahl bei Haft im Einzelnen (§ 7 Abs 2), Mitteilungspflicht und Haftung (§§ 21, 22), Rückzahlung (§§ 26 bis 29), Einstellung (§ 20), Herabsetzung (§ 19).
* Anspruch von Unionsbürgern und anderen Ausländern nach Unionsrecht: das Bild sagt „offen“.

Mutation: siehe Bericht. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zu §§ 2 bis 8, 18 UVG | `uvg_anspruch_wie_modell`, `uvg_grund_wie_modell`, `uvg_betraege`, `uvg_verlinkt`

namespace AustrianLawLean.UVG.DiagrammVorschuss

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt tausender)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.UVG.Voraussetzungen
open AustrianLawLean.UVG.Hoehe

def lVo (n : Lean.Name) : String := docs `AustrianLawLean.UVG.Voraussetzungen (`AustrianLawLean.UVG.Voraussetzungen ++ n)
def lHo (n : Lean.Name) : String := docs `AustrianLawLean.UVG.Hoehe (`AustrianLawLean.UVG.Hoehe ++ n)
def lRe (n : Lean.Name) : String := docs `AustrianLawLean.AussStrG.Rekurs (`AustrianLawLean.AussStrG.Rekurs ++ n)

/-- Cent als Betrag mit zwei Nachkommastellen. -/
def euroGenau (c : Nat) : String := tausender (c / 100) ++ "," ++ (if c % 100 < 10 then "0" else "") ++ toString (c % 100) ++ " €"

def hoechst : String := euroGenau hoechstbetrag2026
def hoechst27 : String := euroGenau hoechstbetrag2027
/-- Staffelbetrag (§ 6 Abs 2) für 2027 in ganzen Euro. -/
def stufe27 (m : Nat) : String := tausender (staffelbetrag hoechstbetrag2027 m / 100) ++ " €"
/-- Staffelbetrag (§ 6 Abs 2) für 2026 in ganzen Euro, `m` Alter in Monaten. -/
def stufe (m : Nat) : String := tausender (staffelbetrag hoechstbetrag2026 m / 100) ++ " €"

/-! ## Erstes Bild: Kommt der Vorschuss in Frage? -/

structure LageU where
  beschluss : Wertung
  minderjaehrig : Wertung
  /-- Gemeinsamer Haushalt mit dem Elternteil, der zahlen muss? -/
  haushalt : Wertung
  fremd : Wertung
  inland : Wertung
  /-- Österreichisch, staatenlos, asylberechtigt oder subsidiär schutzberechtigt? -/
  staat : Wertung

inductive BlattU where
  | beschluss
  | gross
  | haushalt
  | fremd
  | ausland
  | staat
  | weiter1
  | weiter
  | offen
  deriving DecidableEq, Repr

def anspruchBaum : Baum LageU BlattU :=
  .fragen3 "beschl" "Beschluss zum Vorschuss\nin den letzten 14 Tagen\nzugestellt? (Ein älterer\ngilt; verlängern: Bild 6)" LageU.beschluss "NOR40047141" (lRe `rekursfristEnde46)
    (.blatt .beschluss)
    (.fragen2 "mj" "Ist das Kind noch\nnicht 18?" LageU.minderjaehrig "NOR40047133" (lVo `anspruchsberechtigt) .offen
      (.fragen2 "haus" "Lebt es im selben\nHaushalt wie der,\nder zahlen soll?" LageU.haushalt "NOR40047133" (lVo `haushalt_mit_schuldner_nie) .offen
        (.blatt .haushalt) (.blatt .weiter1))
      (.blatt .gross))
    (.blatt .beschluss)

def wohnBaum : Baum LageU BlattU :=
  .fragen2 "heim" "Lebt es durch Sozial-\nhilfe oder volle\nErziehung in Pflege\noder Heim?" LageU.fremd "NOR40047133" (lVo `fremdunterbringung_nie) .offen
    (.blatt .fremd)
    (.fragen2 "inl" "Lebt das Kind\ngewöhnlich in\nÖsterreich?" LageU.inland "NOR40047133" (lVo `anspruchsberechtigt) .offen
      (.fragen3 "st" "Österreichisch,\nstaatenlos oder Asyl/\nsubsidiärer Schutz?" LageU.staat "NOR40047133" (lVo `anspruchsberechtigt)
        (.blatt .weiter) (.blatt .staat) (.blatt .offen))
      (.blatt .ausland))

def BlattU.kasten : BlattU → Kasten
  | .beschluss => ⟨"u-beschl", "Frist läuft: Rekurs\nbinnen 14 Tagen ab\nZustellung. Sofort\nBeratung holen.", .ende, "NOR40124991", lRe `rekursfristEnde46⟩
  | .gross => ⟨"u-gross", "Vorschuss höchstens bis\nEnde des Monats, in dem\nes 18 wird. Unterhalt kann\nweiter zustehen, bis sich\ndas Kind selbst erhält.", .ende, "NOR40047133", lVo `anspruchsberechtigt⟩
  | .haushalt => ⟨"u-haus", "Solange es so ist,\nkein Vorschuss.\nÄndert es sich,\nsofort beantragen.", .ende, "NOR40047133", lVo `haushalt_mit_schuldner_nie⟩
  | .fremd => ⟨"u-fremd", "Solange es so ist,\nkein Vorschuss.", .ende, "NOR40047133", lVo `fremdunterbringung_nie⟩
  | .ausland => ⟨"u-ausl", "Offen: Ausnahme etwa\nbei Auslandsdienst.\nGericht oder Jugend-\nhilfe fragen.", .ende, "NOR40047133", lVo `anspruchsberechtigt⟩
  | .staat => ⟨"u-staat", "Offen: Für EU-Bürger\nund andere kann anderes\ngelten. Fragen und\nAntrag stellen.", .ende, "NOR40047133", lVo `anspruchsberechtigt⟩
  | .weiter1 => ⟨"u-weiter1", "Bis hier möglich.\nWeiter mit Bild 2.", .ende, "NOR40047133", lVo `anspruchsberechtigt⟩
  | .weiter => ⟨"u-weiter", "Grundsätzlich möglich.\nWeiter mit Bild 3.", .ende, "NOR40047133", lVo `anspruchsberechtigt⟩
  | .offen => ⟨"u-offen", "Offen: Jugendhilfe oder\nGericht fragen. Antrag\nstellen: gilt erst ab\nseinem Monat.", .ende, "NOR40108915", lHo `gewaehrungsmonate⟩

/-! ## Zweites Bild: der Vorschussgrund -/

inductive Exek where
  | beantragt
  | aussichtslos
  | keine
  deriving DecidableEq, Repr

structure LageG where
  haft : Wertung
  titel : Wertung
  zahltVoll : Wertung
  exek : Exek
  /-- Titel älter als drei Jahre und Erhöhung scheitert am Schuldner, der offenbar leisten könnte? -/
  erhoehung : Wertung
  /-- Abstammung in erster Instanz festgestellt und Unterhalt beantragt oder Vergleich? -/
  vaterschaft : Wertung
  /-- Ohne Titel: Lässt sich der Unterhalt wegen dieses Elternteils nicht festsetzen? -/
  festsetzung : Wertung
  /-- Ist offensichtlich, dass er nichts zahlen kann? -/
  unfaehig : Wertung

inductive BlattG where
  | mitTitel
  | haft
  | titel
  | aussichtslos
  | erhoehung
  | zahlt
  | exekution
  | vaterschaft
  | festsetzung
  | ohneTitel
  | unfaehig
  | offen
  deriving DecidableEq, Repr

def exekFrage : Frage LageG :=
  { id := "exek", text := "Exekution (Pfändung)\nfür diese Monate\nschon beantragt?", zahl := 3
    antwort := fun i => if i = 0 then "ja" else if i = 1 then "aussichtslos" else "nein"
    wert := fun l => match l.exek with | .beantragt => 0 | .aussichtslos => 1 | .keine => 2
    nor := "NOR40108897", url := lVo `Grund.gilt }

def grundBaum : Baum LageG BlattG :=
  .fragen2 "haft" "Zahlt er nicht, weil ihm\nauf Anordnung im Straf-\nverfahren über 1 Monat\nhier die Freiheit entzogen\nist (auch U-Haft)?" LageG.haft "NOR40108912" (lVo `haft_ohne_titel) .offen
    (.blatt .haft)
    (.fragen2 "titel" "Gibt es Urteil,\nBeschluss oder Vergleich\nzum Unterhalt, hier\nvollstreckbar?" LageG.titel "NOR40108897" (lVo `titel_gruende_brauchen_titel) .offen
      (.blatt .mitTitel)
      (.fragen2 "vat" "Vaterschaft in erster\nInstanz festgestellt,\nUnterhalt beantragt\noder Vergleich?" LageG.vaterschaft "NOR40108912" (lVo `Grund.gilt) .offen
        (.blatt .vaterschaft)
        (.fragen3 "fest" "Lässt sich der Unterhalt\nwegen dieses Elternteils\nnicht festsetzen (z. B.\nAufenthalt unbekannt)?" LageG.festsetzung "NOR40108912" (lVo `Grund.gilt)
          (.fragen3 "unf" "Ist offensichtlich, dass\ner nichts zahlen kann?" LageG.unfaehig "NOR40108912" (lVo `Grund.gilt)
            (.blatt .unfaehig) (.blatt .festsetzung) (.blatt .festsetzung))
          (.blatt .ohneTitel) (.blatt .offen))))

def titelBaum : Baum LageG BlattG :=
  .fragen3 "erh" "Titel über 3 Jahre alt,\nErhöhung scheitert am\nElternteil, obwohl er\nmehr zahlen könnte?" LageG.erhoehung "NOR40108912" (lVo `festsetzung_titelalter_grenze)
    (.blatt .erhoehung)
    (.fragen2 "voll" "Zahlt der Elternteil den\nlaufenden Unterhalt\nvollständig?" LageG.zahltVoll "NOR40108897" (lVo `Grund.gilt) .offen
      (.blatt .zahlt)
      (.frage exekFrage fun i =>
        match i with
        | ⟨0, _⟩ => .blatt .titel
        | ⟨1, _⟩ => .blatt .aussichtslos
        | ⟨_, _⟩ => .blatt .exekution))
    (.blatt .offen)

/-- Beide Bilder hintereinander. -/
def ergebnisG (l : LageG) : BlattG :=
  match auswerten l grundBaum with
  | .mitTitel => auswerten l titelBaum
  | b => b

def BlattG.kasten : BlattG → Kasten
  | .mitTitel => ⟨"g-titelweiter", "Weiter mit Bild 4\n(Titel vorhanden).", .ende, "NOR40108897", lVo `Grund.gilt⟩
  | .haft => ⟨"g-haft", "Möglich (Haft). Antrag\nbeim Gericht. Fester\nBetrag, Bild 5. Läuft\nschon ein Vorschuss,\nläuft er weiter.", .ende, "NOR40108914", lVo `haft_ohne_titel⟩
  | .titel => ⟨"g-titel", "Möglich. Antrag beim\nGericht, Titel und\nExekution nennen.\nBetrag: Bild 5.", .ende, "NOR40108897", lVo `Grund.gilt⟩
  | .aussichtslos => ⟨"g-auss", "Möglich ohne Exekution.\nAntrag beim Gericht,\nerklären, warum nichts\nzu holen ist.", .ende, "NOR40108912", lVo `Grund.gilt⟩
  | .erhoehung => ⟨"g-erh", "Möglich (Titel veraltet).\nFester Betrag, Bild 5.\nAntrag beim Gericht.", .ende, "NOR40108912", lVo `festsetzung_titelalter_grenze⟩
  | .zahlt => ⟨"g-zahlt", "Derzeit kein Vorschuss.\nWird nicht voll gezahlt:\nExekution, dann den\nVorschuss beantragen.", .ende, "NOR40108897", lVo `Grund.gilt⟩
  | .exekution => ⟨"g-exek", "Zuerst Exekution\nbeantragen (Gehalt,\nsonst Sachen; im Ausland\nVollstreckung dort).\nDann gleich den Vorschuss.", .ende, "NOR40108897", lVo `Grund.gilt⟩
  | .vaterschaft => ⟨"g-vat", "Möglich (Vaterschaft).\nHöchstens das Begehrte.\nAntrag beim Gericht.", .ende, "NOR40108912", lVo `Grund.gilt⟩
  | .festsetzung => ⟨"g-fest", "Möglich (ohne Titel).\nAntrag beim Gericht.\nDavor das Zumutbare tun:\nAufenthalt suchen lassen.\nFester Betrag, Bild 5.", .ende, "NOR40108912", lVo `Grund.gilt⟩
  | .unfaehig => ⟨"g-unf", "So kein Vorschuss: Er\nkann offenbar nichts\nzahlen. Gericht oder\nJugendhilfe fragen.", .ende, "NOR40108912", lVo `Grund.gilt⟩
  | .ohneTitel => ⟨"g-ohne", "Zuerst Unterhalt fest-\nsetzen lassen (Gericht\noder Jugendhilfe).\nDann der Vorschuss.", .ende, "NOR40108897", lVo `titel_gruende_brauchen_titel⟩
  | .offen => ⟨"g-offen", "Offen: Jugendhilfe oder\nGericht fragen. Antrag\ntrotzdem stellen.", .ende, "NOR40108915", lHo `gewaehrungsmonate⟩

/-! ## Drittes Bild: die Höhe -/

inductive Art where
  | titel
  | fest
  | vaterschaft
  | unklar
  deriving DecidableEq, Repr

structure LageH where
  art : Art

inductive BlattH where
  | titel
  | fest
  | vaterschaft
  | offen
  deriving DecidableEq, Repr

def artFrage : Frage LageH :=
  { id := "art", text := "Worauf stützt sich\nder Vorschuss?", zahl := 4
    antwort := fun i => if i = 0 then "Titel, auch ohne\nExekution" else if i = 1 then "Haft, Titel fehlt\noder veraltet" else if i = 2 then "Vaterschaft" else "weiß nicht"
    wert := fun l => match l.art with | .titel => 0 | .fest => 1 | .vaterschaft => 2 | .unklar => 3
    nor := "NOR40047135", url := lHo `vorschuss }

def hoeheBaum : Baum LageH BlattH :=
  .frage artFrage fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .titel
    | ⟨1, _⟩ => .blatt .fest
    | ⟨2, _⟩ => .blatt .vaterschaft
    | ⟨_, _⟩ => .blatt .offen

def BlattH.kasten : BlattH → Kasten
  | .titel => ⟨"h-titel", s!"Beantragter Betrag,\nhöchstens Titel und\n{hoechst} (2026),\n{hoechst27} (ab 2027).\nWeniger, wenn der\nTitel zu hoch ist.", .ende, "NOR40108914", lHo `titelvorschuss⟩
  | .fest => ⟨"h-fest", s!"Fest, im Monat\n(2026 / ab 2027):\nunter 6: {stufe 0} / {stufe27 0}\n6 bis 13: {stufe 72} / {stufe27 72}\nab 14: {stufe 168} / {stufe27 168}\nweniger bei Einkünften", .ende, "NOR40108913", lHo `staffelbetrag⟩
  | .vaterschaft => ⟨"h-vat", "Fest nach Alter,\nhöchstens das Begehrte\noder Vereinbarte. Endet\nmit dem Verfahren.", .ende, "NOR40108915", lHo `sondervorschuss⟩
  | .offen => ⟨"h-offen", s!"Offen: Gericht fragen.\nHöchstens {hoechst}\n(2026), {hoechst27}\n(ab 2027).", .ende, "NOR40108913", lHo `hoechstbetrag2026⟩

/-! ## Viertes Bild: Dauer und Verlängerung -/

structure LageD where
  laeuft : Wertung
  zuletzt : Wertung
  /-- Ist die Dreimonatsfrist nach dem letzten Zahlmonat noch offen? -/
  inFrist : Wertung

inductive BlattD where
  | neu
  | weiter
  | verlaengern
  | spaet
  | offen
  deriving DecidableEq, Repr

def dauerBaum : Baum LageD BlattD :=
  .fragen2 "lauf" "Gibt oder gab es schon\neinen Vorschuss?" LageD.laeuft "NOR40108915" (lHo `gewaehrungsmonate) .offen
    (.fragen2 "bald" "Läuft er bald aus\noder ist er schon\nzu Ende?" LageD.zuletzt "NOR40108921" (lHo `weitergewaehrung) .offen
      (.fragen3 "drei" "Höchstens 3 Monate\nseit Ende des letzten\nZahlmonats?" LageD.inFrist "NOR40108921" (lHo `weitergewaehrung)
        (.blatt .verlaengern) (.blatt .spaet) (.blatt .offen))
      (.blatt .weiter))
    (.blatt .neu)

def BlattD.kasten : BlattD → Kasten
  | .neu => ⟨"d-neu", "Ab dem Monat des\nAntrags, längstens\n5 Jahre, nie über den\nMonat des 18. Geburts-\ntags hinaus.", .ende, "NOR40108915", lHo `gewaehrungsmonate⟩
  | .weiter => ⟨"d-weiter", "Er läuft. Änderungen\n(Heim, Einzug beim\nElternteil) dem\nGericht melden.", .ende, "NOR40108923", lVo `bestehtWeiter⟩
  | .verlaengern => ⟨"d-verl", "Weitergewährung jetzt\nbeantragen: bis 5 weitere\nJahre. Nicht, wenn wohl\nvoll gezahlt wird oder\nVoraussetzungen fehlen.", .ende, "NOR40108921", lHo `weitergewaehrung⟩
  | .spaet => ⟨"d-spaet", "Verlängerung zu spät.\nNeuer Antrag: gilt ab\nseinem Monat.", .ende, "NOR40108915", lHo `gewaehrungsmonate⟩
  | .offen => ⟨"d-offen", "Offen: Sofort\nWeitergewährung\nbeantragen.", .ende, "NOR40108921", lHo `weitergewaehrung⟩

/-! ## Die Bilder -/

def anspruchDiagramm : Diagramm := zeichnen "Unterhaltsvorschuss: Kommt er in Frage?" BlattU.kasten anspruchBaum
def wohnDiagramm : Diagramm := zeichnen "Unterhaltsvorschuss: Wo lebt das Kind?" BlattU.kasten wohnBaum
def titelDiagramm : Diagramm := zeichnen "Grund bei vorhandenem Titel" BlattG.kasten titelBaum
def grundDiagramm : Diagramm := zeichnen "Welcher Grund für den Vorschuss?" BlattG.kasten grundBaum
def hoeheDiagramm : Diagramm := zeichnen "Wie viel im Monat?" BlattH.kasten hoeheBaum
def dauerDiagramm : Diagramm := zeichnen "Ab wann und wie lange?" BlattD.kasten dauerBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Lage des Modells zu den Antworten des zweiten Bildes (Haft zwei Monate, Titel 12 oder 37 Monate alt). -/
def modellLage (haft titel voll exekB exekA erh vat fest unf : Bool) : Lage :=
  { titelAlterMonate := if titel then some (if erh then 37 else 12) else none
    schuldnerZahltNichtGanz := !voll, exekutionBeantragt := exekB, exekutionAussichtslos := exekA
    festsetzungOderErhoehungGescheitert := (titel && erh) || (!titel && fest && !unf)
    haftMonate := if haft then 2 else 0, haftHindertZahlung := haft
    abstammungErsterInstanz := vat, festsetzungsantragEingebracht := vat }

def antwortG (haft titel voll exekB exekA erh vat fest unf : Bool) : LageG :=
  ⟨.ofBool haft, .ofBool titel, .ofBool voll, if exekB then .beantragt else if exekA then .aussichtslos else .keine,
    .ofBool erh, .ofBool vat, .ofBool fest, .ofBool unf⟩

/-- Passt der gezeigte Kasten zum Modell? Grundkästen: der Grund liegt vor; übrige: das Modell hat keinen Grund. -/
def passt (l : Lage) : BlattG → Bool
  | .mitTitel => false
  | .haft => Grund.haft.gilt l
  | .titel => Grund.titel.gilt l
  | .aussichtslos => Grund.aussichtslos.gilt l
  | .erhoehung => Grund.festsetzung.gilt l
  | .festsetzung => Grund.festsetzung.gilt l
  | .vaterschaft => Grund.abstammung.gilt l
  | .zahlt => (gruende l).isEmpty
  | .exekution => (gruende l).isEmpty
  | .ohneTitel => (gruende l).isEmpty
  | .unfaehig => (gruende l).isEmpty
  | .offen => false

/-- **Satz:** Bei klaren Antworten liegt genau der gezeigte Vorschussgrund im Modell vor, und ohne Grundkasten hat das Modell keinen Grund.
    Voraussetzung: bei voller Zahlung ist weder eine Exekution beantragt noch aussichtslos, eine aussichtslose Exekution schließt die beantragte aus, und
    ein Titel schließt das offene Vaterschaftsverfahren (§ 4 Z 4) aus. -/
theorem uvg_grund_wie_modell (haft titel voll exekB exekA erh vat fest unf : Bool) (h1 : voll = true → exekB = false ∧ exekA = false)
    (h2 : exekB = true → exekA = false) (h3 : titel = true → vat = false) :
    passt (modellLage haft titel voll exekB exekA erh vat fest unf) (ergebnisG (antwortG haft titel voll exekB exekA erh vat fest unf)) = true := by
  revert h1 h2 h3
  cases haft <;> cases titel <;> cases voll <;> cases exekB <;> cases exekA <;> cases erh <;> cases vat <;> cases fest <;> cases unf <;> decide

/-- **Satz:** Bei klaren Antworten (kein Beschluss) führt das erste Bild genau dann weiter, wenn das Modell das Kind anspruchsberechtigt nennt. -/
theorem uvg_anspruch_wie_modell (mj haus fremd inl st : Bool) :
    let a : LageU := ⟨.nein, .ofBool mj, .ofBool haus, .ofBool fremd, .ofBool inl, .ofBool st⟩
    (auswerten a anspruchBaum = .weiter1 ∧ auswerten a wohnBaum = .weiter) ↔
      anspruchsberechtigt { minderjaehrig := mj, aufenthaltInland := inl, staat := if st then .oesterreichisch else .sonstige
                            imHaushaltMitSchuldner := haus, fremduntergebracht := fremd } = true := by
  cases mj <;> cases haus <;> cases fremd <;> cases inl <;> cases st <;> decide

/-- **Satz:** Weiß man nicht, ob er offenbar nichts zahlen kann, führt das Bild zum Antrag; nur ein klares Ja führt weg. -/
theorem uvg_unfaehig_nur_klar (w : Wertung) :
    let l : LageG := ⟨.nein, .nein, .nein, .keine, .nein, .nein, .ja, w⟩
    auswerten l grundBaum = (if w = .ja then .unfaehig else .festsetzung) := by
  cases w <;> decide

/-- **Satz:** Ein in den letzten 14 Tagen zugestellter Beschluss, auch ein unsicherer, führt zum Fristkasten. -/
theorem uvg_beschluss_frist (l : LageU) (h : l.beschluss ≠ .nein) : auswerten l anspruchBaum = .beschluss := by
  obtain ⟨b, m, ha, f, i, st⟩ := l
  cases b <;> first | exact absurd rfl h | rfl

/-- **Satz:** Die Beträge in den Kästen sind die des Modells: Höchstbetrag 2026 und 2027 und die drei Stufen je Jahr. -/
theorem uvg_betraege :
    hoechst = "855,16 €" ∧ stufe 0 = "300 €" ∧ stufe 72 = "428 €" ∧ stufe 168 = "556 €" ∧
    hoechst27 = "883,38 €" ∧ stufe27 0 = "310 €" ∧ stufe27 72 = "442 €" ∧ stufe27 168 = "575 €" := by
  decide +kernel

/-- **Satz:** Die 14 Tage im ersten Bild sind die Rekursfrist des Modells (§ 46 Abs 1 AußStrG, letzter Tag nach § 23). -/
theorem uvg_rekurs (k : Grundlagen.Fristende.Fristkalender) (z : AustrianLawLean.AVG.Fristen.Tag) :
    AustrianLawLean.AussStrG.Rekurs.rekursfristEnde46 k z =
      AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020.letzterTag (fun a => AustrianLawLean.AussStrG.Fristen.tagesfrist23 k a 14) z := rfl

/-- **Satz:** Die Weitergewährung des Modells ist am letzten Tag der Dreimonatsfrist rechtzeitig, danach nicht (letzter Zahlmonat Jänner 2026). -/
theorem uvg_weiter_grenze :
    weitergewaehrung ⟨2026, 1, 1⟩ ⟨2026, 4, 30⟩ false false = some true ∧ weitergewaehrung ⟨2026, 1, 1⟩ ⟨2026, 5, 4⟩ false false = some false := by
  decide +kernel

theorem uvg_verlinkt : alleKnotenVerlinkt anspruchDiagramm = true ∧ alleKnotenVerlinkt wohnDiagramm = true ∧ alleKnotenVerlinkt titelDiagramm = true ∧ alleKnotenVerlinkt grundDiagramm = true ∧
    alleKnotenVerlinkt hoeheDiagramm = true ∧ alleKnotenVerlinkt dauerDiagramm = true := by decide +kernel

theorem uvg_wohlgeformt : anspruchDiagramm.Wohlgeformt ∧ wohnDiagramm.Wohlgeformt ∧ titelDiagramm.Wohlgeformt ∧ grundDiagramm.Wohlgeformt ∧ hoeheDiagramm.Wohlgeformt ∧ dauerDiagramm.Wohlgeformt := by
  decide +kernel

theorem uvg_offen_sichtbar : offeneGezeichnet BlattU.kasten [anspruchBaum, wohnBaum] = true ∧ offeneGezeichnet BlattG.kasten [grundBaum, titelBaum] = true ∧
    offeneGezeichnet BlattH.kasten [hoeheBaum] = true ∧ offeneGezeichnet BlattD.kasten [dauerBaum] = true := by decide +kernel

/-- **Satz:** Jedes Ergebnis ist in einem Bild erreichbar. -/
theorem uvg_jedes_blatt :
    (anspruchBaum.blaetter ++ wohnBaum.blaetter).eraseDups.length = 9 ∧ (grundBaum.blaetter ++ titelBaum.blaetter).eraseDups.length = 12 ∧
    hoeheBaum.blaetter.eraseDups.length = 4 ∧ dauerBaum.blaetter.eraseDups.length = 5 := by decide +kernel

end AustrianLawLean.UVG.DiagrammVorschuss
