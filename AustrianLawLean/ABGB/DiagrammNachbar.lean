import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ABGB.Nachbarrecht
import AustrianLawLean.ABGB.BaumEigentum
import AustrianLawLean.ABGB.Miteigentum
import AustrianLawLean.ABGB.NovellenartikelUebergang
import AustrianLawLean.MRG.DiagrammKuendigung

/-!
# Entscheidungsbäume ‚Nachbars Baum, Äste, Rauch, Lärm: Was darf ich?‘

Fünf Bilder: (0) Einstieg, (1) Äste und Wurzeln über der Grenze (§ 422 ABGB, `NOR40045308`), (2) Wem gehört der Baum (§ 421, `NOR12018148`; Grenzbaum §§ 828, 829), (3) Schatten durch Bäume
und Hecken (§ 364 Abs 3, `NOR40045307`, und Art III ZivRÄG 2004, `NOR40045310`), (4) Lärm, Rauch, Geruch, Wasser (§ 364 Abs 2 und § 364a, `NOR12018091`). Stand 30. Dezember 2026.
Die Weichen rechnen die Modelle `ABGB.Nachbarrecht`, `ABGB.BaumEigentum`, `ABGB.Miteigentum` und `ABGB.NovellenartikelUebergang`; die Vergleichssätze stehen unten.

## Rechtsprechung (nachgelesen am 30. Dezember 2026)

* **Volltext** 4 Ob 196/07p (Schlichtung, Selbsthilfe neben der Klage), 4 Ob 41/16g (Sorgfalt beim Zurückschneiden), 10 Ob 38/24x (Rz 28, 31: Neuzuziehende, Gesundheitsschädliches, Ortsüblichkeit durch Zeitablauf) und 6 Ob 247/20x (Rz 16 f: Auflagen bei § 364a). Die übrigen Stellen nur als Rechtssatz (RIS, Justiz; abgefragt zu § 422, § 364 Abs 3 und § 364 Abs 2 mit Suchworten):
  RS0011093, RS0011094 (§ 422 regelt den Überhang abschließend, kein Beseitigungsanspruch), RS0130614 (abgeschnittene Äste nicht zurückwerfen), RS0130854 (unverhältnismäßige Beeinträchtigung der Pflanze),
  RS0130046 (nur im Boden verwurzelte Pflanzen), RS0129852 (nicht Bauwerke), RS0121872, RS0121873 (Unzumutbarkeit), RS0122901, RS0122902 (Klage neben Selbsthilfe), RS0010489 (mittelbarer Nachbar),
  RS0112502 (wer neu zuzieht, muss Vorhandenes meist hinnehmen), RS0010644, RS0010655 (Unterlassungsklage des Mieters gegen störende Dritte), RS0010652 (nicht nach § 364 Abs 2), RS0010685, RS0010668 (§ 364a).
* **Früchte an überhängenden Ästen:** keine Entscheidung gefunden (Suchen ‚Überhang, Früchte, Nachbar‘, ‚422 ABGB, Obst, Überhang‘, ‚422 ABGB, Früchte, Äste‘, auch in Entscheidungstexten, je 0 Treffer). § 422 Abs 1 erlaubt, die Äste ‚abzuschneiden oder sonst zu benützen‘. Die Erläuterungen (173 BlgNR 22. GP) nennen das alte Recht ein Recht auf Aneignung fremden Eigentums (‚Überhangsrecht‘); ob es das Obst erfasst, sagen sie nicht. Herabfallende Früchte nennen sie bei § 364 Abs 2: kein Anspruch gegen den Baumeigentümer, weil es ein Naturereignis ist. Die Bilder sagen dazu nichts.
* **Verjährung und Duldung** bei § 364: keine Entscheidung gefunden (Suche mit den Worten Verjährung, Unterlassungsanspruch, Duldung, Ersitzung, je 0 Treffer). § 1459 ABGB (Rechte aus dem Eigentum verjähren grundsätzlich nicht) ist nur auf der Seite genannt.
* **Besitzstörung:** § 454 Abs 1 ZPO: 30 Tage ab Kenntnis von der Störung, Klage bei Gericht. Ob sie bei Lärm oder Schatten hilft, ist offen (Suche ‚Besitzstörung, Lärm, Immissionen‘ in Entscheidungstexten: 0 Treffer).

Weitere am 30. Dezember 2026 gelesene Normen, auf die Kästen oder Seiten verweisen: § 339 ABGB (`NOR12018065`), § 364b (`NOR12019256`), §§ 854 und 858 (`NOR12019264`, `NOR12019268`), § 454 ZPO (`NOR12020595`), § 14 Abs 1 ForstG (`NOR40029311`).

## Befunde

* **Befund:** Das Bild zum Licht führt nur dann zur Klage, wenn der Einigungsweg Art III Z 2 genügt, keine Einigung in der Frist gelungen ist, drei Monate um sind und die Bestätigung vorliegt (`licht_klage_nur_nach_schlichtung`).
* **Befund:** Wer nicht sicher weiß, ob Schutzvorschriften den Baum erfassen, bekommt nie ein ‚Sie dürfen schneiden‘ (`aeste_schutz_ungeklaert`).
* **Befund:** Das Lärmbild sagt ‚Unterlassung‘, ‚nur Geld‘ oder ‚dulden‘ nur, wo das Modell dasselbe rechnet (`laerm_wie_modell`).
* **Befund:** Steht nicht sicher fest, dass die Störung nicht krank macht, sagt es nie ‚hinnehmen‘ (`laerm_krank_nie_dulden`); ‚nur Geld‘ nur bei sicher eingehaltenen Auflagen (`laerm_nurGeld_nur_mit_auflagen`). Krankheit und Auflagen sind Weichen des Bilds, nicht des Modells.

## Zweifel

* Ortsüblichkeit, Wesentlichkeit, Unzumutbarkeit und die Frage, ob § 364a greift (auch analog), bleiben Wertungen; die Bilder enden dort mit ‚offen‘.
* Ob die Klage schon vor Ablauf der drei Monate zulässig ist, wenn der Versuch früher endgültig scheitert, sagt der Wortlaut (‚nicht längstens innerhalb von drei Monaten‘) nicht sicher; das Bild führt dann nicht zur Klage.
* Mieter: Aus § 364 haben sie den Anspruch nicht (RS0010652), aus dem Bestandrecht eine Unterlassungsklage gegen störende Dritte (RS0010644, RS0010655). Ob diese auch den Schattenwurf erfasst, ist nicht geprüft.

