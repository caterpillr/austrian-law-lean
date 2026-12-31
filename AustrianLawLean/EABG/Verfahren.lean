import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Erneuerbaren-Ausbau-Beschleunigungsgesetz: welches Verfahren braucht eine kleine Anlage?

Fassung: RIS, Fassung ab 1. Jänner 2027, CC BY 4.0, Erneuerbaren-Ausbau-Beschleunigungsgesetz (EABG, BGBl. I Nr. 47/2026,
Gesetzesnummer `20013209`): § 2 (`NOR40278860`), § 5 (`NOR40278863`), § 13 (`NOR40278871`), § 14 (`NOR40278872`),
§ 62 (`NOR40278932`), § 63 (`NOR40278922`), Anl. 1 (`NOR40278923`). Die Spalten des Anhangs 1 wurden an der Tabelle
im Dokument abgelesen.

Ohne Landesbezug: Das Modul gilt für alle neun Länder. Das Landesrecht geht nur als Eingabe `sonstiges` ein.

§ 13 Abs 1: „Die Errichtung, der Betrieb und die Änderung von Energieanlagen, die nicht den Abs. 2 bis 4 zugeordnet sind,
sowie in jedem Fall bei Energieanlagen mit wesentlichen Auswirkungen gemäß § 5 Z 9, bedürfen der Genehmigung der Behörde.
Das Verfahren für diese Energieanlagen ist im ordentlichen Verfahren zu führen.“

§ 13 Abs 4: „Anlagen, die in Anhang 1 Spalte 3 angeführt sind sowie die Änderungen dieser Anlagen unterliegen keiner
Genehmigungs- oder Anzeigepflicht. Dies gilt auch dann, wenn die mitanzuwendenden bundes- oder landesrechtlichen
Verwaltungsvorschriften eine Genehmigungs-, Anzeige- oder Meldepflicht vorsehen.“

§ 13 Abs 6 Satz 2: „Energieanlagen, welche durch keine mitanzuwendende Verwaltungsvorschrift einer Genehmigungs- oder
Anzeigepflicht unterworfen werden, sind von der Genehmigungs- und Anzeigepflicht nach Maßgabe dieses Bundesgesetzes
befreit; dies gilt auch dann, wenn der Anhang 1 eine gegenteilige Anordnung trifft.“

§ 13 Abs 7: „Sofern eine mitanzuwendende Verwaltungsvorschrift für eine Energieanlage ein vereinfachtes Verfahren oder
Anzeigeverfahren vorsieht, ist das vereinfachte Verfahren oder Anzeigeverfahren nach diesem Bundesgesetz anzuwenden,
sofern dadurch die Anzahl der Parteien nicht erweitert wird; dies gilt auch dann, wenn der Anhang 1 eine gegenteilige
Anordnung trifft.“

§ 14 Abs 2 Satz 1: „Energieanlagen, die den Vorgaben des Abs. 1 nicht oder nur teilweise entsprechen, sind im Verfahren
gemäß § 13 Abs. 3 durch den Betreiber der Behörde anzuzeigen.“

§ 63 Abs 1: „Die Bestimmungen dieses Bundesgesetzes sind nicht auf Energieanlagen anzuwenden, für die zumindest ein nach
den Verwaltungsvorschriften erforderliches Genehmigungsverfahren oder ein Vorverfahren gemäß § 4 UVP-G 2000 oder ein
Vorantragsabschnitt gemäß § 31 UVP-G 2000 vor dem 1. Jänner 2027 eingeleitet wurde. […] Bereits genehmigte, angezeigte
oder gemeldete Energieanlagen bedürfen keiner zusätzlichen Genehmigung oder Anzeige nach Maßgabe dieses
Bundesgesetzes.“

## Rechtsprechung

Nicht abgefragt: Das Gesetz gilt erst ab 1. Jänner 2027.

## Spannungen

**Offene Lesarten.** § 13 Abs 1 verlangt bei wesentlichen Auswirkungen ‚in jedem Fall‘ eine Genehmigung, § 13 Abs 6
Satz 2 befreit Anlagen, die keine andere Vorschrift bewilligungs- oder anzeigepflichtig macht. Welche Regel vorgeht,
sagt der Text nicht: das Ergebnis ist offen. Ob eine bloße Mitteilung nach einer Bauordnung eine ‚Anzeigepflicht‘ im
Sinn von Abs 6 und 7 ist, sagt er auch nicht (§ 13 Abs 4 nennt die ‚Meldepflicht‘ eigens): dafür ist `sonstiges`
`ungeklaert`. Passt eine Anlage in mehrere Spalten, gilt hier das leichteste Verfahren (Anhang 1 ist gestuft).

## Befunde

