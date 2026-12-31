import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.FAGG.Geltungsbereich
import AustrianLawLean.FAGG.Verbraucherkauf
import AustrianLawLean.FAGG.OnlineRuecktritt

/-!
# Entscheidungsbaum ‚Online oder an der Haustür gekauft: Rücktritt‘

Vier Bilder: (1) ob das FAGG gilt und (2) ob eine Ausnahme des § 18 greift (§§ 1, 11, 18 FAGG, `NOR40279239`, `NOR40162337`, `NOR40245435`); (3) bis wann (§§ 11 bis 13, `NOR40162338`, `NOR40162339`);
(4) was der Rücktritt kostet (§§ 14, 15, `NOR40245433`, `NOR40162341`). Stand 29. Dezember 2026. Der Rücktritt nach § 3 KSchG bleibt bei den ‚Abläufen‘.

## Befunde

* **Befund:** Für alle Ausnahmen des § 18 sagt das Bild dasselbe wie `FAGG.Verbraucherkauf.hatRuecktrittsrecht` (`ruecktritt_ausnahmen_wie_modell`).
* **Befund:** Kommt die Belehrung erst später, ist der Rücktritt erst zu spät, wenn seit Erhalt (oder Vertrag) und seit der Belehrung mehr als 14 Tage vergangen sind (`ruecktritt_frist_spaeter`).

## Zweifel

* Die Frage nach Haus, Reise, Finanz, Gesundheit und so weiter fasst § 1 Abs 2 zusammen; ob ein Fall darunter fällt, beurteilt die Antwort, nicht der Baum.
* Beim Ausflug fragt das Bild nicht, ob er ‚unerbeten‘ war (siehe `FAGG.Verbraucherkauf.unterDruck`).
* Ob die Firma ein organisiertes Fernabsatzsystem hat (§ 3 Z 2), ist eine Frage des Einzelfalls; bei ‚nein‘ endet das Bild mit ‚offen‘.
* Die 50-Euro-Grenze gilt nur außerhalb von Geschäftsräumen (§ 1 Abs 2 Z 1); was dann aus § 3 KSchG folgt, zeigt die Seite ‚Abläufe‘.
* Bei der Verzögerung der Information (§ 12 Abs 2) nimmt das Bild an, dass sie innerhalb eines Jahres kommt; sonst läuft die lange Frist.

## Nicht modelliert

