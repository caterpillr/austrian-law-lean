import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Campingplatzgesetz (K-CPG): Ansuchen, Verhandlung, Bewilligung, Fertigstellung (§§ 2, 3, 6 bis 11 K-CPG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Fassung vom 25. Dezember 2026, CC BY 4.0. Kärntner Campingplatzgesetz (Gesetzesnummer
`10000040`, LGBl Nr 143/1970, zuletzt geändert durch LGBl Nr 48/2021). Dokumentnummern: § 2 `LKT12000211`, § 3 `LKT12000212`, § 6
`LKT12000215`, § 7 `LKT40006653`, § 8 `LKT12000217`, § 9 `LKT40006655`, § 10 `LKT40006656`, § 11 `LKT40006657`, § 0 `LKT11000040`.

Zitate:
* **§ 2 Abs 2:** „Für Campingplätze an Seen muß eine ausreichende Badegelegenheit gewährleistet sein.“
* **§ 3:** „Das als Campingplatz in Aussicht genommene Grundstück darf weder auf einem Steilhang noch am Fuße eines Steilhanges gelegen
  sein und darf keinen hohen Grundwasserstand haben.“
* **§ 6 Satz 2:** „Ist der Bewerber nicht selbst Eigentümer, ist die Zustimmung des Eigentümers nachzuweisen.“
* **§ 7 Abs 1:** „Die Bezirksverwaltungsbehörde hat bei der erstmaligen Bewilligung der Errichtung eines Campingplatzes eine mit einem
  Augenschein verbundene mündliche Verhandlung anzuberaumen“
* **§ 8:** „Die Bewilligung zur Errichtung darf nur erteilt werden, wenn das als Campingplatz in Aussicht genommene Grundstück nach
  seiner Lage und nach seiner Beschaffenheit für einen größeren Personenkreis als Lagerplatz geeignet ist, ferner, wenn die
  erforderlichen Einrichtungen (§§ 4 und 5) vorgesehen sind.“
* **§ 10 Abs 2:** „Die Wirksamkeit der Errichtungsbewilligung ist auf schriftlichen Antrag höchstens zwei Mal um jeweils zwei Jahre zu
  verlängern, wenn in der Zwischenzeit kein Versagungsgrund eingetreten ist.“
* **§ 11 Abs 1:** „Mit der Fertigstellung der Errichtung eines Campingplatzes, der den Bestimmungen dieses Gesetzes und der
  Errichtungsbewilligung entspricht, kann der Betrieb des Campingplatzes aufgenommen werden.“
* **§ 11 Abs 2:** „Die Fertigstellung der Errichtung des Campingplatzes ist unverzüglich der Bezirksverwaltungsbehörde anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 7, 9, 10 und 11 gelten in der hier gelesenen Fassung seit 1. Oktober 2011 (LGBl Nr 77/2011). Die Funktionen dazu nehmen einen
Stichtag (beim Betrieb den Tag der Aufnahme) oder die Rechtskraft und sagen für frühere Tage nichts (`none` oder `.offen`,
`vor_2011`). Die Funktionen zu §§ 2, 3, 6 und 8 haben keinen Stichtag (heutige Fassung). Art II Abs 2 und 3 LGBl Nr 77/2011 (im RIS-Kopf, § 0) regeln die damals anhängigen
Verfahren nach § 11 (`verfahren2011`).

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Norm ‚CampingplatzG Krnt 1970‘, VwGH, 18 Rechtssätze; alle gelesen).

* VwGH 89/04/0230, ECLI:AT:VWGH:1990:1989040230.X01: »Nicht nur im Falle der (Neu-) Errichtung, sondern auch im Falle einer Änderung
  eines Campingplatzes ist im Sinne des § 6 Krnt CampingplatzG die Zustimmung des Grundstückseigentümers erforderlich.«
  (Die übrigen Anforderungen des § 6 prüft `ansuchenVollstaendig` nur für die Errichtung.)
* VwGH 1178/65, ECLI:AT:VWGH:1967:1965001178.X03 (zum Gesetz von 1963): »Die Widmung des Grundstückes als Campingplatz nach dem
  Flächenwidmungsplan ist Voraussetzung für die Bewilligung des Campingplatzes nach dem Campingplatzgesetz 1963 für Kärnten«. § 8
  nennt die Widmung nicht; das Modell führt sie nicht als Voraussetzung, sagt aber nie, die Bewilligung sei zu erteilen
  (`bewilligung`).
