import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MRG.VeraenderungErsatz
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.ABGB.BestandGebrauch
import AustrianLawLean.WEG.Aenderung

/-!
# Entscheidungsbaum ‚Umbauen und Untervermieten: Darf ich das?‘

Drei Bilder: (1) Umbau in der Mietwohnung (§ 9 MRG, `NOR40026132`); (2) Änderung am Wohnungseigentumsobjekt (§ 16 WEG 2002, `NOR40263403`); (3) Untervermieten (§ 11 MRG, `NOR12032561`; § 30 Abs 2 Z 4 MRG,
`NOR40026135`; § 1098 ABGB, `NOR12018827`). Stand 29. Dezember 2026. Die Weichen kommen aus `MRG.VeraenderungErsatz`, `MRG.Kuendigung`, `ABGB.BestandGebrauch` und `WEG.Aenderung`; die
Vergleichssätze stehen unten.

## Befunde

* **Befund:** Stehen die Angaben fest, sagt Bild 1 ‚Zustimmung gilt als erteilt‘ genau dann, wenn die Fiktion des § 9 im Modell ‚ja‘ rechnet (`umbau_miete_wie_modell`).
* **Befund:** Das Eigentumsbild sagt ‚keine Zustimmung nötig‘ genau dann, wenn das Modell es so rechnet (`umbau_eigentum_ohne_zustimmung`).
* **Befund:** Steht fest, dass die Wohnung nicht mehr regelmäßig selbst bewohnt wird oder viel zu viel verlangt wird, warnt das Untervermietbild, und im Modell liegt
  der Grund des § 30 Abs 2 Z 4 vor (`unterverm_kuendigung_wie_modell`); wer nicht sicher dort wohnt, bekommt nie ein ‚Sie dürfen‘ (`unterverm_wohnt_unsicher`).

## Zweifel

* Ob eine Änderung „wesentlich“ ist (RS0069659: unwesentliche sind frei), ob die sieben Bedingungen des § 9 Abs 1 erfüllt sind und ob eine Beeinträchtigung möglich ist, bleiben Wertungen.
* Der Vermieter, der nicht binnen zwei Monaten ablehnt, ist fingiert zustimmend; ob die Anzeige klar genug war (RS0118666, 5 Ob 199/03f im Volltext gelesen), bleibt ebenfalls Wertung.
* § 9 nennt das Ende der zwei Monate nicht für Wochenenden; das Modell rechnet es nach § 903 ABGB (Anwendung).

## Nicht modelliert

