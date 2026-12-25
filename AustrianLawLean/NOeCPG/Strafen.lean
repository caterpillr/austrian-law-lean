import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Campingplatzgesetz 1999: Instandhaltung, Beseitigungsauftrag, Verwaltungsübertretungen, Altbestand (§§ 10, 11, 12 Abs 1 NÖ CPG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 25. Dezember 2026, CC BY 4.0 (Gesetzesnummer `20000657`). Dokumentnummern:
§ 10 `LNO40005920`, § 11 `LNO40005921` (beide seit 1. Jänner 2015), § 12 `LNO40082296`.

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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 10 und 11 gelten in der gelesenen Fassung seit 1. Jänner 2015; für frühere Taten sagt das Modell nichts. Für die Verjährung gilt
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
* **Mindeststrafe 220 Euro, ausnahmsweise 110 (`strafrahmen_grenzen`):** Anders als § 15 K-CPG nennt § 11 eine Untergrenze; sie
  kann nach § 20 VStG bis zur Hälfte unterschritten werden.
* **Verjährung nach einem Jahr ohne Verfolgungshandlung (`verjaehrung_beispiele`).**

**Annahmen (Lesarten):** (1) Ein Jahr nach der Einstellung endet am gleichen Tag (`Datum.plusJahre`); am Tag selbst läuft die Frist noch.
(2) Die Entscheidung, ob ein Platz unzulässig ist, ist eine Wertung. (3) Der Betrieb ohne Feststellung ist ein fortgesetztes Verhalten;
die Verjährung beginnt mit seinem Ende (Eingabe `beendet`). (4) Ob das Ende einer Jahres- oder Zehnjahresfrist an einem freien Tag
auf den nächsten Werktag rückt, ist offen (§ 33 Abs 2 AVG oder Art 5 EuFrÜb). (5) Ob § 11 Abs 1 Z 2 einen Altbestand ohne
Feststellung nach § 4 erfasst, sagt der Text nicht: offen.

## Nicht modelliert

§ 10 Abs 2 Satz 2 (Sachverständige, Untersuchungen, Gutachten: Ermessen); die Überprüfung selbst; die Bemessung (§ 19 VStG), Kumulation
(§ 22 VStG) und Tilgung; § 13 (Außerkrafttreten des Camping- und Jugendlagerplatzgesetzes).
-/

-- Modultabelle: §§ 10, 11, 12 Abs 1 NÖ CPG | `unzulaessig_reicht`, `einstellung_jahr`, `strafrahmen_grenzen`, `anpassung_frist`, `verjaehrung_beispiele`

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

/-! ## Beseitigungsauftrag (§ 10 Abs 3) -/

/-- § 10 Abs 3 Z 1: ein ohne Anzeige errichteter oder erweiterter Platz. -/
structure Schwarzbau where
  /-- ohne Anzeige errichtet oder erweitert. -/
  ohneAnzeige : Bool
  /-- der Platz ist unzulässig (lit a). -/
  unzulaessig : Wertung := .offen
  /-- die Behörde hat eine Frist zur Anzeige bestimmt und sie ist ohne Anzeige abgelaufen (lit b). -/
  fristVersaeumt : Bool

/-- § 10 Abs 3 Z 1: Ist die Herstellung des früheren Zustandes anzuordnen? -/
def beseitigungZ1 (s : Schwarzbau) : Wertung :=
  (Wertung.ofBool s.ohneAnzeige).und (s.unzulaessig.oder (Wertung.ofBool s.fristVersaeumt))

/-- Lit a genügt allein. -/
theorem unzulaessig_reicht (s : Schwarzbau) (h : s.ohneAnzeige = true) (u : s.unzulaessig = .ja) :
    beseitigungZ1 s = .ja := by
  unfold beseitigungZ1
  rw [h, u]
  cases s.fristVersaeumt <;> decide

example : beseitigungZ1 { ohneAnzeige := true, unzulaessig := .ja, fristVersaeumt := false } = .ja :=
  unzulaessig_reicht _ rfl rfl

theorem z1_faelle :
    beseitigungZ1 { ohneAnzeige := true, unzulaessig := .nein, fristVersaeumt := true } = .ja ∧
      beseitigungZ1 { ohneAnzeige := true, unzulaessig := .nein, fristVersaeumt := false } = .nein ∧
      beseitigungZ1 { ohneAnzeige := true, fristVersaeumt := false } = .offen ∧
      beseitigungZ1 { ohneAnzeige := false, unzulaessig := .ja, fristVersaeumt := true } = .nein := by
  decide

/-- § 10 Abs 3 Z 2: Ist nach dauernder Einstellung des Betriebs die Herstellung anzuordnen? Erst nach Ablauf eines Jahres ab der
    Einstellung, wenn der Betreiber sie nicht ausgeführt hat. -/
def beseitigungZ2 (einstellung stichtag : Datum) (hergestellt : Bool) : Wertung :=
  (Wertung.ofBool (!hergestellt)).und (fristVorbei (Datum.plusJahre einstellung 1) stichtag)

theorem einstellung_jahr :
    beseitigungZ2 ⟨2026, 3, 4⟩ ⟨2027, 3, 4⟩ false = .nein ∧ beseitigungZ2 ⟨2026, 3, 4⟩ ⟨2027, 3, 5⟩ false = .ja ∧
      beseitigungZ2 ⟨2026, 3, 4⟩ ⟨2028, 1, 1⟩ true = .nein ∧ beseitigungZ2 ⟨2026, 3, 6⟩ ⟨2027, 3, 7⟩ false = .offen ∧
      beseitigungZ2 ⟨2026, 3, 6⟩ ⟨2027, 3, 9⟩ false = .ja := by
  decide +kernel

/-! ## Verwaltungsübertretungen (§ 11) -/

/-- § 11 Abs 1 Z 1 bis 4. -/
inductive Tat where
  /-- Z 1: ohne Anzeige oder trotz Untersagung errichtet oder erweitert (§ 3) -/
  | errichtetOhneAnzeige (angezeigt untersagt : Bool)
  /-- Z 2: vor Feststellung nach § 4 betrieben (`altbestand`: aus der Zeit vor dem Gesetz, ohne je eine solche Feststellung) -/
  | betriebVorFeststellung (altbestand : Bool)
  /-- Z 3: Auftrag nach § 10 Abs 2 oder 3 nicht befolgt -/
  | auftragNichtBefolgt
  /-- Z 4: Zutritt nicht ermöglicht oder Auskunft nicht erteilt (§ 10 Abs 4) -/
  | zutrittOderAuskunftVerweigert
  deriving DecidableEq, Repr

/-- § 11 Abs 1: Ist die Handlung am Tattag strafbar? `none` vor dem 1. Jänner 2015. -/
def strafbar (tattag : Datum) (t : Tat) : Option Wertung :=
  if Datum.lt tattag ⟨2015, 1, 1⟩ then none
  else some <| match t with
    | .errichtetOhneAnzeige a u => Wertung.ofBool (!a || u)
    | .betriebVorFeststellung alt => if alt then .offen else .ja
    | _ => .ja

theorem tat_faelle :
    strafbar ⟨2026, 7, 1⟩ (.errichtetOhneAnzeige false false) = some .ja ∧
      strafbar ⟨2026, 7, 1⟩ (.errichtetOhneAnzeige true true) = some .ja ∧
      strafbar ⟨2026, 7, 1⟩ (.errichtetOhneAnzeige true false) = some .nein ∧
      strafbar ⟨2026, 7, 1⟩ (.betriebVorFeststellung false) = some .ja ∧
      strafbar ⟨2026, 7, 1⟩ (.betriebVorFeststellung true) = some .offen ∧
      strafbar ⟨2026, 7, 1⟩ .auftragNichtBefolgt = some .ja ∧ strafbar ⟨2026, 7, 1⟩ .zutrittOderAuskunftVerweigert = some .ja ∧
      strafbar ⟨2014, 12, 31⟩ .auftragNichtBefolgt = none ∧ strafbar ⟨2015, 1, 1⟩ .auftragNichtBefolgt = some .ja := by
  decide

/-- § 11 Abs 2 mit § 20 VStG: Liegt die Strafe im Rahmen? 220 bis 7.300 Euro, Ersatzfreiheitsstrafe bis zu zwei Wochen (in Tagen);
    bei außerordentlicher Milderung oder Jugendlichen (`milderung`) darf die Geldstrafe bis auf 110 Euro sinken. -/
def strafeImRahmen (euro ersatzTage : Nat) (milderung : Bool) : Bool :=
  decide ((if milderung then 110 else 220) ≤ euro) && decide (euro ≤ 7300) && decide (ersatzTage ≤ 14)

theorem strafrahmen_grenzen :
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

theorem verjaehrung_beispiele :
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
