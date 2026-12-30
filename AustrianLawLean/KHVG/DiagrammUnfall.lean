import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.KHVG.Direktanspruch
import AustrianLawLean.KHVG.Obliegenheit
import AustrianLawLean.VOEG.Sachschaden
import AustrianLawLean.VersVG.Verjaehrung

/-!
# Entscheidungsbaum ‚Unfall: direkt gegen die Haftpflichtversicherung, und wann zahlt meine nicht?‘

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0. KHVG 1994 (Gesetzesnummer `10012323`): § 5 (`NOR12154630`), § 7
(`NOR40030063`), § 26 (`NOR12154650`), § 27 (`NOR12154651`), § 29 (`NOR12154653`); VOEG: § 4 (`NOR40256436`), § 10 (`NOR40088436`); VersVG § 11
(`NOR12037662`), § 12 (`NOR40138454`).

Vier Bilder: (1) Direkt gegen die Versicherung des anderen. (2) Keine Versicherung oder Fahrerflucht (Fachverband). (3) Rückgriff der eigenen
Versicherung. (4) Die eigene Versicherung zahlt nicht.

## Rechtsprechung

Keine eigene Abfrage für diese Seite; siehe `KHVG.Direktanspruch`, `KHVG.Obliegenheit` und `VOEG.Sachschaden`.

## Befunde

* **Befund:** Auch wenn der Versicherer gegenüber dem eigenen Kunden nicht zahlen muss, zahlt er dem Geschädigten (`unfall_direkt_wie_modell`).
* **Befund:** Bei Fahrerflucht gibt es Sachschäden nur bei Tod oder schwerer Körperverletzung (`unfall_fachverband_wie_modell`).
* **Befund:** Der Rückgriff ist mit 11 000 Euro je Verletzung und 22 000 Euro je Unfall begrenzt (`unfall_regress_wie_modell`).
* **Befund:** Die Jahresfrist des § 12 Abs 3 VersVG gilt bei Ablehnungen nach dem 31. Mai 2027 nicht mehr (`unfall_jahresfrist_wie_modell`).

## Zweifel

Ob eine Obliegenheit verletzt wurde, ob die Verzögerung der Erhebungen verschuldet war und ob die Jahresfrist für schon laufende Ablehnungen nach der
Aufhebung noch gilt, bleiben offen.

## Nicht modelliert