* VwGH 1902/62 (ECLI:AT:VWGH:1963:1962001902.X01) und 91/06/0144 (ECLI:AT:VWGH:1992:1991060144.X01): Weder Anrainer noch Gemeinde
  haben Parteistellung; nicht modelliert.

## Befunde

* **Eine Bewilligung wird nie zugesagt (`bewilligung_nie_ja`):** § 8 sagt „darf nur erteilt werden“; das Modell
  antwortet „nein“, wenn der Standort ausscheidet oder Einrichtungen fehlen, sonst „offen“.
* **Steilhang und Seeufer (`standort_steilhang`, `standort_see`):** Am Steilhang oder an seinem Fuß scheidet das Grundstück aus, auch
  wenn alles andere passt; am See braucht es eine Badegelegenheit.
* **Die Fertigstellungsfrist kann am freien Tag enden (`frist_feiertag`):** Bei Rechtskraft am 26. Oktober 2023 ist der rechnerisch
  letzte Tag der Nationalfeiertag 2025, ein Sonntag; ob eine Anzeige am 27. Oktober genügt, lässt das Modell offen.
* **Betrieb ohne Anzeige nur, solange die Bewilligung wirkt (`betrieb_nach_fristablauf`):**
  § 11 Abs 1 knüpft die Aufnahme des Betriebs an die Fertigstellung, nicht an die Überprüfung. Wird die Fertigstellung aber nicht binnen
  der Frist des § 10 angezeigt, wird die Bewilligung unwirksam. Die nicht unverzügliche Anzeige ist außerdem nach § 15 Abs 1 lit d
  strafbar (`KtnCPG.Strafen`).

**Annahmen (Lesarten):** (1) Die Jahresfristen des § 10 enden am gleichen Tag (`Datum.plusJahre`); ob ein Ende am freien Tag
verschoben wird, ist offen (zwischen rechnerischem Tag und dem spätesten Tag nach § 33 Abs 2 AVG oder Art 5 EuFrÜb). (2) Eine
Verlängerung nach Ablauf der Frist: Der Text sagt nichts, das Modell antwortet „offen“. (3) Bei Rechtskraft an einem 29. Februar
rechnet das Ende einer verlängerten Frist entweder von der Rechtskraft oder vom Ende der ersten Frist (28. Februar) weiter; dazwischen
ist das Ergebnis offen. (4) Der Bescheidpunkt ‚gesperrte Flächen‘ (§ 9 Abs 2) wird stets verlangt; gibt es keine solche Fläche, ist
nichts zu bezeichnen (Annahme: es gibt solche Flächen).

## Nicht modelliert

Die Gefährdung, Verunstaltung und Belästigung des § 2 Abs 1 sind Wertungen; die Angaben des Bescheids nach § 9 sind nur als Liste
der fehlenden Punkte geführt (§ 9 Abs 3: Bepflanzungsauflage, Ermessen); Art III Z 2 der Kundmachung LGBl Nr 143/1970 (Flächenbescheid
für am 15. Jänner 1970 bestehende Plätze); § 16 (eigener Wirkungsbereich der Gemeinde bei § 7 Abs 1).
-/

-- Modultabelle: §§ 2, 3, 6 bis 11 K-CPG, VwGH 89/04/0230 | `standort_steilhang`, `bewilligung_nie_ja`, `frist_feiertag`, `verlaengerung_dritte`, `betrieb_nach_fristablauf`

namespace AustrianLawLean.KtnCPG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende argKalender Regel)

/-! ## Standort (§§ 2 und 3) -/

/-- Lage und Beschaffenheit eines in Aussicht genommenen Grundstücks. Die drei Wertungen „gefährdet“, „verunstaltet“ und „belästigt“
    stehen in § 2 Abs 1. -/
