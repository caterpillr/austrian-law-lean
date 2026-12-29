import AustrianLawLean.ABGB.DiagrammErbfolge
import AustrianLawLean.ABGB.Schenkungsanrechnung
import AustrianLawLean.ABGB.VerjaehrungKurzeFristen
import AustrianLawLean.ABGB.Erbunwuerdigkeit

/-!
# Entscheidungsbaum ‚Pflichtteil: Was steht mir zu und bis wann?‘

Vier Bilder: (1) wer hat Anspruch (§§ 756 bis 760 ABGB), (2) Enterbung und Minderung (§§ 770 bis 776), (3) Verjährung (§§ 765 Abs 2, 1487a), (4) Schenkungen (§§ 781 bis 792).
Stand 29. Dezember 2026.

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ABGB (`10001622`): § 757 (`NOR40172970`), § 758 (`NOR40193076`), § 759 (`NOR40172972`), § 760 (`NOR40172973`),
§ 765 (`NOR40172978`), § 770 (`NOR40172983`), § 773 (`NOR40172986`), § 774 (`NOR40172988`), § 776 (`NOR40172990`), § 782 (`NOR40172996`), § 783 (`NOR40172997`), § 784 (`NOR40172998`),
§ 746 (`NOR40173042`), § 789 (`NOR40173003`), § 792 (`NOR40173006`), § 1487a (`NOR40173068`), § 1503 (`NOR40279769`).

OGH: 2 Ob 117/21a (Volltext gelesen): Die kurze Frist beginnt mit Kenntnis der anspruchsbegründenden Tatsachen, beim Pflichtteil frühestens ein Jahr nach dem Tod (RS0133859).
RS0133335, RS0133712, RS0133711, RS0135236 (Schenkungen, Vermögensopfer).

## Befunde

* **Befund:** Wer weniger als vier Jahre nach dem Tod fragt, ist mit dem Pflichtteil nicht verjährt, weil die kurze Frist frühestens ein Jahr nach dem Tod beginnt (`frist_beispiele`).
* **Befund:** Eine Schenkung an eine pflichtteilsberechtigte Person zählt ohne Zeitgrenze, an andere nur innerhalb von zwei Jahren (`schenkung_wie_modell`).

## Spannungen

* **Enterbung und Minderung sind Wertungen.** Den Grund beweist der Pflichtteilsschuldner (§ 774 Abs 1). Die Bilder enden deshalb mit ‚offen‘ und der Frist.
* **Verzeihen.** Nach § 773 Abs 1 widerruft nur eine letztwillige Handlung; bloßes Verzeihen zählt nur, wenn der Verstorbene nicht mehr testieren konnte (§ 773 Abs 2).

## Nicht modelliert

* Die Höhe in Geld (Modul `ABGB.PflichtteilBerechnungAuskunft`), Stundung (Modul `ABGB.PflichtteilFaelligkeitStundung`), Erbunwürdigkeit (nur genannt), Pflegevermächtnis,
  die Hemmung der Verjährung, das Recht für Todesfälle vor 2017.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Pflichtteil als Entscheidungsbaum (§§ 756 bis 792, 1487a ABGB) | `quoten_beispiele`, `frist_beispiele`, `schenkung_wie_modell`, `enterbt_bleibt_offen`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.DiagrammPflichtteil

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.Erbrecht
open AustrianLawLean.ABGB.DiagrammErbfolge (nurJa sicherNein linkErb linkHausrat)
open AustrianLawLean.ABGB.Schenkungsanrechnung (SchenkungPflichtteil pruefeHinzurechnungPflichtteil istHinzuzurechnen)
open AustrianLawLean.ABGB.VerjaehrungKurzeFristen (Erbanspruch ende LesartLang)

