import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.KHVG.Direktanspruch
import AustrianLawLean.KHVG.Obliegenheit
import AustrianLawLean.VOEG.Sachschaden
import AustrianLawLean.VOEG.Anspruch
import AustrianLawLean.VersVG.Verjaehrung

/-!
# Entscheidungsbaum ‚Unfall: direkt gegen die Haftpflichtversicherung, und wann zahlt meine nicht?‘

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0. KHVG 1994 (Gesetzesnummer `10012323`): § 5 (`NOR12154630`), § 7
(`NOR40030063`), § 26 (`NOR12154650`), § 27 (`NOR12154651`), § 29 (`NOR12154653`); VOEG: § 4 (`NOR40256436`), § 6 (`NOR40256438`), § 8 (`NOR40190522`), § 9, § 10 (`NOR40088436`); VersVG § 11
(`NOR12037662`), § 12 (`NOR40138454`).

Vier Bilder: (1) Direkt gegen die Versicherung des anderen. (2) Keine Versicherung oder Fahrerflucht (Fachverband). (3) Rückgriff der eigenen
Versicherung. (4) Die eigene Versicherung zahlt nicht.

## Rechtsprechung

Keine eigene Abfrage für diese Seite; siehe `KHVG.Direktanspruch`, `KHVG.Obliegenheit`, `VOEG.Sachschaden`, `VOEG.Anspruch` und `VersVG.Verjaehrung`.

## Befunde

* **Befund:** Auch wenn der Versicherer gegenüber dem eigenen Kunden nicht zahlen muss, zahlt er dem Geschädigten (`unfall_direkt_wie_modell`).
* **Befund:** Bei Fahrerflucht gibt es Sachschäden nur bei Tod oder schwerer Körperverletzung (`unfall_fachverband_wie_modell`).
* **Befund:** Der Rückgriff ist mit 11 000 Euro je Verletzung und 22 000 Euro je Unfall begrenzt (`unfall_regress_wie_modell`).
* **Befund:** Die Jahresfrist des § 12 Abs 3 VersVG gilt bei Ablehnungen nach dem 31. Mai 2027 nicht mehr (`unfall_jahresfrist_wie_modell`).

## Zweifel

Ob eine Obliegenheit verletzt wurde, ob die Verzögerung der Erhebungen verschuldet war und ob die Jahresfrist für schon laufende Ablehnungen nach der
Aufhebung noch gilt, bleiben offen.

## Nicht modelliert

Ausländische Fahrzeuge im Einzelnen, die Ausnahmen des § 6 Abs 4 VOEG, Kasko, Rechtsschutz, Zahlungsverzug der Prämie.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Unfall und Versicherung als Entscheidungsbaum (§§ 5, 7, 26, 27, 29 KHVG, §§ 4, 6, 8, 9, 10 VOEG, §§ 11, 12 VersVG) | `unfall_direkt_wie_modell`, `unfall_fachverband_wie_modell`, `unfall_regress_wie_modell`, `unfall_jahresfrist_wie_modell`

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
  | .fachverband => ⟨"d-fv", "Unbekannt oder\nVersicherung unklar:\nbei der Polizei\nnachfragen. Ohne\nVersicherung oder bei\nFahrerflucht zahlt oft\nder Fachverband der\nVersicherer: Bild 2.\nLenker und Halter\nkönnen daneben haften.", .ende, "NOR40256436", lF `sachersatzCent⟩
  | .suchen => ⟨"d-suchen", "Fragen Sie Polizei\noder Halter. Melden\nSie sich dann sofort\n(4 Wochen). Bei\nausländischem\nKennzeichen hilft\nder\nVersicherungsverband.", .ende, "NOR12154653", lD `anspruch⟩
  | .melden => ⟨"d-melden", "Jetzt schriftlich\nmelden. Den\nDirektanspruch\nverlieren Sie nicht,\naber der Versicherer\nhaftet nur so weit,\nwie er bei\nrechtzeitiger Meldung\nhätte zahlen müssen.\nAuch dem, der haftet\n(meist Halter), den\nUnfall binnen 3\nMonaten anzeigen.", .ende, "NOR12154653", lD `anspruch⟩
  | .direkt => ⟨"d-direkt", "Sie können direkt von\nder Versicherung\nverlangen und sie\nklagen, auch mit\nLenker und Halter.\nIhre erste Meldung\nhemmt die Verjährung\nbis zur schriftlichen\nAblehnung, nur solange\ndie Frist läuft, höchs-\ntens 10 Jahre ab\nUnfall. Dem, der haftet\n(meist Halter), den\nUnfall binnen 3\nMonaten anzeigen.", .ende, "NOR12154650", lD `anspruch⟩