structure Standort where
  /-- § 3: auf einem Steilhang. -/
  aufSteilhang : Bool
  /-- § 3: am Fuße eines Steilhanges. -/
  amFussSteilhang : Bool
  /-- § 3: hoher Grundwasserstand. -/
  hoherGrundwasserstand : Wertung := .offen
  /-- § 2 Abs 1: körperliche Sicherheit oder Eigentum der Campinggäste gefährdet. -/
  gaesteGefaehrdet : Wertung := .offen
  /-- § 2 Abs 1: Landschaftsbild verunstaltet. -/
  landschaftVerunstaltet : Wertung := .offen
  /-- § 2 Abs 1: Erholung anderer Fremder beeinträchtigt oder Nachbarschaft belästigt. -/
  belaestigung : Wertung := .offen
  /-- § 2 Abs 2: Campingplatz an einem See. -/
  amSee : Bool
  /-- § 2 Abs 2: ausreichende Badegelegenheit gewährleistet. -/
  badegelegenheit : Wertung := .offen

/-- §§ 2 und 3: Ist der Standort geeignet? „nein“, sobald ein Ausschluss feststeht. -/
def standortGeeignet (s : Standort) : Wertung :=
  (Wertung.ofBool (!s.aufSteilhang && !s.amFussSteilhang)).und <|
    s.hoherGrundwasserstand.nicht.und <| s.gaesteGefaehrdet.nicht.und <|
      s.landschaftVerunstaltet.nicht.und <| s.belaestigung.nicht.und <|
        if s.amSee then s.badegelegenheit else .ja

/-- Beispiel: ebenes Grundstück ohne See, alle Wertungen zu Gunsten des Bewerbers. -/
def musterStandort : Standort :=
  { aufSteilhang := false, amFussSteilhang := false, hoherGrundwasserstand := .nein, gaesteGefaehrdet := .nein,
    landschaftVerunstaltet := .nein, belaestigung := .nein, amSee := false }

theorem standort_muster : standortGeeignet musterStandort = .ja := by decide

/-- § 3: Steilhang oder Fuß des Steilhangs schließen den Standort aus, gleich was sonst vorliegt. -/
theorem standort_steilhang (s : Standort) (h : s.aufSteilhang = true ∨ s.amFussSteilhang = true) :
    standortGeeignet s = .nein := by
  unfold standortGeeignet
  have hb : (!s.aufSteilhang && !s.amFussSteilhang) = false := by
    rcases h with h | h <;> simp [h]
  rw [hb]; rfl

example : standortGeeignet { musterStandort with amFussSteilhang := true } = .nein :=
  standort_steilhang _ (Or.inr rfl)

/-- § 2 Abs 2: Am See entscheidet die Badegelegenheit; ohne See nicht. -/
theorem standort_see :
    standortGeeignet { musterStandort with amSee := true, badegelegenheit := .nein } = .nein ∧
      standortGeeignet { musterStandort with amSee := true, badegelegenheit := .ja } = .ja ∧
      standortGeeignet { musterStandort with badegelegenheit := .nein } = .ja ∧
      standortGeeignet { musterStandort with amSee := true } = .offen := by
  decide

/-- Jede der vier Wertungen kann allein ausschließen; ungeklärt bleibt ungeklärt. -/
theorem standort_wertungen :
    standortGeeignet { musterStandort with hoherGrundwasserstand := .ja } = .nein ∧
      standortGeeignet { musterStandort with gaesteGefaehrdet := .ja } = .nein ∧
      standortGeeignet { musterStandort with landschaftVerunstaltet := .ja } = .nein ∧
      standortGeeignet { musterStandort with belaestigung := .ja } = .nein ∧
      standortGeeignet { musterStandort with gaesteGefaehrdet := .offen } = .offen := by
  decide

/-! ## Ansuchen und Verhandlung (§§ 6 und 7) -/

/-- Welcher Fall ein Ansuchen ist. -/
inductive Vorhaben where
  /-- erstmalige Bewilligung der Errichtung -/
  | errichtung
  /-- Änderung eines bewilligten Campingplatzes -/
  | aenderung
  deriving DecidableEq, Repr

/-- § 6: das Ansuchen. -/
structure Ansuchen where
  /-- Maßstab des Lageplans (Nenner: 500 für 1:500). -/
  lageplanMassstab : Nat
  /-- Zahl der Ausfertigungen des Lageplans. -/
  ausfertigungen : Nat
  /-- Grenzen und Lage der erforderlichen Einrichtungen ersichtlich. -/
  grenzenUndEinrichtungen : Bool
  /-- Der Bewerber ist Eigentümer des Grundstücks. -/
  eigentuemer : Bool
  /-- Nachweis des Eigentums liegt bei. -/
  eigentumsnachweis : Bool
  /-- Zustimmung des Eigentümers ist nachgewiesen. -/
  zustimmung : Bool

