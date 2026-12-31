import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.ABGB.HaftungDritte
import AustrianLawLean.ABGB.Deliktsunfaehigkeit
import AustrianLawLean.ASVG.Dienstgeberhaftung
import AustrianLawLean.ABGB.WohnungBaumHaftung

/-!
# Entscheidungsbaum ‚Jemand hat mir Schaden zugefügt: Wer haftet?‘, Teil 1: Verschulden, Tier, Baum, Wohnung, Gebäude, Weg

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0. ABGB (Gesetzesnummer `10001622`): § 1295 (`NOR12019037`), § 1296 (`NOR12019038`), § 1298
(`NOR12039264`), § 1304 (`NOR12019045`), § 1308 (`NOR12040746`), § 1309 (`NOR12019051`), § 1310 (`NOR12019052`), § 1313a (`NOR12019056`), § 1315
(`NOR12019058`), § 1318 (`NOR12019061`), § 1319 (`NOR12019062`), § 1319a (`NOR12019063`), § 1319b (`NOR40261136`), § 1320 (`NOR40216683`); ASVG § 333 (`NOR12093871`); StVO 1960 § 93 (`NOR40245693`).

Zehn Bilder: (1) Wodurch ist der Schaden entstanden? (2) Verschulden: wer muss was beweisen? (3) Helfer. (4) Kinder und Menschen ohne
Vernunft. (5) Tier. (6) Baum. (7) Aus einer Wohnung. (8) Gebäude. (9) Schnee und Eis. (10) Weg. Die Gefährdungshaftungen und die Amtshaftung stehen in `ABGB.DiagrammSchadenSonder`.

## Rechtsprechung

Abgefragt am 30. Dezember 2026. Rechtssätze gelesen: OGH RS0023459 (§ 1319a betrifft nicht vertraglich übernommene Pflichten, dann haftet auch leichte
Fahrlässigkeit), RS0114743 (bei der Vignettenmaut gilt die Grenze der groben Fahrlässigkeit nicht), RS0030023 (wer nach § 93 StVO räumen muss, ist nicht Halter im Sinn
des § 1319a und haftet auch für leichte Fahrlässigkeit), RS0027561 (§ 93 Abs 1 StVO ist ein Schutzgesetz). Zu §§ 1308 bis 1310 siehe `ABGB.Deliktsunfaehigkeit`
(RS0026937, RS0027314, RS0027339), zu §§ 1318 und 1319b `ABGB.WohnungBaumHaftung`, zu Repräsentanten (RS0009113) `ABGB.HaftungDritte`.

Im Volltext gelesen: OGH 2 Ob 196/24y, 7 Ob 95/24g und 1 Ob 126/25y (RS0027202: bei weit überwiegendem Verschulden des Geschädigten entfällt der Ersatz ganz), 1 Ob 44/26s
(RS0112234: bei Schutzgesetz und Vertrag mit Schutzwirkung beweist der Geschädigte den objektiven Verstoß, der Schädiger, dass ihn kein Verschulden trifft), 2 Ob 216/21k
(RS0023168: der Winterdienstvertrag schützt Mitbewohner und Mitbenützer, nicht Besucher, Lieferanten oder Handwerker), 7 Ob 218/16h (ein offener Privatparkplatz ist ein Weg
im Sinn des § 1319a). Zu vorvertraglichen Pflichten gegenüber Kunden auf Parkplätzen wurde keine Entscheidung gefunden; der Baum lässt das offen.

## Befunde

* **Befund:** Bei einer vertraglichen oder gesetzlichen Pflicht muss die andere Seite beweisen, dass sie nichts dafür kann (`haftung_beweislast_wie_modell`).
* **Befund:** Beim Tier muss der Halter beweisen, dass er richtig verwahrt hat; wer das Tier gereizt hat, haftet auch ohne Halter zu sein (`haftung_tier_wie_modell`).
* **Befund:** Der Wegehalter haftet ohne Vertrag nur bei grober Fahrlässigkeit oder Vorsatz (`haftung_weg_wie_modell`).
* **Befund:** Die Bilder Baum und Wohnung folgen für alle Antworten §§ 1319b und 1318, letzteres in der Lesart der Rechtsprechung (`haftung_baum_wie_modell`, `haftung_wohnung_wie_modell`).

## Annahmen

* Ob eine Verwahrung genügt, ein Weg mangelhaft ist, ein Verhalten sorgfältig war oder ein Anlass „geradezu“ gegeben wurde, sind Wertungen und bleiben offen.
* Beim Baum vor dem 1. Mai 2024 gilt § 1319b nicht (§ 1503 Abs 25 ABGB); der Baum führt in einen offenen Kasten.
* Beim Arbeitsunfall nimmt der Kasten an, dass § 333 Abs 3 ASVG nur die Beschränkung aufhebt; die Ausnahmen des § 3 EKHG bleiben (Bilder 11 und 12).
* Die Frage zum Arbeitsunfall ist enger als § 333 ASVG: Nur Ansprüche gegen Arbeitgeber, Vertreter und Aufseher wegen Körperverletzung sind beschränkt.

## Nicht modelliert

