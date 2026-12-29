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
* **Befund:** Zur Frist sagt das Bild ‚jetzt erklären‘, genau solange `FAGG.Ruecktrittsfrist.rechtzeitig` die Absendung nicht verneint (`ruecktritt_frist_wie_modell`).

## Zweifel

* Die Frage nach Wohnung, Reise, Finanz, Gesundheit und so weiter fasst § 1 Abs 2 zusammen; ob ein Fall darunter fällt, beurteilt die Antwort, nicht der Baum.
* Die 50-Euro-Grenze gilt nur außerhalb von Geschäftsräumen (§ 1 Abs 2 Z 1); was dann aus § 3 KSchG folgt, zeigt die Seite ‚Abläufe‘.
* Bei der Verzögerung der Information (§ 12 Abs 2) nimmt das Bild an, dass sie innerhalb eines Jahres kommt; sonst läuft die lange Frist.

## Nicht modelliert

* Finanzdienstleistungen (§ 1a, § 18a bis § 18d), Verträge vor dem 13. Juni 2014, die Zahlungen bei Dienstleistungen nach Rücktritt (§ 16), mehrere Lieferungen derselben Bestellung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 11 bis 15, 18 FAGG als Entscheidungsbaum | `ruecktritt_ausnahmen_wie_modell`, `ruecktritt_frist_wie_modell`, `ruecktritt_kosten_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.FAGG.DiagrammRuecktritt

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Verbraucherkauf (RuecktrittsAusnahme AbschlussOrt)

/-! ## Erstes Bild: Gibt es ein Rücktrittsrecht? -/

inductive Art where
  | ware
  | dienst
  | digital
  | unklar
  deriving DecidableEq, Repr

/-- Was man über den Vertrag weiß. -/
structure Lage where
  privatBeimUnternehmen : Wertung
  ort : Option AbschlussOrt
  /-- Ein Bereich aus § 1 Abs 2 oder Personenbeförderung? -/
  ausgenommenerBereich : Wertung
  hoechstens50 : Wertung
  art : Art
  /-- Ware: Maßanfertigung, geöffnete Hygiene-Versiegelung oder Preis mit Börsenschwankung? -/
  wareEmpfindlich : Wertung
  /-- Ware: verderblich, vermischt, Siegel von Aufnahmen oder Software geöffnet, Einzelzeitung, Versteigerung, Termin-Alkohol? -/
  wareSonst : Wertung
  /-- Dienst mit festem Termin (§ 18 Abs 1 Z 10)? -/
  termin : Wertung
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
  | gilt
  | ja
  | jaDruck
  | ausnahme
  | ausnahmeReparatur
  | nachfragen
  deriving DecidableEq, Repr

def linkGeltung : String := docs `AustrianLawLean.FAGG.Geltungsbereich `AustrianLawLean.FAGG.Geltungsbereich.anwendung
def linkAusnahme : String := docs `AustrianLawLean.FAGG.Verbraucherkauf `AustrianLawLean.FAGG.Verbraucherkauf.ausnahmeGreift

/-- Ausnahme, die bei unerbetenem Besuch unter Druck (nur an der Haustür) nicht gilt: Fragt nach dem Druck. -/
def empfindlich (idD : String) : Baum Lage Blatt :=
  .fragen2 idD "Kam der Händler ungebeten ins Haus\noder auf den Ausflug, trotz Aufkleber,\nnachts, am Sonntag, mit über 250 €\nAnzahlung oder verbotenerweise?" Lage.druck "NOR40245435" linkAusnahme .nachfragen
    (.blatt .jaDruck) (.blatt .ausnahme)

def ausnahmeBaum : Baum Lage Blatt :=
  .frage { id := "art", text := "Was haben Sie gekauft oder\nbestellt?", zahl := 4
           antwort := fun i => if i = 0 then "eine Sache" else if i = 1 then "eine Dienst-\nleistung" else if i = 2 then "Download,\nStream" else "weiß nicht"
           wert := fun l => match l.art with | .ware => 0 | .dienst => 1 | .digital => 2 | .unklar => 3
           nor := "NOR40245435", url := linkAusnahme } fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "w1" "Maßgefertigt, Hygieneware mit\ngeöffnetem Siegel, oder Preis\nvom Börsenkurs abhängig?" Lage.wareEmpfindlich "NOR40245435" linkAusnahme .nachfragen
        (empfindlich "dr1")
        (.fragen2 "w2" "Schnell verderblich, vermischt,\nSoftware- oder CD-Siegel offen,\neinzelne Zeitung, Versteigerung\noder Alkohol erst in 30 Tagen?" Lage.wareSonst "NOR40245435" linkAusnahme .nachfragen
          (.blatt .ausnahme) (.blatt .ja))
    | ⟨1, _⟩ => .fragen2 "d1" "Mit festem Termin: Hotel, Mietauto,\nFreizeit, Essen oder Transport?" Lage.termin "NOR40245435" linkAusnahme .nachfragen
        (.blatt .ausnahme)
        (.fragen2 "d2" "Ganz erledigt, nachdem Sie (bei\nZahlung) zugestimmt und bestätigt\nhaben, dass Sie dann nicht mehr\nzurücktreten können?" Lage.vollErbracht "NOR40245435" linkAusnahme .nachfragen
          (empfindlich "dr2")
          (.fragen2 "d3" "Dringende Reparatur, zu der Sie den\nBetrieb gerufen haben?" Lage.notReparatur "NOR40245435" linkAusnahme .nachfragen
            (.blatt .ausnahmeReparatur) (.blatt .ja)))
    | ⟨2, _⟩ => .fragen2 "g1" "Schon gestartet, und Sie haben\nzugestimmt, den Verlust bestätigt\nund eine Bestätigung bekommen?" Lage.digitalGestartet "NOR40245435" linkAusnahme .nachfragen
        (.blatt .ausnahme) (.blatt .ja)
    | ⟨_, _⟩ => .blatt .nachfragen

def nachBereich (auswaerts : Bool) : Baum Lage Blatt :=
  .fragen2 (if auswaerts then "ab" else "fb") "Geht es um Wohnung oder Haus, Reise,\nFahrkarte, Bank, Glücksspiel, Arzt,\nPflege, Automat oder Lieferung von\nLebensmitteln auf festen Fahrten?" Lage.ausgenommenerBereich "NOR40279239" linkGeltung .nachfragen
    (.blatt .andereRegeln)
    (if auswaerts then
      .fragen2 "50" "Zahlen Sie höchstens 50 Euro?" Lage.hoechstens50 "NOR40279239" linkGeltung .nachfragen
        (.blatt .bagatelle) (.blatt .gilt)
     else .blatt .gilt)

def baum : Baum Lage Blatt :=
  .fragen2 "wer" "Haben Sie als Privatperson bei\neinem Unternehmen gekauft?" Lage.privatBeimUnternehmen "NOR40279239" linkGeltung .nachfragen
    (.frage { id := "ort", text := "Wo haben Sie den Vertrag\ngeschlossen?", zahl := 4
              antwort := fun i => if i = 0 then "online,\nTelefon,\nPost" else if i = 1 then "Haustür,\nStraße,\nAusflug" else if i = 2 then "Geschäft\noder Messe" else "weiß nicht"
              wert := fun l => match l.ort with | some .fernabsatz => 0 | some .ausserhalbGeschaeftsraeume => 1 | some .geschaeftsraumOderMessestand => 2 | none => 3
              nor := "NOR40162337", url := linkAusnahme } fun i =>
      match i with
      | ⟨0, _⟩ => nachBereich false
      | ⟨1, _⟩ => nachBereich true
      | ⟨2, _⟩ => .blatt .imGeschaeft
      | ⟨_, _⟩ => .blatt .nachfragen)
    (.blatt .keinVerbraucher)

def Blatt.kasten : Blatt → Kasten
  | .keinVerbraucher => ⟨"kein-v", "Dieses Rücktrittsrecht gilt nicht.\nZwischen Unternehmen oder zwischen\nPrivaten gelten andere Regeln.", .ende, "NOR40279239", linkGeltung⟩
  | .imGeschaeft => ⟨"geschaeft", "Offen: Dieses Rücktrittsrecht gilt\nnicht im Geschäft. Umtausch ist oft\nnur freiwillig. Bei Mangel gibt es\nGewährleistung.", .ende, "NOR40162337", linkAusnahme⟩
  | .andereRegeln => ⟨"andere", "Offen: Dafür gelten eigene Regeln.\nSchauen Sie in den Vertrag und\nfragen Sie rasch eine Beratung.", .ende, "NOR40279239", linkGeltung⟩
  | .bagatelle => ⟨"bagatelle", "Offen: Das Fern- und Auswärtsgesetz\ngilt nicht. Bei Haustürgeschäften\nkann § 3 Konsumentenschutz helfen,\nsiehe Seite „Abläufe“.", .ende, "NOR40279239", linkGeltung⟩
  | .gilt => ⟨"gilt", "Das Gesetz gilt. Weiter im zweiten\nBild: Ist Ihr Kauf ausgenommen?", .ende, "NOR40279239", linkGeltung⟩
  | .ja => ⟨"ja", "Ja, Sie können ohne Grund zurück-\ntreten. Bis wann: drittes Bild.", .ende, "NOR40162337", linkAusnahme⟩
  | .jaDruck => ⟨"ja-druck", "Ja, die Ausnahme gilt hier nicht.\nSie können zurücktreten. Bis wann:\ndrittes Bild.", .ende, "NOR40245435", linkAusnahme⟩
  | .ausnahme => ⟨"ausnahme", "Nein, für diesen Fall gibt es kein\nRücktrittsrecht. Bei einem Mangel\nbleibt die Gewährleistung.", .ende, "NOR40245435", linkAusnahme⟩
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
    | ⟨0, _⟩ => .fragen2 "v1" "Sind mehr als 14 Tage vergangen?\nWare: ab Erhalt. Sonst: ab Vertrag.\n(Letzter Tag Wochenende/Feiertag:\nbis zum nächsten Werktag.)" LageF.vorbei "NOR40162337" linkFrist .nachfragen
        (.blatt .vorbei) (.blatt .jetzt)
    | ⟨1, _⟩ => .fragen2 "v2" "Sind mehr als 14 Tage vergangen,\nseit Sie die Belehrung bekommen\nhaben? (Kam sie nach einem Jahr,\nwählen Sie „nie“.)" LageF.vorbei "NOR40162338" linkFrist .nachfragen
        (.blatt .vorbei) (.blatt .jetzt)
    | ⟨2, _⟩ => .fragen2 "v3" "Sind mehr als ein Jahr und 14 Tage\nvergangen, ab Erhalt (Ware) oder\nVertrag (sonst)?" LageF.vorbei "NOR40162338" linkFrist .nachfragen
        (.blatt .vorbei) (.blatt .jetzt)
    | ⟨_, _⟩ => .blatt .nachfragen

def BlattF.kasten : BlattF → Kasten
  | .jetzt => ⟨"jetzt", "Treten Sie jetzt zurück: formlos,\nam besten schriftlich. Es reicht,\ndass Sie die Erklärung rechtzeitig\nabschicken. Nachweis aufheben.", .ende, "NOR40162339", linkFrist⟩
  | .vorbei => ⟨"vorbei", "Der Rücktritt ist zu spät. Prüfen\nSie Mangel (Gewährleistung) oder\nKündigung.", .ende, "NOR40162337", linkFrist⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Rechnen Sie mit dem früheren\nTag und erklären Sie den Rücktritt\nsofort.", .ende, "NOR40162337", linkFrist⟩

/-! ## Drittes Bild: Was kostet der Rücktritt? -/

structure LageK where
  ware : Wertung
  /-- Holt der Händler ab, zahlt er die Rücksendung, oder hat er nicht über die Kosten informiert? -/
  kostenlos : Wertung
  /-- Mehr benutzt als zum Prüfen, und über das Rücktrittsrecht belehrt? -/
  genutzt : Wertung

inductive BlattK where
  | keineWare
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
    (.fragen2 "frei" "Holt der Händler sie ab, zahlt er\ndie Rücksendung, oder hat er Sie\nüber diese Kosten nicht informiert?" LageK.kostenlos "NOR40162341" (linkKosten `verbraucherTraegtRuecksendekosten) .nachfragen
      (genutztFrage "n1" .gratisWert .gratis) (genutztFrage "n2" .zahlenWert .zahlen))
    (.blatt .keineWare)
    (.blatt .nachfragen)

