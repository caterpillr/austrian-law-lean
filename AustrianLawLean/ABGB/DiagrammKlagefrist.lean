import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.EKHG.Haftung
import AustrianLawLean.PHG.Haftung
import AustrianLawLean.ABGB.BestandGebrauch
import AustrianLawLean.DHG.Fristen

/-!
# Entscheidungsbaum ‚Bis wann muss ich klagen?‘

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0. ABGB (Gesetzesnummer `10001622`): § 1486 (`NOR40108842`), § 1489 (`NOR12019236`), § 1111 (Frist von einem Jahr, siehe `ABGB.BestandGebrauch`),
§ 1494 (`NOR40217803`), § 1495 (`NOR40193085`), § 1497 (`NOR12019245`); EKHG § 17 (`NOR12026268`); PHG § 13 (`NOR12036592`); VersVG § 12
(`NOR40138454`); AHG § 6 (`NOR40153328`); KHVG § 27; DHG §§ 2, 6 (`NOR12095209`, siehe `DHG.Fristen`); StEG § 8 (`NOR40057731`); ZivMediatG (`20002753`) § 22 (`NOR40041427`).

Drei Bilder: (1) Welche Frist? (2) Die dreijährige Frist des § 1489. (3) Was die Frist aufhält und was nicht.

## Rechtsprechung

Abgefragt am 30. Dezember 2026. Rechtssätze gelesen: OGH RS0034636 (Vergleichsverhandlungen hemmen nicht), RS0034942, RS0034501 und RS0034518
(Ablaufhemmung nach Abbruch), RS0097976 (Feststellungsklage für künftigen Schaden), RS0087613 (absehbare künftige Schäden mit Feststellungsklage sichern), RS0034631
(Privatbeteiligtenanschluss wirkt wie eine Klage), RS0133583 (30 Jahre gegen den haftenden Verband oder Täter). Im Volltext gelesen: 9 ObA 60/18s (Vergleichsverhandlungen:
Ablaufhemmung; scheitern sie nach dem Fristende, sofort klagen), 7 Ob 15/18h (eine Teilzahlung des vermeintlich Geschuldeten unterbricht den Rest nicht).
Siehe `ABGB.VerjaehrungHemmung` und `ABGB.VerjaehrungSchadenersatz`.

## Befunde

* **Befund:** Ob verhandelt wurde, ändert bei einer Klage vor Fristende nichts; nach dem Ende hilft es nur bei angemessen rascher Klage (`frist_gespraeche_wie_modell`).
* **Befund:** Bei der vorsätzlichen Straftat mit mehr als einem Jahr Freiheitsstrafe gilt keine kurze Frist (`frist_straftat_wie_modell`).
* **Befund:** Welche Bilder wann erreicht werden, ist über alle Antworten bewiesen (`frist_welche_kaesten`, `frist_drei_kaesten`, `frist_hemmung_kaesten`).

## Zweifel

Ob eine Klage „gehörig fortgesetzt“ wird und wann nach Vergleichsgesprächen noch in angemessener Frist geklagt wird, sind Wertungen und bleiben offen.
§ 1490 ABGB ist mit 17. Februar 2024 aufgehoben (BGBl. I Nr. 182/2023); für Ansprüche, die damals schon verjährt waren, bleibt es dabei.

## Nicht modelliert

Sonderfristen außerhalb der genannten Gesetze (etwa Mediengesetz, Reiserecht, Transport), Hemmung durch Schlichtung, Stundung. Die Hemmung durch Mediation (§ 22 ZivMediatG) steht nur in den Texten, ohne eigenes Modell.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Bis wann klagen? Entscheidungsbaum zur Verjährung beim Schadenersatz (§§ 1111, 1486, 1489, 1497 ABGB, § 6 DHG, § 17 EKHG, § 13 PHG, § 12 VersVG, § 6 AHG) | `frist_gespraeche_wie_modell`, `frist_straftat_wie_modell`, `frist_zahlen_wie_modell`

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
  miete : Wertung
  arbeit : Wertung
  amt : Wertung
  produkt : Wertung
  fahrzeug : Wertung
  eigene : Wertung
  rechnung : Wertung

inductive BlattW where
  | miete
  | arbeit
  | amt
  | produkt
  | fahrzeug
  | eigene
  | rechnung
  | normal
  deriving DecidableEq, Repr