Ausländische Fahrzeuge im Einzelnen, Verkehrsunfälle im Ausland über § 8 VOEG, Kasko, Rechtsschutz, Zahlungsverzug der Prämie.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Unfall und Versicherung als Entscheidungsbaum (§§ 5, 7, 26, 27, 29 KHVG, §§ 4, 10 VOEG, §§ 11, 12 VersVG) | `unfall_direkt_wie_modell`, `unfall_fachverband_wie_modell`, `unfall_regress_wie_modell`, `unfall_jahresfrist_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.KHVG.DiagrammUnfall

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def lD (n : Lean.Name) : String := docs `AustrianLawLean.KHVG.Direktanspruch (`AustrianLawLean.KHVG.Direktanspruch ++ n)
def lO (n : Lean.Name) : String := docs `AustrianLawLean.KHVG.Obliegenheit (`AustrianLawLean.KHVG.Obliegenheit ++ n)
def lF (n : Lean.Name) : String := docs `AustrianLawLean.VOEG.Sachschaden (`AustrianLawLean.VOEG.Sachschaden ++ n)
def lV (n : Lean.Name) : String := docs `AustrianLawLean.VersVG.Verjaehrung (`AustrianLawLean.VersVG.Verjaehrung ++ n)

/-! ## Bild 1: Direkt gegen die Versicherung -/

structure LageD where
  ermittelt : Wertung
  versichert : Wertung
  bekannt : Wertung
  gemeldet : Wertung

inductive BlattD where
  | fachverband
  | suchen
  | melden
  | direkt
  deriving DecidableEq, Repr

def direktBaum : Baum LageD BlattD :=
  .fragen2 "erm" "Kennen Sie das\nandere Fahrzeug oder\nseinen Halter?" LageD.ermittelt "NOR40256436" (lF `sachersatzCent) .suchen
    (.fragen2 "vers" "Hatte das Fahrzeug\neine\nHaftpflichtversicherung?" LageD.versichert "NOR40256436" (lF `sachersatzCent) .suchen
      (.fragen2 "bekannt" "Wissen Sie, welche\nVersicherung es ist?" LageD.bekannt "NOR12154653" (lD `anspruch) .suchen
        (.fragen2 "gemeldet" "Haben Sie ihr den\nUnfall binnen 4\nWochen schriftlich\ngemeldet, seit Sie\ndie Versicherung\nkannten (oder kennen\nmussten)?" LageD.gemeldet "NOR12154653" (lD `anspruch) .melden
          (.blatt .direkt) (.blatt .melden))
        (.blatt .suchen))
      (.blatt .fachverband))
    (.blatt .fachverband)

def BlattD.kasten : BlattD → Kasten
  | .fachverband => ⟨"d-fv", "Dann zahlt unter\nUmständen der\nFachverband der\nVersicherer: Bild 2.", .ende, "NOR40256436", lF `sachersatzCent⟩
  | .suchen => ⟨"d-suchen", "Fragen Sie Polizei\noder Halter. Melden\nSie sich dann sofort\n(4 Wochen). Bei\nausländischem\nKennzeichen hilft\nder\nVersicherungsverband.", .ende, "NOR12154653", lD `anspruch⟩
  | .melden => ⟨"d-melden", "Jetzt schriftlich\nmelden. Sonst haftet\nder Versicherer nur\nso weit, wie er bei\nrechtzeitiger\nMeldung hätte zahlen\nmüssen.", .ende, "NOR12154653", lD `anspruch⟩
  | .direkt => ⟨"d-direkt", "Sie können direkt\nvon der Versicherung\nverlangen und sie\nklagen, auch\nzusammen mit Lenker\nund Halter. Ihre\nMeldung hemmt die\nVerjährung bis zur\nschriftlichen\nAblehnung. Höchstens\n10 Jahre ab Unfall.", .ende, "NOR12154650", lD `anspruch⟩

def direktDiagramm : Diagramm :=
  zeichnen "Unfall: Kann ich direkt gegen die Versicherung des anderen vorgehen?\nDie Pflichten am Unfallort (Hilfe, Polizei, Daten) gelten daneben." BlattD.kasten direktBaum

/-! ## Bild 2: Fachverband -/

structure LageF where
  inland : Wertung
  fluch : Wertung
  schwer : Wertung
  ohneVertrag : Wertung
  unbefugt : Wertung

inductive BlattF where
  | ausland
  | fluchtSach
  | fluchtOhneSach
  | ohneVertrag
  | unbefugt
  | versicherung
  | offen
  deriving DecidableEq, Repr

def fachverbandBaum : Baum LageF BlattF :=
  .fragen2 "inl" "War der Unfall in\nÖsterreich?" LageF.inland "NOR40256436" (lF `sachersatzCent) .offen
    (.fragen2 "flucht" "Konnte der\nVerantwortliche\nnicht ermittelt\nwerden (z. B.\nFahrerflucht)?" LageF.fluch "NOR40256436" (lF `sachersatzCent) .offen
      (.fragen3 "schwer" "Wurde jemand getötet\noder schwer\nverletzt?" LageF.schwer "NOR40256436" (lF `sachersatzCent)
        (.blatt .fluchtSach) (.blatt .fluchtOhneSach) (.blatt .offen))
      (.fragen2 "ohne" "Hatte das Fahrzeug\nkeine Versicherung\n(oder waren die\nKennzeichen\nhinterlegt)?" LageF.ohneVertrag "NOR40256436" (lF `sachersatzCent) .offen
        (.blatt .ohneVertrag)
        (.fragen2 "unbef" "Fuhr es gegen den\nWillen des Halters\n(der nicht haftet),\noder hat jemand\nabsichtlich\ngeschädigt?" LageF.unbefugt "NOR40256436" (lF `sachersatzCent) .offen
          (.blatt .unbefugt) (.blatt .versicherung))))
    (.blatt .ausland)

def BlattF.kasten : BlattF → Kasten
  | .ausland => ⟨"f-ausland", "Wohnen Sie in\nÖsterreich und\nantwortet der\nVersicherer nicht\nbinnen 3 Monaten\nbegründet, hilft die\nEntschädigungsstelle.\nBeraten.", .ende, "NOR40256436", lF `sachersatzCent⟩
  | .fluchtSach => ⟨"f-sach", "Der Fachverband\nzahlt den\nPersonenschaden,\nSachschäden nur über\n220 €.\nPersonenschäden\nsofort der Polizei\nmelden.", .ende, "NOR40256436", lF `selbstbehaltCent⟩
  | .fluchtOhneSach => ⟨"f-nosach", "Der Fachverband\nzahlt den\nPersonenschaden,\nSachschäden hier\nnicht.\nPersonenschäden\nsofort der Polizei\nmelden.", .ende, "NOR40256436", lF `sachersatzCent⟩
  | .ohneVertrag => ⟨"f-ohne", "Der Fachverband\nzahlt wie eine\nVersicherung. Nicht,\nwenn Sie mitfuhren\nund das wussten.\nPolizei melden.", .ende, "NOR40256436", lF `sachersatzCent⟩
  | .unbefugt => ⟨"f-unbef", "Der Fachverband\nzahlt. Sachschäden\nnur über 220 €.\nPolizei melden und\nberaten.", .ende, "NOR40256436", lF `selbstbehaltCent⟩
  | .versicherung => ⟨"f-vers", "Dann ist meist die\nVersicherung des\nFahrzeugs zuständig\n(Bild 1). Bestreitet\nsie, beraten.", .ende, "NOR40256436", lF `sachersatzCent⟩
  | .offen => ⟨"f-offen", "Offen:\nPersonenschaden\nsofort der Polizei\nmelden, Beweise und\nArztbericht sichern\nund beraten.", .ende, "NOR40256436", lF `sachersatzCent⟩

def fachverbandDiagramm : Diagramm :=
  zeichnen "Keine Versicherung oder Fahrerflucht: Wer zahlt?\nUnsicher bei einer Frage? Polizei melden und beraten." BlattF.kasten fachverbandBaum

/-! ## Bild 3: Rückgriff der eigenen Versicherung -/

structure LageR where
  absicht : Wertung
  praemie : Wertung
  alkohol : Wertung
  vorteil : Wertung

inductive BlattR where
  | absicht
  | praemie
  | alkohol
  | mehr
  | grenze
  | offen
  deriving DecidableEq, Repr

def regressBaum : Baum LageR BlattR :=
  .fragen2 "absicht" "Haben Sie den\nSchaden absichtlich\nverursacht?" LageR.absicht "NOR40030063" (lO `regressGegen) .offen
    (.blatt .absicht)
    (.fragen2 "praemie" "Wirft sie Ihnen nur\nvor, dass Sie die\nPrämie nicht bezahlt\nhaben?" LageR.praemie "NOR40030063" (lO `gedeckelt) .offen
      (.blatt .praemie)
      (.fragen2 "alk" "Wirft sie Ihnen\nAlkohol oder Drogen\nvor, ohne dass eine\nrechtskräftige\nEntscheidung das\nfeststellt?" LageR.alkohol "NOR12154630" (lO `alkoholVerletzt) .offen
        (.blatt .alkohol)
        (.fragen3 "vorteil" "Wollten Sie sich\noder andere\nbereichern, oder\nhaben Sie selbst\nanerkannt oder den\nProzess geführt?" LageR.vorteil "NOR40030063" (lO `rahmen)
          (.blatt .mehr) (.blatt .grenze) (.blatt .offen))))

def BlattR.kasten : BlattR → Kasten
  | .absicht => ⟨"r-absicht", "Dafür zahlt Ihre\nVersicherung nicht.\nDas Opfer kann den\nFachverband fragen.\nSofort anwaltliche\nHilfe.", .ende, "NOR40030063", lO `regressGegen⟩
  | .praemie => ⟨"r-praemie", "Offen: Hier gilt die\nGrenze von 11 000 €\nnicht. Mahnschreiben\nund Fristen der\nVersicherung prüfen\nlassen.", .ende, "NOR40030063", lO `gedeckelt⟩
  | .alkohol => ⟨"r-alk", "Ohne rechtskräftige\nFeststellung liegt\ndiese Verletzung\nnicht vor.\nSchriftlich\nbestreiten.", .ende, "NOR12154630", lO `alkoholVerletzt⟩
  | .mehr => ⟨"r-mehr", "Offen: Die Grenze\nkann höher sein,\netwa um den Vorteil\noder den Nachteil.\nPrüfen lassen.", .ende, "NOR40030063", lO `rahmen⟩
  | .grenze => ⟨"r-grenze", "Zurück verlangen\nkann sie höchstens\n11 000 € je\nVerletzung, 22 000 €\nje Unfall. Nichts\nvoreilig anerkennen.", .ende, "NOR40030063", lO `gedeckelt⟩
  | .offen => ⟨"r-offen", "Offen: Fragen Sie\ndie Versicherung\nschriftlich nach dem\nGrund und lassen Sie\nihn prüfen.", .ende, "NOR40030063", lO `gedeckelt⟩

def regressDiagramm : Diagramm :=
  zeichnen "Die eigene Haftpflicht will Geld zurück.\nUnsicher bei einer Frage? Nichts anerkennen und beraten." BlattR.kasten regressBaum

/-! ## Bild 4: Die eigene Versicherung zahlt nicht -/

structure LageZ where
  abgelehnt : Wertung
  spaet : Wertung
  zweiMonate : Wertung

inductive BlattZ where
  | jahr
  | aufgehoben
  | gruende
  | warten
  | offen
  deriving DecidableEq, Repr

def zahlungBaum : Baum LageZ BlattZ :=
  .fragen3 "abg" "Hat die Versicherung\nschriftlich\nabgelehnt, mit\nGründen und dem\nHinweis, dass Sie\nbinnen 1 Jahr klagen\nmüssen?" LageZ.abgelehnt "NOR40138454" (lV `klageZuSpaet)
    (.fragen2 "spaet" "Endet dieses Jahr\nerst nach dem 31.\nMai 2027?" LageZ.spaet "NOR40138454" (lV `nochAnwendbar) .jahr
      (.blatt .aufgehoben) (.blatt .jahr))
    (.fragen2 "monate" "Haben Sie vor mehr\nals 2 Monaten Geld\nverlangt und noch\nkeine Entscheidung?" LageZ.zweiMonate "NOR12037662" (lV `verjaehrt) .offen
      (.blatt .gruende) (.blatt .warten))
    (.blatt .offen)

def BlattZ.kasten : BlattZ → Kasten
  | .jahr => ⟨"z-jahr", "Klagen Sie binnen 1\nJahr, sonst muss die\nVersicherung nicht\nzahlen. Während\nVergleichsgesprächen\nruht die Frist.", .ende, "NOR40138454", lV `klageZuSpaet⟩
  | .aufgehoben => ⟨"z-auf", "Offen: Die\nJahresfrist fällt\nmit 1. Juni 2027\nweg. Klagen Sie\nsicherheitshalber\nbinnen 1 Jahr.", .ende, "NOR40138454", lV `nochAnwendbar⟩
  | .gruende => ⟨"z-gruende", "Verlangen Sie\nschriftlich die\nGründe. Antwortet\nsie nicht binnen 1\nMonat, ist das Geld\nfällig. Ansprüche\nverjähren in 3\nJahren.", .ende, "NOR12037662", lV `verjaehrt⟩
  | .warten => ⟨"z-warten", "Die Versicherung\ndarf noch prüfen.\nNach 1 Monat ab\nSchadensmeldung\nkönnen Sie einen\nAbschlag verlangen.", .ende, "NOR12037662", lV `verjaehrt⟩
  | .offen => ⟨"z-offen", "Offen: Lesen Sie das\nSchreiben genau. Im\nZweifel binnen 1\nJahr klagen und\nberaten.", .ende, "NOR40138454", lV `klageZuSpaet⟩

def zahlungDiagramm : Diagramm :=
  zeichnen "Meine eigene Versicherung zahlt nicht.\nUnsicher bei einer Frage? Früh klagen oder beraten." BlattZ.kasten zahlungBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Der Geschädigte verliert durch die Leistungsfreiheit gegenüber dem Versicherten nichts; der Kasten ‚direkt‘ gilt dann ebenso. -/
theorem unfall_direkt_wie_modell (l1 l2 d : Bool) (schaden summe : Nat) :
    auswerten ⟨.ja, .ja, .ja, .ja⟩ direktBaum = .direkt ∧
    KHVG.Direktanspruch.anspruch l1 d schaden summe = KHVG.Direktanspruch.anspruch l2 d schaden summe :=
  ⟨rfl, KHVG.Direktanspruch.leistungsfreiheit_aendert_nichts l1 l2 d schaden summe⟩

/-- **Satz:** Fahrerflucht ohne Tod oder schwere Verletzung: keine Sachschäden; sonst nur der Teil über 220 Euro. -/
theorem unfall_fachverband_wie_modell (b : Nat) :
    auswerten ⟨.ja, .ja, .nein, .nein, .nein⟩ fachverbandBaum = .fluchtOhneSach ∧
    VOEG.Sachschaden.sachersatzCent .z2 false .nein b = .nichtZuErsetzen ∧
    auswerten ⟨.ja, .ja, .ja, .nein, .nein⟩ fachverbandBaum = .fluchtSach ∧
    VOEG.Sachschaden.sachersatzCent .z2 true .nein b = .betrag (b - 22000) :=
  ⟨rfl, rfl, rfl, by rfl⟩

/-- **Satz:** Die Zahlen im Kasten ‚höchstens‘ sind die Grenzen des Modells. -/
theorem unfall_regress_wie_modell :
    auswerten ⟨.nein, .nein, .nein, .nein⟩ regressBaum = .grenze ∧
    KHVG.Obliegenheit.hoechstJeVerletzung = 11000 * 100 ∧ KHVG.Obliegenheit.hoechstJeVersicherungsfall = 22000 * 100 := by
  decide

/-- **Satz:** Bei einer Ablehnung nach dem 31. Mai 2027 gilt die Jahresfrist des § 12 Abs 3 VersVG nach dem Modell nicht. -/
theorem unfall_jahresfrist_wie_modell (f : VersVG.Verjaehrung.Klagefrist) (ende : Grundlagen.Datum) (k : Grundlagen.Fristende.Fristkalender)
    (h : Grundlagen.Datum.lt ⟨2027, 5, 31⟩ f.ablehnung.zugang = true) :
    VersVG.Verjaehrung.nochAnwendbar f ende k = .nein := by
  simp [VersVG.Verjaehrung.nochAnwendbar, h]

/-! ## Pflichtsätze -/

theorem unfall_blaetter_erreichbar :
    [(⟨.nein, .nein, .nein, .nein⟩ : LageD), ⟨.ja, .ja, .nein, .nein⟩, ⟨.ja, .ja, .ja, .nein⟩, ⟨.ja, .ja, .ja, .ja⟩,
      ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · direktBaum) = [.fachverband, .suchen, .melden, .direkt, .suchen] ∧
    [(⟨.nein, .nein, .nein, .nein, .nein⟩ : LageF), ⟨.ja, .ja, .ja, .nein, .nein⟩, ⟨.ja, .ja, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .ja, .nein⟩,
      ⟨.ja, .nein, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, .ja, .offen, .nein, .nein⟩].map (auswerten · fachverbandBaum) =
      [.ausland, .fluchtSach, .fluchtOhneSach, .ohneVertrag, .unbefugt, .versicherung, .offen] ∧
    [(⟨.ja, .nein, .nein, .nein⟩ : LageR), ⟨.nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .ja⟩,
      ⟨.nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .offen⟩].map (auswerten · regressBaum) = [.absicht, .praemie, .alkohol, .mehr, .grenze, .offen] ∧
    [(⟨.ja, .nein, .nein⟩ : LageZ), ⟨.ja, .ja, .nein⟩, ⟨.nein, .nein, .ja⟩, ⟨.nein, .nein, .nein⟩, ⟨.offen, .nein, .nein⟩].map (auswerten · zahlungBaum) =
      [.jahr, .aufgehoben, .gruende, .warten, .offen] := by
  decide

theorem unfall_offen_sichtbar :
    offeneGezeichnet BlattD.kasten [direktBaum] = true ∧ offeneGezeichnet BlattF.kasten [fachverbandBaum] = true ∧
    offeneGezeichnet BlattR.kasten [regressBaum] = true ∧ offeneGezeichnet BlattZ.kasten [zahlungBaum] = true := by
  decide +kernel

theorem unfall_verlinkt :
    alleKnotenVerlinkt direktDiagramm = true ∧ alleKnotenVerlinkt fachverbandDiagramm = true ∧ alleKnotenVerlinkt regressDiagramm = true ∧
    alleKnotenVerlinkt zahlungDiagramm = true := by
  decide +kernel

theorem unfall_wohlgeformt :
    direktDiagramm.Wohlgeformt ∧ fachverbandDiagramm.Wohlgeformt ∧ regressDiagramm.Wohlgeformt ∧ zahlungDiagramm.Wohlgeformt := by
  decide +kernel

end AustrianLawLean.KHVG.DiagrammUnfall
