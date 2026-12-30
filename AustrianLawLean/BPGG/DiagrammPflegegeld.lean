import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.BPGG.Einstufung
import AustrianLawLean.BPGG.Entscheidungstraeger
import AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung
import AustrianLawLean.ASGG.Sozialklage67

/-!
# Entscheidungsbaum ‚Welche Pflegegeldstufe?‘

Sechs Bilder: (1) und (2) Stufe nach den Stunden (§ 4 Abs 2 BPGG, `NOR40168007`); (3) Zuschlag (§ 4 Abs 3 bis 6, Kinder-EinstV § 8, EinstV § 1 Abs 6);
(4) Mindeststufe (§ 4a, `NOR40019285`); (5) Antrag (§ 25 BPGG); (6) Bescheid und Erhöhung (§§ 9, 25 BPGG, § 67 ASGG, `NOR40150743`). Das Ruhen im Spital (§ 12) steht auf der Seite.
Stand 30. Dezember 2026. Beträge 2026 und 2027 (§ 5, BGBl. II Nr. 263/2025 und 386/2026) kommen aus `BPGG.Pflegegeld`.

## Rechtsprechung

Die Sätze der Mindeststufe folgen `BPGG.Einstufung` (RS0113004: die Stufen nach dem Sehen erst ab drei Jahren; RS0113680: die höhere Stufe, keine Summe);
dort sind die Rechtssätze zitiert.

Für die Bäume am 30. Dezember 2026 im RIS (Justiz) gelesen, jeweils die Entscheidung im Volltext: 10ObS181/01t (RS0115589: ‚überwiegend‘ auf den Rollstuhl angewiesen heißt
innerhalb und außerhalb der Wohnung; Bild 4), 10ObS121/99p (RS0113004; Bild 4), 10ObS280/00z (RS0114271, Diagnosenliste des § 4a Abs 1; Bild 4). Von RS0109571 (Beaufsichtigung
zählt außerhalb des § 4 EinstV und der Stufe 6 nicht) nur der Rechtssatz; die Seite folgt ihm. Zu anderen Kästen wurde nicht abgefragt.

## Befunde

* **Befund:** Mit Stundenangabe liefern Bild 1 und 2 die Stufe des Modells (`pflegegeld_stufe_wie_modell`).
* **Befund:** Bild 4 liefert die Mindeststufe des Modells (`pflegegeld_mindest_wie_modell`).

## Zweifel

* Ob ‚außergewöhnlicher Pflegeaufwand‘, ‚unkoordinierbar‘, Eigengefährdung, die schwere Verhaltensstörung und das überwiegende Angewiesensein auf den
  Rollstuhl vorliegen, sind Feststellungen der Begutachtung; die Bilder fragen sie ab, entscheiden sie nicht.
* Ob der Zuschlag auch bei schwerer geistiger oder psychischer Behinderung ohne Demenz im Einzelfall greift, hängt an § 4 Abs 6.

## Nicht modelliert

* Kinder-Einstufungsverordnung im Einzelnen, Anrechnung anderer Leistungen (§ 7), Anspruchsübergang bei Heimpflege (§ 13), Landesrecht, Mitwirkung (§ 26).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 4a, 5, 9, 12, 25 BPGG, § 67 ASGG (Entscheidungsbaum Pflegegeld) | `pflegegeld_jedes_blatt`, `pflegegeld_stufe_wie_modell`, `pflegegeld_mindest_wie_modell`, `pflegegeld_zuschlag_wie_modell`, `pflegegeld_vorsicht`

set_option autoImplicit false

namespace AustrianLawLean.BPGG.DiagrammPflegegeld

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.BPGG.Pflegegeld (Stufe stunden betraege2026 betraege2027 betrag)
open AustrianLawLean.BPGG.Einstufung (Mindestbefund)

def nor4 : String := "NOR40168007"
def nor4a : String := "NOR40019285"
def nor67 : String := "NOR40150743"
def nor25 : String := "NOR40205190"
def nor9 : String := "NOR40130107"

def linkStufe : String := docs `AustrianLawLean.BPGG.Pflegegeld `AustrianLawLean.BPGG.Pflegegeld.stufe
def linkZuschlag : String := docs `AustrianLawLean.BPGG.Einstufung `AustrianLawLean.BPGG.Einstufung.zuschlagStunden
def linkMindest : String := docs `AustrianLawLean.BPGG.Einstufung `AustrianLawLean.BPGG.Einstufung.mindestAus
def linkTraeger : String := docs `AustrianLawLean.BPGG.Entscheidungstraeger `AustrianLawLean.BPGG.Entscheidungstraeger.traeger
def linkBeginn : String := docs `AustrianLawLean.BPGG.Pflegegeld `AustrianLawLean.BPGG.Pflegegeld.beginnMonat
def linkJahr : String := docs `AustrianLawLean.BPGG.Entscheidungstraeger `AustrianLawLean.BPGG.Entscheidungstraeger.zurueckzuweisen
def linkKlage : String := docs `AustrianLawLean.ASGG.Sozialklage67 `AustrianLawLean.ASGG.Sozialklage67.klagefrist

