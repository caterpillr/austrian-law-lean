import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.FinStrG.Selbstanzeige
import AustrianLawLean.FinStrG.Ordnungswidrigkeiten
import AustrianLawLean.FinStrG.Verjaehrung

/-!
# Entscheidungsbaum: Wirkt die Selbstanzeige noch? (§§ 29, 31, 49a bis 49e FinStrG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, verglichen mit dem 1. Jänner 2027 (§§ 14, 29, 31 gleich; §§ 207, 212 BAO
gleich), CC BY 4.0. § 8 (`NOR40173948`), § 14 (`NOR40273557`), § 29 (`NOR40218770`), § 31 (`NOR40264216`), § 49a (`NOR40123234`),
§ 49b (`NOR40185974`), § 49c (`NOR40218699`), § 49e (`NOR40254687`), § 139 BAO (`NOR12043913`). Zusätzlich gelesen: §§ 51, 51b (`NOR40173953`, `NOR40264221`),
§ 53 (`NOR40273562`), § 208 BAO (`NOR40143753`).

Sieben Bilder: Art der Verfehlung, Sperrgründe, Prüfung, Inhalt und Behörde, Zahlungsfrist, Zahlung, Verjährung. Die
Weichen rechnen die Module `FinStrG/Selbstanzeige`, `FinStrG/Ordnungswidrigkeiten` und `FinStrG/Verjaehrung`.

## Befunde

* **Kein Kasten verspricht Straffreiheit:** Der Kasten nach voller Zahlung nennt die Bedingung (die übrigen Bilder).
* **Sperrgründe (`sperr_wie_modell`, `sperr_zu_spaet`), Prüfung (`pruef_wie_modell`), Zahlung (`zahl_wie_modell`),
  Jahresfrist (`art_wie_modell`), Verjährung (`verj_wie_modell`).**
* **Beratung in jedem offenen Kasten (`beratung_ueberall`).**

## Lesarten und Vorbehalte

* Bei einer Frage, deren Antwort unsicher ist, geht der Baum den vorsichtigen Weg.
* Eine Amtshandlung im Sinn des § 14 Abs 3 muss sich gegen eine bestimmte Person als Verdächtige richten. Eine Prüfung allein ist
  noch keine; ob eine Handlung eine war, ist eine Wertung.
* Ob die Zahlung „mit schuldbefreiender Wirkung“ erfolgt ist, ist eine Eingabe.
* Der Baum nimmt an, dass eine laufende Prüfung bekanntgegeben ist (§ 29 Abs 6).
* Bild 7 fragt bei den Ordnungswidrigkeiten zusätzlich, ob Steuer zu wenig gezahlt wurde (§ 51 Abs 1: ‚ohne hiedurch den Tatbestand
  eines anderen Finanzvergehens zu erfüllen‘); diese Vorfrage hat kein Modell. Den Fristbeginn (§ 31 Abs 1, § 208 Abs 1 lit a BAO) nennt
  die Überschrift, die Höchstfrist des § 31 Abs 5 nur die Seite.

## Nicht modelliert

Verkürzungszuschlag (§ 30a), verspätet entrichtete Selbstbemessungsabgaben (§ 49 Abs 1), Verfall (Abs 4), Umsatzsteuer-
Jahreserklärung (Abs 7), Verbandsverantwortlichkeit, Haftung Dritter, Rechtsmittel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 31, 49a bis 49e FinStrG als Entscheidungsbäume (sieben Bilder) | `sperr_wie_modell`, `pruef_wie_modell`, `zahl_wie_modell`, `art_wie_modell`, `verj_wie_modell`, `beratung_ueberall`

set_option autoImplicit false

namespace AustrianLawLean.FinStrG.DiagrammSelbstanzeige

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Selbstanzeige (Selbstanzeige Ergebnis Grund verfolgungVorher getilgtCent erhoehungGilt erhoehungProzent fristMonate ergebnis)
open Ordnungswidrigkeiten (Verstoss selbstanzeigeregel selbstanzeigeMoeglich)
open Verjaehrung (Tatart fristJahre)
open AustrianLawLean.AVG.Fristen (Datum)
open Tatbestand (Schuldform)