/-- § 6: Ist das Ansuchen um Bewilligung zur Errichtung vollständig belegt? Für eine Änderung ist nach VwGH 89/04/0230 ebenfalls die
    Zustimmung des Eigentümers nötig; die übrigen Anforderungen prüft die Funktion dafür nicht. -/
def ansuchenVollstaendig (a : Ansuchen) : Bool :=
  (a.lageplanMassstab == 500) && decide (2 ≤ a.ausfertigungen) && a.grenzenUndEinrichtungen &&
    (if a.eigentuemer then a.eigentumsnachweis else a.zustimmung)

/-- Beispiel: vollständiges Ansuchen eines Pächters. -/
def musterAnsuchen : Ansuchen :=
  { lageplanMassstab := 500, ausfertigungen := 2, grenzenUndEinrichtungen := true, eigentuemer := false,
    eigentumsnachweis := false, zustimmung := true }

theorem ansuchen_beispiele :
    ansuchenVollstaendig musterAnsuchen = true ∧
      ansuchenVollstaendig { musterAnsuchen with zustimmung := false } = false ∧
      ansuchenVollstaendig { musterAnsuchen with ausfertigungen := 1 } = false ∧
      ansuchenVollstaendig { musterAnsuchen with lageplanMassstab := 1000 } = false ∧
      ansuchenVollstaendig { musterAnsuchen with grenzenUndEinrichtungen := false } = false ∧
      ansuchenVollstaendig { musterAnsuchen with eigentuemer := true } = false ∧
      ansuchenVollstaendig { musterAnsuchen with eigentuemer := true, eigentumsnachweis := true, zustimmung := false } = true := by
  decide

/-- § 7 Abs 1: Die mündliche Verhandlung ordnet das Gesetz für die erstmalige Bewilligung an; für eine Änderung sagt es nichts.
    `none` auch vor dem 1. Oktober 2011. -/
def verhandlungAngeordnet (stichtag : Datum) (vorhaben : Vorhaben) : Option Bool :=
  if Datum.lt stichtag ⟨2011, 10, 1⟩ then none
  else match vorhaben with
    | .errichtung => some true
    | .aenderung => none

theorem verhandlung :
    verhandlungAngeordnet ⟨2011, 10, 1⟩ .errichtung = some true ∧ verhandlungAngeordnet ⟨2026, 3, 1⟩ .aenderung = none := by
  decide

/-! ## Bewilligung (§§ 8 und 9) -/

/-- § 8: Die Bewilligung darf nur erteilt werden, wenn Standort und Einrichtungen passen. „nur wenn“ ist eine notwendige
    Bedingung: Fehlt etwas, „nein“; sonst „offen“ (die Widmung etwa, VwGH 1178/65, nennt § 8 nicht). -/
def bewilligung (standort : Wertung) (einrichtungenVorgesehen : Bool) : Wertung :=
  match standort.und (Wertung.ofBool einrichtungenVorgesehen) with
  | .nein => .nein
  | _ => .offen

/-- § 8: Die Antwort des Modells ist nie „ja“. -/
theorem bewilligung_nie_ja (s : Wertung) (e : Bool) : bewilligung s e ≠ .ja := by
  cases s <;> cases e <;> decide

theorem bewilligung_ktncpg :
    bewilligung (standortGeeignet musterStandort) false = .nein ∧
      bewilligung (standortGeeignet { musterStandort with aufSteilhang := true }) true = .nein ∧
      bewilligung (standortGeeignet musterStandort) true = .offen := by
  decide

/-- Die Punkte, die der Bewilligungsbescheid bestimmen muss (§ 9 Abs 1 lit a bis d, Abs 2). -/
inductive Bescheidpunkt where
  /-- lit a: Höchstzahl der Campinggäste -/
  | hoechstzahl
  /-- lit b: Trinkwasserversorgung und Waschanlagen -/
  | wasserUndWaschanlagen
  /-- lit c: Abfallbehälter und Klosettanlagen -/
  | abfallUndKlosette
  /-- lit d: Löschgeräte -/
  | loeschgeraete
  /-- Abs 2: Flächen, die nicht als Lagerplätze benützt werden dürfen -/
  | gesperrteFlaechen
  deriving DecidableEq, Repr