def direktDiagramm : Diagramm :=
  zeichnen "Unfall: Kann ich direkt gegen die Versicherung des anderen vorgehen?\nDie Pflichten am Unfallort (Hilfe, Polizei, Daten) gelten daneben." BlattD.kasten direktBaum

/-! ## Bild 2: Fachverband -/

structure LageF where
  inland : Wertung
  pflicht : Wertung
  fluch : Wertung
  schwer : Wertung
  ohneVertrag : Wertung
  unbefugt : Wertung

inductive BlattF where
  | ausland
  | sechs
  | fluchtSach
  | fluchtOhneSach
  | ohneVertrag
  | unbefugt
  | versicherung
  | offen
  deriving DecidableEq, Repr

def fachverbandKern : Baum LageF BlattF :=
  .fragen2 "flucht" "Konnte der\nVerantwortliche nicht\nermittelt werden (z.\nB. Fahrerflucht)?" LageF.fluch "NOR40256436" (lF `sachersatzCent) .offen
    (.fragen3 "schwer" "Wurde jemand getötet\noder schwer verletzt\n(z. B. mehr als 24\nTage krank oder\nberufsunfähig)?" LageF.schwer "NOR40256436" (lF `sachersatzCent)
      (.blatt .fluchtSach) (.blatt .fluchtOhneSach) (.blatt .offen))
    (.fragen2 "ohne" "Hatte das Fahrzeug\nkeine Versicherung\n(oder waren die\nKennzeichen\nhinterlegt)?" LageF.ohneVertrag "NOR40256436" (lF `sachersatzCent) .offen
      (.blatt .ohneVertrag)
      (.fragen2 "unbef" "Fuhr es gegen den\nWillen des Halters\n(der nicht haftet),\noder hat jemand\nabsichtlich\ngeschädigt?" LageF.unbefugt "NOR40256436" (lF `sachersatzCent) .offen
        (.blatt .unbefugt) (.blatt .versicherung)))

def fachverbandBaum : Baum LageF BlattF :=
  .fragen2 "inl" "War der Unfall in\nÖsterreich?" LageF.inland "NOR40256436" (lF `sachersatzCent) .offen
    (.fragen3 "pflicht" "Muss so ein Fahrzeug\nversichert sein (Auto,\nMotorrad, Moped, Lkw,\nBus)?" LageF.pflicht "NOR40256436" (lF `sachersatzCent)
      fachverbandKern
      (.blatt .sechs)
      fachverbandKern)
    (.blatt .ausland)

