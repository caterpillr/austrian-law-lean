import AustrianLawLean.Flurverfassung.Belastungen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Flurverfassungs-Landesgesetz 1979 (K-FLG): Wirkungen des Verfahrens, Agrargemeinschaftsgrund, Fristen und Strafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Flurverfassungs-Landesgesetz 1979 - K-FLG (Gesetzesnummer 10000074), Gesamtfassung abgerufen am 26. Dezember 2026,
CC BY 4.0. Fassung: § 4 `LKT12000552`, § 5 `LKT12000553`, § 6 `LKT12000554`, § 33 `LKT12000582`, § 34 `LKT12000583`, § 50 `LKT12000599`,
§ 66 `LKT40008817`, § 108 `LKT40009065`, § 116 `LKT12000665`, § 117 `LKT40015128`.

Wortlaut (Auszug):

* § 6 Abs 2 Satz 1: „Die Genehmigung nach Abs. 1 ist zu versagen, wenn das geplante Vorhaben den Zusammenlegungserfolg beeinträchtigen
  könnte.“
* § 50 Abs 1: „Das Erfordernis der Genehmigung entfällt bei der Veräußerung von agrargemeinschaftlichen Grundstücken, die nicht bebaut sind
  und deren Flächenausmaß 2000 m2 nicht übersteigt“.
* § 66 Abs 1 Satz 1: „Rechtliche Voraussetzung für die Einleitung eines Einzelteilungsverfahrens auf Antrag ist, dass sich im Falle der
  beantragten Auflösung der Gemeinschaft durch Umwandlung der Anteilsrechte in Einzeleigentum die Mehrheit der gemeinschaftlich
  Nutzungsberechtigten, welche mehr als die Hälfte der Nutzungen, bzw. bei Waldgrundstücken mehr als zwei Drittel der Nutzungen bisher
  bezogen hat, hierfür erklärt.“
* § 116 Abs 2 Satz 2: „Die Entscheidung kann von der Partei bei der Agrarbehörde binnen zwei Wochen nach Zustellung der Zahlungsaufforderung
  beantragt werden.“
* § 117 Abs 1: „Geldstrafe bis zu 2200 Euro oder mit Freiheitsstrafe bis zu sechs Wochen“.

## Geltungsbeginn

RIS „ab“: §§ 4, 5, 6, 33, 34, 50, 116 seit 8. August 1979 (Stammfassung); § 66 seit 1. September 2013; § 108 seit 1. Jänner 2014;
§ 117 seit 16. Dezember 2020. Jede Funktion mit Stichtag oder Datum gibt davor `none`. Die
Bausteine ohne Datum (`versagen`, `veraeusserungVersagen`) rechnen nur die gelesene Fassung. Frühere Fassungen von §§ 66, 108 und 117 sind
nicht verglichen. `kostenantragRechtzeitig` gibt erst ab dem 1. Jänner 2000 eine Antwort (Kalender des Fristenbausteins).

## Lesarten

* **Stichtag (Lesart):** der Tag des Vorhabens, der Veräußerung, des Antrags, der Zustellung oder der Tat.
* **Genehmigungsvorbehalt (§ 6 Abs 1):** Er gilt nur, soweit die Verordnung nach § 3 ihn verfügt („kann verfügt werden“). Was die
  Verordnung nicht nennt, ist nach § 6 Abs 1 nicht genehmigungspflichtig. Andere Gesetze (Bau-, Wasser-, Forstrecht) bleiben außer Betracht.
* **Flächenschwelle (§ 50 Abs 1):** „nicht übersteigt“: 2000 m² selbst sind noch ohne Genehmigung. Die Ausnahme gilt nur für die
  Veräußerung unbebauter Grundstücke, nicht für die Belastung.
* **Versagung (§ 50 Abs 2):** „oder“: eine der beiden Voraussetzungen genügt.
* **Mehrheit (§ 66 Abs 1):** „die Mehrheit … , welche mehr als die Hälfte der Nutzungen … bezogen hat“: die zustimmenden
  Nutzungsberechtigten sind mehr als die Hälfte aller (Köpfe) **und** bezogen mehr als die Hälfte (Wald: mehr als zwei Drittel) der
  Nutzungen. Die andere Lesart (eine Mehrheit nach Nutzungen allein) wird nicht modelliert. Nutzungen werden als ganze Zahlen (Anteile) eingegeben.
  Gemischte Gebiete (teils Wald) nennt der Satz nicht; das Modell nimmt `wald` als Eingabe für das gesamte Gebiet (Lesart).