## Mutation

`tools/mutiere.py` auf die fünf Bilddefinitionen mit geänderter Logik (Grenzbaum und Licht): 57 Mutanten, 50 gültig. Überlebt haben Änderungen an Verweis und NOR-Angabe der Kästen; das sind Metadaten, kein Ergebnis hängt daran. Die vertauschte Antwortbeschriftung beim Stamm tötet `baum_antworten`.

## Nicht modelliert

Die Baumschutzgesetze der Länder, Forstgesetz (nur der Hinweis auf § 14 Abs 1 im Kasten), Polizeistrafrecht und Lärmverordnungen der Gemeinden, Mietzinsminderung (§ 1096 ABGB), die Haftung für umgestürzte Bäume (§ 1319b ABGB, `ABGB.WohnungBaumHaftung`), Fristen für Schadenersatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nachbarrecht als Entscheidungsbäume (§§ 364, 364a, 421, 422 ABGB; Art III ZivRÄG 2004) | `aeste_schutz_ungeklaert`, `grenzbaum_wie_modell`, `licht_wie_modell`, `licht_klage_nur_nach_schlichtung`, `laerm_wie_modell`, `laerm_krank_nie_dulden`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.DiagrammNachbar

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa sicherNein)
open AustrianLawLean.ABGB.Nachbarrecht
open AustrianLawLean.ABGB.BaumEigentum (Baumeigentum baumEigentum)
open AustrianLawLean.ABGB.NovellenartikelUebergang (Weg wegGenuegt klageZulaessig)
open AustrianLawLean.Grundlagen (Datum)

def linkN (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Nachbarrecht (`AustrianLawLean.ABGB.Nachbarrecht ++ n)
def linkE : String := docs `AustrianLawLean.ABGB.BaumEigentum `AustrianLawLean.ABGB.BaumEigentum.baumEigentum
def linkM : String := docs `AustrianLawLean.ABGB.Miteigentum `AustrianLawLean.ABGB.Miteigentum.alleinVeraenderung

def p364 : String := "NOR40045307"
def pArt3 : String := "NOR40045310"
def linkU (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.NovellenartikelUebergang (`AustrianLawLean.ABGB.NovellenartikelUebergang ++ n)
def p364a : String := "NOR12018091"
def p421 : String := "NOR12018148"
def p422 : String := "NOR40045308"

/-! ## Einstieg -/

/-- Was stört? -/
inductive Sorge where
  | aeste
  | schatten
  | immission
  | eigentum
  deriving DecidableEq, Repr

inductive BlattS where
  | aeste
  | schatten
  | immission
  | eigentum
  deriving DecidableEq, Repr

def sorgeZahl : Sorge → Fin 4
  | .aeste => 0
  | .schatten => 1
  | .immission => 2
  | .eigentum => 3

def startBaum : Baum Sorge BlattS :=
  .frage { id := "was", text := "Worum geht es?", zahl := 4, antwort := fun i => if i = 0 then "Äste,\nWurzeln" else if i = 1 then "Schatten" else if i = 2 then "Lärm,\nRauch" else "Baum:\nwem?", wert := sorgeZahl, nor := p364, url := linkN `anspruchBeiImmission }
    fun i => .blatt (if i = 0 then .aeste else if i = 1 then .schatten else if i = 2 then .immission else .eigentum)

def BlattS.kasten : BlattS → Kasten
  | .aeste => ⟨"s-aeste", "Siehe unten:\n‚Äste und Wurzeln\nüber der Grenze‘.", .ende, p422, linkN `schnittErlaubnis⟩
  | .schatten => ⟨"s-licht", "Siehe unten:\n‚Schatten durch Bäume\nund Hecken‘.", .ende, p364, linkN `lichtUntersagbar⟩
  | .immission => ⟨"s-laerm", "Siehe unten:\n‚Lärm, Rauch,\nGeruch, Wasser‘.", .ende, p364, linkN `anspruchBeiImmission⟩
  | .eigentum => ⟨"s-baum", "Siehe unten:\n‚Wem gehört\nder Baum?‘.", .ende, p421, linkE⟩

/-! ## Äste und Wurzeln (§ 422) -/

structure LageA where
  /-- Sind Sie Eigentümer des Grundstücks, in das oder über das der Baum wächst? -/
  eigentuemer : Wertung := .offen
  /-- Steht der Stamm sicher nur auf dem Nachbargrund? -/
  stammNachbar : Wertung := .offen
  /-- Sicher keine Schutzregel (bei der Gemeinde gefragt)? -/
  schutzfrei : Wertung := .offen
  /-- Können Sie vom eigenen Grund aus fachgerecht und schonend schneiden? -/
  schonend : Wertung := .offen
  /-- Ist ein Schaden entstanden oder droht er offenbar? -/
  schaden : Wertung := .offen

inductive BlattA where
  | nichtEigentuemer
  | grenze
  | schutz
  | fachbetrieb
  | haelfte
  | selbstKosten
  | kostenOffen
  deriving DecidableEq, Repr

def aesteBaum : Baum LageA BlattA :=
  nurJa "a-eig" "Gehört Ihnen das\nGrundstück (auch Mit- oder\nWohnungseigentum), in das\noder über das der Baum\nwächst?" (fun l => l.eigentuemer = .ja) p422 (linkN `schnittErlaubnis)
    (nurJa "a-stamm" "Kommt der Stamm sicher\nnur auf dem Nachbargrund\naus dem Boden?" (fun l => l.stammNachbar = .ja) p421 linkE
      (nurJa "a-schutz" "Haben Sie geklärt, dass\nkeine Schutzregel greift\n(Gemeinde oder Bezirks-\nhauptmannschaft, je nach\nLand; bei Wald auch das\nForstgesetz)?" (fun l => l.schutzfrei = .ja) p422 (linkN `schnittErlaubnis)
        (nurJa "a-weg" "Geht der Schnitt von\nIhrem Grund aus,\nfachgerecht und\nschonend?" (fun l => l.schonend = .ja) p422 (linkN `schnittErlaubnis)
          (.fragen3 "a-schaden" "Ist Ihnen durch Äste\noder Wurzeln ein Schaden\nentstanden oder droht\ner offenbar?" LageA.schaden p422 (linkN `kostenAnteilBaumeigentuemer)
            (.blatt .haelfte) (.blatt .selbstKosten) (.blatt .kostenOffen))
          (.blatt .fachbetrieb))
        (.blatt .schutz))
      (.blatt .grenze))
    (.blatt .nichtEigentuemer)