/-- Alle Pflichtpunkte in der Reihenfolge des Gesetzes. -/
def pflichtpunkte : List Bescheidpunkt :=
  [.hoechstzahl, .wasserUndWaschanlagen, .abfallUndKlosette, .loeschgeraete, .gesperrteFlaechen]

/-- § 9 Abs 1 und 2: Was fehlt in einem Bescheid vom Tag `stichtag`? `none` vor dem 1. Oktober 2011. -/
def fehlendImBescheid (stichtag : Datum) (enthalten : List Bescheidpunkt) : Option (List Bescheidpunkt) :=
  if Datum.lt stichtag ⟨2011, 10, 1⟩ then none
  else some (pflichtpunkte.filter (fun p => !enthalten.contains p))

theorem ktncpg_bescheid_beispiele :
    fehlendImBescheid ⟨2026, 3, 1⟩ pflichtpunkte = some [] ∧ fehlendImBescheid ⟨2011, 10, 1⟩ [] = some pflichtpunkte ∧
      fehlendImBescheid ⟨2026, 3, 1⟩ [.hoechstzahl, .wasserUndWaschanlagen, .abfallUndKlosette, .loeschgeraete] =
        some [.gesperrteFlaechen] := by
  decide

/-! ## Fertigstellungsfrist und Verlängerung (§ 10) -/

/-- § 10 Abs 1 und 2: rechnerisch letzter Tag der Frist, `n` Verlängerungen. `none`: mehr als zwei Verlängerungen oder Rechtskraft vor
    dem 1. Oktober 2011. -/
def rechnerischesEnde (rechtskraft : Datum) (verlaengerungen : Nat) : Option Datum :=
  if Datum.lt rechtskraft ⟨2011, 10, 1⟩ then none
  else if verlaengerungen ≤ 2 then some (Datum.plusJahre rechtskraft (2 + 2 * verlaengerungen)) else none

/-- § 10 Abs 1: Wurde die Fertigstellung rechtzeitig angezeigt, sodass die Bewilligung nicht unwirksam wird? Bis zum rechnerischen
    Ende `ja`; an den Tagen, bis zu denen § 33 Abs 2 AVG oder Art 5 EuFrÜb verschieben könnte, `offen`; danach `nein`. Eine Anzeige
    vor der Rechtskraft regelt der Text nicht (`offen`). -/
def anzeigeInFrist (rechtskraft anzeige : Datum) (verlaengerungen : Nat) : Wertung :=
  match rechnerischesEnde rechtskraft verlaengerungen with
  | none => .offen
  | some e =>
    if Datum.lt anzeige rechtskraft then .offen else
    let frueh := Datum.plusJahre (Datum.plusJahre rechtskraft 2) (2 * verlaengerungen)
    (Ende.aus frueh.toTag
      (Nat.max (Regel.ende .avg33 (argKalender .offen) e.toTag).spaet
        (Regel.ende .art5 (argKalender .offen) e.toTag).spaet)).rechtzeitig anzeige.toTag

theorem fertigstellung_frist_ktncpg :
    anzeigeInFrist ⟨2024, 3, 4⟩ ⟨2026, 3, 4⟩ 0 = .ja ∧ anzeigeInFrist ⟨2024, 3, 4⟩ ⟨2026, 3, 5⟩ 0 = .nein ∧
      anzeigeInFrist ⟨2024, 3, 4⟩ ⟨2028, 3, 4⟩ 1 = .ja ∧ anzeigeInFrist ⟨2024, 3, 4⟩ ⟨2030, 3, 4⟩ 2 = .ja ∧
      anzeigeInFrist ⟨2024, 3, 4⟩ ⟨2026, 3, 4⟩ 3 = .offen ∧ anzeigeInFrist ⟨2011, 9, 30⟩ ⟨2012, 1, 2⟩ 0 = .offen ∧
      anzeigeInFrist ⟨2011, 10, 1⟩ ⟨2012, 1, 2⟩ 0 = .ja := by
  decide +kernel