* **Hausdach (`dachanlage_frei`):** Eine Solaranlage auf oder an einem Gebäude, das nicht hauptsächlich der Erzeugung
  dient und nicht unter Denkmalschutz steht, ist außerhalb einer Flugplatz-Sicherheitszone (oder bis 100 m² Projektfläche)
  frei, ohne wesentliche Auswirkungen und bei eingehaltenen Vorgaben des § 14 Abs 1, auch wenn das Landesrecht eine
  Anzeige oder Meldung verlangt.
* **Luftwärmepumpe (`luftwaermepumpe_leise_frei`):** Hält sie 40 dB am Tag und 33 dB in der Nacht an der
  Grundstücksgrenze und am geschützten Fenster der Nachbarn ein, ist sie ebenso frei.
* **Erdwärme (`waermepumpen_erdreich`):** Flachkollektor und Erdsonde (bis 300 m, nicht in gespanntem Grundwasser) sind
  außerhalb der wasserrechtlich besonders geschützten Gebiete, der Siedlungen ohne zentrale Trinkwasserversorgung und der
  Schutzgebiete A bis C frei; sonst gilt das vereinfachte Verfahren oder, wo das Wasserrecht nur eine Anzeige verlangt,
  die Anzeige (§ 13 Abs 7).
* **Ohne Vorgaben des § 14 (`frei_ohne_vorgaben_anzeige`):** Fehlen Sicherheit, Stand der Technik oder der
  Gewerbeberechtigte, ist auch eine freigestellte Anlage anzuzeigen, außer sie ist schon nach Abs 6 frei.
* **Altfälle (`altes_recht_vor_2027`, `bereits_erfasst_frei`):** Was vor 2027 eingeleitet wurde, läuft nach altem Recht;
  schon genehmigte, angezeigte oder gemeldete Anlagen brauchen nichts Zusätzliches.

## Annahmen

* Eine neue Anlage, die kein UVP-Verfahren braucht (§ 2 Abs 1) und nicht in Beschleunigungsgebieten steht.
* `flaecheQm` ist die Projektfläche nach § 5 Z 23 (mit 1 m Umrandung) samt allen Anlagenteilen in zusammenhängender
  Bauweise (§ 5 Z 35).
* `beginn` ist der Tag, an dem das erforderliche Genehmigungsverfahren eingeleitet wird, ohne ein solches der Tag, an dem
  die Anlage errichtet wird.

## Nicht modelliert

* Änderungen, Repowering (Anhang 1 Z 10, Z 18), Wind, Wasser, Biomasse, Leitungen und Tiefen-Geothermie.
* §§ 2 Abs 2, 3 (Planung, Donaukraftwerke), 13 Abs 3 Z 1 bis 8 und 10, Abs 5 und 8; § 14 Abs 3; § 63 Abs 2.
* Die materiellen Vorschriften des Landesrechts (Abstände, Bautechnik, Widmung): § 13 Abs 4 nennt nur die Pflichten
  zur Genehmigung, Anzeige und Meldung.
* @nicht-modelliert 20013209/p2/abs1/satz1: Anwendungsbereich, Tatsachenfrage (Annahme: die Anlage fällt darunter).
* @nicht-modelliert 20013209/p2/abs1/satz2: UVP-pflichtige Vorhaben sind ausgenommen (Annahme).
* @nicht-modelliert 20013209/p2/abs1/satz3: Verfahrensregeln für UVP-Vorhaben.
* @nicht-modelliert 20013209/p2/abs2: Planung und Zonierung.
* @nicht-modelliert 20013209/p2/abs3: Wasserkraft an der Donau.
* @nicht-modelliert 20013209/p5: Begriffsbestimmungen; als Eingaben (Grünland, Projektfläche, zusammenhängende Bauweise,
  wesentliche Auswirkungen) oder hier nicht gebraucht.