def linkSchenk (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Schenkungsanrechnung (`AustrianLawLean.ABGB.Schenkungsanrechnung ++ n)
def linkFrist (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.VerjaehrungKurzeFristen (`AustrianLawLean.ABGB.VerjaehrungKurzeFristen ++ n)
def linkEnterb (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Erbunwuerdigkeit (`AustrianLawLean.ABGB.Erbunwuerdigkeit ++ n)

/-! ## Die Lage -/

/-- Was das Testament anordnet. -/
inductive Anordnung where
  | ganz
  | halb
  | unklar
  deriving DecidableEq, Repr

/-- Was man weiß; alles darf unbekannt sein. -/
structure Lage where
  /-- Gestorben nach dem 31. Dezember 2016? -/
  nachReform : Wertung
  /-- Nachkomme, oder beim Tod Ehegatte oder eingetragene Partnerin oder Partner mit gesetzlichem Erbrecht (§§ 746, 758)? -/
  berechtigt : Wertung
  /-- Enkel oder Urenkel, dessen verbindender Elternteil lebt und nicht ausgeschlossen ist? -/
  elternteilVor : Wertung
  /-- Verzicht (selbst oder Vorfahr) oder eigene Ausschlagung? -/
  verzichtet : Wertung
  /-- Enterbt oder letztwillig gemindert? -/
  enterbt : Wertung
  /-- Enterbung widerrufen (§ 773 Abs 1)? -/
  widerrufen : Wertung
  anordnung : Anordnung
  /-- Lange Zeit kein Naheverhältnis (§ 776 Abs 1)? -/
  keinNahe : Wertung
  /-- Der Verstorbene mied den Kontakt grundlos oder gab Anlass (§ 776 Abs 2)? -/
  eigeneSchuld : Wertung
  /-- Tod sicher weniger als vier Jahre her? -/
  wenigerVier : Wertung
  /-- Kenntnis seit weniger als drei Jahren? -/
  kenntnisFrisch : Wertung
  /-- Ausnahme nach § 784 ohne abweichende Vereinbarung? -/
  ausnahme : Wertung
  /-- Beschenkte beim Schenken und beim Tod pflichtteilsberechtigt? -/
  beideBerechtigt : Wertung
  /-- Hatte die verlangende Person schon beim Schenken Anspruch (§ 782 Abs 2)? -/
  damals : Wertung
  /-- Endgültiger Übergang sicher mehr als zwei Jahre vor dem Tod? -/
  ueberZwei : Wertung

inductive Blatt where
  | alt
  | keinAnspruch
  | klaeren
  | elternteil
  | verzicht
  | weiterEnterbt
  | anspruch
  | widerrufen
  | enterbtOffen
  | vollFordern
  | minderOffen
  | nochNicht
  | bald
  | fristOffen
  | ausnahme
  | zaehltImmer
  | nichtDamals
  | zuAlt
  | zaehlt
  | schenkOffen
  deriving DecidableEq, Repr

/-! ## Die Bilder -/

def werBaum : Baum Lage Blatt :=
  nurJa "p-datum" "Ist die verstorbene\nPerson nach dem 31.\nDezember 2016 gestorben?" Lage.nachReform "NOR40279769" (linkHausrat `neuesErbrecht)
    (.fragen3 "p-wer" "Sind Sie Kind, Enkel\noder Urenkel, oder waren\nSie beim Tod verheiratet\noder verpartnert (ohne\nScheidungsverfahren mit\nfertiger Aufteilungs-\nvereinbarung)?" Lage.berechtigt "NOR40172970" (linkErb `istAbstraktPflichtteilsberechtigt)
      (nurJa "p-enkel" "Sind Sie Enkel oder\nUrenkel, und hat beim\nTod der Elternteil, über\nden Sie verwandt sind,\nnoch gelebt, ohne\nenterbt oder\nausgeschlossen zu sein?" Lage.elternteilVor "NOR40193076" (linkErb `pflichtteilStamm)
        (.blatt .elternteil)
        (nurJa "p-verz" "Haben Sie oder ein\nVorfahr auf Erbe oder\nPflichtteil verzichtet\n(beim Notar oder vor\nGericht), oder haben Sie\ndie Erbschaft\nausgeschlagen?" Lage.verzichtet "NOR40172973" (linkErb `pflichtteilStamm)
          (.blatt .verzicht)
          (nurJa "p-enterbt" "Wurden Sie enterbt oder\nwurde Ihr Pflichtteil im\nTestament auf die Hälfte\ngesetzt?" Lage.enterbt "NOR40172983" (linkEnterb `pruefeEnterbung)
            (.blatt .weiterEnterbt) (.blatt .anspruch))))
      (.blatt .keinAnspruch) (.blatt .klaeren))
    (.blatt .alt)

