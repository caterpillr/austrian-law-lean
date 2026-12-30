import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.ABGB.HaftungDritte
import AustrianLawLean.ABGB.Deliktsunfaehigkeit
import AustrianLawLean.ASVG.Dienstgeberhaftung

/-!
# Entscheidungsbaum ‚Jemand hat mir Schaden zugefügt: Wer haftet?‘, Teil 1: Verschulden, Tier, Gebäude, Weg

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0. ABGB (Gesetzesnummer `10001622`): § 1295 (`NOR12019037`), § 1296 (`NOR12019038`), § 1298
(`NOR12039264`), § 1304 (`NOR12019045`), § 1308 (`NOR12040746`), § 1309 (`NOR12019051`), § 1310 (`NOR12019052`), § 1313a (`NOR12019056`), § 1315
(`NOR12019058`), § 1319 (`NOR12019062`), § 1319a (`NOR12019063`), § 1320 (`NOR40216683`); ASVG § 333 (`NOR12093871`); StVO 1960 § 93 (`NOR40245693`).

Sieben Bilder: (1) Wodurch ist der Schaden entstanden? (2) Verschulden: wer muss was beweisen? (3) Helfer. (4) Kinder und Menschen ohne
Vernunft. (5) Tier. (6) Gebäude. (7) Weg, Gehsteig, Schnee. Die Gefährdungshaftungen und die Amtshaftung stehen in `ABGB.DiagrammSchadenSonder`.

## Rechtsprechung

Nur die Rechtssätze gelesen (abgefragt am 30. Dezember 2026): OGH RS0023459 (§ 1319a betrifft nicht vertraglich übernommene Pflichten, dann haftet auch leichte
Fahrlässigkeit), RS0114743 (bei der Vignettenmaut gilt die Grenze der groben Fahrlässigkeit nicht), RS0030023 (wer nach § 93 StVO räumen muss, ist nicht Halter im Sinn
des § 1319a und haftet auch für leichte Fahrlässigkeit), RS0027561 (§ 93 Abs 1 StVO ist ein Schutzgesetz). Zu §§ 1308 bis 1310 siehe `ABGB.Deliktsunfaehigkeit`
(RS0026937, RS0027314, RS0027339).

## Befunde

* **Befund:** Bei einer vertraglichen oder gesetzlichen Pflicht muss die andere Seite beweisen, dass sie nichts dafür kann (`haftung_beweislast_wie_modell`).
* **Befund:** Beim Tier muss der Halter beweisen, dass er richtig verwahrt hat; wer das Tier gereizt hat, haftet auch ohne Halter zu sein (`haftung_tier_wie_modell`).
* **Befund:** Der Wegehalter haftet ohne Vertrag nur bei grober Fahrlässigkeit oder Vorsatz (`haftung_weg_wie_modell`).

## Annahmen

* Ob eine Verwahrung genügt, ein Weg mangelhaft ist, ein Verhalten sorgfältig war oder ein Anlass „geradezu“ gegeben wurde, sind Wertungen und bleiben offen.
* Die Frage zum Arbeitsunfall ist enger als § 333 ASVG: Nur Ansprüche gegen Arbeitgeber, Vertreter und Aufseher wegen Körperverletzung sind beschränkt.

## Nicht modelliert