* @nicht-modelliert 20013209/p13/abs3/z1: Änderungen.
* @nicht-modelliert 20013209/p13/abs3/z2: Änderungen.
* @nicht-modelliert 20013209/p13/abs3/z3: Ersatz von Geräten.
* @nicht-modelliert 20013209/p13/abs3/z4: Repowering.
* @nicht-modelliert 20013209/p13/abs3/z5: Unterbrechung des Betriebs.
* @nicht-modelliert 20013209/p13/abs3/z6: Einschränkung der Kapazität.
* @nicht-modelliert 20013209/p13/abs3/z7: Auflassung.
* @nicht-modelliert 20013209/p13/abs3/z8: Änderungen.
* @nicht-modelliert 20013209/p13/abs3/z10: Vorarbeiten.
* @nicht-modelliert 20013209/p13/abs5: Zusammenrechnung bei Erweiterungen.
* @nicht-modelliert 20013209/p13/abs6/satz1: Folge für das materielle Recht im Verfahren.
* @nicht-modelliert 20013209/p13/abs8: freiwillige Genehmigung.
* @nicht-modelliert 20013209/p14/abs2/satz2: Folgen des Betriebs ohne Anzeige (§ 31).
* @nicht-modelliert 20013209/p14/abs3: Änderungen freigestellter Anlagen.
* @nicht-modelliert 20013209/p62/abs1: Verfassungsbestimmung und § 6 Abs 3.
* @nicht-modelliert 20013209/p62/abs2/satz1: die §§ 2 bis 5 gelten schon ab der Kundmachung; das Verfahren beginnt 2027.
* @nicht-modelliert 20013209/p62/abs3: Grundsatzbestimmungen für die Länder.
* @nicht-modelliert 20013209/p63/abs1/satz2: UVP-Vorhaben.
* @nicht-modelliert 20013209/p63/abs1/satz4: Änderungen ab 2027.
* @nicht-modelliert 20013209/p63/abs2: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14, 63, Anhang 1 EABG | `dachanlage_frei`, `waermepumpen_erdreich`, `luftwaermepumpe_leise_frei`, `frei_ohne_vorgaben_anzeige`, `altes_recht_vor_2027`

set_option autoImplicit false

namespace AustrianLawLean.EABG.Verfahren

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Die kleinen Anlagenarten dieses Moduls. -/
inductive Art
  /-- Solarenergieanlage auf oder an einem Gebäude oder einer baulichen Anlage. -/
  | solarGebaeude
  /-- Freistehende Solarenergieanlage (auch Agri-Anlage). -/
  | solarFreiflaeche
  /-- Luftwärmepumpe. -/
  | luftwaermepumpe
  /-- Wasser/Wasser-Wärmepumpe (Z 13 lit a). -/
  | wasserWaermepumpe
  /-- Flachkollektor-Wärmepumpe (Z 14). -/
  | flachkollektor
  /-- Wärmepumpe mit Erdsonden (Z 15). -/
  | erdsonde
  /-- Elektrischer Batteriespeicher in einem Gebäude oder einer baulichen Anlage. -/
  | batterieImGebaeude
  deriving DecidableEq, Repr

/-- Was die anderen Vorschriften (Bauordnung, Elektrizitäts-, Gewerbe-, Naturschutzrecht) für die Anlage verlangen
    (§ 13 Abs 6 und 7). -/
inductive SonstigesRecht
  /-- Keine Vorschrift verlangt Genehmigung oder Anzeige. -/
  | keinVerfahren
  /-- Eine Vorschrift sieht ein Anzeigeverfahren vor, das die Zahl der Parteien nicht erweitert. -/
  | anzeigeverfahren
  /-- Eine Vorschrift sieht ein vereinfachtes Verfahren vor, das die Zahl der Parteien nicht erweitert. -/
  | vereinfachtesVerfahren
  /-- Eine Vorschrift verlangt eine volle Bewilligung. -/
  | bewilligung
  /-- Nicht geklärt (etwa: ob eine bloße Mitteilung eine Anzeigepflicht ist). -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- Was das EABG verlangt. -/
inductive Ergebnis
  /-- Keine Genehmigung und keine Anzeige (§ 13 Abs 4 oder Abs 6). -/
  | frei
  /-- Anzeigeverfahren. -/
  | anzeige
  /-- Vereinfachtes Verfahren. -/
  | vereinfacht
  /-- Ordentliches Verfahren. -/
  | ordentlich
  /-- Aus dem Text nicht zu entscheiden oder eine nötige Wertung ist nicht getroffen. -/
  | offen
  /-- Das EABG ist nicht anzuwenden (§ 63 Abs 1): vor 2027 eingeleitet. -/
  | altesRecht
  deriving DecidableEq, Repr

