import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.EKHG.Haftung
import AustrianLawLean.PHG.Haftung

/-!
# Entscheidungsbaum ‚Bis wann muss ich klagen?‘

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0. ABGB (Gesetzesnummer `10001622`): § 1486 (`NOR40108842`), § 1489 (`NOR12019236`),
§ 1494 (`NOR40217803`), § 1495 (`NOR40193085`), § 1497 (`NOR12019245`); EKHG § 17 (`NOR12026268`); PHG § 13 (`NOR12036592`); VersVG § 12
(`NOR40138454`); AHG § 6 (`NOR40153328`).

Drei Bilder: (1) Welche Frist? (2) Die dreijährige Frist des § 1489. (3) Was die Frist aufhält und was nicht.

## Rechtsprechung

Nur die Rechtssätze gelesen (abgefragt am 30. Dezember 2026): OGH RS0034636 (Vergleichsverhandlungen hemmen nicht), RS0034942 und RS0034518
(Ablaufhemmung nach Abbruch), RS0097976 (Feststellungsklage für künftigen Schaden), RS0034631 (Privatbeteiligtenanschluss wirkt wie eine Klage).
Siehe `ABGB.VerjaehrungHemmung` und `ABGB.VerjaehrungSchadenersatz`.

## Befunde

* **Befund:** Vergleichsgespräche verschieben das Ende der Frist nicht (`frist_vergleich_wie_modell`).
* **Befund:** Bei der vorsätzlichen Straftat mit mehr als einem Jahr Freiheitsstrafe gilt keine kurze Frist (`frist_straftat_wie_modell`).

## Zweifel

Ob eine Klage „gehörig fortgesetzt“ wird und wann nach Vergleichsgesprächen noch in angemessener Frist geklagt wird, sind Wertungen und bleiben offen.
§ 1490 ABGB ist mit 17. Februar 2024 aufgehoben (BGBl. I Nr. 182/2023); für Ansprüche, die damals schon verjährt waren, bleibt es dabei.

## Nicht modelliert