Höhe von Schmerzengeld und Ersatz, Haftung von Kindergärten und Schulen, § 1311 (Schutzgesetze) als eigene Weiche, Haftung mehrerer (§§ 1301, 1302), Gastwirte, Reisehaftung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wer haftet? Verschulden, Helfer, Kinder, Tier, Gebäude, Weg als Entscheidungsbäume (§§ 1295 bis 1320 ABGB, § 93 StVO, § 333 ASVG) | `haftung_beweislast_wie_modell`, `haftung_tier_wie_modell`, `haftung_gebaeude_wie_modell`, `haftung_weg_wie_modell`, `haftung_kinder_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.DiagrammSchaden

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def lS (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Schadenersatz (`AustrianLawLean.ABGB.Schadenersatz ++ n)
def lH (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.HaftungDritte (`AustrianLawLean.ABGB.HaftungDritte ++ n)
def lK (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Deliktsunfaehigkeit (`AustrianLawLean.ABGB.Deliktsunfaehigkeit ++ n)
def lA : String := docs `AustrianLawLean.ASVG.Dienstgeberhaftung `AustrianLawLean.ASVG.Dienstgeberhaftung.ergebnis

/-! ## Bild 1: Wodurch ist der Schaden entstanden? -/

/-- Was man über die Ursache weiß. -/
structure Lage where
  arbeitgeber : Wertung
  kfz : Wertung
  tier : Wertung
  gebaeude : Wertung
  weg : Wertung
  produkt : Wertung
  amt : Wertung

inductive Blatt where
  | arbeit
  | kfz
  | tier
  | gebaeude
  | weg
  | produkt
  | amt
  | verschulden
  deriving DecidableEq, Repr

def startBaum : Baum Lage Blatt :=
  .fragen2 "arbeit" "Verletzt bei der\nArbeit, und soll Ihr\nArbeitgeber, sein\nVertreter oder ein\nAufseher daran schuld\nsein?" Lage.arbeitgeber "NOR12093871" lA .verschulden
    (.blatt .arbeit)
    (.fragen2 "kfz" "Passiert beim Fahren\neines Autos,\nMotorrads, Mopeds\n(oder Zugs)?" Lage.kfz "NOR12026255" (docs `AustrianLawLean.EKHG.Haftung `AustrianLawLean.EKHG.Haftung.anwendbar) .verschulden
      (.blatt .kfz)
      (.fragen2 "tier" "Hat ein Tier den\nSchaden verursacht?" Lage.tier "NOR40216683" (lH `haftungTier) .verschulden
        (.blatt .tier)
        (.fragen2 "gebaeude" "Ist von einem Gebäude\noder Bauwerk etwas\neingestürzt oder\nabgefallen?" Lage.gebaeude "NOR12019062" (lH `haftungGebaeude) .verschulden
          (.blatt .gebaeude)
          (.fragen2 "weg" "Lag es am Zustand\neines Weges, einer\nStraße oder eines\nGehsteigs (auch Eis)?" Lage.weg "NOR12019063" (lH `haftungWegehalter) .verschulden
            (.blatt .weg)
            (.fragen2 "produkt" "Ist ein fehlerhaftes\nProdukt schuld?" Lage.produkt "NOR12036589" (docs `AustrianLawLean.PHG.Haftung `AustrianLawLean.PHG.Haftung.pruefe) .verschulden
              (.blatt .produkt)
              (.fragen2 "amt" "Hat eine Behörde, ein\nGericht, die Polizei\noder eine öffentliche\nSchule den Schaden\nbeim Vollzug\nverursacht?" Lage.amt "NOR40148282" (docs `AustrianLawLean.AHG.Haftung `AustrianLawLean.AHG.Haftung.pruefe) .verschulden
                (.blatt .amt) (.blatt .verschulden)))))))

def Blatt.kasten : Blatt → Kasten
  | .arbeit => ⟨"b-arbeit", "Körperschaden:\nArbeitgeber, Vertreter\nund Aufseher haften\nnur bei Vorsatz\n(Verkehrsunfall: bis\nzur\nVersicherungssumme).\nSachschaden, Kollegen\nohne Aufsicht und\nFremde: Bilder 2 bis 7\nbleiben. Siehe Baum\nArbeitsunfall.", .ende, "NOR12093871", lA⟩
  | .kfz => ⟨"b-kfz", "Halter haftet ohne\nVerschulden: Bild 8\nund 9. Daneben immer\nVerschulden (Bild 2)\nund die Versicherung\n(Seite Unfall). Melden\nSie den Unfall.", .ende, "NOR12026255", docs `AustrianLawLean.EKHG.Haftung `AustrianLawLean.EKHG.Haftung.haftender⟩
  | .tier => ⟨"b-tier", "Weiter: Bild Tier (5).\nAuch Verschulden (Bild\n2) kann gelten.", .ende, "NOR40216683", lH `haftungTier⟩
  | .gebaeude => ⟨"b-geb", "Weiter: Bild Gebäude\n(6). Auch ein Vertrag\n(Miete) kann helfen\n(Bild 2).", .ende, "NOR12019062", lH `haftungGebaeude⟩
  | .weg => ⟨"b-weg", "Weiter: Bild Weg und\nEis (7).", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .produkt => ⟨"b-prod", "Weiter: Bild 10. Auch\nGewährleistung und\nVerschulden prüfen.", .ende, "NOR12036589", docs `AustrianLawLean.PHG.Haftung `AustrianLawLean.PHG.Haftung.pruefe⟩
  | .amt => ⟨"b-amt", "Weiter: Bild 11.\nLaufende Fristen für\nRechtsmittel zuerst\neinhalten!", .ende, "NOR40148282", docs `AustrianLawLean.AHG.Haftung `AustrianLawLean.AHG.Haftung.pruefe⟩
  | .verschulden => ⟨"b-versch", "Verschulden (Bild 2):\nSchadenersatz von dem,\nder den Schaden\nschuldhaft verursacht\nhat. Kinder: Bild 4.\nHelfer: Bild 3.\nSchreiben Sie ihn an,\nmit Datum, Fotos und\nZeugen.", .ende, "NOR12019037", lS `pruefe⟩

def startDiagramm : Diagramm :=
  zeichnen "Wodurch ist der Schaden entstanden? Mehreres kann zugleich gelten.\nSie sollen selbst zahlen? Nichts anerkennen, sofort Ihrer Haftpflichtversicherung melden." Blatt.kasten startBaum

/-! ## Bild 2: Verschulden: wer muss was beweisen? -/

structure LageV where
  pflicht : Wertung
  nurGrob : Wertung
  mitschuld : Wertung

inductive BlattV where
  | entlastung
  | entlastungGrob
  | klaeger
  | klaegerTeil
  | entlastungTeil
  | offen
  deriving DecidableEq, Repr

def verschuldenBaum : Baum LageV BlattV :=
  .fragen3 "pflicht" "Hat die Person eine\nPflicht verletzt, die\nsie Ihnen gegenüber\nhat: aus einem Vertrag\n(Kauf, Miete, Auftrag,\nFahrt) oder aus dem\nGesetz?" LageV.pflicht "NOR12039264" (lS `verschuldenGilt)
    (.fragen2 "grob" "Haftet sie laut\nVertrag nur für grobe\nFahrlässigkeit?" LageV.nurGrob "NOR12039264" (lS `verschuldenGiltNurGrob) .offen
      (.blatt .entlastungGrob)
      (.fragen2 "eigen1" "Haben Sie selbst mit\nzu dem Schaden\nbeigetragen?" LageV.mitschuld "NOR12019045" (lS `ersatz) .offen
        (.blatt .entlastungTeil) (.blatt .entlastung)))
    (.fragen2 "eigen2" "Haben Sie selbst mit\nzu dem Schaden\nbeigetragen?" LageV.mitschuld "NOR12019045" (lS `ersatz) .offen
      (.blatt .klaegerTeil) (.blatt .klaeger))
    (.blatt .offen)

def BlattV.kasten : BlattV → Kasten
  | .entlastung => ⟨"entl", "Sie beweisen Schaden\nund Verletzung. Die\nandere Seite muss\nbeweisen, dass sie\nnichts dafür kann.\nErsatz verlangen,\nschriftlich mit Frist.", .ende, "NOR12039264", lS `verschuldenGilt⟩
  | .entlastungGrob => ⟨"entlg", "Die andere Seite muss\nbeweisen, dass es\nnicht grob fahrlässig\nwar. Ob die Klausel\ngilt, hängt vom\nVertrag ab (bei\nVerbrauchern oft\nnicht): prüfen lassen.", .ende, "NOR12039264", lS `verschuldenGiltNurGrob⟩
  | .klaeger => ⟨"klaeger", "Sie müssen Schaden,\nUrsache,\nRechtswidrigkeit und\nVerschulden beweisen.\nSichern Sie jetzt\nFotos, Zeugen,\nArztbericht.", .ende, "NOR12019038", lS `verschuldenGilt⟩
  | .klaegerTeil => ⟨"klaegert", "Sie beweisen auch das\nVerschulden. Bei\nMitschuld wird der\nSchaden geteilt, sonst\nje zur Hälfte, wenn\nsich das Verhältnis\nnicht bestimmen lässt.\nSie verlieren nicht\nalles.", .ende, "NOR12019045", lS `ersatz⟩
  | .entlastungTeil => ⟨"entlt", "Die andere Seite muss\nsich entlasten. Ihre\nMitschuld mindert den\nErsatz (Anteile, im\nZweifel je die\nHälfte). Sie verlieren\nnicht alles.", .ende, "NOR12019045", lS `ersatz⟩
  | .offen => ⟨"offen", "Offen: Rechnen Sie\ndamit, dass Sie alles\nbeweisen müssen.\nSammeln Sie Beweise,\nfragen Sie beim\nGericht (Amtstag), bei\nArbeiterkammer oder\nAnwalt.", .ende, "NOR12019037", lS `pruefe⟩

def verschuldenDiagramm : Diagramm :=
  zeichnen "Verschulden: Wer muss beweisen?\nAuch ohne Vertrag haftet, wer rechtswidrig und schuldhaft schadet." BlattV.kasten verschuldenBaum

/-! ## Bild 3: Helfer -/

structure LageG where
  fuerAndere : Wertung
  vertrag : Wertung
  untuechtig : Wertung

inductive BlattG where
  | wieEigenes
  | untuechtig
  | selbst
  | direkt
  | offen
  deriving DecidableEq, Repr

def helferBaum : Baum LageG BlattG :=
  .fragen2 "helfer" "Hat die Person, die\nden Schaden gemacht\nhat, für jemand\nanderen gearbeitet?" LageG.fuerAndere "NOR12019056" (lH `zugerechnetesVerschulden) .offen
    (.fragen2 "vpfl" "Schuldet Ihnen dieser\nandere eine Leistung\n(Vertrag, Auftrag)?" LageG.vertrag "NOR12019056" (lH `zugerechnetesVerschulden) .offen
      (.blatt .wieEigenes)
      (.fragen3 "untuechtig" "War die Person\nuntüchtig, oder wusste\nder andere, dass sie\ngefährlich ist?" LageG.untuechtig "NOR12019058" (lH `haftungBesorgungsgehilfe)
        (.blatt .untuechtig) (.blatt .selbst) (.blatt .offen)))
    (.blatt .direkt)

def BlattG.kasten : BlattG → Kasten
  | .wieEigenes => ⟨"wie", "Der Vertragspartner\nhaftet für den Helfer\nwie für sich selbst.\nEr muss sich\nentlasten.", .ende, "NOR12019056", lH `zugerechnetesVerschulden⟩
  | .untuechtig => ⟨"untue", "Er haftet für die\nPerson, die für ihn\narbeitet. Sie beweisen\ndie Untüchtigkeit oder\ndas Wissen.", .ende, "NOR12019058", lH `haftungBesorgungsgehilfe⟩
  | .selbst => ⟨"selbst", "So haftet er nicht.\nDie Person selbst kann\nhaften (Bild 2), oder\ner selbst, wenn er\nschlecht ausgewählt\noder nicht\nbeaufsichtigt hat.\nTier, Gebäude, Kfz\nhaben eigene Regeln.", .ende, "NOR12019058", lH `haftungBesorgungsgehilfe⟩
  | .direkt => ⟨"direkt", "Dann haftet die Person\nselbst, wenn sie\nrechtswidrig und\nschuldhaft gehandelt\nhat (Bild 2).", .ende, "NOR12019037", lS `pruefe⟩
  | .offen => ⟨"offen", "Offen: Schreiben Sie\ndie Person und den,\nfür den sie gearbeitet\nhat, beide an und\nlassen Sie prüfen.\nFrist beachten.", .ende, "NOR12019056", lH `zugerechnetesVerschulden⟩

def helferDiagramm : Diagramm :=
  zeichnen "Jemand arbeitet für einen anderen und richtet Schaden an." BlattG.kasten helferBaum

/-! ## Bild 4: Kinder und Menschen ohne Vernunft -/

structure LageK where
  unmuendig : Wertung
  veranlasst : Wertung
  aufsicht : Wertung

inductive BlattK where
  | provoziert
  | aufsicht
  | billig
  | aelter
  | offen
  deriving DecidableEq, Repr

def kinderBaum : Baum LageK BlattK :=
  .fragen2 "unm" "War die Person unter\n14 Jahre alt oder\nnicht bei Vernunft?" LageK.unmuendig "NOR12040746" (lK `Lage.ausgeschlossen) .offen
    (.fragen2 "veranl" "Haben Sie das\nVerhalten selbst durch\nIhr Verschulden\nherausgefordert\n(gereizt,\nangegriffen)?" LageK.veranlasst "NOR12040746" (lK `Lage.ausgeschlossen) .offen
      (.blatt .provoziert)
      (.fragen3 "aufs" "Wurde das Kind\nschlecht\nbeaufsichtigt?\n(Eltern, Lehrer,\nBetreuer)" LageK.aufsicht "NOR12019051" (lK `anspruch1309)
        (.blatt .aufsicht) (.blatt .billig) (.blatt .offen)))
    (.blatt .aelter)

def BlattK.kasten : BlattK → Kasten
  | .provoziert => ⟨"prov", "Offen: Dann kann der\nErsatz wegfallen. Nach\nGerichten nur, wenn\nSie das Verhalten\ngeradezu veranlasst\nhaben, sonst wird\ngeteilt. Anspruch\nanmelden und beraten.", .ende, "NOR12040746", lK `Lage.ausgeschlossen⟩
  | .aufsicht => ⟨"aufsp", "Die Aufsichtsperson\nhaftet. Sie beweisen\ndie Versäumnisse, sie\nbeweist, dass sie\nnichts dafür kann.", .ende, "NOR12019051", lK `anspruch1309⟩
  | .billig => ⟨"billig", "Dann kann das Gericht\ndas Kind selbst ganz\noder teilweise\nverpflichten: Einsicht\nund Vermögen zählen.\nDie\nHaushaltsversicherung\nder Familie fragen.", .ende, "NOR12019052", lK `anspruch1310⟩
  | .aelter => ⟨"aelter", "Ab 14 haftet die\nPerson meist selbst\nnach Verschulden (Bild\n2). Die Eltern haften\ndann nicht wegen\nverletzter Aufsicht.", .ende, "NOR12019051", lK `anspruch1309⟩
  | .offen => ⟨"koffen", "Offen: Anspruch bei\nEltern und ihrer\nHaushaltsversicherung\nanmelden, Frist\nbeachten, beraten.", .ende, "NOR12019051", lK `anspruch1309⟩

def kinderDiagramm : Diagramm :=
  zeichnen "Ein Kind oder ein Mensch ohne Vernunft hat den Schaden gemacht." BlattK.kasten kinderBaum

/-! ## Bild 5: Tier -/

structure LageT where
  angetrieben : Wertung
  alm : Wertung
  verwahrt : Wertung

inductive BlattT where
  | taeter
  | halterNein
  | halter
  | halterOffen
  deriving DecidableEq, Repr

def tierBaum : Baum LageT BlattT :=
  .fragen2 "reiz" "Hat jemand das Tier\nangetrieben, gereizt\noder schlecht\nverwahrt? (auch ein\nFremder)" LageT.angetrieben "NOR40216683" (lH `haftungTier) .halterOffen
    (.blatt .taeter)
    (.fragen2 "alm" "War es ein Weidetier\nauf Alm oder Weide?" LageT.alm "NOR40216683" (lH `haftungTier) .halterOffen
      (.fragen3 "stand" "Beweist der Halter,\ndass er richtig\nverwahrt hat?\nAnerkannte Standards\nder Tierhaltung\nzählen; Besucher\nmüssen auch selbst\naufpassen." LageT.verwahrt "NOR40216683" (lH `haftungTier)
        (.blatt .halterNein) (.blatt .halter) (.blatt .halterOffen))
      (.fragen3 "beweis" "Beweist der Halter,\ndass er für die nötige\nVerwahrung oder\nAufsicht gesorgt hat?" LageT.verwahrt "NOR40216683" (lH `haftungTier)
        (.blatt .halterNein) (.blatt .halter) (.blatt .halterOffen)))

def BlattT.kasten : BlattT → Kasten
  | .taeter => ⟨"taeter", "Diese Person haftet,\nauch wenn sie das Tier\nnicht hält. Auch den\nHalter können Sie\nbelangen, wenn er die\nVerwahrung nicht\nbeweist.", .ende, "NOR40216683", lH `haftungTier⟩
  | .halterNein => ⟨"halter-nein", "Der Halter des Tieres\nhaftet so nicht. Seine\nBeweise prüfen, Zeugen\nsuchen. Andere\nSchuldige bleiben\n(Bild 2).", .ende, "NOR40216683", lH `haftungTier⟩
  | .halter => ⟨"halter-ja", "Der Halter haftet, weil\ner die Verwahrung\nnicht beweist. Melden\nSie den Fall seiner\nHaftpflicht- oder\nTierhalter-\nversicherung. Mitschuld\nkürzt nur.", .ende, "NOR40216683", lH `haftungTier⟩
  | .halterOffen => ⟨"halter-offen", "Offen: Anspruch beim\nHalter und seiner\nVersicherung anmelden.\nDer Halter muss die\nVerwahrung beweisen.\nZeugen suchen, nichts\nabfinden lassen,\nberaten.", .ende, "NOR40216683", lH `haftungTier⟩

def tierDiagramm : Diagramm :=
  zeichnen "Ein Tier hat den Schaden gemacht. Unsicher? Halter anschreiben, beraten.\nDie Pflichten beim Hund stehen auf der Seite Hunde." BlattT.kasten tierBaum

/-! ## Bild 6: Gebäude -/

structure LageB where
  abgeloest : Wertung
  mangel : Wertung
  sorgfalt : Wertung

inductive BlattB where
  | keinTatbestand
  | frei
  | haftet
  | offen
  deriving DecidableEq, Repr

def gebaeudeBaum : Baum LageB BlattB :=
  .fragen2 "ein" "Sind Teile eingestürzt\noder abgefallen (Dach,\nBalkon, Ziegel, Zaun,\nGerüst)?" LageB.abgeloest "NOR12019062" (lH `haftungGebaeude) .offen
    (.fragen3 "mangel" "War der schlechte\nZustand des Bauwerks\ndie Ursache?" LageB.mangel "NOR12019062" (lH `haftungGebaeude)
      (.fragen3 "sorg" "Beweist der Besitzer,\ndass er alle nötige\nSorgfalt gegen die\nGefahr angewendet hat?" LageB.sorgfalt "NOR12019062" (lH `haftungGebaeude)
        (.blatt .frei) (.blatt .haftet) (.blatt .offen))
      (.blatt .keinTatbestand) (.blatt .offen))
    (.blatt .keinTatbestand)

def BlattB.kasten : BlattB → Kasten
  | .keinTatbestand => ⟨"geb-kein", "Die Haftung für\nBauwerke passt nicht.\nVerschulden (Bild 2),\nVertrag mit dem\nVermieter, Schnee und\nEis (Bild 7) prüfen.", .ende, "NOR12019062", lH `haftungGebaeude⟩
  | .frei => ⟨"geb-frei", "So haftet der Besitzer\nnicht. Andere\nSchuldige bleiben, z.\nB. die Baufirma (Bild\n2), und Verträge.", .ende, "NOR12019062", lH `haftungGebaeude⟩
  | .haftet => ⟨"geb-haftet", "Der Besitzer des\nBauwerks haftet. Seine\nVersicherung melden.\nFotos vom Schaden und\nvom Bauwerk machen.", .ende, "NOR12019062", lH `haftungGebaeude⟩
  | .offen => ⟨"geb-offen", "Offen: Fotos, Zeugen\nund Gutachten sichern,\nBesitzer und\nVersicherung\nanschreiben, beraten.", .ende, "NOR12019062", lH `haftungGebaeude⟩

def gebaeudeDiagramm : Diagramm :=
  zeichnen "Etwas fällt von einem Gebäude oder Bauwerk." BlattB.kasten gebaeudeBaum

/-! ## Bild 7: Weg, Gehsteig, Schnee -/

structure LageW where
  gehsteig : Wertung
  vertrag : Wertung
  verboten : Wertung
  mangel : Wertung
  grob : Wertung

inductive BlattW where
  | anrainer
  | vertrag
  | verboten
  | halter
  | keinMangel
  | leicht
  | offen
  deriving DecidableEq, Repr

def wegBaum : Baum LageW BlattW :=
  .fragen2 "eis" "Schnee oder Eis auf\ndem Gehsteig oder\nGehweg im Ortsgebiet,\nneben einem Haus oder\nGrundstück?" LageW.gehsteig "NOR40245693" (lH `haftungWegehalter) .offen
    (.blatt .anrainer)
    (.fragen2 "vertr" "Haben Sie für den Weg\nbezahlt (Maut,\nEintritt) oder besteht\nsonst ein Vertrag mit\ndem Betreiber?" LageW.vertrag "NOR12019063" (lH `haftungWegehalter) .offen
      (.blatt .vertrag)
      (.fragen2 "verb" "War die Benützung\nerkennbar verboten\n(Schild, Schranke, Art\ndes Weges)?" LageW.verboten "NOR12019063" (lH `haftungWegehalter) .offen
        (.blatt .verboten)
        (.fragen3 "wmangel" "War der Weg für seine\nArt mangelhaft\nbetreut?" LageW.mangel "NOR12019063" (lH `haftungWegehalter)
          (.fragen3 "grobw" "Hat der Halter oder\nseine Leute das grob\nfahrlässig oder\nabsichtlich\nverschuldet?" LageW.grob "NOR12019063" (lH `haftungWegehalter)
            (.blatt .halter) (.blatt .leicht) (.blatt .offen))
          (.blatt .keinMangel) (.blatt .offen))))

def BlattW.kasten : BlattW → Kasten
  | .anrainer => ⟨"anrainer", "Räumen und streuen: 6\nbis 22 Uhr, der\nEigentümer (oder wer\nes übernommen hat).\nVerletzt er das,\nhaftet er schon bei\nleichtem Verschulden.\nFotos, Uhrzeit,\nZeugen. Auch den\nHalter prüfen.", .ende, "NOR40245693", lH `haftungWegehalter⟩
  | .vertrag => ⟨"weg-vertrag", "Der Vertrag geht vor:\nDer Betreiber haftet\nschon bei leichtem\nVerschulden und muss\nsich entlasten (Bild\n2).", .ende, "NOR12019063", lS `verschuldenGilt⟩
  | .verboten => ⟨"weg-verboten", "Gegen den Halter hilft\nder Wegmangel dann\nnicht. Andere\nSchuldige bleiben\n(Bild 2).", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .halter => ⟨"weg-haftet", "Der Halter des Weges\nhaftet (Personen- und\nSachschäden). Seine\nVersicherung melden.", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .leicht => ⟨"weg-leicht", "So haftet der Halter\nnicht, wenn es nur\nleichte Fahrlässigkeit\nwar. Anrainerpflicht,\nVertrag und andere\nSchuldige bleiben.", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .keinMangel => ⟨"weg-ok", "Ohne mangelhaften\nZustand haftet der\nHalter so nicht.\nAnrainer oder andere\nSchuldige prüfen.", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .offen => ⟨"woffen", "Offen: Was am Weg\nzumutbar war, ist eine\nWertung. Fotos und\nZeugen sichern, Halter\nanschreiben, beraten.", .ende, "NOR12019063", lH `haftungWegehalter⟩

def wegDiagramm : Diagramm :=
  zeichnen "Gestürzt oder Schaden auf einem Weg.\nUnsicher? Halter und Anrainer anschreiben." BlattW.kasten wegBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Bei einer Pflicht aus Vertrag oder Gesetz sagt der Baum ‚die andere Seite muss sich entlasten‘ genau bei `verschuldenGilt` ohne gelungene Beweise (§ 1298); ohne Pflicht trägt der Geschädigte die Beweislast (§ 1296). -/
theorem haftung_beweislast_wie_modell :
    auswerten ⟨.ja, .nein, .nein⟩ verschuldenBaum = .entlastung ∧ Schadenersatz.verschuldenGilt true false false = true ∧
    auswerten ⟨.nein, .nein, .nein⟩ verschuldenBaum = .klaeger ∧ Schadenersatz.verschuldenGilt false false false = false ∧
    auswerten ⟨.ja, .ja, .nein⟩ verschuldenBaum = .entlastungGrob ∧ Schadenersatz.verschuldenGiltNurGrob false false = true ∧
    Schadenersatz.verschuldenGiltNurGrob false true = false := by
  decide

/-- **Satz:** Wird geteilt, ist der Ersatz bei unbestimmtem Verhältnis die Hälfte; der Baum führt dann in die Kästen mit ‚Mitschuld mindert‘ und nicht zum Ausschluss. -/
theorem haftung_mitschuld_wie_modell (n : Nat) :
    auswerten ⟨.ja, .nein, .ja⟩ verschuldenBaum = .entlastungTeil ∧ auswerten ⟨.nein, .nein, .ja⟩ verschuldenBaum = .klaegerTeil ∧
    Schadenersatz.ersatz n none + Schadenersatz.eigenanteil n none = n :=
  ⟨rfl, rfl, (Schadenersatz.mitverschulden_summe n none).1⟩

/-- **Satz:** Bild 3 folgt den Gehilfenregeln: bei einer Verbindlichkeit wird das Verschulden zugerechnet, ohne sie nur bei Untüchtigkeit oder wissentlicher Gefährlichkeit. -/
theorem haftung_helfer_wie_modell (g : Schadenersatz.Verschuldensgrad) :
    auswerten ⟨.ja, .ja, .nein⟩ helferBaum = .wieEigenes ∧ HaftungDritte.zugerechnetesVerschulden true g = g ∧
    auswerten ⟨.ja, .nein, .ja⟩ helferBaum = .untuechtig ∧ HaftungDritte.haftungBesorgungsgehilfe true false true = .haftet ∧
    auswerten ⟨.ja, .nein, .nein⟩ helferBaum = .selbst ∧ HaftungDritte.haftungBesorgungsgehilfe false false true = .keinTatbestand := by
  refine ⟨rfl, ?_, rfl, rfl, rfl, rfl⟩
  simp [HaftungDritte.zugerechnetesVerschulden]

/-- **Satz:** Bild 4: Der Kasten ‚Aufsicht haftet‘ und der Kasten ‚Billigkeit‘ entsprechen §§ 1309 und 1310, für beide Lesarten zur Herausforderung, wenn nicht herausgefordert wurde. -/
theorem haftung_kinder_wie_modell (l : Deliktsunfaehigkeit.LesartVeranlassung) (w : Wertung) :
    let f : Deliktsunfaehigkeit.Lage := ⟨true, false, false, w, false⟩
    (auswerten ⟨.ja, .nein, w⟩ kinderBaum = .aufsicht ↔ Deliktsunfaehigkeit.anspruch1309 l f = .ja) ∧
    (auswerten ⟨.ja, .nein, w⟩ kinderBaum = .billig ↔ Deliktsunfaehigkeit.anspruch1310 l f = .ja) := by
  cases l <;> cases w <;> decide

/-- **Satz:** Bild 5 folgt `haftungTier`: Wer reizt, haftet; der Halter haftet ohne den Beweis der Verwahrung und nicht mit ihm. -/
theorem haftung_tier_wie_modell (b alm : Bool) :
    (auswerten ⟨.nein, .ofBool alm, .ofBool b⟩ tierBaum = .halter ↔ HaftungDritte.haftungTier ⟨true, false, true, b⟩ = .haftet) ∧
    (auswerten ⟨.nein, .ofBool alm, .ofBool b⟩ tierBaum = .halterNein ↔ HaftungDritte.haftungTier ⟨true, false, true, b⟩ = .entfaellt) ∧
    (auswerten ⟨.ja, .ofBool alm, .ofBool b⟩ tierBaum = .taeter ∧ HaftungDritte.haftungTier ⟨true, true, false, false⟩ = .haftet) := by
  cases b <;> cases alm <;> decide

/-- **Satz:** Bild 6 folgt `haftungGebaeude` für alle Antworten ohne ‚unklar‘. -/
theorem haftung_gebaeude_wie_modell (a m s : Bool) :
    (auswerten ⟨.ofBool a, .ofBool m, .ofBool s⟩ gebaeudeBaum = .haftet ↔ HaftungDritte.haftungGebaeude a m s = .haftet) ∧
    (auswerten ⟨.ofBool a, .ofBool m, .ofBool s⟩ gebaeudeBaum = .frei ↔ HaftungDritte.haftungGebaeude a m s = .entfaellt) ∧
    (auswerten ⟨.ofBool a, .ofBool m, .ofBool s⟩ gebaeudeBaum = .keinTatbestand ↔ HaftungDritte.haftungGebaeude a m s = .keinTatbestand) := by
  cases a <;> cases m <;> cases s <;> decide

/-- **Satz:** Bild 7 ohne Vertrag folgt `haftungWegehalter`: Halter nur bei Mangel, erlaubter Benützung und grobem Verschulden. -/
theorem haftung_weg_wie_modell (verb m : Bool) (g : Schadenersatz.Verschuldensgrad) :
    auswerten ⟨.nein, .nein, .ofBool verb, .ofBool m, .ofBool g.mindestensGrob⟩ wegBaum = .halter ↔
      HaftungDritte.haftungWegehalter m g verb = .haftet := by
  cases verb <;> cases m <;> cases g <;> decide

/-- **Satz:** Beim Arbeitsunfall mit Körperverletzung durch den Arbeitgeber ohne Vorsatz (kein Verkehrsmittel) verneint das Modell den Ersatz (§ 333 ASVG), bei Sachschaden nicht; der Baum nennt beides im selben Kasten. -/
theorem haftung_arbeit_wie_modell :
    auswerten ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ startBaum = .arbeit ∧
    ASVG.Dienstgeberhaftung.ergebnis ⟨.koerper, true, .dienstgeber, .leicht, false⟩ 1000 0 0 = .keinErsatz ∧
    ASVG.Dienstgeberhaftung.ergebnis ⟨.sache, true, .dienstgeber, .leicht, false⟩ 1000 0 0 = .allgemeineRegeln none := by
  decide

/-! ## Pflichtsätze -/

theorem haftung_blaetter_erreichbar :
    [(⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.nein, .ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .nein, .nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .ja, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · startBaum) =
      [.arbeit, .kfz, .tier, .gebaeude, .weg, .produkt, .amt, .verschulden] ∧
    [(⟨.ja, .nein, .nein⟩ : LageV), ⟨.ja, .ja, .nein⟩, ⟨.nein, .nein, .nein⟩, ⟨.nein, .nein, .ja⟩, ⟨.ja, .nein, .ja⟩, ⟨.offen, .nein, .nein⟩].map (auswerten · verschuldenBaum) =
      [.entlastung, .entlastungGrob, .klaeger, .klaegerTeil, .entlastungTeil, .offen] ∧
    [(⟨.ja, .ja, .nein⟩ : LageG), ⟨.ja, .nein, .ja⟩, ⟨.ja, .nein, .nein⟩, ⟨.nein, .nein, .nein⟩, ⟨.ja, .nein, .offen⟩].map (auswerten · helferBaum) =
      [.wieEigenes, .untuechtig, .selbst, .direkt, .offen] ∧
    [(⟨.ja, .ja, .nein⟩ : LageK), ⟨.ja, .nein, .ja⟩, ⟨.ja, .nein, .nein⟩, ⟨.nein, .nein, .nein⟩, ⟨.ja, .nein, .offen⟩].map (auswerten · kinderBaum) =
      [.provoziert, .aufsicht, .billig, .aelter, .offen] ∧
    [(⟨.ja, .nein, .nein⟩ : LageT), ⟨.nein, .nein, .ja⟩, ⟨.nein, .nein, .nein⟩, ⟨.nein, .ja, .offen⟩, ⟨.offen, .nein, .nein⟩].map (auswerten · tierBaum) =
      [.taeter, .halterNein, .halter, .halterOffen, .halterOffen] ∧
    [(⟨.ja, .nein, .nein⟩ : LageB), ⟨.ja, .ja, .ja⟩, ⟨.ja, .ja, .nein⟩, ⟨.ja, .offen, .nein⟩].map (auswerten · gebaeudeBaum) =
      [.keinTatbestand, .frei, .haftet, .offen] ∧
    [(⟨.ja, .nein, .nein, .nein, .nein⟩ : LageW), ⟨.nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .ja⟩,
      ⟨.nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .offen, .nein⟩].map (auswerten · wegBaum) =
      [.anrainer, .vertrag, .verboten, .halter, .keinMangel, .leicht, .offen] := by
  decide

theorem haftung_offen_sichtbar :
    offeneGezeichnet Blatt.kasten [startBaum] = true ∧ offeneGezeichnet BlattV.kasten [verschuldenBaum] = true ∧
    offeneGezeichnet BlattG.kasten [helferBaum] = true ∧ offeneGezeichnet BlattK.kasten [kinderBaum] = true ∧
    offeneGezeichnet BlattT.kasten [tierBaum] = true ∧ offeneGezeichnet BlattB.kasten [gebaeudeBaum] = true ∧
    offeneGezeichnet BlattW.kasten [wegBaum] = true := by
  decide +kernel

theorem haftung_verlinkt :
    alleKnotenVerlinkt startDiagramm = true ∧ alleKnotenVerlinkt verschuldenDiagramm = true ∧ alleKnotenVerlinkt helferDiagramm = true ∧
    alleKnotenVerlinkt kinderDiagramm = true ∧ alleKnotenVerlinkt tierDiagramm = true ∧ alleKnotenVerlinkt gebaeudeDiagramm = true ∧
    alleKnotenVerlinkt wegDiagramm = true := by
  decide +kernel

theorem haftung_wohlgeformt :
    startDiagramm.Wohlgeformt ∧ verschuldenDiagramm.Wohlgeformt ∧ helferDiagramm.Wohlgeformt ∧ kinderDiagramm.Wohlgeformt ∧
    tierDiagramm.Wohlgeformt ∧ gebaeudeDiagramm.Wohlgeformt ∧ wegDiagramm.Wohlgeformt := by
  decide +kernel

end AustrianLawLean.ABGB.DiagrammSchaden