/-- Was man über den eigenen Fall weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  meldung : Wertung := .offen
  jahrVorbei : Wertung := .offen
  leicht : Wertung := .offen
  frisch : Wertung := .offen
  verfolgung : Wertung := .offen
  entdeckt : Wertung := .offen
  zweite : Wertung := .offen
  keinePruefung : Wertung := .offen
  nochBeginn : Wertung := .offen
  keineAbsicht : Wertung := .offen
  keinVerlust : Wertung := .offen
  offenlegen : Wertung := .offen
  selbstBerechnet : Wertung := .offen
  alles : Wertung := .offen
  teils : Wertung := .offen
  betrug : Wertung := .offen
  fowDrei : Wertung := .offen
  fowEins : Wertung := .offen

inductive Blatt where
  | kein29
  | jahrVorbei
  | unklarArt
  | leicht
  | weiter2
  | spaetFrisch
  | spaetVerfolg
  | spaetEntdeckt
  | spaetZweit
  | unklarSpaet
  | weiter3
  | weiter4
  | zuschlag
  | spaetPruefung
  | nurDarlegen
  | weiter5
  | unklarOffen
  | fristAnzeige
  | fristBescheid
  | unklarFrist
  | bezahlt
  | teil
  | nichts
  | v10
  | v3
  | v1
  | v5
  | unklarV
  deriving DecidableEq, Repr


/-- Eine Frage mit ‚ja‘ und ‚nein oder unsicher‘: Unsicher zählt wie nein, die vorsichtige Seite. -/
def jaSonst (id text : String) (wert : Lage → Wertung) (nor url : String) (ja sonst : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id, text, nor, url, zahl := 2, antwort := fun i => if i = 0 then "ja" else "nein oder\nunsicher", wert := fun l => if wert l = .ja then 0 else 1 }
    fun i => if i = 0 then ja else sonst

def linkS (n : Lean.Name) : String := docs `AustrianLawLean.FinStrG.Selbstanzeige (`AustrianLawLean.FinStrG.Selbstanzeige ++ n)
def linkO (n : Lean.Name) : String := docs `AustrianLawLean.FinStrG.Ordnungswidrigkeiten (`AustrianLawLean.FinStrG.Ordnungswidrigkeiten ++ n)
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.FinStrG.Verjaehrung (`AustrianLawLean.FinStrG.Verjaehrung ++ n)

def p8 : String := "NOR40173948"
def p14 : String := "NOR40273557"
def p29 : String := "NOR40218770"
def p31 : String := "NOR40264216"
def p49a : String := "NOR40123234"
def p49b : String := "NOR40185974"

/-! ## Die Bäume -/

def artBaum : Baum Lage Blatt :=
  .fragen3 "meld" "Ein länderbezogener\nBericht oder die Meldung\neiner Steuergestaltung\nfehlt oder ist falsch?" Lage.meldung p49b (linkO `selbstanzeigeregel)
 (.blatt .kein29) (.fragen3 "jahr" "Schenkungsmeldung oder\nZahlungsdaten\n(Zahlungsdienstleister),\nund die Meldefrist endete\nvor mehr als 1 Jahr?" Lage.jahrVorbei p49a (linkO `selbstanzeigeregel)
 (.blatt .jahrVorbei) (jaSonst "leicht" "Sicher nur ein leichtes\nVersehen, weder Absicht\nnoch grobe Sorglosigkeit?" Lage.leicht p8 (linkS `ergebnis)
 (.blatt .leicht)
 (.blatt .weiter2)) (.blatt .unklarArt)) (.blatt .unklarArt)

def sperrBaum : Baum Lage Blatt :=
  .fragen3 "frisch" "Wurden Sie auf frischer Tat\nertappt?" Lage.frisch p29 (linkS `ergebnis)
 (.blatt .spaetFrisch)
 (.fragen3 "verfolg" "Gab es wegen der Tat schon\neine Amtshandlung gegen\nSie, Beteiligte oder\nHehler als Verdächtige?" Lage.verfolgung p14 (linkS `verfolgungVorher)
 (.blatt .spaetVerfolg) (.fragen3 "entdeckt" "War die Tat schon ganz oder\nzum Teil entdeckt und Sie\nwussten das? Zoll: auch wenn die\nEntdeckung gleich\nbevorstand." Lage.entdeckt p29 (linkS `ergebnis)
 (.blatt .spaetEntdeckt) (.fragen3 "zweite" "Schon einmal Selbstanzeige\nfür dieselbe Abgabe und\ndenselben Zeitraum, auch\nwenn es um einen anderen\nBetrag ging? (nicht nur\nVorauszahlungen)" Lage.zweite p29 (linkS `ergebnis)
 (.blatt .spaetZweit) (.blatt .weiter3) (.blatt .unklarSpaet)) (.blatt .unklarSpaet)) (.blatt .unklarSpaet))
 (.blatt .unklarSpaet)