def welcheBaum : Baum LageW BlattW :=
  .fragen2 "miete" "Will ein Vermieter\nErsatz, weil die\ngemietete Sache\nbeschädigt oder\nabgenutzt zurückkam?" LageW.miete "NOR12019236" (docs `AustrianLawLean.ABGB.BestandGebrauch `AustrianLawLean.ABGB.BestandGebrauch.fristende1111) .normal
    (.blatt .miete)
    (.fragen2 "arbeit" "Schaden, den ein\nArbeitnehmer dem\nArbeitgeber bei der\nArbeit zugefügt hat,\noder Rückgriff nach\nZahlung an Dritte?\n(Eigene Sachen und\nAuslagen des\nArbeitnehmers: nein,\nandere Frist, beraten.)" LageW.arbeit "NOR12095209" (docs `AustrianLawLean.DHG.Fristen `AustrianLawLean.DHG.Fristen.fristende) .normal
      (.blatt .arbeit)
      (.fragen2 "amt" "Ersatz vom Staat\n(Amtshaftung oder\nHaftentschädigung)?" LageW.amt "NOR40153328" (docs `AustrianLawLean.AHG.Haftung `AustrianLawLean.AHG.Haftung.klagefrist) .normal
        (.blatt .amt)
        (.fragen2 "prod" "Haftung nach dem\nProdukthaftungs-\ngesetz?" LageW.produkt "NOR12036592" (docs `AustrianLawLean.PHG.Haftung `AustrianLawLean.PHG.Haftung.erloschen) .normal
          (.blatt .produkt)
          (.fragen2 "kfz" "Haftung des Halters\neines Autos, Motorrads\noder einer Bahn ohne\nVerschulden?" LageW.fahrzeug "NOR12026268" (docs `AustrianLawLean.EKHG.Haftung `AustrianLawLean.EKHG.Haftung.verjaehrungJahre) .normal
            (.blatt .fahrzeug)
            (.fragen2 "eigen" "Wollen Sie Geld von\nIhrer eigenen\nVersicherung aus Ihrem\nVertrag?" LageW.eigene "NOR40138454" lV .normal
              (.blatt .eigene)
              (.fragen2 "rech" "Geht es um eine\nRechnung, Miete oder\nLohn (kein\nSchadenersatz)?" LageW.rechnung "NOR40108842" (docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.Frist.jahre) .normal
                (.blatt .rechnung) (.blatt .normal)))))))