* Die Entschädigung und die Wiederherstellung (§ 9 Abs 3, § 10), der Antrag bei der Baubehörde, die Untermiete als solche (Preis: § 26 MRG, Befristung), Kurzzeitvermietung (eigener Baum),
  Geschäftsraummiete.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Umbauen und Untervermieten als Entscheidungsbaum (§§ 9, 11, 30 MRG; § 1098 ABGB; § 16 WEG) | `umbau_miete_wie_modell`, `umbau_eigentum_ohne_zustimmung`, `unterverm_kuendigung_wie_modell`, `unterverm_verbot_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.MRG.DiagrammUmbau

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa sicherNein)
open AustrianLawLean.MRG.VeraenderungErsatz (zustimmungFingiert Untervermietung wichtigerGrund vermieterKannSichBerufen)
open AustrianLawLean.ABGB.BestandGebrauch (afterbestand1098)
open AustrianLawLean.WEG.Aenderung (Art Aenderung fiktionsfaehig Zustimmung zustimmung)

def linkV (n : Lean.Name) : String := docs `AustrianLawLean.MRG.VeraenderungErsatz (`AustrianLawLean.MRG.VeraenderungErsatz ++ n)
def linkK : String := docs `AustrianLawLean.MRG.Kuendigung `AustrianLawLean.MRG.Kuendigung.weitergabeGilt30Z4
def linkA : String := docs `AustrianLawLean.ABGB.BestandGebrauch `AustrianLawLean.ABGB.BestandGebrauch.afterbestand1098
def linkWeg (n : Lean.Name) : String := docs `AustrianLawLean.WEG.Aenderung (`AustrianLawLean.WEG.Aenderung ++ n)

/-! ## Erstes Bild: Umbau in der Mietwohnung -/

/-- Lage zum Umbau als Mieter. -/
structure LageU where
  /-- Sicher nur unwesentlich (RS0069659: geringfügig, leicht zu beseitigen, ohne Nachteil für Vermieter und Wohnung)? -/
  klein : Wertung := .offen
  /-- Gilt das MRG voll, oder ist es eine gemeinnützige Wohnung? -/
  voll : Wertung := .offen
  /-- Schriftlich und klar angezeigt? -/
  angezeigt : Wertung := .offen
  /-- Hat der Vermieter binnen zwei Monaten abgelehnt? -/
  abgelehnt : Wertung := .offen
  /-- Sind zwei Monate seit Zugang sicher vorbei? -/
  vorbei : Wertung := .offen
  /-- Eine der bevorzugten Änderungen (Wasser, Strom, Gas, Heizung, Bad, Energiesparen, Förderung, Telefon, Antenne)? -/
  bevorzugt : Wertung := .offen

inductive BlattU where
  | frei
  | vertrag
  | anzeigen
  | ablehnungBevorzugt
  | ablehnung
  | fingiert
  | warten
  deriving DecidableEq, Repr

def umbauBaum : Baum LageU BlattU :=
  nurJa "klein" "Sicher nur Kleinigkeiten\nwie Ausmalen oder ein\nloser Teppich, leicht\nentfernbar und ohne\nSchaden? (Fliesen,\nParkett, Wände zählen\nnicht.)" (fun l => l.klein = .ja) "NOR40026132" (linkV `zustimmungNichtVerweigerbar) (.blatt .frei)
    (nurJa "voll" "Gilt das Mietrechtsgesetz\nvoll, oder ist es eine\ngemeinnützige Wohnung?\n(siehe Miethöhe, Bild 1)" (fun l => l.voll = .ja) "NOR40026132" (linkV `zustimmungFingiert)
      (nurJa "anz" "Haben Sie dem Vermieter\ndie Änderung schriftlich\nund genau beschrieben\n(Nachweis)?" (fun l => l.angezeigt = .ja) "NOR40026132" (linkV `zustimmungFingiert)
        (nurJa "nein" "Hat der Vermieter binnen\nzwei Monaten abgelehnt?" (fun l => l.abgelehnt = .ja) "NOR40026132" (linkV `zustimmungFingiert)
          (nurJa "bev" "Geht es um Wasser, Strom,\nGas, Heizung, Bad,\nEnergiesparen, Förderung,\nTelefon oder eine nötige\nAntenne (kein Anschluss\nmöglich)?" (fun l => l.bevorzugt = .ja) "NOR40026132" (linkV `zustimmungNichtVerweigerbar) (.blatt .ablehnungBevorzugt) (.blatt .ablehnung))
          (nurJa "zeit" "Sind seit dem Zugang\nsicher zwei Monate ohne\nAntwort vergangen?" (fun l => l.vorbei = .ja && l.abgelehnt = .nein) "NOR40026132" (linkV `zustimmungFingiert) (.blatt .fingiert) (.blatt .warten)))
        (.blatt .anzeigen))
      (.blatt .vertrag))

def BlattU.kasten : BlattU → Kasten
  | .frei => ⟨"u-frei", "Frei: solche\nKleinigkeiten brauchen\nnach dem Gesetz keine\nZustimmung. Gilt das\nGesetz nicht voll, kann\nder Vertrag strenger\nsein. Beim Auszug\nzurückbauen, wenn\nverlangt.", .ende, "NOR40026132", linkV `zustimmungNichtVerweigerbar⟩
  | .vertrag => ⟨"u-vertrag", "Offen: Dann entscheidet\nder Vertrag. Ohne\nZustimmung nichts\nGrößeres umbauen;\nSchweigen ist keine\nZusage. Schriftlich\nfragen.", .ende, "NOR40026132", linkV `zustimmungFingiert⟩
  | .anzeigen => ⟨"u-anzeigen", "Zuerst schriftlich\nanzeigen: was, wie, von\nwem, wer zahlt. Am besten\neingeschrieben. Die\nAnzeige muss die Änderung\nklar beschreiben. Noch\nnicht bauen.", .ende, "NOR40026132", linkV `zustimmungFingiert⟩
  | .ablehnungBevorzugt => ⟨"u-bev", "Offen: Bei diesen\nÄnderungen darf er oft\nnicht ablehnen (wenn\nalles fachgerecht ist,\nSie zahlen, niemand und\nnichts leidet). Antrag an\nSchlichtungsstelle oder\nGericht. Bis dahin nicht\nbauen.", .ende, "NOR40026132", linkV `zustimmungNichtVerweigerbar⟩
  | .ablehnung => ⟨"u-nein", "Offen: Er darf nur\nablehnen, wenn eine\ngesetzliche Bedingung\nfehlt. Prüfen lassen; bis\nzur Zustimmung nicht\nbauen.", .ende, "NOR40026132", linkV `zustimmungNichtVerweigerbar⟩
  | .fingiert => ⟨"u-fiktion", "Offen: Zwei Monate ohne\nAblehnung: Die Zustimmung\ngilt als erteilt, wenn\ndie Anzeige klar war.\nBaugenehmigung und\nFachbetrieb bleiben\nnötig.", .ende, "NOR40026132", linkV `zustimmungFingiert⟩
  | .warten => ⟨"u-warten", "Noch warten: Die Frist\nläuft zwei Monate ab\nZugang (endet sie am\nWochenende oder Feiertag,\nam nächsten Werktag).\nNicht vorher bauen.", .ende, "NOR40026132", linkV `zustimmungFingiert⟩

/-! ## Zweites Bild: Änderung im Wohnungseigentum -/

/-- Lage zum Umbau im Wohnungseigentum. -/
structure LageW where
  /-- Können die Interessen anderer Eigentümer beeinträchtigt sein? -/
  beeintraechtigung : Wertung := .offen
  /-- Barrierefreiheit, Wallbox (langsam), Solaranlage Reihenhaus, steckerfertige PV, Beschattung, einbruchsichere Tür? -/
  bevorzugt : Wertung := .offen
  /-- Schriftlich mit Rechtsfolgen verständigt? -/
  verstaendigt : Wertung := .offen
  widersprochen : Wertung := .offen
  vorbei : Wertung := .offen

inductive BlattW where
  | ohne
  | verstaendigen
  | widerspruch
  | fiktion
  | warten
  | alle
  deriving DecidableEq, Repr

def eigentumBaum : Baum LageW BlattW :=
  sicherNein "bee" "Kann ein anderer\nEigentümer betroffen sein\n(Aussehen, Lärm,\nSicherheit, Statik,\ngemeinsame Teile)?" LageW.beeintraechtigung "NOR40263403" (linkWeg `zustimmung) (.blatt .ohne)
    (nurJa "bev" "Barrierefreier Umbau,\nlangsame Ladestation,\nsichere Tür, passende\nBeschattung,\nStecker-Solar auf\nBalkon/Terrasse oder\nSolar am\nReihen-/Einzelhaus?" (fun l => l.bevorzugt = .ja) "NOR40263403" (linkWeg `fiktion)
      (nurJa "ver" "Haben alle eine\nVerständigung bekommen,\ndie die Änderung klar\nbeschreibt und sagt, was\nSchweigen bedeutet?" (fun l => l.verstaendigt = .ja) "NOR40263403" (linkWeg `fiktion)
        (nurJa "wid" "Hat jemand schriftlich\nwidersprochen?" (fun l => l.widersprochen = .ja) "NOR40263403" (linkWeg `fiktion) (.blatt .widerspruch)
          (nurJa "zeit" "Sind zwei Monate seit dem\nZugang bei allen sicher\nvorbei?" (fun l => l.vorbei = .ja && l.widersprochen = .nein) "NOR40263403" (linkWeg `fiktion) (.blatt .fiktion) (.blatt .warten)))
        (.blatt .verstaendigen))
      (.blatt .alle))

def BlattW.kasten : BlattW → Kasten
  | .ohne => ⟨"w-ohne", "Keine Zustimmung nötig.\nKosten tragen Sie.\nBehördliche Bewilligungen\nund die Regeln der\nHausverwaltung prüfen.", .ende, "NOR40263403", linkWeg `zustimmung⟩
  | .verstaendigen => ⟨"w-ver", "Zuerst alle Miteigentümer\nverständigen: an ihre\nAnschrift senden (Aushang\ngenügt nicht), Änderung\nklar beschreiben und die\nFolge des Schweigens\nnennen. Noch nicht bauen.", .ende, "NOR40263403", linkWeg `fiktion⟩
  | .widerspruch => ⟨"w-wid", "Offen: Bei Widerspruch\nkann das Gericht die\nZustimmung ersetzen, wenn\ndie gesetzlichen\nBedingungen erfüllt sind.\nBeraten lassen. Bis dahin\nnicht bauen.", .ende, "NOR40263403", linkWeg `ersetzbarW⟩
  | .fiktion => ⟨"w-fiktion", "Offen: Zwei Monate ohne\nWiderspruch: Die\nZustimmung gilt. Wer\nwesentlich und auf Dauer\nbeeinträchtigt wäre, muss\ndas trotzdem nicht\ndulden.", .ende, "NOR40263403", linkWeg `fiktion⟩
  | .warten => ⟨"w-warten", "Noch warten: zwei Monate\nab Zugang bei jedem (am\nWochenende oder Feiertag\nbis zum nächsten\nWerktag).", .ende, "NOR40263403", linkWeg `fiktion⟩
  | .alle => ⟨"w-alle", "Offen: Alle Miteigentümer\nmüssen zustimmen. Fehlt\neine Zustimmung, kann das\nGericht sie ersetzen,\nwenn die Änderung\nzulässig ist. Bis dahin\nnicht bauen.", .ende, "NOR40263403", linkWeg `ersetzbarW⟩

/-! ## Drittes Bild: Untervermieten -/

/-- Lage zum Untervermieten. -/
structure LageS where
  /-- Wohnen Sie selbst sicher weiter regelmäßig in der Wohnung (§ 30 Abs 2 Z 4 Satz 2)? -/
  wohnt : Wertung := .offen
  /-- Verlangen Sie deutlich mehr, als Sie selbst für den Teil zahlen? -/
  teuer : Wertung := .offen
  /-- Verbietet der Vertrag die Untervermietung? -/
  verbot : Wertung := .offen
  voll : Wertung := .offen
  /-- Gemeinnützige Bauvereinigung mit beschränktem Personenkreis (§ 11 Abs 2)? -/
  kreis : Wertung := .offen
  /-- Gibt es einen wichtigen Grund gegen die Untervermietung? -/
  grund : Wertung := .offen
  /-- Entsteht dem Vermieter ein Nachteil? -/
  nachteil : Wertung := .offen

inductive BlattS where
  | ganzWeg
  | wucher
  | ohneVerbot
  | verbotGilt
  | verbotWirktNicht
  | offen
  deriving DecidableEq, Repr

def untervermietBaum : Baum LageS BlattS :=
  nurJa "wohnt" "Wohnen Sie selbst sicher\nweiter regelmäßig in der\nWohnung?" (fun l => l.wohnt = .ja) "NOR40026135" linkK
    (sicherNein "teuer" "Verlangen Sie deutlich\nmehr, als Sie selbst für\ndiesen Teil zahlen (samt\nMöbeln und Leistungen)?" LageS.teuer "NOR40026135" linkK
      (sicherNein "verbot" "Verbietet Ihr Vertrag das\nUntervermieten\nausdrücklich?" LageS.verbot "NOR12018827" linkA (.blatt .ohneVerbot)
        (nurJa "voll" "Gilt das Mietrechtsgesetz\nvoll, oder ist es eine\ngemeinnützige Wohnung?" (fun l => l.voll = .ja) "NOR12032561" (linkV `vermieterKannSichBerufen)
          (sicherNein "kreis" "Genossenschaft nur für\nBeschäftigte bestimmter\nBetriebe oder Berufe?" LageS.kreis "NOR12032561" (linkV `vermieterKannSichBerufen)
            (nurJa "grund" "Gibt es sicher keinen\nwichtigen Grund dagegen?\n(Überbelegung, Wucher,\nganze Wohnung,\nStörenfried)" (fun l => l.grund = .nein) "NOR12032561" (linkV `wichtigerGrund) (.blatt .verbotWirktNicht) (.blatt .offen))
            (.blatt .verbotGilt))
          (.blatt .verbotGilt)))
      (.blatt .wucher))
    (.blatt .ganzWeg)

def BlattS.kasten : BlattS → Kasten
  | .ganzWeg => ⟨"s-ganz", "Vorsicht: Wohnen Sie\nnicht mehr regelmäßig\nselbst dort, kann das als\nWeitergabe der ganzen\nWohnung gelten:\nKündigung. Ausnahme: Sie\nbrauchen sie offenbar\nbald dringend, oder der\nVermieter hat zugestimmt.", .ende, "NOR40026135", linkK⟩
  | .wucher => ⟨"s-teuer", "Vorsicht: Ein überhöhter\nUntermietzins kann zur\nKündigung führen (außer\nder Vermieter hat ihm\nzugestimmt). Verlangen\nSie nur, was der Teil\nangemessen wert ist.", .ende, "NOR40026135", linkK⟩
  | .ohneVerbot => ⟨"s-ok", "Offen: Ohne Verbot dürfen\nSie meist einen Teil\nuntervermieten, wenn der\nVermieter dadurch keinen\nNachteil hat. Melden Sie\nes ihm trotzdem.", .ende, "NOR12018827", linkA⟩
  | .verbotGilt => ⟨"s-verbot", "Offen: Ein ausdrückliches\nVerbot im Vertrag gilt\ndann in der Regel. Nicht\nohne Zustimmung\nuntervermieten.", .ende, "NOR12018827", linkA⟩
  | .verbotWirktNicht => ⟨"s-wirkt", "Offen: Ohne wichtigen\nGrund hilft dem Vermieter\ndas Verbot nicht.\nSchriftlich ankündigen;\nbei Streit\nSchlichtungsstelle oder\nGericht.", .ende, "NOR12032561", linkV `vermieterKannSichBerufen⟩
  | .offen => ⟨"s-offen", "Offen: Ob ein wichtiger\nGrund vorliegt,\nentscheidet der\nEinzelfall. Vorher\nberaten lassen.", .ende, "NOR12032561", linkV `wichtigerGrund⟩

/-! ## Die Bilder -/

def umbauDiagramm : Diagramm := zeichnen "Umbauen als Mieter" BlattU.kasten umbauBaum
def eigentumDiagramm : Diagramm := zeichnen "Umbauen im Wohnungseigentum" BlattW.kasten eigentumBaum
def untervermietDiagramm : Diagramm := zeichnen "Darf ich untervermieten?" BlattS.kasten untervermietBaum

/-! ## Sätze -/

/-- **Befund (§ 9):** Für eine Anzeige am `anzeige` und eine Ablehnung am `ablehnung` sagt das Bild ‚Zustimmung gilt‘ genau dann, wenn das Modell die
Fiktion ‚ja‘ rechnet; die Angaben zur Frist im Bild kommen dabei aus denselben Daten. -/
theorem umbau_miete_wie_modell (ablehnung : Option Grundlagen.Datum) :
    let k := Grundlagen.Fristende.argKalender .offen
    let anzeige : Grundlagen.Datum := ⟨2027, 3, 15⟩
    let stichtag : Grundlagen.Datum := ⟨2027, 6, 1⟩
    ablehnung ∈ [none, some ⟨2027, 5, 17⟩, some ⟨2027, 5, 18⟩] →
    (auswerten ({ klein := .nein, voll := .ja, angezeigt := .ja,
                  abgelehnt := match ablehnung with
                    | some a => Grundlagen.MaterielleFrist.inFrist k (Grundlagen.Datum.plusMonate anzeige 2) a
                    | none => .nein,
                  vorbei := (Grundlagen.MaterielleFrist.inFrist k (Grundlagen.Datum.plusMonate anzeige 2) stichtag).nicht } : LageU) umbauBaum
        = .fingiert ↔ zustimmungFingiert k anzeige ablehnung stichtag = .ja) := by
  intro k anzeige stichtag h
  rcases List.mem_cons.1 h with h | h
  · subst h; decide +kernel
  rcases List.mem_cons.1 h with h | h
  · subst h; decide +kernel
  rcases List.mem_cons.1 h with h | h
  · subst h; decide +kernel
  · cases h

/-- **Befund (§ 16 WEG):** Das Eigentumsbild sagt ‚keine Zustimmung‘ genau dann, wenn auch das Modell es sagt. -/
theorem umbau_eigentum_ohne_zustimmung (w : Wertung) (art : Art) :
    auswerten ({ beeintraechtigung := w } : LageW) eigentumBaum = .ohne ↔ zustimmung { art := art, beeintraechtigungMoeglich := w } = .nichtErforderlich := by
  have h1 : auswerten ({ beeintraechtigung := w } : LageW) eigentumBaum = .ohne ↔ w = .nein := by cases w <;> decide
  have h2 : zustimmung { art := art, beeintraechtigungMoeglich := w } = .nichtErforderlich ↔ w = .nein := by
    cases w
    · cases h : AustrianLawLean.WEG.Aenderung.ersetzbarW { art := art, beeintraechtigungMoeglich := .ja } <;> simp [zustimmung, h]
    · simp [zustimmung]
    · simp [zustimmung]
  rw [h1, h2]

/-- **Befund (§ 16 Abs 5 WEG):** Die im Bild genannten Änderungen sind genau die, für die das Modell die Zustimmungsfiktion kennt. -/
theorem umbau_eigentum_fiktionsarten :
    fiktionsfaehig .barrierefrei = true ∧ fiktionsfaehig (.ladestation true) = true ∧ fiktionsfaehig (.ladestation false) = false ∧
    fiktionsfaehig .einbruchsichereTuer = true ∧ fiktionsfaehig .beschattung = true ∧ fiktionsfaehig .pvSteckerfertig = true ∧
    fiktionsfaehig .solaranlageReihenhaus = true ∧ fiktionsfaehig .sonstige = false := by decide

/-- **Befund (§ 16 Abs 5 WEG):** Ohne Widerspruch gilt die Zustimmung bei einer Wallbox erst nach den zwei Monaten; das Bild sagt dann ‚gilt‘, vorher ‚warten‘. -/
theorem umbau_eigentum_fiktion_wie_modell :
    let v : AustrianLawLean.WEG.Aenderung.Verstaendigung := { beschreibungKlar := .ja, zugang := ⟨2027, 3, 1⟩ }
    AustrianLawLean.WEG.Aenderung.fiktion (.ladestation true) v none ⟨2027, 5, 4⟩ = .zustimmungFingiert ∧
    AustrianLawLean.WEG.Aenderung.fiktion (.ladestation true) v none ⟨2027, 4, 1⟩ = .fristLaeuft ∧
    auswerten ({ bevorzugt := .ja, verstaendigt := .ja, widersprochen := .nein, vorbei := .ja } : LageW) eigentumBaum = .fiktion ∧
    auswerten ({ bevorzugt := .ja, verstaendigt := .ja, widersprochen := .nein, vorbei := .nein } : LageW) eigentumBaum = .warten := by decide +kernel

/-- **Befund (§ 30 Abs 2 Z 4):** Steht fest, dass Sie nicht mehr regelmäßig dort wohnen (und die Wohnung nicht dringend brauchen) oder dass
Sie viel zu viel verlangen, führt das Bild zur Warnung, und das Modell hat den Kündigungsgrund. -/
theorem unterverm_kuendigung_wie_modell :
    auswerten ({ wohnt := .nein } : LageS) untervermietBaum = .ganzWeg ∧
    AustrianLawLean.MRG.Kuendigung.weitergabeGilt30Z4 false true .nein = .ja ∧
    AustrianLawLean.MRG.Kuendigung.liegtVor { ganzWeitergegeben := true, benoetigtInNaherZeit := .nein } .z4 = .ja ∧
    auswerten ({ wohnt := .ja, teuer := .ja } : LageS) untervermietBaum = .wucher ∧
    AustrianLawLean.MRG.Kuendigung.liegtVor { unverhaeltnismaessigHoheGegenleistung := .ja } .z4 = .ja := by decide

/-- **Befund (§ 30 Abs 2 Z 4):** Wer nicht sicher weiter dort wohnt, bekommt nie ‚Sie dürfen‘. -/
theorem unterverm_wohnt_unsicher (l : LageS) (h : l.wohnt ≠ .ja) : auswerten l untervermietBaum = .ganzWeg := by
  obtain ⟨w, t, v, vo, k, gr, n⟩ := l
  cases w
  · exact absurd rfl h
  all_goals cases t <;> cases v <;> cases vo <;> cases k <;> cases gr <;> cases n <;> decide

/-- Eine Untervermietung eines Teils ohne jeden wichtigen Grund. -/
def harmlos : Untervermietung where
  zurGaenze := false
  untermietzinsUnverhaeltnismaessig := .nein
  bewohnerNachAufnahme := 2
  wohnraeume := 3
  friedensstoerungZuBesorgen := .nein
  sonstigeWichtigeGruende := .nein

/-- **Befund (§ 11, § 1098):** ‚Verbot wirkt nicht‘ nur, wo der Vermieter sich nach dem Modell nicht darauf berufen kann; ‚ohne Verbot‘ folgt § 1098:
Steht fest, dass kein Nachteil entsteht, gibt das Gesetz das Recht. -/
theorem unterverm_verbot_wie_modell :
    vermieterKannSichBerufen true false harmlos = .nein ∧
    auswerten ({ wohnt := .ja, teuer := .nein, verbot := .ja, voll := .ja, kreis := .nein, grund := .nein } : LageS) untervermietBaum = .verbotWirktNicht ∧
    auswerten ({ wohnt := .ja, teuer := .nein, verbot := .ja, voll := .ja, grund := .nein } : LageS) untervermietBaum = .verbotGilt ∧
    vermieterKannSichBerufen true true harmlos = .ja ∧
    auswerten ({ wohnt := .ja, teuer := .nein, verbot := .nein, nachteil := .nein } : LageS) untervermietBaum = .ohneVerbot ∧
    afterbestand1098 .nein false = .ja ∧
    vermieterKannSichBerufen false false harmlos = .nein := by decide

/-- **Befund:** Jedes Blatt aller Bäume ist erreichbar. -/
theorem umbau_jedes_blatt :
    [({ klein := .ja } : LageU), {}, { voll := .ja }, { voll := .ja, angezeigt := .ja, abgelehnt := .ja, bevorzugt := .ja },
      { voll := .ja, angezeigt := .ja, abgelehnt := .ja }, { voll := .ja, angezeigt := .ja, abgelehnt := .nein, vorbei := .ja },
      { voll := .ja, angezeigt := .ja }].map (auswerten · umbauBaum) =
        [.frei, .vertrag, .anzeigen, .ablehnungBevorzugt, .ablehnung, .fingiert, .warten] ∧
    [({ beeintraechtigung := .nein } : LageW), { bevorzugt := .ja }, { bevorzugt := .ja, verstaendigt := .ja, widersprochen := .ja },
      { bevorzugt := .ja, verstaendigt := .ja, widersprochen := .nein, vorbei := .ja }, { bevorzugt := .ja, verstaendigt := .ja }, {}].map (auswerten · eigentumBaum) =
        [.ohne, .verstaendigen, .widerspruch, .fiktion, .warten, .alle] ∧
    [({ } : LageS), { wohnt := .ja }, { wohnt := .ja, teuer := .nein, verbot := .nein }, { wohnt := .ja, teuer := .nein },
      { wohnt := .ja, teuer := .nein, voll := .ja, kreis := .nein, grund := .nein }, { wohnt := .ja, teuer := .nein, voll := .ja, kreis := .nein }].map (auswerten · untervermietBaum) =
        [.ganzWeg, .wucher, .ohneVerbot, .verbotGilt, .verbotWirktNicht, .offen] := by
  decide

theorem umbau_anfang :
    (umbauDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["klein"] ∧
    (eigentumDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["bee"] ∧
    (untervermietDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["wohnt"] := by decide +kernel

theorem umbau_offen_sichtbar :
    offeneGezeichnet BlattU.kasten [umbauBaum] = true ∧ offeneGezeichnet BlattW.kasten [eigentumBaum] = true ∧
    offeneGezeichnet BlattS.kasten [untervermietBaum] = true := by decide +kernel

theorem umbau_verlinkt : alleKnotenVerlinkt umbauDiagramm = true ∧ alleKnotenVerlinkt eigentumDiagramm = true ∧ alleKnotenVerlinkt untervermietDiagramm = true := by decide +kernel

theorem umbau_wohlgeformt : umbauDiagramm.Wohlgeformt ∧ eigentumDiagramm.Wohlgeformt ∧ untervermietDiagramm.Wohlgeformt := by decide +kernel

theorem umbau_pfeile_eindeutig :
    (umbauDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (eigentumDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (untervermietDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by decide +kernel

end AustrianLawLean.MRG.DiagrammUmbau