def BlattA.kasten : BlattA → Kasten
  | .nichtEigentuemer => ⟨"a-nein", "Nicht selbst\nschneiden: § 422 gibt\ndas Recht dem\nEigentümer. Als\nMieter den Vermieter\nbitten, sonst beraten\nlassen. Stört jemand\nIhren Besitz\neigenmächtig: Klage\nbinnen 30 Tagen; ob\nsie durchgeht, ist\noffen.", .ende, p422, linkN `schnittErlaubnis⟩
  | .grenze => ⟨"a-grenze", "Vorsicht: Der Stamm\nsteht nicht sicher\nnur beim Nachbarn.\nEin Baum auf der\nGrenze gehört beiden.\nErst klären: Bild\nGrenzbaum.", .ende, p421, linkE⟩
  | .schutz => ⟨"a-schutzregel", "Noch nicht schneiden:\nBaum-, Wald-, Natur-\nund Ortsbildschutz\ngehen vor; bei\nGemeinde oder Bezirks-\nhauptmannschaft\nfragen. Brüten Vögel\nim Baum: auch das\nansprechen. Wald\nnebenan: Überhang\ndulden, wenn er sonst\ndurch Wind oder\nSonnenbrand gefährdet\nwäre (§ 14 ForstG).", .ende, p422, linkN `schnittErlaubnis⟩
  | .fachbetrieb => ⟨"a-fach", "Nicht so: Fremden\nGrund nicht ohne\nErlaubnis betreten.\nFachbetrieb fragen;\nunsachgemäßer Schnitt\nkann Sie\nschadenersatzpflichtig\nmachen.", .ende, p422, linkN `schnittErlaubnis⟩
  | .haelfte => ⟨"a-haelfte", "Sie dürfen\nabschneiden, was über\nIhrem Grund hängt,\nund entfernen, was in\nIhren Boden dringt;\nden Baum schonen. Der\nNachbar trägt die\nHälfte der\nnotwendigen Kosten.\nFotos, Rechnung,\nnichts zurückwerfen.", .ende, p422, linkN `kostenAnteilBaumeigentuemer⟩
  | .selbstKosten => ⟨"a-selbst", "Sie dürfen\nabschneiden, was über\nIhrem Grund hängt,\nund entfernen, was in\nIhren Boden dringt;\nden Baum schonen. Die\nKosten tragen Sie\nallein. Abschnitt\nnicht zum Nachbarn\nwerfen.", .ende, p422, linkN `kostenAnteilBeeintraechtigter⟩
  | .kostenOffen => ⟨"a-offen", "Sie dürfen schonend\nabschneiden, was über\nIhrem Grund hängt,\nund entfernen, was in\nIhren Boden dringt.\nDie Hälfte der Kosten\nzahlt der Nachbar\nnur, wenn Ihnen ein\nSchaden entstanden ist\noder offenbar droht. Belege\nsammeln.", .ende, p422, linkN `kostenAnteilBaumeigentuemer⟩

/-! ## Wem gehört der Baum? (§ 421) -/

/-- Wo der Stamm aus dem Boden kommt. -/
inductive Stamm where
  | beiMir
  | beimNachbarn
  | grenze
  | unklar
  deriving DecidableEq, Repr

/-- Die Gründe, auf denen der Stamm steht (`false` = mein Grund, `true` = der des Nachbarn). -/
def Stamm.gruende : Stamm → List Bool
  | .beiMir => [false]
  | .beimNachbarn => [true]
  | .grenze => [false, true]
  | .unklar => []

def stammZahl : Stamm → Fin 4
  | .beiMir => 0
  | .beimNachbarn => 1
  | .grenze => 2
  | .unklar => 3

structure LageB where
  stamm : Stamm
  /-- Gehört das eigene Grundstück Ihnen allein (nicht Miete, Pacht, Mit- oder Wohnungseigentum)? -/
  allein : Wertung := .offen

inductive BlattB where
  | mein
  | nichtAllein
  | nachbar
  | gemein
  | unklar
  deriving DecidableEq, Repr

def eigenerGrund : Baum LageB BlattB :=
  nurJa "b-eig" "Gehört dieses Grundstück\nIhnen allein? (Mieter,\nPächter, Wohnungs- oder\nMiteigentum: nein)" (fun l => l.allein = .ja) p421 linkE
    (.blatt .mein) (.blatt .nichtAllein)

def baumBaum : Baum LageB BlattB :=
  .frage { id := "b-stamm", text := "Wo kommt der Stamm aus\ndem Boden? (Hecke auf der\nGrenze: im Zweifel\ngemeinsam, § 854)", zahl := 4, antwort := fun i => if i = 0 then "bei mir" else if i = 1 then "beim\nNachbarn" else if i = 2 then "auf der\nGrenze" else "unklar", wert := fun l => stammZahl l.stamm, nor := p421, url := linkE }
    fun i => if i = 0 then eigenerGrund else .blatt (if i = 1 then .nachbar else if i = 2 then .gemein else .unklar)

def BlattB.kasten : BlattB → Kasten
  | .mein => ⟨"b-mein", "Der Baum gehört Ihnen,\nauch mit Wurzeln beim\nNachbarn. Er darf den\nÜberhang fachgerecht\nund schonend\nschneiden. Baumschutz\nbeachten.", .ende, p421, linkE⟩
  | .nichtAllein => ⟨"b-nichtallein", "Nicht allein fällen\noder stark schneiden.\nDer Baum gehört dem\nEigentümer des Grunds,\nnicht Mieter oder\nPächter; bei Mit- oder\nWohnungseigentum allen\ngemeinsam. Vermieter\noder die anderen\nfragen. Droht Gefahr:\nsofort verständigen,\nnotfalls die Feuerwehr.", .ende, p421, linkE⟩
  | .nachbar => ⟨"b-nachbar", "Der Baum gehört dem\nEigentümer des\nNachbargrunds. Nicht\nfällen oder kappen.\nÜberhang und Wurzeln\nbei Ihnen: Bild zum\nZurückschneiden.\nDroht Gefahr: den anderen\nsofort verständigen,\nnotfalls die Feuerwehr.", .ende, p421, linkE⟩
  | .gemein => ⟨"b-gemein", "Der Baum gehört den\nEigentümern beider\nGrundstücke gemeinsam.\nNicht allein fällen\noder stark schneiden.\nSchriftlich einigen;\nsonst beraten lassen.\nBaumschutz beachten.\nDroht Gefahr: den anderen\nsofort verständigen,\nnotfalls die Feuerwehr.", .ende, "NOR40030007", linkM⟩
  | .unklar => ⟨"b-unklar", "Offen: Grenze klären\n(Vermessung, Grundbuch,\nGespräch). Bis dahin\nnicht fällen oder\nstark schneiden.\nDroht Gefahr: den anderen\nsofort verständigen,\nnotfalls die Feuerwehr.", .ende, p421, linkE⟩