/-- Die Anlage. Flächen in Quadratmetern, Speicher in Kilowattstunden. -/
structure Anlage where
  art : Art
  /-- Projektfläche (§ 5 Z 23) in m². -/
  flaecheQm : Nat
  /-- Speicherkapazität in kWh (nur Batterie). -/
  kwh : Nat
  /-- Der Hauptzweck des Gebäudes ist die Erzeugung (Solar) oder die Speicherung (Batterie) von Energie. -/
  hauptzweck : Bool
  /-- Gebäude unter Denkmalschutz (§§ 2, 2a, 3 DMSG). -/
  denkmalschutz : Bool
  /-- Innerhalb oder unterhalb einer Sicherheitszone eines Flugplatzes (§ 87 LFG). -/
  sicherheitszone : Bool
  /-- Schutzwürdiges Gebiet der Kategorie A, B oder C (Anhang 5). -/
  schutzgebietAC : Bool
  /-- Schutzwürdiges Gebiet der Kategorie E. -/
  schutzgebietE : Bool
  /-- Grünland (§ 5 Z 16). -/
  gruenland : Bool
  /-- Agri-Solarenergieanlage (§ 5 Z 1) auf landwirtschaftlich genutzter Fläche. -/
  agri : Bool
  /-- Errichtung widmungskonform (Z 8 lit c). -/
  widmungskonform : Bool
  /-- Errichtet und betrieben vom Straßenerhalter oder Schienennetzbetreiber nahe einer Verkehrsfläche (Z 9 lit a). -/
  strassenerhalter : Bool
  /-- Auf Altlast, Deponie, Bergbaugebiet oder militärischer Fläche ohne Übungsgelände (Z 11). -/
  sonderstandort : Bool
  /-- Schall höchstens 40 dB tags und 33 dB nachts an der Grundstücksgrenze und am geschützten Fenster (Z 13 lit b). -/
  schallEingehalten : Bool
  /-- Wasserrechtlich besonders geschütztes Gebiet (§ 31c Abs 5 lit a WRG; Flachkollektor und Erdsonde). -/
  wasserGeschuetzt : Bool
  /-- Geschlossenes Siedlungsgebiet ohne zentrale Trinkwasserversorgung (§ 31c Abs 5 lit a WRG). -/
  siedlungOhneTrinkwasser : Bool
  /-- Gebiet mit gespanntem oder artesisch gespanntem Grundwasser (nur Erdsonde). -/
  gespanntesGrundwasser : Bool
  /-- Tiefe der Erdsonden in Metern. -/
  sondenTiefeM : Nat
  /-- Batterie in einem gesonderten Brandabschnitt. -/
  brandabschnitt : Bool
  /-- Gebäude mindestens 4 m vom nächsten Gebäude entfernt und ausschließlich Stromspeicher (Z 17). -/
  speicherbauMitAbstand : Bool
  /-- Erhebliche nachteilige Auswirkungen auf Menschen oder Umwelt möglich (§ 5 Z 9). -/
  wesentlich : Wertung
  /-- Sicherheit, Stand der Technik und, wo nötig, Gewerbeberechtigter (§ 14 Abs 1). -/
  vorgaben14 : Wertung
  sonstiges : SonstigesRecht
  /-- Schon genehmigt, angezeigt oder gemeldet (§ 63 Abs 1). -/
  bereitsErfasst : Bool
  /-- Verfahrensbeginn, ohne Verfahren der Tag der Errichtung. -/
  beginn : Datum

/-- Ab diesem Tag gilt das Verfahren (§ 62 Abs 2). -/
def inkrafttreten : Datum := ⟨2027, 1, 1⟩

/-- Fällt die Anlage unter eine Zeile der Freistellung (Spalte 3)?
    @key 20013209/anl1/t1/satz10 -/
def spalte3 (a : Anlage) : Bool :=
  match a.art with
  | .solarGebaeude =>
      !a.hauptzweck && !a.denkmalschutz && !(a.sicherheitszone && decide (100 < a.flaecheQm))
  | .solarFreiflaeche =>
      (a.agri && a.widmungskonform && decide (a.flaecheQm ≤ 5000) && !a.schutzgebietAC &&
          !(a.sicherheitszone && decide (100 < a.flaecheQm))) ||
      (decide (a.flaecheQm ≤ 5000) && !a.schutzgebietAC &&
          !(a.sicherheitszone && decide (100 < a.flaecheQm)) && !a.gruenland)
  | .luftwaermepumpe => a.schallEingehalten
  | .wasserWaermepumpe => false
  | .flachkollektor => !a.wasserGeschuetzt && !a.siedlungOhneTrinkwasser && !a.schutzgebietAC
  | .erdsonde =>
      !a.wasserGeschuetzt && !a.siedlungOhneTrinkwasser && !a.gespanntesGrundwasser &&
        decide (a.sondenTiefeM ≤ 300) && !a.schutzgebietAC
  | .batterieImGebaeude =>
      (decide (a.kwh ≤ 20) && !a.hauptzweck) ||
      (decide (a.kwh ≤ 1000) && a.speicherbauMitAbstand && !a.gruenland && !a.schutzgebietAC)

/-- Fällt die Anlage unter eine Zeile des Anzeigeverfahrens (Spalte 2)?
    @key 20013209/anl1/t1/satz3 -/