def enterbtBaum : Baum Lage Blatt :=
  nurJa "e-wid" "Wurde die Enterbung\nspäter widerrufen:\nausdrücklich, durch\nWiderruf dieses\nTestaments oder indem\nein späteres Testament\nIhnen etwas zuwendet?" Lage.widerrufen "NOR40172986" (linkEnterb `pruefeEnterbung)
    (.blatt .widerrufen)
    (.frage { id := "e-art", text := "Was steht im\nTestament?", zahl := 3,
              antwort := fun i => if i = 0 then "ganz\nenterbt" else if i = 1 then "nur halber\nPflichtteil" else "weiß\nnicht",
              wert := fun l => match l.anordnung with | .ganz => 0 | .halb => 1 | .unklar => 2,
              nor := "NOR40172990", url := linkErb `pflichtteilsminderungZulaessig }
      (fun i => if i = 0 then .blatt .enterbtOffen
        else if i = 1 then
          sicherNein "e-nahe" "Gab es über lange Zeit\nkein Verhältnis, wie es\nunter Angehörigen üblich\nist?" Lage.keinNahe "NOR40172990" (linkErb `pflichtteilsminderungZulaessig)
            (.blatt .vollFordern)
            (nurJa "e-schuld" "Hat die verstorbene\nPerson den Kontakt ohne\nGrund gemieden oder\nselbst dazu Anlass\ngegeben?" Lage.eigeneSchuld "NOR40172990" (linkErb `pflichtteilsminderungZulaessig)
              (.blatt .vollFordern) (.blatt .minderOffen))
        else .blatt .enterbtOffen))

def fristBaum : Baum Lage Blatt :=
  nurJa "f-vier" "Ist der Tod sicher\nweniger als vier Jahre\nher?" Lage.wenigerVier "NOR40173068" (linkFrist `kurzBeginn)
    (.blatt .nochNicht)
    (nurJa "f-kenn" "Wissen Sie erst seit\nweniger als drei Jahren\nvon allem, was Ihren\nAnspruch begründet (etwa\nvom Testament)?" Lage.kenntnisFrisch "NOR40173068" (linkFrist `endeKurz)
      (.blatt .bald) (.blatt .fristOffen))

def schenkBaum : Baum Lage Blatt :=
  nurJa "g-ausn" "Kam das Geschenk sicher\naus laufendem Einkommen,\nfür gemeinnützige Zwecke\noder aus Anstand oder\nPflicht, ohne andere\nAbrede?" Lage.ausnahme "NOR40172998" (linkSchenk `SchenkungsAusnahme784)
    (.blatt .ausnahme)
    (.fragen3 "g-beide" "War die beschenkte\nPerson beim Schenken und\nbeim Tod Kind, Enkel\noder Ehe- oder\nPartnerperson?" Lage.beideBerechtigt "NOR40172997" (linkSchenk `pruefeHinzurechnungPflichtteil)
      (.blatt .zaehltImmer)
      (sicherNein "g-damals" "Hatte die verstorbene\nPerson beim Schenken\nschon ein Kind (für Ehe-\nund Partnerpersonen:\nwaren Sie da schon\nverheiratet oder\nverpartnert)?" Lage.damals "NOR40172996" (linkSchenk `pruefeHinzurechnungPflichtteil)
        (.blatt .nichtDamals)
        (.fragen3 "g-zwei" "Ging das Geschenk sicher\nmehr als zwei Jahre vor\ndem Tod endgültig über,\nohne Recht auf\nRückholung?" Lage.ueberZwei "NOR40172996" (linkSchenk `VermoegensopferLage)
          (.blatt .zuAlt) (.blatt .zaehlt) (.blatt .schenkOffen)))
      (.blatt .schenkOffen))