def BlattW.kasten : BlattW → Kasten
  | .miete => ⟨"w-miete", "Nur 1 Jahr ab dem\nZurückgeben, und nur\ngerichtlich.\nVermieter: klagen,\nnicht nur mahnen.\nMieter: nichts\nanerkennen oder\nunterschreiben, erst\nberaten.", .ende, "NOR12019236", docs `AustrianLawLean.ABGB.BestandGebrauch `AustrianLawLean.ABGB.BestandGebrauch.fristende1111⟩
  | .arbeit => ⟨"w-arbeit", s!"Nur bei leichtem\nVersehen:\n{DHG.Fristen.fristMonate} Monate ab dem Tag,\nan dem man den\nAnspruch erheben kann,\nnur gerichtlich. Bei\ngrobem Verschulden\ngelten andere, längere\nFristen. Sollen Sie\nzahlen: Das Gericht\nkann kürzen; für eine\nentschuldbare\nFehlleistung haften\nSie nicht. Lohn: Die\nVerfallfrist kann viel\nkürzer sein\n(Kollektivvertrag und\nArbeitsvertrag\nprüfen).", .ende, "NOR12095209", docs `AustrianLawLean.DHG.Fristen `AustrianLawLean.DHG.Fristen.fristende⟩
  | .amt => ⟨"w-amt", "3 Jahre ab Kenntnis\ndes Schadens\n(mindestens 1 Jahr\nnach Rechtskraft).\nOhne Kenntnis oder\nnach schwerer\nStraftat: 10 Jahre ab\nSchaden. Zuerst\nschriftlich auffordern.\nHaft im Strafverfahren:\nebenfalls 3 Jahre.", .ende, "NOR40153328", docs `AustrianLawLean.AHG.Haftung `AustrianLawLean.AHG.Haftung.klagefrist⟩
  | .produkt => ⟨"w-prod", s!"3 Jahre ab Kenntnis.\nNach {PHG.Haftung.erloeschensfristJahre} Jahren ab\nVerkauf in den Handel\nist Schluss, auch ohne\nKenntnis. Daneben\nVerschulden (Bild 2).", .ende, "NOR12036592", docs `AustrianLawLean.PHG.Haftung `AustrianLawLean.PHG.Haftung.erloschen⟩
  | .fahrzeug => ⟨"w-kfz", s!"{EKHG.Haftung.verjaehrungJahre} Jahre ab Kenntnis\nvon Schaden und dem,\nder haftet, höchstens {EKHG.Haftung.hoechstfristJahre}\nJahre ab Unfall.\nAußerdem Anzeige in 3\nMonaten! Daneben\nVerschulden (Bild 2).", .ende, "NOR12026268", docs `AustrianLawLean.EKHG.Haftung `AustrianLawLean.EKHG.Haftung.verjaehrungJahre⟩
  | .eigene => ⟨"w-versvg", "3 Jahre. Lehnt Ihr\nVersicherer begründet\nab, oft nur noch 1\nJahr zum Klagen (bei\nAblehnungen bis Mai\n2027). Lesen Sie das\nAblehnungsschreiben!", .ende, "NOR40138454", lV⟩
  | .rechnung => ⟨"w-rech", "3 Jahre ab Fälligkeit\n(bei Rechnungen: ab\ndem Tag, an dem man\nabrechnen konnte).\nLohn und Überstunden:\nVertrag und Kollektiv-\nvertrag setzen oft viel\nkürzere Verfallfristen.\nSofort prüfen (Fristen-\nSeite, Arbeit).", .ende, "NOR40108842", docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.Frist.jahre⟩
  | .normal => ⟨"w-normal", "Allgemeine Frist für\nSchadenersatz: Bild 2.\nGegen die Kfz-\nHaftpflicht des\nanderen gilt\ndieselbe, aber\nhöchstens 10 Jahre\nab dem Unfall.", .ende, "NOR12019236", lS `ende⟩

def welcheDiagramm : Diagramm :=
  zeichnen "Welche Frist gilt für Ihren Anspruch?\nMehrere Ansprüche? Die kürzeste Frist zuerst beachten." BlattW.kasten welcheBaum

/-! ## Bild 2: § 1489 -/

structure LageD where
  straftat : Wertung
  abgelaufen : Wertung
  prozess : Wertung
  meldung : Wertung
  person : Wertung

inductive BlattD where
  | straftat
  | zeit
  | prozessprueft
  | meldung
  | person
  | verjaehrt
  | offen
  deriving DecidableEq, Repr

def dreiBaum : Baum LageD BlattD :=
  .fragen2 "tat" "Kommt der Schaden aus\neiner Straftat, die\nman nur vorsätzlich\nbegehen kann, mit mehr\nals 1 Jahr Haft\nbedroht?" LageD.straftat "NOR12019236" (lS `satz2Anwendbar) .offen
    (.blatt .straftat)
    (.fragen3 "kennt" "Kennen Sie Schaden,\nSchädiger und Ursache\nseit mehr als 3 Jahren\n(oder konnten Sie sie\nleicht erfahren)?" LageD.abgelaufen "NOR12019236" (lS `kenntnis)
      (.fragen2 "hemm" "Gab es seither eine\nKlage, ein\nAnerkenntnis,\nVergleichsgespräche\noder eine Mediation?" LageD.prozess "NOR12019245" (lH `klageFolge) .offen
        (.blatt .prozessprueft)
        (.fragen2 "meld" "Haben Sie den Schaden\nder Versicherung\ngemeldet oder den\nStaat zur Zahlung\naufgefordert, bevor\ndie Frist um war?" LageD.meldung "NOR40153328" (lH `klageFolge) .offen
          (.blatt .meldung)
          (.fragen2 "pers" "Waren Sie seither\nminderjährig ohne\nVertreter, psychisch\nso beeinträchtigt,\ndass Sie nicht klagen\nkonnten, oder war der\nSchädiger Ehe- oder\neingetragener Partner\noder Ihr Vertreter?" LageD.person "NOR40217803" (lH `klageFolge) .offen
            (.blatt .person) (.blatt .verjaehrt))))
      (.blatt .zeit) (.blatt .offen))