def spalte2 (a : Anlage) : Bool :=
  match a.art with
  | .solarGebaeude => !a.hauptzweck && (a.denkmalschutz || (a.sicherheitszone && decide (100 < a.flaecheQm)))
  | .solarFreiflaeche =>
      (a.gruenland && decide (a.flaecheQm ≤ 5000) && !a.schutzgebietAC && !a.schutzgebietE) ||
      (a.agri && decide (a.flaecheQm ≤ 10000) && !a.schutzgebietAC) ||
      (a.strassenerhalter && !a.schutzgebietAC) ||
      a.sonderstandort
  | .luftwaermepumpe => false
  | .wasserWaermepumpe => false
  | .flachkollektor => false
  | .erdsonde => false
  | .batterieImGebaeude =>
      (decide (a.kwh ≤ 100) && a.brandabschnitt && !a.hauptzweck) ||
      (decide (a.kwh ≤ 4000) && a.speicherbauMitAbstand && !a.gruenland && !a.schutzgebietAC)

/-- Fällt die Anlage unter eine Zeile des vereinfachten Verfahrens (Spalte 1)?
    @key 20013209/anl1/t1/satz2 -/
def spalte1 (a : Anlage) : Bool :=
  match a.art with
  | .solarGebaeude => false
  | .solarFreiflaeche =>
      (a.gruenland && decide (a.flaecheQm ≤ 10000) && !a.schutzgebietAC && !a.schutzgebietE) ||
      (a.agri && decide (a.flaecheQm ≤ 20000) && !a.schutzgebietAC)
  | .luftwaermepumpe => false
  | .wasserWaermepumpe => !a.schutzgebietAC
  | .flachkollektor => !a.schutzgebietAC
  | .erdsonde => !a.schutzgebietAC
  | .batterieImGebaeude =>
      (decide (a.kwh ≤ 250) && a.brandabschnitt && !a.hauptzweck) ||
      (decide (a.kwh ≤ 5000) && a.speicherbauMitAbstand && !a.gruenland && !a.schutzgebietAC)

/-- Die Zuordnung nach Anhang 1 allein: das leichteste passende Verfahren, sonst das ordentliche.
    @key 20013209/anl1/t1/satz1
    @key 20013209/anl1/t1/satz6
    @key 20013209/anl1/t1/satz8
    @nicht-modelliert 20013209/anl1/t1/satz4: Anlagenbegriff bei vereinfachtem Verfahren und Anzeige, keine Zuordnung.
    @nicht-modelliert 20013209/anl1/t1/satz7: verbundene Tätigkeiten, Tatsachenfrage.
    @nicht-modelliert 20013209/anl1/t1/satz9: verbundene Tätigkeiten bei freigestellten Anlagen, Tatsachenfrage.
    @nicht-modelliert 20013209/anl1/t1/satz11: Biomasse (Z 21) ist keine der modellierten Arten.
    @nicht-modelliert 20013209/anl1/t1/satz12: Tiefen-Geothermie (Z 22) ist keine der modellierten Arten. -/
def anhang (a : Anlage) : Ergebnis :=
  if spalte3 a then .frei else if spalte2 a then .anzeige else if spalte1 a then .vereinfacht else .ordentlich

/-- Das Verfahren ohne wesentliche Auswirkungen (§ 13 Abs 2, 3 Z 9, 4, 6, 7; § 14 Abs 2).
    @key 20013209/p13/abs2/satz1
    @key 20013209/p13/abs2/satz2
    @key 20013209/p13/abs3/satz1
    @key 20013209/p13/abs3/z9
    @key 20013209/p13/abs4/satz1
    @key 20013209/p13/abs4/satz2
    @key 20013209/p13/abs6/satz2
    @key 20013209/p13/abs6/satz3
    @key 20013209/p13/abs7
    @key 20013209/p14/abs1
    @key 20013209/p14/abs2/satz1 -/
def ohneAuswirkungen (a : Anlage) : Ergebnis :=
  match a.sonstiges with
  | .keinVerfahren => .frei
  | s =>
    if spalte3 a then
      match a.vorgaben14 with
      | .ja => .frei
      | .nein => .anzeige
      | .offen => .offen
    else
      match s with
      | .anzeigeverfahren => .anzeige
      | .vereinfachtesVerfahren => .vereinfacht
      | .ungeklaert => .offen
      | _ => anhang a

/-- Das Verfahren für die Anlage, mit Übergangsrecht und wesentlichen Auswirkungen. Wesentliche Auswirkungen führen ins
    ordentliche Verfahren; befreit zugleich keine andere Vorschrift (§ 13 Abs 6), ist das Verhältnis offen.
    @key 20013209/p13/abs1/satz1
    @key 20013209/p13/abs1/satz2
    @key 20013209/p63/abs1/satz1
    @key 20013209/p63/abs1/satz3
    @key 20013209/p62/abs2/satz2
    @key 20013209/anl1/t1/satz5 -/
