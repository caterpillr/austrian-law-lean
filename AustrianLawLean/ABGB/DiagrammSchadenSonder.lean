import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.EKHG.Haftung
import AustrianLawLean.PHG.Haftung
import AustrianLawLean.AHG.Haftung
import AustrianLawLean.StEG.Anspruch
import AustrianLawLean.StEG.Hoehe

/-!
# Entscheidungsbaum ‚Wer haftet?‘, Teil 2: Kraftfahrzeug, Unfallanzeige, Produkt, Amt, Haft

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0. EKHG (Gesetzesnummer `10001981`): § 1 (`NOR12026251`), § 2 (`NOR40055770`), § 3
(`NOR40055771`), § 5 (`NOR12026255`), § 6 (`NOR12026256`), § 9 (`NOR12026259`), § 15 (`NOR40241345`), § 16 (`NOR40241346`), § 18 (`NOR12026269`);
PHG: § 1 (`NOR12036589`), § 2 (`NOR40022050`), § 8 (`NOR12041226`), § 13 (`NOR12036592`); AHG: § 1 (`NOR40148282`), § 2 (`NOR40148283`),
§ 6 (`NOR40153328`), § 8 (`NOR40270761`); StEG 2005 (Gesetzesnummer `20003749`): § 2 (`NOR40124551`), § 3
(`NOR40124552`), § 4 (`NOR40057727`), § 5 (`NOR40124553`), § 8 (`NOR40057731`), § 9 (`NOR40057732`).

Fünf Bilder (auf der Seite 11 bis 15): (10) Kraftfahrzeug und Bahn, (11) die Unfallanzeige nach § 18 EKHG, (12) Produkt, (13) Amt, (14) Haft. Sie gehören zum
Startbaum in `ABGB.DiagrammSchaden`.

## Rechtsprechung

Nur die Rechtssätze gelesen (abgefragt am 30. Dezember 2026): OGH RS0027565 (§ 2 Abs 2 AHG, siehe `AHG.Haftung`). Zu § 9 EKHG siehe `EKHG.Haftung`,
zum StEG `StEG.Anspruch` und `StEG.Verfahren`.

## Befunde

* **Befund:** Die Gefährdungshaftung nach dem EKHG braucht kein Verschulden; der Baum sagt ‚haftet‘ genau, wenn `EKHG.Haftung.pruefe` es sagt, und ‚haftet nicht‘ nur über das Beispiel des § 9 Abs 2 (`sonder_kfz_wie_modell`).
* **Lesart:** Ein sonst unabwendbares Ereignis (§ 9 Abs 1) ist im Bild nie ein sicheres ‚haftet nicht‘, sondern offen.
* **Befund:** Ohne Anzeige binnen drei Monaten gehen nur die Ansprüche nach dem EKHG verloren, außer eine Ausnahme greift (`sonder_anzeige_wie_modell`).
* **Befund:** Nach dem PHG gibt es für das Produkt selbst, für Sachschäden eines Unternehmens und bis 500 Euro nichts (`sonder_produkt_wie_modell`).
* **Befund:** Das Haftbild folgt `StEG.Anspruch.pruefeArt` in den Fällen ohne die Ausschlussgründe des § 3 Abs 1 Z 2 bis 4 (`sonder_haft_wie_modell`).
* **Befund:** Wer ein Rechtsmittel versäumt, kann den Amtshaftungsanspruch verlieren, soweit er den Schaden damit abgewendet hätte (`sonder_amt_wie_modell`).

## Zweifel

Die Frage, ob für Produkte aus der Zeit nach dem 9. Dezember 2026 die Richtlinie (EU) 2024/2853 unmittelbar Einfluss hat, bleibt offen (siehe
`PHG.Haftung`); das Gesetz von 1988 gilt am 30. Dezember 2026 weiter.

## Nicht modelliert