def bilder : List (Baum Lage Blatt) := [werBaum, enterbtBaum, fristBaum, schenkBaum]

def Blatt.kasten : Blatt → Kasten
  | .alt => ⟨"alt", "Offen: Für Todesfälle\nbis Ende 2016 gilt das\nalte Recht. Die Frist\nkann längst abgelaufen\nsein, spätestens 30\nJahre nach dem Tod ist\nalles verjährt. Gehen\nSie sofort zum Anwalt.", .ende, "NOR40279769", linkHausrat `neuesErbrecht⟩
  | .keinAnspruch => ⟨"kein", "Eltern, Geschwister,\nGeschiedene und\nLebensgefährten haben\nkeinen Pflichtteil; auch\nEhepartner nicht, wenn\nbeim Tod das Verfahren\nmit Vereinbarung lief\n(Anwalt fragen). Ein\nTestament kann Ihnen\netwas geben. Gepflegt?\nFragen Sie bald den\nNotar nach dem\nPflegevermächtnis.", .ende, "NOR40172970", linkErb `istAbstraktPflichtteilsberechtigt⟩
  | .klaeren => ⟨"klaeren", "Offen: Das lässt sich\nklären. Fragen Sie den\nNotar oder Anwalt und\nmerken Sie sich die\nFrist (Bild 3).", .ende, "NOR40172970", linkErb `istAbstraktPflichtteilsberechtigt⟩
  | .elternteil => ⟨"elternteil", "Dann hat Ihr Elternteil\nden Anspruch, nicht Sie.\nIst er nach dem Tod\ngestorben, haben ihn\nseine Erben. Hat er\nverzichtet oder\nausgeschlagen, fragen\nSie den Notar.", .ende, "NOR40193076", linkErb `pflichtteilStamm⟩
  | .verzicht => ⟨"verzicht", "Offen: Ein Verzicht oder\neine Ausschlagung nimmt\nmeist den Pflichtteil,\noft auch den Nachkommen.\nLassen Sie den Vertrag\nprüfen und merken Sie\nsich die Frist (Bild 3).", .ende, "NOR40193076", linkErb `pflichtteilStamm⟩
  | .weiterEnterbt => ⟨"weiter-enterbt", "Weiter: Bild 2\n(Enterbung und\nMinderung). Die Frist\nläuft trotzdem (Bild 3).", .ende, "NOR40172983", linkEnterb `pruefeEnterbung⟩
  | .anspruch => ⟨"anspruch", "Sie können Geld\nverlangen: die Hälfte\nIhres gesetzlichen\nErbteils, abzüglich\ndessen, was Sie schon\nbekamen. Zahlbar ab 1\nJahr nach dem Tod; ein\nTestament kann bis 5\nJahre stunden. Frist:\nBild 3, Geschenke: Bild\n4. Unterschreiben Sie\nkeinen Verzicht, ohne\nberaten zu sein.", .ende, "NOR40172972", linkErb `basisPflichtteil⟩
  | .widerrufen => ⟨"widerrufen", "Dann ist die Enterbung\nwohl widerrufen.\nVerlangen Sie den\nPflichtteil (Frist: Bild\n3). Übergeht Sie ein\nnoch neueres Testament\nwieder, lassen Sie das\nprüfen.", .ende, "NOR40172986", linkEnterb `pruefeEnterbung⟩
  | .enterbtOffen => ⟨"enterbt-offen", "Offen: Ob der Grund\nreicht, entscheidet das\nGericht. Beweisen muss\nihn, wer zahlen soll.\nVerzeihen zählt nur,\nwenn die Person nicht\nmehr testieren konnte.\nNotwendigen Unterhalt\nbekommen Sie auch so.\nLassen Sie sich beraten;\ndie Frist läuft (Bild\n3).", .ende, "NOR40172988", linkEnterb `pruefeEnterbung⟩
  | .vollFordern => ⟨"voll", "Stimmt das, darf nicht\ngemindert werden.\nVerlangen Sie den vollen\nPflichtteil; die Frist\nläuft (Bild 3).", .ende, "NOR40172990", linkErb `pflichtteilsminderungZulaessig⟩
  | .minderOffen => ⟨"minder-offen", "Offen: Eine Minderung\nauf die Hälfte kann\ngelten. Das prüft das\nGericht im Einzelfall.\nFordern Sie nicht zu\nspät; die Frist läuft\n(Bild 3).", .ende, "NOR40172990", linkErb `pflichtteilsminderungZulaessig⟩
  | .nochNicht => ⟨"noch", "Die drei Jahre sind noch\nnicht um. Sie enden\nfrühestens vier Jahre\nnach dem Tod. Verlangen\nkönnen Sie das Geld ab 1\nJahr nach dem Tod;\nklagen Sie rechtzeitig\nbeim Gericht.", .ende, "NOR40173068", linkFrist `kurzBeginn⟩
  | .bald => ⟨"bald", "Dann läuft die Frist\nwohl noch. Sie endet\ndrei Jahre nach Ihrer\nKenntnis, spätestens 30\nJahre nach dem Tod.\nGehen Sie sofort zum\nAnwalt: Ein Brief genügt\nnicht, es braucht eine\nKlage.", .ende, "NOR40173068", linkFrist `endeKurz⟩
  | .fristOffen => ⟨"frist-offen", "Offen: Die Frist kann\nabgelaufen sein, muss\naber nicht\n(Anerkenntnis, Stundung,\nspäterer Beginn). Gehen\nSie sofort zum Anwalt,\nspätestens 30 Jahre nach\ndem Tod ist alles\nverjährt.", .ende, "NOR40173068", linkFrist `ende⟩
  | .ausnahme => ⟨"ausnahme", "Solche Geschenke zählen\nnicht, wenn nichts\nanderes vereinbart war.\nOb es so war, muss man\nim Streit beweisen.", .ende, "NOR40172998", linkSchenk `SchenkungsAusnahme784⟩
  | .zaehltImmer => ⟨"immer", "Das Geschenk zählt, egal\nwie alt es ist.\nAusnahme: Für die\nbeschenkte Person selbst\nnicht, wenn ihr die\nAnrechnung erlassen\nwurde (Testament oder\nschriftlich). Bei\nGeschenken an\nPflichtteilsberechtigte\nkönnen auch Erben die\nHinzurechnung verlangen.", .ende, "NOR40172997", linkSchenk `pruefeHinzurechnungPflichtteil⟩
  | .nichtDamals => ⟨"nicht-damals", "Dieses Geschenk zählt\nfür Ihren Pflichtteil\nnicht. Andere Geschenke\nkönnen zählen.", .ende, "NOR40172996", linkSchenk `pruefeHinzurechnungPflichtteil⟩
  | .zuAlt => ⟨"zu-alt", "Dieses Geschenk an eine\nnicht\npflichtteilsberechtigte\nPerson zählt nicht, weil\nes mehr als zwei Jahre\nvor dem Tod war.", .ende, "NOR40172996", linkSchenk `pruefeHinzurechnungPflichtteil⟩
  | .zaehlt => ⟨"zaehlt", "Das Geschenk zählt mit.\nReicht der Nachlass\nnicht, kann man den\nFehlbetrag von der\nbeschenkten Person\nverlangen. Frist: 3 Jahre\nab Ihrer Kenntnis; ob\nauch hier das Jahr nach\ndem Tod dazukommt, ist\noffen. Klagen Sie früh.", .ende, "NOR40173003", linkSchenk `pruefeHinzurechnungPflichtteil⟩
  | .schenkOffen => ⟨"schenk-offen", "Offen: Entscheidend\nsind, wer beschenkt\nwurde, wann das Geschenk\nendgültig überging und\nvorbehaltene Rechte.\nLassen Sie das prüfen;\ndie Frist läuft (Bild\n3).", .ende, "NOR40172996", linkSchenk `VermoegensopferLage⟩