* Finanzdienstleistungen (§§ 18a bis 18d; das Bild sagt dort nur ‚eigene Regeln‘), Verträge vor dem 13. Juni 2014, die Zahlungen bei Dienstleistungen nach Rücktritt (§ 16), mehrere Lieferungen derselben Bestellung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 11 bis 15, 18 FAGG als Entscheidungsbaum | `ruecktritt_ausnahmen_wie_modell`, `ruecktritt_frist_spaeter`, `ruecktritt_kosten_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.FAGG.DiagrammRuecktritt

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Verbraucherkauf (RuecktrittsAusnahme AbschlussOrt)

/-! ## Erstes Bild: Gibt es ein Rücktrittsrecht? -/

/-- Wo wurde der Vertrag geschlossen (§ 3 Z 1, 2)? -/
inductive Ort where
  | fernabsatz
  | haustuer
  | geschaeft
  /-- Außerhalb angesprochen oder Angebot gemacht, dann im Geschäft (§ 3 Z 1 lit b, c). -/
  | angesprochen
  | unklar
  deriving DecidableEq, Repr

inductive Art where
  | ware
  | dienst
  | digital
  | unklar
  deriving DecidableEq, Repr

/-- Was man über den Vertrag weiß. -/
structure Lage where
  privatBeimUnternehmen : Wertung
  ort : Ort
  /-- Fernabsatz: organisiertes Vertriebs- oder Dienstleistungssystem (§ 3 Z 2)? -/
  system : Wertung
  /-- Ein Bereich aus § 1 Abs 2 oder Personenbeförderung? -/
  ausgenommenerBereich : Wertung
  hoechstens50 : Wertung
  art : Art
  /-- Ware: Maßanfertigung, geöffnete Hygiene-Versiegelung oder Preis mit Börsenschwankung? -/
  wareEmpfindlich : Wertung
  /-- Ware: verderblich, vermischt, Siegel von Aufnahmen oder Software geöffnet, Einzelzeitung? -/
  wareSonst : Wertung
  /-- Ware: öffentliche Versteigerung oder Alkohol mit schwankendem Marktwert, Lieferung frühestens nach 30 Tagen? -/
  wareSonder : Wertung
  /-- Dienst mit festem Termin (§ 18 Abs 1 Z 10)? -/
  termin : Wertung
  /-- Reparaturbesuch bestellt und mit Zustimmung vollständig erbracht (§ 18 Abs 1 Z 1 lit b)? -/
  reparaturbesuch : Wertung
  /-- Dienst vollständig erbracht, mit Zustimmung und Bestätigung? -/
  vollErbracht : Wertung
  /-- Dringende Reparatur auf Ruf, nur das Verlangte? -/
  notReparatur : Wertung
  digitalGestartet : Wertung
  /-- Unerbetener Besuch unter Druck (§ 18 Abs 4)? -/
  druck : Wertung

inductive Blatt where
  | keinVerbraucher
  | imGeschaeft
  | andereRegeln
  | bagatelle
  | einzelbestellung
  | gilt
  | ja
  | jaDruck
  | ausnahme
  | ausnahmeReparatur
  | nachfragen
  deriving DecidableEq, Repr

def linkGeltung : String := docs `AustrianLawLean.FAGG.Geltungsbereich `AustrianLawLean.FAGG.Geltungsbereich.anwendung
def linkAusnahme : String := docs `AustrianLawLean.FAGG.Verbraucherkauf `AustrianLawLean.FAGG.Verbraucherkauf.ausnahmeGreift

/-- Ausnahme, die bei unerbetenem Besuch oder Ausflug unter Druck (nur außerhalb von Geschäftsräumen) nicht gilt: Fragt nach dem Druck. -/
def empfindlich (idD : String) : Baum Lage Blatt :=
  .fragen2 idD "Ungebetener Besuch oder Verkaufsausflug\nUND: trotz Aufkleber, 20 bis 7 Uhr,\nSonn- oder Feiertag, am selben Tag über\n250 € gezahlt oder verbotene Werbung?" Lage.druck "NOR40245435" linkAusnahme .nachfragen
    (.blatt .jaDruck) (.blatt .ausnahme)

def ausnahmeBaum : Baum Lage Blatt :=
  .frage { id := "art", text := "Was haben Sie gekauft oder\nbestellt?", zahl := 4
           antwort := fun i => if i = 0 then "eine Sache" else if i = 1 then "eine Dienst-\nleistung\n(auch Abo,\nCloud)" else if i = 2 then "einmaliger\nDownload\noder Stream" else "weiß nicht"
           wert := fun l => match l.art with | .ware => 0 | .dienst => 1 | .digital => 2 | .unklar => 3
           nor := "NOR40245435", url := linkAusnahme } fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "w1" "Maßgefertigt, Hygieneware mit\ngeöffnetem Siegel, oder Preis\nvom Börsenkurs abhängig?" Lage.wareEmpfindlich "NOR40245435" linkAusnahme .nachfragen
        (empfindlich "dr1")
        (.fragen2 "w2" "Schnell verderblich, untrennbar ver-\nmischt, Software- oder CD-Siegel offen\noder eine einzelne Zeitung?" Lage.wareSonst "NOR40245435" linkAusnahme .nachfragen
          (.blatt .ausnahme)
          (.fragen2 "w3" "Öffentliche Versteigerung vor Ort\n(nicht eBay), oder Wein mit schwan-\nkendem Marktwert, Lieferung erst\nnach 30 Tagen?" Lage.wareSonder "NOR40245435" linkAusnahme .nachfragen
            (.blatt .ausnahme) (.blatt .ja)))
    | ⟨1, _⟩ => .fragen2 "d1" "Mit festem Termin: Hotel, Mietauto,\nFreizeit, Essen oder Transport?" Lage.termin "NOR40245435" linkAusnahme .nachfragen
        (.blatt .ausnahme)
        (.fragen2 "d3" "Dringende Reparatur, zu der Sie den\nBetrieb gerufen haben?" Lage.notReparatur "NOR40245435" linkAusnahme .nachfragen
          (.blatt .ausnahmeReparatur)
          (.fragen2 "d4" "Haben Sie den Betrieb für eine Repa-\nratur ins Haus gerufen, und ist sie\nmit Ihrer Zustimmung ganz fertig?" Lage.reparaturbesuch "NOR40245435" linkAusnahme .nachfragen
            (.blatt .ausnahme)
            (.fragen2 "d2" "Ganz erledigt, nachdem Sie (bei\nZahlung) zugestimmt und bestätigt\nhaben, dass Sie dann nicht mehr\nzurücktreten können?" Lage.vollErbracht "NOR40245435" linkAusnahme .nachfragen
              (empfindlich "dr2") (.blatt .ja))))
    | ⟨2, _⟩ => .fragen2 "g1" "Schon gestartet, und Sie haben\nzugestimmt, den Verlust bestätigt\nund eine Bestätigung bekommen?" Lage.digitalGestartet "NOR40245435" linkAusnahme .nachfragen
        (.blatt .ausnahme) (.blatt .ja)
    | ⟨_, _⟩ => .blatt .nachfragen

def nachBereich (auswaerts : Bool) : Baum Lage Blatt :=
  .fragen2 (if auswaerts then "ab" else "fb") "Geht es um Kauf oder Miete von Haus\nbzw. Wohnung, Neubau, großen Umbau,\nPauschalreise, Fahrkarte, Bank, Glücks-\nspiel, Arzt, Pflege, Automat oder\nLebensmittel auf festen Touren?" Lage.ausgenommenerBereich "NOR40279239" linkGeltung .nachfragen
    (.blatt .andereRegeln)
    (if auswaerts then
      .fragen2 "50" "Zahlen Sie höchstens 50 Euro?" Lage.hoechstens50 "NOR40279239" linkGeltung .nachfragen
        (.blatt .bagatelle) (.blatt .gilt)
     else .blatt .gilt)

def nachFern : Baum Lage Blatt :=
  .fragen2 "sys" "Verkauft die Firma regelmäßig so\n(Onlineshop, Telefonverkauf, Katalog)?\nNicht: einzelne Bestellung per E-Mail." Lage.system "NOR40162337" linkAusnahme .nachfragen
    (nachBereich false) (.blatt .einzelbestellung)

def baum : Baum Lage Blatt :=
  .fragen2 "wer" "Haben Sie als Privatperson bei\neinem Unternehmen gekauft?" Lage.privatBeimUnternehmen "NOR40279239" linkGeltung .nachfragen
    (.frage { id := "ort", text := "Wo haben Sie den Vertrag\ngeschlossen?", zahl := 5
              antwort := fun i => if i = 0 then "online,\nTelefon,\nPost" else if i = 1 then "Haustür,\nStraße,\nAusflug" else if i = 2 then "im Geschäft,\nich kam von\nselbst" else if i = 3 then "draußen an-\ngesprochen,\ndann im\nGeschäft" else "weiß nicht"
              wert := fun l => match l.ort with | .fernabsatz => 0 | .haustuer => 1 | .geschaeft => 2 | .angesprochen => 3 | .unklar => 4
              nor := "NOR40162337", url := linkAusnahme } fun i =>
      match i with
      | ⟨0, _⟩ => nachFern
      | ⟨1, _⟩ => nachBereich true
      | ⟨2, _⟩ => .blatt .imGeschaeft
      | ⟨3, _⟩ => nachBereich true
      | ⟨_, _⟩ => .blatt .nachfragen)
    (.blatt .keinVerbraucher)

def Blatt.kasten : Blatt → Kasten
  | .keinVerbraucher => ⟨"kein-v", "Dieses Rücktrittsrecht gilt nicht.\nZwischen Unternehmen oder zwischen\nPrivaten gelten andere Regeln.", .ende, "NOR40279239", linkGeltung⟩
  | .imGeschaeft => ⟨"geschaeft", "Offen: Dieses Rücktrittsrecht gilt\nnicht im Geschäft. Kamen Sie mit einer\nWerbefahrt hin, kann das Konsumenten-\nschutzgesetz helfen. Bei Mangel gibt es\nGewährleistung.", .ende, "NOR40162337", linkAusnahme⟩
  | .andereRegeln => ⟨"andere", "Offen: Dafür gelten eigene Regeln.\nErklären Sie vorsorglich den Rücktritt\nund fragen Sie rasch eine Beratung.", .ende, "NOR40279239", linkGeltung⟩
  | .bagatelle => ⟨"bagatelle", "Offen: Dieses Gesetz gilt nicht. Bei\nHaustürgeschäften kann das Konsumenten-\nschutzgesetz helfen, siehe Seite\n„Abläufe“.", .ende, "NOR40279239", linkGeltung⟩
  | .einzelbestellung => ⟨"einzel", "Offen: Bei einer einzelnen Bestellung\ngilt das Gesetz oft nicht. Erklären Sie\nvorsorglich den Rücktritt und fragen\nSie eine Beratung.", .ende, "NOR40162337", linkAusnahme⟩
  | .gilt => ⟨"gilt", "Das Gesetz gilt. Weiter im zweiten\nBild: Ist Ihr Kauf ausgenommen?", .ende, "NOR40279239", linkGeltung⟩
  | .ja => ⟨"ja", "Ja, Sie können ohne Grund zurück-\ntreten. Bis wann: drittes Bild.", .ende, "NOR40162337", linkAusnahme⟩
  | .jaDruck => ⟨"ja-druck", "Ja, die Ausnahme gilt hier nicht.\nSie können zurücktreten. Bis wann:\ndrittes Bild.", .ende, "NOR40245435", linkAusnahme⟩
  | .ausnahme => ⟨"ausnahme", "Nein, für diesen Fall gibt es kein\ngesetzliches Rücktrittsrecht. Prüfen\nSie Storno-Bedingungen. Bei einem\nMangel bleibt die Gewährleistung.", .ende, "NOR40245435", linkAusnahme⟩
  | .ausnahmeReparatur => ⟨"ausnahme-rep", "Nein, für die verlangte Reparatur.\nFür zusätzliche Arbeit oder Teile,\ndie nicht nötig waren, gilt das nicht.", .ende, "NOR40245435", linkAusnahme⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Erklären Sie vorsorglich jetzt\nden Rücktritt, schriftlich und mit\nNachweis, und fragen Sie dann eine\nBeratung.", .ende, "NOR40162337", linkAusnahme⟩

/-! ## Zweites Bild: Bis wann? -/

/-- Wann kam die Belehrung? -/
inductive Belehrung where
  | rechtzeitig
  | spaeter
  | nie
  | unklar
  deriving DecidableEq, Repr

structure LageF where
  belehrung : Belehrung
  /-- Ist die Frist (nach der Verschiebung an freien Tagen) vorbei? -/
  vorbei : Wertung

inductive BlattF where
  | jetzt
  | vorbei
  | nachfragen
  deriving DecidableEq, Repr

def linkFrist : String := docs `AustrianLawLean.FAGG.Ruecktrittsfrist `AustrianLawLean.FAGG.Ruecktrittsfrist.rechtzeitig

def fristBaum : Baum LageF BlattF :=
  .frage { id := "belehrt", text := "Wurden Sie über das Rücktrittsrecht\nbelehrt?", zahl := 4
           antwort := fun i => if i = 0 then "ja,\nbeim Kauf" else if i = 1 then "erst\nspäter" else if i = 2 then "nie" else "weiß\nnicht"
           wert := fun l => match l.belehrung with | .rechtzeitig => 0 | .spaeter => 1 | .nie => 2 | .unklar => 3
           nor := "NOR40162338", url := linkFrist } fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "v1" "Sind mehr als 14 Tage vergangen?\nWare: seit Erhalt (mehrere Pakete: dem\nletzten; Liefer-Abo: dem ersten). Sonst:\nseit Vertrag. (Letzter Tag frei: bis zum\nnächsten Werktag.)" LageF.vorbei "NOR40162337" linkFrist .nachfragen
        (.blatt .vorbei) (.blatt .jetzt)
    | ⟨1, _⟩ => .fragen2 "v2" "Sind seit der Belehrung UND seit\nErhalt (sonst: Vertrag) jeweils mehr\nals 14 Tage vergangen? (Belehrung\nerst nach mehr als einem Jahr:\nwählen Sie „nie“.)" LageF.vorbei "NOR40162338" linkFrist .nachfragen
        (.blatt .vorbei) (.blatt .jetzt)
    | ⟨2, _⟩ => .fragen2 "v3" "Sind mehr als ein Jahr und 14 Tage\nvergangen, ab Erhalt (Ware) oder\nVertrag (sonst)?" LageF.vorbei "NOR40162338" linkFrist .nachfragen
        (.blatt .vorbei) (.blatt .jetzt)
    | ⟨_, _⟩ => .blatt .nachfragen

def BlattF.kasten : BlattF → Kasten
  | .jetzt => ⟨"jetzt", "Treten Sie jetzt zurück: formlos,\nam besten schriftlich. Es reicht,\ndass Sie die Erklärung rechtzeitig\nabschicken. Nachweis aufheben.", .ende, "NOR40162339", linkFrist⟩
  | .vorbei => ⟨"vorbei", "Der Rücktritt ist zu spät. Manche\nHändler erlauben länger (AGB lesen).\nPrüfen Sie auch Mangel (Gewähr-\nleistung) oder Kündigung.", .ende, "NOR40162337", linkFrist⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Rechnen Sie mit dem früheren\nTag und erklären Sie den Rücktritt\nsofort.", .ende, "NOR40162337", linkFrist⟩

/-! ## Drittes Bild: Was kostet der Rücktritt? -/

structure LageK where
  ware : Wertung
  /-- An der Haustür gekauft, gleich in die Wohnung geliefert und zu sperrig für die Post (§ 15 Abs 3)? -/
  sperrig : Wertung
  /-- Holt der Händler ab, zahlt er die Rücksendung, oder hat er nicht über die Kosten informiert? -/
  kostenlos : Wertung
  /-- Mehr benutzt als zum Prüfen, und über das Rücktrittsrecht belehrt? -/
  genutzt : Wertung

inductive BlattK where
  | keineWare
  | abholen
  | abholenWert
  | gratis
  | gratisWert
  | zahlen
  | zahlenWert
  | nachfragen
  deriving DecidableEq, Repr

def linkKosten (n : Lean.Name) : String := docs `AustrianLawLean.FAGG.Verbraucherkauf (`AustrianLawLean.FAGG.Verbraucherkauf ++ n)

def genutztFrage (id : String) (ja nein : BlattK) : Baum LageK BlattK :=
  .fragen2 id "Haben Sie die Ware mehr benutzt als\nzum Ansehen und Ausprobieren, und\nwurden Sie belehrt?" LageK.genutzt "NOR40162341" (linkKosten `wertersatzMoeglich) .nachfragen (.blatt ja) (.blatt nein)