Höhe von Renten, Omnibusse und Gefahrgut (§ 15 Abs 3, § 16 EKHG), Haftungsausschlüsse nach § 8 PHG im Einzelnen, Rückgriff im Amt, die Ausschlussgründe des
§ 3 Abs 1 Z 2 bis 4 StEG im Baum (sie stehen im Kasten), Haft, die vor dem 1. Jänner 2011 begonnen hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wer haftet? Kraftfahrzeug, Unfallanzeige, Produkt, Amt, Haft als Entscheidungsbäume (EKHG, PHG, AHG, StEG) | `sonder_kfz_wie_modell`, `sonder_anzeige_wie_modell`, `sonder_produkt_wie_modell`, `sonder_amt_wie_modell`, `sonder_haft_wie_modell`, `sonder_zahlen_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.DiagrammSchadenSonder

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def lE (n : Lean.Name) : String := docs `AustrianLawLean.EKHG.Haftung (`AustrianLawLean.EKHG.Haftung ++ n)
def lP (n : Lean.Name) : String := docs `AustrianLawLean.PHG.Haftung (`AustrianLawLean.PHG.Haftung ++ n)
def lM (n : Lean.Name) : String := docs `AustrianLawLean.AHG.Haftung (`AustrianLawLean.AHG.Haftung ++ n)
def lT (n : Lean.Name) : String := docs `AustrianLawLean.StEG.Anspruch (`AustrianLawLean.StEG.Anspruch ++ n)

/-! ## Bild 1: Kraftfahrzeug und Bahn -/

structure LageK where
  betrieb : Wertung
  insasse : Wertung
  unbefugt : Wertung
  fehlerfrei : Wertung
  ursache : Wertung
  sorgfalt : Wertung
  ausgeloest : Wertung
  sonst : Wertung

inductive BlattK where
  | nicht
  | insasse
  | benuetzer
  | frei
  | haftet
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 2 nennt nur Beispiele (‚insbesondere‘): Greift das Beispiel nicht, bleibt ein sonst unabwendbares Ereignis nach Abs 1 denkbar. -/
def sonstBaum : Baum LageK BlattK :=
  .fragen3 "sonst" "War es sonst ein\nEreignis, das auch\ngrößte Sorgfalt nicht\nabwenden konnte?" LageK.sonst "NOR12026259" (lE `unabwendbar)
    (.blatt .offen) (.blatt .haftet) (.blatt .offen)

def kfzBaum : Baum LageK BlattK :=
  .fragen3 "betrieb" "Passierte es beim\nBetrieb eines Autos,\nMotorrads (mehr als 10\nkm/h möglich), einer\nBahn oder Seilbahn?" LageK.betrieb "NOR12026251" (lE `anwendbar)
    (.fragen2 "insasse" "Geht es um Ihre\nVerletzung, und fuhren\nSie in diesem Fahrzeug\nmit: ohne Willen des\nHalters oder als\njemand, der dabei\narbeitete (z. B.\nlenkte)?" LageK.insasse "NOR40055771" (lE `insasseAusgenommen) .offen
      (.blatt .insasse)
      (.fragen2 "unbefugt" "Fuhr jemand ohne\nWillen des Halters,\nder weder angestellt\nwar noch das Fahrzeug\nüberlassen bekam (z.\nB. Dieb)?" LageK.unbefugt "NOR12026256" (lE `benuetzer) .offen
        (.blatt .benuetzer)
        (.fragen3 "fehler" "Beweist der Halter:\nweder ein Fehler am\nFahrzeug noch ein\nVersagen (etwa der\nBremsen) war die\nUrsache?" LageK.fehlerfrei "NOR12026259" (lE `haftungAusgeschlossen)
          (.fragen3 "ursache" "Kam der Unfall vom\nVerhalten des\nVerletzten, eines\nDritten (nicht beim\nBetrieb tätig) oder\neines Tieres?" LageK.ursache "NOR12026259" (lE `unabwendbar)
            (.fragen3 "sorgfalt" "Beweist der Halter:\ner und alle beim\nBetrieb Tätigen haben\njede gebotene Sorgfalt\nangewandt?" LageK.sorgfalt "NOR12026259" (lE `unabwendbar)
              (.fragen3 "ausgeloest" "Hat ein anderer (nicht\nSie) oder ein Tier ein\nSchleudern oder\nAußer-Kontrolle-\nGeraten ausgelöst?" LageK.ausgeloest "NOR12026259" (lE `unabwendbar)
                sonstBaum (.blatt .frei) (.blatt .offen))
              sonstBaum (.blatt .offen))
            sonstBaum (.blatt .offen))
          (.blatt .haftet) (.blatt .offen))))
    (.blatt .nicht) (.blatt .offen)

def BlattK.kasten : BlattK → Kasten
  | .nicht => ⟨"k-nicht", "Diese Haftung ohne\nVerschulden passt\nnicht. Verschulden\n(Bild 2) und Verträge\nbleiben.", .ende, "NOR12026251", lE `anwendbar⟩
  | .insasse => ⟨"k-insasse", "Für Ihre Verletzung\nhaftet der Halter\ndieses Fahrzeugs so\nnicht.\nGegen ein anderes\nbeteiligtes Fahrzeug\ngilt Bild 11 noch\neinmal: binnen 3\nMonaten anzeigen\n(Bild 12).\nVerschulden, Vertrag\nund Versicherung\nbleiben (Seite\nUnfall).", .ende, "NOR40055771", lE `insasseAusgenommen⟩
  | .benuetzer => ⟨"k-dieb", "Der Benützer haftet\nstatt des Halters. Der\nHalter haftet daneben\nnur, wenn er oder\nseine Leute die\nBenützung schuldhaft\nermöglicht haben.\nAuch hier keine\nHaftung, wenn der\nUnfall unabwendbar\nwar (§ 9).\nZeigen Sie den Unfall\nbeiden an, binnen 3\nMonaten. Zahlt keiner\noder ist der Benützer\nunbekannt: Fachverband\n(Seite Unfall, Bild 2).", .ende, "NOR12026256", lE `benuetzer⟩
  | .frei => ⟨"k-frei", "So haftet der Halter\nnicht. Verschulden\nanderer und Verträge\nbleiben.", .ende, "NOR12026259", lE `haftungAusgeschlossen⟩
  | .haftet => ⟨"k-haftet", "Der Halter haftet auch\nohne Verschulden.\nHöchstens (Stand 2026)\nje Person 2.130.000 €\nKapital oder 140.000 €\nRente im Jahr, Sachen\nzusammen 1.340.000 €,\nbeim Kraftfahrzeug\nPersonen zusammen\n6.450.000 €. Mitschuld\nkürzt. Anzeige binnen\n3 Monaten!", .ende, "NOR40241345", lE `kapitalHoechstCent⟩
  | .offen => ⟨"k-offen", "Offen: Zeigen Sie den\nUnfall trotzdem binnen\n3 Monaten an, sichern\nSie Beweise, lassen\nSie nichts abfinden,\nberaten.", .ende, "NOR12026259", lE `haftungAusgeschlossen⟩

def kfzDiagramm : Diagramm :=
  zeichnen "Unfall mit Auto, Motorrad oder Bahn: Haftet der Halter ohne Verschulden?\nUnsicher bei einer Frage? Trotzdem anzeigen und beraten." BlattK.kasten kfzBaum

/-! ## Bild 2: Unfallanzeige -/

structure LageA where
  angezeigt : Wertung
  abgelaufen : Wertung
  ausnahme : Wertung

inductive BlattA where
  | gewahrt
  | jetzt
  | ausnahme
  | verloren
  | offen
  deriving DecidableEq, Repr

def anzeigeBaum : Baum LageA BlattA :=
  .fragen2 "angezeigt" "Haben Sie dem, der\nhaftet (Halter,\nunbefugter Benützer,\nBahnunternehmen), den\nUnfall binnen 3\nMonaten angezeigt,\nseit Sie Schaden und\nihn kannten?" LageA.angezeigt "NOR12026269" (lE `anzeigeVerlust) .offen
    (.blatt .gewahrt)
    (.fragen2 "abgelaufen" "Sind diese 3 Monate\nschon vorbei?" LageA.abgelaufen "NOR12026269" (lE `anzeigeVerlust) .offen
      (.fragen3 "ausnahme" "Hat er innerhalb der\nFrist anders vom\nSchaden erfahren, oder\nkonnten Sie nichts\ndafür, dass nicht\nangezeigt wurde?" LageA.ausnahme "NOR12026269" (lE `anzeigeVerlust)
        (.blatt .ausnahme) (.blatt .verloren) (.blatt .offen))
      (.blatt .jetzt))

def BlattA.kasten : BlattA → Kasten
  | .gewahrt => ⟨"a-ok", "Frist gewahrt. Beweis\nder Anzeige behalten.\nDie Verjährung läuft\nweiter.", .ende, "NOR12026269", lE `anzeigeVerlust⟩
  | .jetzt => ⟨"a-jetzt", "Zeigen Sie jetzt an,\nam besten schriftlich\nund eingeschrieben,\nallen, die haften\nkönnen, und auch der\nHaftpflichtversicherung.", .ende, "NOR12026269", lE `anzeigeVerlust⟩
  | .ausnahme => ⟨"a-ausnahme", "Die Ansprüche sind\nnicht verloren. Zeigen\nSie jetzt an und\nsichern Sie, woher er\nes wusste (oder warum\nes nicht früher ging).", .ende, "NOR12026269", lE `anzeigeVerlust⟩
  | .verloren => ⟨"a-weg", "Die Ansprüche nach dem\nEKHG sind verloren.\nVerschulden, Vertrag\nund die Versicherung\ndafür bleiben. Lassen\nSie das prüfen.", .ende, "NOR12026269", lE `anzeigeVerlust⟩
  | .offen => ⟨"a-offen", "Offen: Zeigen Sie\nsofort an und geben\nSie nichts auf.\nBeraten Sie sich.", .ende, "NOR12026269", lE `anzeigeVerlust⟩

def anzeigeDiagramm : Diagramm :=
  zeichnen "Unfallanzeige: 3 Monate für Ansprüche ohne Verschulden.\nUnsicher bei einer Frage? Sofort anzeigen." BlattA.kasten anzeigeBaum

/-! ## Bild 3: Produkt -/

structure LageP where
  neu : Wertung
  person : Wertung
  sache : Wertung
  ausgenommen : Wertung
  zehnJahre : Wertung
  fehler : Wertung
  hersteller : Wertung

inductive BlattP where
  | neuesRecht
  | keinSchaden
  | sachausnahme
  | erloschen
  | keinFehler
  | haftet
  | haendler
  | offen
  deriving DecidableEq, Repr

def produktKern : Baum LageP BlattP :=
  .fragen2 "zehn" "Sind seit dem Verkauf\nin den Handel mehr als\n10 Jahre vergangen und\nSie haben noch nicht\ngeklagt?" LageP.zehnJahre "NOR12036592" (lP `erloschen) .offen
    (.blatt .erloschen)
    (.fragen3 "fehler" "War das Produkt nicht\nso sicher, wie man\nerwarten durfte, und\nhat das den Schaden\nverursacht?" LageP.fehler "NOR12036589" (lP `fehlerhaft)
      (.fragen2 "hersteller" "Können Sie den\nHersteller oder (bei\nWare von außerhalb des\nEWR) den Importeur\nfeststellen?" LageP.hersteller "NOR12036589" (lP `haftetAls) .offen
        (.blatt .haftet) (.blatt .haendler))
      (.blatt .keinFehler) (.blatt .offen))

def produktBaum : Baum LageP BlattP :=
  .fragen2 "neu" "Wurde das Produkt nach\ndem 9. Dezember 2026\nin den Handel\ngebracht?" LageP.neu "NOR12036589" (lP `pruefe) .neuesRecht
    (.blatt .neuesRecht)
    (.fragen2 "person" "Wurde ein Mensch\ngetötet, verletzt oder\nkrank?" LageP.person "NOR12036589" (lP `Schadenart.erfasst) .offen
      produktKern
      (.fragen2 "sache" "Wurde eine andere\nSache als das Produkt\nselbst beschädigt?" LageP.sache "NOR12036589" (lP `Schadenart.erfasst) .offen
        (.fragen2 "ausgen" "Hat ein Unternehmen\ndie Sache vor allem im\nBetrieb verwendet,\noder ist der Schaden\nhöchstens 500 €?" LageP.ausgenommen "NOR40022050" (lP `sachschadenErsatz) .offen
          (.blatt .sachausnahme) produktKern)
        (.blatt .keinSchaden)))

def BlattP.kasten : BlattP → Kasten
  | .neuesRecht => ⟨"p-neu", "Offen: Jetzt gilt noch\ndas Gesetz von 1988,\ndie EU sieht aber\nneues Recht vor\n(Entwurf: ab April\n2027). Produkt\naufheben, Hersteller\noder Händler\nschriftlich anschreiben,\nFrist 3 Jahre ab\nKenntnis beachten,\nberaten.", .ende, "NOR12036589", lP `pruefe⟩
  | .keinSchaden => ⟨"p-selbst", "Für das Produkt selbst\ngibt es das nicht.\nGewährleistung (Baum\nReklamieren) und\nVerschulden bleiben.", .ende, "NOR12036589", lP `Schadenart.erfasst⟩
  | .sachausnahme => ⟨"p-sache", "Dafür gibt es hier\nkeinen Ersatz.\nVerschulden, Vertrag\nund Gewährleistung\nbleiben.", .ende, "NOR40022050", lP `sachschadenErsatz⟩
  | .erloschen => ⟨"p-weg", "Ansprüche nach dem\nProdukthaftungsgesetz\nsind erloschen.\nVerschulden (Bild 2)\nbleibt.", .ende, "NOR12036592", lP `erloschen⟩
  | .keinFehler => ⟨"p-kein", "So haftet der\nHersteller nicht.\nVerschulden und\nVerträge bleiben.", .ende, "NOR12036589", lP `pruefe⟩
  | .haftet => ⟨"p-haftet", "Hersteller oder\nImporteur haften ohne\nVerschulden, außer sie\nbeweisen eine\nAusnahme. Bei Sachschäden\ntragen Sie 500 €\nselbst; nichts bei\nSachen, die ein\nUnternehmen vor allem\nim Betrieb verwendet.\nKlagen Sie binnen 3\nJahren ab Kenntnis,\nhöchstens 10 Jahre ab\nVerkauf.", .ende, "NOR12041226", lP `pruefe⟩
  | .haendler => ⟨"p-haendler", "Fragen Sie den Händler\nschriftlich nach\nHersteller, Importeur\noder Lieferant. Nennt\ner keinen in\nangemessener Frist,\nhaftet er selbst.", .ende, "NOR12036589", lP `haftetAls⟩
  | .offen => ⟨"p-offen", "Offen: Ob es ein\nFehler war, ist eine\nWertung. Produkt\naufheben, Fotos,\nRechnung, ärztliche\nBefunde sichern,\nberaten, Frist\nbeachten.", .ende, "NOR12036589", lP `pruefe⟩

def produktDiagramm : Diagramm :=
  zeichnen "Schaden durch ein fehlerhaftes Produkt (Haftung ohne Verschulden).\nUnsicher bei einer Frage? Hersteller anschreiben, beraten." BlattP.kasten produktBaum

/-! ## Bild 14: Amt -/

structure LageM where
  haft : Wertung
  vollziehung : Wertung
  hoechstgericht : Wertung
  laeuft : Wertung
  versaeumt : Wertung
  rechtswidrig : Wertung

inductive BlattM where
  | haft
  | keinAmt
  | hoechst
  | rechtsmittel
  | versaeumt
  | nichts
  | fordern
  | offen
  deriving DecidableEq, Repr

def amtBaum : Baum LageM BlattM :=
  .fragen2 "haft" "Waren Sie in Haft in\neinem Strafverfahren\n(auch U-Haft; nicht\nSchubhaft, Verwaltungs-\nstrafe, Unterbringung),\noder wurden Sie nach\neiner Wiederaufnahme\nfreigesprochen oder\nmilder bestraft?" LageM.haft "NOR40124551" (lT `pruefeArt) .offen
    (.blatt .haft)
    (.fragen3 "voll" "Handelte die Behörde,\ndas Gericht, die\nPolizei oder die\nSchule hoheitlich\n(beim Vollzug der\nGesetze), nicht wie\nein Privater (z. B.\nVermieter)?" LageM.vollziehung "NOR40148282" (lM `pruefe)
      (.fragen2 "hg" "Stammt der Schaden aus\neinem Erkenntnis des\nVfGH, des OGH oder des\nVwGH?" LageM.hoechstgericht "NOR40148283" (lM `pruefe) .offen
        (.blatt .hoechst)
        (.fragen2 "laeuft" "Läuft noch eine Frist\nfür ein Rechtsmittel\noder eine Beschwerde\ngegen den Bescheid\noder Beschluss?" LageM.laeuft "NOR40148283" (lM `rettungspflichtBefreit) .offen
          (.blatt .rechtsmittel)
          (.fragen2 "versaeumt" "Haben Sie ein\nRechtsmittel versäumt,\ndas den Schaden\nverhindert hätte?" LageM.versaeumt "NOR40148283" (lM `vermeidbar) .offen
            (.blatt .versaeumt)
            (.fragen3 "rw" "War das Verhalten\nrechtswidrig und hat\ndie Person schuldhaft\ngehandelt?" LageM.rechtswidrig "NOR40148282" (lM `pruefe)
              (.blatt .fordern) (.blatt .nichts) (.blatt .fordern)))))
      (.blatt .keinAmt) (.blatt .offen))