def BlattK.kasten : BlattK → Kasten
  | .keineWare => ⟨"keine-ware", "Offen: Schon erbrachte Leistungen\nkönnen anteilig zu zahlen sein.\nDas Geld kommt binnen 14 Tagen.", .ende, "NOR40245433", linkKosten `rueckabwicklungEnde⟩
  | .gratis => ⟨"gratis", "Die Rücksendung zahlen Sie nicht.\nWare binnen 14 Tagen ab Erklärung\nzurück (außer er holt ab). Geld\nbinnen 14 Tagen zurück.", .ende, "NOR40162341", linkKosten `rueckabwicklungEnde⟩
  | .gratisWert => ⟨"gratis-wert", "Rücksendung zahlen Sie nicht, aber\nden Wertverlust durch die Benutzung.\nWare binnen 14 Tagen zurück, Geld\nbinnen 14 Tagen.", .ende, "NOR40162341", linkKosten `wertersatzMoeglich⟩
  | .zahlen => ⟨"zahlen", "Sie zahlen die Rücksendung. Ware\nbinnen 14 Tagen ab Erklärung weg-\nschicken. Der Händler darf mit dem\nGeld warten, bis er sie hat.", .ende, "NOR40162341", linkKosten `rueckzahlungZurueckhaltbar⟩
  | .zahlenWert => ⟨"zahlen-wert", "Sie zahlen die Rücksendung und den\nWertverlust. Ware binnen 14 Tagen\nwegschicken. Geld binnen 14 Tagen.", .ende, "NOR40162341", linkKosten `wertersatzMoeglich⟩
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

/-- Die Antworten, die zu einer Ausnahme des § 18 gehören (mit `druck` für den Besuch unter Druck). -/
def lageZu (a : RuecktrittsAusnahme) (ort : AbschlussOrt) (druck : Bool) : Lage :=
  let l : Lage := ⟨.ja, some ort, .nein, .nein, .ware, .nein, .nein, .nein, .nein, .nein, .nein, .ofBool (ort == .ausserhalbGeschaeftsraeume && druck)⟩
  match a with
  | .keine => l
  | .massanfertigung | .hygieneEntsiegelt | .finanzmarktPreis => { l with wareEmpfindlich := .ja }
  | .verderblich | .vermischt | .softwareEntsiegelt | .oeffentlicheVersteigerung => { l with wareSonst := .ja }
  | .alkoholTerminlieferung ok => { l with wareSonst := .ofBool ok }
  | .zeitschrift abo => { l with wareSonst := .ofBool (!abo) }
  | .terminDienstleistung t => { l with art := .dienst, termin := .ofBool t }
  | .dienstleistungVollstaendig ok => { l with art := .dienst, vollErbracht := .ofBool ok }
  | .dienstleistungReparaturbesuch ok => { l with art := .dienst, vollErbracht := .ofBool ok, druck := .nein }
  | .dringendeReparatur x y => { l with art := .dienst, notReparatur := .ofBool (x && y) }
  | .digitalerInhalt ok => { l with art := .digital, digitalGestartet := .ofBool ok }

/-- Sagt das Blatt, dass ein Rücktrittsrecht besteht? -/
def Blatt.besteht : Blatt → Bool
  | .ja | .jaDruck => true
  | _ => false

/-- **Satz:** Für jede Ausnahme des § 18, jeden Ort (nicht im Geschäft) und jeden Besuch unter Druck sagt das Bild dasselbe wie `hatRuecktrittsrecht`
    (Erstabschluss, Verbraucher). Der Reparaturbesuch nach Z 1 lit b ist kein unerbetener Besuch. -/
theorem ruecktritt_ausnahmen_wie_modell (a : RuecktrittsAusnahme) (ort : AbschlussOrt) (druck : Bool) (ho : ort ≠ .geschaeftsraumOderMessestand) :
    (auswerten (lageZu a ort druck) ausnahmeBaum).besteht = Verbraucherkauf.hatRuecktrittsrecht ⟨true, ort, true, druck, a, true, true⟩ := by
  cases ort with
  | geschaeftsraumOderMessestand => exact absurd rfl ho
  | fernabsatz =>
    cases a <;> (try (rename_i x y; cases x <;> cases y)) <;> (try (rename_i x; cases x)) <;> cases druck <;> rfl
  | ausserhalbGeschaeftsraeume =>
    cases a <;> (try (rename_i x y; cases x <;> cases y)) <;> (try (rename_i x; cases x)) <;> cases druck <;> rfl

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

/-- Die Antwort auf ‚Wann kam die Belehrung?‘ zu einer `Ruecktrittsfrist.Information`. -/
def belehrungZu : Ruecktrittsfrist.Information → Belehrung
  | .rechtzeitig => .rechtzeitig
  | .nachgeholt _ => .spaeter
  | .nie => .nie

/-- **Satz:** Für jeden Kalender, Fristbeginn, Stand der Belehrung und Absendetag: Das Bild sagt ‚zu spät‘ genau dann, wenn das Ende nach dem Modell (`Ruecktrittsfrist.endeAb`)
    die Absendung an diesem Tag verneint, sonst ‚jetzt erklären‘ (auch wenn es offen ist). -/
theorem ruecktritt_frist_wie_modell (k : Grundlagen.Fristende.Fristkalender) (b : Datum) (i : Ruecktrittsfrist.Information) (tag : Datum) :
    auswerten ⟨belehrungZu i, .ofBool (decide ((Ruecktrittsfrist.endeAb k b i).rechtzeitig tag.toTag = .nein))⟩ fristBaum =
      if (Ruecktrittsfrist.endeAb k b i).rechtzeitig tag.toTag = .nein then .vorbei else .jetzt := by
  by_cases h : (Ruecktrittsfrist.endeAb k b i).rechtzeitig tag.toTag = .nein
  · rw [decide_eq_true h, ite_eq_left h]; cases i <;> rfl
  · rw [decide_eq_false h, ite_eq_right h]; cases i <;> rfl

/-- **Satz:** Die Zahlen in den Fragen: 14 Tage ab Beginn, ohne Belehrung ein Jahr länger (13. Juli 2026 bis 27. Juli 2027); am letzten Tag rechtzeitig, am Tag danach nicht. -/
theorem ruecktritt_frist_grenzen :
    Ruecktrittsfrist.rechnerisch ⟨2026, 7, 13⟩ .rechtzeitig = ((Datum.toTag ⟨2026, 7, 27⟩), (Datum.toTag ⟨2026, 7, 27⟩)) ∧
    Ruecktrittsfrist.rechnerisch ⟨2026, 7, 13⟩ .nie = ((Datum.toTag ⟨2027, 7, 27⟩), (Datum.toTag ⟨2027, 7, 27⟩)) ∧
    Ruecktrittsfrist.rechnerisch ⟨2026, 7, 13⟩ (.nachgeholt ⟨2026, 9, 1⟩) = ((Datum.toTag ⟨2026, 9, 15⟩), (Datum.toTag ⟨2026, 9, 15⟩)) := by
  decide +kernel

/-- **Satz:** Die Kosten im dritten Bild entsprechen `verbraucherTraegtRuecksendekosten` und `wertersatzMoeglich`. -/
theorem ruecktritt_kosten_wie_modell (kauf : Verbraucherkauf.FernabsatzKauf) (uebernimmt nutzen : Bool) :
    let traegt := Verbraucherkauf.verbraucherTraegtRuecksendekosten kauf uebernimmt
    let wert := Verbraucherkauf.wertersatzMoeglich kauf nutzen
    auswerten ⟨.ja, .ofBool (!traegt), .ofBool wert⟩ kostenBaum =
      if traegt then (if wert then .zahlenWert else .zahlen) else (if wert then .gratisWert else .gratis) := by
  dsimp only
  cases Verbraucherkauf.verbraucherTraegtRuecksendekosten kauf uebernimmt <;> cases Verbraucherkauf.wertersatzMoeglich kauf nutzen <;> rfl

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

theorem ruecktritt_jedes_blatt :
    [lageZu .keine .fernabsatz false, { lageZu .keine .fernabsatz false with privatBeimUnternehmen := .nein }, lageZu .keine .geschaeftsraumOderMessestand false,
      { lageZu .keine .fernabsatz false with ausgenommenerBereich := .ja }, { lageZu .keine .ausserhalbGeschaeftsraeume false with hoechstens50 := .ja },
      { lageZu .keine .fernabsatz false with ort := none }].map (auswerten · baum) =
      [.gilt, .keinVerbraucher, .imGeschaeft, .andereRegeln, .bagatelle, .nachfragen] ∧
    [lageZu .keine .fernabsatz false, lageZu .massanfertigung .ausserhalbGeschaeftsraeume true, lageZu .verderblich .fernabsatz false,
      lageZu (.dringendeReparatur true true) .fernabsatz false, { lageZu .keine .fernabsatz false with art := .unklar }].map (auswerten · ausnahmeBaum) =
      [.ja, .jaDruck, .ausnahme, .ausnahmeReparatur, .nachfragen] ∧
    [(⟨.rechtzeitig, .nein⟩ : LageF), ⟨.rechtzeitig, .ja⟩, ⟨.unklar, .nein⟩].map (auswerten · fristBaum) = [.jetzt, .vorbei, .nachfragen] ∧
    [(⟨.nein, .nein, .nein⟩ : LageK), ⟨.ja, .ja, .nein⟩, ⟨.ja, .ja, .ja⟩, ⟨.ja, .nein, .nein⟩, ⟨.ja, .nein, .ja⟩, ⟨.offen, .nein, .nein⟩].map (auswerten · kostenBaum) =
      [.keineWare, .gratis, .gratisWert, .zahlen, .zahlenWert, .nachfragen] := by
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