/-! ## Licht und Luft (§ 364 Abs 3, Art III ZivRÄG 2004) -/

structure LageL where
  eigentuemer : Wertung := .offen
  /-- Bäume oder Pflanzen im Boden (nicht Haus, Mauer, Töpfe)? -/
  verwurzelt : Wertung := .offen
  ueberMass : Wertung := .offen
  unzumutbar : Wertung := .offen
  /-- Der beschrittene Einigungsweg (Art III Z 1 und 2). -/
  weg : Weg
  /-- Einleitung der Schlichtung, Einlangen des Antrags oder Beginn der Mediation. -/
  beginn : Datum
  /-- Tag der gütlichen Einigung; `none`: keine erzielt. -/
  einigung : Option Datum
  /-- Sind seit dem Beginn drei Monate um? -/
  dreiMonate : Wertung := .offen
  /-- Liegt die Bestätigung nach Art III Z 4 vor, dass keine Einigung erzielt werden konnte? -/
  bestaetigung : Wertung := .offen

inductive BlattL where
  | mieter
  | nichtBaum
  | dulden
  | schlichten
  | geeinigt
  | warten
  | bestaetigung
  | klage
  deriving DecidableEq, Repr

def nachWeg : Baum LageL BlattL :=
  nurJa "l-einig" "Ist innerhalb von drei\nMonaten ab Beginn eine\ngütliche Einigung\ngelungen?" (fun l => klageZulaessig l.beginn l.einigung = some false) pArt3 (linkU `klageZulaessig)
    (.blatt .geeinigt)
    (nurJa "l-frist" "Sind seit dem Beginn\ndrei Monate um?" (fun l => l.dreiMonate = .ja) pArt3 (linkU `klageZulaessig)
      (nurJa "l-best" "Haben Sie die Bestätigung\nder Stelle, des Gerichts\noder des Mediators, dass\nkeine Einigung erzielt\nwerden konnte?" (fun l => l.bestaetigung = .ja) pArt3 (linkU `bestaetigungAnzuschliessen)
        (.blatt .klage) (.blatt .bestaetigung))
      (.blatt .warten))

def zuerstSchlichtung : Baum LageL BlattL :=
  nurJa "l-schl" "Läuft oder lief ein Versuch\nbei der Schlichtungsstelle\neiner Notariats- oder\nRechtsanwaltskammer oder\nanderen öffentlich-rechtlichen\nKörperschaft, per Antrag beim\nBezirksgericht (§ 433 ZPO)\noder bei einem Mediator nach\ndem Zivilrechts-Mediations-\nGesetz (Nachbar einverstanden)?" (fun l => wegGenuegt l.weg = some true) pArt3 (linkU `wegGenuegt)
    nachWeg (.blatt .schlichten)

def zumutbar : Baum LageL BlattL :=
  sicherNein "l-unz" "Ist Ihr Grund dadurch\nunzumutbar\nbeeinträchtigt?" LageL.unzumutbar p364 (linkN `lichtUntersagbar)
    (.blatt .dulden) zuerstSchlichtung

def lichtBaum : Baum LageL BlattL :=
  nurJa "l-eig" "Sind Sie Eigentümer des\nbeeinträchtigten\nGrundstücks (auch Mit-\noder Wohnungseigentum)?" (fun l => l.eigentuemer = .ja) p364 (linkN `lichtUntersagbar)
    (nurJa "l-baum" "Nehmen Ihnen sicher\nBäume oder Pflanzen, die\nim Boden wurzeln, Licht\noder Luft (nicht Haus,\nMauer oder Töpfe)?" (fun l => l.verwurzelt = .ja) p364 (linkN `lichtUntersagbar)
      (sicherNein "l-mass" "Ist es mehr, als in der\nGegend üblich ist?" LageL.ueberMass p364 (linkN `lichtUntersagbar)
        (.blatt .dulden) zumutbar)
      (.blatt .nichtBaum))
    (.blatt .mieter)

def BlattL.kasten : BlattL → Kasten
  | .mieter => ⟨"l-mieter", "Nicht Eigentümer: Als\nMieter den Vermieter\nbitten; ob Ihre eigene\nKlage auch Schatten\nerfasst, ist offen. Sonst\nberaten lassen. Stört\njemand Ihren Besitz\neigenmächtig: Klage\nbinnen 30 Tagen; ob sie\ndurchgeht, ist offen.", .ende, p364, linkN `lichtUntersagbar⟩
  | .nichtBaum => ⟨"l-anders", "Diese Regel gilt nur\nfür Bäume und Pflanzen\nim Boden. Ist das\nnicht so oder unklar:\nbei Bauten die Baubehörde,\nsonst beraten lassen.", .ende, p364, linkN `lichtUntersagbar⟩
  | .dulden => ⟨"l-dulden", "Nach dieser Regel müssen\nSie den Schatten\nhinnehmen. Ob üblich\noder zumutbar, ist eine\nWertung: im Zweifel\nberaten lassen.", .ende, p364, linkN `lichtUntersagbar⟩
  | .schlichten => ⟨"l-schl2", "Noch nicht klagen:\nzuerst eine der\ngenannten Stellen\n(private Vermittler\nzählen nicht). Kosten\nzahlt zunächst, wer die\nEinigung will, wenn\nnichts anderes\nvereinbart ist.", .ende, pArt3, linkU `kostenZunaechst⟩
  | .geeinigt => ⟨"l-geeinigt", "Nicht klagen: Nach\neiner Einigung\ninnerhalb von drei\nMonaten ist die Klage\nunzulässig. Einigung\nschriftlich festhalten.", .ende, pArt3, linkU `klageZulaessig⟩
  | .warten => ⟨"l-warten", "Noch nicht klagen: die\ndrei Monate abwarten.\nIst der Versuch schon\nfrüher gescheitert, ist\noffen, ob Sie gleich\nklagen dürfen: beraten\nlassen.", .ende, pArt3, linkU `klageZulaessig⟩
  | .bestaetigung => ⟨"l-best2", "Noch nicht klagen:\nBestätigung holen, dass\nkeine Einigung erzielt\nwerden konnte. Sie muss\nder Klage beiliegen.", .ende, pArt3, linkU `bestaetigungAnzuschliessen⟩
  | .klage => ⟨"l-klage", "Offen: Die Klage ist\njetzt möglich;\nBestätigung beilegen.\nVerlangen können Sie\nnur, was über das Maß\nhinausgeht, und nur bei\nunzumutbarer\nBeeinträchtigung. Das\nentscheidet das Gericht.", .ende, pArt3, linkU `bestaetigungAnzuschliessen⟩