def verfahren (a : Anlage) : Ergebnis :=
  if a.beginn.lt inkrafttreten then .altesRecht
  else if a.bereitsErfasst then .frei
  else
    match a.wesentlich with
    | .nein => ohneAuswirkungen a
    | .ja => if a.sonstiges == .bewilligung || a.sonstiges == .anzeigeverfahren ||
                a.sonstiges == .vereinfachtesVerfahren then .ordentlich else .offen
    | .offen => if ohneAuswirkungen a == .ordentlich then .ordentlich else .offen

/-- Ausgangsfall: kleine Anlage auf dem Hausdach, Bauordnung sieht eine Mitteilung vor, Vorgaben eingehalten,
    keine wesentlichen Auswirkungen, Errichtung am 1. März 2027. -/
def hausdach : Anlage :=
  { art := .solarGebaeude, flaecheQm := 60, kwh := 10, hauptzweck := false, denkmalschutz := false,
    sicherheitszone := false, schutzgebietAC := false, schutzgebietE := false, gruenland := false, agri := false,
    widmungskonform := false, strassenerhalter := false, sonderstandort := false, schallEingehalten := true,
    wasserGeschuetzt := false, siedlungOhneTrinkwasser := false, gespanntesGrundwasser := false, sondenTiefeM := 100,
    brandabschnitt := false, speicherbauMitAbstand := false, wesentlich := .nein, vorgaben14 := .ja,
    sonstiges := .bewilligung, bereitsErfasst := false, beginn := ⟨2027, 3, 1⟩ }

/-- Am Hausdach kein Verfahren, gleich was die anderen Vorschriften verlangen. -/
theorem dachanlage_frei (a : Anlage) (hd : a.beginn.lt inkrafttreten = false) (he : a.bereitsErfasst = false)
    (hw : a.wesentlich = .nein) (hv : a.vorgaben14 = .ja) (ha : a.art = .solarGebaeude) (h1 : a.hauptzweck = false)
    (h2 : a.denkmalschutz = false) (h3 : a.sicherheitszone = false ∨ a.flaecheQm ≤ 100) :
    verfahren a = .frei := by
  have hs : spalte3 a = true := by
    rcases h3 with h3 | h3
    · simp [spalte3, ha, h1, h2, h3]
    · have : ¬ 100 < a.flaecheQm := Nat.not_lt.mpr h3
      simp [spalte3, ha, h1, h2, this]
  simp only [verfahren, hd, he, hw, Bool.false_eq_true, ↓reduceIte, ohneAuswirkungen]
  cases a.sonstiges <;> simp [hs, hv]

/-- Die leise Luftwärmepumpe ist ebenso frei. -/
theorem luftwaermepumpe_leise_frei (a : Anlage) (hd : a.beginn.lt inkrafttreten = false)
    (he : a.bereitsErfasst = false) (hw : a.wesentlich = .nein) (hv : a.vorgaben14 = .ja)
    (ha : a.art = .luftwaermepumpe) (hs : a.schallEingehalten = true) : verfahren a = .frei := by
  have h3 : spalte3 a = true := by simp [spalte3, ha, hs]
  simp only [verfahren, hd, he, hw, Bool.false_eq_true, ↓reduceIte, ohneAuswirkungen]
  cases a.sonstiges <;> simp [h3, hv]

/-- Freigestellt, aber ohne Vorgaben des § 14 Abs 1: Anzeige, außer keine Vorschrift verlangt ein Verfahren. -/
theorem frei_ohne_vorgaben_anzeige :
    verfahren { hausdach with vorgaben14 := .nein } = .anzeige ∧
    verfahren { hausdach with vorgaben14 := .offen } = .offen ∧
    verfahren { hausdach with vorgaben14 := .nein, sonstiges := .keinVerfahren } = .frei := by decide +kernel

/-- Vor 2027 eingeleitet: altes Recht; am 1. Jänner 2027 das EABG. -/
theorem altes_recht_vor_2027 :
    verfahren { hausdach with beginn := ⟨2026, 12, 31⟩ } = .altesRecht ∧
    verfahren { hausdach with beginn := ⟨2027, 1, 1⟩ } = .frei := by decide +kernel

/-- Schon genehmigt, angezeigt oder gemeldet: nichts Zusätzliches, auch nicht bei wesentlichen Auswirkungen. -/
theorem bereits_erfasst_frei :
    verfahren { hausdach with bereitsErfasst := true, wesentlich := .ja, denkmalschutz := true } = .frei := by
  decide +kernel

/-- Denkmalschutz mit Bewilligungspflicht nach anderem Recht: Anzeige nach dem EABG; Sicherheitszone 100 m² frei,
    101 m² Anzeige; Hauptzweck Stromerzeugung: ordentliches Verfahren. -/
