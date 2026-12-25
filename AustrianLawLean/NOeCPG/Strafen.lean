import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeCPG.Verfahren

/-!
# NÖ Campingplatzgesetz 1999: Instandhaltung, Beseitigungsauftrag, Verwaltungsübertretungen, Altbestand (§§ 10, 11, 12 Abs 1 NÖ CPG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 25. Dezember 2026, CC BY 4.0 (Gesetzesnummer `20000657`). Dokumentnummern:
§ 10 `LNO40005920`, § 11 `LNO40005921` (beide seit 1. Jänner 2015), § 12 `LNO40082296`; § 22 VStG `NOR40147707`.

Zitate:
* **§ 10 Abs 1:** „Der Betreiber hat dafür zu sorgen, daß der Campingplatz in einem der Anzeige und den Bestimmungen dieses Gesetzes
  entsprechenden Zustand erhalten wird.“
* **§ 10 Abs 4 Satz 1:** „Den Organen der Behörde und den beauftragten Sachverständigen ist der Zutritt zu allen Teilen des
  Campingplatzes während der Betriebszeiten zu gestatten.“
* **§ 11 Abs 2:** „Übertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde mit einer Geldstrafe von € 220,– bis zu € 7.300,–,
  zugleich für den Fall ihrer Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu 2 Wochen zu bestrafen.“
* **§ 12 Abs 1:** „sind innerhalb von 10 Jahren nach Inkrafttreten dieses Gesetzes an diese Bestimmungen anzupassen.“
* **§ 12 Abs 2:** „Wird der Verpflichtung nach Abs. 1 nicht entsprochen, gilt § 10 sinngemäß.“

* **§ 20 VStG (`NOR12063103`):** „Überwiegen die Milderungsgründe die Erschwerungsgründe beträchtlich oder ist der Beschuldigte ein
  Jugendlicher, so kann die Mindeststrafe bis zur Hälfte unterschritten werden.“

* **§ 22 Abs 1 VStG (`NOR40147707`):** „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als
  Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung bildet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 10 und 11 gelten in der gelesenen Fassung seit 1. Jänner 2015. `strafbar`, `verjaehrung` und `beseitigungZ2` sagen für frühere
Tage nichts; `instandhaltungsauftrag`, `beseitigungZ1`, `strafeImRahmen` und die Funktionen zu § 12 haben keinen Stichtag
(heutige Fassung). Für die Verjährung gilt
§ 31 Abs 1 VStG mit einer Jahresfrist seit 1. Juli 2013. Der Tag des Inkrafttretens des Gesetzes (§ 13: Monatserster nach der
Kundmachung) ist in den gelesenen Texten nicht genannt und darum eine Eingabe (`anpassungsfristEnde`).

## Rechtsprechung

Keine Entscheidung zu §§ 10 bis 12 NÖ CPG gefunden. Abgefragt am 25. Dezember 2026 im RIS: VwGH, Norm und Suchworte ‚CampingplatzG NÖ
1999‘ (0 Treffer); Landesverwaltungsgerichte, Suchworte ‚NÖ Campingplatzgesetz‘ (7 Treffer, keine zum Campingplatzgesetz).

## Befunde

* **Ein unzulässiger Schwarzbau ist wegzuräumen, ohne auf eine Anzeige zu warten (`unzulaessig_reicht`):** § 10 Abs 3 Z 1 lit a und b
  sind Alternativen.
* **Nach der Betriebseinstellung ein Jahr (`einstellung_jahr`):** Erst wenn der Betreiber die Herstellung nicht innerhalb eines Jahres
  ausführt, ist sie anzuordnen.
* **Mindeststrafe 220 Euro, ausnahmsweise 110 (`strafrahmen_noecpg`):** Anders als § 15 K-CPG nennt § 11 eine Untergrenze; sie
  kann nach § 20 VStG bis zur Hälfte unterschritten werden.
* **Verjährung nach einem Jahr ohne Verfolgungshandlung (`verjaehrung_noecpg`).**