/-- Rechtskraft 26. Oktober 2023: das Ende ist Sonntag, 26. Oktober 2025 (Nationalfeiertag); Montag 27. Oktober ist offen, Dienstag
    28. Oktober zu spät. -/
theorem frist_feiertag :
    anzeigeInFrist ⟨2023, 10, 26⟩ ⟨2025, 10, 26⟩ 0 = .ja ∧ anzeigeInFrist ⟨2023, 10, 26⟩ ⟨2025, 10, 27⟩ 0 = .offen ∧
      anzeigeInFrist ⟨2023, 10, 26⟩ ⟨2025, 10, 28⟩ 0 = .nein := by
  decide +kernel

/-- Ein 29. Februar: verlängert wird von der Rechtskraft (29. 2. 2028) oder vom Ende der ersten Frist (28. 2. 2028) aus. -/
theorem frist_schalttag :
    anzeigeInFrist ⟨2024, 2, 29⟩ ⟨2028, 2, 28⟩ 1 = .ja ∧ anzeigeInFrist ⟨2024, 2, 29⟩ ⟨2028, 2, 29⟩ 1 = .offen := by
  decide +kernel

/-- § 10 Abs 2: Hat der Inhaber Anspruch auf eine (weitere) Verlängerung um zwei Jahre? „höchstens zwei Mal“, schriftlicher Antrag,
    kein Versagungsgrund in der Zwischenzeit. Ein Antrag nach Ablauf der Frist ist im Text nicht geregelt (`offen`), ebenso ein
    Antrag vor dem 1. Oktober 2011 (`stichtag`: Tag des Antrags). -/