theorem dach_grenzen :
    verfahren { hausdach with denkmalschutz := true } = .anzeige ∧
    verfahren { hausdach with sicherheitszone := true, flaecheQm := 100 } = .frei ∧
    verfahren { hausdach with sicherheitszone := true, flaecheQm := 101 } = .anzeige ∧
    verfahren { hausdach with hauptzweck := true } = .ordentlich := by decide +kernel

/-- Freifläche: bis 5 000 m² außerhalb des Grünlands frei, im Grünland Anzeige bis 5 000 m², darüber bis 10 000 m²
    vereinfacht, darüber ordentlich. -/
theorem freiflaeche_grenzen :
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 5000 } = .frei ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 5001 } = .ordentlich ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 5000, gruenland := true } = .anzeige ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 5001, gruenland := true } = .vereinfacht ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 10000, gruenland := true } = .vereinfacht ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 10001, gruenland := true } = .ordentlich ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 4000, gruenland := true, schutzgebietE := true }
      = .ordentlich ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 4000, schutzgebietAC := true } = .ordentlich ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 101, sicherheitszone := true } = .ordentlich ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 100, sicherheitszone := true } = .frei := by
  decide +kernel

/-- Agri-Anlagen und Sonderstandorte. -/
theorem freiflaeche_agri :
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 5000, gruenland := true, agri := true, widmungskonform := true } = .frei ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 10000, gruenland := true, agri := true, schutzgebietE := true } = .anzeige ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 20000, gruenland := true, agri := true, schutzgebietE := true } = .vereinfacht ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 20001, gruenland := true, agri := true }
      = .ordentlich ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 90000, sonderstandort := true } = .anzeige ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 90000, strassenerhalter := true } = .anzeige := by
  decide +kernel

/-- Luftwärmepumpe über dem Schallgrenzwert: nach dem Anhang ordentlich; verlangt das andere Recht nur eine Anzeige
    oder ein vereinfachtes Verfahren, gilt dieses; ist die Lage ungeklärt, offen. -/
theorem waermepumpe_laut :
    verfahren { hausdach with art := .luftwaermepumpe, schallEingehalten := false } = .ordentlich ∧
    verfahren { hausdach with art := .luftwaermepumpe, schallEingehalten := false, sonstiges := .anzeigeverfahren }
      = .anzeige ∧
    verfahren { hausdach with art := .luftwaermepumpe, schallEingehalten := false, sonstiges := .vereinfachtesVerfahren } = .vereinfacht ∧
    verfahren { hausdach with art := .luftwaermepumpe, schallEingehalten := false, sonstiges := .ungeklaert }
      = .offen ∧
    verfahren { hausdach with art := .luftwaermepumpe, schallEingehalten := false, sonstiges := .keinVerfahren }
      = .frei ∧
    verfahren { hausdach with art := .luftwaermepumpe, sonstiges := .ungeklaert } = .frei := by decide +kernel

/-- Wärmepumpen aus dem Erdreich und dem Wasser: Flachkollektor und Erdsonde bis 300 m außerhalb der wasserrechtlich
    besonderen Gebiete frei; sonst vereinfachtes Verfahren, bei einem Anzeigeverfahren nach anderem Recht Anzeige (§ 13
    Abs 7); in schutzwürdigen Gebieten der Kategorien A bis C ordentlich. Die Wasser/Wasser-Wärmepumpe ist nie frei nach
    dem Anhang. -/
theorem waermepumpen_erdreich :
    verfahren { hausdach with art := .erdsonde, sondenTiefeM := 300, sonstiges := .ungeklaert } = .frei ∧
    verfahren { hausdach with art := .erdsonde, sondenTiefeM := 301, sonstiges := .anzeigeverfahren } = .anzeige ∧
    verfahren { hausdach with art := .erdsonde, sondenTiefeM := 301 } = .vereinfacht ∧
    verfahren { hausdach with art := .erdsonde, wasserGeschuetzt := true, sonstiges := .anzeigeverfahren } = .anzeige ∧
    verfahren { hausdach with art := .erdsonde, siedlungOhneTrinkwasser := true } = .vereinfacht ∧
    verfahren { hausdach with art := .erdsonde, gespanntesGrundwasser := true, sonstiges := .anzeigeverfahren } = .anzeige ∧
    verfahren { hausdach with art := .erdsonde, schutzgebietAC := true } = .ordentlich ∧
    verfahren { hausdach with art := .erdsonde, schutzgebietAC := true, sonstiges := .keinVerfahren } = .frei ∧
    verfahren { hausdach with art := .flachkollektor, gespanntesGrundwasser := true, sondenTiefeM := 400 } = .frei ∧
    verfahren { hausdach with art := .flachkollektor, wasserGeschuetzt := true } = .vereinfacht ∧
    verfahren { hausdach with art := .flachkollektor, siedlungOhneTrinkwasser := true, sonstiges := .anzeigeverfahren } = .anzeige ∧
    verfahren { hausdach with art := .flachkollektor, schutzgebietAC := true } = .ordentlich ∧
    verfahren { hausdach with art := .wasserWaermepumpe } = .vereinfacht ∧
    verfahren { hausdach with art := .wasserWaermepumpe, sonstiges := .anzeigeverfahren } = .anzeige ∧
    verfahren { hausdach with art := .wasserWaermepumpe, schutzgebietAC := true } = .ordentlich := by
  decide +kernel