**Annahmen (Lesarten):** (1) Ein Jahr nach der Einstellung endet am gleichen Tag (`Datum.plusJahre`); am Tag selbst läuft die Frist noch.
(2) Die Entscheidung, ob ein Platz unzulässig ist, ist eine Wertung. (3) Der Betrieb ohne Feststellung ist ein fortgesetztes Verhalten;
die Verjährung beginnt mit seinem Ende (Eingabe `beendet`). (4) Ob das Ende einer Jahres- oder Zehnjahresfrist an einem freien Tag
auf den nächsten Werktag rückt, ist offen (§ 33 Abs 2 AVG oder Art 5 EuFrÜb). (5) Ob § 11 Abs 1 Z 2 einen Altbestand ohne
Feststellung nach § 4 erfasst, sagt der Text nicht: offen. (6) Eine verspätete Anzeige (§ 3 Abs 1: mindestens sechs, früher acht
Wochen vorher) erfüllt § 11 Abs 1 Z 1 und § 10 Abs 3 Z 1 vielleicht: Der Text sagt nicht, ob der Platz dann ‚ohne Anzeige‘ errichtet
ist. Das Modell antwortet `offen`, auch wenn die Rechtzeitigkeit selbst offen ist.

## Nicht modelliert

§ 10 Abs 2 Satz 2 (Sachverständige, Untersuchungen, Gutachten: Ermessen); die Überprüfung selbst; die Bemessung (§ 19 VStG), Kumulation
(§ 22 VStG) und Tilgung; § 13 (Außerkrafttreten des Camping- und Jugendlagerplatzgesetzes).
-/

-- Modultabelle: §§ 10, 11, 12 Abs 1 NÖ CPG | `unzulaessig_reicht`, `einstellung_jahr`, `errichtung_anzeige_faelle`, `strafrahmen_noecpg`, `anpassung_frist`, `verjaehrung_noecpg`

namespace AustrianLawLean.NOeCPG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Ende Regel)

/-- Ist die Frist mit dem rechnerisch letzten Tag `ende` am Tag `stichtag` sicher vorbei? An den Tagen, bis zu denen § 33 Abs 2 AVG
    oder Art 5 EuFrÜb das Ende verschieben könnten, `offen`; ebenso, wenn eines der Daten vor 2000 liegt (so weit rechnet die
    Tageszählung nicht; das Gesetz gilt seit 1999). -/
def fristVorbei (ende stichtag : Datum) : Wertung :=
  if Datum.lt ende ⟨2000, 1, 1⟩ || Datum.lt stichtag ⟨2000, 1, 1⟩ then .offen else
  ((Ende.aus ende.toTag
    (Nat.max (Regel.ende .avg33 (argKalender .offen) ende.toTag).spaet
      (Regel.ende .art5 (argKalender .offen) ende.toTag).spaet)).rechtzeitig stichtag.toTag).nicht

/-! ## Instandhaltung und Auftrag (§ 10 Abs 1 und 2) -/

/-- § 10 Abs 2: Hat die Behörde (nach Überprüfung) die Herstellung zu verfügen? Ja, wenn der Betreiber den Zustand nicht erhält. -/
def instandhaltungsauftrag (zustandEntspricht : Wertung) : Wertung := zustandEntspricht.nicht

theorem instandhaltung_faelle :
    instandhaltungsauftrag .nein = .ja ∧ instandhaltungsauftrag .ja = .nein ∧ instandhaltungsauftrag .offen = .offen := by
  decide

/-! ## Stand der Errichtungsanzeige (§ 3) -/

/-- Wie die Errichtung oder Erweiterung angezeigt wurde. -/
inductive Anzeige where
  /-- keine Anzeige -/
  | keine
  /-- angezeigt, aber nicht sicher rechtzeitig (§ 3 Abs 1) -/
  | verspaetet
  /-- rechtzeitig angezeigt -/
  | rechtzeitig
  deriving DecidableEq, Repr

/-- Ist die Handlung ‚ohne Anzeige‘ geschehen? Ohne Anzeige `ja`, rechtzeitig `nein`, verspätet `offen` (Annahme (6)). -/
def ohneAnzeige : Anzeige → Wertung
  | .keine => .ja
  | .verspaetet => .offen
  | .rechtzeitig => .nein

/-- Stand der Anzeige aus den Daten: `anzeige` ist der Tag der Anzeige (`none`: keine), `beginn` der Beginn der Errichtung. Die
    Rechtzeitigkeit kommt aus `Verfahren.anzeigeRechtzeitig`; ist sie nicht sicher, gilt die Anzeige als verspätet. -/
def anzeigeStand (anzeige : Option Datum) (beginn : Datum) : Anzeige :=
  match anzeige with
  | none => .keine
  | some a =>
    match Verfahren.anzeigeRechtzeitig a beginn with
    | .ja => .rechtzeitig
    | .nein => .verspaetet
    | .offen => .verspaetet