def BlattF.kasten : BlattF → Kasten
  | .ausland => ⟨"f-ausland", "Offen: Nur mit\nWohnsitz (Sitz) in\nÖsterreich. Melden Sie\nsich bei der Versicherung\ndes anderen oder ihrem\nBeauftragten in\nÖsterreich. Antwortet\nsie nicht begründet\nbinnen 3 Monaten, kann\nder Fachverband\nzahlen: binnen 4\nWochen danach\nverlangen (ist kein\nBeauftragter bestellt:\n4 Wochen, seit Sie das\nwissen mussten). Wer\nschon geklagt hat,\nbekommt dort nichts.\nUnbekanntes oder\nunversichertes\nFahrzeug im EWR:\nFachverband fragen.", .ende, "NOR40190522", lF `sachersatzCent⟩
  | .sechs => ⟨"f-sechs", "Muss es nicht\nversichert sein, zahlt\nder Fachverband nur\n(mit Ausnahmen)\nbei Motorfahrzeugen\nüber 25 km/h (oder\nüber 25 kg und 14\nkm/h) und E-Fahrrädern\nbis 25 km/h, nicht bei\nRollstühlen oder\nFahrrädern. Sonst:\nAnspruch gegen die\nPerson und ihre\nHaftpflicht (oft die\nHaushalts-\nversicherung). Polizei\nmelden.", .ende, "NOR40256438", docs `AustrianLawLean.VOEG.Anspruch `AustrianLawLean.VOEG.Anspruch.fahrzeugNachParagraph6⟩
  | .fluchtSach => ⟨"f-sach", "Der Fachverband\nzahlt den\nPersonenschaden,\nvon Sachschäden\ntragen Sie 220 €\nselbst.\nPersonenschäden\nsofort der Polizei\nmelden.", .ende, "NOR40256436", lF `selbstbehaltCent⟩
  | .fluchtOhneSach => ⟨"f-nosach", "Der Fachverband\nzahlt den\nPersonenschaden,\nSachschäden hier\nnicht.\nPersonenschäden\nsofort der Polizei\nmelden.", .ende, "NOR40256436", lF `sachersatzCent⟩
  | .ohneVertrag => ⟨"f-ohne", "Der Fachverband\nzahlt wie eine\nVersicherung. Nicht,\nwenn Sie mitfuhren\nund das wussten.\nPolizei melden.", .ende, "NOR40256436", lF `sachersatzCent⟩
  | .unbefugt => ⟨"f-unbef", "Der Fachverband\nzahlt, von Sach-\nschäden tragen Sie\n220 € selbst. Nicht,\nwenn Sie freiwillig\nmitfuhren und wussten,\ndass es ohne Willen\ndes Halters fuhr.\nPolizei melden und\nberaten.", .ende, "NOR40256436", lF `selbstbehaltCent⟩
  | .versicherung => ⟨"f-vers", "Dann ist meist die\nVersicherung des\nFahrzeugs zuständig\n(Bild 1). Bestreitet\nsie, beraten.", .ende, "NOR40256436", lF `sachersatzCent⟩
  | .offen => ⟨"f-offen", "Offen:\nPersonenschaden\nsofort der Polizei\nmelden, Beweise und\nArztbericht sichern\nund beraten.", .ende, "NOR40256436", lF `sachersatzCent⟩

def fachverbandDiagramm : Diagramm :=
  zeichnen "Keine Versicherung oder Fahrerflucht: Wer zahlt?\nUnsicher bei einer Frage? Polizei melden und beraten." BlattF.kasten fachverbandBaum

/-! ## Bild 3: Rückgriff der eigenen Versicherung -/

structure LageR where
  absicht : Wertung
  praemie : Wertung
  alkohol : Wertung
  weiteres : Wertung
  vorteil : Wertung

inductive BlattR where
  | absicht
  | praemie
  | alkohol
  | mehr
  | grenze
  | offen
  deriving DecidableEq, Repr

def regressRest : Baum LageR BlattR :=
  .fragen3 "vorteil" "Wollten Sie sich oder\nandere bereichern,\noder haben Sie selbst\nanerkannt oder den\nProzess geführt?" LageR.vorteil "NOR40030063" (lO `rahmen)
    (.blatt .mehr) (.blatt .grenze) (.blatt .offen)