/-- Frage, ob feststeht, dass etwas nicht zutrifft: nur eine sicher verneinte Lage führt zum ersten Ast. -/
def sicherNein {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (nein sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja" else "nein oder\nweiß nicht", wert := fun l => if wert l = .nein then 0 else 1, nor, url }
    fun i => if i = 0 then nein else sonst

/-- Frage mit ‚ja, sicher‘ und ‚nein oder weiß nicht‘. -/
def sicherJa {L B : Type} (id text : String) (wert : L → Wertung) (nor url : String) (ja sonst : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja, sicher" else "nein oder\nweiß nicht", wert := fun l => if wert l = .ja then 0 else 1, nor, url }
    fun i => if i = 0 then ja else sonst

/-- Zwei Antworten aus einem sicher bekannten Merkmal. -/
def bekannt {L B : Type} (id text : String) (wert : L → Bool) (nor url : String) (ja nein : Baum L B) : Baum L B :=
  .frage { id, text, zahl := 2, antwort := fun i => if i = 0 then "ja" else "nein", wert := fun l => if wert l then 0 else 1, nor, url }
    fun i => if i = 0 then ja else nein

/-- Cent als Eurobetrag, etwa `1 206,90 €`. -/
def euro (c : Nat) : String :=
  let e := c / 100
  let r := c % 100
  let tausend := if e < 1000 then toString e else toString (e / 1000) ++ " " ++ (let m := toString (e % 1000); String.ofList (List.replicate (3 - m.length) '0') ++ m)
  tausend ++ "," ++ (if r < 10 then "0" else "") ++ toString r ++ " €"

def betragZeilen (s : Stufe) : String :=
  "2026: " ++ euro (betrag betraege2026 s) ++ "\n2027: " ++ euro (betrag betraege2027 s)

/-! ## Erstes Bild: Stufe nach den Stunden -/

structure LageS where
  /-- § 4 Abs 1: voraussichtlich mindestens sechs Monate? -/
  dauert : Wertung := .offen
  /-- Betreuung und Hilfe in Minuten je Monat, mit Zuschlag; `none`: nicht bekannt. -/
  minuten : Option Nat := none
  /-- § 4 Abs 2 Stufe 7: keine zielgerichteten Bewegungen oder gleichzuachtend. -/
  unbeweglich : Wertung := .offen
  /-- § 4 Abs 2 Stufe 6 Z 1 und 2: unkoordinierbar Tag und Nacht oder dauernde Anwesenheit wegen Gefahr. -/
  tagNacht : Wertung := .offen
  /-- § 4 Abs 2 Stufe 5: außergewöhnlicher Pflegeaufwand. -/
  aussergewoehnlich : Wertung := .offen

inductive BlattS where
  | kurz
  | antrag
  | ueber
  | s0
  | s1
  | s2
  | s3
  | s4
  | s5
  | s6
  | s7
  | mind4
  deriving DecidableEq, Repr

def mehrAls (h : Nat) (l : LageS) : Wertung :=
  match l.minuten with
  | some m => Wertung.ofBool (decide (stunden h < m))
  | none => .offen

/-- Bild 1: bis 180 Stunden; darüber geht es in Bild 2 weiter. -/
def stufeBaum : Baum LageS BlattS :=
  sicherNein "dauer" "Steht fest, dass die Hilfe\nweniger als 6 Monate nötig ist?\n(Tod davor zählt nicht.)" LageS.dauert nor4 linkStufe (.blatt .kurz)
    (.fragen3 "h180" "Mehr als 180 Stunden im Monat\n(etwa 6 am Tag, mit Zuschlag)?" (mehrAls 180) nor4 linkStufe (.blatt .ueber)
      (.fragen2 "h160" "Mehr als 160 Stunden?" (mehrAls 160) nor4 linkStufe .antrag (.blatt .s4)
        (.fragen2 "h120" "Mehr als 120 Stunden?" (mehrAls 120) nor4 linkStufe .antrag (.blatt .s3)
          (.fragen2 "h95" "Mehr als 95 Stunden?" (mehrAls 95) nor4 linkStufe .antrag (.blatt .s2)
            (.fragen2 "h65" "Mehr als 65 Stunden?" (mehrAls 65) nor4 linkStufe .antrag (.blatt .s1) (.blatt .s0)))))
      (.blatt .antrag))

/-- Bild 2: mehr als 180 Stunden. -/
def hochBaum : Baum LageS BlattS :=
  .fragen3 "s7" "Kann die Person Arme und Beine\nnicht mehr gezielt bewegen\n(oder ähnlich schwer)?" LageS.unbeweglich nor4 linkStufe (.blatt .s7)
    (.fragen3 "s6" "Braucht sie Tag und Nacht sofort\nHilfe ohne Plan, oder wegen Gefahr\nimmer jemanden bei sich?" LageS.tagNacht nor4 linkStufe (.blatt .s6)
      (.fragen3 "s5" "Außergewöhnlicher Aufwand?\n(jemand immer auf Abruf, Nachschau\nauch nachts, oder über 5 Einsätze,\ndavon einer nachts)" LageS.aussergewoehnlich nor4 linkStufe
        (.blatt .s5) (.blatt .s4) (.blatt .mind4))
      (.blatt .mind4))
    (.blatt .mind4)

/-- Beide Bilder hintereinander. -/
def stufeGesamt (l : LageS) : BlattS :=
  match auswerten l stufeBaum with
  | .ueber => auswerten l hochBaum
  | b => b

def stufeKasten (s : Stufe) (nr : String) : String := "Stufe " ++ nr ++ "\n" ++ betragZeilen s

def BlattS.stufe : BlattS → Option Stufe
  | .s0 => some .keine | .s1 => some .s1 | .s2 => some .s2 | .s3 => some .s3 | .s4 => some .s4
  | .s5 => some .s5 | .s6 => some .s6 | .s7 => some .s7 | _ => none

def BlattS.kasten : BlattS → Kasten
  | .kurz => { id := "s-kurz", text := "Offen: Dann gibt es\nwohl nichts. Nicht\nganz sicher: Antrag.", nor := nor4, url := linkStufe }
  | .antrag => { id := "s-antrag", text := "Offen: Antrag stellen.\nBis zur Begutachtung\naufschreiben, was wann\nwie lange nötig ist.", nor := nor4, url := linkStufe }
  | .ueber => { id := "s-ueber", text := "Weiter mit\nBild 2", art := .zwischen, nor := nor4, url := linkStufe }
  | .s0 => { id := "s-0", text := "Nach den Stunden keine\nStufe. Zuschlag und\nMindeststufe prüfen\n(Bilder 3 und 4).\nUnsicher? Antrag\nstellen.", nor := nor4, url := linkStufe }
  | .s1 => { id := "s-1", text := stufeKasten .s1 "1", nor := nor4, url := linkStufe }
  | .s2 => { id := "s-2", text := stufeKasten .s2 "2", nor := nor4, url := linkStufe }
  | .s3 => { id := "s-3", text := stufeKasten .s3 "3", nor := nor4, url := linkStufe }
  | .s4 => { id := "s-4", text := stufeKasten .s4 "4", nor := nor4, url := linkStufe }
  | .s5 => { id := "s-5", text := stufeKasten .s5 "5", nor := nor4, url := linkStufe }
  | .s6 => { id := "s-6", text := stufeKasten .s6 "6", nor := nor4, url := linkStufe }
  | .s7 => { id := "s-7", text := stufeKasten .s7 "7", nor := nor4, url := linkStufe }
  | .mind4 => { id := "s-m4", text := "Offen: mindestens\nStufe 4. Ob mehr:\nalles schildern,\nauch die Nächte.", nor := nor4, url := linkStufe }

/-! ## Zweites Bild: Zuschlag -/

structure LageZ where
  /-- Alter in vollendeten Jahren. -/
  alter : Nat := 80
  /-- § 4 Abs 4: mindestens zwei schwere, voneinander unabhängige Funktionseinschränkungen. -/
  zwei : Wertung := .offen
  /-- § 4 Abs 5 und 6: schwere geistige oder psychische Behinderung mit schwerer Verhaltensstörung. -/
  stoerung : Wertung := .offen

inductive BlattZ where
  | kind
  | keinKind
  | p45
  | keinErw
  deriving DecidableEq, Repr

def zuschlagBaum : Baum LageZ BlattZ :=
  bekannt "kind" "Ist die Person noch\nkeine 15 Jahre alt?" (fun l => decide (l.alter < 15)) nor4 linkZuschlag
    (sicherJa "zwei" "Mindestens zwei schwere,\nunabhängige Einschränkungen\n(Sinne, Entwicklung,\nVerhalten, Körper)?" LageZ.zwei nor4 linkZuschlag (.blatt .kind) (.blatt .keinKind))
    (sicherJa "stoer" "Demenz oder andere schwere\ngeistige oder psychische\nBehinderung mit schwerer\nVerhaltensstörung?" LageZ.stoerung nor4 linkZuschlag (.blatt .p45) (.blatt .keinErw))

/-- Die Stunden, die das Ergebnis nennt, für das Alter. -/
def BlattZ.stunden (alter : Nat) : BlattZ → Nat
  | .kind => if alter < 7 then 50 else 75
  | .p45 => 45
  | .keinKind => 0
  | .keinErw => 0

def BlattZ.kasten : BlattZ → Kasten
  | .kind => { id := "z-kind", text := "Dazu im Monat: unter\n7 Jahren " ++ toString (Einstufung.zuschlagStunden 6) ++ " Stunden,\nab 7: " ++ toString (Einstufung.zuschlagStunden 7) ++ " Stunden.\nGezählt wird nur der\nMehraufwand gegenüber\ngesunden Kindern.", nor := nor4, url := linkZuschlag }
  | .keinKind => { id := "z-kk", text := "Offen: Zuschlag nur\nbei zwei solchen\nEinschränkungen. Nicht\nsicher: Befunde\nvorlegen.", nor := nor4, url := linkZuschlag }
  | .p45 => { id := "z-45", text := "Dazu " ++ toString (Einstufung.zuschlagStunden 15) ++ " Stunden\nim Monat. Zu den\nanderen Stunden\nzählen (Bild 1).", nor := nor4, url := linkZuschlag }
  | .keinErw => { id := "z-ke", text := "Offen: Zuschlag nur\nbei schwerer Störung.\nUnsicher? Alltag und\nNächte schildern.", nor := nor4, url := linkZuschlag }

/-! ## Drittes Bild: Mindeststufe -/

structure LageM where
  /-- Alter in vollendeten Jahren. -/
  alter : Nat := 80
  /-- § 4a Abs 1: überwiegend auf den Rollstuhl angewiesen, aus den genannten oder gleichartigen Gründen. -/
  rollstuhl : Wertung := .offen
  /-- § 4a Abs 2: Inkontinenz oder Blasen- oder Mastdarmlähmung. -/
  inkontinenz : Wertung := .offen
  /-- § 4a Abs 3: deutlicher Ausfall der Arme und Hände. -/
  arme : Wertung := .offen
  /-- § 4a Abs 5 und 6: blind und praktisch ohne Verständigung durch Hören. -/
  taubblind : Wertung := .offen
  /-- § 4a Abs 5: blind. -/
  blind : Wertung := .offen
  /-- § 4a Abs 4: hochgradig sehbehindert. -/
  sehbehindert : Wertung := .offen

inductive BlattM where
  | m5
  | m4
  | m3
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 4a Abs 1: Rollstuhl erst ab 14. -/
def abVierzehn (w : LageM → Wertung) (l : LageM) : Wertung := if 14 ≤ l.alter then w l else .nein

/-- RS0113004: die Stufen nach dem Sehen erst ab drei Jahren. -/
def abDrei (w : LageM → Wertung) (l : LageM) : Wertung := if 3 ≤ l.alter then w l else .nein

/-- Rollstuhl mit Ausfall der Arme (Stufe 5). -/
def mitArmen (l : LageM) : Wertung := Wertung.und (abVierzehn LageM.rollstuhl l) l.arme

/-- Rollstuhl mit Inkontinenz oder blind (Stufe 4). -/
def stufe4Frage (l : LageM) : Wertung := Wertung.oder (Wertung.und (abVierzehn LageM.rollstuhl l) l.inkontinenz) (abDrei LageM.blind l)

/-- Rollstuhl oder hochgradig sehbehindert (Stufe 3). -/
def stufe3Frage (l : LageM) : Wertung := Wertung.oder (abVierzehn LageM.rollstuhl l) (abDrei LageM.sehbehindert l)

def mindestBaum : Baum LageM BlattM :=
  .fragen3 "taub" "Blind und so stark hörbehindert,\ndass Verständigung durch Hören\nnicht geht (ab 3 Jahren)?" (abDrei LageM.taubblind) nor4a linkMindest (.blatt .m5)
    (.fragen2 "arme" "Ab 14 überwiegend (auch in der\nWohnung) auf den Rollstuhl angewiesen\n(Querschnitt, beide Beine amputiert,\nMS, erbliche Muskeldystrophie oder\nCerebralparese) und Arme deutlich eingeschränkt?" mitArmen nor4a linkMindest .offen (.blatt .m5)
      (.fragen2 "inko" "Rollstuhl wie oben mit Harn- oder\nStuhlinkontinenz, oder laut\nAugenarzt blind (ab 3 Jahren)?" stufe4Frage nor4a linkMindest .offen (.blatt .m4)
        (.fragen2 "roll" "Rollstuhl wie oben, oder\nlaut Augenarzt hochgradig\nsehbehindert (ab 3 Jahren)?" stufe3Frage nor4a linkMindest .offen (.blatt .m3) (.blatt .keine))))
    (.blatt .offen)

def BlattM.nummer : BlattM → Option Nat
  | .m5 => some 5 | .m4 => some 4 | .m3 => some 3 | .keine => some 0 | .offen => none

def mindestKasten (nr : String) (s : Stufe) : String :=
  "Mindestens Stufe " ++ nr ++ "\n" ++ betragZeilen s ++ "\nMehr Stunden können\nhöher führen."

def BlattM.kasten : BlattM → Kasten
  | .m5 => { id := "m-5", text := mindestKasten "5" .s5, nor := nor4a, url := linkMindest }
  | .m4 => { id := "m-4", text := mindestKasten "4" .s4, nor := nor4a, url := linkMindest }
  | .m3 => { id := "m-3", text := mindestKasten "3" .s3, nor := nor4a, url := linkMindest }
  | .keine => { id := "m-0", text := "Keine Mindeststufe.\nEs zählen die Stunden (Bild 1).", nor := nor4a, url := linkMindest }
  | .offen => { id := "m-off", text := "Offen: Befunde (Augenarzt, Neurologie)\nmitbringen und alles schildern. Antrag\nstellen; die Stunden zählen zusätzlich.", nor := nor4a, url := linkMindest }

/-! ## Fünftes und sechstes Bild: Antrag, Erhöhung, Bescheid -/

structure LageA where
  /-- Bezieht die Person eine Pension oder Rente? -/
  pension : Wertung := .offen
  /-- § 3a: gewöhnlicher Aufenthalt im Inland, Österreicher oder gleichgestellt, kein Ausschlussgrund. -/
  inland : Wertung := .offen
  /-- Liegt ein Bescheid vor, mit dem man nicht einverstanden ist? -/
  bescheid : Wertung := .offen
  /-- § 25 Abs 4: seit der Rechtskraft der letzten Entscheidung mehr als ein Jahr vorbei? -/
  jahr : Wertung := .offen
  /-- § 67 Abs 2 ASGG: seit der Zustellung des Bescheids mehr als drei Monate vorbei? -/
  spaet : Wertung := .offen
  /-- § 9 Abs 2: befristet zuerkannt? -/
  befristet : Wertung := .offen

inductive BlattA where
  | antragPension
  | antragInland
  | antragOffen
  | erhoehung
  | sperre
  | klage
  | klageSpaet
  | befristet
  deriving DecidableEq, Repr

def antragBaum : Baum LageA BlattA :=
  sicherJa "pension" "Bezieht die Person eine\nPension oder Rente\n(auch als Beamtin)?" LageA.pension nor25 linkTraeger (.blatt .antragPension)
    (sicherJa "inland" "Lebt sie in Österreich und\nist Österreicherin, Österreicher\noder gleichgestellt (z. B. EU)?" LageA.inland nor25 linkTraeger (.blatt .antragInland) (.blatt .antragOffen))

def bescheidBaum : Baum LageA BlattA :=
  sicherJa "bescheid" "Gibt es einen Bescheid,\nmit dem Sie nicht\neinverstanden sind?" LageA.bescheid nor67 linkKlage
    (sicherJa "spaet" "Sind seit der Zustellung\nschon mehr als drei\nMonate vorbei?" LageA.spaet nor67 linkKlage (.blatt .klageSpaet) (.blatt .klage))
    (sicherJa "frist" "Ist das Pflegegeld befristet\n(der Bescheid nennt ein Ende)?" LageA.befristet nor9 linkBeginn (.blatt .befristet)
      (sicherJa "jahr" "Braucht die Person jetzt\nmehr Hilfe, und ist die letzte\nEntscheidung schon über ein\nJahr rechtskräftig?" LageA.jahr nor25 linkJahr (.blatt .erhoehung) (.blatt .sperre)))

def BlattA.kasten : BlattA → Kasten
  | .antragPension => { id := "a-pens", text := "Antrag bei der Stelle,\ndie die Pension zahlt.\nGeld ab dem Monat\nnach dem Antrag.\nAngehörige dürfen ihn\nstellen, wenn kein\nZweifel besteht.", nor := nor25, url := linkTraeger }
  | .antragInland => { id := "a-inl", text := "Antrag bei der\nPensionsversicherung.\nGeld ab dem Monat\nnach dem Antrag.\nAuch bei Gemeinde\noder Kasse zählt er.", nor := nor25, url := linkTraeger }
  | .antragOffen => { id := "a-off", text := "Offen: Trotzdem\nbeantragen, etwa bei\nder Pensionsversicherung.\nOhne Antrag gibt\nes kein Geld.", nor := nor25, url := linkTraeger }
  | .erhoehung => { id := "a-erh", text := "Erhöhung beantragen.\nMehr Geld ab dem\nMonat nach dem Antrag.", nor := nor9, url := linkBeginn }
  | .sperre => { id := "a-sperr", text := "Offen: Im ersten Jahr\nwird ohne wesentliche\nÄnderung zurückgewiesen.\nMit Arztbericht\nsofort beantragen.", nor := nor25, url := linkJahr }
  | .klage => { id := "a-klage", text := "Klage beim Arbeits- und\nSozialgericht, binnen drei\nMonaten ab Zustellung.\nPost am letzten Tag\ngenügt. Sofort bei AK\noder Verband fragen;\ndie Frist läuft weiter.\nZuerkanntes wird\nweitergezahlt.", nor := nor67, url := linkKlage }
  | .klageSpaet => { id := "a-spaet", text := "Offen: Für die Klage\nmeist zu spät. Belehrung\nfalsch? Sofort bei AK\noder Verband fragen.\nBei mehr Bedarf:\nErhöhung mit Befund.", nor := nor67, url := linkKlage }
  | .befristet => { id := "a-bef", text := "Befristet: Vor Ablauf,\nspätestens binnen drei\nMonaten danach neu\nbeantragen. Später geht\nauch, kostet aber Monate.\nBraucht sie schon mehr\nHilfe: Erhöhung beantragen.", nor := nor9, url := linkBeginn }

def stufeDiagramm : Diagramm := zeichnen "Pflegegeld: Welche Stufe nach den Stunden?\nNicht sicher? Antrag stellen." BlattS.kasten stufeBaum
def zuschlagDiagramm : Diagramm := zeichnen "Pflegegeld: Kommt ein Zuschlag dazu?" BlattZ.kasten zuschlagBaum
def mindestDiagramm : Diagramm := zeichnen "Pflegegeld: Gibt es eine Mindeststufe?\nNicht sicher? Antrag stellen und alles schildern." BlattM.kasten mindestBaum
def hochDiagramm : Diagramm := zeichnen "Pflegegeld: Mehr als 180 Stunden im Monat" BlattS.kasten hochBaum
def antragDiagramm : Diagramm := zeichnen "Pflegegeld: Wo beantragen?" BlattA.kasten antragBaum
def bescheidDiagramm : Diagramm := zeichnen "Pflegegeld schon entschieden: anfechten oder erhöhen" BlattA.kasten bescheidBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Lage zu den Merkmalen der Begutachtung. -/
def lageStufe (m : Nat) (unbeweglich tagNacht aussergewoehnlich : Bool) : LageS :=
  { dauert := .ja, minuten := some m, unbeweglich := .ofBool unbeweglich, tagNacht := .ofBool tagNacht, aussergewoehnlich := .ofBool aussergewoehnlich }

/-- **Satz:** Bei bekannten Stunden und Merkmalen enden Bild 1 und 2 bei genau der Stufe, die `Pflegegeld.stufe` rechnet (mit Zuschlag in den Stunden). Die Frage zur
Stufe 6 fasst beide Ziffern zusammen. -/
theorem pflegegeld_stufe_wie_modell (m : Nat) (u k d a : Bool) :
    (stufeGesamt (lageStufe m u (k || d) a)).stufe =
      some (Pflegegeld.stufe { minutenMonat := m, bewegungsunfaehig := u, unkoordinierbar := k, dauerndeAnwesenheit := d, ausserordentlicherAufwand := a }) := by
  have l65 : m ≤ 3900 ↔ ¬ 65 * 60 < m := by omega
  have l95 : m ≤ 5700 ↔ ¬ 95 * 60 < m := by omega
  have l120 : m ≤ 7200 ↔ ¬ 120 * 60 < m := by omega
  have l160 : m ≤ 9600 ↔ ¬ 160 * 60 < m := by omega
  unfold Pflegegeld.stufe Pflegegeld.stufenNr Pflegegeld.nrNachStunden Pflegegeld.ueber180
  by_cases h65 : 65 * 60 < m <;> by_cases h95 : 95 * 60 < m <;> by_cases h120 : 120 * 60 < m <;> by_cases h160 : 160 * 60 < m <;>
    by_cases h180 : 180 * 60 < m <;>
    first
      | (exfalso; omega)
      | (cases u <;> cases k <;> cases d <;> cases a <;>
          simp [stufeGesamt, stufeBaum, sicherNein, hochBaum, Baum.fragen3, Baum.fragen2, Frage.dreifach, Frage.janein, drei, stelle, auswerten, mehrAls, stunden, h65, h95, h120, h160, h180,
            Wertung.ofBool, lageStufe, BlattS.stufe, l65, l95, l120, l160] <;>
          (repeat' split) <;> first | rfl | (exfalso; omega))

/-- **Satz:** ‚Keine Stufe‘ und eine Stufe kommen nie ohne bekannte Stunden; ohne Stunden führt Bild 1 zum Antrag. -/
theorem pflegegeld_vorsicht (l : LageS) (h : l.minuten = none) :
    stufeGesamt l = .antrag ∨ stufeGesamt l = .kurz := by
  obtain ⟨d, m, u, t, a⟩ := l
  subst h
  cases d <;> first
    | exact Or.inl rfl
    | exact Or.inr rfl

/-- **Satz:** Bild 3 nennt die Stunden des Zuschlags wie `zuschlagGreift` und `zuschlagStunden`: für jedes Alter, wenn die Voraussetzung feststeht. -/
theorem pflegegeld_zuschlag_wie_modell (alter : Nat) (zwei stoerung : Bool) :
    (auswerten { alter, zwei := .ofBool zwei, stoerung := .ofBool stoerung } zuschlagBaum).stunden alter =
      if (if alter < 15 then zwei else stoerung) then Einstufung.zuschlagStunden alter else 0 := by
  by_cases h15 : alter < 15
  · cases zwei <;> simp [zuschlagBaum, bekannt, sicherJa, auswerten, Wertung.ofBool, h15, BlattZ.stunden, Einstufung.zuschlagStunden]
  · have h7 : ¬ alter < 7 := by omega
    cases stoerung <;> simp [zuschlagBaum, bekannt, sicherJa, auswerten, Wertung.ofBool, h15, h7, BlattZ.stunden, Einstufung.zuschlagStunden]

/-- Die Antworten in Bild 4 zu einem Befund des Modells. -/
def lageMindest (alter : Nat) (b : Mindestbefund) (r u : Bool) : LageM :=
  { alter, rollstuhl := .ofBool r, inkontinenz := .ofBool b.inkontinenz, arme := .ofBool u,
    taubblind := .ofBool (Einstufung.blind b.visus b.gesichtsfeld && b.taub), blind := .ofBool (Einstufung.blind b.visus b.gesichtsfeld),
    sehbehindert := .ofBool (Einstufung.sehbehindert b.visus b.gesichtsfeld) }

/-- Die Antworten in Bild 4 aus Wahrheitswerten, mit dem Alter als Stellvertreter der beiden Grenzen (nur für den Beweis). -/
def probe (ab3 ab14 blind taub seh r u ink : Bool) : LageM :=
  { alter := if ab14 then 20 else if ab3 then 5 else 1, rollstuhl := .ofBool r, inkontinenz := .ofBool ink, arme := .ofBool u,
    taubblind := .ofBool (blind && taub), blind := .ofBool blind, sehbehindert := .ofBool seh }

/-- **Satz:** Bild 4 liefert die Mindeststufe des Modells (`mindestAus`, mit RS0113004), für jedes Alter und jeden Befund. -/
theorem pflegegeld_mindest_wie_modell (alter : Nat) (b : Mindestbefund) (r u : Bool) :
    (auswerten (lageMindest alter b r u) mindestBaum).nummer = some (Einstufung.mindestAus alter b r u) := by
  have key : ∀ (ab3 ab14 bl taub seh r u ink : Bool),
      (auswerten (probe ab3 ab14 bl taub seh r u ink) mindestBaum).nummer =
        some (max (if ab14 && r then (if u then 5 else if ink then 4 else 3) else 0)
          (if ab3 || ab14 then (if bl && taub then 5 else if bl then 4 else if seh then 3 else 0) else 0)) := by decide
  have gleich : auswerten (lageMindest alter b r u) mindestBaum =
      auswerten ({ (lageMindest alter b r u) with alter := if decide (14 ≤ alter) then 20 else if decide (3 ≤ alter) then 5 else 1 }) mindestBaum := by
    unfold lageMindest
    generalize Einstufung.blind b.visus b.gesichtsfeld = bl
    generalize Einstufung.sehbehindert b.visus b.gesichtsfeld = sh
    generalize b.taub = t
    generalize b.inkontinenz = ink
    by_cases h14 : 14 ≤ alter
    · have h3 : 3 ≤ alter := by omega
      cases bl <;> cases sh <;> cases t <;> cases ink <;> cases r <;> cases u <;>
        simp [mindestBaum, Baum.fragen2, Baum.fragen3, Frage.dreifach, Frage.janein, drei, stelle, auswerten, abDrei, abVierzehn, mitArmen, stufe4Frage, stufe3Frage, Wertung.ofBool, Wertung.und, Wertung.oder, h14, h3]
    · by_cases h3 : 3 ≤ alter
      · cases bl <;> cases sh <;> cases t <;> cases ink <;> cases r <;> cases u <;>
          simp [mindestBaum, Baum.fragen2, Baum.fragen3, Frage.dreifach, Frage.janein, drei, stelle, auswerten, abDrei, abVierzehn, mitArmen, stufe4Frage, stufe3Frage, Wertung.ofBool, Wertung.und, Wertung.oder, h14, h3]
      · cases bl <;> cases sh <;> cases t <;> cases ink <;> cases r <;> cases u <;>
          simp [mindestBaum, Baum.fragen2, Baum.fragen3, Frage.dreifach, Frage.janein, drei, stelle, auswerten, abDrei, abVierzehn, mitArmen, stufe4Frage, stufe3Frage, Wertung.ofBool, Wertung.und, Wertung.oder, h14, h3]
  have p : ({ (lageMindest alter b r u) with alter := if decide (14 ≤ alter) then 20 else if decide (3 ≤ alter) then 5 else 1 } : LageM) =
      probe (decide (3 ≤ alter)) (decide (14 ≤ alter)) (Einstufung.blind b.visus b.gesichtsfeld) b.taub (Einstufung.sehbehindert b.visus b.gesichtsfeld) r u b.inkontinenz := rfl
  rw [gleich, p, key]
  simp only [Einstufung.mindestAus, Einstufung.rollstuhlNr, Einstufung.sehNrAb3, Einstufung.sehNr]
  by_cases h14 : 14 ≤ alter
  · have h3 : 3 ≤ alter := by omega
    simp [h14, h3]
  · by_cases h3 : 3 ≤ alter <;> simp [h14, h3]

/-- **Satz:** Die Fristen und Zeitpunkte in Bild 5 und 6 sowie auf der Seite stehen im Modell: drei Monate Klagefrist für Pflegegeld, Beginn im Folgemonat (auch nach Ablauf einer Befristung), Erhöhung im Folgemonat,
ein Jahr Sperre (am Jahrestag noch nicht um), Ruhen ab dem Tag nach der Aufnahme. -/
theorem pflegegeld_fristen_wie_modell :
    ASGG.Sozialklage67.klagefrist .pflegegeld = .monate 3 ∧ Pflegegeld.beginnMonat 5 = 6 ∧ Pflegegeld.wirksamAb true 5 = 6 ∧
    Entscheidungstraeger.zurueckzuweisen ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ .nein = .ja ∧ Entscheidungstraeger.zurueckzuweisen ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ .nein = .nein ∧
    AnrechnungRuhenRueckforderung.ruhtStationaer ⟨10, none, true⟩ 10 = .nein ∧ AnrechnungRuhenRueckforderung.ruhtStationaer ⟨10, none, true⟩ 11 = .ja := by
  decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem pflegegeld_jedes_blatt :
    (∀ b : BlattS, b ∈ stufeBaum.blaetter ++ hochBaum.blaetter) ∧ (∀ b : BlattZ, b ∈ zuschlagBaum.blaetter) ∧ (∀ b : BlattM, b ∈ mindestBaum.blaetter) ∧
    (∀ b : BlattA, b ∈ antragBaum.blaetter ++ bescheidBaum.blaetter) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro b <;> cases b <;> decide +kernel

theorem pflegegeld_anfang :
    stufeDiagramm.knoten.head?.map (·.id) = some "dauer" ∧ hochDiagramm.knoten.head?.map (·.id) = some "s7" ∧
    zuschlagDiagramm.knoten.head?.map (·.id) = some "kind" ∧ mindestDiagramm.knoten.head?.map (·.id) = some "taub" ∧
    antragDiagramm.knoten.head?.map (·.id) = some "pension" ∧ bescheidDiagramm.knoten.head?.map (·.id) = some "bescheid" := by
  decide +kernel

theorem pflegegeld_offen_sichtbar :
    offeneGezeichnet BlattS.kasten [stufeBaum, hochBaum] = true ∧ offeneGezeichnet BlattM.kasten [mindestBaum] = true ∧
    offeneGezeichnet BlattA.kasten [antragBaum, bescheidBaum] = true := by
  decide +kernel

theorem pflegegeld_verlinkt : alleKnotenVerlinkt stufeDiagramm = true ∧ alleKnotenVerlinkt hochDiagramm = true ∧
    alleKnotenVerlinkt zuschlagDiagramm = true ∧ alleKnotenVerlinkt mindestDiagramm = true ∧ alleKnotenVerlinkt antragDiagramm = true ∧
    alleKnotenVerlinkt bescheidDiagramm = true := by
  decide +kernel

theorem pflegegeld_wohlgeformt : stufeDiagramm.Wohlgeformt ∧ hochDiagramm.Wohlgeformt ∧ zuschlagDiagramm.Wohlgeformt ∧ mindestDiagramm.Wohlgeformt ∧
    antragDiagramm.Wohlgeformt ∧ bescheidDiagramm.Wohlgeformt := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.BPGG.DiagrammPflegegeld