def BlattM.kasten : BlattM → Kasten
  | .haft => ⟨"m-haft", "Dafür gibt es eine\neigene Entschädigung\n(Bild 15). Die\nAmtshaftung kann\ndaneben bestehen:\nbeides prüfen.", .ende, "NOR40124551", lT `pruefeArt⟩
  | .keinAmt => ⟨"m-privat", "Dann keine\nAmtshaftung.\nVerschulden (Bild 2)\nund Verträge gelten.", .ende, "NOR40148282", lM `pruefe⟩
  | .hoechst => ⟨"m-hoechst", "Daraus gibt es keinen\nErsatz.", .ende, "NOR40148283", lM `pruefe⟩
  | .rechtsmittel => ⟨"m-rm", "Legen Sie das\nRechtsmittel jetzt\nein! Sonst verlieren\nSie Ersatz, soweit es\nden Schaden verhindert\nhätte. Baum Bescheid.", .ende, "NOR40148283", lM `rettungspflichtBefreit⟩
  | .versaeumt => ⟨"m-versaeumt", "Offen: Soweit das\nMittel den Schaden\nverhindert hätte, es\nnicht aussichtslos war\nund Sie sorglos waren,\ngibt es nichts. Lassen\nSie das prüfen; die\nFrist von 3 Jahren\nläuft.", .ende, "NOR40148283", lM `vermeidbar⟩
  | .nichts => ⟨"m-nichts", "So haftet der Staat\nnicht. Lassen Sie es\nprüfen, wenn Sie das\nanders sehen.", .ende, "NOR40148282", lM `pruefe⟩
  | .fordern => ⟨"m-fordern", "Fordern Sie den\nRechtsträger (Bund,\nLand, Gemeinde)\nschriftlich zur\nZahlung auf; das soll\nvor der Klage sein,\nsonst droht ein\nKostenrisiko. Läuft\ndie Frist bald ab,\nklagen Sie trotzdem\nrechtzeitig. Klage\nbeim Landesgericht,\nnur Geld. 3 Jahre ab\nKenntnis.", .ende, "NOR40270761", lM `aufforderungsfristEnde⟩
  | .offen => ⟨"m-offen", "Offen: Fordern Sie den\nRechtsträger\nschriftlich auf und\nlassen Sie prüfen.\nLaufende\nRechtsmittelfristen\nzuerst!", .ende, "NOR40270761", lM `aufforderungsfristEnde⟩