/-! ## Lärm, Rauch, Geruch, Wasser (§ 364 Abs 2, § 364a) -/

structure LageI where
  /-- Sind Sie Eigentümer des gestörten Grundstücks oder der Wohnung? -/
  eigentuemer : Wertung := .offen
  /-- Leitet der Nachbar ohne Recht direkt etwas auf Ihren Grund? -/
  zuleitung : Wertung := .offen
  /-- Macht die Störung krank (ärztlich belegt oder messbar)? -/
  krank : Wertung := .offen
  ueberMass : Wertung := .offen
  wesentlich : Wertung := .offen
  /-- Behördlich genehmigte Anlage (bloße Baubewilligung zählt für § 364a nicht ohne Weiteres)? -/
  genehmigt : Wertung := .offen
  /-- Hält der Betreiber der Anlage sicher seine Auflagen ein? -/
  auflagen : Wertung := .offen

inductive BlattI where
  | mieter
  | zuleitung
  | zuleitungOffen
  | gesundheit
  | dulden
  | wertungOffen
  | nurGeld
  | auflagenOffen
  | unterlassung
  | anlageOffen
  deriving DecidableEq, Repr

def anlage : Baum LageI BlattI :=
  .fragen3 "i-anlage" "Stammt die Störung aus\neiner Bergwerksanlage oder\neiner behördlich genehmigten\nAnlage (z. B. Betrieb)?\nEine bloße Baubewilligung:\nunklar." LageI.genehmigt p364a (linkN `anspruchBeiImmission)
    (nurJa "i-aufl" "Hält der Betrieb sicher\nseine Auflagen ein\n(Bescheid)?" (fun l => l.auflagen = .ja) p364a (linkN `anspruchBeiImmission)
      (.blatt .nurGeld) (.blatt .auflagenOffen))
    (.blatt .unterlassung) (.blatt .anlageOffen)