def BlattD.kasten : BlattD → Kasten
  | .straftat => ⟨"d-tat", "30 Jahre gegen den\nTäter (frühestens ab\n18). Gegen andere mit\n3 Jahren rechnen,\ngegen den Staat mit 10\nJahren. Ob die Tat so\neine ist, entscheidet\ndas Gericht: nicht\ndarauf warten.", .ende, "NOR12019236", lS `satz2Anwendbar⟩
  | .zeit => ⟨"d-zeit", "Klagen Sie vor Ablauf\nvon 3 Jahren ab\nKenntnis, spätestens\n30 Jahre nach der\nHandlung. Die Frist\ngenau berechnen und\nnicht ausreizen.", .ende, "NOR12019236", lS `ende⟩
  | .prozessprueft => ⟨"d-prozess", "Offen: Die Frist kann\nnoch laufen. Sofort\nberaten lassen und\nrasch klagen.", .ende, "NOR12019245", lH `klageFolge⟩
  | .meldung => ⟨"d-meld", "Offen: Die erste\nMeldung an die\nHaftpflicht-\nversicherung hemmt nur\nbis zur schriftlichen\nAblehnung, gegen sie\nhöchstens 10 Jahre ab\ndem Unfall. Die\nAufforderung an den\nStaat hemmt höchstens\n3 Monate. Sofort\nklagen.", .ende, "NOR12019245", lH `klageFolge⟩
  | .person => ⟨"d-pers", "Offen: Partner oder\nVertreter: Die Frist\nsteht still und läuft\ndanach mit dem Rest\nweiter. Minderjährig\nohne Vertreter oder\npsychisch gehindert:\nfrühestens 2 Jahre nach\nEnde des Hindernisses.\nSofort beraten lassen.", .ende, "NOR40217803", lH `klageFolge⟩
  | .verjaehrt => ⟨"d-verj", "Wahrscheinlich\nverjährt, wenn der\nSchuldner das einwendet.\nSollen Sie zahlen: nicht\nanerkennen. Wollen Sie\nklagen: nicht aufgeben,\nbevor Sie beraten\nwurden.", .ende, "NOR12019236", lS `ende⟩
  | .offen => ⟨"d-offen", "Offen: Rechnen Sie ab\ndem frühesten Tag, an\ndem Sie es wissen\nkonnten, und klagen\nSie rasch.", .ende, "NOR12019236", lS `kenntnis⟩

def dreiDiagramm : Diagramm :=
  zeichnen "Die dreijährige Frist für Schadenersatz.\nUnsicher bei einer Frage? Frist früh rechnen und beraten." BlattD.kasten dreiBaum

/-! ## Bild 3: Was die Frist aufhält -/

structure LageH where
  kuenftig : Wertung
  anerkannt : Wertung
  meldung : Wertung
  geklagt : Wertung
  vergleich : Wertung

inductive BlattH where
  | feststellung
  | neu
  | meldung
  | klage
  | vergleich
  | nichts
  deriving DecidableEq, Repr

def hemmungBaum : Baum LageH BlattH :=
  .fragen2 "anerk" "Hat die andere Seite\nIhren Anspruch vor\nAblauf der Frist\nanerkannt (Teilzahlung\nnur, wenn klar mehr\ngeschuldet wird)?" LageH.anerkannt "NOR12019245" (docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.lauf) .nichts
    (.blatt .neu)
    (.fragen2 "meld" "Haben Sie den Schaden\nder Haftpflicht-\nversicherung gemeldet\noder den Staat zur\nZahlung aufgefordert?" LageH.meldung "NOR12019245" (lH `klageFolge) .nichts
      (.blatt .meldung)
      (.fragen2 "klage" "Haben Sie geklagt\n(auch als\nPrivatbeteiligte im\nStrafverfahren) und\nbetreiben Sie das\nweiter?" LageH.geklagt "NOR12019245" (docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.klageWirkt) .nichts
        (.blatt .klage)
        (.fragen2 "vgl" "Verhandeln Sie über\neinen Vergleich?" LageH.vergleich "NOR12019245" (lH `klageFolge) .nichts
          (.blatt .vergleich)
          (.fragen2 "kuenf" "Ist schon ein Schaden\nda, und können später\nweitere Folgen kommen\n(z. B. Spätfolgen)?" LageH.kuenftig "NOR12019236" (lS `ende) .nichts
            (.blatt .feststellung) (.blatt .nichts)))))