def verlaengerungsAnspruch (stichtag : Datum) (bisherige : Nat) (schriftlich : Bool)
    (versagungsgrund nochWirksam : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2011, 10, 1⟩ then .offen
  else if 2 ≤ bisherige ∨ schriftlich = false then .nein
  else match versagungsgrund with
    | .ja => .nein
    | .nein => (match nochWirksam with | .ja => .ja | _ => .offen)
    | .offen => .offen

/-- § 10 Abs 2: Nach zwei Verlängerungen gibt es keine dritte. -/
theorem verlaengerung_dritte (t : Datum) (ht : Datum.lt t ⟨2011, 10, 1⟩ = false) (n : Nat) (h : 2 ≤ n) (s : Bool)
    (v w : Wertung) : verlaengerungsAnspruch t n s v w = .nein := by
  unfold verlaengerungsAnspruch
  simp [ht, h]

example : verlaengerungsAnspruch ⟨2026, 3, 1⟩ 2 true .nein .ja = .nein :=
  verlaengerung_dritte _ (by decide) 2 (by decide) _ _ _

theorem verlaengerung_ktncpg :
    verlaengerungsAnspruch ⟨2026, 3, 1⟩ 0 true .nein .ja = .ja ∧ verlaengerungsAnspruch ⟨2026, 3, 1⟩ 1 true .nein .ja = .ja ∧
      verlaengerungsAnspruch ⟨2026, 3, 1⟩ 0 false .nein .ja = .nein ∧ verlaengerungsAnspruch ⟨2026, 3, 1⟩ 0 true .ja .ja = .nein ∧
      verlaengerungsAnspruch ⟨2026, 3, 1⟩ 0 true .offen .ja = .offen ∧
      verlaengerungsAnspruch ⟨2026, 3, 1⟩ 0 true .nein .nein = .offen := by
  decide

/-! ## Fertigstellung, Anzeige, Betrieb (§ 11) -/

/-- § 11 Abs 1 mit § 10 Abs 1: Der Betrieb kann aufgenommen werden, wenn die Errichtung fertiggestellt ist, der Platz Gesetz und
    Bewilligung entspricht und die Bewilligung noch wirkt. `beginn` ist der Tag der Aufnahme; vor dem 1. Oktober 2011 `offen`. -/
def betriebAufnehmbar (beginn : Datum) (fertiggestellt : Bool) (entspricht wirksam : Wertung) : Wertung :=
  if Datum.lt beginn ⟨2011, 10, 1⟩ then .offen
  else (Wertung.ofBool fertiggestellt).und (entspricht.und wirksam)

/-- Stand einer Fertigstellung. -/
structure Fertigstellung where
  /-- Errichtung fertiggestellt. -/
  fertig : Bool
  /-- Entspricht Gesetz und Bewilligung. -/
  entspricht : Wertung := .offen
  /-- Die Errichtungsbewilligung ist wirksam (§ 10; ohne Anzeige: `anzeigeInFrist` mit dem heutigen Tag). -/
  wirksam : Wertung := .offen
  /-- Anzeige an die Bezirksverwaltungsbehörde erstattet (§ 11 Abs 2). -/
  angezeigt : Bool

/-- § 11 Abs 1 angewendet auf den Stand einer Fertigstellung. -/
def betriebNach (beginn : Datum) (f : Fertigstellung) : Wertung :=
  betriebAufnehmbar beginn f.fertig f.entspricht f.wirksam

/-- § 11 Abs 1: Bei gegebener Wirksamkeit der Bewilligung ändert die Anzeige nichts an der Befugnis zum Betrieb. Ausgewiesen: Der Satz entfaltet nur die Definition. -/
theorem betrieb_haengt_nicht_an_anzeige (t : Datum) (f : Fertigstellung) (b : Bool) :
    betriebNach t { f with angezeigt := b } = betriebNach t f := rfl

theorem betrieb_ktncpg :
    betriebNach ⟨2026, 7, 1⟩ { fertig := true, entspricht := .ja, wirksam := .ja, angezeigt := false } = .ja ∧
      betriebNach ⟨2026, 7, 1⟩ { fertig := false, entspricht := .ja, wirksam := .ja, angezeigt := true } = .nein ∧
      betriebNach ⟨2026, 7, 1⟩ { fertig := true, wirksam := .ja, angezeigt := true } = .offen ∧
      betriebNach ⟨2026, 7, 1⟩ { fertig := true, entspricht := .ja, angezeigt := true } = .offen := by
  decide

/-- Rechtskraft 4. März 2020, nie angezeigt: Am 1. Juli 2026 wirkt die Bewilligung nicht mehr, und der Betrieb darf nicht
    aufgenommen werden. -/
theorem betrieb_nach_fristablauf :
    betriebNach ⟨2026, 7, 1⟩ { fertig := true, entspricht := .ja, wirksam := anzeigeInFrist ⟨2020, 3, 4⟩ ⟨2026, 7, 1⟩ 0,
                               angezeigt := false } = .nein := by
  decide +kernel

/-- Was mit einem am 1. Oktober 2011 anhängigen Verfahren nach § 11 alter Fassung geschieht (Art II Abs 2 und 3 LGBl Nr 77/2011). -/
inductive Altverfahren where
  /-- einzustellen; das Ansuchen gilt als Anzeige -/
  | einstellenAnsuchenGiltAlsAnzeige
  /-- nach den bisherigen Bestimmungen zu Ende führen -/
  | altesRecht
  deriving DecidableEq, Repr

/-- Art II Abs 2 und 3 LGBl Nr 77/2011: Es kommt darauf an, ob die örtliche mündliche Verhandlung schon durchgeführt war. -/
def verfahren2011 (verhandlungVorher : Bool) : Altverfahren :=
  if verhandlungVorher then .altesRecht else .einstellenAnsuchenGiltAlsAnzeige

/-- Vor dem 1. Oktober 2011 sagen die Funktionen zu §§ 7, 9, 10 und 11 nichts. -/
theorem vor_2011 :
    verhandlungAngeordnet ⟨2011, 9, 30⟩ .errichtung = none ∧ fehlendImBescheid ⟨2011, 9, 30⟩ [] = none ∧
      verlaengerungsAnspruch ⟨2011, 9, 30⟩ 0 true .nein .ja = .offen ∧ betriebAufnehmbar ⟨2011, 9, 30⟩ true .ja .ja = .offen ∧
      anzeigeInFrist ⟨2012, 3, 4⟩ ⟨2012, 3, 3⟩ 0 = .offen := by
  decide

theorem verfahren2011_faelle :
    verfahren2011 false = .einstellenAnsuchenGiltAlsAnzeige ∧ verfahren2011 true = .altesRecht := by
  decide

end AustrianLawLean.KtnCPG.Verfahren