def kostenBaum : Baum LageK BlattK :=
  .fragen3 "ware" "Haben Sie eine Sache bekommen?" LageK.ware "NOR40245433" (linkKosten `rueckabwicklungEnde)
    (.fragen2 "sperr" "An der Haustür gekauft, gleich ins\nHaus geliefert und zu groß für\ndie Post?" LageK.sperrig "NOR40162341" (linkKosten `abholpflicht) .nachfragen
      (genutztFrage "n3" .abholenWert .abholen)
      (.fragen2 "frei" "Holt der Händler sie ab, zahlt er\ndie Rücksendung, oder hat er Sie\nüber diese Kosten nicht informiert?" LageK.kostenlos "NOR40162341" (linkKosten `verbraucherTraegtRuecksendekosten) .nachfragen
        (genutztFrage "n1" .gratisWert .gratis) (genutztFrage "n2" .zahlenWert .zahlen)))
    (.blatt .keineWare)
    (.blatt .nachfragen)

def BlattK.kasten : BlattK → Kasten
  | .keineWare => ⟨"keine-ware", "Offen: Schon erbrachte Leistungen\nkönnen anteilig zu zahlen sein.\nDas Geld kommt binnen 14 Tagen.", .ende, "NOR40245433", linkKosten `rueckabwicklungEnde⟩
  | .abholen => ⟨"abholen", "Der Händler muss die Sache auf seine\nKosten abholen. Fordern Sie das schrift-\nlich und halten Sie sie bereit. Geld\nbinnen 14 Tagen; hat er die Abholung\nangeboten, darf er nicht warten.", .ende, "NOR40162341", linkKosten `abholpflicht⟩
  | .abholenWert => ⟨"abholen-wert", "Der Händler muss die Sache auf seine\nKosten abholen, Sie ersetzen den Wert-\nverlust. Geld binnen 14 Tagen; hat er die\nAbholung angeboten, darf er nicht\nwarten.", .ende, "NOR40162341", linkKosten `wertersatzMoeglich⟩
  | .gratis => ⟨"gratis", "Die Rücksendung zahlen Sie nicht. Ware\nbinnen 14 Tagen ab Erklärung zurück\n(außer er holt ab). Geld binnen 14\nTagen; schicken Sie selbst, darf er auf\nWare oder Versandbeleg warten.", .ende, "NOR40162341", linkKosten `rueckabwicklungEnde⟩
  | .gratisWert => ⟨"gratis-wert", "Rücksendung zahlen Sie nicht, aber den\nWertverlust. Ware binnen 14 Tagen\nzurück (außer er holt ab). Geld binnen\n14 Tagen; schicken Sie selbst, darf er\nauf Ware oder Versandbeleg warten.", .ende, "NOR40162341", linkKosten `wertersatzMoeglich⟩
  | .zahlen => ⟨"zahlen", "Sie zahlen die Rücksendung. Ware binnen\n14 Tagen ab Erklärung wegschicken. Er\ndarf mit dem Geld warten, bis er Ware\noder Versandbeleg hat.", .ende, "NOR40162341", linkKosten `rueckzahlungZurueckhaltbar⟩
  | .zahlenWert => ⟨"zahlen-wert", "Sie zahlen Rücksendung und Wertverlust.\nWare binnen 14 Tagen wegschicken. Er\ndarf mit dem Geld warten, bis er Ware\noder Versandbeleg hat.", .ende, "NOR40162341", linkKosten `wertersatzMoeglich⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Schicken Sie die Ware binnen\n14 Tagen ab Ihrer Erklärung zurück\nund heben Sie den Beleg auf.", .ende, "NOR40162341", linkKosten `rueckabwicklungEnde⟩

def diagramm : Diagramm :=
  zeichnen "Online oder an der Haustür gekauft: Kann ich zurücktreten?\nUnsicher bei einer Frage? Erklären Sie vorsorglich den Rücktritt." Blatt.kasten baum

def ausnahmeDiagramm : Diagramm :=
  zeichnen "Ist mein Kauf vom Rücktritt ausgenommen?\nUnsicher bei einer Frage? Erklären Sie vorsorglich den Rücktritt." Blatt.kasten ausnahmeBaum

def fristDiagramm : Diagramm :=
  zeichnen "Bis wann muss ich zurücktreten?\nUnsicher bei einer Frage? Sofort erklären." BlattF.kasten fristBaum

def kostenDiagramm : Diagramm :=
  zeichnen "Was kostet der Rücktritt?\nUnsicher bei einer Frage? Schicken Sie die Ware rasch zurück." BlattK.kasten kostenBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten, die zu einer Ausnahme des § 18 gehören (mit `druck` für Besuch oder Ausflug unter Druck). -/
def lageZu (a : RuecktrittsAusnahme) (ort : AbschlussOrt) (druck : Bool) : Lage :=
  let o : Ort := match ort with | .fernabsatz => .fernabsatz | .ausserhalbGeschaeftsraeume => .haustuer | .geschaeftsraumOderMessestand => .geschaeft
  let l : Lage := ⟨.ja, o, .ja, .nein, .nein, .ware, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .ofBool (ort == .ausserhalbGeschaeftsraeume && druck)⟩
  match a with
  | .keine => l
  | .massanfertigung | .hygieneEntsiegelt | .finanzmarktPreis => { l with wareEmpfindlich := .ja }
  | .verderblich | .vermischt | .softwareEntsiegelt => { l with wareSonst := .ja }
  | .oeffentlicheVersteigerung => { l with wareSonder := .ja }
  | .alkoholTerminlieferung ok => { l with wareSonder := .ofBool ok }
  | .zeitschrift abo => { l with wareSonst := .ofBool (!abo) }
  | .terminDienstleistung t => { l with art := .dienst, termin := .ofBool t }
  | .dienstleistungVollstaendig ok => { l with art := .dienst, vollErbracht := .ofBool ok }
  | .dienstleistungReparaturbesuch ok => { l with art := .dienst, reparaturbesuch := .ofBool ok }
  | .dringendeReparatur x y => { l with art := .dienst, notReparatur := .ofBool (x && y) }
  | .digitalerInhalt ok => { l with art := .digital, digitalGestartet := .ofBool ok }

/-- Sagt das Blatt, dass ein Rücktrittsrecht besteht? -/
def Blatt.besteht : Blatt → Bool
  | .ja | .jaDruck => true
  | _ => false

/-- **Satz:** Für jede Ausnahme des § 18, jeden Ort (nicht im Geschäft) und jeden Besuch unter Druck sagt das Bild dasselbe wie `hatRuecktrittsrecht`
    (Erstabschluss, Verbraucher). -/
theorem ruecktritt_ausnahmen_wie_modell (a : RuecktrittsAusnahme) (ort : AbschlussOrt) (druck : Bool) (ho : ort ≠ .geschaeftsraumOderMessestand) :
    (auswerten (lageZu a ort druck) ausnahmeBaum).besteht = Verbraucherkauf.hatRuecktrittsrecht ⟨true, ort, true, druck, a, true, true⟩ := by
  cases ort with
  | geschaeftsraumOderMessestand => exact absurd rfl ho
  | fernabsatz =>
    cases a <;> (try (rename_i x y; cases x <;> cases y)) <;> (try (rename_i x; cases x)) <;> cases druck <;> rfl
  | ausserhalbGeschaeftsraeume =>
    cases a <;> (try (rename_i x y; cases x <;> cases y)) <;> (try (rename_i x; cases x)) <;> cases druck <;> rfl

/-- **Satz:** Draußen angesprochen und dann im Geschäft abgeschlossen (§ 3 Z 1 lit b, c): Der Baum behandelt das wie den Haustürkauf, bis zur 50-Euro-Grenze. -/
theorem ruecktritt_angesprochen :
    auswerten { lageZu .keine .fernabsatz false with ort := .angesprochen } baum = .gilt ∧
    auswerten { lageZu .keine .fernabsatz false with ort := .angesprochen, hoechstens50 := .ja } baum = .bagatelle ∧
    auswerten { lageZu .keine .fernabsatz false with system := .nein } baum = .einzelbestellung := by
  refine ⟨rfl, rfl, rfl⟩

/-- **Satz:** Geschäft oder Messe: Weder das Bild noch das Modell geben ein Rücktrittsrecht; die 50-Euro-Grenze und die Ausnahmen des § 1 entsprechen `Geltungsbereich.anwendung`. -/
theorem ruecktritt_geltung_wie_modell :
    Verbraucherkauf.hatRuecktrittsrecht ⟨true, .geschaeftsraumOderMessestand, true, false, .keine, true, true⟩ = false ∧
    auswerten (lageZu .keine .geschaeftsraumOderMessestand false) baum = .imGeschaeft ∧
    Geltungsbereich.anwendung (Geltungsbereich.haustuer 5000) = .nicht ∧ Geltungsbereich.anwendung (Geltungsbereich.haustuer 5001) = .ganz ∧
    auswerten { lageZu .keine .ausserhalbGeschaeftsraeume false with hoechstens50 := .ja } baum = .bagatelle ∧
    auswerten { lageZu .keine .fernabsatz false with hoechstens50 := .ja } baum = .gilt ∧
    Geltungsbereich.anwendung { Geltungsbereich.haustuer 9000 with ausnahme := .liegenschaft } = .nicht ∧
    auswerten { lageZu .keine .fernabsatz false with ausgenommenerBereich := .ja } baum = .andereRegeln := by
  refine ⟨rfl, rfl, by decide, by decide, rfl, rfl, by decide, rfl⟩

/-- **Satz:** Belehrung beim Kauf: Die Antwort ‚mehr als 14 Tage seit Beginn‘ entscheidet wie das Ende nach `Ruecktrittsfrist.rechnerisch` (ohne Verschiebung an freien Tagen). -/
theorem ruecktritt_frist_rechtzeitig (b : Datum) (tag : Nat) :
    auswerten ⟨.rechtzeitig, .ofBool (decide (b.toTag + 14 < tag))⟩ fristBaum = .vorbei ↔ (Ruecktrittsfrist.rechnerisch b .rechtzeitig).2 < tag := by
  unfold Ruecktrittsfrist.rechnerisch
  by_cases h : b.toTag + 14 < tag
  · rw [decide_eq_true h]; exact ⟨fun _ => h, fun _ => rfl⟩
  · rw [decide_eq_false h]; exact ⟨fun x => BlattF.noConfusion x, fun x => absurd x h⟩

/-- **Satz:** Belehrung später (innerhalb der zwölf Monate): Die Antwort ‚seit Beginn und seit Belehrung mehr als 14 Tage‘, aus den Tagen gerechnet, sagt ‚zu spät‘ genau dann, wenn
    das Ende nach `Ruecktrittsfrist.rechnerisch` überschritten ist (ohne Verschiebung an freien Tagen). -/
theorem ruecktritt_frist_spaeter (b u : Datum) (tag : Nat) (hu : u.toTag ≤ (Datum.plusMonate b 12).toTag) :
    auswerten ⟨.spaeter, .ofBool (decide (b.toTag + 14 < tag ∧ u.toTag + 14 < tag))⟩ fristBaum = .vorbei ↔
      (Ruecktrittsfrist.rechnerisch b (.nachgeholt u)).2 < tag := by
  have e : (Ruecktrittsfrist.rechnerisch b (.nachgeholt u)).2 = max (u.toTag + 14) (b.toTag + 14) := by
    simp [Ruecktrittsfrist.rechnerisch, hu]
  rw [e]
  by_cases h : b.toTag + 14 < tag ∧ u.toTag + 14 < tag
  · rw [decide_eq_true h]; exact ⟨fun _ => by omega, fun _ => rfl⟩
  · rw [decide_eq_false h]; exact ⟨fun x => BlattF.noConfusion x, fun x => absurd (show b.toTag + 14 < tag ∧ u.toTag + 14 < tag by omega) h⟩

/-- **Satz:** Nie belehrt: Die Antwort ‚mehr als ein Jahr und 14 Tage‘, in beiden Rechenwegen aus den Tagen gerechnet, sagt ‚zu spät‘ genau dann, wenn auch das späteste Ende
    nach `Ruecktrittsfrist.rechnerisch` überschritten ist; sonst ‚jetzt zurücktreten‘ (ohne Verschiebung an freien Tagen). -/
theorem ruecktritt_frist_nie (b : Datum) (tag : Nat) :
    let um := decide ((Datum.plusMonate b 12).toTag + 14 < tag ∧ (Datum.plusMonate (Datum.ofTag (b.toTag + 14)) 12).toTag < tag)
    (auswerten ⟨.nie, .ofBool um⟩ fristBaum = .vorbei ↔ (Ruecktrittsfrist.rechnerisch b .nie).2 < tag) ∧
    (auswerten ⟨.nie, .ofBool um⟩ fristBaum = .jetzt ↔ tag ≤ (Ruecktrittsfrist.rechnerisch b .nie).2) := by
  have e : (Ruecktrittsfrist.rechnerisch b .nie).2 =
      max (Datum.plusMonate (Datum.ofTag (b.toTag + 14)) 12).toTag ((Datum.plusMonate b 12).toTag + 14) := rfl
  intro um
  rw [e]
  by_cases h : (Datum.plusMonate b 12).toTag + 14 < tag ∧ (Datum.plusMonate (Datum.ofTag (b.toTag + 14)) 12).toTag < tag
  · rw [show um = true from decide_eq_true h]
    exact ⟨⟨fun _ => by omega, fun _ => rfl⟩, ⟨fun x => BlattF.noConfusion x, fun x => by omega⟩⟩
  · rw [show um = false from decide_eq_false h]
    exact ⟨⟨fun x => BlattF.noConfusion x, fun x => absurd (show _ ∧ _ by omega) h⟩, ⟨fun _ => by omega, fun _ => rfl⟩⟩

/-- **Satz:** Die Zahlen in den Fragen: 14 Tage ab Beginn, ohne Belehrung ein Jahr länger (13. Juli 2026 bis 27. Juli 2027); am letzten Tag rechtzeitig, am Tag danach nicht. -/
theorem ruecktritt_frist_grenzen :
    Ruecktrittsfrist.rechnerisch ⟨2026, 7, 13⟩ .rechtzeitig = ((Datum.toTag ⟨2026, 7, 27⟩), (Datum.toTag ⟨2026, 7, 27⟩)) ∧
    Ruecktrittsfrist.rechnerisch ⟨2026, 7, 13⟩ .nie = ((Datum.toTag ⟨2027, 7, 27⟩), (Datum.toTag ⟨2027, 7, 27⟩)) ∧
    Ruecktrittsfrist.rechnerisch ⟨2026, 7, 13⟩ (.nachgeholt ⟨2026, 9, 1⟩) = ((Datum.toTag ⟨2026, 9, 15⟩), (Datum.toTag ⟨2026, 9, 15⟩)) := by
  decide +kernel

/-- **Satz:** Die Kosten im vierten Bild: Besteht die Abholpflicht (`abholpflicht`), muss der Händler abholen; sonst entscheiden `verbraucherTraegtRuecksendekosten` und `wertersatzMoeglich`. -/
theorem ruecktritt_kosten_wie_modell (kauf : Verbraucherkauf.FernabsatzKauf) (uebernimmt nutzen geliefert sperrig : Bool) :
    let traegt := Verbraucherkauf.verbraucherTraegtRuecksendekosten kauf uebernimmt
    let wert := Verbraucherkauf.wertersatzMoeglich kauf nutzen
    let abholen := Verbraucherkauf.abholpflicht kauf.ort geliefert sperrig
    auswerten ⟨.ja, .ofBool abholen, .ofBool (!traegt), .ofBool wert⟩ kostenBaum =
      if abholen then (if wert then .abholenWert else .abholen)
      else if traegt then (if wert then .zahlenWert else .zahlen) else (if wert then .gratisWert else .gratis) := by
  dsimp only
  cases Verbraucherkauf.verbraucherTraegtRuecksendekosten kauf uebernimmt <;> cases Verbraucherkauf.wertersatzMoeglich kauf nutzen <;>
    cases Verbraucherkauf.abholpflicht kauf.ort geliefert sperrig <;> rfl

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

theorem ruecktritt_jedes_blatt :
    [lageZu .keine .fernabsatz false, { lageZu .keine .fernabsatz false with privatBeimUnternehmen := .nein }, lageZu .keine .geschaeftsraumOderMessestand false,
      { lageZu .keine .fernabsatz false with ausgenommenerBereich := .ja }, { lageZu .keine .ausserhalbGeschaeftsraeume false with hoechstens50 := .ja },
      { lageZu .keine .fernabsatz false with ort := .unklar }, { lageZu .keine .fernabsatz false with system := .nein }].map (auswerten · baum) =
      [.gilt, .keinVerbraucher, .imGeschaeft, .andereRegeln, .bagatelle, .nachfragen, .einzelbestellung] ∧
    [lageZu .keine .fernabsatz false, lageZu .massanfertigung .ausserhalbGeschaeftsraeume true, lageZu .verderblich .fernabsatz false,
      lageZu (.dringendeReparatur true true) .fernabsatz false, { lageZu .keine .fernabsatz false with art := .unklar }].map (auswerten · ausnahmeBaum) =
      [.ja, .jaDruck, .ausnahme, .ausnahmeReparatur, .nachfragen] ∧
    [(⟨.rechtzeitig, .nein⟩ : LageF), ⟨.rechtzeitig, .ja⟩, ⟨.unklar, .nein⟩].map (auswerten · fristBaum) = [.jetzt, .vorbei, .nachfragen] ∧
    [(⟨.nein, .nein, .nein, .nein⟩ : LageK), ⟨.ja, .nein, .ja, .nein⟩, ⟨.ja, .nein, .ja, .ja⟩, ⟨.ja, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .ja⟩, ⟨.offen, .nein, .nein, .nein⟩,
      ⟨.ja, .ja, .nein, .nein⟩, ⟨.ja, .ja, .nein, .ja⟩].map (auswerten · kostenBaum) =
      [.keineWare, .gratis, .gratisWert, .zahlen, .zahlenWert, .nachfragen, .abholen, .abholenWert] := by
  decide +kernel

theorem ruecktritt_anfang :
    (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["wer"] ∧
    (ausnahmeDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["art"] ∧
    (fristDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["belehrt"] ∧
    (kostenDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["ware"] := by decide +kernel

theorem ruecktritt_offen_sichtbar :
    offeneGezeichnet Blatt.kasten [baum] = true ∧ offeneGezeichnet Blatt.kasten [ausnahmeBaum] = true ∧ offeneGezeichnet BlattF.kasten [fristBaum] = true ∧ offeneGezeichnet BlattK.kasten [kostenBaum] = true := by
  decide +kernel

theorem ruecktritt_verlinkt :
    alleKnotenVerlinkt diagramm = true ∧ alleKnotenVerlinkt ausnahmeDiagramm = true ∧ alleKnotenVerlinkt fristDiagramm = true ∧ alleKnotenVerlinkt kostenDiagramm = true := by decide +kernel

theorem ruecktritt_wohlgeformt : diagramm.Wohlgeformt ∧ ausnahmeDiagramm.Wohlgeformt ∧ fristDiagramm.Wohlgeformt ∧ kostenDiagramm.Wohlgeformt := by decide +kernel

theorem ruecktritt_pfeile_eindeutig :
    (diagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (ausnahmeDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (fristDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (kostenDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.FAGG.DiagrammRuecktritt