def BlattH.kasten : BlattH → Kasten
  | .feststellung => ⟨"h-fest", "Für künftige Folgen\neine Feststellungs-\nklage einbringen,\nbevor die Frist abläuft.\nSonst können sie\nverjähren. Mahnungen\nunterbrechen nichts.", .ende, "NOR12019236", lS `ende⟩
  | .neu => ⟨"h-neu", "Die Frist läuft neu.\nBeweis aufheben\n(Schreiben, Zahlung).\nZahlt eine\nVersicherung »ohne\nAnerkennung«, ändert\ndas nichts.", .ende, "NOR12019245", docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.lauf⟩
  | .meldung => ⟨"h-meld", "Das hemmt nur kurz und\nbegrenzt: die erste\nMeldung bis zur\nschriftlichen\nAblehnung (höchstens\n10 Jahre ab Unfall),\ndie Aufforderung an\nden Staat höchstens 3\nMonate. Nur solange\ndie Frist noch läuft.\nNicht darauf warten:\nrechtzeitig klagen,\nfür Spätfolgen auf\nFeststellung.", .ende, "NOR12019245", lH `klageFolge⟩
  | .klage => ⟨"h-klage", "Die Klage unterbricht\nnur, was Sie\neinklagen, und nur,\nwenn Sie das Verfahren\nohne ungewöhnliche\nUntätigkeit\nfortsetzen. Für\nkünftige Folgen\nFeststellung\nverlangen.", .ende, "NOR12019245", docs `AustrianLawLean.ABGB.Verjaehrung `AustrianLawLean.ABGB.Verjaehrung.klageWirkt⟩
  | .vergleich => ⟨"h-vgl", "Gespräche allein\nverlängern die Frist\nnicht (anders eine\nMediation bei einem\neingetragenen Mediator:\nsie hemmt, solange sie\nrichtig weitergeführt\nwird). Klagen Sie vor\nAblauf.\nBrechen sie ab, sofort\nklagen; liefen sie\nüber das Ende hinaus,\nkann eine sofortige\nKlage noch gehen.\nSpätfolgen mit\nFeststellungsklage\nsichern.", .ende, "NOR12019245", lH `klageFolge⟩
  | .nichts => ⟨"h-nichts", "Mahnungen, Briefe und\nE-Mails unterbrechen\nnichts. Klagen Sie\nrechtzeitig.", .ende, "NOR12019245", lH `klageFolge⟩

def hemmungDiagramm : Diagramm :=
  zeichnen "Was hält die Frist auf?\nUnsicher bei einer Frage? Rechtzeitig klagen." BlattH.kasten hemmungBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Gespräche ändern bei einer Klage vor Fristende nichts; nach dem Ende macht eine angemessen rasche Klage nach Verhandlungen die Einrede unwirksam, sonst greift sie
(§ 1497 ABGB, RS0034501). Der Kasten ‚Vergleich‘ im Bild 3 sagt deshalb: vor Ablauf klagen, sonst sofort. -/
theorem frist_gespraeche_wie_modell (ende klage : Nat) (v a : Bool) :
    auswerten ⟨.nein, .nein, .nein, .nein, .ja⟩ hemmungBaum = .vergleich ∧
    (klage ≤ ende → VerjaehrungHemmung.klageFolge ende klage v a = .rechtzeitig) ∧
    (¬klage ≤ ende → VerjaehrungHemmung.klageFolge ende klage v a =
      if v && a then .verjaehrtEinredeUnwirksam else .verjaehrtEinwandGreift) := by
  refine ⟨rfl, fun h => ?_, fun h => ?_⟩
  · simp [VerjaehrungHemmung.klageFolge, h]
  · simp [VerjaehrungHemmung.klageFolge, h]

/-- **Satz:** Bild 1 über alle Antworten: die Fragen der Reihe nach, sonst die allgemeine Frist. -/
theorem frist_welche_kaesten (m a am p f e r : Wertung) :
    auswerten ⟨m, a, am, p, f, e, r⟩ welcheBaum =
      (if m = .ja then .miete else if m = .offen then .normal else
       if a = .ja then .arbeit else if a = .offen then .normal else
       if am = .ja then .amt else if am = .offen then .normal else
       if p = .ja then .produkt else if p = .offen then .normal else
       if f = .ja then .fahrzeug else if f = .offen then .normal else
       if e = .ja then .eigene else if e = .offen then .normal else
       if r = .ja then .rechnung else .normal) := by
  cases m <;> cases a <;> cases am <;> cases p <;> cases f <;> cases e <;> cases r <;> rfl