Höhe von Schmerzengeld und Ersatz, Wald (§ 176 ForstG), Haftung von Kindergärten und Schulen, § 1311 (Schutzgesetze) als eigene Weiche, Haftung mehrerer (§§ 1301, 1302), Gastwirte, Reisehaftung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wer haftet? Verschulden, Helfer, Kinder, Tier, Baum, Wohnung, Gebäude, Schnee und Eis, Weg als Entscheidungsbäume (§§ 1295 bis 1320 ABGB, § 93 StVO, § 333 ASVG) | `haftung_beweislast_wie_modell`, `haftung_tier_wie_modell`, `haftung_baum_wie_modell`, `haftung_wohnung_wie_modell`, `haftung_weg_wie_modell`, `haftung_kinder_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.DiagrammSchaden

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def lS (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Schadenersatz (`AustrianLawLean.ABGB.Schadenersatz ++ n)
def lH (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.HaftungDritte (`AustrianLawLean.ABGB.HaftungDritte ++ n)
def lK (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Deliktsunfaehigkeit (`AustrianLawLean.ABGB.Deliktsunfaehigkeit ++ n)
def lB (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.WohnungBaumHaftung (`AustrianLawLean.ABGB.WohnungBaumHaftung ++ n)
def lA : String := docs `AustrianLawLean.ASVG.Dienstgeberhaftung `AustrianLawLean.ASVG.Dienstgeberhaftung.ergebnis

/-! ## Bild 1: Wodurch ist der Schaden entstanden? -/

/-- Was man über die Ursache weiß. -/
structure Lage where
  arbeitgeber : Wertung
  kfz : Wertung
  tier : Wertung
  sache : Wertung
  produkt : Wertung
  amt : Wertung

inductive Blatt where
  | arbeit
  | kfz
  | tier
  | sache
  | produkt
  | amt
  | verschulden
  deriving DecidableEq, Repr

def startBaum : Baum Lage Blatt :=
  .fragen2 "arbeit" "Verletzt bei der\nArbeit, und soll Ihr\nArbeitgeber, sein\nVertreter oder ein\nAufseher daran schuld\nsein?" Lage.arbeitgeber "NOR12093871" lA .verschulden
    (.blatt .arbeit)
    (.fragen2 "kfz" "War ein Auto,\nMotorrad, Moped oder\nZug beteiligt (auch\nwenn Sie zu Fuß\nwaren)?" Lage.kfz "NOR12026255" (docs `AustrianLawLean.EKHG.Haftung `AustrianLawLean.EKHG.Haftung.anwendbar) .verschulden
      (.blatt .kfz)
      (.fragen2 "tier" "Hat ein Tier den\nSchaden verursacht?" Lage.tier "NOR40216683" (lH `haftungTier) .verschulden
        (.blatt .tier)
        (.fragen2 "sache" "Ging es um einen Baum,\netwas aus einer\nWohnung, ein Gebäude,\neinen Weg oder\nParkplatz, Schnee oder\nEis?" Lage.sache "NOR12019062" (lH `haftungGebaeude) .verschulden
          (.blatt .sache)
          (.fragen2 "produkt" "Ist ein fehlerhaftes\nProdukt schuld?" Lage.produkt "NOR12036589" (docs `AustrianLawLean.PHG.Haftung `AustrianLawLean.PHG.Haftung.pruefe) .verschulden
            (.blatt .produkt)
            (.fragen2 "amt" "Hat eine Behörde, ein\nGericht, die Polizei\noder eine öffentliche\nSchule den Schaden\nbeim Vollzug\nverursacht, oder waren\nSie in Haft?" Lage.amt "NOR40148282" (docs `AustrianLawLean.AHG.Haftung `AustrianLawLean.AHG.Haftung.pruefe) .verschulden
              (.blatt .amt) (.blatt .verschulden))))))

def Blatt.kasten : Blatt → Kasten
  | .arbeit => ⟨"b-arbeit", "Körperschaden:\nArbeitgeber, Vertreter\nund Aufseher haften\nnur bei Vorsatz.\nUnfall durch Auto,\nMotorrad, Moped oder\nBahn: Beschränkung\nfällt weg\n(Arbeitgeber nur bis\nzur Versicherungs-\nsumme, außer Vorsatz).\nDann Bild 11 und 12\nprüfen. Wer selbst\ngelenkt hat, ist gegen\ndieses Fahrzeug nach\ndem EKHG\nausgeschlossen.\nSachschaden, Kollegen\nund Fremde: Bild 2 bis\n10. Siehe auch\nArbeitsunfall.", .ende, "NOR12093871", lA⟩
  | .kfz => ⟨"b-kfz", "Halter haftet ohne\nVerschulden: Bild 11\nund 12. Daneben immer\nVerschulden (Bild 2)\nund die Versicherung\n(Seite Unfall). Waren\nein Tier, der Weg oder\nein Produkt beteiligt,\nauch Bild 5, 10, 13\nlesen. Melden Sie den\nUnfall.", .ende, "NOR12026255", docs `AustrianLawLean.EKHG.Haftung `AustrianLawLean.EKHG.Haftung.haftender⟩
  | .tier => ⟨"b-tier", "Weiter: Bild Tier (5).\nAuch Verschulden (Bild\n2) kann gelten.", .ende, "NOR40216683", lH `haftungTier⟩
  | .sache => ⟨"b-sache", "Baum: Bild 6. Aus\neiner Wohnung: Bild 7.\nGebäude: Bild 8.\nSchnee und Eis: Bild\n9. Weg: Bild 10.\nMehreres kann gelten,\nauch Verschulden (Bild\n2) und ein Vertrag.", .ende, "NOR12019062", lH `haftungGebaeude⟩
  | .produkt => ⟨"b-prod", "Weiter: Bild 13. Auch\nGewährleistung und\nVerschulden prüfen.", .ende, "NOR12036589", docs `AustrianLawLean.PHG.Haftung `AustrianLawLean.PHG.Haftung.pruefe⟩
  | .amt => ⟨"b-amt", "Weiter: Bild 14.\nLaufende Fristen für\nRechtsmittel zuerst\neinhalten!", .ende, "NOR40148282", docs `AustrianLawLean.AHG.Haftung `AustrianLawLean.AHG.Haftung.pruefe⟩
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
  .fragen3 "pflicht" "Hat die Person eine\nPflicht verletzt: aus\neinem Vertrag (Kauf,\nMiete, Auftrag,\nFahrt) oder aus einer\nbestimmten Schutz-\nvorschrift (z. B.\nVerkehrsregel,\nRäumpflicht)?" LageV.pflicht "NOR12039264" (lS `verschuldenGilt)
    (.fragen2 "grob" "Haftet sie laut\nVertrag nur für grobe\nFahrlässigkeit?" LageV.nurGrob "NOR12039264" (lS `verschuldenGiltNurGrob) .offen
      (.blatt .entlastungGrob)
      (.fragen2 "eigen1" "Haben Sie selbst mit\nzu dem Schaden\nbeigetragen?" LageV.mitschuld "NOR12019045" (lS `ersatz) .offen
        (.blatt .entlastungTeil) (.blatt .entlastung)))
    (.fragen2 "eigen2" "Haben Sie selbst mit\nzu dem Schaden\nbeigetragen?" LageV.mitschuld "NOR12019045" (lS `ersatz) .offen
      (.blatt .klaegerTeil) (.blatt .klaeger))
    (.blatt .offen)

def BlattV.kasten : BlattV → Kasten
  | .entlastung => ⟨"entl", "Sie beweisen Schaden\nund Verletzung der\nPflicht. Die andere\nSeite muss beweisen,\ndass sie nichts dafür\nkann. Ersatz\nverlangen,\nschriftlich mit Frist.", .ende, "NOR12039264", lS `verschuldenGilt⟩
  | .entlastungGrob => ⟨"entlg", "Die andere Seite muss\nbeweisen, dass es\nnicht grob fahrlässig\nwar. Ob die Klausel\ngilt, hängt vom\nVertrag ab (bei\nVerbrauchern oft\nnicht): prüfen lassen.\nIhre Mitschuld kann\nden Ersatz kürzen.", .ende, "NOR12039264", lS `verschuldenGiltNurGrob⟩
  | .klaeger => ⟨"klaeger", "Sie müssen Schaden,\nUrsache,\nRechtswidrigkeit und\nVerschulden beweisen.\nNur Geld verloren,\nohne Vertrag? Dafür\ngibt es meist keinen\nErsatz. Sichern Sie\nFotos, Zeugen,\nArztbericht.", .ende, "NOR12019038", lS `verschuldenGilt⟩
  | .klaegerTeil => ⟨"klaegert", "Auch das Verschulden\nbeweisen Sie. Ihre\nMitschuld kürzt den\nErsatz. War fast alles\nIhre Schuld, kann er\nganz wegfallen.\nSollen Sie zahlen:\nnichts anerkennen.", .ende, "NOR12019045", lS `ersatz⟩
  | .entlastungTeil => ⟨"entlt", "Die andere Seite muss\nsich entlasten. Ihre\nMitschuld kürzt den\nErsatz. War fast alles\nIhre Schuld, kann er\nganz wegfallen.\nSollen Sie zahlen:\nnichts anerkennen.", .ende, "NOR12019045", lS `ersatz⟩
  | .offen => ⟨"offen", "Offen: Rechnen Sie\ndamit, dass Sie alles\nbeweisen müssen.\nSammeln Sie Beweise,\nfragen Sie beim\nGericht (Amtstag), bei\nArbeiterkammer oder\nAnwalt.", .ende, "NOR12019037", lS `pruefe⟩

def verschuldenDiagramm : Diagramm :=
  zeichnen "Verschulden: Wer muss beweisen?\nAuch ohne Vertrag haftet, wer rechtswidrig und schuldhaft schadet." BlattV.kasten verschuldenBaum

/-! ## Bild 3: Helfer -/

structure LageG where
  fuerAndere : Wertung
  repraesentant : Wertung
  vertrag : Wertung
  untuechtig : Wertung

inductive BlattG where
  | repraesentant
  | wieEigenes
  | untuechtig
  | selbst
  | direkt
  | offen
  deriving DecidableEq, Repr

def helferBaum : Baum LageG BlattG :=
  .fragen2 "helfer" "Hat die Person, die\nden Schaden gemacht\nhat, für jemand\nanderen gearbeitet?" LageG.fuerAndere "NOR12019056" (lH `zugerechnetesVerschulden) .offen
    (.fragen3 "repr" "War es bei einer\nFirma, Gemeinde oder\neinem Verein jemand in\nleitender Stellung mit\neigener Entscheidungs-\nmacht (Vorstand,\nGeschäftsführer)?" LageG.repraesentant "NOR12019056" (lH `repraesentantenHaftung)
      (.blatt .repraesentant)
      (.fragen2 "vpfl" "Schuldet dieser andere\neine Leistung (Vertrag,\nAuftrag) Ihnen oder\nIhrem Mitbewohner, und\npassierte es, während\ndie Person diese\nLeistung erbrachte?\nBloße Gäste zählen\nnicht." LageG.vertrag "NOR12019056" (lH `zugerechnetesVerschulden) .offen
        (.blatt .wieEigenes)
        (.fragen3 "untuechtig" "War die Person\nuntüchtig, oder wusste\nder andere, dass sie\ngefährlich ist?" LageG.untuechtig "NOR12019058" (lH `haftungBesorgungsgehilfe)
          (.blatt .untuechtig) (.blatt .selbst) (.blatt .offen)))
      (.blatt .offen))
    (.blatt .direkt)

def BlattG.kasten : BlattG → Kasten
  | .repraesentant => ⟨"r-org", "Ihr Verschulden zählt\nwie das der Firma,\nGemeinde oder des\nVereins selbst, auch\nohne Vertrag. Die\nOrganisation und die\nPerson anschreiben.", .ende, "NOR12019056", lH `repraesentantenHaftung⟩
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
  | .aufsicht => ⟨"aufsp", "Die Aufsichtsperson\nhaftet. Sie beweisen\ndie Versäumnisse, sie\nbeweist, dass sie\nnichts dafür kann.\nBekommen Sie dort\nnichts, kann auch das\nKind selbst zahlen\nmüssen.", .ende, "NOR12019051", lK `anspruch1309⟩
  | .billig => ⟨"billig", "Dann kann das Gericht\ndas Kind selbst ganz\noder teilweise\nverpflichten: Einsicht\nund Vermögen zählen.\nDie\nHaushaltsversicherung\nder Familie fragen.", .ende, "NOR12019052", lK `anspruch1310⟩
  | .aelter => ⟨"aelter", "Ab 14 haftet die\nPerson meist selbst\nnach Verschulden (Bild\n2). Die Eltern haften\ndann meist nicht.", .ende, "NOR12019051", lK `anspruch1309⟩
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

/-! ## Bild 6: Baum -/

structure LageBm where
  neu : Wertung
  baum : Wertung
  wald : Wertung
  sorgfalt : Wertung

inductive BlattBm where
  | haftet
  | frei
  | kein
  | alt
  | wald
  | offen
  deriving DecidableEq, Repr

def baumBaum : Baum LageBm BlattBm :=
  .fragen2 "neu" "Ist der Schaden am 1.\nMai 2024 oder später\npassiert?" LageBm.neu "NOR40261136" (lB `haftet1319b) .offen
    (.fragen2 "umsturz" "Ist ein Baum\numgestürzt oder ein\nAst herabgefallen, und\ndadurch entstand der\nSchaden?" LageBm.baum "NOR40261136" (lB `haftet1319b) .offen
      (.fragen2 "wald" "Stand der Baum im\nWald?" LageBm.wald "NOR40261136" (lB `haftet1319b) .offen
        (.blatt .wald)
        (.fragen3 "sorg" "Hat der Halter eine\nnötige und zumutbare\nPrüfung oder Sicherung\nunterlassen, und kam\nder Schaden daher?\nDas müssen meist Sie\nbeweisen (bei Vertrag\nkann es anders sein)." LageBm.sorgfalt "NOR40261136" (lB `haftet1319b)
          (.blatt .haftet) (.blatt .frei) (.blatt .offen)))
      (.blatt .kein))
    (.blatt .alt)

def BlattBm.kasten : BlattBm → Kasten
  | .haftet => ⟨"bm-haftet", "Der Halter des Baumes\nhaftet. Fotos vom\nBaum, Bruchstellen und\nSchaden sichern, seine\nVersicherung melden.\nAuf Wegen auch Bild 10.", .ende, "NOR40261136", lB `haftet1319b⟩
  | .frei => ⟨"bm-frei", "So haftet der Halter\ndes Baumes nicht.\nAndere Haftungen\nkönnen bleiben (Bild\n2, auf Wegen Bild 10,\nVertrag).", .ende, "NOR40261136", lB `haftet1319b⟩
  | .kein => ⟨"bm-kein", "Die Baumhaftung passt\nnicht. Verschulden\n(Bild 2) und Verträge\nbleiben.", .ende, "NOR40261136", lB `haftet1319b⟩
  | .alt => ⟨"bm-alt", "Offen: Für Schäden vor\ndem 1. Mai 2024 gilt\ndiese Regel nicht.\nBeraten Sie sich rasch\nund beachten Sie die\nVerjährung.", .ende, "NOR40261136", lB `haftet1319b⟩
  | .wald => ⟨"bm-wald", "Offen: Im Wald gelten\neigene Regeln\n(Forstgesetz). Fotos\nsichern,\nWaldbesitzer\nanschreiben, beraten.", .ende, "NOR40261136", lB `haftet1319b⟩
  | .offen => ⟨"bm-offen", "Offen: Was nötig und\nzumutbar war, ist eine\nWertung. Baum, Alter\nund Zustand\ndokumentieren, Halter\nanschreiben, beraten.", .ende, "NOR40261136", lB `haftet1319b⟩

def baumDiagramm : Diagramm :=
  zeichnen "Ein Baum stürzt um oder ein Ast fällt herab.\nSie halten den Baum? Nichts anerkennen, Versicherung melden." BlattBm.kasten baumBaum

/-! ## Bild 7: Aus einer Wohnung -/

structure LageWo where
  geworfen : Wertung
  wasser : Wertung
  massnahmen : Wertung
  gefaehrlich : Wertung

inductive BlattWo where
  | haftet
  | haftetSache
  | freiWasser
  | kein
  | offen
  deriving DecidableEq, Repr

def wohnungBaum : Baum LageWo BlattWo :=
  .fragen2 "wurf" "Wurde etwas geworfen\noder gegossen (auch:\nWasser floss aus)?" LageWo.geworfen "NOR12019061" (lB `haftet1318) .offen
    (.fragen2 "wasser" "War es Wasser, das aus\nder Wohnung geflossen\nist?" LageWo.wasser "NOR12019061" (lB `haftet1318) .offen
      (.fragen3 "mass" "Beweist der Inhaber,\ndass er alle nötigen\nMaßnahmen getroffen\nhatte?" LageWo.massnahmen "NOR12019061" (lB `haftet1318)
        (.blatt .freiWasser) (.blatt .haftet) (.blatt .offen))
      (.blatt .haftet))
    (.fragen3 "herab" "Ist etwas\nherabgefallen, das\ngefährlich aufgehängt\noder hingestellt war?" LageWo.gefaehrlich "NOR12019061" (lB `haftet1318)
      (.blatt .haftetSache) (.blatt .kein) (.blatt .offen))

def BlattWo.kasten : BlattWo → Kasten
  | .haftet => ⟨"wo-haftet", "Der Inhaber der\nWohnung oder des\nRaums haftet, auch\nohne Verschulden.\nFotos, Zeugen,\nRechnungen; seine\nHaushaltsversicherung\nmelden. Bei Rohrbruch\nist das nicht sicher:\nberaten.", .ende, "NOR12019061", lB `haftet1318⟩
  | .haftetSache => ⟨"wo-sache", "Der Inhaber haftet\nfür die gefährlich\naufgehängte oder\ngestellte Sache.\nVersicherung melden,\nFotos und Zeugen\nsichern.", .ende, "NOR12019061", lB `haftet1318⟩
  | .freiWasser => ⟨"wo-frei", "Nach den Gerichten\nhaftet er dann so\nnicht (im\nGesetzestext steht\ndas nicht). Andere\nSchuldige, etwa\nInstallateure,\nbleiben (Bild 2).", .ende, "NOR12019061", lB `haftet1318⟩
  | .kein => ⟨"wo-kein", "Die Haftung des\nInhabers passt nicht.\nVerschulden (Bild 2),\nGebäude (Bild 8) und\nVerträge prüfen.", .ende, "NOR12019061", lB `haftet1318⟩
  | .offen => ⟨"wo-offen", "Offen: Fotos und\nZeugen sichern,\nInhaber und seine\nVersicherung\nanschreiben, beraten.", .ende, "NOR12019061", lB `haftet1318⟩

def wohnungDiagramm : Diagramm :=
  zeichnen "Schaden durch etwas aus einer Wohnung.\nDer Inhaber ist derjenige, aus dessen Räumen es kam." BlattWo.kasten wohnungBaum

/-! ## Bild 8: Gebäude -/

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
  | .keinTatbestand => ⟨"geb-kein", "Die Haftung für\nBauwerke passt nicht.\nVerschulden (Bild 2),\nVertrag mit dem\nVermieter, Baum (Bild\n6), Wohnung (Bild 7),\nSchnee (Bild 9) oder\nWeg (Bild 10) prüfen.", .ende, "NOR12019062", lH `haftungGebaeude⟩
  | .frei => ⟨"geb-frei", "So haftet der Besitzer\nnicht. Andere\nSchuldige bleiben, z.\nB. die Baufirma (Bild\n2), und Verträge.", .ende, "NOR12019062", lH `haftungGebaeude⟩
  | .haftet => ⟨"geb-haftet", "Der Besitzer des\nBauwerks haftet. Seine\nVersicherung melden.\nFotos vom Schaden und\nvom Bauwerk machen.", .ende, "NOR12019062", lH `haftungGebaeude⟩
  | .offen => ⟨"geb-offen", "Offen: Fotos, Zeugen\nund Gutachten sichern,\nBesitzer und\nVersicherung\nanschreiben, beraten.", .ende, "NOR12019062", lH `haftungGebaeude⟩

def gebaeudeDiagramm : Diagramm :=
  zeichnen "Etwas fällt von einem Gebäude oder Bauwerk." BlattB.kasten gebaeudeBaum

/-! ## Bild 9: Schnee und Eis -/

structure LageS where
  dach : Wertung
  gehsteig : Wertung

inductive BlattS where
  | dach
  | anrainer
  | weiter
  | offen
  deriving DecidableEq, Repr

def schneeBaum : Baum LageS BlattS :=
  .fragen2 "dach" "Ist Schnee oder Eis\nvon einem Dach\ngefallen?" LageS.dach "NOR40245693" (lH `haftungWegehalter) .offen
    (.blatt .dach)
    (.fragen3 "eis" "Im Ortsgebiet:\nGehsteig oder Gehweg\nhöchstens 3 m vom\nGrundstück, ohne\nGehsteig 1 m\nStraßenrand, in\nFußgängerzone oder\nWohnstraße 1 m entlang\nder Häuser (nicht bei\nunverbauten Feldern\noder Wäldern)?" LageS.gehsteig "NOR40245693" (lH `haftungWegehalter)
      (.blatt .anrainer) (.blatt .weiter) (.blatt .offen))

def BlattS.kasten : BlattS → Kasten
  | .dach => ⟨"w-dach", "Eigentümer im\nOrtsgebiet müssen\nSchneewächten und Eis\nvom Dach entfernen.\nWer schuldhaft\nversäumt, haftet (Bild\n2). Fotos, Uhrzeit,\nZeugen; Eigentümer\nanschreiben. Auch Bild\n8 kann passen.", .ende, "NOR40245693", lH `haftungWegehalter⟩
  | .anrainer => ⟨"anrainer", "Räumen und streuen: 6\nbis 22 Uhr, der\nEigentümer (oder wer\nes übernommen hat).\nVerletzt er das,\nhaftet er schon bei\nleichtem Verschulden.\nFotos, Uhrzeit,\nZeugen. Auch den\nHalter des Weges\nprüfen (Bild 10).", .ende, "NOR40245693", lH `haftungWegehalter⟩
  | .weiter => ⟨"s-weg", "Keine Räumpflicht des\nAnrainers. Weiter mit\nBild 10 (Weg) und\nVerschulden (Bild 2).", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .offen => ⟨"s-offen", "Offen: Stelle und\nUhrzeit mit Fotos\nfesthalten, Eigentümer\nund Wegehalter\nanschreiben, beraten.", .ende, "NOR40245693", lH `haftungWegehalter⟩

def schneeDiagramm : Diagramm :=
  zeichnen "Schnee und Eis: Wer musste räumen?\nUnsicher? Eigentümer und Wegehalter anschreiben." BlattS.kasten schneeBaum

/-! ## Bild 10: Weg -/

structure LageW where
  vertrag : Wertung
  kunde : Wertung
  verboten : Wertung
  mangel : Wertung
  grob : Wertung

inductive BlattW where
  | vertrag
  | kunde
  | verboten
  | halter
  | keinMangel
  | leicht
  | offen
  deriving DecidableEq, Repr

def wegBaum : Baum LageW BlattW :=
  .fragen2 "vertr" "Haben Sie für den Weg\nbezahlt (Maut,\nEintritt) oder besteht\nsonst ein Vertrag mit\ndem Betreiber?" LageW.vertrag "NOR12019063" (lH `haftungWegehalter) .offen
    (.blatt .vertrag)
    (.fragen2 "kunde" "Waren Sie dort als\nKunde (Geschäft,\nLokal,\nKundenparkplatz)?" LageW.kunde "NOR12019063" (lH `haftungWegehalter) .offen
      (.blatt .kunde)
      (.fragen2 "verb" "War gerade Ihre\nBenützung erkennbar\nverboten (Schild,\nSchranke, Art des\nWeges)?" LageW.verboten "NOR12019063" (lH `haftungWegehalter) .offen
        (.blatt .verboten)
        (.fragen3 "wmangel" "War der Weg für seine\nArt mangelhaft\nbetreut?" LageW.mangel "NOR12019063" (lH `haftungWegehalter)
          (.fragen3 "grobw" "Hat der Halter oder\nseine Leute das grob\nfahrlässig oder\nabsichtlich\nverschuldet?" LageW.grob "NOR12019063" (lH `haftungWegehalter)
            (.blatt .halter) (.blatt .leicht) (.blatt .offen))
          (.blatt .keinMangel) (.blatt .offen))))

def BlattW.kasten : BlattW → Kasten
  | .vertrag => ⟨"weg-vertrag", "Der Vertrag geht vor:\nDer Betreiber haftet\nschon bei leichtem\nVerschulden und muss\nsich entlasten (Bild\n2).", .ende, "NOR12019063", lS `verschuldenGilt⟩
  | .kunde => ⟨"weg-kunde", "Offen: Gegenüber\nKunden kann mehr\ngelten als bei einem\nbloßen Weg. Anspruch\nbeim Geschäft\nanmelden, Fotos und\nZeugen sichern,\nberaten.", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .verboten => ⟨"weg-verboten", "Gegen den Halter hilft\nder Wegmangel dann\nnicht. Andere\nSchuldige bleiben\n(Bild 2).", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .halter => ⟨"weg-haftet", "Der Halter des Weges\nhaftet (Personen- und\nSachschäden). Seine\nVersicherung melden.", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .leicht => ⟨"weg-leicht", "So haftet der Halter\nnicht, wenn es nur\nleichte Fahrlässigkeit\nwar. Anrainerpflicht,\nVertrag und andere\nSchuldige bleiben.\nIm Stiegenhaus oder\nprivaten Hof gilt das\nvielleicht nicht:\nberaten. Bei Bäumen\nauch Bild 6.", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .keinMangel => ⟨"weg-ok", "Ohne mangelhaften\nZustand haftet der\nHalter so nicht.\nAnrainer, Bäume (Bild\n6) oder andere\nSchuldige prüfen.", .ende, "NOR12019063", lH `haftungWegehalter⟩
  | .offen => ⟨"woffen", "Offen: Was am Weg\nzumutbar war, ist eine\nWertung. Fotos und\nZeugen sichern, Halter\nanschreiben, beraten.", .ende, "NOR12019063", lH `haftungWegehalter⟩

def wegDiagramm : Diagramm :=
  zeichnen "Gestürzt oder Schaden auf einem Weg, auch Radweg oder offener Parkplatz.\nUnsicher? Halter und Anrainer anschreiben." BlattW.kasten wegBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Bild 2 über alle Antworten: ‚die andere Seite muss sich entlasten‘ genau bei `verschuldenGilt` ohne gelungene Beweise (§ 1298), ‚Sie beweisen‘ genau ohne Pflicht (§ 1296), die grobe Fahrlässigkeit nach § 1298 Satz 2; die Kästen mit Mitschuld genau bei Mitschuld. -/
theorem haftung_beweislast_wie_modell (p g m : Wertung) :
    let b := auswerten ⟨p, g, m⟩ verschuldenBaum
    ((b = .entlastung ∨ b = .entlastungTeil) ↔
      p = .ja ∧ g = .nein ∧ m ≠ .offen ∧ Schadenersatz.verschuldenGilt true false false = true) ∧
    ((b = .klaeger ∨ b = .klaegerTeil) ↔ p = .nein ∧ m ≠ .offen ∧ Schadenersatz.verschuldenGilt false false false = false) ∧
    (b = .entlastungGrob ↔ p = .ja ∧ g = .ja ∧ Schadenersatz.verschuldenGiltNurGrob false false = true) ∧
    ((b = .klaegerTeil ∨ b = .entlastungTeil) ↔ m = .ja ∧ (p = .nein ∨ (p = .ja ∧ g = .nein))) := by
  cases p <;> cases g <;> cases m <;> decide

/-- **Satz:** Wird geteilt, ist der Ersatz bei unbestimmtem Verhältnis die Hälfte (§ 1304). -/
theorem haftung_mitschuld_wie_modell (n : Nat) :
    Schadenersatz.ersatz n none + Schadenersatz.eigenanteil n none = n :=
  (Schadenersatz.mitverschulden_summe n none).1

/-- **Satz:** Bild 3 über alle Antworten: Der Kasten ‚zählt wie das der Organisation‘ folgt genau `repraesentantenHaftung`; bei einer Verbindlichkeit wird das Verschulden zugerechnet, ohne sie haftet er nach § 1315 nur bei Untüchtigkeit oder wissentlicher Gefährlichkeit. -/
theorem haftung_helfer_wie_modell (j l e v u : Wertung) :
    let b := auswerten ⟨.ja, HaftungDritte.repraesentantenHaftung j l e, v, u⟩ helferBaum
    (b = .repraesentant ↔ j = .ja ∧ l = .ja ∧ e = .ja) ∧
    (auswerten ⟨.ja, .nein, v, u⟩ helferBaum = .wieEigenes ↔ v = .ja) ∧
    (auswerten ⟨.ja, .nein, .nein, u⟩ helferBaum = .untuechtig ↔ u = .ja) ∧
    (auswerten ⟨.ja, .nein, .nein, u⟩ helferBaum = .selbst ↔ u = .nein) ∧
    (auswerten ⟨.ja, .nein, .nein, u⟩ helferBaum = .offen ↔ u = .offen) := by
  cases j <;> cases l <;> cases e <;> cases v <;> cases u <;> decide

/-- **Satz:** § 1315 für die beiden Voraussetzungen des Kastens ‚Untüchtigkeit oder Wissen‘ und die Zurechnung nach § 1313a. -/
theorem haftung_helfer_modell (un wi : Bool) (g : Schadenersatz.Verschuldensgrad) :
    (auswerten ⟨.ja, .nein, .nein, .ofBool (un || wi)⟩ helferBaum = .untuechtig ↔
      HaftungDritte.haftungBesorgungsgehilfe un wi true = .haftet) ∧
    HaftungDritte.zugerechnetesVerschulden true g = g := by
  refine ⟨?_, by simp [HaftungDritte.zugerechnetesVerschulden]⟩
  cases un <;> cases wi <;> decide

/-- **Satz:** Bild 4 über alle Antworten, ohne Herausforderung nach §§ 1309 und 1310 (beide Lesarten); ab 14 oder bei Herausforderung führt der Baum in die Kästen ‚meist selbst‘ und ‚offen‘. -/
theorem haftung_kinder_wie_modell (l : Deliktsunfaehigkeit.LesartVeranlassung) (u v a : Wertung) :
    let f : Deliktsunfaehigkeit.Lage := ⟨true, false, false, a, false⟩
    let b := auswerten ⟨u, v, a⟩ kinderBaum
    (b = .aelter ↔ u = .nein) ∧ (b = .provoziert ↔ u = .ja ∧ v = .ja) ∧
    (b = .aufsicht ↔ u = .ja ∧ v = .nein ∧ Deliktsunfaehigkeit.anspruch1309 l f = .ja) ∧
    (b = .billig ↔ u = .ja ∧ v = .nein ∧ Deliktsunfaehigkeit.anspruch1310 l f = .ja) ∧
    (b = .offen ↔ u = .offen ∨ (u = .ja ∧ (v = .offen ∨ (v = .nein ∧ a = .offen)))) := by
  cases l <;> cases u <;> cases v <;> cases a <;> decide

/-- **Satz:** Die Herausforderung ohne ‚geradezu‘ schließt den Anspruch nach dem Wortlaut aus, nach der Rechtsprechung nicht; darum ist der Kasten offen. -/
theorem haftung_herausforderung_offen :
    let f : Deliktsunfaehigkeit.Lage := ⟨true, true, false, .ja, false⟩
    f.ausgeschlossen .irgendeinVerschulden = true ∧ f.ausgeschlossen .geradezuVeranlasst = false := by
  decide

/-- **Satz:** Bild 5 über alle Antworten: Wer reizt, haftet; der Halter haftet ohne den Beweis der Verwahrung und nicht mit ihm; Unklarheit führt in den offenen Kasten. -/
theorem haftung_tier_wie_modell (r al v : Wertung) :
    let b := auswerten ⟨r, al, v⟩ tierBaum
    (b = .taeter ↔ r = .ja ∧ HaftungDritte.haftungTier ⟨true, true, false, false⟩ = .haftet) ∧
    (b = .halter ↔ r = .nein ∧ al ≠ .offen ∧ v = .nein ∧ HaftungDritte.haftungTier ⟨true, false, true, false⟩ = .haftet) ∧
    (b = .halterNein ↔ r = .nein ∧ al ≠ .offen ∧ v = .ja ∧ HaftungDritte.haftungTier ⟨true, false, true, true⟩ = .entfaellt) ∧
    (b = .halterOffen ↔ r = .offen ∨ (r = .nein ∧ (al = .offen ∨ v = .offen))) := by
  cases r <;> cases al <;> cases v <;> decide

/-- **Satz:** Bild 6 über alle Antworten folgt `haftet1319b` (§ 1319b); vor dem 1. Mai 2024 und im Wald führt der Baum in offene Kästen. -/
theorem haftung_baum_wie_modell (n u w s : Wertung) :
    let b := auswerten ⟨n, u, w, s⟩ baumBaum
    (b = .haftet ↔ n = .ja ∧ u = .ja ∧ w = .nein ∧ WohnungBaumHaftung.haftet1319b ⟨true, true, true, s, .ja, true⟩ = .ja) ∧
    (b = .frei ↔ n = .ja ∧ u = .ja ∧ w = .nein ∧ WohnungBaumHaftung.haftet1319b ⟨true, true, true, s, .ja, true⟩ = .nein) ∧
    (b = .alt ↔ n = .nein) ∧ (b = .wald ↔ n = .ja ∧ u = .ja ∧ w = .ja) ∧ (b = .kein ↔ n = .ja ∧ u = .nein) := by
  cases n <;> cases u <;> cases w <;> cases s <;> decide

/-- **Satz:** Bild 7 bei Wasser über alle Antworten zum Beweis: Haftung und Entlastung nach der Lesart der Rechtsprechung; offen bleibt nur der ungeklärte Beweis. -/
theorem haftung_wohnung_wie_modell (m g : Wertung) :
    let wasser := auswerten ⟨.ja, .ja, m, g⟩ wohnungBaum
    (wasser = .freiWasser ↔ m = .ja ∧
      WohnungBaumHaftung.haftet1318 .rechtsprechung ⟨.herausgegossen true, true, true, true, false⟩ = .nein) ∧
    (wasser = .haftet ↔ m = .nein ∧
      WohnungBaumHaftung.haftet1318 .rechtsprechung ⟨.herausgegossen true, true, true, false, false⟩ = .ja) ∧
    (wasser = .offen ↔ m = .offen) ∧
    (auswerten ⟨.ja, .nein, m, g⟩ wohnungBaum = .haftet ∧
      WohnungBaumHaftung.haftet1318 .rechtsprechung ⟨.herausgeworfen, true, true, false, false⟩ = .ja) ∧
    (auswerten ⟨.nein, .nein, m, g⟩ wohnungBaum = .haftetSache ↔
      WohnungBaumHaftung.haftet1318 .rechtsprechung ⟨.herabfallendeSache g, true, true, false, false⟩ = .ja) ∧
    (auswerten ⟨.nein, .nein, m, g⟩ wohnungBaum = .kein ↔
      WohnungBaumHaftung.haftet1318 .rechtsprechung ⟨.herabfallendeSache g, true, true, false, false⟩ = .nein) := by
  cases m <;> cases g <;> decide

/-- **Satz:** Bild 8 folgt `haftungGebaeude` für alle Antworten ohne ‚unklar‘. -/
theorem haftung_gebaeude_wie_modell (a m s : Bool) :
    (auswerten ⟨.ofBool a, .ofBool m, .ofBool s⟩ gebaeudeBaum = .haftet ↔ HaftungDritte.haftungGebaeude a m s = .haftet) ∧
    (auswerten ⟨.ofBool a, .ofBool m, .ofBool s⟩ gebaeudeBaum = .frei ↔ HaftungDritte.haftungGebaeude a m s = .entfaellt) ∧
    (auswerten ⟨.ofBool a, .ofBool m, .ofBool s⟩ gebaeudeBaum = .keinTatbestand ↔ HaftungDritte.haftungGebaeude a m s = .keinTatbestand) := by
  cases a <;> cases m <;> cases s <;> decide

/-- **Satz:** Bild 9 über alle Antworten: Dach, Anrainerfläche oder weiter zum Weg. -/
theorem haftung_schnee_kaesten (d g : Wertung) :
    auswerten ⟨d, g⟩ schneeBaum =
      (if d = .ja then .dach else if d = .offen then .offen else if g = .ja then .anrainer else if g = .offen then .offen else .weiter) := by
  cases d <;> cases g <;> rfl

/-- **Satz:** Bild 10 ohne Vertrag und Kundenbesuch über alle Antworten: welche Kästen wann erreicht werden. -/
theorem haftung_weg_kaesten (verb m g : Wertung) :
    let b := auswerten ⟨.nein, .nein, verb, m, g⟩ wegBaum
    (b = .halter ↔ verb = .nein ∧ m = .ja ∧ g = .ja) ∧ (b = .verboten ↔ verb = .ja) ∧
    (b = .keinMangel ↔ verb = .nein ∧ m = .nein) ∧ (b = .leicht ↔ verb = .nein ∧ m = .ja ∧ g = .nein) ∧
    (b = .offen ↔ verb = .offen ∨ (verb = .nein ∧ (m = .offen ∨ (m = .ja ∧ g = .offen)))) := by
  cases verb <;> cases m <;> cases g <;> decide

/-- **Satz:** Bild 10 ohne Vertrag folgt `haftungWegehalter`: Halter nur bei Mangel, erlaubter Benützung und grobem Verschulden. -/
theorem haftung_weg_wie_modell (verb m : Bool) (g : Schadenersatz.Verschuldensgrad) :
    auswerten ⟨.nein, .nein, .ofBool verb, .ofBool m, .ofBool g.mindestensGrob⟩ wegBaum = .halter ↔
      HaftungDritte.haftungWegehalter m g verb = .haftet := by
  cases verb <;> cases m <;> cases g <;> decide

/-- **Satz:** Beim Arbeitsunfall mit Körperverletzung durch den Arbeitgeber ohne Vorsatz (kein Verkehrsmittel) verneint das Modell den Ersatz (§ 333 ASVG), bei Sachschaden nicht, bei erhöhter Haftpflicht (Verkehrsmittel) gilt das allgemeine Recht bis zur Versicherungssumme; der Baum nennt alle drei im selben Kasten. -/
theorem haftung_arbeit_wie_modell :
    auswerten ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ startBaum = .arbeit ∧
    ASVG.Dienstgeberhaftung.ergebnis ⟨.koerper, true, .dienstgeber, .leicht, false, .versicherter⟩ 1000 0 0 = .keinErsatz ∧
    ASVG.Dienstgeberhaftung.ergebnis ⟨.sache, true, .dienstgeber, .leicht, false, .versicherter⟩ 1000 0 0 = .allgemeineRegeln none ∧
    ASVG.Dienstgeberhaftung.ergebnis ⟨.koerper, true, .dienstgeber, .leicht, true, .versicherter⟩ 1000 0 500 = .allgemeineRegeln (some 500) := by
  decide

/-! ## Pflichtsätze -/

theorem haftung_blaetter_erreichbar :
    [(⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.nein, .ja, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein, .nein⟩,
      ⟨.nein, .nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .ja⟩,
      ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · startBaum) =
      [.arbeit, .kfz, .tier, .sache, .produkt, .amt, .verschulden] ∧
    [(⟨.ja, .nein, .nein⟩ : LageV), ⟨.ja, .ja, .nein⟩, ⟨.nein, .nein, .nein⟩, ⟨.nein, .nein, .ja⟩, ⟨.ja, .nein, .ja⟩, ⟨.offen, .nein, .nein⟩].map (auswerten · verschuldenBaum) =
      [.entlastung, .entlastungGrob, .klaeger, .klaegerTeil, .entlastungTeil, .offen] ∧
    [(⟨.ja, .ja, .nein, .nein⟩ : LageG), ⟨.ja, .nein, .ja, .nein⟩, ⟨.ja, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .offen⟩].map (auswerten · helferBaum) =
      [.repraesentant, .wieEigenes, .untuechtig, .selbst, .direkt, .offen] ∧
    [(⟨.ja, .ja, .nein⟩ : LageK), ⟨.ja, .nein, .ja⟩, ⟨.ja, .nein, .nein⟩, ⟨.nein, .nein, .nein⟩, ⟨.ja, .nein, .offen⟩].map (auswerten · kinderBaum) =
      [.provoziert, .aufsicht, .billig, .aelter, .offen] ∧
    [(⟨.ja, .nein, .nein⟩ : LageT), ⟨.nein, .nein, .ja⟩, ⟨.nein, .nein, .nein⟩, ⟨.offen, .nein, .nein⟩].map (auswerten · tierBaum) =
      [.taeter, .halterNein, .halter, .halterOffen] ∧
    [(⟨.ja, .ja, .nein, .ja⟩ : LageBm), ⟨.ja, .ja, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein⟩, ⟨.ja, .ja, .ja, .nein⟩,
      ⟨.ja, .ja, .nein, .offen⟩].map (auswerten · baumBaum) =
      [.haftet, .frei, .kein, .alt, .wald, .offen] ∧
    [(⟨.ja, .nein, .nein, .nein⟩ : LageWo), ⟨.nein, .nein, .nein, .ja⟩, ⟨.ja, .ja, .ja, .nein⟩, ⟨.nein, .nein, .nein, .nein⟩, ⟨.ja, .ja, .offen, .nein⟩].map (auswerten · wohnungBaum) =
      [.haftet, .haftetSache, .freiWasser, .kein, .offen] ∧
    [(⟨.ja, .nein, .nein⟩ : LageB), ⟨.ja, .ja, .ja⟩, ⟨.ja, .ja, .nein⟩, ⟨.ja, .offen, .nein⟩].map (auswerten · gebaeudeBaum) =
      [.keinTatbestand, .frei, .haftet, .offen] ∧
    [(⟨.ja, .nein⟩ : LageS), ⟨.nein, .ja⟩, ⟨.nein, .nein⟩, ⟨.offen, .nein⟩].map (auswerten · schneeBaum) = [.dach, .anrainer, .weiter, .offen] ∧
    [(⟨.ja, .nein, .nein, .nein, .nein⟩ : LageW), ⟨.nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .ja⟩,
      ⟨.nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .offen, .nein⟩].map (auswerten · wegBaum) =
      [.vertrag, .kunde, .verboten, .halter, .keinMangel, .leicht, .offen] := by
  decide

theorem haftung_offen_sichtbar :
    offeneGezeichnet Blatt.kasten [startBaum] = true ∧ offeneGezeichnet BlattV.kasten [verschuldenBaum] = true ∧
    offeneGezeichnet BlattG.kasten [helferBaum] = true ∧ offeneGezeichnet BlattK.kasten [kinderBaum] = true ∧
    offeneGezeichnet BlattT.kasten [tierBaum] = true ∧ offeneGezeichnet BlattBm.kasten [baumBaum] = true ∧
    offeneGezeichnet BlattWo.kasten [wohnungBaum] = true ∧ offeneGezeichnet BlattB.kasten [gebaeudeBaum] = true ∧
    offeneGezeichnet BlattW.kasten [wegBaum] = true ∧ offeneGezeichnet BlattS.kasten [schneeBaum] = true := by
  decide +kernel

theorem haftung_verlinkt :
    alleKnotenVerlinkt startDiagramm = true ∧ alleKnotenVerlinkt verschuldenDiagramm = true ∧ alleKnotenVerlinkt helferDiagramm = true ∧
    alleKnotenVerlinkt kinderDiagramm = true ∧ alleKnotenVerlinkt tierDiagramm = true ∧ alleKnotenVerlinkt baumDiagramm = true ∧
    alleKnotenVerlinkt wohnungDiagramm = true ∧ alleKnotenVerlinkt gebaeudeDiagramm = true ∧ alleKnotenVerlinkt wegDiagramm = true ∧ alleKnotenVerlinkt schneeDiagramm = true := by
  decide +kernel

theorem haftung_wohlgeformt :
    startDiagramm.Wohlgeformt ∧ verschuldenDiagramm.Wohlgeformt ∧ helferDiagramm.Wohlgeformt ∧ kinderDiagramm.Wohlgeformt ∧
    tierDiagramm.Wohlgeformt ∧ baumDiagramm.Wohlgeformt ∧ wohnungDiagramm.Wohlgeformt ∧ gebaeudeDiagramm.Wohlgeformt ∧ wegDiagramm.Wohlgeformt ∧ schneeDiagramm.Wohlgeformt := by
  decide +kernel

end AustrianLawLean.ABGB.DiagrammSchaden