def werDiagramm : Diagramm := zeichnen "Bild 1: Habe ich Anspruch auf den Pflichtteil?" Blatt.kasten werBaum
def enterbtDiagramm : Diagramm := zeichnen "Bild 2: Enterbt oder gemindert" Blatt.kasten enterbtBaum
def fristDiagramm : Diagramm := zeichnen "Bild 3: Bis wann? (Klage beim Gericht)" Blatt.kasten fristBaum
def schenkDiagramm : Diagramm := zeichnen "Bild 4: Zählt ein Geschenk mit?" Blatt.kasten schenkBaum

/-! ## Sätze -/

def leer : Lage := ⟨.offen, .offen, .offen, .offen, .offen, .offen, .unklar, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen⟩

/-- **Satz (Bild 1, Beispiele):** Die Hälfte des gesetzlichen Erbteils: ein Kind allein 1/2; Ehegatte neben Kindern 1/6; ein Kind neben dem Ehegatten 1/3; zwei Kinder ohne Ehegatten je 1/4. -/
theorem quoten_beispiele :
    (basisPflichtteil Quote.eins).gleich Quote.halb ∧
    (basisPflichtteil Quote.drittel).gleich Quote.sechstel ∧
    (basisPflichtteil Quote.zweiDrittel).gleich Quote.drittel ∧
    (basisPflichtteil Quote.halb).gleich Quote.viertel := by
  decide

