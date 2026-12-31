import AustrianLawLean.ABGB.DiagrammErbfolge
import AustrianLawLean.ABGB.ErbantrittBindungInventar
import AustrianLawLean.AussStrG.Erbantrittsverfahren
import AustrianLawLean.AussStrG.AbhandlungUnterbleiben
import AustrianLawLean.AussStrG.ZahlungsStatt

/-!
# Entscheidungsbaum ‚Erbschaft annehmen oder ausschlagen: Hafte ich?‘

Fünf Bilder: (1) Erklärung abgeben (§§ 799 bis 807 ABGB), (2) Ausschlagen (§§ 805, 808), (3) Frist (§§ 157, 164 AußStrG), (4) was man vor der Einantwortung darf (§§ 797, 810 ABGB),
(5) kleiner oder überschuldeter Nachlass (§§ 153, 154 AußStrG). Stand 29. Dezember 2026.

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0. ABGB (`10001622`): § 167 (`NOR40146779`), § 549 (`NOR40172831`), § 760 (`NOR40172973`), § 797 (`NOR40173007`), § 799 (`NOR40173010`),
§ 801 (`NOR40173012`), § 802 (`NOR40173013`), § 805 (`NOR40173016`), § 806 (`NOR40173017`), § 807 (`NOR40173018`), § 808 (`NOR40173019`), § 258, § 810 (`NOR40173021`), § 813, § 815 (`NOR40173026`).
AußStrG (`20003047`): § 153 (`NOR40173153`), § 154 (`NOR40214097`), § 157 (`NOR40204947`), § 158 (`NOR40173157`), § 159 (`NOR40046787`), § 164 (`NOR40046792`).

OGH: RS0125147 (Versäumen der Erklärungsfrist ist keine Präklusion), RS0005936 (mündliche Ausschlagung nur mit unterschriebenem Protokoll),
RS0012315 (auch der unbedingt Erklärende haftet erst nach der Einantwortung), RS0015489 (bedingt Erklärte, die die Gläubigeraufforderung unterlassen, haften nach § 815).
Bis wann man die Erklärung nachholen kann, sagt § 164 AußStrG (bis das Gericht an den Einantwortungsbeschluss gebunden ist).

## Befunde

* **Befund:** Das Bild empfiehlt die unbedingte Erklärung nie ohne ein sicheres Ja zu ‚keine Schulden, Vermächtnisse und Pflichtteile‘ (`unbedingt_nur_sicher`).
* **Befund:** Eine abgegebene Erklärung kann man nicht zurücknehmen (`gebunden_wie_modell`).
* **Befund:** Die Überlassung an Zahlungs statt gibt es nur ohne unbedingte Erklärung (`geld_wie_modell`).

## Spannungen

* **Bedingte Erklärung und Haftung.** Der Schutz der bedingten Erklärung endet, wenn der Erbe die Gläubigeraufforderung unterlässt oder einzelne bevorzugt (§ 815). Die Bilder sagen deshalb, erst die Gläubiger aufrufen zu lassen und bis dahin nicht zu bezahlen.

## Nicht modelliert