def regressBaum : Baum LageR BlattR :=
  .fragen2 "absicht" "Haben Sie den\nSchaden absichtlich\nverursacht?" LageR.absicht "NOR40030063" (lO `regressGegen) .offen
    (.blatt .absicht)
    (.fragen2 "praemie" "Wirft sie Ihnen nur\nvor, dass Sie die\nPrämie nicht bezahlt\nhaben?" LageR.praemie "NOR40030063" (lO `gedeckelt) .offen
      (.blatt .praemie)
      (.fragen2 "alk" "Wirft sie Ihnen\nAlkohol oder Drogen\nvor, ohne dass eine\nrechtskräftige\nEntscheidung das\nfeststellt?" LageR.alkohol "NOR12154630" (lO `alkoholVerletzt) .offen
        (.fragen2 "weiter" "Wirft sie Ihnen noch\netwas anderes vor (z.\nB. kein Führerschein,\nFahrerflucht)?" LageR.weiteres "NOR40030063" (lO `regressGegen) .offen
          regressRest (.blatt .alkohol))
        regressRest))

def BlattR.kasten : BlattR → Kasten
  | .absicht => ⟨"r-absicht", "Dafür zahlt Ihre\nVersicherung nicht.\nDas Opfer kann den\nFachverband fragen.\nSofort anwaltliche\nHilfe.", .ende, "NOR40030063", lO `regressGegen⟩
  | .praemie => ⟨"r-praemie", "Offen: Hier gilt die\nGrenze von 11 000 €\nnicht. Mahnschreiben\nund Fristen der\nVersicherung prüfen\nlassen.", .ende, "NOR40030063", lO `gedeckelt⟩
  | .alkohol => ⟨"r-alk", "Ohne rechtskräftige\nEntscheidung liegt\ndiese Verletzung noch\nnicht vor. Läuft ein\nVerfahren, kann sie\nnoch kommen: nehmen\nSie es ernst.\nSchriftlich\nbestreiten.", .ende, "NOR12154630", lO `alkoholVerletzt⟩
  | .mehr => ⟨"r-mehr", "Offen: Die Grenze\nkann höher sein, etwa\num den Vorteil oder\nden Nachteil. Prüfen\nlassen.", .ende, "NOR40030063", lO `rahmen⟩
  | .grenze => ⟨"r-grenze", "Oft gar nichts, etwa\nwenn Sie nichts dafür\nkonnten, der Verstoß\nden Unfall nicht\nbeeinflusst hat oder\nSie als Mitversicherte\nfehlenden Führerschein\noder Alkohol nicht\nerkennen konnten.\nSonst höchstens 11 000\n€ je Verletzung,\n22 000 € je Unfall.\nNichts anerkennen.", .ende, "NOR40030063", lO `gedeckelt⟩
  | .offen => ⟨"r-offen", "Offen: Fragen Sie\ndie Versicherung\nschriftlich nach dem\nGrund und lassen Sie\nihn prüfen.", .ende, "NOR40030063", lO `gedeckelt⟩

def regressDiagramm : Diagramm :=
  zeichnen "Die eigene Haftpflicht will Geld zurück.\nUnsicher bei einer Frage? Nichts anerkennen und beraten." BlattR.kasten regressBaum

/-! ## Bild 4: Die eigene Versicherung zahlt nicht -/

structure LageZ where
  nein : Wertung
  grund : Wertung
  hinweis : Wertung
  spaet : Wertung

inductive BlattZ where
  | jahr
  | aufgehoben
  | ohneGrund
  | ohneHinweis
  | keineEntscheidung
  | offen
  deriving DecidableEq, Repr

def zahlungBaum : Baum LageZ BlattZ :=
  .fragen2 "nein" "Hat die Versicherung\nschon Nein gesagt oder\nnur einen Teil\ngezahlt?" LageZ.nein "NOR12037662" (lV `verjaehrt) .offen
    (.fragen3 "grund" "Schriftlich (auch per\nE-Mail) und mit\nGründen?" LageZ.grund "NOR40138454" (lV `begruendet)
      (.fragen3 "hinweis" "Mit dem Hinweis, dass\nIhr Anspruch ohne\nKlage binnen 1 Jahr\nverloren geht?" LageZ.hinweis "NOR40138454" (lV `klageZuSpaet)
        (.fragen2 "spaet" "Endet dieses Jahr erst\nnach dem 31. Mai 2027?" LageZ.spaet "NOR40138454" (lV `nochAnwendbar) .jahr
          (.blatt .aufgehoben) (.blatt .jahr))
        (.blatt .ohneHinweis) (.blatt .offen))
      (.blatt .ohneGrund) (.blatt .offen))
    (.blatt .keineEntscheidung)