/-- **Satz:** Bild 2 über alle Antworten. -/
theorem frist_drei_kaesten (t k h m p : Wertung) :
    auswerten ⟨t, k, h, m, p⟩ dreiBaum =
      (if t = .ja then .straftat else if t = .offen then .offen else
       if k = .nein then .zeit else if k = .offen then .offen else
       if h = .ja then .prozessprueft else if h = .offen then .offen else
       if m = .ja then .meldung else if m = .offen then .offen else
       if p = .ja then .person else if p = .offen then .offen else .verjaehrt) := by
  cases t <;> cases k <;> cases h <;> cases m <;> cases p <;> rfl

/-- **Satz:** Bild 3 über alle Antworten. -/
theorem frist_hemmung_kaesten (s a m g v : Wertung) :
    auswerten ⟨s, a, m, g, v⟩ hemmungBaum =
      (if a = .ja then .neu else if a = .offen then .nichts else
       if m = .ja then .meldung else if m = .offen then .nichts else
       if g = .ja then .klage else if g = .offen then .nichts else
       if v = .ja then .vergleich else if v = .offen then .nichts else
       if s = .ja then .feststellung else .nichts) := by
  cases s <;> cases a <;> cases m <;> cases g <;> cases v <;> rfl

/-- **Satz:** Bild 2: Bei der Straftat nach § 1489 Satz 2 gibt es im Modell keine kurze Frist; der Baum nennt die 30 Jahre. -/
theorem frist_straftat_wie_modell (f : VerjaehrungSchadenersatz.Fall) (h : f.vorsatzstraftat = true) :
    auswerten ⟨.ja, .nein, .nein, .nein, .nein⟩ dreiBaum = .straftat ∧ VerjaehrungSchadenersatz.kurzEnde f = none :=
  ⟨rfl, VerjaehrungSchadenersatz.vorsatzstraftat_ohne_kurze_frist f h⟩

/-- **Satz:** Die Fristen in den Kästen sind die der Modelle (§§ 1111, 1486, 1489 ABGB, § 6 DHG, § 17 EKHG, § 13 PHG). -/
theorem frist_zahlen_wie_modell (r : AustrianLawLean.Grundlagen.Datum) :
    DHG.Fristen.fristMonate = 6 ∧
    BestandGebrauch.fristende1111 .wortlaut r none = AustrianLawLean.Grundlagen.Datum.plusJahre r 1 ∧
    AustrianLawLean.ABGB.Verjaehrung.Frist.schadenersatz.jahre = 3 ∧ AustrianLawLean.ABGB.Verjaehrung.Frist.geschaeftlicheForderung.jahre = 3 ∧
    AustrianLawLean.ABGB.Verjaehrung.Frist.dreissig.jahre = 30 ∧ EKHG.Haftung.verjaehrungJahre = 3 ∧ EKHG.Haftung.hoechstfristJahre = 30 ∧
    PHG.Haftung.erloeschensfristJahre = 10 := by
  exact ⟨rfl, rfl, by decide⟩

/-! ## Pflichtsätze -/

theorem klagefrist_blaetter_erreichbar :
    [(⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ : LageW), ⟨.nein, .ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .nein, .nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .nein, .ja, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · welcheBaum) =
      [.miete, .arbeit, .amt, .produkt, .fahrzeug, .eigene, .rechnung, .normal] ∧
    [(⟨.ja, .nein, .nein, .nein, .nein⟩ : LageD), ⟨.nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .ja, .ja, .nein, .nein⟩, ⟨.nein, .ja, .nein, .ja, .nein⟩,
      ⟨.nein, .ja, .nein, .nein, .ja⟩, ⟨.nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .offen, .nein, .nein, .nein⟩].map (auswerten · dreiBaum) =
      [.straftat, .zeit, .prozessprueft, .meldung, .person, .verjaehrt, .offen] ∧
    [(⟨.ja, .nein, .nein, .nein, .nein⟩ : LageH), ⟨.nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein, .nein⟩].map (auswerten · hemmungBaum) =
      [.feststellung, .neu, .meldung, .klage, .vergleich, .nichts, .nichts] := by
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
