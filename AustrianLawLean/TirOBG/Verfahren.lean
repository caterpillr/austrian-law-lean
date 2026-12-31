import AustrianLawLean.TirOBG.Bewilligung
import AustrianLawLean.Ortsbild.Anzeige
import AustrianLawLean.Ortsbild.Fristablauf
import AustrianLawLean.EABG.Verfahren

/-!
# Tiroler Stadt- und Ortsbildschutzgesetz 2021 (SOG 2021): Voraussetzungen, Solarfiktion und Herstellung des gesetzmäßigen Zustandes

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer 20000845, abgerufen am 25. Dezember 2026. § 5 (`LTI40055122`), § 7
(`LTI40051494`), § 19 (`LTI40055124`), § 21 (`LTI40055125`), § 22 (`LTI40051497`), § 23a (`LTI40055127`), § 24
(`LTI40049833`), § 25 (`LTI40045077`). Tiroler Bauordnung 2022 (TBO 2022, Gesetzesnummer 20000911): § 52a (`LTI40055080`),
§ 52b (`LTI40053254`), § 52c (`LTI40053250`).

Zitate:
* **§ 5 Abs 3:** „Die Behörde hat über Vorhaben zur Anbringung von Solarenergieanlagen mit einer Engpassleistung von maximal
  11 kW spätestens innerhalb von einem Monat nach dem Einlangen des vollständigen Bauansuchens zu entscheiden. Ergeht innerhalb
  dieser Frist keine Entscheidung der Behörde, so gilt die Genehmigung als erteilt, sofern die Kapazität der Solarenergieanlage
  die bestehende Kapazität des Anschlusses an das Verteilernetz nicht übersteigt.“
* **§ 5 Abs 4:** „§ 52a Abs. 2 und 6 und § 52b Abs. 1 Tiroler Bauordnung 2022 sowie § 9a des Tiroler Elektrizitätsgesetzes 2012, LGBL. Nr. 134/2011, in der jeweils geltenden Fassung, sind sinngemäß anzuwenden.“
* **§ 52a Abs 2 TBO 2022:** „Die Behörde hat innerhalb von 45 Tagen nach Einlangen eines Ansuchens oder einer Anzeige nach Abs. 1 lit. b bis e dem Antragsteller entweder mitzuteilen, dass das Ansuchen im Hinblick auf § 29 oder die Anzeige im Hinblick auf § 30 vollständig ist, oder ihm nach § 13 Abs. 3 AVG den Auftrag zu erteilen, das Ansuchen oder die Anzeige zu verbessern. Im Fall eines Auftrages nach § 13 Abs. 3 AVG hat die Behörde dem Antragsteller längstens innerhalb von vier Wochen nach Erfüllung dieses Verbesserungsauftrages mitzuteilen, dass das Ansuchen im Hinblick auf § 29 oder die Anzeige im Hinblick auf § 30 vollständig ist. Mit Zustellung der Mitteilung über die Vollständigkeit des Ansuchens beginnen die in den Abs. 4 und 5 genannten Entscheidungsfristen zu laufen. Lässt die Behörde die im ersten bzw. im zweiten Satz genannte Frist ohne entsprechende Mitteilung oder Aufforderung verstreichen, so beginnen die Entscheidungsfristen in den Abs. 4 und 5 mit Ablauf dieser Frist zu laufen.“
* **§ 52a Abs 6 TBO 2022:** „sind die Dauer der erforderlichen behördlichen Etappen für umfassende Modernisierungen des Netzes, die notwendig sind, um die Netzstabilität, -zuverlässigkeit und -sicherheit sicherzustellen sowie die Dauer von Verfahrens nach § 9a Abs. 5 des Tiroler Elektrizitätsgesetzes 2012 und von Verfahren vor dem Landesverwaltungsgericht, dem Verwaltungsgerichtshof oder dem Verfassungsgerichtshof nicht einzurechnen.“
* **§ 52b Abs 1 Satz 1 TBO 2022:** „finden die Bestimmungen des § 52a Abs. 1, 2 und 6 sinngemäß Anwendung, abweichend gilt jedoch, dass die Frist der Behörde für die Beurteilung der Vollständigkeit des Ansuchens 30 Tage beträgt.“
* **§ 22 Abs 5:** „und kann das Verfahren aus diesem Grund nicht fortgesetzt oder beendet werden, so kann die Behörde den Antrag in jeder Lage des Verfahrens zurückweisen.“
* **§ 7 Abs 1 lit c:** „wenn die prägende Wirkung des Gebäudes auf das Stadt- oder Ortsbild erhalten bleibt“.
* **§ 19 Abs 2 Satz 2:** „Der Abbruch von denkmalgeschützten Gebäuden oder Gebäudeteilen, für deren Abbruch eine rechtskräftige
  denkmalschutzrechtliche Bewilligung nicht vorliegt, ist nicht zulässig.“
* **§ 21 Abs 3 Satz 1:** „Der Inhaber der Bewilligung hat nach deren Erlöschen allfällige bereits errichtete Teile des Vorhabens
  unverzüglich zu beseitigen und den ursprünglichen Zustand wiederherzustellen.“
* **§ 24 Abs 1 Satz 4:** „Wird innerhalb eines Monats nach der Untersagung oder Einstellung der weiteren Ausführung nicht
  nachträglich um die Erteilung der Bewilligung angesucht oder wird diese versagt, so hat die Behörde dem Verantwortlichen je
  nach der Lage des Falles die Beseitigung der Anlage oder die Wiederherstellung des früheren Zustandes aufzutragen.“
* **§ 25 Satz 1:** „Charakteristische Gebäude sowie Gebäude und sonstige bauliche Anlagen in Ensembleschutzzonen sind vom
  Eigentümer oder vom Bauberechtigten in ihren für sie typischen architektonischen Elementen zu erhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:**