def BlattZ.kasten : BlattZ → Kasten
  | .jahr => ⟨"z-jahr", "Klagen Sie binnen 1\nJahr, sonst muss die\nVersicherung nicht\nzahlen. Während\nVergleichsgesprächen\nruht die Frist.", .ende, "NOR40138454", lV `klageZuSpaet⟩
  | .aufgehoben => ⟨"z-auf", "Offen: Die\nJahresfrist fällt\nmit 1. Juni 2027\nweg. Klagen Sie\nsicherheitshalber\nbinnen 1 Jahr.", .ende, "NOR40138454", lV `nochAnwendbar⟩
  | .ohneGrund => ⟨"z-ohne", "Die Jahresfrist läuft\nnicht, Sie können\nklagen. Die Verjährung\nruht, solange keine\nbegründete schriftliche\nEntscheidung da ist,\nhöchstens 10 Jahre.\nNicht bis zum Ende\nwarten.", .ende, "NOR40138454", lV `begruendet⟩
  | .ohneHinweis => ⟨"z-kein", "Die Jahresfrist läuft\nnicht, Sie können\nklagen. Aber die 3\nJahre Verjährung\nlaufen weiter:\nKlagen Sie\nrechtzeitig.", .ende, "NOR40138454", lV `verjaehrt⟩
  | .keineEntscheidung => ⟨"z-warten", "Noch keine\nEntscheidung: Nach 1\nMonat ab der Meldung\neinen Abschlag\nverlangen. Seit über 2\nMonaten nichts:\nschriftlich die Gründe\nverlangen; kommt 1\nMonat nichts, ist das\nGeld fällig. Verjährung:\n3 Jahre.", .ende, "NOR12037662", lV `verjaehrt⟩
  | .offen => ⟨"z-offen", "Offen: Lesen Sie das\nSchreiben genau. Im\nZweifel binnen 1\nJahr klagen und\nberaten.", .ende, "NOR40138454", lV `klageZuSpaet⟩

def zahlungDiagramm : Diagramm :=
  zeichnen "Meine eigene Versicherung zahlt nicht.\nUnsicher bei einer Frage? Früh klagen oder beraten." BlattZ.kasten zahlungBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Der Geschädigte verliert durch die Leistungsfreiheit gegenüber dem Versicherten nichts; der Kasten ‚direkt‘ gilt dann ebenso. -/
theorem unfall_direkt_wie_modell (l1 l2 d : Bool) (schaden summe : Nat) :
    auswerten ⟨.ja, .ja, .ja, .ja⟩ direktBaum = .direkt ∧
    KHVG.Direktanspruch.anspruch l1 d schaden summe = KHVG.Direktanspruch.anspruch l2 d schaden summe :=
  ⟨rfl, KHVG.Direktanspruch.leistungsfreiheit_aendert_nichts l1 l2 d schaden summe⟩

/-- **Satz:** Bild 1 über alle Antworten. -/
theorem unfall_direkt_kaesten (e v b g : Wertung) :
    auswerten ⟨e, v, b, g⟩ direktBaum =
      (if e = .nein then .fachverband else if e = .offen then .suchen else
       if v = .nein then .fachverband else if v = .offen then .suchen else
       if b = .nein then .suchen else if b = .offen then .suchen else
       if g = .ja then .direkt else .melden) := by
  cases e <;> cases v <;> cases b <;> cases g <;> rfl