Sonderfristen außerhalb der genannten Gesetze (etwa Mediengesetz, Reiserecht, Transport), Hemmung durch Schlichtung, Stundung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Bis wann klagen? Entscheidungsbaum zur Verjährung beim Schadenersatz (§§ 1486, 1489, 1497 ABGB, § 17 EKHG, § 13 PHG, § 12 VersVG, § 6 AHG) | `frist_vergleich_wie_modell`, `frist_straftat_wie_modell`, `frist_zahlen_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.DiagrammKlagefrist

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def lS (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.VerjaehrungSchadenersatz (`AustrianLawLean.ABGB.VerjaehrungSchadenersatz ++ n)
def lH (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.VerjaehrungHemmung (`AustrianLawLean.ABGB.VerjaehrungHemmung ++ n)
def lV : String := docs `AustrianLawLean.VersVG.Verjaehrung `AustrianLawLean.VersVG.Verjaehrung.verjaehrt

/-! ## Bild 1: Welche Frist? -/

structure LageW where
  amt : Wertung
  produkt : Wertung
  fahrzeug : Wertung
  eigene : Wertung
  rechnung : Wertung

inductive BlattW where
  | amt
  | produkt
  | fahrzeug
  | eigene
  | rechnung
  | normal
  deriving DecidableEq, Repr

def welcheBaum : Baum LageW BlattW :=
  .fragen2 "amt" "Ersatz vom Staat\n(Amtshaftung)?" LageW.amt "NOR40153328" (docs `AustrianLawLean.AHG.Haftung `AustrianLawLean.AHG.Haftung.klagefrist) .normal
    (.blatt .amt)
    (.fragen2 "prod" "Haftung nach dem\nProdukthaftungsgesetz?" LageW.produkt "NOR12036592" (docs `AustrianLawLean.PHG.Haftung `AustrianLawLean.PHG.Haftung.erloschen) .normal
      (.blatt .produkt)
      (.fragen2 "kfz" "Haftung des Halters\neines Autos, Motorrads\noder einer Bahn ohne\nVerschulden?" LageW.fahrzeug "NOR12026268" (docs `AustrianLawLean.EKHG.Haftung `AustrianLawLean.EKHG.Haftung.verjaehrungJahre) .normal
        (.blatt .fahrzeug)
        (.fragen2 "eigen" "Wollen Sie Geld von\nIhrer eigenen\nVersicherung aus Ihrem\nVertrag?" LageW.eigene "NOR40138454" lV .normal
          (.blatt .eigene)
          (.fragen2 "rech" "Geht es um eine\nRechnung, Miete oder\nLohn (kein\nSchadenersatz)?" LageW.rechnung "NOR40108842" (docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.Frist.jahre) .normal
            (.blatt .rechnung) (.blatt .normal)))))

def BlattW.kasten : BlattW → Kasten
  | .amt => ⟨"w-amt", "3 Jahre ab Kenntnis\ndes Schadens\n(mindestens 1 Jahr\nnach Rechtskraft).\nSonst 10 Jahre ab dem\nSchaden. Zuerst\nschriftlich\nauffordern.", .ende, "NOR40153328", docs `AustrianLawLean.AHG.Haftung `AustrianLawLean.AHG.Haftung.klagefrist⟩
  | .produkt => ⟨"w-prod", "3 Jahre ab Kenntnis.\nNach 10 Jahren ab\nVerkauf in den Handel\nist Schluss, auch ohne\nKenntnis. Daneben\nVerschulden (Bild 2).", .ende, "NOR12036592", docs `AustrianLawLean.PHG.Haftung `AustrianLawLean.PHG.Haftung.erloschen⟩
  | .fahrzeug => ⟨"w-kfz", "3 Jahre ab Kenntnis\nvon Schaden und\nHalter, höchstens 30\nJahre ab Unfall.\nAußerdem Anzeige in 3\nMonaten! Daneben\nVerschulden (Bild 2).", .ende, "NOR12026268", docs `AustrianLawLean.EKHG.Haftung `AustrianLawLean.EKHG.Haftung.verjaehrungJahre⟩
  | .eigene => ⟨"w-versvg", "3 Jahre. Lehnt Ihr\nVersicherer begründet\nab, oft nur noch 1\nJahr zum Klagen (bis\nMai 2027). Lesen Sie\ndas\nAblehnungsschreiben!", .ende, "NOR40138454", lV⟩
  | .rechnung => ⟨"w-rech", "3 Jahre ab Fälligkeit\n(bei Rechnungen: ab\ndem Tag, an dem man\nabrechnen konnte).", .ende, "NOR40108842", docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.Frist.jahre⟩
  | .normal => ⟨"w-normal", "Allgemeine Frist für\nSchadenersatz: Bild 2.\nGegen die\nHaftpflichtversicherung\ndes anderen gilt\ndieselbe wie gegen\nihn.", .ende, "NOR12019236", lS `ende⟩

def welcheDiagramm : Diagramm :=
  zeichnen "Welche Frist gilt für Ihren Anspruch?\nMehrere Ansprüche? Die kürzeste Frist zuerst beachten." BlattW.kasten welcheBaum

/-! ## Bild 2: § 1489 -/

structure LageD where
  straftat : Wertung
  abgelaufen : Wertung
  gehemmt : Wertung

inductive BlattD where
  | straftat
  | zeit
  | prozessprueft
  | verjaehrt
  | offen
  deriving DecidableEq, Repr

def dreiBaum : Baum LageD BlattD :=
  .fragen2 "tat" "Kommt der Schaden aus\neiner vorsätzlichen\nStraftat mit mehr als\n1 Jahr Strafdrohung?" LageD.straftat "NOR12019236" (lS `satz2Anwendbar) .offen
    (.blatt .straftat)
    (.fragen3 "kennt" "Kennen Sie Schaden,\nSchädiger und Ursache\nseit mehr als 3 Jahren\n(oder konnten Sie sie\nleicht erfahren)?" LageD.abgelaufen "NOR12019236" (lS `kenntnis)
      (.fragen2 "hemm" "Gab es seither eine\nKlage, ein\nAnerkenntnis,\nVergleichsgespräche,\noder war der Schädiger\nIhr Ehepartner oder\nVertreter, oder waren\nSie minderjährig ohne\nVertreter?" LageD.gehemmt "NOR12019245" (lH `klageFolge) .offen
        (.blatt .prozessprueft) (.blatt .verjaehrt))
      (.blatt .zeit) (.blatt .offen))

def BlattD.kasten : BlattD → Kasten
  | .straftat => ⟨"d-tat", "Dann gelten 30 Jahre\nab der Tat (frühestens\nab 18). Ob die Tat so\neine ist, entscheidet\ndas Gericht: nicht\ndarauf warten.", .ende, "NOR12019236", lS `satz2Anwendbar⟩
  | .zeit => ⟨"d-zeit", "Klagen Sie vor Ablauf\nvon 3 Jahren ab\nKenntnis, spätestens\n30 Jahre nach der\nHandlung. Die Frist\ngenau berechnen und\nnicht ausreizen.", .ende, "NOR12019236", lS `ende⟩
  | .prozessprueft => ⟨"d-prozess", "Offen: Die Frist kann\nnoch laufen. Sofort\nberaten lassen und\nrasch klagen.", .ende, "NOR12019245", lH `klageFolge⟩
  | .verjaehrt => ⟨"d-verj", "Wahrscheinlich\nverjährt, wenn der\nSchuldner das einwendet.\nSollen Sie zahlen: nicht\nanerkennen. Wollen Sie\nklagen: erst beraten,\ndann aufgeben.", .ende, "NOR12019236", lS `ende⟩
  | .offen => ⟨"d-offen", "Offen: Rechnen Sie ab\ndem frühesten Tag, an\ndem Sie es wissen\nkonnten, und klagen\nSie rasch.", .ende, "NOR12019236", lS `kenntnis⟩

def dreiDiagramm : Diagramm :=
  zeichnen "Die dreijährige Frist für Schadenersatz.\nUnsicher bei einer Frage? Frist früh rechnen und beraten." BlattD.kasten dreiBaum

/-! ## Bild 3: Was die Frist aufhält -/

structure LageH where
  kuenftig : Wertung
  anerkannt : Wertung
  geklagt : Wertung
  vergleich : Wertung

inductive BlattH where
  | feststellung
  | neu
  | klage
  | vergleich
  | nichts
  deriving DecidableEq, Repr

def hemmungBaum : Baum LageH BlattH :=
  .fragen2 "anerk" "Hat die andere Seite\nIhren Anspruch\nanerkannt, auch durch\nTeilzahlung darauf?" LageH.anerkannt "NOR12019245" (docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.lauf) .nichts
    (.blatt .neu)
    (.fragen2 "klage" "Haben Sie geklagt\n(auch als\nPrivatbeteiligte im\nStrafverfahren) und\nbetreiben Sie das\nweiter?" LageH.geklagt "NOR12019245" (docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.klageWirkt) .nichts
      (.blatt .klage)
      (.fragen2 "vgl" "Verhandeln Sie über\neinen Vergleich?" LageH.vergleich "NOR12019245" (lH `klageFolge) .nichts
        (.blatt .vergleich)
        (.fragen2 "kuenf" "Ist schon ein Schaden\nda, und können später\nweitere Folgen kommen\n(z. B. Spätfolgen)?" LageH.kuenftig "NOR12019236" (lS `ende) .nichts
          (.blatt .feststellung) (.blatt .nichts))))

def BlattH.kasten : BlattH → Kasten
  | .feststellung => ⟨"h-fest", "Für künftige Folgen\neine Feststellungs-\nklage einbringen,\nbevor die Frist abläuft.\nSonst können sie\nverjähren. Mahnungen\nunterbrechen nichts.", .ende, "NOR12019236", lS `ende⟩
  | .neu => ⟨"h-neu", "Die Frist wird\nunterbrochen und läuft\nneu. Beweis aufheben\n(Schreiben, Zahlung).", .ende, "NOR12019245", docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.lauf⟩
  | .klage => ⟨"h-klage", "Die Klage unterbricht,\nwenn Sie das Verfahren\nohne ungewöhnliche\nUntätigkeit\nfortsetzen.", .ende, "NOR12019245", docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.klageWirkt⟩
  | .vergleich => ⟨"h-vgl", "Gespräche verlängern\ndie Frist nicht.\nKlagen Sie vor Ablauf.\nBrechen die Gespräche\nab, sofort klagen.\nSpätfolgen mit\nFeststellungsklage\nsichern.", .ende, "NOR12019245", lH `klageFolge⟩
  | .nichts => ⟨"h-nichts", "Mahnungen, Briefe und\nE-Mails unterbrechen\nnichts. Nur Klage oder\nAnerkenntnis.", .ende, "NOR12019245", lH `klageFolge⟩

def hemmungDiagramm : Diagramm :=
  zeichnen "Was hält die Frist auf?\nUnsicher bei einer Frage? Rechtzeitig klagen." BlattH.kasten hemmungBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Vergleichsgespräche ändern das Ergebnis des Modells beim Ende der Frist nicht (Bild 3, Kasten ‚Gespräche verlängern nicht‘). -/
theorem frist_vergleich_wie_modell (ende klage : Nat) (v v' a a' : Bool)
    (h : ¬klage ≤ ende) :
    auswerten ⟨.nein, .nein, .nein, .ja⟩ hemmungBaum = .vergleich ∧
    (VerjaehrungHemmung.klageFolge ende klage v a = .rechtzeitig ↔ VerjaehrungHemmung.klageFolge ende klage v' a' = .rechtzeitig) := by
  refine ⟨rfl, ?_⟩
  unfold VerjaehrungHemmung.klageFolge
  rw [ite_eq_right h, ite_eq_right h]
  cases v <;> cases v' <;> cases a <;> cases a' <;> decide

/-- **Satz:** Bild 2: Bei der Straftat nach § 1489 Satz 2 gibt es im Modell keine kurze Frist; der Baum nennt die 30 Jahre. -/
theorem frist_straftat_wie_modell (f : VerjaehrungSchadenersatz.Fall) (h : f.vorsatzstraftat = true) :
    auswerten ⟨.ja, .nein, .nein⟩ dreiBaum = .straftat ∧ VerjaehrungSchadenersatz.kurzEnde f = none :=
  ⟨rfl, VerjaehrungSchadenersatz.vorsatzstraftat_ohne_kurze_frist f h⟩

/-- **Satz:** Die Jahreszahlen in den Kästen sind die des Modells (§§ 1486, 1489 ABGB, § 17 EKHG, § 13 PHG). -/
theorem frist_zahlen_wie_modell :
    AustrianLawLean.ABGB.Verjaehrung.Frist.schadenersatz.jahre = 3 ∧ AustrianLawLean.ABGB.Verjaehrung.Frist.geschaeftlicheForderung.jahre = 3 ∧
    AustrianLawLean.ABGB.Verjaehrung.Frist.dreissig.jahre = 30 ∧ EKHG.Haftung.verjaehrungJahre = 3 ∧ EKHG.Haftung.hoechstfristJahre = 30 ∧
    PHG.Haftung.erloeschensfristJahre = 10 := by
  decide

/-! ## Pflichtsätze -/

theorem klagefrist_blaetter_erreichbar :
    [(⟨.ja, .nein, .nein, .nein, .nein⟩ : LageW), ⟨.nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein⟩].map (auswerten · welcheBaum) =
      [.amt, .produkt, .fahrzeug, .eigene, .rechnung, .normal] ∧
    [(⟨.ja, .nein, .nein⟩ : LageD), ⟨.nein, .nein, .nein⟩, ⟨.nein, .ja, .ja⟩, ⟨.nein, .ja, .nein⟩, ⟨.nein, .offen, .nein⟩].map (auswerten · dreiBaum) =
      [.straftat, .zeit, .prozessprueft, .verjaehrt, .offen] ∧
    [(⟨.ja, .nein, .nein, .nein⟩ : LageH), ⟨.nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .ja⟩,
      ⟨.nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · hemmungBaum) =
      [.feststellung, .neu, .klage, .vergleich, .nichts, .nichts] := by
  decide

theorem klagefrist_offen_sichtbar :
    offeneGezeichnet BlattW.kasten [welcheBaum] = true ∧ offeneGezeichnet BlattD.kasten [dreiBaum] = true ∧
    offeneGezeichnet BlattH.kasten [hemmungBaum] = true := by
  decide +kernel

theorem klagefrist_verlinkt :
    alleKnotenVerlinkt welcheDiagramm = true ∧ alleKnotenVerlinkt dreiDiagramm = true ∧ alleKnotenVerlinkt hemmungDiagramm = true := by
  decide +kernel

theorem klagefrist_wohlgeformt : welcheDiagramm.Wohlgeformt ∧ dreiDiagramm.Wohlgeformt ∧ hemmungDiagramm.Wohlgeformt := by
  decide +kernel

end AustrianLawLean.ABGB.DiagrammKlagefrist