* § 5 Abs 3 und § 23a Abs 2 (Schutzzone) sind wortgleich in ihrer Rechtsfolge; `solarfiktion` gilt für beide. § 5 Abs 4 und § 23a
  Abs 3 ordnen § 52a Abs 2 TBO 2022 sinngemäß an: Die Monatsfrist beginnt nicht mit dem Einlangen, sondern mit der Zustellung der
  Vollständigkeitsmitteilung oder, wenn die Behörde die Frist dafür verstreichen lässt, mit deren Ablauf (45 Tage nach Einlangen,
  nach § 52b Abs 1 im Beschleunigungsgebiet 30 Tage; nach einem Verbesserungsauftrag vier Wochen nach dessen Erfüllung). Der
  Wortlaut ‚nach dem Einlangen‘ (§ 5 Abs 3) steht ebenso in § 52a Abs 4 TBO, den Abs 2 gleichfalls erst später beginnen lässt;
  der Verweis ist ausdrücklich und geht daher vor. Ob eine Frist an einem freien Tag weiterläuft, ist `offen` (`Ortsbild.Anzeige`),
  auch für die Frist der Vollständigkeitsmitteilung. Ergeht die Entscheidung innerhalb der Frist, gibt es keine Fiktion.
* § 52a Abs 6 TBO 2022: Zeiten für Netzmodernisierung, Verfahren nach § 9a Abs 5 TEG 2012 und vor den Gerichten zählen nicht mit.
  Liegt eine solche Zeit vor, ist nach dem rechnerischen Ende der Ausgang `offen` (Lesart: die Verlängerung wird nicht gerechnet).
* § 24 Abs 1 Satz 4: Die Monatsfrist ab Untersagung oder Einstellung wird nach § 33 Abs 2 AVG und Art 5 EuFrÜb gerechnet
  (`Grundlagen.Fristende.endeAvgOderArt5`); ebenso die von der Behörde gesetzte Frist des Abs 2.
* § 24 Abs 2 letzter Satz: Für Werbeeinrichtungen nach § 17 Abs 1 lit f gilt § 57 Tiroler Bauordnung 2022; das Modell antwortet
  dann nicht (`nichtGeregelt`).

## Geltungsbeginn

Wie in `TirOBG.Bewilligung` (`TirOBG.Bewilligung.geltungsbeginn`, 7. Juli 2026). Vor diesem Tag geben alle Funktionen `none`.
Gelesen: § 45 (Übergangsbestimmungen).

## Rechtsprechung

Abgefragt am 25. 12. 2026: `StadtOrtsbildSchG Tir 2021 §24` bei `Lvwg` 0 Treffer, `StadtOrtsbildSchG Tir 2003 §36` bei `Vwgh`
0 Treffer.

## Befunde

* **Solar ab 2027:** Für Ansuchen ab dem 1. Jänner 2027 gilt das Erneuerbaren-Ausbau-Beschleunigungsgesetz; die Fiktion
  nach dem SOG wird nicht gerechnet (`tir_solar_ab_2027_offen`). Die folgenden Sätze zu Solaranlagen betreffen
  Ansuchen bis 31. Dezember 2026.
* **Solar nur bis 11 kW:** Darüber entsteht durch Schweigen keine Genehmigung (`keine_fiktion_ueber_11kw`).
* **Ein zu starkes Netz hindert die Fiktion nicht, ein zu schwaches schon** (`anschluss_grenze`).
* **Ohne Untersagung läuft die Monatsfrist des § 24 Abs 1 nicht** (`ohne_untersagung_kein_auftrag`).
* **Denkmalschutz ohne Bewilligung verbietet den Abbruch, gleich wie wenig das Ortsbild leidet** (`denkmal_ohne_bewilligung`).

## Nicht modelliert

* § 9a des Tiroler Elektrizitätsgesetzes 2012 (sinngemäß anzuwenden) und die Aufforderung zur Verbesserung im Lauf des Verfahrens
  (§ 52a Abs 2 letzter Satz TBO): ihre Wirkung auf die Frist ordnet der Text nicht an.
* Die Genehmigungsfiktion des § 52a Abs 4 TBO 2022 für Vorhaben nach § 52c Abs 1 und 2 bis 100 kW (Bauverfahren; § 23 Abs 3 SOG 2021).
* § 7 Abs 2 verweist auf §§ 21 bis 25 (für § 25 in `instandsetzungsauftrag` berücksichtigt).
* Der Verweis auf die Tiroler Bauordnung 2022 in § 21 Abs 2 (Baubeginn, Vollendung, Erlöschen); § 19 Abs 3 ist `TirOBG.Bewilligung.anlageBewilligen`.
* § 24 wird nur für die Fälle gerechnet, in denen eine Bewilligung erforderlich ist; dass er nach § 7 Abs 2 schon ab der
  Mitteilung nach § 6 Abs 1 gilt, ist Teil der Eingabe `ohneBewilligung`.