* **Rücktrittsfrist (§ 108 Abs 3):** Der Rücktritt ist eine Erklärung an den Vertragspartner; das Modell rechnet das Ende nach dem
  Zivilrecht (`Fristende.Regel.zivilrecht`, Verschiebung auf den nächsten Werktag, Karfreitag offen).
* **Kostenfrist (§ 116 Abs 2):** Antrag bei der Behörde; das Ende rückt nach § 33 Abs 2 AVG (`Fristende.fristendeAvg33`). Maßgeblich ist
  der Tag, an dem der Antrag einlangt oder (nach § 33 Abs 3 AVG) zur Post gegeben wird; das Modell nimmt ihn als Eingabe.
* **Gerichtliche Strafbarkeit (§ 117 Abs 1):** Die Tat ist nur dann Verwaltungsübertretung, wenn sie keine in die Zuständigkeit der
  ordentlichen Gerichte fallende strafbare Handlung bildet.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur "FlVfLG Krnt 1979 §…" --gericht Vwgh`, Rechtssätze): § 4 (3 Treffer), § 5 (0), § 6 (2),
§ 33 (0), § 34 (1), § 50 (2), § 66 (5), § 108 (0), § 116 (5), § 117 (0). Zu den Lesarten:

* VwGH 96/07/0137 (19. 9. 1996, ECLI:AT:VWGH:1996:1996070137.X02 bis X04): Eigentümer einbezogener Grundstücke können sich gegen die
  Eingriffe nach §§ 6 und 107 wehren; auf das Unterbleiben einer Ausscheidung oder auf eine Einbeziehung hat niemand einen Anspruch.
* VwGH 85/07/0121 (15. 10. 1985): zur Aufrechterhaltung eines Servitutswegs nach § 34 Abs 1 aus öffentlichem Interesse.
* VwGH 82/07/0179 (11. 1. 1983), zu § 50: »Jagdpachtverträge bedürfen nicht der Genehmigung der Agrarbehörde.« Das Modell führt auch andere Verpachtungen
  nicht als Geschäft nach § 50 (Analogie).
* VwGH 91/07/0106, 90/07/0133 und 82/07/0165 betreffen die Sonderteilung, nicht die Mehrheiten der Einzelteilung nach § 66 Abs 1.
* VwGH 87/07/0074 (1. 10. 1987): Nutzungsentgelte sind keine Kosten nach § 116.

## Befunde

* **Verkauf kleiner unbebauter Gemeinschaftsgründe (`ktn_veraeusserung_grenze`):** Genau 2000 m² unbebaut brauchen keine Genehmigung, nur die
  Bekanntgabe; 2001 m² oder eine Bebauung oder eine Belastung brauchen sie.
* **Einzelteilung (`einzelteilung_wald_strenger`):** Bei drei von fünf Nutzungsberechtigten mit 60 von 100 Anteilen kann das
  Verfahren für Nichtwald eingeleitet werden, für Wald nicht.
* **Subsidiarität (`ktn_gericht_verdraengt`):** Ist die Tat gerichtlich strafbar, ist sie keine Übertretung nach § 117.

## Nicht modelliert

* § 4 Abs 1 lit b (Ausscheidung), § 5 Abs 2 (Abschluss begonnener Maßnahmen, Kosten), § 66 Abs 1 Satz 2 und 3 (Antrag bei Sonderteilung).
* § 6 Abs 4 und 5 (Betretungsrechte, Duldungspflichten) und die Nichtigkeit anderer Bewilligungen nach § 6 Abs 2 Satz 3.
* § 33 Abs 1 (Nutzungsrecht bis zur Überleitung), Abs 2, 3 und 6 (Surrogation, Teilabfindungen, Ablösekonto).
* § 34 Abs 3 und 4 (Übergang der lagegebundenen Belastungen und Mitgliedschaften).
* § 50 Abs 3 (verpfändete Miteigentumsanteile aus der Zeit vor dem Gesetz).
* § 66 Abs 2 (Einleitung von Amts wegen); die wirtschaftlichen Voraussetzungen (§ 65).
* § 116 Abs 1, 3 und 4 (Mahnung, Verzugszinsen, Vollstreckung).
* § 117: die Merkmale der einzelnen Tatbestände (hier nur die Liste, der Rahmen und die Subsidiarität); Abs 2 und 3 (Wiederherstellungskosten, privatrechtliche Ansprüche);
  Verjährung der Verfolgung und Strafbarkeit (§ 31 VStG, `VStG.Verjaehrung`), Versuch (§ 8 VStG).
-/

-- Modultabelle: §§ 4 bis 6, 33 Abs 4 und 5, 34, 50, 66, 108 Abs 3, 116 Abs 2, 117 K-FLG (Vorbehalte, Verkauf, Teilung, Fristen, Strafe) | `ktn_veraeusserung_grenze`, `einzelteilung_wald_strenger`, `ruecktritt_grenze`, `kostenantrag_grenze`, `ktn_gericht_verdraengt`

namespace AustrianLawLean.KtnFLG.Wirkungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender fristendeAvg33)
open AustrianLawLean.Flurverfassung.Belastungen (gilt)

/-! ## §§ 4 und 5: Einbeziehung, Ausscheidung, Einstellung -/

/-- § 4 Abs 1 lit a und Abs 2 K-FLG: Ist die Einbeziehung eines Grundstücks mit Bescheid möglich? `erforderlich`: für gemeinsame Anlagen
oder Maßnahmen oder eine zweckmäßige Flureinteilung erforderlich. `antrag`: auf Antrag (nicht von Amts wegen); Anträge sind nur bis
zur Rechtskraft des Planes der gemeinsamen Maßnahmen und Anlagen zulässig (`nachPlanRechtskraft`). `none` vor dem 8. August 1979. -/
def einbeziehung (stichtag : Datum) (antrag nachPlanRechtskraft : Bool) (erforderlich : Wertung) : Option Wertung :=
  if !gilt ⟨1979, 8, 8⟩ stichtag then none
  else some (if antrag && nachPlanRechtskraft then .nein else erforderlich)

/-- § 5 Abs 1 K-FLG: Macht ein Umstand die gesetzmäßige Zusammenlegung unmöglich, hat die Agrarbehörde das Verfahren mit Verordnung
einzustellen. `ja` heißt: Sie muss. `none` vor dem 8. August 1979. -/
def einstellungPflicht (stichtag : Datum) (unmoeglich : Wertung) : Option Wertung :=
  if gilt ⟨1979, 8, 8⟩ stichtag then some unmoeglich else none

/-! ## § 6: Eigentumsbeschränkungen -/

/-- Die Vorhaben, die § 6 Abs 1 nennt. -/
inductive Vorhaben where
  /-- lit a: Änderung der Kulturgattung. -/
  | kulturgattung
  /-- lit b: Errichten, Wiederherstellen, wesentliches Verändern, Auflassen oder Entfernen von Bauwerken, Brunnen, Gräben, Einfriedungen, Wegen und ähnlichen Anlagen. -/
  | anlage
  /-- lit c: Pachtvertrag oder Einräumung eines dinglichen Rechts. -/
  | pachtOderDinglichesRecht
  /-- Ein anderes Vorhaben. -/
  | sonstiges
  deriving Repr, DecidableEq

/-- Welche Buchstaben des § 6 Abs 1 die Verordnung nach § 3 verfügt hat. -/
structure Verfuegung where
  /-- lit a ist verfügt. -/
  a : Bool
  /-- lit b ist verfügt. -/
  b : Bool
  /-- lit c ist verfügt. -/
  c : Bool

/-- § 6 Abs 1 K-FLG: Braucht das Vorhaben die Genehmigung der Agrarbehörde? `none` vor dem 8. August 1979. Vorausgesetzt ist ein einbezogenes Grundstück. -/
def genehmigungNoetig (stichtag : Datum) (v : Verfuegung) (h : Vorhaben) : Option Bool :=
  if !gilt ⟨1979, 8, 8⟩ stichtag then none
  else some (match h with
    | .kulturgattung => v.a
    | .anlage => v.b
    | .pachtOderDinglichesRecht => v.c
    | .sonstiges => false)

/-- § 6 Abs 2 Satz 1 K-FLG: Die Genehmigung ist zu versagen, wenn das Vorhaben den Zusammenlegungserfolg beeinträchtigen könnte.
`beeinträchtigung` ist die Wertung dazu; `ja` heißt versagen. -/
def versagen (beeintraechtigung : Wertung) : Wertung := beeintraechtigung

/-- § 6 Abs 3 Satz 1 und 2 K-FLG: Folgen eines Vorhabens ohne die nötige Genehmigung. -/
inductive Folge where
  /-- Im Verfahren unberücksichtigt. -/
  | unberuecksichtigt
  /-- Unberücksichtigt, und der frühere Zustand ist in angemessener Frist herzustellen. -/
  | wiederherstellen
  /-- Unberücksichtigt; ob wiederherzustellen ist, hängt an der offenen Hinderung. -/
  | wiederherstellungOffen
  /-- Die Beschränkung ist nicht verletzt. -/
  | keine
  deriving Repr, DecidableEq

/-- § 6 Abs 3 K-FLG: Folge eines Vorhabens; `ohneGenehmigung`: entgegen den verfügten Beschränkungen vorgenommen, `hindert`: hindert die
Zusammenlegung. Die Wiederherstellung nennt Satz 2 nur für Änderungen und Anlagen, nicht für Verträge und dingliche Rechte. `none` vor dem
8. August 1979. -/
def folge (stichtag : Datum) (h : Vorhaben) (ohneGenehmigung : Bool) (hindert : Wertung) : Option Folge :=
  if !gilt ⟨1979, 8, 8⟩ stichtag then none
  else some (if !ohneGenehmigung || h == .sonstiges then .keine
    else if h == .pachtOderDinglichesRecht then .unberuecksichtigt
    else match hindert with
      | .ja => .wiederherstellen
      | .nein => .unberuecksichtigt
      | .offen => .wiederherstellungOffen)

/-! ## § 33 Abs 4 und 5, § 34: Rechte Dritter -/

/-- § 33 Abs 4 K-FLG: Auszahlung der Geldabfindung (gemeinsamer Baustein). `none` vor dem 8. August 1979. -/
def geldabfindungAuszahlung (stichtag : Datum) (unbestritten zustimmung : Bool) : Option Flurverfassung.Belastungen.Auszahlung :=
  if gilt ⟨1979, 8, 8⟩ stichtag then some (Flurverfassung.Belastungen.auszahlung unbestritten zustimmung) else none

/-- § 33 Abs 5 K-FLG: Wer nach § 25 Abs 3 und 4 in Geld abgefunden wird, darf die Grundstücke nach Abgabe der Zustimmungserklärung nicht
mehr veräußern oder belasten. `true` heißt: verboten. `none` vor dem 8. August 1979. -/
def verfuegungsverbot (stichtag : Datum) (geldabfindung zustimmungserklaerungAbgegeben : Bool) : Option Bool :=
  if gilt ⟨1979, 8, 8⟩ stichtag then some (geldabfindung && zustimmungserklaerungAbgegeben) else none

/-- § 34 Abs 1 und 2 K-FLG: Schicksal einer Last (gemeinsamer Baustein). `none` vor dem 8. August 1979. -/
def lastSchicksal (stichtag : Datum) (art : Flurverfassung.Belastungen.Lastart) (titel480 : Bool) (notwendig : Wertung) :
    Option Flurverfassung.Belastungen.Schicksal :=
  if gilt ⟨1979, 8, 8⟩ stichtag then some (Flurverfassung.Belastungen.schicksal art titel480 notwendig) else none

/-! ## § 50: Veräußerung und Belastung agrargemeinschaftlicher Grundstücke -/

/-- Veräußerung oder Belastung. -/
inductive Geschaeft where
  | veraeusserung
  | belastung
  deriving Repr, DecidableEq

/-- Was das Geschäft braucht. -/
inductive Erfordernis where
  /-- Genehmigung der Agrarbehörde. -/
  | genehmigung
  /-- Keine Genehmigung, aber Bekanntgabe an die Agrarbehörde. -/
  | bekanntgabe
  deriving Repr, DecidableEq

/-- § 50 Abs 1 K-FLG: `flaecheM2` in Quadratmetern. `none` vor dem 8. August 1979. -/
def erfordernis (stichtag : Datum) (g : Geschaeft) (bebaut : Bool) (flaecheM2 : Nat) : Option Erfordernis :=
  if !gilt ⟨1979, 8, 8⟩ stichtag then none
  else some (if g = .veraeusserung ∧ bebaut = false ∧ flaecheM2 ≤ 2000 then .bekanntgabe else .genehmigung)

/-- § 50 Abs 2 K-FLG: Versagen, wenn der Wirtschaftsbetrieb der berechtigten Liegenschaften gefährdet würde oder allgemeinwirtschaftliche
Gesichtspunkte dagegen sprechen. -/
def veraeusserungVersagen (betriebGefaehrdet allgemeinwirtschaftlichDagegen : Wertung) : Wertung :=
  betriebGefaehrdet.oder allgemeinwirtschaftlichDagegen

/-! ## § 66 Abs 1: Einzelteilung auf Antrag -/

/-- Die Zustimmung zur Einzelteilung: Nutzungsberechtigte (Köpfe) und ihre Nutzungsanteile. -/
structure Erklaerung where
  /-- Alle gemeinschaftlich Nutzungsberechtigten. -/
  koepfe : Nat
  /-- Davon die Zustimmenden. -/
  dafuer : Nat
  /-- Alle Nutzungsanteile. -/
  nutzungen : Nat
  /-- Nutzungsanteile der Zustimmenden. -/
  nutzungenDafuer : Nat

/-- Unmögliche Eingaben (mehr Zustimmende als Berechtigte) ergeben `false`. -/
def Erklaerung.gueltig (e : Erklaerung) : Bool :=
  decide (e.dafuer ≤ e.koepfe ∧ e.nutzungenDafuer ≤ e.nutzungen)

/-- § 66 Abs 1 K-FLG: rechtliche Voraussetzung der Einleitung bei Auflösung der Gemeinschaft. `wald`: Waldgrundstücke (mehr als zwei
Drittel statt mehr als die Hälfte der Nutzungen). `none`: vor dem 1. September 2013 oder unmögliche Zahlen. -/
def einzelteilungMehrheit (stichtag : Datum) (wald : Bool) (e : Erklaerung) : Option Bool :=
  if !gilt ⟨2013, 9, 1⟩ stichtag || !e.gueltig then none
  else some (decide (e.koepfe < 2 * e.dafuer) &&
    (if wald then decide (2 * e.nutzungen < 3 * e.nutzungenDafuer) else decide (e.nutzungen < 2 * e.nutzungenDafuer)))

/-! ## § 108 Abs 3: Rücktritt vom Vertrag -/

/-- § 108 Abs 3 K-FLG: Wird die Unvereinbarkeit einer Eintragung ausgesprochen, können die Vertragspartner binnen 30 Tagen nach
Zustellung vom Vertrag zurücktreten. `none` vor dem 1. Jänner 2014; eine Erklärung vor der Zustellung ist `offen`. -/
def ruecktrittRechtzeitig (zustellung erklaerung : Datum) : Option Wertung :=
  if !gilt ⟨2014, 1, 1⟩ zustellung then none
  else some (if Datum.lt erklaerung zustellung then .offen
    else (Regel.zivilrecht.ende (argKalender .offen) (Datum.plusTage zustellung 30).toTag).rechtzeitig erklaerung.toTag)

/-! ## § 116 Abs 2: Antrag auf Entscheidung über Kostenbeiträge -/

/-- § 116 Abs 2 K-FLG: Antrag binnen zwei Wochen nach Zustellung der Zahlungsaufforderung. `none` vor dem 1. Jänner 2000: Die Fassung gilt seit 1979, der Kalender des Fristenbausteins rechnet erst ab 2000. Für Zustellungen vom 7. März bis 30. April 2020 ebenfalls `none`: Die Frist
berührt die Unterbrechung nach dem COVID-19-Verwaltungsrechtlichen Begleitgesetz, das hier nicht gerechnet wird. Ein Antrag vor der Zustellung ist nicht geregelt (`none`). -/
def kostenantragRechtzeitig (zustellung antrag : Datum) : Option Bool :=
  if !gilt ⟨2000, 1, 1⟩ zustellung || (Datum.le ⟨2020, 3, 7⟩ zustellung && Datum.le zustellung ⟨2020, 4, 30⟩) then none
  else if Datum.lt antrag zustellung then none
  else some (Datum.le antrag (fristendeAvg33 (Datum.plusTage zustellung 14)))

/-! ## § 117: Übertretungen und Strafen -/

/-- § 117 Abs 1 lit a bis i K-FLG. -/
inductive Tatbestand where
  /-- lit a: Einrichtungen, Zeichen oder Markierungen beschädigen, beseitigen oder zerstören. -/
  | zeichen
  /-- lit b: Eigentumsbeschränkungen nach § 6 Abs 1 zuwiderhandeln. -/
  | beschraenkung
  /-- lit c: Organe bei Befugnissen nach § 6 Abs 4 behindern. -/
  | organbehinderung
  /-- lit d: § 6 Abs 5 zuwiderhandeln oder gemeinsame Arbeiten behindern oder Anlagen beschädigen. -/
  | gemeinsameAnlagen
  /-- lit e: Anordnungen der Gemeinschaftsorgane zuwiderhandeln. -/
  | gemeinschaftsanordnung
  /-- lit f: ein Grundstück bei der vorläufigen Übernahme nicht übergeben. -/
  | nichtUebergeben
  /-- lit g: Regelungsplan oder Bewirtschaftungsvorschriften zuwiderhandeln. -/
  | regelungsplan
  /-- lit h: Versammlungen oder Sitzungen stören. -/
  | stoerung
  /-- lit i: Anordnungen der Behörde nicht oder nicht fristgerecht erfüllen. -/
  | behoerdenanordnung
  deriving Repr, DecidableEq

/-- Strafe nach § 117 Abs 1: Geld bis `geldCent`, Freiheitsstrafe bis `tage` Tage. -/
structure Rahmen where
  /-- Höchste Geldstrafe in Cent. -/
  geldCent : Nat
  /-- Höchste Freiheitsstrafe in Tagen. -/
  tage : Nat
  deriving Repr, DecidableEq

/-- Ergebnis zur Strafbarkeit. -/
inductive Strafe where
  /-- Verwaltungsübertretung im Rahmen. -/
  | uebertretung (r : Rahmen)
  /-- Keine Verwaltungsübertretung nach § 117: die Tat ist gerichtlich strafbar. -/
  | gerichtlich
  deriving Repr, DecidableEq

/-- § 117 Abs 1 K-FLG: Jeder der neun Tatbestände hat denselben Rahmen (2200 Euro oder sechs Wochen). `gerichtlichStrafbar`:
Die Tat ist eine in die Zuständigkeit der ordentlichen Gerichte fallende strafbare Handlung. `none` vor dem 16. Dezember 2020. -/
def strafe (stichtag : Datum) (_t : Tatbestand) (gerichtlichStrafbar : Bool) : Option Strafe :=
  if !gilt ⟨2020, 12, 16⟩ stichtag then none
  else some (if gerichtlichStrafbar then .gerichtlich else .uebertretung ⟨220000, 42⟩)

/-! ## Sätze und Beispiele -/

/-- Verkauf (§ 50 Abs 1): 2000 m² unbebaut nur Bekanntgabe, 2001 m², bebaut oder Belastung brauchen die Genehmigung. -/
theorem ktn_veraeusserung_grenze :
    erfordernis ⟨2026, 12, 26⟩ .veraeusserung false 2000 = some .bekanntgabe ∧
    erfordernis ⟨2026, 12, 26⟩ .veraeusserung false 2001 = some .genehmigung ∧
    erfordernis ⟨2026, 12, 26⟩ .veraeusserung true 100 = some .genehmigung ∧
    erfordernis ⟨2026, 12, 26⟩ .belastung false 100 = some .genehmigung := by decide

/-- Eine Belastung braucht immer die Genehmigung, gleich wie groß und ob bebaut (ab der Fassung). -/
theorem belastung_immer_genehmigung (s : Datum) (b : Bool) (f : Nat) (h : gilt ⟨1979, 8, 8⟩ s = true) :
    erfordernis s .belastung b f = some .genehmigung := by
  simp [erfordernis, h]

/-- Über 2000 m² braucht jede Veräußerung die Genehmigung (für jede Fläche darüber). -/
theorem grosse_flaeche_genehmigung (s : Datum) (g : Geschaeft) (b : Bool) {f : Nat} (hf : 2000 < f)
    (h : gilt ⟨1979, 8, 8⟩ s = true) : erfordernis s g b f = some .genehmigung := by
  have : ¬ f ≤ 2000 := by omega
  simp [erfordernis, h, this]

/-- Frühjahr 2020: am 6. März zugestellt wird noch gerechnet (Ende Freitag, 20. März), ab dem 7. März nicht. -/
example : (kostenantragRechtzeitig ⟨2020, 3, 6⟩ ⟨2020, 3, 20⟩ = some true) ∧ kostenantragRechtzeitig ⟨2020, 3, 7⟩ ⟨2020, 3, 23⟩ = none ∧
    kostenantragRechtzeitig ⟨2020, 4, 30⟩ ⟨2020, 5, 14⟩ = none ∧ kostenantragRechtzeitig ⟨2020, 5, 1⟩ ⟨2020, 5, 15⟩ = some true := by decide +kernel

example : erfordernis ⟨2026, 12, 26⟩ .veraeusserung false 5000 = some .genehmigung := by decide

/-- Versagung (§ 50 Abs 2): eine erfüllte Voraussetzung genügt, beide offen bleibt offen. -/
theorem versagen_eine_genuegt :
    veraeusserungVersagen .ja .nein = .ja ∧ veraeusserungVersagen .nein .ja = .ja ∧
    veraeusserungVersagen .offen .nein = .offen ∧ veraeusserungVersagen .nein .nein = .nein := by decide

/-- § 6 Abs 1: ohne Verfügung in der Verordnung braucht nichts die Genehmigung; mit lit c braucht sie der Pachtvertrag, nicht aber
eine Kulturänderung, wenn lit a nicht verfügt ist. -/
theorem vorbehalt_nur_wenn_verfuegt :
    genehmigungNoetig ⟨2026, 12, 26⟩ ⟨false, false, false⟩ .anlage = some false ∧
    genehmigungNoetig ⟨2026, 12, 26⟩ ⟨false, false, true⟩ .pachtOderDinglichesRecht = some true ∧
    genehmigungNoetig ⟨2026, 12, 26⟩ ⟨false, false, true⟩ .kulturgattung = some false ∧
    genehmigungNoetig ⟨2026, 12, 26⟩ ⟨true, true, true⟩ .sonstiges = some false ∧
    genehmigungNoetig ⟨1979, 8, 7⟩ ⟨true, true, true⟩ .anlage = none := by decide

example : folge ⟨2026, 12, 26⟩ .anlage true .ja = some .wiederherstellen ∧
    folge ⟨2026, 12, 26⟩ .kulturgattung true .nein = some .unberuecksichtigt ∧
    folge ⟨2026, 12, 26⟩ .anlage true .offen = some .wiederherstellungOffen ∧
    folge ⟨2026, 12, 26⟩ .pachtOderDinglichesRecht true .ja = some .unberuecksichtigt ∧
    folge ⟨2026, 12, 26⟩ .anlage false .ja = some .keine := by decide

example : einbeziehung ⟨2026, 12, 26⟩ true true .ja = some .nein ∧ einbeziehung ⟨2026, 12, 26⟩ false true .ja = some .ja ∧
    einbeziehung ⟨2026, 12, 26⟩ true false .offen = some .offen ∧ einstellungPflicht ⟨2026, 12, 26⟩ .ja = some .ja := by decide

example : verfuegungsverbot ⟨2026, 12, 26⟩ true true = some true ∧ verfuegungsverbot ⟨2026, 12, 26⟩ true false = some false ∧
    geldabfindungAuszahlung ⟨2026, 12, 26⟩ true false = some .gerichtserlag ∧
    lastSchicksal ⟨2026, 12, 26⟩ .dienstbarkeitOderReallast true .nein = some .erlischt := by decide

/-- Wald braucht mehr als zwei Drittel der Nutzungen: drei von fünf Berechtigten mit 60 von 100 Anteilen genügen nur außerhalb des Waldes. -/
theorem einzelteilung_wald_strenger :
    einzelteilungMehrheit ⟨2026, 12, 26⟩ false ⟨5, 3, 100, 60⟩ = some true ∧
    einzelteilungMehrheit ⟨2026, 12, 26⟩ true ⟨5, 3, 100, 60⟩ = some false ∧
    einzelteilungMehrheit ⟨2026, 12, 26⟩ true ⟨5, 3, 100, 67⟩ = some true := by decide

/-- Grenzen der Mehrheit: genau die Hälfte der Köpfe oder genau die Hälfte (Wald: genau zwei Drittel) der Nutzungen genügt nicht. -/
theorem einzelteilung_grenzen :
    einzelteilungMehrheit ⟨2026, 12, 26⟩ false ⟨4, 2, 100, 90⟩ = some false ∧
    einzelteilungMehrheit ⟨2026, 12, 26⟩ false ⟨5, 3, 100, 50⟩ = some false ∧
    einzelteilungMehrheit ⟨2026, 12, 26⟩ false ⟨5, 3, 100, 51⟩ = some true ∧
    einzelteilungMehrheit ⟨2026, 12, 26⟩ true ⟨5, 3, 300, 200⟩ = some false ∧
    einzelteilungMehrheit ⟨2013, 8, 31⟩ false ⟨5, 3, 100, 60⟩ = none ∧
    einzelteilungMehrheit ⟨2026, 12, 26⟩ false ⟨2, 3, 100, 60⟩ = none := by decide

/-- Waldgemeinschaften sind nie leichter zu teilen als andere (für jede Erklärung). -/
theorem wald_nie_leichter (s : Datum) (e : Erklaerung) (h : einzelteilungMehrheit s true e = some true) :
    einzelteilungMehrheit s false e = some true := by
  unfold einzelteilungMehrheit at h ⊢
  cases hc : (!gilt ⟨2013, 9, 1⟩ s || !e.gueltig)
  · simp [hc] at h ⊢
    exact ⟨h.1, by omega⟩
  · simp [hc] at h

example : einzelteilungMehrheit ⟨2026, 12, 26⟩ true ⟨9, 5, 90, 70⟩ = some true := by decide

/-- Rücktrittsfrist (§ 108 Abs 3): 30 Tage ab 1. Jänner 2026 sind der 31. Jänner, ein Samstag; rechtzeitig ist noch Montag, der
2. Februar, der 3. nicht mehr. -/
theorem ruecktritt_grenze :
    ruecktrittRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 2⟩ = some .ja ∧
    ruecktrittRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 3⟩ = some .nein ∧
    ruecktrittRechtzeitig ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = some .offen ∧
    ruecktrittRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = none := by decide +kernel

/-- Kostenantrag (§ 116 Abs 2): Zustellung am 11. Dezember 2026, das rechnerische Ende ist der 25. Dezember (Feiertag); die Frist läuft bis Montag,
28. Dezember. -/
theorem kostenantrag_grenze :
    kostenantragRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 28⟩ = some true ∧
    kostenantragRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩ = some false ∧
    kostenantragRechtzeitig ⟨1979, 8, 7⟩ ⟨1979, 8, 9⟩ = none := by decide +kernel

/-- Gerichtlich strafbare Taten sind nach § 117 Abs 1 keine Verwaltungsübertretung (für jeden Tatbestand, ab der Fassung). -/
theorem ktn_gericht_verdraengt (s : Datum) (t : Tatbestand) (h : gilt ⟨2020, 12, 16⟩ s = true) :
    strafe s t true = some .gerichtlich := by
  simp [strafe, h]

/-- Der Rahmen hängt nicht am Tatbestand: Alle neun werden gleich behandelt. Ausgewiesen: entfaltet im Wesentlichen nur die Definition. -/
theorem ktn_rahmen_gleich (s : Datum) (t u : Tatbestand) (g : Bool) : strafe s t g = strafe s u g := rfl

example : strafe ⟨2026, 12, 26⟩ .stoerung false = some (.uebertretung ⟨220000, 42⟩) ∧
    strafe ⟨2026, 12, 26⟩ .zeichen true = some .gerichtlich ∧ strafe ⟨2020, 12, 15⟩ .zeichen false = none := by decide

end AustrianLawLean.KtnFLG.Wirkungen