/-- Batterie im Haus: bis 20 kWh frei, darüber Anzeige bis 100 kWh, vereinfacht bis 250 kWh (jeweils im Brandabschnitt),
    ohne Brandabschnitt ordentlich; Speicherbauten mit Abstand bis 1, 4 und 5 MWh. -/
theorem batterie_grenzen :
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 20 } = .frei ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 21 } = .ordentlich ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 100, brandabschnitt := true } = .anzeige ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 101, brandabschnitt := true } = .vereinfacht ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 250, brandabschnitt := true } = .vereinfacht ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 251, brandabschnitt := true } = .ordentlich ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 10, hauptzweck := true } = .ordentlich ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 1000, speicherbauMitAbstand := true } = .frei ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 4000, speicherbauMitAbstand := true } = .anzeige ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 5000, speicherbauMitAbstand := true }
      = .vereinfacht ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 5001, speicherbauMitAbstand := true }
      = .ordentlich := by decide +kernel

/-- Wesentliche Auswirkungen: ordentlich, außer keine Vorschrift verlangt ein Verfahren (dann offen); nicht beurteilt:
    offen, außer es wäre ohnehin ordentlich. -/
theorem wesentliche_auswirkungen :
    verfahren { hausdach with wesentlich := .ja } = .ordentlich ∧
    verfahren { hausdach with wesentlich := .ja, sonstiges := .keinVerfahren } = .offen ∧
    verfahren { hausdach with wesentlich := .ja, sonstiges := .ungeklaert } = .offen ∧
    verfahren { hausdach with wesentlich := .offen } = .offen ∧
    verfahren { hausdach with wesentlich := .offen, hauptzweck := true } = .ordentlich := by decide +kernel

/-- Die Grenzen der einzelnen Zweige: Agri-Anlage bis 5 000 m² frei (in der Sicherheitszone bis 100 m²), bis 10 000 m²
    Anzeige; Speicherbau bis 1 000 kWh frei, bis 4 000 kWh Anzeige. -/
theorem zweig_grenzen :
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 5001, gruenland := true, agri := true, widmungskonform := true } = .anzeige ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 100, gruenland := true, agri := true, widmungskonform := true, sicherheitszone := true } = .frei ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 101, gruenland := true, agri := true, widmungskonform := true, sicherheitszone := true } = .anzeige ∧
    verfahren { hausdach with art := .solarFreiflaeche, flaecheQm := 10001, gruenland := true, agri := true, schutzgebietE := true } = .vereinfacht ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 1001, speicherbauMitAbstand := true } = .anzeige ∧
    verfahren { hausdach with art := .batterieImGebaeude, kwh := 4001, speicherbauMitAbstand := true } = .vereinfacht := by decide +kernel

/-- Die Zeilen der Spalten für sich: Die Anzeige am Gebäude braucht Denkmalschutz oder mehr als 100 m² in der
    Sicherheitszone und keinen Hauptzweck Stromerzeugung; der Anhang gibt dem Hausdach die Freistellung. -/
theorem spalten_gebaeude :
    spalte2 hausdach = false ∧ spalte2 { hausdach with sicherheitszone := true, flaecheQm := 100 } = false ∧
    spalte2 { hausdach with sicherheitszone := true, flaecheQm := 101 } = true ∧
    spalte2 { hausdach with flaecheQm := 101 } = false ∧
    spalte2 { hausdach with hauptzweck := true, sicherheitszone := false } = false ∧
    anhang hausdach = .frei := by decide +kernel

/-- Wesentliche Auswirkungen führen auch dann ins ordentliche Verfahren, wenn das andere Recht eine Anzeige oder ein
    vereinfachtes Verfahren verlangt. -/
theorem wesentlich_mit_anderem_verfahren :
    verfahren { hausdach with wesentlich := .ja, sonstiges := .anzeigeverfahren } = .ordentlich ∧
    verfahren { hausdach with wesentlich := .ja, sonstiges := .vereinfachtesVerfahren } = .ordentlich := by decide +kernel

end AustrianLawLean.EABG.Verfahren