* § 21 Abs 1 (Befristung, Auflagen, Bedingungen) und § 24 Abs 2 Satz 3 (sinngemäße Anwendung des § 4 Abs 3).
* § 22 Abs 1 bis 4 und 6 bis 8 (Form, Unterlagen, Gutachten), § 24 Abs 4 (Gutachten), § 26 bis § 42 (Beirat, Förderung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7, 19, 21, 22, 23a, 24, 25 Tiroler Stadt- und Ortsbildschutzgesetz 2021, §§ 52a, 52b Tiroler Bauordnung 2022 | `keine_fiktion_ueber_11kw`, `denkmal_ohne_bewilligung`

namespace AustrianLawLean.TirOBG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.TirOBG.Bewilligung (geltend geltungsbeginn)
open AustrianLawLean.Ortsbild.Anzeige (nachFristablauf fristende)
open AustrianLawLean.Ortsbild.Fristablauf

/-! ## § 5 Abs 3 und § 23a Abs 2: Genehmigungsfiktion für kleine Solaranlagen -/

/-- Ein Verbesserungsauftrag nach § 13 Abs 3 AVG: Zustellung des Auftrags und, falls schon erfüllt, Tag der Erfüllung. -/
structure Verbesserung where
  aufgetragenAm : Datum
  erfuelltAm : Option Datum
  deriving DecidableEq, Repr

/-- Die Angaben zur Vollständigkeit nach § 52a Abs 2 TBO 2022. `einlangen`: Einlangen des Bauansuchens;
`beschleunigungsgebiet`: § 52b Abs 1 (30 statt 45 Tage); `mitteilungAm`: Zustellung der Mitteilung über die Vollständigkeit,
`none`: keine; `verbesserung`: Verbesserungsauftrag, `none`: keiner. Ohne Verbesserungsauftrag ist das Ansuchen als vollständig
angenommen. -/
structure Ansuchen where
  einlangen : Datum
  beschleunigungsgebiet : Bool
  mitteilungAm : Option Datum
  verbesserung : Option Verbesserung
  deriving DecidableEq, Repr

/-- Liegt eines der Daten vor 2000 (dort rechnet die Tageszählung nicht)? -/
def Ansuchen.vor2000 (a : Ansuchen) : Bool :=
  decide (a.einlangen.jahr < 2000) || a.mitteilungAm.any (fun d => decide (d.jahr < 2000)) ||
    a.verbesserung.any (fun v => decide (v.aufgetragenAm.jahr < 2000) || v.erfuelltAm.any (fun d => decide (d.jahr < 2000)))

/-- Der Tag, an dem die Entscheidungsfrist zu laufen beginnt, als Spanne. -/
inductive Beginn where
  /-- Zwischen diesen zwei Tagen (bei offener Verschiebung am freien Tag), sonst derselbe Tag. -/
  | ab (frueh spaet : Datum)
  /-- Der Verbesserungsauftrag ist nicht erfüllt: Die Frist hat nicht begonnen. -/
  | nochNicht
  /-- Der Auftrag ging an einem Tag zu, an dem offen ist, ob die erste Frist schon abgelaufen war. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Frist läuft ab der Zustellung der Mitteilung oder mit Ablauf der Frist `e` (je nachdem, was früher ist). -/
private def beginnAus (e : Ende) (mitteilung : Option Datum) : Beginn :=
  match mitteilung with
  | some m => .ab (Datum.ofTag (Nat.min m.toTag e.frueh)) (Datum.ofTag (Nat.min m.toTag e.spaet))
  | none => .ab (Datum.ofTag e.frueh) (Datum.ofTag e.spaet)

/-- § 52a Abs 2 TBO 2022 (mit § 52b Abs 1): Beginn der Entscheidungsfrist. Die Frist für die erste Mitteilung oder Aufforderung
ist 45 Tage (Beschleunigungsgebiet 30), nach einem rechtzeitig erteilten Auftrag vier Wochen ab dessen Erfüllung; ein Auftrag erst
nach Ablauf der ersten Frist hält die schon begonnene Frist nicht an. -/
def fristbeginn (a : Ansuchen) : Beginn :=
  let e1 := fristende (Datum.plusTage a.einlangen (if a.beschleunigungsgebiet then 30 else 45))
  match a.verbesserung with
  | none => beginnAus e1 a.mitteilungAm
  | some v =>
    if v.aufgetragenAm.toTag ≤ e1.frueh then
      match v.erfuelltAm with
      | none => match a.mitteilungAm with
        | some m => .ab m m
        | none => .nochNicht
      | some f => beginnAus (fristende (Datum.plusTage f 28)) a.mitteilungAm
    else if e1.spaet < v.aufgetragenAm.toTag then beginnAus e1 a.mitteilungAm
    else .offen

/-- Ergebnis für die Solaranlage am Tag `heute`. -/
inductive Solar where
  /-- Die Genehmigung gilt als erteilt. -/
  | giltAlsErteilt
  /-- Keine Fiktion: über 11 kW, Anschlusskapazität überschritten oder rechtzeitig entschieden. -/
  | keineFiktion
  /-- Die Frist läuft noch (oder hat nicht begonnen). -/
  | laeuft
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 3 und 4, § 23a Abs 2 und 3: `a`: die Angaben zur Vollständigkeit; `leistungW`: Engpassleistung in Watt; `anlageW`,
`anschlussW`: Kapazität der Anlage und des Netzanschlusses; `hemmzeiten`: Es gibt Zeiten, die nach § 52a Abs 6 nicht
einzurechnen sind; `entschiedenAm`: Tag der Entscheidung. `none`: Einlangen vor `geltungsbeginn`. Für Ansuchen ab dem 1. Jänner 2027 (`EABG.Verfahren.inkrafttreten`) ist der
Ausgang `offen`: Dann entscheidet das EABG (`EABG.Verfahren.verfahren`; die Dachanlage ist frei, § 13 Abs 4 EABG). -/
def solarfiktion (a : Ansuchen) (leistungW anlageW anschlussW : Nat) (hemmzeiten : Bool) (entschiedenAm : Option Datum)
    (heute : Datum) : Option Solar :=
  geltend a.einlangen <|
    if EABG.Verfahren.inkrafttreten.toTag ≤ a.einlangen.toTag then .offen
    else if 11000 < leistungW ∨ anschlussW < anlageW then .keineFiktion
    else if a.vor2000 || decide (heute.jahr < 2000) || entschiedenAm.any (fun d => decide (d.jahr < 2000)) then .offen
    else
      match fristbeginn a with
      | .offen => .offen
      | .nochNicht => match entschiedenAm with
        | some _ => .keineFiktion
        | none => .laeuft
      | .ab frueh spaet =>
        let von := (fristende (Datum.plusMonate frueh 1)).frueh
        let bis_ := (fristende (Datum.plusMonate spaet 1)).spaet
        match entschiedenAm with
        | some d =>
          if d.toTag ≤ von then .keineFiktion
          else if d.toTag ≤ bis_ || hemmzeiten then .offen
          else .giltAlsErteilt
        | none =>
          if heute.toTag ≤ von then .laeuft
          else if heute.toTag ≤ bis_ || hemmzeiten then .offen
          else .giltAlsErteilt

/-- **Über 11 kW nie:** Gleich, wie lange die Behörde schweigt. -/
theorem keine_fiktion_ueber_11kw (a : Ansuchen) (l w s : Nat) (b : Bool) (d : Option Datum) (h : Datum) (hl : 11000 < l)
    (hg : ¬ a.einlangen.toTag < geltungsbeginn.toTag) (hk : a.einlangen.toTag < EABG.Verfahren.inkrafttreten.toTag) :
    solarfiktion a l w s b d h = some .keineFiktion := by
  unfold solarfiktion geltend
  rw [ite_eq_right hg, ite_eq_right (Nat.not_le.mpr hk), ite_eq_left (Or.inl hl)]

/-- **Die Anschlusskapazität ist eine harte Grenze:** Übersteigt die Anlage sie auch nur um ein Watt, keine Fiktion. -/
theorem anschluss_grenze (a : Ansuchen) (l s : Nat) (b : Bool) (d : Option Datum) (h : Datum)
    (hg : ¬ a.einlangen.toTag < geltungsbeginn.toTag) (hk : a.einlangen.toTag < EABG.Verfahren.inkrafttreten.toTag) :
    solarfiktion a l (s + 1) s b d h = some .keineFiktion := by
  unfold solarfiktion geltend
  rw [ite_eq_right hg, ite_eq_right (Nat.not_le.mpr hk), ite_eq_left (Or.inr (Nat.lt_succ_self s))]

/-- **Bis zur Gleichheit unschädlich:** Bis 11 kW und mit einer Anlage gleich dem Netzanschluss tritt nach dem spätesten Ende der
Monatsfrist, ohne Entscheidung und ohne nicht einzurechnende Zeiten, die Fiktion ein. -/
theorem anschluss_gleich_unschaedlich (a : Ansuchen) (l s : Nat) (h von bis_ : Datum) (hl : l ≤ 11000)
    (hg : ¬ a.einlangen.toTag < geltungsbeginn.toTag) (hk : a.einlangen.toTag < EABG.Verfahren.inkrafttreten.toTag)
    (hv : a.vor2000 = false) (hh : ¬ h.jahr < 2000)
    (hf : fristbeginn a = .ab von bis_) (h1 : ¬ h.toTag ≤ (fristende (Datum.plusMonate von 1)).frueh)
    (h2 : ¬ h.toTag ≤ (fristende (Datum.plusMonate bis_ 1)).spaet) :
    solarfiktion a l s s false none h = some .giltAlsErteilt := by
  unfold solarfiktion geltend
  have hn : ¬ (11000 < l ∨ s < s) := by omega
  rw [ite_eq_right hg, ite_eq_right (Nat.not_le.mpr hk), ite_eq_right hn]
  simp [hv, hh, hf, h1, h2]

/-- Muster: Ansuchen am Montag, 31. August 2026, außerhalb eines Beschleunigungsgebiets, ohne Mitteilung und ohne
Verbesserungsauftrag. Die 45 Tage enden am Donnerstag, 15. Oktober 2026. -/
def musterAnsuchen : Ansuchen := ⟨⟨2026, 8, 31⟩, false, none, none⟩

/-! ## § 7 Abs 1 und § 19 Abs 1 und 2: Bewilligungsvoraussetzungen -/

/-- Art des Vorhabens an einem charakteristischen Gebäude (§ 5 Abs 1). -/
inductive Art where
  | zubau
  | umbau
  /-- Andere Maßnahme; `antenneOderSolar`: die Ausweichregel (`keineAlternative`) gilt nur für Antennen- und Solaranlagen (lit c Z 1 und 4). -/
  | sonstige (antenneOderSolar : Bool)
  deriving DecidableEq, Repr

/-- § 7 Abs 1: Ist zu bewilligen? `fuegtSichEin`: Zubau fügt sich in das bestehende Gebäude ein (lit a); `elementeErhalten`
(lit b, mit Zusammenhang im Inneren); `wirkungErhalten` (lit c); für Antennen und Solar genügt auch `imWesentlichen` und kein
weniger beeinträchtigender Standort, der rechtlich, technisch und wirtschaftlich vertretbar ist (`keineAlternative`). `none`:
vor `geltungsbeginn`. -/
def erteilenGebaeude (stichtag : Datum) (art : Art) (fuegtSichEin elementeErhalten wirkungErhalten imWesentlichen
    keineAlternative : Wertung) : Option Wertung :=
  geltend stichtag <|
    match art with
    | .zubau => fuegtSichEin
    | .umbau => elementeErhalten
    | .sonstige false => wirkungErhalten
    | .sonstige true => Wertung.oder wirkungErhalten (Wertung.und imWesentlichen keineAlternative)

/-- **Die Ausweichregel hilft nur Antennen und Solar:** Für andere Maßnahmen zählt allein, ob die Wirkung erhalten bleibt. -/
theorem ausweichregel_nur_anlagen (stichtag : Datum) (f e w i a i' a' : Wertung) :
    erteilenGebaeude stichtag (.sonstige false) f e w i a = erteilenGebaeude stichtag (.sonstige false) f e w i' a' := rfl

/-- Welche lit des § 19 Abs 1 trifft das Vorhaben? -/
inductive Zonenvorhaben where
  /-- Neubau, Umbau oder sonstige Änderung eines nicht charakteristischen Gebäudes: lit a. -/
  | gebaeude
  /-- Zubau zu einem charakteristischen Gebäude: lit a **und** b. -/
  | zubauCharakteristisch
  /-- Umbau oder sonstige Änderung eines charakteristischen Gebäudes: lit a **und** c. -/
  | umbauCharakteristisch
  /-- Kein Gebäudevorhaben der lit a bis c: nur die Gepräge-Voraussetzung. -/
  | sonstiges
  /-- Andere bauliche Maßnahme (§ 17 Abs 1 lit d) an einem charakteristischen Gebäude: § 17 Abs 2 mit § 7 Abs 1 lit c. -/
  | andereMassnahmeCharakteristisch
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und § 20: Ist in der Schutzzone zu erteilen? Das Gepräge darf nicht beeinträchtigt sein, dazu lit a (`strassenbild`:
Einfügen in Straßenbild, Dachlandschaft, Baufluchten, Bauhöhen und Fassaden) und bei charakteristischen Gebäuden überdies lit b oder c
(`gebaeude`). In der Ensembleschutzzone (§ 20) müssen auch Sichtbeziehungen und Raumwirkungen gewahrt sein. Gilt nicht für
Antennen nach § 17 Abs 1 lit d Z 1 und lit g und Solaranlagen nach lit d Z 4 (§ 19 Abs 3). `none`: vor `geltungsbeginn`. -/
def erteilenZone (stichtag : Datum) (v : Zonenvorhaben) (ensembleschutzzone : Bool)
    (beeintraechtigt strassenbild gebaeude sichtbeziehungenGewahrt : Wertung) : Option Wertung :=
  geltend stichtag <|
    let lit : Wertung := match v with
      | .gebaeude => strassenbild
      | .zubauCharakteristisch | .umbauCharakteristisch => Wertung.und strassenbild gebaeude
      | .sonstiges => .ja
      | .andereMassnahmeCharakteristisch => gebaeude
    let ensemble : Wertung := if ensembleschutzzone then sichtbeziehungenGewahrt else .ja
    Wertung.und (Wertung.und (Wertung.nicht beeintraechtigt) lit) ensemble

/-- **Charakteristisch braucht beides:** Fügt sich der Zubau nicht ins Straßenbild ein, hilft auch die beste Einfügung ins Gebäude
nicht. -/
theorem zubau_braucht_strassenbild (stichtag : Datum) (e : Bool) (b g s : Wertung) (hg : ¬ stichtag.toTag < geltungsbeginn.toTag) :
    erteilenZone stichtag .zubauCharakteristisch e b .nein g s = some .nein := by
  unfold erteilenZone geltend
  rw [ite_eq_right hg]
  cases e <;> cases b <;> cases g <;> cases s <;> rfl

/-- § 19 Abs 2 und § 20: Abbruch eines **nicht** charakteristischen Gebäudes in der Schutzzone oder Ensembleschutzzone. `denkmal`:
denkmalgeschützt; `denkmalBewilligt`: rechtskräftige denkmalschutzrechtliche Bewilligung liegt vor; in der Ensembleschutzzone
müssen auch Sichtbeziehungen und Raumwirkungen gewahrt sein. `none`: vor `geltungsbeginn`. -/
def abbruchZone (stichtag : Datum) (denkmal denkmalBewilligt ensembleschutzzone : Bool)
    (beeintraechtigt sichtbeziehungenGewahrt : Wertung) : Option Wertung :=
  geltend stichtag <|
    if denkmal && !denkmalBewilligt then .nein
    else Wertung.und (Wertung.nicht beeintraechtigt) (if ensembleschutzzone then sichtbeziehungenGewahrt else .ja)

/-- **Denkmalschutz geht vor:** Ohne rechtskräftige Bewilligung darf nicht abgebrochen werden, auch wenn nichts beeinträchtigt
wird. -/
theorem denkmal_ohne_bewilligung (stichtag : Datum) (e : Bool) (b s : Wertung) (hg : ¬ stichtag.toTag < geltungsbeginn.toTag) :
    abbruchZone stichtag true false e b s = some .nein := by
  unfold abbruchZone geltend
  rw [ite_eq_right hg]
  rfl

/-! ## § 21 Abs 3 und § 22 Abs 5 -/

/-- § 21 Abs 3: Nach dem Erlöschen der Bewilligung sind bereits errichtete Teile zu beseitigen; kommt der Inhaber dem nicht nach,
hat die Behörde es mit Bescheid aufzutragen. Ergebnis: Ist ein Auftrag zu erlassen? Angenommen ist, dass kein Bau- oder
Straßenbauverfahren geführt wird (§ 23 Abs 3). `none`: vor `geltungsbeginn`. -/
def beseitigungsauftragNachErloeschen (stichtag : Datum) (erloschen errichteteTeile beseitigt wiederhergestellt : Bool) :
    Option Bool :=
  geltend stichtag (erloschen && errichteteTeile && !(beseitigt && wiederhergestellt))

/-- § 22 Abs 5: Darf die Behörde den elektronischen Antrag zurückweisen? Nur wenn verlangte physische Ausfertigungen nicht
fristgerecht kamen **und** das Verfahren deshalb nicht fortgesetzt oder nicht beendet werden kann (Lesart: „nicht fortgesetzt
oder beendet werden“ genügt für jedes der beiden). `none`: vor `geltungsbeginn`. -/
def zurueckweisenDarf (stichtag : Datum) (ausfertigungenVerlangt fristgerechtUebermittelt fortsetzbar beendbar : Bool) : Option Bool :=
  geltend stichtag (ausfertigungenVerlangt && !fristgerechtUebermittelt && (!fortsetzbar || !beendbar))

/-! ## § 24: Herstellung des gesetzmäßigen Zustandes -/

/-- Was hat die Behörde aufzutragen? -/
inductive Auftrag where
  /-- Weitere Ausführung untersagen (Abs 1 Satz 1). -/
  | untersagen
  /-- Beseitigung oder Wiederherstellung (Abs 1 Satz 4, Abs 2 Satz 2). -/
  | beseitigen
  /-- Frist zum nachträglichen Ansuchen setzen (Abs 2 Satz 1). -/
  | fristSetzen
  /-- Die Frist läuft, oder über das Ansuchen ist noch nicht entschieden. -/
  | abwarten
  | keiner
  /-- Werbeeinrichtungen nach § 17 Abs 1 lit f: § 57 Tiroler Bauordnung 2022. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 1: Ausführung ohne die erforderliche Bewilligung, **während sie läuft**. `untersagtAm`: Tag der Untersagung oder
Einstellung, `none`: noch nicht; `angesuchtAm`: nachträgliches Ansuchen; `versagt`: die Bewilligung wurde versagt. Bei Untersagung vor 2000 rechnet die
Tageszählung nicht: `offen`. Angenommen ist, dass kein Bau- oder Straßenbauverfahren geführt wird (§ 23 Abs 3: dann gilt an
Stelle des § 24 das Baurecht). `none`: vor `geltungsbeginn`. -/
def auftragBeiAusfuehrung (heute : Datum) (ohneBewilligung : Bool) (untersagtAm angesuchtAm : Option Datum)
    (versagt : Bool) : Option Auftrag :=
  geltend heute <|
    if !ohneBewilligung then .keiner
    else match untersagtAm with
      | none => .untersagen
      | some u =>
        if versagt then .beseitigen
        else if u.jahr < 2000 then .offen
        else match versaeumt (endeAvgOderArt5 (Datum.plusMonate u 1)) angesuchtAm heute with
          | .ja => .beseitigen
          | .nein => .abwarten
          | .offen => .offen

/-- **Ohne Untersagung läuft keine Frist:** Solange nicht untersagt ist, kommt nie ein Beseitigungsauftrag, sondern zuerst die
Untersagung. -/
theorem ohne_untersagung_kein_auftrag (h : Datum) (a : Option Datum) (v : Bool) (hg : ¬ h.toTag < geltungsbeginn.toTag) :
    auftragBeiAusfuehrung h true none a v = some .untersagen := by
  unfold auftragBeiAusfuehrung geltend
  rw [ite_eq_right hg]
  rfl

/-- § 24 Abs 2 und 3: Das Vorhaben ist **ausgeführt**. `bewilligungsbeduerftigeAbweichung`: bei einer Abweichung von der
Bewilligung, ob die Abweichung selbst eine Bewilligung nach § 17 Abs 1 oder § 18 Abs 1 gebraucht hätte (Abs 3; `true` auch für
die Ausführung ganz ohne Bewilligung); `werbeeinrichtungLitF`: § 17 Abs 1 lit f. `fristBis`: von der Behörde gesetztes Fristende,
`none`: noch nicht gesetzt. Bei Fristende vor 2000: `offen`. Angenommen ist, dass kein Bau- oder
Straßenbauverfahren geführt wird (§ 23 Abs 3). `none`: vor `geltungsbeginn`. -/
def auftragNachAusfuehrung (heute : Datum) (bewilligungsbeduerftigeAbweichung werbeeinrichtungLitF : Bool)
    (fristBis angesuchtAm : Option Datum) (versagt : Bool) : Option Auftrag :=
  geltend heute <|
    if !bewilligungsbeduerftigeAbweichung then .keiner
    else if werbeeinrichtungLitF then .nichtGeregelt
    else if versagt then .beseitigen
    else match fristBis with
      | none => if angesuchtAm.isSome then .abwarten else .fristSetzen
      | some f =>
        if f.jahr < 2000 then .offen else
        match versaeumt (endeAvgOderArt5 f) angesuchtAm heute with
        | .ja => .beseitigen
        | .nein => .abwarten
        | .offen => .offen

/-! ## § 25: Erhaltung -/

/-- § 25 (mit § 7 Abs 2 und § 18 Abs 1): Hat die Behörde Instandsetzungsmaßnahmen aufzutragen? Charakteristische Gebäude und
Anlagen in Ensembleschutzzonen; `vorlaeufig`: schon ab Zustellung der Mitteilung nach § 6 Abs 1 (§ 7 Abs 2) oder während der
vorläufigen Bewilligungspflicht für im Entwurf als charakteristisch festgelegte Gebäude und für Ensembleschutzzonen (§ 18 Abs 1);
`erhalten`: die typischen architektonischen Elemente sind erhalten. `none`: vor `geltungsbeginn`. -/
def instandsetzungsauftrag (stichtag : Datum) (charakteristisch ensembleschutzzone vorlaeufig : Bool) (erhalten : Wertung) :
    Option Wertung :=
  geltend stichtag (if charakteristisch || ensembleschutzzone || vorlaeufig then Wertung.nicht erhalten else .nein)

/-! ## Grenzfälle -/

/-- Beispiele zu § 5 Abs 3 und § 52a Abs 2 TBO: Ansuchen am Montag, 31. August 2026, keine Mitteilung: Die 45 Tage enden am
Donnerstag, 15. Oktober; der Monat danach am 15. November, einem Sonntag, verschoben auf den 16. November. Am 29. Oktober läuft die Frist
noch, am 16. November ist offen, am 17. November gilt die Genehmigung. -/
example : let a := musterAnsuchen
    solarfiktion a 9000 9000 9000 false none ⟨2026, 10, 29⟩ = some .laeuft ∧
    solarfiktion a 9000 9000 9000 false none ⟨2026, 11, 16⟩ = some .offen ∧
    solarfiktion a 9000 9000 9000 false none ⟨2026, 11, 17⟩ = some .giltAlsErteilt ∧
    solarfiktion a 9000 9000 9000 true none ⟨2026, 11, 17⟩ = some .offen ∧
    solarfiktion a 11000 9000 9000 false none ⟨2026, 11, 17⟩ = some .giltAlsErteilt ∧
    solarfiktion a 11001 9000 9000 false none ⟨2026, 11, 17⟩ = some .keineFiktion ∧
    solarfiktion a 9000 9001 9000 false none ⟨2026, 11, 17⟩ = some .keineFiktion ∧
    solarfiktion a 9000 8000 9000 false (some ⟨2026, 11, 15⟩) ⟨2026, 12, 29⟩ = some .keineFiktion ∧
    solarfiktion a 9000 8000 9000 false (some ⟨2026, 11, 17⟩) ⟨2026, 12, 29⟩ = some .giltAlsErteilt := by decide +kernel

/-- Mitteilung am 28. September 2026: Frist bis 28. Oktober. Im Beschleunigungsgebiet enden die 30 Tage schon am 30. September. -/
example : let a : Ansuchen := ⟨⟨2026, 8, 31⟩, false, some ⟨2026, 9, 28⟩, none⟩
    let g : Ansuchen := ⟨⟨2026, 8, 31⟩, true, none, none⟩
    fristbeginn a = .ab ⟨2026, 9, 28⟩ ⟨2026, 9, 28⟩ ∧ fristbeginn musterAnsuchen = .ab ⟨2026, 10, 15⟩ ⟨2026, 10, 15⟩ ∧
    fristbeginn g = .ab ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ ∧
    solarfiktion a 9000 9000 9000 false none ⟨2026, 10, 28⟩ = some .laeuft ∧
    solarfiktion a 9000 9000 9000 false none ⟨2026, 10, 29⟩ = some .giltAlsErteilt := by decide +kernel

/-- Verbesserungsauftrag am 28. September 2026 zugestellt: ohne Erfüllung hat die Frist nicht begonnen; am 29. Oktober erfüllt enden die vier
Wochen am Donnerstag, 26. November, die Frist dann am 28. Dezember (26. Dezember ist ein Feiertag und Samstag). Ein Auftrag erst am 16. Oktober, nach Ablauf der
45 Tage, ändert den Beginn nicht; bei Zustellung am 15. Oktober selbst gilt er als rechtzeitig. -/
example : let v (z : Datum) (f : Option Datum) : Ansuchen := ⟨⟨2026, 8, 31⟩, false, none, some ⟨z, f⟩⟩
    fristbeginn (v ⟨2026, 9, 28⟩ none) = .nochNicht ∧
    solarfiktion (v ⟨2026, 9, 28⟩ none) 9000 9000 9000 false none ⟨2027, 3, 31⟩ = some .laeuft ∧
    fristbeginn (v ⟨2026, 9, 28⟩ (some ⟨2026, 10, 29⟩)) = .ab ⟨2026, 11, 26⟩ ⟨2026, 11, 26⟩ ∧
    fristbeginn (v ⟨2026, 10, 16⟩ (some ⟨2026, 10, 29⟩)) = .ab ⟨2026, 10, 15⟩ ⟨2026, 10, 15⟩ ∧
    fristbeginn (v ⟨2026, 10, 15⟩ none) = .nochNicht := by decide +kernel

example : solarfiktion musterAnsuchen 11000 8000 8000 false none ⟨2026, 11, 17⟩ = some .giltAlsErteilt :=
  anschluss_gleich_unschaedlich _ _ _ _ ⟨2026, 10, 15⟩ ⟨2026, 10, 15⟩ (by decide) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Fällt das Ende der 45 Tage auf Samstag, 17. Oktober 2026 (Ansuchen am 2. September), ist ein Auftrag am Montag, 19. Oktober, offen
rechtzeitig; am Dienstag kommt er zu spät. -/
example : let v (z : Datum) : Ansuchen := ⟨⟨2026, 9, 2⟩, false, none, some ⟨z, none⟩⟩
    fristbeginn (v ⟨2026, 10, 17⟩) = .nochNicht ∧ fristbeginn (v ⟨2026, 10, 19⟩) = .offen ∧
    fristbeginn (v ⟨2026, 10, 20⟩) = .ab ⟨2026, 10, 17⟩ ⟨2026, 10, 19⟩ := by decide +kernel

/-- Daten vor 2000 rechnet das Modul nicht: offen. Eine Entscheidung am Tag des rechnerischen Endes (16. November) ist offen,
ein nicht erfüllter Auftrag hält die Frist auch bei einer Entscheidung an (keine Fiktion). -/
example :
    (⟨⟨2000, 1, 1⟩, false, some ⟨2000, 1, 1⟩, some ⟨⟨2000, 1, 1⟩, some ⟨2000, 1, 1⟩⟩⟩ : Ansuchen).vor2000 = false ∧
    (⟨⟨1999, 1, 1⟩, false, none, none⟩ : Ansuchen).vor2000 = true ∧
    (⟨⟨2026, 8, 31⟩, false, some ⟨1999, 1, 1⟩, none⟩ : Ansuchen).vor2000 = true ∧
    (⟨⟨2026, 8, 31⟩, false, none, some ⟨⟨1999, 1, 1⟩, none⟩⟩ : Ansuchen).vor2000 = true ∧
    (⟨⟨2026, 8, 31⟩, false, none, some ⟨⟨2026, 9, 28⟩, some ⟨1999, 1, 1⟩⟩⟩ : Ansuchen).vor2000 = true ∧
    solarfiktion ⟨⟨2026, 8, 31⟩, false, some ⟨1999, 1, 1⟩, none⟩ 9000 9000 9000 false none ⟨2026, 12, 29⟩ = some .offen ∧
    solarfiktion musterAnsuchen 9000 9000 9000 false none ⟨1999, 6, 1⟩ = some .offen ∧
    solarfiktion musterAnsuchen 9000 9000 9000 false (some ⟨1999, 6, 1⟩) ⟨2026, 12, 29⟩ = some .offen ∧
    solarfiktion musterAnsuchen 9000 9000 9000 false (some ⟨2000, 1, 1⟩) ⟨2000, 1, 1⟩ = some .keineFiktion ∧
    solarfiktion musterAnsuchen 9000 9000 9000 false (some ⟨2026, 11, 16⟩) ⟨2026, 12, 29⟩ = some .offen ∧
    solarfiktion ⟨⟨2026, 8, 31⟩, false, none, some ⟨⟨2026, 9, 28⟩, none⟩⟩ 9000 9000 9000 false (some ⟨2026, 12, 29⟩) ⟨2027, 1, 28⟩
      = some .keineFiktion := by decide +kernel

example : solarfiktion musterAnsuchen 20000 1 1 false none ⟨2028, 1, 1⟩ = some .keineFiktion :=
  keine_fiktion_ueber_11kw _ _ _ _ _ _ _ (by decide) (by decide +kernel) (by decide +kernel)

example : solarfiktion musterAnsuchen 5000 5001 5000 false none ⟨2028, 1, 1⟩ = some .keineFiktion :=
  anschluss_grenze _ _ _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- Beispiele zu §§ 7 und 19. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    erteilenGebaeude t .zubau .ja .nein .nein .nein .nein = some .ja ∧
    erteilenGebaeude t .umbau .ja .nein .ja .ja .ja = some .nein ∧
    erteilenGebaeude t (.sonstige true) .nein .nein .nein .ja .ja = some .ja ∧
    erteilenGebaeude t (.sonstige false) .nein .nein .nein .ja .ja = some .nein ∧
    erteilenGebaeude t (.sonstige true) .nein .nein .nein .ja .nein = some .nein ∧
    erteilenZone t .gebaeude false .nein .ja .nein .nein = some .ja ∧
    erteilenZone t .umbauCharakteristisch false .nein .ja .nein .nein = some .nein ∧
    erteilenZone t .umbauCharakteristisch false .nein .ja .ja .nein = some .ja ∧
    erteilenZone t .gebaeude true .nein .ja .ja .nein = some .nein ∧
    erteilenZone t .sonstiges false .ja .ja .ja .ja = some .nein ∧
    erteilenZone t .gebaeude false .nein .offen .ja .ja = some .offen ∧
    abbruchZone t false false false .nein .nein = some .ja ∧ abbruchZone t true true false .nein .nein = some .ja ∧
    abbruchZone t false false false .ja .ja = some .nein ∧
    abbruchZone t false false true .nein .nein = some .nein ∧
    erteilenZone t .andereMassnahmeCharakteristisch false .nein .nein .nein .nein = some .nein := by decide +kernel

example : abbruchZone ⟨2027, 1, 4⟩ true false false .nein .ja = some .nein := denkmal_ohne_bewilligung _ _ _ _ (by decide +kernel)

example : erteilenGebaeude ⟨2027, 1, 4⟩ (.sonstige false) .ja .ja .nein .ja .ja
    = erteilenGebaeude ⟨2027, 1, 4⟩ (.sonstige false) .ja .ja .nein .nein .nein := ausweichregel_nur_anlagen _ _ _ _ _ _ _ _

/-- Beispiele zu §§ 21, 22, 24 und 25: Untersagung am Montag, 4. Jänner 2027: ohne Ansuchen bis 4. Februar abwarten, am 5. Februar
Beseitigung. -/
example : let u : Datum := ⟨2027, 1, 4⟩
    auftragBeiAusfuehrung ⟨2027, 2, 4⟩ true (some u) none false = some .abwarten ∧
    auftragBeiAusfuehrung ⟨2027, 2, 5⟩ true (some u) none false = some .beseitigen ∧
    auftragBeiAusfuehrung ⟨2027, 3, 1⟩ true (some u) (some ⟨2027, 2, 4⟩) false = some .abwarten ∧
    auftragBeiAusfuehrung ⟨2027, 1, 5⟩ true (some u) (some ⟨2027, 1, 5⟩) true = some .beseitigen ∧
    auftragBeiAusfuehrung ⟨2027, 1, 5⟩ false none none false = some .keiner := by decide +kernel

example : let h : Datum := ⟨2027, 3, 1⟩
    auftragNachAusfuehrung h true false none none false = some .fristSetzen ∧
    auftragNachAusfuehrung h false false none none false = some .keiner ∧
    auftragNachAusfuehrung h true true none none false = some .nichtGeregelt ∧
    auftragNachAusfuehrung h true false (some ⟨2027, 2, 1⟩) none false = some .beseitigen ∧
    auftragNachAusfuehrung h true false (some ⟨2027, 4, 1⟩) none false = some .abwarten ∧
    auftragNachAusfuehrung h true false none none true = some .beseitigen ∧
    auftragNachAusfuehrung h true false none (some ⟨2027, 2, 1⟩) false = some .abwarten := by decide +kernel

example : auftragBeiAusfuehrung ⟨2028, 1, 1⟩ true none none false = some .untersagen :=
  ohne_untersagung_kein_auftrag _ _ _ (by decide +kernel)

example : let t : Datum := ⟨2027, 1, 4⟩
    beseitigungsauftragNachErloeschen t true true false false = some true ∧
    beseitigungsauftragNachErloeschen t true true true false = some true ∧
    beseitigungsauftragNachErloeschen t true true true true = some false ∧
    beseitigungsauftragNachErloeschen t false true false false = some false ∧
    zurueckweisenDarf t true false false false = some true ∧ zurueckweisenDarf t true false true true = some false ∧
    zurueckweisenDarf t true false true false = some true ∧ zurueckweisenDarf t true true false false = some false ∧
    instandsetzungsauftrag t true false false .nein = some .ja ∧
    instandsetzungsauftrag t false true false .offen = some .offen ∧
    instandsetzungsauftrag t false false true .nein = some .ja ∧
    instandsetzungsauftrag t false false false .nein = some .nein := by decide +kernel

/-- Grenztag des EABG: Ein Ansuchen am 31. Dezember 2026 rechnet noch nach dem SOG, am 1. Jänner 2027 nicht mehr. -/
theorem tir_solar_ab_2027_offen :
    solarfiktion ⟨⟨2026, 12, 31⟩, false, none, none⟩ 12000 12000 12000 false none ⟨2027, 6, 1⟩ = some .keineFiktion ∧
    solarfiktion ⟨⟨2027, 1, 1⟩, false, none, none⟩ 12000 12000 12000 false none ⟨2027, 6, 1⟩ = some .offen := by
  decide +kernel

/-- Grenztag des Geltungsbeginns: am 6. Juli 2026 nichts geregelt. -/
theorem tir_verfahren_vor_geltungsbeginn_keine_antwort :
    solarfiktion ⟨⟨2026, 7, 6⟩, false, none, none⟩ 5000 1 1 false none ⟨2027, 1, 1⟩ = none ∧ abbruchZone ⟨2026, 7, 6⟩ true false false .nein .ja = none ∧
    auftragBeiAusfuehrung ⟨2026, 7, 6⟩ true none none false = none ∧
    erteilenZone ⟨2026, 7, 6⟩ .gebaeude false .nein .ja .ja .ja = none ∧
    erteilenZone ⟨2026, 7, 7⟩ .gebaeude false .nein .ja .ja .ja = some .ja := by decide +kernel

example : erteilenZone ⟨2027, 1, 4⟩ .zubauCharakteristisch false .nein .nein .ja .ja = some .nein :=
  zubau_braucht_strassenbild _ _ _ _ _ (by decide +kernel)

end AustrianLawLean.TirOBG.Verfahren