/-- **Satz (Bild 3):** Tod am 10. März 2023, Kenntnis schon am Todestag: Die Frist endet erst am 10. März 2027, vier Jahre nach dem Tod. Spätere Kenntnis verlängert, nie früher. -/
theorem frist_beispiele :
    ende .wortlaut ⟨⟨2023, 3, 10⟩, some ⟨2023, 3, 10⟩, true, false⟩ = some ⟨2027, 3, 10⟩ ∧
    ende .wortlaut ⟨⟨2023, 3, 10⟩, some ⟨2025, 6, 1⟩, true, false⟩ = some ⟨2028, 6, 1⟩ ∧
    ende .wortlaut ⟨⟨2023, 3, 10⟩, none, true, false⟩ = some ⟨2053, 3, 10⟩ ∧
    auswerten { leer with wenigerVier := .ja } fristBaum = .nochNicht ∧
    auswerten { leer with wenigerVier := .nein, kenntnisFrisch := .offen } fristBaum = .fristOffen ∧
    auswerten leer fristBaum = .fristOffen := by
  decide +kernel

/-- **Satz (Bild 2):** Eine Enterbung oder Minderung führt nie zu einem Kasten ohne Anspruch: Jedes Ergebnis ist ‚widerrufen‘, ‚offen‘ oder ‚voll fordern‘. -/
theorem enterbt_bleibt_offen (l : Lage) :
    auswerten l enterbtBaum = .widerrufen ∨ auswerten l enterbtBaum = .enterbtOffen ∨ auswerten l enterbtBaum = .vollFordern ∨ auswerten l enterbtBaum = .minderOffen := by
  rcases l with ⟨_, _, _, _, _, w, a, k, s, _, _, _, _, _, _⟩
  cases w <;> cases a <;> cases k <;> cases s <;> simp [enterbtBaum, nurJa, sicherNein, auswerten]

/-- Die Antworten des Schenkungsbildes aus einem Sachverhalt. -/
def lageAus (s : SchenkungPflichtteil) : Lage :=
  { leer with
    ausnahme := .ofBool (s.ausnahme784 != .keine && !s.trotzAusnahmeVereinbart)
    beideBerechtigt := .ofBool (s.empfaengerBeiSchenkungPflichtteilsberechtigt && s.empfaengerBeiTodPflichtteilsberechtigt)
    damals := .ofBool s.verlangenderDamalsBerechtigt782Abs2
    ueberZwei := .ofBool (!(s.opfer.vermoegensopferAufgeschoben || Datum.le s.opfer.tod (Datum.plusJahre s.opfer.uebergang 2))) }