def amtDiagramm : Diagramm :=
  zeichnen "Schaden durch Behörde, Gericht oder Polizei (Amtshaftung). Schubhaft oder Verwaltungsstrafe: hier weiter.\nUnsicher bei einer Frage? Rechtsmittel einlegen und rasch beraten." BlattM.kasten amtBaum

/-! ## Bild 15: Haft -/

structure LageH where
  frei : Wertung
  wieder : Wertung
  gesetzwidrig : Wertung

inductive BlattH where
  | frei
  | wieder
  | gesetzwidrig
  | nein
  | offen
  deriving DecidableEq, Repr

def haftBaum : Baum LageH BlattH :=
  .fragen3 "frei" "Wurden Sie nach der\nHaft freigesprochen\noder das Verfahren\neingestellt (nicht\ndurch Diversion)?" LageH.frei "NOR40124551" (lT `ungerechtfertigt)
    (.blatt .frei)
    (.fragen3 "wieder" "Wurden Sie nach einer\nWiederaufnahme (oder\nErneuerung)\nfreigesprochen, außer\nVerfolgung gesetzt\noder milder bestraft?" LageH.wieder "NOR40124551" (lT `wiederaufnahmeErfuellt)
      (.blatt .wieder)
      (.fragen3 "gw" "War die Festnahme oder\nHaft gesetzwidrig (z.\nB. ohne Grund oder zu\nlang)?" LageH.gesetzwidrig "NOR40124551" (lT `gesetzwidrigWirksam)
        (.blatt .gesetzwidrig) (.blatt .nein) (.blatt .offen))
      (.blatt .offen))
    (.blatt .offen)

def BlattH.kasten : BlattH → Kasten
  | .frei => ⟨"h-frei", "Grundsätzlich Ersatz:\n20 bis 50 € je Tag für\ndie Haft, dazu\nSchäden wie\nentgangenen Verdienst.\nKein Ersatz für\nangerechnete Tage;\nAusnahmen und Kürzung\n(Verdacht, Mitschuld)\nmöglich. Frist 3\nJahre ab Kenntnis,\nnie vor 1 Jahr nach\nRechtskraft. Zuerst\nFinanzprokuratur\nauffordern.", .ende, "NOR40124553", lT `pruefeArt⟩
  | .wieder => ⟨"h-wieder", "Ersatz möglich: 20 bis\n50 € je Hafttag und\nandere Schäden.\nAusnahmen und Kürzung\nmöglich. Frist 3\nJahre ab Kenntnis, nie\nvor 1 Jahr nach\nRechtskraft. Zuerst\nFinanzprokuratur\nauffordern.", .ende, "NOR40124553", lT `wiederaufnahmeErfuellt⟩
  | .gesetzwidrig => ⟨"h-gw", "Ersatz: 20 bis 50 € je\nHafttag und andere\nSchäden, auch ohne\nFreispruch. Kürzung\nwegen Mitschuld nur,\nwenn das Grundrecht\nauf Freiheit nicht\nverletzt wurde. Kein\nErsatz für angerech-\nnete Tage.\nFrist 3 Jahre ab\nKenntnis, nie vor 1\nJahr nach Rechtskraft.\nZuerst\nFinanzprokuratur\nauffordern.", .ende, "NOR40124553", lT `gesetzwidrigWirksam⟩
  | .nein => ⟨"h-nein", "So gibt es keine\nHaftentschädigung\n(auch nicht nach\nDiversion). Prüfen Sie\ndie Amtshaftung (Bild\n14) und lassen Sie\nsich beraten.", .ende, "NOR40124551", lT `pruefeArt⟩
  | .offen => ⟨"h-offen", "Offen: Machen Sie den\nAnspruch trotzdem\nbeim Bund\n(Finanzprokuratur)\ngeltend und lassen Sie\nsich beraten. Frist 3\nJahre ab Kenntnis.", .ende, "NOR40057732", lT `pruefeArt⟩

def haftDiagramm : Diagramm :=
  zeichnen "Haft im Strafverfahren: Haftentschädigung (StEG), ab 2011 begonnene Haft.\nSchubhaft, Verwaltungsstrafe, Unterbringung oder frühere Haft: rasch beraten." BlattH.kasten haftBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Ohne Ausnahme für Insassen und unbefugte Benützer folgt Bild 11 dem Modell `pruefe` für jeden Unfall und jede Entlastung, wenn jede Frage die Tatsache des Modells beantwortet:
nicht anwendbar und ‚haftet‘ genau wie das Modell; ‚haftet nicht‘ nur, wenn auch das Modell die Ersatzpflicht ausschließt (nur über das Beispiel des § 9 Abs 2); offen bleibt allein der Fall eines sonst
unabwendbaren Ereignisses, den das Modell ausschließt. -/
theorem sonder_kfz_wie_modell (u : EKHG.Haftung.Unfall) (e : EKHG.Haftung.Entlastung) :
    let l : LageK := ⟨.ofBool (EKHG.Haftung.anwendbar u), .nein, .nein, .ofBool (!e.fehlerOderVersagen),
      .ofBool e.verhaltenGeschaedigterDritterOderTier, .ofBool e.gebotenSorgfaltBeachtet, .ofBool e.ausserordentlicheBetriebsgefahr, .ofBool e.sonstUnabwendbar⟩
    (auswerten l kfzBaum = .nicht ↔ EKHG.Haftung.pruefe u e = .nichtAnwendbar) ∧
    (auswerten l kfzBaum = .haftet ↔ EKHG.Haftung.pruefe u e = .haftet) ∧
    (auswerten l kfzBaum = .frei → EKHG.Haftung.pruefe u e = .ausgeschlossen) ∧
    (auswerten l kfzBaum = .offen → e.sonstUnabwendbar = true ∧ EKHG.Haftung.pruefe u e = .ausgeschlossen) := by
  intro l
  unfold l EKHG.Haftung.pruefe EKHG.Haftung.haftungAusgeschlossen EKHG.Haftung.unabwendbar
  obtain ⟨a, b, c, d, f⟩ := e
  cases EKHG.Haftung.anwendbar u <;> cases a <;> cases b <;> cases c <;> cases d <;> cases f <;> decide

/-- **Satz:** Ohne Ursache beim Verletzten, einem Dritten oder einem Tier führt das Bild nie zu ‚haftet nicht‘: bei fehlender Fehlerfreiheit oder ohne sonst unabwendbares Ereignis haftet der Halter, sonst ist es offen. -/
theorem sonder_kfz_ohne_aeussere_ursache (s g x : Wertung) :
    auswerten ⟨.ja, .nein, .nein, .ja, .nein, s, g, x⟩ kfzBaum = (if x = .nein then .haftet else .offen) ∧
    auswerten ⟨.ja, .nein, .nein, .nein, .ja, .ja, .nein, x⟩ kfzBaum = .haftet := by
  cases s <;> cases g <;> cases x <;> decide

/-- **Satz:** Der Kasten für Insassen folgt `insasseAusgenommen`: nur bei Verletzung oder Tod Beförderter, nicht bei Sachschäden; der Kasten für Benützer ohne Willen des Halters folgt `benuetzer`. -/
theorem sonder_kfz_ausnahmen_wie_modell (w t : Bool) (e : Wertung) :
    (auswerten ⟨.ja, .ofBool (EKHG.Haftung.insasseAusgenommen .verletzung true w t), .nein, e, .nein, .nein, .nein, .nein⟩ kfzBaum = .insasse ↔ w = true ∨ t = true) ∧
    EKHG.Haftung.insasseAusgenommen .sache true w t = false ∧
    (auswerten ⟨.ja, .nein, .ja, e, .nein, .nein, .nein, .nein⟩ kfzBaum = .benuetzer ∧ (EKHG.Haftung.benuetzer true false t).benuetzerAnStelleDesHalters = true) := by
  cases w <;> cases t <;> cases e <;> decide

/-- **Satz:** Die Beträge in den Kästen sind die des Modells (§§ 15, 16 EKHG, § 2 PHG, § 5 StEG). -/
theorem sonder_zahlen_wie_modell :
    EKHG.Haftung.kapitalHoechstCent = 2130000 * 100 ∧ EKHG.Haftung.sachHoechstCent = 1340000 * 100 ∧
    EKHG.Haftung.gesamtHoechstPersonenCent = 6450000 * 100 ∧ EKHG.Haftung.rentenHoechstCent = 140000 * 100 ∧ PHG.Haftung.selbstbehaltCent = 500 * 100 ∧
    PHG.Haftung.erloeschensfristJahre = 10 ∧ StEG.Hoehe.mindestProTagCent = 20 * 100 ∧ StEG.Hoehe.hoechstProTagCent = 50 * 100 := by
  decide

/-- **Satz:** Bild 12 sagt ‚verloren‘ genau dann, wenn `anzeigeVerlust` bei abgelaufener Frist ‚ja‘ ergibt, und ‚offen‘ bei offener Ausnahme. -/
theorem sonder_anzeige_wie_modell (a : Wertung) :
    (auswerten ⟨.nein, .ja, a⟩ anzeigeBaum = .verloren ↔ EKHG.Haftung.anzeigeVerlust false a .nein = .ja) ∧
    (auswerten ⟨.nein, .ja, a⟩ anzeigeBaum = .ausnahme ↔ EKHG.Haftung.anzeigeVerlust false a .nein = .nein) ∧
    (auswerten ⟨.nein, .ja, a⟩ anzeigeBaum = .offen ↔ EKHG.Haftung.anzeigeVerlust false a .nein = .offen) ∧
    (auswerten ⟨.ja, .ja, a⟩ anzeigeBaum = .gewahrt ∧ EKHG.Haftung.anzeigeVerlust true a a = .nein) := by
  cases a <;> decide

/-- **Satz:** Die Sachschaden-Ausnahme im Produktbild entspricht `sachschadenErsatz`: Wer als Unternehmen oder bis 500 Euro nichts bekommt, landet im Ausnahmekasten; wird mehr ersetzt, kommt er weiter. -/
theorem sonder_produkt_wie_modell (schaden : Nat) (u : Bool) :
    (auswerten ⟨.nein, .nein, .ja, .ofBool (decide (PHG.Haftung.sachschadenErsatz schaden u = 0)), .nein, .ja, .ja⟩ produktBaum = .sachausnahme ↔
      PHG.Haftung.sachschadenErsatz schaden u = 0) ∧
    (auswerten ⟨.nein, .ja, .nein, .nein, .nein, .ja, .ja⟩ produktBaum = .haftet) ∧
    (auswerten ⟨.nein, .ja, .nein, .nein, .nein, .ja, .nein⟩ produktBaum = .haendler ∧ PHG.Haftung.haftetAls .haendler false false = true) := by
  refine ⟨?_, rfl, rfl, rfl⟩
  by_cases h : PHG.Haftung.sachschadenErsatz schaden u = 0
  · rw [decide_eq_true h]; exact ⟨fun _ => h, fun _ => rfl⟩
  · rw [decide_eq_false h]; exact ⟨fun hh => absurd hh (by decide), fun hh => absurd hh h⟩

/-- **Satz:** Bild 14 über alle Antworten: welche Kästen wann erreicht werden. -/
theorem sonder_amt_kaesten (h v g l s r : Wertung) :
    let b := auswerten ⟨h, v, g, l, s, r⟩ amtBaum
    (b = .haft ↔ h = .ja) ∧ (b = .keinAmt ↔ h = .nein ∧ v = .nein) ∧ (b = .hoechst ↔ h = .nein ∧ v = .ja ∧ g = .ja) ∧
    (b = .rechtsmittel ↔ h = .nein ∧ v = .ja ∧ g = .nein ∧ l = .ja) ∧ (b = .versaeumt ↔ h = .nein ∧ v = .ja ∧ g = .nein ∧ l = .nein ∧ s = .ja) ∧
    (b = .nichts ↔ h = .nein ∧ v = .ja ∧ g = .nein ∧ l = .nein ∧ s = .nein ∧ r = .nein) ∧
    (b = .fordern ↔ h = .nein ∧ v = .ja ∧ g = .nein ∧ l = .nein ∧ s = .nein ∧ r ≠ .nein) := by
  cases h <;> cases v <;> cases g <;> cases l <;> cases s <;> cases r <;> decide

/-- **Satz:** Die festen Ausschlüsse des Amtsbildes sind die des Modells (keine Vollziehung, Höchstgericht, nicht rechtswidrig). -/
theorem sonder_amt_modell (schaden : Nat) :
    AHG.Haftung.pruefe ⟨false, true, .leicht, schaden, 0, false, .offen, .offen, false⟩ = .keineVollziehung ∧
    AHG.Haftung.pruefe ⟨true, true, .leicht, schaden, 0, false, .offen, .offen, true⟩ = .hoechstgerichtlichesErkenntnis ∧
    AHG.Haftung.pruefe ⟨true, false, .leicht, schaden, 0, false, .offen, .offen, false⟩ = .nichtRechtswidrig := by
  refine ⟨rfl, rfl, rfl⟩

/-- Sachverhalt des Haftbildes im Modell: inländische Haft wegen Verdachts, ohne die Ausschlussgründe des § 3 Abs 1 Z 2 bis 4. -/
def haftLage (ausgang : StEG.Anspruch.Ausgang) (neu : StEG.Anspruch.Neuentscheidung) (gw : Wertung) : StEG.Anspruch.Lage :=
  { inlaendischeStelle := true, freiheitsentzug := true, gesetzwidrig := gw, bindend := false, verdacht := true, inlaendischeEntscheidung := true,
    ausgang := ausgang, neuentscheidung := neu, ermaechtigungZurueck := false, zurechnungsunfaehig := false, gesetzesaenderung := false,
    haftzeit := .strafhaft }

/-- Steht in diesem Fall des Modells ein Anspruch dem Grunde nach fest? -/
def istAnspruch : StEG.Anspruch.ArtErgebnis → Bool
  | .anspruch _ => true
  | _ => false

/-- **Satz:** Die Kästen des Haftbildes folgen `pruefeArt`: Freispruch, Wiederaufnahme und Gesetzwidrigkeit führen zum Anspruch dem Grunde nach, Diversion nicht, ohne alle drei gibt es nichts. -/
theorem sonder_haft_wie_modell (w g : Wertung) :
    (auswerten ⟨.ja, w, g⟩ haftBaum = .frei ∧
      istAnspruch (StEG.Anspruch.pruefeArt (haftLage .freispruch .keine g) .ungerechtfertigt) = true) ∧
    (auswerten ⟨.nein, .ja, g⟩ haftBaum = .wieder ∧
      istAnspruch (StEG.Anspruch.pruefeArt (haftLage .sonstiger .freispruchOderAusserVerfolgung g) .wiederaufnahme) = true) ∧
    (auswerten ⟨.nein, .nein, g⟩ haftBaum = .gesetzwidrig ↔
      istAnspruch (StEG.Anspruch.pruefeArt (haftLage .sonstiger .keine g) .gesetzwidrig) = true) ∧
    (auswerten ⟨.nein, .nein, g⟩ haftBaum = .offen ↔ StEG.Anspruch.pruefeArt (haftLage .sonstiger .keine g) .gesetzwidrig = .offen) ∧
    (auswerten ⟨.nein, .nein, g⟩ haftBaum = .nein ↔
      StEG.Anspruch.pruefeArt (haftLage .sonstiger .keine g) .gesetzwidrig = .nichtErfuellt ∧
      StEG.Anspruch.pruefeArt (haftLage .sonstiger .keine g) .ungerechtfertigt = .nichtErfuellt ∧
      StEG.Anspruch.pruefeArt (haftLage .sonstiger .keine g) .wiederaufnahme = .nichtErfuellt) ∧
    StEG.Anspruch.pruefeArt (haftLage .diversion .keine g) .ungerechtfertigt = .ausgeschlossen .diversion := by
  cases w <;> cases g <;> decide

/-- **Satz:** Bild 14: Wer ein Rechtsmittel versäumt hat, landet im Offen-Kasten; dort sagt auch das Modell ‚Rettungspflicht offen‘, solange Aussicht und Sorgfalt nicht feststehen. -/
theorem sonder_amt_wie_modell (schaden : Nat) (h : 0 < schaden) :
    auswerten ⟨.nein, .ja, .nein, .nein, .ja, .ja⟩ amtBaum = .versaeumt ∧
    AHG.Haftung.pruefe ⟨true, true, .leicht, schaden, schaden, false, .offen, .offen, false⟩ = .rettungspflichtOffen := by
  refine ⟨rfl, ?_⟩
  have h0 : (schaden == 0) = false := by simp; omega
  simp [AHG.Haftung.pruefe, AHG.Haftung.vermeidbar, AHG.Haftung.rettungspflichtBefreit, Grundlagen.Wertung.Wertung.oder,
    Grundlagen.Wertung.Wertung.nicht, Grundlagen.Wertung.Wertung.ofBool, h0, ABGB.Schadenersatz.Verschuldensgrad.istVerschulden]

/-! ## Pflichtsätze -/

theorem sonder_offen_sichtbar :
    offeneGezeichnet BlattK.kasten [kfzBaum] = true ∧ offeneGezeichnet BlattA.kasten [anzeigeBaum] = true ∧
    offeneGezeichnet BlattP.kasten [produktBaum] = true ∧ offeneGezeichnet BlattM.kasten [amtBaum] = true ∧ offeneGezeichnet BlattH.kasten [haftBaum] = true := by
  decide +kernel

theorem sonder_verlinkt :
    alleKnotenVerlinkt kfzDiagramm = true ∧ alleKnotenVerlinkt anzeigeDiagramm = true ∧ alleKnotenVerlinkt produktDiagramm = true ∧
    alleKnotenVerlinkt amtDiagramm = true ∧ alleKnotenVerlinkt haftDiagramm = true := by
  decide +kernel

theorem sonder_wohlgeformt :
    kfzDiagramm.Wohlgeformt ∧ anzeigeDiagramm.Wohlgeformt ∧ produktDiagramm.Wohlgeformt ∧ amtDiagramm.Wohlgeformt ∧ haftDiagramm.Wohlgeformt := by
  decide +kernel

theorem sonder_blaetter_erreichbar :
    [(⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : LageK), ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .ja, .ja, .ja, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .ja, .nein, .nein, .nein, .ja⟩].map (auswerten · kfzBaum) =
      [.nicht, .insasse, .benuetzer, .frei, .haftet, .offen, .offen] ∧
    [(⟨.ja, .nein, .nein⟩ : LageA), ⟨.nein, .nein, .nein⟩, ⟨.nein, .ja, .ja⟩, ⟨.nein, .ja, .nein⟩, ⟨.nein, .ja, .offen⟩].map (auswerten · anzeigeBaum) =
      [.gewahrt, .jetzt, .ausnahme, .verloren, .offen] ∧
    [(⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ : LageP), ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .nein, .ja, .ja, .nein, .nein, .nein⟩, ⟨.nein, .ja, .nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .ja, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .ja, .nein, .nein, .nein, .ja, .ja⟩, ⟨.nein, .ja, .nein, .nein, .nein, .ja, .nein⟩, ⟨.nein, .ja, .nein, .nein, .nein, .offen, .nein⟩].map (auswerten · produktBaum) =
      [.neuesRecht, .keinSchaden, .sachausnahme, .erloschen, .keinFehler, .haftet, .haendler, .offen] ∧
    [(⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ : LageM), ⟨.nein, .nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .ja, .ja, .nein, .nein, .ja⟩,
      ⟨.nein, .ja, .nein, .ja, .nein, .ja⟩, ⟨.nein, .ja, .nein, .nein, .ja, .ja⟩, ⟨.nein, .ja, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .ja, .nein, .nein, .nein, .ja⟩, ⟨.nein, .offen, .nein, .nein, .nein, .nein⟩].map (auswerten · amtBaum) =
      [.haft, .keinAmt, .hoechst, .rechtsmittel, .versaeumt, .nichts, .fordern, .offen] ∧
    [(⟨.ja, .nein, .nein⟩ : LageH), ⟨.nein, .ja, .nein⟩, ⟨.nein, .nein, .ja⟩, ⟨.nein, .nein, .nein⟩, ⟨.offen, .nein, .nein⟩].map (auswerten · haftBaum) =
      [.frei, .wieder, .gesetzwidrig, .nein, .offen] := by
  decide

end AustrianLawLean.ABGB.DiagrammSchadenSonder