theorem anzeige_stand_faelle :
    anzeigeStand none ⟨2026, 6, 1⟩ = .keine ∧ anzeigeStand (some ⟨2026, 4, 20⟩) ⟨2026, 6, 1⟩ = .rechtzeitig ∧
      anzeigeStand (some ⟨2026, 4, 21⟩) ⟨2026, 6, 1⟩ = .verspaetet ∧ anzeigeStand (some ⟨2026, 6, 2⟩) ⟨2026, 6, 1⟩ = .verspaetet ∧
      anzeigeStand (some ⟨2026, 5, 1⟩) ⟨2026, 6, 14⟩ = .verspaetet := by
  decide +kernel

/-! ## Beseitigungsauftrag (§ 10 Abs 3) -/

/-- § 10 Abs 3 Z 1: ein ohne Anzeige errichteter oder erweiterter Platz. -/
structure Schwarzbau where
  /-- wie die Errichtung oder Erweiterung angezeigt wurde. -/
  anzeige : Anzeige
  /-- der Platz ist unzulässig (lit a). -/
  unzulaessig : Wertung := .offen
  /-- die Behörde hat eine Frist zur Anzeige bestimmt und sie ist ohne Anzeige abgelaufen (lit b). -/
  fristVersaeumt : Bool

/-- § 10 Abs 3 Z 1: Ist die Herstellung des früheren Zustandes anzuordnen? -/
def beseitigungZ1 (s : Schwarzbau) : Wertung :=
  (ohneAnzeige s.anzeige).und (s.unzulaessig.oder (Wertung.ofBool s.fristVersaeumt))

/-- Lit a genügt allein. -/
theorem unzulaessig_reicht (s : Schwarzbau) (h : s.anzeige = .keine) (u : s.unzulaessig = .ja) :
    beseitigungZ1 s = .ja := by
  unfold beseitigungZ1 ohneAnzeige
  rw [h, u]
  cases s.fristVersaeumt <;> decide

example : beseitigungZ1 { anzeige := .keine, unzulaessig := .ja, fristVersaeumt := false } = .ja :=
  unzulaessig_reicht _ rfl rfl

theorem z1_faelle :
    beseitigungZ1 { anzeige := .keine, unzulaessig := .nein, fristVersaeumt := true } = .ja ∧
      beseitigungZ1 { anzeige := .keine, unzulaessig := .nein, fristVersaeumt := false } = .nein ∧
      beseitigungZ1 { anzeige := .keine, fristVersaeumt := false } = .offen ∧
      beseitigungZ1 { anzeige := .rechtzeitig, unzulaessig := .ja, fristVersaeumt := true } = .nein ∧
      beseitigungZ1 { anzeige := .verspaetet, unzulaessig := .ja, fristVersaeumt := false } = .offen := by
  decide

/-- § 10 Abs 3 Z 2: Ist nach dauernder Einstellung des Betriebs die Herstellung anzuordnen? Erst nach Ablauf eines Jahres ab der
    Einstellung, wenn der Betreiber sie nicht ausgeführt hat. Vor dem 1. Jänner 2015 (`stichtag`) `offen`. -/