/-- **Satz (Bild 4):** Verlangt jemand anderer als der Beschenkte die Hinzurechnung, endet das Bild genau dann mit ‚zählt‘, wenn das Modell die Schenkung hinzurechnet. -/
theorem schenkung_wie_modell (s : SchenkungPflichtteil) :
    (auswerten (lageAus s) schenkBaum = .zaehltImmer ∨ auswerten (lageAus s) schenkBaum = .zaehlt) ↔
      istHinzuzurechnen (pruefeHinzurechnungPflichtteil s false) = true := by
  rcases s with ⟨a, b, c, d, e, ⟨u, t, v⟩, f⟩
  generalize h : Datum.le t (Datum.plusJahre u 2) = g
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases v <;> cases g <;> cases f <;>
    simp (config := { decide := true }) [h, lageAus, leer, pruefeHinzurechnungPflichtteil, schenkBaum, nurJa, sicherNein, Baum.fragen3, auswerten, Frage.dreifach, stelle, drei,
      istHinzuzurechnen, Wertung.ofBool]

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem jedes_blatt :
    [({ leer with nachReform := .nein }, werBaum), ({ leer with nachReform := .ja, berechtigt := .nein }, werBaum), ({ leer with nachReform := .ja }, werBaum),
      ({ leer with nachReform := .ja, berechtigt := .ja, elternteilVor := .ja }, werBaum), ({ leer with nachReform := .ja, berechtigt := .ja, verzichtet := .ja }, werBaum),
      ({ leer with nachReform := .ja, berechtigt := .ja, enterbt := .ja }, werBaum), ({ leer with nachReform := .ja, berechtigt := .ja }, werBaum),
      ({ leer with widerrufen := .ja }, enterbtBaum), ({ leer with anordnung := .ganz }, enterbtBaum), ({ leer with anordnung := .halb, keinNahe := .nein }, enterbtBaum),
      ({ leer with anordnung := .halb }, enterbtBaum), ({ leer with wenigerVier := .ja }, fristBaum), ({ leer with kenntnisFrisch := .ja }, fristBaum), (leer, fristBaum),
      ({ leer with ausnahme := .ja }, schenkBaum), ({ leer with beideBerechtigt := .ja }, schenkBaum), ({ leer with beideBerechtigt := .nein, damals := .nein }, schenkBaum),
      ({ leer with beideBerechtigt := .nein, ueberZwei := .ja }, schenkBaum), ({ leer with beideBerechtigt := .nein, ueberZwei := .nein }, schenkBaum), (leer, schenkBaum)].map (fun p => auswerten p.1 p.2) =
      [.alt, .keinAnspruch, .klaeren, .elternteil, .verzicht, .weiterEnterbt, .anspruch, .widerrufen, .enterbtOffen, .vollFordern, .minderOffen, .nochNicht, .bald, .fristOffen,
        .ausnahme, .zaehltImmer, .nichtDamals, .zuAlt, .zaehlt, .schenkOffen] := by
  decide

/-- **Satz:** Die Bilder sind wohlgeformt, alle Kästen verlinkt, der Anfang ist die erste Frage, kein Offen-Kasten bleibt unsichtbar. -/
theorem bilder_wohlgeformt :
    ([werDiagramm, enterbtDiagramm, fristDiagramm, schenkDiagramm].all fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true ∧
    [werDiagramm, enterbtDiagramm, fristDiagramm, schenkDiagramm].map (fun d => (d.knoten.head?.map (·.id))) = [some "p-datum", some "e-wid", some "f-vier", some "g-ausn"] ∧
    offeneGezeichnet Blatt.kasten bilder = true := by
  decide +kernel

end AustrianLawLean.ABGB.DiagrammPflichtteil