def wesentlichFrage : Baum LageI BlattI :=
  .fragen3 "i-wes" "Beeinträchtigt es die\nortsübliche Benutzung\nIhres Grundstücks\nwesentlich?" LageI.wesentlich p364 (linkN `ueberMassUndWesentlich)
    anlage (.blatt .dulden) (.blatt .wertungOffen)

def laermBaum : Baum LageI BlattI :=
  nurJa "i-eig" "Sind Sie Eigentümer des\ngestörten Grundstücks\noder Ihrer Wohnung?" (fun l => l.eigentuemer = .ja) p364 (linkN `anspruchBeiImmission)
    (.fragen3 "i-zul" "Leitet der Nachbar ohne\nRecht (Vertrag,\nDienstbarkeit) direkt\netwas auf Ihren Grund,\nz. B. Wasser durch ein\nRohr?" LageI.zuleitung p364 (linkN `zuleitungUnzulaessig)
      (.blatt .zuleitung)
      (sicherNein "i-krank" "Macht die Störung krank\n(ärztlich belegt oder\nmessbar)?" LageI.krank p364 (linkN `anspruchBeiImmission)
        (.fragen3 "i-mass" "Ist es mehr, als in dieser\nGegend üblich ist?" LageI.ueberMass p364 (linkN `ueberMassUndWesentlich)
          wesentlichFrage (.blatt .dulden) (.blatt .wertungOffen))
        (.blatt .gesundheit))
      (.blatt .zuleitungOffen))
    (.blatt .mieter)

def BlattI.kasten : BlattI → Kasten
  | .mieter => ⟨"i-mieter", "Nicht Eigentümer:\nMieter können laut\nOGH gegen störende\nDritte klagen (nicht\nnach § 364); sonst\nberaten lassen.\nStört jemand Ihren\nBesitz eigenmächtig:\nKlage binnen 30\nTagen; ob sie\ndurchgeht, ist\noffen. Vermieter\nverständigen,\nProtokoll.", .ende, p364, linkN `anspruchBeiImmission⟩
  | .zuleitung => ⟨"i-zuleitung", "Das ist unzulässig:\nSie können\nverlangen, dass er\ndamit aufhört, auch\nbei genehmigter\nAnlage. Fotos\nmachen, ihn\nauffordern, dann\nklagen (beraten\nlassen).", .ende, p364, linkN `zuleitungUnzulaessig⟩
  | .zuleitungOffen => ⟨"i-zoffen", "Offen: Zuerst\nklären, ob er\ndirekt und ohne\nRecht zuleitet\n(Vertrag,\nGrundbuch). Schaden\ndroht? Sofort\nberaten lassen.", .ende, p364, linkN `zuleitungUnzulaessig⟩
  | .gesundheit => ⟨"i-gesund", "Offen:\nGesundheitsschädliches\nmüssen Sie\ngrundsätzlich nicht\nhinnehmen\n(Ausnahme: in\nKenntnis davon\nerworben). Messen\nlassen, ärztlich\nbelegen, beraten\nlassen.", .ende, p364, linkN `anspruchBeiImmission⟩
  | .dulden => ⟨"i-dulden", "Nach dem\nNachbarrecht müssen\nSie das hinnehmen.\nLärmregeln der\nGemeinde oder des\nLandes können\ntrotzdem gelten.", .ende, p364, linkN `anspruchBeiImmission⟩
  | .wertungOffen => ⟨"i-wertung", "Offen: Üblich und\nwesentlich sind\nWertungen.\nProtokoll (Tag,\nUhrzeit, Art),\nZeugen, Gespräch;\ndann beraten\nlassen.", .ende, p364, linkN `ueberMassUndWesentlich⟩
  | .nurGeld => ⟨"i-geld", "Offen: Hier kann\nman meist nur Geld\nfür den Schaden\nverlangen, kein\nVerbot. Ob Ihr Fall\nso liegt, vor einer\nKlage prüfen\nlassen.", .ende, p364a, linkN `anspruchBeiImmission⟩
  | .auflagenOffen => ⟨"i-auflo", "Offen: Dann kann\ndoch ein Verbot\nmöglich sein (der\nVerstoß allein\ngenügt nicht).\nBescheid ansehen,\nBehörde\nverständigen,\nberaten lassen.", .ende, p364a, linkN `anspruchBeiImmission⟩
  | .unterlassung => ⟨"i-unterl", "Sie können\nverlangen, dass er\ndie Störung so weit\nverringert, dass sie\nnicht mehr über das\nHinzunehmende geht\n(keine bestimmte\nMaßnahme). Ob es so\nist, entscheidet\ndas Gericht.", .ende, p364, linkN `anspruchBeiImmission⟩
  | .anlageOffen => ⟨"i-aoffen", "Offen: Ob nur Geld\noder auch\nUnterlassung, hängt\nvon der Genehmigung\nab. Bescheid beim\nAmt ansehen,\nberaten lassen.", .ende, p364a, linkN `anspruchBeiImmission⟩

/-! ## Die Bilder -/

def startDiagramm : Diagramm := zeichnen "Nachbarn: Worum geht es?" BlattS.kasten startBaum
def aesteDiagramm : Diagramm := zeichnen "Äste und Wurzeln über der Grenze" BlattA.kasten aesteBaum
def baumDiagramm : Diagramm := zeichnen "Wem gehört der Baum?" BlattB.kasten baumBaum
def lichtDiagramm : Diagramm := zeichnen "Schatten durch Nachbars Bäume" BlattL.kasten lichtBaum
def laermDiagramm : Diagramm := zeichnen "Lärm, Rauch, Geruch, Wasser" BlattI.kasten laermBaum

/-! ## Sätze -/

def wertungen : List Wertung := [.ja, .nein, .offen]

def alleA : List LageA :=
  wertungen.flatMap fun a => wertungen.flatMap fun b => wertungen.flatMap fun c => wertungen.flatMap fun d => wertungen.map fun e => ⟨a, b, c, d, e⟩

/-- Je ein Weg, der genügt (Schlichtungsstelle), einer, der nicht zählt (privat), und keiner begonnen. -/
def beispielWege : List Weg :=
  [.schlichtungsstelle .notariatskammer true, .schlichtungsstelle .andere true, .antragNachZpo false]

def alleL : List LageL :=
  wertungen.flatMap fun a => wertungen.flatMap fun b => wertungen.flatMap fun c => wertungen.flatMap fun d => beispielWege.flatMap fun w =>
    [none, some ⟨2027, 3, 1⟩].flatMap fun e => [Wertung.ja, .offen].flatMap fun f => [Wertung.ja, .offen].map fun g => ⟨a, b, c, d, w, ⟨2027, 1, 15⟩, e, f, g⟩

def alleI : List LageI :=
  wertungen.flatMap fun a => wertungen.flatMap fun b => wertungen.flatMap fun c => wertungen.flatMap fun d => wertungen.flatMap fun e =>
    wertungen.flatMap fun f => wertungen.map fun g => ⟨a, b, c, d, e, f, g⟩

/-- Die Lage des Baums, wie das Bild sie abfragt: Überhang ist vorausgesetzt, ‚keine Schutzregel‘ nur bei sicherem Ja. -/
def aesteVon (l : LageA) : AustrianLawLean.ABGB.Nachbarrecht.Baum :=
  { aesteHaengenUeber := true, baumschutzvorschrift := !(decide (l.schutzfrei = .ja)) }

/-- **Befund (§ 422 Abs 1):** Stehen Eigentum, Stamm und schonender Schnitt fest, sagt das Bild ‚Sie dürfen schneiden‘ genau dann, wenn auch `schnittErlaubnis` es sagt (die Schutzantwort trägt beide). -/
theorem aeste_wie_modell :
    ∀ l ∈ alleA, l.eigentuemer = .ja → l.stammNachbar = .ja → l.schonend = .ja →
      (auswerten l aesteBaum ∈ [BlattA.haelfte, .selbstKosten, .kostenOffen] ↔
        schnittErlaubnis (aesteVon l) = .erlaubtFachgerechtUndSchonend) := by
  decide +kernel

/-- **Befund:** Ohne Eigentum, ohne sicheren Stamm beim Nachbarn oder ohne schonenden Schnitt vom eigenen Grund sagt das Bild nie, man dürfe schneiden. -/
theorem aeste_nur_mit_allen_weichen :
    ∀ l ∈ alleA, auswerten l aesteBaum ∈ [BlattA.haelfte, .selbstKosten, .kostenOffen] →
      l.eigentuemer = .ja ∧ l.stammNachbar = .ja ∧ l.schonend = .ja := by
  decide +kernel

/-- **Befund:** Steht nicht sicher fest, dass keine Schutzregel greift, sagt das Bild nie, man dürfe schneiden. -/
theorem aeste_schutz_ungeklaert :
    ∀ l ∈ alleA, l.schutzfrei ≠ .ja → auswerten l aesteBaum ∉ [BlattA.haelfte, .selbstKosten, .kostenOffen] := by
  decide +kernel

/-- **Befund (§ 422 Abs 2):** ‚Die Hälfte‘ steht im Bild genau bei Schaden oder offenbarer Gefahr, wie im Modell; ohne beides zahlt der Nachbar nichts. -/
theorem aeste_kosten :
    auswerten ⟨.ja, .ja, .ja, .ja, .ja⟩ aesteBaum = .haelfte ∧ auswerten ⟨.ja, .ja, .ja, .ja, .nein⟩ aesteBaum = .selbstKosten ∧
    kostenAnteilBaumeigentuemer 10000 true = 5000 ∧ kostenAnteilBaumeigentuemer 10000 false = 0 ∧ kostenAnteilBeeintraechtigter 10000 false = 10000 := by
  decide +kernel

/-- **Befund (§§ 421, 828):** Das Grenzbaumbild folgt dem Modell des Eigentums am Stamm; ‚gehört Ihnen‘ sagt es nur, wenn der Grund sicher Ihnen allein gehört. -/
theorem grenzbaum_wie_modell (s : Stamm) (a : Wertung) :
    (auswerten ⟨s, a⟩ baumBaum = .mein ↔ baumEigentum s.gruende ([] : List Bool) = .allein false ∧ a = .ja) ∧
    (auswerten ⟨s, a⟩ baumBaum = .nichtAllein ↔ baumEigentum s.gruende ([] : List Bool) = .allein false ∧ a ≠ .ja) ∧
    (auswerten ⟨s, a⟩ baumBaum = .nachbar ↔ baumEigentum s.gruende ([] : List Bool) = .allein true) ∧
    (auswerten ⟨s, a⟩ baumBaum = .gemein ↔ baumEigentum s.gruende ([] : List Bool) = .gemein [false, true]) ∧
    (auswerten ⟨s, a⟩ baumBaum = .unklar ↔ baumEigentum s.gruende ([] : List Bool) = .unbestimmt) := by
  cases s <;> cases a <;> decide

/-- **Befund (§ 828 Abs 1):** Sind nicht alle einverstanden und wird über den Anteil des anderen verfügt, darf der Teilhaber nicht allein. -/
theorem baum_gemeinsam_nicht_allein : AustrianLawLean.ABGB.Miteigentum.alleinVeraenderung false true = some false := by decide

/-- **Befund (§ 364 Abs 3, Art III):** Das Bild sagt ‚Klage möglich‘ genau dann, wenn Sie Eigentümer sind, es um Pflanzen im Boden geht, der Einigungsweg nach Art III genügt, keine Einigung in der Frist gelungen ist, drei Monate um sind, die Bestätigung vorliegt und das Modell den Anspruch nicht verneint. -/
theorem licht_wie_modell :
    ∀ l ∈ alleL, (auswerten l lichtBaum = .klage ↔ l.eigentuemer = .ja ∧ l.verwurzelt = .ja ∧ wegGenuegt l.weg = some true ∧
      klageZulaessig l.beginn l.einigung ≠ some false ∧ l.dreiMonate = .ja ∧ l.bestaetigung = .ja ∧
      lichtUntersagbar { entzugVonLichtOderLuft := true, ueberMassDesAbs2 := l.ueberMass, unzumutbar := l.unzumutbar } ≠ .nein) := by
  decide +kernel

/-- **Befund (§ 364 Abs 3):** ‚Sie müssen den Schatten hinnehmen‘ steht nur dort, wo auch das Modell den Anspruch verneint. -/
theorem licht_dulden_wie_modell :
    ∀ l ∈ alleL, auswerten l lichtBaum = .dulden →
      lichtUntersagbar { entzugVonLichtOderLuft := true, ueberMassDesAbs2 := l.ueberMass, unzumutbar := l.unzumutbar } = .nein := by
  decide +kernel

/-- **Befund (Art III Z 1, 2 und 4):** Jede Lage, die zur Klage führt, hat einen zulässigen Einigungsweg, keine Einigung in der Frist, drei Monate hinter sich und die Bestätigung; eine private Stelle führt nie zur Klage. -/
theorem licht_klage_nur_nach_schlichtung :
    ∀ l ∈ alleL, auswerten l lichtBaum = .klage →
      wegGenuegt l.weg = some true ∧ klageZulaessig l.beginn l.einigung ≠ some false ∧ l.dreiMonate = .ja ∧ l.bestaetigung = .ja ∧
      l.weg ≠ .schlichtungsstelle .andere true := by
  decide +kernel

/-- Die Immission, wie das Bild sie abfragt. -/
def immissionVon (l : LageI) : Immission :=
  { ueberOertlichemMass := l.ueberMass, wesentlicheBeeintraechtigung := l.wesentlich, unmittelbareZuleitung := l.zuleitung == .ja,
    genehmigteAnlage := l.genehmigt == .ja }

/-- **Befund (§ 364 Abs 2, § 364a):** Sagt das Bild ‚Unterlassung‘ oder ‚unzulässige Zuleitung‘, rechnet das Modell `unterlassung`; ‚nur Geld‘ entspricht `nurSchadenersatz`; ‚dulden‘ entspricht `dulden`. -/
theorem laerm_wie_modell :
    ∀ l ∈ alleI,
      (auswerten l laermBaum = .zuleitung → anspruchBeiImmission (immissionVon l) = .unterlassung) ∧
      (auswerten l laermBaum = .unterlassung → anspruchBeiImmission (immissionVon l) = .unterlassung) ∧
      (auswerten l laermBaum = .nurGeld → anspruchBeiImmission (immissionVon l) = .nurSchadenersatz) ∧
      (auswerten l laermBaum = .dulden → anspruchBeiImmission (immissionVon l) = .dulden) := by
  decide +kernel

/-- **Befund:** Die Weichen zur Unterlassung, zum Geld, zu den Auflagen, zur Anlage und zur Wertung (Eigentum, keine Zuleitung, nicht krank). -/
theorem laerm_unterlassung_vollstaendig :
    auswerten ⟨.ja, .nein, .nein, .ja, .ja, .nein, .ja⟩ laermBaum = .unterlassung ∧
    auswerten ⟨.ja, .nein, .nein, .ja, .ja, .ja, .ja⟩ laermBaum = .nurGeld ∧
    auswerten ⟨.ja, .nein, .nein, .ja, .ja, .ja, .offen⟩ laermBaum = .auflagenOffen ∧
    auswerten ⟨.ja, .nein, .nein, .ja, .ja, .offen, .ja⟩ laermBaum = .anlageOffen ∧
    auswerten ⟨.ja, .nein, .nein, .offen, .ja, .nein, .ja⟩ laermBaum = .wertungOffen := by
  decide +kernel

/-- **Befund (RS0112502):** Ist nicht sicher, dass die Störung nicht krank macht, sagt das Bild nie, man müsse sie hinnehmen. -/
theorem laerm_krank_nie_dulden :
    ∀ l ∈ alleI, l.krank ≠ .nein → auswerten l laermBaum ≠ .dulden := by
  decide +kernel

/-- **Befund (§ 364a):** ‚Nur Geld‘ sagt das Bild nur, wenn die Auflagen sicher eingehalten werden. -/
theorem laerm_nurGeld_nur_mit_auflagen :
    ∀ l ∈ alleI, auswerten l laermBaum = .nurGeld → l.auflagen = .ja ∧ l.genehmigt = .ja := by
  decide +kernel

/-- **Befund:** Jedes Blatt jedes Bildes ist erreichbar. -/
theorem nachbar_jedes_blatt :
    [Sorge.aeste, .schatten, .immission, .eigentum].map (auswerten · startBaum) = [.aeste, .schatten, .immission, .eigentum] ∧
    [(⟨.nein, .ja, .ja, .ja, .ja⟩ : LageA), ⟨.ja, .nein, .ja, .ja, .ja⟩, ⟨.ja, .ja, .nein, .ja, .ja⟩, ⟨.ja, .ja, .ja, .nein, .ja⟩,
      ⟨.ja, .ja, .ja, .ja, .ja⟩, ⟨.ja, .ja, .ja, .ja, .nein⟩, ⟨.ja, .ja, .ja, .ja, .offen⟩].map (auswerten · aesteBaum) =
        [.nichtEigentuemer, .grenze, .schutz, .fachbetrieb, .haelfte, .selbstKosten, .kostenOffen] ∧
    [(⟨.beiMir, .ja⟩ : LageB), ⟨.beiMir, .offen⟩, ⟨.beimNachbarn, .ja⟩, ⟨.grenze, .ja⟩, ⟨.unklar, .ja⟩].map (auswerten · baumBaum) =
      [.mein, .nichtAllein, .nachbar, .gemein, .unklar] ∧
    [(⟨.nein, .ja, .ja, .ja, .antragNachZpo true, ⟨2027, 1, 15⟩, none, .ja, .ja⟩ : LageL),
      ⟨.ja, .nein, .ja, .ja, .antragNachZpo true, ⟨2027, 1, 15⟩, none, .ja, .ja⟩,
      ⟨.ja, .ja, .nein, .ja, .antragNachZpo true, ⟨2027, 1, 15⟩, none, .ja, .ja⟩,
      ⟨.ja, .ja, .ja, .ja, .antragNachZpo false, ⟨2027, 1, 15⟩, none, .ja, .ja⟩,
      ⟨.ja, .ja, .ja, .ja, .antragNachZpo true, ⟨2027, 1, 15⟩, some ⟨2027, 4, 15⟩, .ja, .ja⟩,
      ⟨.ja, .ja, .ja, .ja, .antragNachZpo true, ⟨2027, 1, 15⟩, none, .offen, .ja⟩,
      ⟨.ja, .ja, .ja, .ja, .antragNachZpo true, ⟨2027, 1, 15⟩, none, .ja, .offen⟩,
      ⟨.ja, .ja, .ja, .ja, .antragNachZpo true, ⟨2027, 1, 15⟩, none, .ja, .ja⟩].map (auswerten · lichtBaum) =
        [.mieter, .nichtBaum, .dulden, .schlichten, .geeinigt, .warten, .bestaetigung, .klage] ∧
    [(⟨.nein, .nein, .nein, .ja, .ja, .nein, .ja⟩ : LageI), ⟨.ja, .ja, .nein, .ja, .ja, .nein, .ja⟩, ⟨.ja, .offen, .nein, .ja, .ja, .nein, .ja⟩,
      ⟨.ja, .nein, .ja, .ja, .ja, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein, .ja, .nein, .ja⟩, ⟨.ja, .nein, .nein, .offen, .ja, .nein, .ja⟩,
      ⟨.ja, .nein, .nein, .ja, .ja, .ja, .ja⟩, ⟨.ja, .nein, .nein, .ja, .ja, .ja, .nein⟩, ⟨.ja, .nein, .nein, .ja, .ja, .nein, .ja⟩,
      ⟨.ja, .nein, .nein, .ja, .ja, .offen, .ja⟩].map (auswerten · laermBaum) =
        [.mieter, .zuleitung, .zuleitungOffen, .gesundheit, .dulden, .wertungOffen, .nurGeld, .auflagenOffen, .unterlassung, .anlageOffen] := by
  decide +kernel

/-- Die vier Antworten zum Stamm führen zum jeweils benannten Kasten; ‚bei mir‘ zuerst zur Frage nach dem Alleineigentum. -/
theorem baum_antworten :
    (baumDiagramm.kanten.filter (fun k => decide (k.von = "b-stamm"))).map (fun k => (k.beschriftung, k.nach)) =
      [("bei mir", "b-eig"), ("beim\nNachbarn", "b-nachbar"), ("auf der\nGrenze", "b-gemein"), ("unklar", "b-unklar")] := by
  decide +kernel

theorem nachbar_anfang :
    (startDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["was"] ∧
    (aesteDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["a-eig"] ∧
    (baumDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["b-stamm"] ∧
    (lichtDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["l-eig"] ∧
    (laermDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["i-eig"] := by decide +kernel

theorem nachbar_offen_sichtbar :
    offeneGezeichnet BlattA.kasten [aesteBaum] = true ∧ offeneGezeichnet BlattB.kasten [baumBaum] = true ∧
    offeneGezeichnet BlattL.kasten [lichtBaum] = true ∧ offeneGezeichnet BlattI.kasten [laermBaum] = true := by decide +kernel

theorem nachbar_verlinkt : alleKnotenVerlinkt startDiagramm = true ∧ alleKnotenVerlinkt aesteDiagramm = true ∧ alleKnotenVerlinkt baumDiagramm = true ∧
    alleKnotenVerlinkt lichtDiagramm = true ∧ alleKnotenVerlinkt laermDiagramm = true := by decide +kernel

theorem nachbar_wohlgeformt : startDiagramm.Wohlgeformt ∧ aesteDiagramm.Wohlgeformt ∧ baumDiagramm.Wohlgeformt ∧ lichtDiagramm.Wohlgeformt ∧
    laermDiagramm.Wohlgeformt := by decide +kernel

theorem nachbar_pfeile_eindeutig :
    (startDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (aesteDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (baumDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (lichtDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (laermDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.ABGB.DiagrammNachbar