def beseitigungZ2 (einstellung stichtag : Datum) (hergestellt : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2015, 1, 1⟩ then .offen
  else (Wertung.ofBool (!hergestellt)).und (fristVorbei (Datum.plusJahre einstellung 1) stichtag)

theorem einstellung_jahr :
    beseitigungZ2 ⟨2026, 3, 4⟩ ⟨2027, 3, 4⟩ false = .nein ∧ beseitigungZ2 ⟨2026, 3, 4⟩ ⟨2027, 3, 5⟩ false = .ja ∧
      beseitigungZ2 ⟨2026, 3, 4⟩ ⟨2028, 1, 1⟩ true = .nein ∧ beseitigungZ2 ⟨2026, 3, 6⟩ ⟨2027, 3, 7⟩ false = .offen ∧
      beseitigungZ2 ⟨2026, 3, 6⟩ ⟨2027, 3, 9⟩ false = .ja ∧ beseitigungZ2 ⟨2000, 3, 4⟩ ⟨2014, 12, 31⟩ false = .offen ∧
      beseitigungZ2 ⟨2000, 3, 4⟩ ⟨2015, 1, 1⟩ false = .ja := by
  decide +kernel

/-! ## Verwaltungsübertretungen (§ 11) -/

/-- § 11 Abs 1 Z 1 bis 4. -/
inductive Tat where
  /-- Z 1: ohne Anzeige oder trotz Untersagung errichtet oder erweitert (§ 3) -/
  | errichtetOhneAnzeige (anzeige : Anzeige) (untersagt : Bool)
  /-- Z 2: vor Feststellung nach § 4 betrieben (`altbestand`: aus der Zeit vor dem Gesetz, ohne je eine solche Feststellung) -/
  | betriebVorFeststellung (altbestand : Bool)
  /-- Z 3: Auftrag nach § 10 Abs 2 oder 3 nicht befolgt -/
  | auftragNichtBefolgt
  /-- Z 4: Zutritt nicht ermöglicht oder Auskunft nicht erteilt (§ 10 Abs 4) -/
  | zutrittOderAuskunftVerweigert
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Ist die Handlung am Tattag strafbar? `none` vor dem 1. Jänner 2015. Bildet die Tat eine gerichtlich strafbare
    Handlung (`gerichtlichStrafbar`), ist sie nicht als Verwaltungsübertretung strafbar (§ 22 Abs 1 VStG). -/
def strafbar (tattag : Datum) (gerichtlichStrafbar : Bool) (t : Tat) : Option Wertung :=
  if Datum.lt tattag ⟨2015, 1, 1⟩ then none
  else if gerichtlichStrafbar then some .nein
  else some <| match t with
    | .errichtetOhneAnzeige a u => (Wertung.ofBool u).oder (ohneAnzeige a)
    | .betriebVorFeststellung alt => if alt then .offen else .ja
    | _ => .ja

/-- § 11 Abs 1 Z 1 aus den Daten: Errichtung ab dem Tag `beginn` (zugleich Tattag), Anzeige am Tag `anzeige` (`none`: keine). -/
def errichtungStrafbar (beginn : Datum) (anzeige : Option Datum) (untersagt gerichtlichStrafbar : Bool) : Option Wertung :=
  strafbar beginn gerichtlichStrafbar (.errichtetOhneAnzeige (anzeigeStand anzeige beginn) untersagt)

theorem errichtung_anzeige_faelle :
    errichtungStrafbar ⟨2026, 6, 1⟩ none false false = some .ja ∧
      errichtungStrafbar ⟨2026, 6, 1⟩ (some ⟨2026, 4, 20⟩) false false = some .nein ∧
      errichtungStrafbar ⟨2026, 6, 1⟩ (some ⟨2026, 4, 21⟩) false false = some .offen ∧
      errichtungStrafbar ⟨2026, 6, 1⟩ (some ⟨2026, 4, 21⟩) true false = some .ja ∧
      errichtungStrafbar ⟨2026, 6, 1⟩ none false true = some .nein := by
  decide +kernel

theorem tat_faelle :
    strafbar ⟨2026, 7, 1⟩ false (.errichtetOhneAnzeige .keine false) = some .ja ∧
      strafbar ⟨2026, 7, 1⟩ false (.errichtetOhneAnzeige .rechtzeitig true) = some .ja ∧
      strafbar ⟨2026, 7, 1⟩ false (.errichtetOhneAnzeige .rechtzeitig false) = some .nein ∧
      strafbar ⟨2026, 7, 1⟩ false (.errichtetOhneAnzeige .verspaetet false) = some .offen ∧
      strafbar ⟨2026, 7, 1⟩ false (.betriebVorFeststellung false) = some .ja ∧
      strafbar ⟨2026, 7, 1⟩ false (.betriebVorFeststellung true) = some .offen ∧
      strafbar ⟨2026, 7, 1⟩ false .auftragNichtBefolgt = some .ja ∧
      strafbar ⟨2026, 7, 1⟩ false .zutrittOderAuskunftVerweigert = some .ja ∧
      strafbar ⟨2026, 7, 1⟩ true .auftragNichtBefolgt = some .nein ∧
      strafbar ⟨2014, 12, 31⟩ false .auftragNichtBefolgt = none ∧ strafbar ⟨2015, 1, 1⟩ false .auftragNichtBefolgt = some .ja := by
  decide

/-- § 11 Abs 2 mit § 20 VStG: Liegt die Strafe im Rahmen? 220 bis 7.300 Euro, Ersatzfreiheitsstrafe bis zu zwei Wochen (in Tagen);
    bei außerordentlicher Milderung oder Jugendlichen (`milderung`) darf die Geldstrafe bis auf 110 Euro sinken. -/
def strafeImRahmen (euro ersatzTage : Nat) (milderung : Bool) : Bool :=
  decide ((if milderung then 110 else 220) ≤ euro) && decide (euro ≤ 7300) && decide (ersatzTage ≤ 14)

theorem strafrahmen_noecpg :
    strafeImRahmen 220 14 false = true ∧ strafeImRahmen 7300 1 false = true ∧ strafeImRahmen 219 1 false = false ∧
      strafeImRahmen 7301 1 false = false ∧ strafeImRahmen 500 15 false = false ∧ strafeImRahmen 110 1 true = true ∧
      strafeImRahmen 109 1 true = false ∧ strafeImRahmen 7301 1 true = false := by
  decide

/-- § 31 Abs 1 und 2 VStG für eine Tat nach § 11; `none` für Taten vor dem 1. Jänner 2015. -/
def verjaehrung (beendet : Datum) (verfolgungshandlungen : List Nat) (nichtEingerechnet erlassen : Nat) :
    Option VStG.Verjaehrung.Ausgang :=
  if Datum.lt beendet ⟨2015, 1, 1⟩ then none
  else some (VStG.Verjaehrung.pruefe (some (argKalender .offen).toKalender) { abgeschlossen := beendet } nichtEingerechnet
    verfolgungshandlungen erlassen)

theorem verjaehrung_noecpg :
    verjaehrung ⟨2024, 3, 4⟩ [(Datum.toTag ⟨2025, 3, 4⟩)] 0 (Datum.toTag ⟨2025, 6, 2⟩) = some .nichtVerjaehrt ∧
      verjaehrung ⟨2024, 3, 4⟩ [] 0 (Datum.toTag ⟨2025, 6, 2⟩) = some .verfolgungsverjaehrt ∧
      verjaehrung ⟨2024, 3, 4⟩ [(Datum.toTag ⟨2024, 4, 2⟩)] 0 (Datum.toTag ⟨2027, 3, 5⟩) = some .strafbarkeitsverjaehrt ∧
      verjaehrung ⟨2014, 3, 4⟩ [] 0 0 = none := by
  decide +kernel

/-! ## Altbestand (§ 12 Abs 1 und 2) -/

/-- § 12 Abs 1: Muss ein nach dem früheren Gesetz errichteter Platz angepasst werden? `entspricht`: diesem Gesetz und dem NÖ
    Raumordnungsgesetz 1976. -/
def anpassungspflichtig (nachAltemGesetzErrichtet : Bool) (entspricht : Wertung) : Wertung :=
  (Wertung.ofBool nachAltemGesetzErrichtet).und entspricht.nicht

theorem anpassung_faelle :
    anpassungspflichtig true .nein = .ja ∧ anpassungspflichtig true .ja = .nein ∧ anpassungspflichtig false .nein = .nein ∧
      anpassungspflichtig true .offen = .offen := by
  decide

/-- § 12 Abs 1: Ende der Anpassungsfrist, zehn Jahre nach dem Inkrafttreten (`inkraft` ist Eingabe). -/
def anpassungsfristEnde (inkraft : Datum) : Datum := Datum.plusJahre inkraft 10

/-- § 12 Abs 2: Nach Ablauf der Frist ohne Anpassung gilt § 10 sinngemäß. `pflichtig`: Anpassungspflicht nach Abs 1
    (`anpassungspflichtig`). -/
def paragraf10Sinngemaess (inkraft stichtag : Datum) (pflichtig : Wertung) (angepasst : Bool) : Wertung :=
  pflichtig.und ((Wertung.ofBool (!angepasst)).und (fristVorbei (anpassungsfristEnde inkraft) stichtag))

theorem anpassung_frist :
    anpassungsfristEnde ⟨2000, 1, 1⟩ = ⟨2010, 1, 1⟩ ∧
      paragraf10Sinngemaess ⟨2000, 6, 1⟩ ⟨2010, 6, 1⟩ .ja false = .nein ∧
      paragraf10Sinngemaess ⟨2000, 6, 1⟩ ⟨2010, 6, 2⟩ .ja false = .ja ∧
      paragraf10Sinngemaess ⟨2000, 6, 1⟩ ⟨2026, 1, 1⟩ .ja true = .nein ∧
      paragraf10Sinngemaess ⟨2000, 6, 1⟩ ⟨2026, 1, 1⟩ .nein false = .nein := by
  decide +kernel

end AustrianLawLean.NOeCPG.Strafen