* Die Haftung mehrerer Erben im Einzelnen (Modul `ABGB.ErbenHaftungErbschaftsklage`), das Inventar, die Erbschaftsklage, das Recht der Verlassenschaftsverfahren vor 2017.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Erbschaft annehmen oder ausschlagen als Entscheidungsbaum (§§ 797 bis 815 ABGB, §§ 153 bis 164 AußStrG) | `unbedingt_nur_sicher`, `gebunden_wie_modell`, `geld_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.DiagrammErbschaft

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.ABGB.DiagrammErbfolge (nurJa sicherNein)
open AustrianLawLean.ABGB.Erbantritt (Art Entscheidung eigenesVermoegen)
open AustrianLawLean.ABGB.ErbantrittBindungInventar (aenderung806 Wunsch)
open AustrianLawLean.AussStrG.ZahlungsStatt (ueberlassung154)
open AustrianLawLean.AussStrG.AbhandlungUnterbleiben (unterbleiben153)
open AustrianLawLean.AussStrG.Erbantrittsverfahren (saeumnis157)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

def linkAntritt (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Erbantritt (`AustrianLawLean.ABGB.Erbantritt ++ n)
def linkBindung (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.ErbantrittBindungInventar (`AustrianLawLean.ABGB.ErbantrittBindungInventar ++ n)
def linkVerf (n : Lean.Name) : String := docs `AustrianLawLean.AussStrG.Erbantrittsverfahren (`AustrianLawLean.AussStrG.Erbantrittsverfahren ++ n)
def linkKlein (n : Lean.Name) : String := docs `AustrianLawLean.AussStrG.AbhandlungUnterbleiben (`AustrianLawLean.AussStrG.AbhandlungUnterbleiben ++ n)
def linkZahl (n : Lean.Name) : String := docs `AustrianLawLean.AussStrG.ZahlungsStatt (`AustrianLawLean.AussStrG.ZahlungsStatt ++ n)

/-! ## Die Lage -/

/-- Was man weiß; alles darf unbekannt sein. -/
structure Lage where
  /-- Schon eine Erbantrittserklärung oder Ausschlagung abgegeben? -/
  erklaert : Wertung
  /-- Will man überhaupt etwas erben? -/
  willErben : Wertung
  /-- Unter 18 oder gerichtlich vertreten (oder Erklärung für so jemanden)? -/
  schutz : Wertung
  /-- Sicher keine Schulden, Vermächtnisse und Pflichtteilsansprüche? -/
  sicherSchuldenfrei : Wertung
  /-- Sicher gar nichts erben wollen? -/
  sicherNichts : Wertung
  /-- Pflichtteilsberechtigt und will den Pflichtteil behalten? -/
  pflichtteil : Wertung
  /-- Frist zur Erklärung schon abgelaufen? -/
  versaeumt : Wertung
  /-- Vom Notar aufgefordert worden? -/
  aufgefordert : Wertung
  /-- Erbantrittserklärung abgegeben und Erbrecht nachgewiesen? -/
  ausgewiesen : Wertung
  /-- Höchstens 5 000 Euro Vermögen, kein Grundbuch, kein Fortsetzungsantrag? -/
  klein : Wertung
  /-- Schulden höher als Vermögen? -/
  ueberschuldet : Wertung
  /-- Hat jemand unbedingt erklärt? -/
  unbedingt : Wertung

inductive Blatt where
  | gebunden
  | klaeren
  | zumAusschlagen
  | minderjaehrig
  | unbedingtRisiko
  | bedingt
  | nichtAusschlagen
  | pflichtteilWeg
  | minderAus
  | soAusschlagen
  | nachholen
  | antworten
  | warten
  | verwalten
  | nichtsTun
  | unterbleibt
  | ueberlassung
  | zuSpaet
  | weiter
  deriving DecidableEq, Repr

/-! ## Die Bilder -/

def erklaerBaum : Baum Lage Blatt :=
  .fragen3 "h-schon" "Haben Sie schon eine\nErbantrittserklärung\nabgegeben oder\nausgeschlagen?" Lage.erklaert "NOR40173017" (linkBindung `aenderung806)
    (.blatt .gebunden)
    (sicherNein "h-will" "Wollen Sie überhaupt\netwas erben?" Lage.willErben "NOR40173016" (linkAntritt `anteilAmEnde)
      (.blatt .zumAusschlagen)
      (nurJa "h-schutz" "Sind Sie unter 18 oder\nhaben Sie eine\nErwachsenenvertretung\n(auch gesetzlich oder\ngewählt), oder erklären\nSie für so eine Person?" Lage.schutz "NOR40146779" (linkAntritt `antrittWirksam)
        (.blatt .minderjaehrig)
        (nurJa "h-schuld" "Wissen Sie sicher, dass\nes keine Schulden, keine\nVermächtnisse und keine\nPflichtteilsansprüche\ngibt?" Lage.sicherSchuldenfrei "NOR40173012" (linkAntritt `eigenesVermoegen)
          (.blatt .unbedingtRisiko) (.blatt .bedingt))))
    (.blatt .klaeren)

def ausBaum : Baum Lage Blatt :=
  nurJa "a-sicher" "Wollen Sie sicher gar\nnichts erben, auch wenn\nspäter mehr da ist als\ngedacht?" Lage.sicherNichts "NOR40173016" (linkAntritt `anteilAmEnde)
    (sicherNein "a-pfl" "Sind Sie Kind, Enkel\noder Ehe- oder\nPartnerperson und wollen\nSie Ihren Pflichtteil\nbehalten?" Lage.pflichtteil "NOR40172973" (linkAntritt `anteilAmEnde)
      (nurJa "a-schutz" "Sind Sie unter 18 oder\nhaben Sie eine\nErwachsenenvertretung\n(auch gesetzlich oder\ngewählt), oder erklären\nSie für so eine Person?" Lage.schutz "NOR40146779" (linkAntritt `antrittWirksam)
        (.blatt .minderAus) (.blatt .soAusschlagen))
      (.blatt .pflichtteilWeg))
    (.blatt .nichtAusschlagen)

def fristBaum : Baum Lage Blatt :=
  nurJa "r-vers" "Ist die Frist des Notars\nschon abgelaufen?" Lage.versaeumt "NOR40204947" (linkVerf `saeumnis157)
    (.blatt .nachholen)
    (nurJa "r-auf" "Hat der Notar Sie schon\naufgefordert, sich zu\nerklären (etwa mit\neinem Brief)?" Lage.aufgefordert "NOR40204947" (linkVerf `aufforderungWirksam)
      (.blatt .antworten) (.blatt .warten))

def vorherBaum : Baum Lage Blatt :=
  nurJa "v-aus" "Haben Sie die Erbschaft\nangetreten und Ihr\nErbrecht dabei\nnachgewiesen?" Lage.ausgewiesen "NOR40173021" (linkAntritt `erwirbt)
    (.blatt .verwalten) (.blatt .nichtsTun)

def geldBaum : Baum Lage Blatt :=
  nurJa "g-klein" "Höchstens 5 000 Euro\nVermögen, kein\nGrundstück, keine Firma\nund niemand, der die\nFortsetzung beantragt?" Lage.klein "NOR40173153" (linkKlein `unterbleiben153)
    (.blatt .unterbleibt)
    (nurJa "g-ueber" "Sind die Schulden sicher\nhöher als das Vermögen?" Lage.ueberschuldet "NOR40214097" (linkZahl `ueberlassung154)
      (sicherNein "g-unbed" "Hat schon jemand die\nErbschaft unbedingt\nangetreten?" Lage.unbedingt "NOR40214097" (linkZahl `ueberlassung154)
        (.blatt .ueberlassung) (.blatt .zuSpaet))
      (.blatt .weiter))

def bilder : List (Baum Lage Blatt) := [erklaerBaum, ausBaum, fristBaum, vorherBaum, geldBaum]

def Blatt.kasten : Blatt → Kasten
  | .gebunden => ⟨"gebunden", "Das lässt sich nicht\nzurücknehmen; aus\nunbedingt wird nicht\nbedingt. Haben Sie\nunbedingt erklärt und\nhat ein Miterbe bedingt\nerklärt, schützt Sie\ndessen Inventar. Fragen\nSie sofort einen Anwalt,\nwenn Schulden\nauftauchen.", .ende, "NOR40173017", linkBindung `aenderung806⟩
  | .klaeren => ⟨"klaeren", "Offen: Klären Sie das\nzuerst beim Notar.\nUnterschreiben Sie bis\ndahin nichts und nehmen\nSie nichts.", .ende, "NOR40173017", linkBindung `aenderung806⟩
  | .zumAusschlagen => ⟨"zum-aus", "Weiter: Bild 2\n(Ausschlagen). Prüfen\nSie zuerst, ob Sie einen\nPflichtteil verlieren.", .ende, "NOR40173016", linkAntritt `anteilAmEnde⟩
  | .minderjaehrig => ⟨"minder", "Unbedingt antreten\nbraucht das Gericht (bei\nKindern auch den anderen\nobsorgeberechtigten\nElternteil). Bedingt geht\noft ohne, nicht immer\n(etwa bei Firmen).\nLassen Sie sich vom\nNotar helfen. Treten Sie\nnicht unbedingt an.", .ende, "NOR40146779", linkAntritt `antrittWirksam⟩
  | .unbedingtRisiko => ⟨"unbedingt", "Unbedingt ist möglich,\naber gefährlich: Sie\nhaften mit Ihrem ganzen\nVermögen für alle\nSchulden und\nVermächtnisse, auch\nspätere. Auch Pflicht-\nteile müssen Erben\nzahlen. Sicherer ist\nbedingt. Ändern geht\nnicht.", .ende, "NOR40173012", linkAntritt `eigenesVermoegen⟩
  | .bedingt => ⟨"bedingt", "Erklären Sie bedingt,\nalso mit Inventar. Dann\nhaften Sie grundsätzlich\nhöchstens mit dem, was\ngeerbt wird. Beantragen\nSie beim Notar, dass das\nGericht die Gläubiger\naufruft, und zahlen Sie\nbis zum Ende der Frist\nnicht. Sonst können Sie\nmit eigenem Vermögen\nhaften.", .ende, "NOR40173013", linkAntritt `eigenesVermoegen⟩
  | .nichtAusschlagen => ⟨"nicht-aus", "Dann schlagen Sie nicht\naus. Haben Sie Sorge vor\nSchulden, erklären Sie\nbedingt (Bild 1).", .ende, "NOR40173016", linkAntritt `anteilAmEnde⟩
  | .pflichtteilWeg => ⟨"pfl-weg", "Nicht ausschlagen: Damit\nverlieren Sie auch den\nPflichtteil, meist auch\nfür Ihre Kinder. Ein\nVorbehalt geht nicht.\nFragen Sie den Anwalt.", .ende, "NOR40173019", linkAntritt `anteilAmEnde⟩
  | .minderAus => ⟨"minder-aus", "Ausschlagen braucht die\nGenehmigung des\nGerichts, bei Kindern\nauch die Zustimmung des\nanderen\nobsorgeberechtigten\nElternteils. Fragen Sie\nden Notar.", .ende, "NOR40146779", linkAntritt `anteilAmEnde⟩
  | .soAusschlagen => ⟨"so-aus", "Schlagen Sie beim Notar\noder Gericht aus,\nschriftlich oder zu\nProtokoll,\nunterschrieben. Nicht\nwiderrufbar. Ihr Teil\ngeht an die Nächsten,\noft an Ihre Kinder; sind\ndie minderjährig,\nbraucht deren\nAusschlagung das\nGericht.", .ende, "NOR40173016", linkAntritt `anteilAmEnde⟩
  | .nachholen => ⟨"nachholen", "Holen Sie die Erklärung\nsofort nach, sonst\nwerden Sie nicht\nbeigezogen. Das geht\nnur, solange das Gericht\nden Einantwortungs-\nbeschluss noch ändern\nkann. Danach nur mit\nKlage (3 Jahre ab\nKenntnis, höchstens 30\nab dem Tod). Anwalt.", .ende, "NOR40046792", linkVerf `saeumnis157⟩
  | .antworten => ⟨"antworten", "Antworten Sie innerhalb\nder gesetzten Frist\n(mindestens vier\nWochen). Reicht sie\nnicht, beantragen Sie\naus wichtigem Grund\nBedenkzeit, insgesamt\nhöchstens ein Jahr.", .ende, "NOR40204947", linkVerf `bedenkzeitZulaessig⟩
  | .warten => ⟨"warten", "Melden Sie sich jetzt\nbeim Notar, auch wenn\nSie nicht wissen, ob ein\nBrief die Aufforderung\nwar. Unbekannte Erben\nwerden nur öffentlich\naufgerufen (6 Monate);\ndann kann ohne sie\neingeantwortet werden.\nNehmen Sie nichts an\nsich.", .ende, "NOR40204947", linkVerf `aufforderungWirksam⟩
  | .verwalten => ⟨"verwalten", "Sie dürfen den Nachlass\nnutzen und verwalten,\nmit Miterben gemeinsam.\nAußergewöhnliches\nbraucht, bis alle\nerklärt haben, das\nGericht; solche Verkäufe\nauch danach. Zahlen Sie\nkeine Schulden, bevor\ndie Gläubiger aufgerufen\nwurden.", .ende, "NOR40173021", linkAntritt `erwirbt⟩
  | .nichtsTun => ⟨"nichts", "Nichts an sich nehmen,\nkein Konto räumen, keine\nSchulden zahlen.\nBegräbniskosten sind\nSchulden des Nachlasses:\nSprechen Sie mit dem\nNotar, bevor Sie zahlen.\nSichern dürfen Sie.", .ende, "NOR40173007", linkAntritt `erwirbt⟩
  | .unterbleibt => ⟨"unterbleibt", "Dann unterbleibt das\nVerfahren. Auf Antrag\nermächtigt das Gericht,\ndas Geld zu übernehmen.\nFragen Sie vorher nach\nden Schulden.", .ende, "NOR40173153", linkKlein `ermaechtigung153⟩
  | .ueberlassung => ⟨"ueberlassung", "Beantragen Sie, das\nVermögen den Gläubigern\nzu überlassen. Das\nGericht verteilt es an\nsie. Geben Sie vorher\nkeine unbedingte\nErklärung ab. Fragen Sie\nden Notar.", .ende, "NOR40214097", linkZahl `ueberlassung154⟩
  | .zuSpaet => ⟨"zu-spaet", "Offen: Nach einer\nunbedingten Erklärung\ngeht das nicht mehr.\nGehen Sie zum Anwalt:\nvielleicht eine\nInsolvenz der\nVerlassenschaft.", .ende, "NOR40214097", linkZahl `ueberlassung154⟩
  | .weiter => ⟨"weiter", "Weiter wie in Bild 1:\nOhne sichere Kenntnis\nder Schulden,\nVermächtnisse und\nPflichtteile erklären\nSie bedingt, nie\nunbedingt.", .ende, "NOR40173013", linkAntritt `eigenesVermoegen⟩

def erklaerDiagramm : Diagramm := zeichnen "Bild 1: Wie erkläre ich mich?" Blatt.kasten erklaerBaum
def ausDiagramm : Diagramm := zeichnen "Bild 2: Ausschlagen" Blatt.kasten ausBaum
def fristDiagramm : Diagramm := zeichnen "Bild 3: Frist" Blatt.kasten fristBaum
def vorherDiagramm : Diagramm := zeichnen "Bild 4: Was darf ich schon tun?" Blatt.kasten vorherBaum
def geldDiagramm : Diagramm := zeichnen "Bild 5: Wenig Geld oder Schulden" Blatt.kasten geldBaum

/-! ## Sätze -/

def leer : Lage := ⟨.offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen, .offen⟩

/-- **Satz:** Die unbedingte Erklärung kommt nur mit sicherem Ja zu ‚keine Schulden, Vermächtnisse und Pflichtteile‘ vor. -/
theorem unbedingt_nur_sicher (l : Lage) (h : auswerten l erklaerBaum = .unbedingtRisiko) : l.sicherSchuldenfrei = .ja := by
  rcases l with ⟨a, b, c, d, _, _, _, _, _, _, _, _⟩
  cases a <;> cases b <;> cases c <;> cases d <;> simp [erklaerBaum, nurJa, sicherNein, Baum.fragen3, auswerten, Frage.dreifach, stelle, drei] at h ⊢

/-- **Satz (Bild 1):** ‚Gebunden‘ steht genau bei ‚schon erklärt‘, und das Modell verbietet jeden Widerruf. -/
theorem gebunden_wie_modell :
    auswerten { leer with erklaert := .ja } erklaerBaum = .gebunden ∧
    aenderung806 (.antreten .unbedingt) .erbantrittWiderrufen = some false ∧ aenderung806 (.antreten .bedingt) .erbantrittWiderrufen = some false ∧
    aenderung806 .ausschlagen .ausschlagungWiderrufen = some false ∧ aenderung806 (.antreten .unbedingt) .unbedingtInBedingt = some false ∧
    eigenesVermoegen .bedingt 100 300 = 0 ∧ eigenesVermoegen .unbedingt 100 300 = 200 := by
  decide

/-- **Satz (Bild 5):** Überschuldet ohne unbedingte Erklärung endet bei der Überlassung, mit ihr nicht; das Modell entscheidet gleich. Bis 5 000 Euro ohne Grundbuch unterbleibt die Abhandlung. -/
theorem geld_wie_modell :
    auswerten { leer with klein := .nein, ueberschuldet := .ja, unbedingt := .nein } geldBaum = .ueberlassung ∧
    ueberlassung154 ⟨2026, 1, 1⟩ true 100 300 false false true false = some .besteht ∧
    auswerten { leer with klein := .nein, ueberschuldet := .ja, unbedingt := .ja } geldBaum = .zuSpaet ∧
    ueberlassung154 ⟨2026, 1, 1⟩ true 100 300 true false true false = some .ausgeschlossen ∧
    auswerten { leer with klein := .ja } geldBaum = .unterbleibt ∧ unterbleiben153 ⟨2026, 1, 1⟩ 500000 false false false = some .ja := by
  decide

/-- **Satz (Bild 3):** Eine versäumte Frist führt zum Nachholen, nie zum Ende; das Modell sagt nur ‚nicht beigezogen‘. -/
theorem frist_wie_modell :
    auswerten { leer with versaeumt := .ja } fristBaum = .nachholen ∧ (saeumnis157 .ja true false false).nichtZugezogen = .ja ∧
    (saeumnis157 .ja true true false).nichtZugezogen = .nein := by
  decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem jedes_blatt :
    [({ leer with erklaert := .ja }, erklaerBaum), ({ leer with erklaert := .offen }, erklaerBaum), ({ leer with erklaert := .nein, willErben := .nein }, erklaerBaum),
      ({ leer with erklaert := .nein, schutz := .ja }, erklaerBaum), ({ leer with erklaert := .nein, sicherSchuldenfrei := .ja }, erklaerBaum), ({ leer with erklaert := .nein }, erklaerBaum),
      (leer, ausBaum), ({ leer with sicherNichts := .ja }, ausBaum), ({ leer with sicherNichts := .ja, pflichtteil := .nein, schutz := .ja }, ausBaum),
      ({ leer with sicherNichts := .ja, pflichtteil := .nein }, ausBaum), ({ leer with versaeumt := .ja }, fristBaum), ({ leer with aufgefordert := .ja }, fristBaum), (leer, fristBaum),
      ({ leer with ausgewiesen := .ja }, vorherBaum), (leer, vorherBaum), ({ leer with klein := .ja }, geldBaum), ({ leer with ueberschuldet := .ja, unbedingt := .nein }, geldBaum),
      ({ leer with ueberschuldet := .ja }, geldBaum), (leer, geldBaum)].map (fun p => auswerten p.1 p.2) =
      [.gebunden, .klaeren, .zumAusschlagen, .minderjaehrig, .unbedingtRisiko, .bedingt, .nichtAusschlagen, .pflichtteilWeg, .minderAus, .soAusschlagen, .nachholen, .antworten, .warten,
        .verwalten, .nichtsTun, .unterbleibt, .ueberlassung, .zuSpaet, .weiter] := by
  decide

/-- **Satz:** Die Bilder sind wohlgeformt, alle Kästen verlinkt, der Anfang ist die erste Frage, kein Offen-Kasten bleibt unsichtbar. -/
theorem bilder_wohlgeformt :
    ([erklaerDiagramm, ausDiagramm, fristDiagramm, vorherDiagramm, geldDiagramm].all fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true ∧
    [erklaerDiagramm, ausDiagramm, fristDiagramm, vorherDiagramm, geldDiagramm].map (fun d => (d.knoten.head?.map (·.id))) = [some "h-schon", some "a-sicher", some "r-vers", some "v-aus", some "g-klein"] ∧
    offeneGezeichnet Blatt.kasten bilder = true := by
  decide +kernel

end AustrianLawLean.ABGB.DiagrammErbschaft