/-- Der Fall des § 4 Abs 1 VOEG, den die Antworten in Bild 2 beschreiben: Unfall im Inland, versicherungspflichtiges oder ungeklärtes Fahrzeug. -/
def voegFall (pflicht : VOEG.Anspruch.Pflicht) (flucht ohne unbefugt : Bool) : VOEG.Anspruch.Unfall :=
  { imInland := true, durchFahrzeug := true, pflicht := pflicht, risikoImInland := false, keinVertrag := ohne, nichtErmittelt := flucht,
    ohneWillenBenuetzt := unbefugt, halterBefreit := .ja, keineDeckungspflicht := false, deckungBestritten := false, deckungStrittig := false,
    vorsaetzlich := .nein, rechtswidrig := .nein, ruhend := false }

/-- **Satz:** Bei versicherungspflichtigen Fahrzeugen im Inland führt Bild 2 genau dann in einen Kasten, in dem der Fachverband zahlt, wenn `fallNachAbs1W` des VOEG-Modells nicht verneint; ohne Flucht,
ohne Vertrag und ohne unbefugte Benützung ist es die Versicherung. -/
theorem unfall_fachverband_wie_modell (f o u : Bool) :
    let b := auswerten ⟨.ja, .ja, .ofBool f, .ja, .ofBool o, .ofBool u⟩ fachverbandBaum
    (b = .fluchtSach ∨ b = .fluchtOhneSach ∨ b = .ohneVertrag ∨ b = .unbefugt ↔ VOEG.Anspruch.fallNachAbs1W (voegFall .ja f o u) = .ja) ∧
    (b = .versicherung ↔ VOEG.Anspruch.fallNachAbs1W (voegFall .ja f o u) = .nein) := by
  cases f <;> cases o <;> cases u <;> decide

/-- **Satz:** Ist die Versicherungspflicht ungeklärt, führt das Bild wie bei Pflicht weiter; bei unbekanntem Lenker zahlt der Fachverband trotzdem (§ 4 Abs 4). Ohne Versicherungspflicht führt das Bild in den
Kasten zu § 6, dessen Grenzen (25 km/h, 25 kg und 14 km/h, E-Fahrrad, kein Rollstuhl) die des Modells sind. -/
theorem unfall_fachverband_fahrzeug :
    auswerten ⟨.ja, .offen, .ja, .ja, .nein, .nein⟩ fachverbandBaum = .fluchtSach ∧
    VOEG.Anspruch.fallNachAbs1W (voegFall .unbekannt true false false) = .ja ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ fachverbandBaum = .sechs ∧
    VOEG.Anspruch.fahrzeugNachParagraph6 true false false false 25 14 = false ∧
    VOEG.Anspruch.fahrzeugNachParagraph6 true false false false 26 1 = true ∧
    VOEG.Anspruch.fahrzeugNachParagraph6 true false false false 25 26 = true ∧
    VOEG.Anspruch.fahrzeugNachParagraph6 false false false true 25 20 = true ∧
    VOEG.Anspruch.fahrzeugNachParagraph6 true false true false 30 40 = false := by
  decide

/-- **Satz:** Fahrerflucht ohne Tod oder schwere Verletzung: keine Sachschäden; sonst nur der Teil über 220 Euro. -/
theorem unfall_fachverband_sachschaden (b : Nat) :
    VOEG.Sachschaden.sachersatzCent .z2 false .nein b = .nichtZuErsetzen ∧
    VOEG.Sachschaden.sachersatzCent .z2 true .nein b = .betrag (b - 22000) :=
  ⟨rfl, by rfl⟩

/-- **Satz:** Die Zahlen im Kasten ‚höchstens‘ sind die Grenzen des Modells. -/
theorem unfall_regress_wie_modell :
    auswerten ⟨.nein, .nein, .nein, .nein, .nein⟩ regressBaum = .grenze ∧
    KHVG.Obliegenheit.hoechstJeVerletzung = 11000 * 100 ∧ KHVG.Obliegenheit.hoechstJeVersicherungsfall = 22000 * 100 := by
  decide