def pruefBaum : Baum Lage Blatt :=
  jaSonst "keine" "Ist sicher keine Prüfung,\nNachschau, Beschau oder\nAbfertigung angekündigt,\nbekannt oder schon da?" Lage.keinePruefung p29 (linkS `erhoehungGilt)
 (.blatt .weiter4)
 (jaSonst "vorbeginn" "Ist der Beginn der Prüfung\nnoch nicht vorbei (noch\nnicht da oder gerade erst\nam Anfang)?" Lage.nochBeginn p29 (linkS `ergebnis)
 (.blatt .zuschlag)
 (jaSonst "absicht" "Sicher keine Absicht, auch\nkein Inkaufnehmen?" Lage.keineAbsicht p8 (linkS `ergebnis)
 (.blatt .zuschlag)
 (.blatt .spaetPruefung)))

def inhaltBaum : Baum Lage Blatt :=
  jaSonst "verlust" "Ging sicher keine Steuer\noder Einnahme verloren?" Lage.keinVerlust p29 (linkS `ergebnis)
 (.blatt .nurDarlegen)
 (jaSonst "alles" "Können Sie alle Umstände\nfür die Berechnung jetzt\noffenlegen?" Lage.offenlegen p29 (linkS `ergebnis)
 (.blatt .weiter5)
 (.blatt .unklarOffen))

def fristBaum : Baum Lage Blatt :=
  .fragen3 "selbst" "Rechnen Sie diese Steuer\nselbst aus (etwa\nUmsatzsteuer-Voranmeldung,\nLohnsteuer)?" Lage.selbstBerechnet p29 (linkS `fristBeginn)
 (.blatt .fristAnzeige) (.blatt .fristBescheid) (.blatt .unklarFrist)

def zahlBaum : Baum Lage Blatt :=
  jaSonst "voll" "Alles, was Sie schulden\noder wofür Sie haften,\nfristgerecht und endgültig\nbezahlt?" Lage.alles p29 (linkS `ergebnis)
 (.blatt .bezahlt)
 (jaSonst "etwas" "Wenigstens ein Teil\nfristgerecht bezahlt?" Lage.teils p29 (linkS `ergebnis)
 (.blatt .teil)
 (.blatt .nichts))

def verjBaum : Baum Lage Blatt :=
  .fragen3 "betrug" "Abgabenbetrug mit mehr als\n500 000 € strafbestimmendem\nWertbetrag oder\ngrenzüberschreitender\nUmsatzsteuerbetrug?" Lage.betrug p31 (linkV `fristJahre)
 (.blatt .v10) (.fragen3 "fow" "Nur verspätet gezahlte\nSelbstberechnung, eine\nSondermeldung (Schenkung,\nBericht, Gestaltung, §§ 49a\nbis 49e) oder absichtlich\nfalsche Belege, ohne dass\ndadurch Steuer zu wenig\ngezahlt wurde?" Lage.fowDrei p31 (linkV `fristJahre)
 (.blatt .v3) (.fragen3 "fow1" "Nur eine andere versäumte\nMeldung, Aufzeichnung oder\nein Beleg (§ 51), und ist\ndadurch keine Steuer zu\nwenig gezahlt worden?" Lage.fowEins p31 (linkV `fristJahre)
 (.blatt .v1) (.blatt .v5) (.blatt .unklarV)) (.blatt .unklarV)) (.blatt .unklarV)

/-! ## Die Texte -/

def Blatt.kasten : Blatt → Kasten
  | .kein29 => ⟨"k-kein29", "Keine Straffreiheit: Für\ndiese Meldungen gibt es\nkeine Selbstanzeige. Haben\nSie auch Steuer zu wenig\ngezahlt, kann sie dafür noch\nwirken: weiter mit Bild 2.\nVorher mit Verteidigung\nsprechen.", .ende, p49b, linkO `selbstanzeigeregel⟩
  | .jahrVorbei => ⟨"k-jahr", "Zu spät (§§ 49a und 49e\nFinStrG): Mehr als ein Jahr\nnach Fristende macht eine\nSelbstanzeige hier nicht\nstraffrei. Die Meldung\ntrotzdem nachholen, vorher\nmit der Verteidigung\nbesprechen.", .ende, p49a, linkO `selbstanzeigeregel⟩
  | .unklarArt => ⟨"k-unklar-art", "Offen. Klären Sie zuerst,\nwelche Meldung es war. Bis\ndahin nicht auf\nStraffreiheit verlassen.\nVorher Steuerberatung oder\nVerteidigung.", .ende, p29, linkO `selbstanzeigeregel⟩
  | .leicht => ⟨"k-leicht", "War es wirklich nur ein\nleichtes Versehen, liegt\nkeine Hinterziehung oder\ngrob fahrlässige Verkürzung\nvor. Die Steuer bleibt\ngeschuldet. Melden Sie\nvollständig, nennen Sie die\nPersonen und zahlen Sie\ninnerhalb eines Monats, wie\nbei einer Selbstanzeige.\nVorher beraten lassen.", .ende, p8, linkS `ergebnis⟩
  | .weiter2 => ⟨"k-weiter2", "Weiter mit Bild 2: Ist es\nschon zu spät?", .ende, p29, linkS `ergebnis⟩
  | .spaetFrisch => ⟨"k-frisch", "Zu spät: Auf frischer Tat\ngibt es keine\nSelbstanzeige. Sofort\nVerteidigung holen, nichts\nFalsches sagen.", .ende, p29, linkS `ergebnis⟩
  | .spaetVerfolg => ⟨"k-verfolg", "Zu spät: Keine\nStraffreiheit mehr. Das\ngilt auch, wenn Sie von der\nAmtshandlung nichts\nwussten. Verteidigung\nholen. Die Steuer bleibt\ngeschuldet.", .ende, p29, linkS `verfolgungVorher⟩
  | .spaetEntdeckt => ⟨"k-entdeckt", "Zu spät: Keine\nStraffreiheit mehr.\nVerteidigung holen. Die\nSteuer bleibt geschuldet.", .ende, p29, linkS `ergebnis⟩
  | .spaetZweit => ⟨"k-zweit", "Keine Straffreiheit: Für\ndenselben Abgabenanspruch\n(gleiche Abgabe, gleiches\nJahr oder gleicher Zeitraum)\nwirkt nur die erste\nSelbstanzeige. Vorher mit\nVerteidigung sprechen.", .ende, p29, linkS `ergebnis⟩
  | .unklarSpaet => ⟨"k-unklar-spaet", "Offen: Eine Selbstanzeige\nkann dann zu spät sein.\nRasch zur Verteidigung oder\nSteuerberatung, bevor Sie\netwas einreichen. Jeder Tag\nkann zählen.", .ende, p29, linkS `ergebnis⟩
  | .weiter3 => ⟨"k-weiter3", "Weiter mit Bild 3.", .ende, p29, linkS `ergebnis⟩
  | .weiter4 => ⟨"k-weiter4", "Weiter mit Bild 4, ohne\nZuschlag.", .ende, p29, linkS `erhoehungGilt⟩
  | .zuschlag => ⟨"k-zuschlag", "Zusätzlich Abgabenerhöhung\nauf die Mehrbeträge: 5 %;\nübersteigt ihre Summe 33 000\n€ 15 %, 100 000 € 20 %, 250\n000 € 30 %. Sie ist wie die\nSteuer fristgerecht zu\nzahlen, sonst keine\nStraffreiheit. Vorher\nberaten lassen. Weiter mit\nBild 4.", .ende, p29, linkS `erhoehungProzent⟩
  | .spaetPruefung => ⟨"k-pruefung", "Bei Absicht zu spät: Eine\nSelbstanzeige erst nach\nBeginn der Prüfung macht\nnicht straffrei. Ob Absicht\noder grobe Fahrlässigkeit,\nmit Verteidigung klären.\nDie Steuer bleibt\ngeschuldet.", .ende, p29, linkS `ergebnis⟩
  | .nurDarlegen => ⟨"k-darlegen", "Die Verfehlung genau\nbeschreiben. An das Zollamt\nÖsterreich, wenn es die\nAbgabe verwaltet, sonst an\nein Finanzamt oder das Amt\nfür Betrugsbekämpfung. Sie\nwirkt nur für Sie und die\ngenannten Personen.\nStraffrei nur, wenn auch\nBild 2 und 3 passen. Vorher\nberaten lassen.", .ende, p29, linkS `ergebnis⟩
  | .weiter5 => ⟨"k-weiter5", "An Zollamt Österreich (wenn\nes die Abgabe verwaltet),\nsonst Finanzamt oder Amt\nfür Betrugsbekämpfung.\nGenau beschreiben, alle\nZahlen offenlegen. Jede\nPerson nennen, für die sie\ngelten soll. Weiter mit\nBild 5. Vorher beraten\nlassen.", .ende, p29, linkS `wirktFuer⟩
  | .unklarOffen => ⟨"k-unklar-offen", "Offen: Ohne Offenlegung\nohne Verzug gibt es keine\nStraffreiheit,\nunvollständig nur zum Teil.\nSofort Steuerberatung oder\nVerteidigung.", .ende, p29, linkS `ergebnis⟩
  | .fristAnzeige => ⟨"k-ab-anzeige", "1 Monat ab dem Einlangen\nder Selbstanzeige. Mit\nbewilligter\nZahlungserleichterung\nhöchstens 24 Monate. Weiter\nmit Bild 6. Vorher mit\nBeratung Beträge rechnen.", .ende, p29, linkS `fristBeginn⟩
  | .fristBescheid => ⟨"k-ab-bescheid", "1 Monat ab Bekanntgabe des\nBescheides. Mit bewilligter\nZahlungserleichterung\nhöchstens 24 Monate. Weiter\nmit Bild 6. Frist\nvormerken, Beratung fragen.", .ende, p29, linkS `fristBeginn⟩
  | .unklarFrist => ⟨"k-unklar-frist", "Offen. Rechnen Sie 1 Monat\nab der Anzeige: früher geht\nimmer. Lassen Sie sich die\nFrist von der\nSteuerberatung bestätigen.\nWeiter mit Bild 6.", .ende, p29, linkS `fristEnde⟩
  | .bezahlt => ⟨"k-bezahlt", "So weit kann sie wirken,\nwenn Bilder 2 bis 4 passen.\nDie Behörde prüft das. Lebt\ndie Schuld wieder auf, lebt\nauch die Strafbarkeit auf.\nBeratung behalten.", .ende, p29, linkS `ergebnis⟩
  | .teil => ⟨"k-teil", "Straffreiheit höchstens für\nden fristgerecht bezahlten\nTeil. Für den Rest nicht.\nSofort mit Verteidigung\nsprechen.", .ende, p29, linkS `ergebnis⟩
  | .nichts => ⟨"k-nichts", "Ohne Zahlung in der Frist\nkeine Straffreiheit. Vor\nFristende\nZahlungserleichterung\nbeantragen und beraten\nlassen.", .ende, p29, linkS `ergebnis⟩
  | .v10 => ⟨"k-v10", "Frist 10 Jahre, Beginn siehe\noben.\nWeitere vorsätzliche Taten\nund Verfahren verlängern.\nNicht selbst rechnen:\nberaten lassen.", .ende, p31, linkV `fristJahre⟩
  | .v3 => ⟨"k-v3", "Frist 3 Jahre, Beginn siehe\noben.\nWeitere vorsätzliche Taten\nund Verfahren verlängern.\nNicht selbst rechnen:\nberaten lassen.", .ende, p31, linkV `fristJahre⟩
  | .v1 => ⟨"k-v1", "Frist 1 Jahr, Beginn siehe\noben.\nWeitere vorsätzliche Taten\nund Verfahren verlängern.\nNicht selbst rechnen:\nberaten lassen.", .ende, p31, linkV `fristJahre⟩
  | .v5 => ⟨"k-v5", "Frist 5 Jahre, Beginn siehe\noben.\nWeitere vorsätzliche Taten\nund Verfahren verlängern.\nNicht selbst rechnen:\nberaten lassen.", .ende, p31, linkV `fristJahre⟩
  | .unklarV => ⟨"k-unklar-v", "Offen, welches Delikt.\nRechnen Sie mit der\nlängsten: 10 Jahre, Beginn\nsiehe oben.\nWeitere vorsätzliche Taten\nund Verfahren verlängern.\nNicht selbst rechnen:\nberaten lassen.", .ende, p31, linkV `fristJahre⟩

/-! ## Die Bilder -/

def artDiagramm : Diagramm :=
  zeichnen "Selbstanzeige: Welche Meldung?\nBild 1 von 7" Blatt.kasten artBaum
def sperrDiagramm : Diagramm :=
  zeichnen "Ist es schon zu spät?\nBild 2 von 7" Blatt.kasten sperrBaum
def pruefDiagramm : Diagramm :=
  zeichnen "Prüfung angekündigt oder da?\nBild 3 von 7" Blatt.kasten pruefBaum
def inhaltDiagramm : Diagramm :=
  zeichnen "Was muss hinein, wohin?\nBild 4 von 7" Blatt.kasten inhaltBaum
def fristDiagramm : Diagramm :=
  zeichnen "Bis wann zahlen?\nBild 5 von 7" Blatt.kasten fristBaum
def zahlDiagramm : Diagramm :=
  zeichnen "Bezahlt?\nBild 6 von 7" Blatt.kasten zahlBaum
def verjDiagramm : Diagramm :=
  zeichnen "Kann es verjährt sein?\nBild 7 von 7\nBeginn: mit dem Ende der Tat, bei Steuerverkürzung\nerst mit dem Erfolg (etwa dem Bescheid), nie vor\nEnde des Jahres, in dem die Steuer entstand." Blatt.kasten verjBaum

def diagramme : List Diagramm :=
  [artDiagramm, sperrDiagramm, pruefDiagramm, inhaltDiagramm, fristDiagramm, zahlDiagramm, verjDiagramm]

/-! ## Vergleich mit dem Modell -/

/-- Antworten von Bild 2 für eine Selbstanzeige des Modells. -/
def lageSperr (s : Selbstanzeige) : Lage :=
  { frisch := .ofBool s.frischeTat, verfolgung := .ofBool (verfolgungVorher s),
    entdeckt := .ofBool (decide (s.entdeckung ≠ .keineBekannte)), zweite := .ofBool (s.fruehereSelbstanzeige && !s.vorauszahlungen) }

/-- **Satz (§ 29 Abs 1 Satz 3, Abs 3 lit a, b, d):** Bild 2 führt genau dann weiter, wenn keiner dieser Sperrgründe des Modells vorliegt. -/
theorem sperr_wie_modell (s : Selbstanzeige) :
    auswerten (lageSperr s) sperrBaum = .weiter3 ↔
      s.frischeTat = false ∧ verfolgungVorher s = false ∧ s.entdeckung = .keineBekannte ∧ (s.fruehereSelbstanzeige && !s.vorauszahlungen) = false := by
  unfold lageSperr
  cases s.frischeTat <;> cases verfolgungVorher s <;> cases s.entdeckung <;> cases s.fruehereSelbstanzeige <;> cases s.vorauszahlungen <;>
    simp [sperrBaum, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle]

/-- **Satz:** Führt Bild 2 nicht weiter, ist die Selbstanzeige auch im Modell nicht strafbefreiend, gleich was sonst zutrifft. -/
theorem sperr_zu_spaet (s : Selbstanzeige) (h : auswerten (lageSperr s) sperrBaum ≠ .weiter3) : ∃ g, ergebnis s = .nichtStraffrei g := by
  rw [Ne, sperr_wie_modell] at h
  unfold Selbstanzeige.ergebnis
  cases s.praezise <;> cases s.richtigeBehoerde <;> cases hf : s.frischeTat <;> cases hv : verfolgungVorher s <;>
    cases he : s.entdeckung <;> cases (s.schuld.istVorsatz && s.anlassPruefung && s.nichtBeiBeginn) <;>
    cases hz : (s.fruehereSelbstanzeige && !s.vorauszahlungen) <;>
    first
      | exact ⟨_, rfl⟩
      | exact absurd ⟨hf, hv, he, hz⟩ h

/-- Antworten von Bild 3. -/
def lagePruef (s : Selbstanzeige) : Lage :=
  { keinePruefung := .ofBool (!s.anlassPruefung), nochBeginn := .ofBool (!s.nichtBeiBeginn), keineAbsicht := .ofBool (!s.schuld.istVorsatz) }

/-- **Satz (§ 29 Abs 3 lit c, Abs 6):** Ist die Prüfung bekanntgegeben und die Tat nicht bloß leicht fahrlässig, nennt Bild 3 den Zuschlag genau dann, wenn
    ihn das Modell verlangt und lit c nicht sperrt, und ‚zu spät‘ genau dann, wenn lit c sperrt. -/
theorem pruef_wie_modell (s : Selbstanzeige) (ha : s.pruefungAngemeldet = s.anlassPruefung) (hl : s.schuld ≠ .leichtFahrlaessig) :
    (auswerten (lagePruef s) pruefBaum = .spaetPruefung ↔ (s.schuld.istVorsatz && s.anlassPruefung && s.nichtBeiBeginn) = true) ∧
    (auswerten (lagePruef s) pruefBaum = .zuschlag ↔ erhoehungGilt s = true ∧ (s.schuld.istVorsatz && s.anlassPruefung && s.nichtBeiBeginn) = false) ∧
    (auswerten (lagePruef s) pruefBaum = .weiter4 ↔ s.anlassPruefung = false) := by
  unfold lagePruef Selbstanzeige.erhoehungGilt
  rw [ha]
  cases hs : s.schuld <;> cases s.anlassPruefung <;> cases s.nichtBeiBeginn <;>
    first
      | exact absurd hs hl
      | simp [pruefBaum, jaSonst, auswerten, Wertung.ofBool, Schuldform.istVorsatz]

/-- Antworten von Bild 6. -/
def lageZahl (s : Selbstanzeige) : Lage :=
  { alles := .ofBool (decide (s.geschuldetCent ≤ getilgtCent s)), teils := .ofBool (decide (0 < getilgtCent s)) }

/-- **Satz (§ 29 Abs 2):** Passt alles Übrige, entscheidet über das Ergebnis des Modells genau die Zahlung, wie Bild 6 sie einteilt. -/
theorem zahl_wie_modell (s : Selbstanzeige) (hp : s.praezise = true) (hr : s.richtigeBehoerde = true) (hf : s.frischeTat = false)
    (hv : verfolgungVorher s = false) (he : s.entdeckung = .keineBekannte) (hn : s.nichtBeiBeginn = false) (hz : s.fruehereSelbstanzeige = false)
    (hu : s.umstaendeOhneVerzug = true) (hk : s.erhoehungEntrichtet = true) (hm : s.mitVerkuerzung = true) (hg : 0 < s.geschuldetCent) :
    ergebnis s = (match auswerten (lageZahl s) zahlBaum with
      | .bezahlt => .straffrei | .teil => .teilweiseStraffrei | _ => .nichtStraffrei .zahlungFehlt) := by
  unfold Selbstanzeige.ergebnis lageZahl
  by_cases h0 : getilgtCent s = 0
  · have h1 : ¬ s.geschuldetCent ≤ getilgtCent s := by omega
    have h4 : s.geschuldetCent ≠ 0 := by omega
    simp [zahlBaum, jaSonst, auswerten, Wertung.ofBool, h0, h4, hp, hr, hf, hv, he, hn, hz, hu, hm, hg]
  · have h2 : 0 < getilgtCent s := by omega
    by_cases h1 : s.geschuldetCent ≤ getilgtCent s
    · have h3 : ¬ getilgtCent s < s.geschuldetCent := by omega
      simp [zahlBaum, jaSonst, auswerten, Wertung.ofBool, h1, h3, h0, hp, hr, hf, hv, he, hn, hz, hu, hk, hm]
    · have h3 : getilgtCent s < s.geschuldetCent := by omega
      simp [zahlBaum, jaSonst, auswerten, Wertung.ofBool, h1, h2, h3, h0, hp, hr, hf, hv, he, hn, hz, hu, hk, hm]

/-- Antworten von Bild 1 für einen Verstoß, dessen Anzeige- oder Übermittlungsfrist am `ende` endete. -/
def lageArt (v : Verstoss) (ende heute : Datum) : Lage :=
  { meldung := .ofBool (decide (selbstanzeigeregel v = .ausgeschlossen)),
    jahrVorbei := .ofBool (decide (selbstanzeigeregel v = .nurEinJahr) && !selbstanzeigeMoeglich v ende heute), leicht := .nein }

/-- **Satz (§§ 49a Abs 2, 49b Abs 3, 49c Abs 4, 49e Abs 4):** Bild 1 führt genau dann zu Bild 2, wenn eine Selbstanzeige nach dem Modell noch möglich ist. -/
theorem art_wie_modell (v : Verstoss) (ende heute : Datum) :
    auswerten (lageArt v ende heute) artBaum = .weiter2 ↔ selbstanzeigeMoeglich v ende heute = true := by
  unfold lageArt Ordnungswidrigkeiten.selbstanzeigeMoeglich
  cases h : selbstanzeigeregel v <;> cases hd : Grundlagen.Datum.le heute (ende.plusJahre 1) <;>
    simp [artBaum, jaSonst, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle]

/-- Antworten von Bild 7 für eine Tatart des Modells. -/
def lageVerj (a : Tatart) : Lage :=
  { betrug := .ofBool (match a with | .abgabenbetrug true | .ustBetrug => true | _ => false),
    fowDrei := .ofBool (match a with | .p49 | .p49a _ | .p49b | .p49c | .p49d | .p49e | .p51b => true | _ => false),
    fowEins := .ofBool (match a with | .andereFinanzordnungswidrigkeit => true | _ => false) }

/-- Die Jahre, die ein Kasten von Bild 7 nennt. -/
def Blatt.jahre : Blatt → Option Nat
  | .v10 => some 10
  | .v3 => some 3
  | .v1 => some 1
  | .v5 => some 5
  | _ => none

/-- **Satz (§ 31 Abs 2):** Bild 7 nennt für jede Tatart die Frist des Modells. -/
theorem verj_wie_modell (a : Tatart) : (auswerten (lageVerj a) verjBaum).jahre = some (fristJahre a) := by
  cases a with
  | abgabenbetrug b => cases b <;> decide
  | p49a d => simp [lageVerj, verjBaum, Baum.fragen3, auswerten, Frage.dreifach, drei, Wertung.ofBool, stelle, Blatt.jahre, fristJahre]
  | _ => decide

/-- **Satz (§ 29 Abs 2 und 6):** Die Zahlen der Kästen: 1 Monat, höchstens 24; Zuschlag 5, 15, 20, 30 % an den Grenzen. -/
theorem zahlen_wie_modell :
    fristMonate none = 1 ∧ fristMonate (some 36) = 24 ∧
    erhoehungProzent 3300000 = 5 ∧ erhoehungProzent 3300001 = 15 ∧ erhoehungProzent 10000001 = 20 ∧ erhoehungProzent 25000001 = 30 := by
  decide

/-! ## Die Texte im Kasten -/

/-- Kommt `teil` in `ganz` vor? -/
def enthaelt (teil : List Char) : List Char → Bool
  | [] => teil.isEmpty
  | c :: r => teil.isPrefixOf (c :: r) || enthaelt teil r

/-- **Satz:** Jeder Kasten, der nicht nur auf ein weiteres Bild verweist, rät zur Beratung oder Verteidigung. -/
theorem beratung_ueberall :
    ([artBaum, sperrBaum, pruefBaum, inhaltBaum, fristBaum, zahlBaum, verjBaum].flatMap Baum.alleBlaetter).all (fun b =>
      decide (b ∈ [.weiter2, .weiter3, .weiter4]) ||
      enthaelt "erat".toList b.kasten.text.toList || enthaelt "erteidigung".toList b.kasten.text.toList) = true := by
  decide +kernel

/-! ## Erreichbarkeit und Zeichnung -/

/-- **Satz:** Jedes Ergebnis ist in seinem Baum enthalten, und jedes steht in einem Bild. -/
theorem jedes_blatt :
    ([artBaum, sperrBaum, pruefBaum, inhaltBaum, fristBaum, zahlBaum, verjBaum].flatMap Baum.blaetter).eraseDups.length = 28 := by
  decide +kernel

/-- **Satz:** Alle sieben Bilder sind wohlgeformt, verlinkt, und kein ‚Offen‘-Kasten liegt nur hinter einem nicht gezeichneten Pfeil. -/
theorem bilder_in_ordnung :
    diagramme.all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true ∧
    offeneGezeichnet Blatt.kasten [artBaum, sperrBaum, pruefBaum, inhaltBaum, fristBaum, zahlBaum, verjBaum] = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei ihren ersten Fragen. -/
theorem bilder_anfang :
    diagramme.map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["meld"], ["frisch"], ["keine"], ["verlust"], ["selbst"], ["voll"], ["betrug"]] := by
  decide +kernel

end AustrianLawLean.FinStrG.DiagrammSelbstanzeige