/-- **Satz:** Bei einer Ablehnung nach dem 31. Mai 2027 gilt die Jahresfrist des § 12 Abs 3 VersVG nach dem Modell nicht. -/
theorem unfall_jahresfrist_wie_modell (f : VersVG.Verjaehrung.Klagefrist) (ende : Grundlagen.Datum) (k : Grundlagen.Fristende.Fristkalender)
    (h : Grundlagen.Datum.lt ⟨2027, 5, 31⟩ f.ablehnung.zugang = true) :
    VersVG.Verjaehrung.nochAnwendbar f ende k = .nein := by
  simp [VersVG.Verjaehrung.nochAnwendbar, h]

/-- **Satz:** Ohne den Warnhinweis in der Ablehnung läuft die Jahresfrist nach dem Modell nicht (Kasten ‚ohne Hinweis‘); gemeint sind Ablehnungen ab 1995. -/
theorem unfall_ohne_hinweis (f : VersVG.Verjaehrung.Klagefrist) (klage : Grundlagen.Datum) (k : Grundlagen.Fristende.Fristkalender)
    (hw : f.ablehnung.warnung = false) (h1 : Grundlagen.Datum.lt f.ablehnung.zugang ⟨1959, 4, 6⟩ = false)
    (h2 : Grundlagen.Datum.lt f.ablehnung.zugang ⟨1995, 1, 1⟩ = false) :
    VersVG.Verjaehrung.klageZuSpaet f klage k = some .nein := by
  simp [VersVG.Verjaehrung.klageZuSpaet, h1, h2, hw, Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- **Satz:** Bild 4 über alle Antworten. -/
theorem unfall_zahlung_kaesten (n g h s : Wertung) :
    auswerten ⟨n, g, h, s⟩ zahlungBaum =
      (if n = .offen then .offen else if n = .nein then .keineEntscheidung else
       if g = .nein then .ohneGrund else if g = .offen then .offen else
       if h = .nein then .ohneHinweis else if h = .offen then .offen else
       if s = .ja then .aufgehoben else .jahr) := by
  cases n <;> cases g <;> cases h <;> cases s <;> rfl

/-! ## Pflichtsätze -/

theorem unfall_blaetter_erreichbar :
    [(⟨.nein, .nein, .nein, .nein⟩ : LageD), ⟨.ja, .ja, .nein, .nein⟩, ⟨.ja, .ja, .ja, .nein⟩, ⟨.ja, .ja, .ja, .ja⟩,
      ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · direktBaum) = [.fachverband, .suchen, .melden, .direkt, .suchen] ∧
    [(⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ : LageF), ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .ja, .ja, .ja, .nein, .nein⟩,
      ⟨.ja, .ja, .ja, .nein, .nein, .nein⟩, ⟨.ja, .ja, .nein, .nein, .ja, .nein⟩, ⟨.ja, .ja, .nein, .nein, .nein, .ja⟩,
      ⟨.ja, .ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, .ja, .ja, .offen, .nein, .nein⟩].map (auswerten · fachverbandBaum) =
      [.ausland, .sechs, .fluchtSach, .fluchtOhneSach, .ohneVertrag, .unbefugt, .versicherung, .offen] ∧
    [(⟨.ja, .nein, .nein, .nein, .nein⟩ : LageR), ⟨.nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .ja⟩,
      ⟨.nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .offen⟩].map (auswerten · regressBaum) = [.absicht, .praemie, .alkohol, .mehr, .grenze, .offen] ∧
    [(⟨.ja, .ja, .ja, .nein⟩ : LageZ), ⟨.ja, .ja, .ja, .ja⟩, ⟨.ja, .nein, .nein, .nein⟩, ⟨.ja, .ja, .nein, .nein⟩,
      ⟨.nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · zahlungBaum) =
      [.jahr, .aufgehoben, .ohneGrund, .ohneHinweis, .keineEntscheidung, .offen] := by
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
