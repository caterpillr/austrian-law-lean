import AustrianLawLean.Grundlagen.Mindestabstand
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Kärntner Bienenwirtschaftsgesetz (K-BiWG): Mindestabstände der Bienenstände und Wanderbienenstände (§ 4 Abs 1 bis 3)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 24. Dezember 2026, CC BY 4.0. Kärntner Bienenwirtschaftsgesetz – K-BiWG
(Gesetzesnummer `20000208`, LGBl.Nr. 63/2007, zuletzt geändert durch LGBl.Nr. 47/2025). Dokumentnummern der zitierten
Bestimmungen (Fassung vom 24. Dezember 2026): § 4 `LKT40005217`, § 19 `LKT40019657`.

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 4 Abs 1 lit a:** „20 m gegenüber Grundstücken, auf denen sich Krankenanstalten, Kuranstalten, Altenheime, Schulen, Kindergärten, öffentliche Spiel- und Liegewiesen oder Sport- und Spielflächen, Freibäder, Campingplätze und ähnlichen Zwecken dienende öffentliche oder gewerbliche Einrichtungen befinden“
* **§ 4 Abs 1 lit b:** „15 m gegenüber öffentlichen Verkehrsflächen“
* **§ 4 Abs 1 lit c:** „10 m gegenüber sonstigen Nachbargrundstücken, sofern die Eigentümer und die sonstigen Nutzungsberechtigten nicht einem geringeren Abstand zustimmen.“
* **§ 4 Abs 2:** „Wenn Belästigungen nicht zu befürchten sind, dürfen die Abstände gemäß a) Abs. 1 lit. a und b um jeweils 5 m und b) Abs. 1 lit. c um 6 m verringert werden, wenn innerhalb dieser Abstände ein die Flugöffnungen überragendes, mindestens 2,5 m hohes Hindernis … besteht“
* **§ 4 Abs 2 letzter Satz:** „In den Fällen des Abs. 1 lit. c darf der Abstand auch dann auf 4 m verringert werden, wenn sich die Flugöffnungen gegenüber unbebauten Grundstücken mindestens 3 m über dem Erdboden befinden.“
* **§ 4 Abs 3:** „Bei der Neuaufstellung von Wanderbienenständen ist bei einer Anzahl von a) 20 bis 50 Bienenstöcken ein Abstand von 300 m und b) über 50 Bienenstöcken ein Abstand von500 m Luftlinie zum nächsten besiedelten Heimbienenstand mit mehr als fünfzehn Bienenstöcken sowie gegenüber anderen Wanderbienenständen ein Abstand von 200 m zu den Flugöffnungen und 100 m nach allen übrigen Seiten einzuhalten, sofern nicht die Bienenhalter der benachbarten Bienenstände einem geringeren Abstand zustimmen.“

* **§ 19 Abs 2:** „Bei zum Zeitpunkt des In-Kraft-Tretens dieses Gesetzes bestehenden Bienenständen sind innerhalb von sechs Monaten nach dem In-Kraft-Treten dieses Gesetzes die Mindestabstände gemäß § 4 Abs. 1 und 2 herzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS mit den Suchworten ‚Bienenzucht‘ und ‚Bienenstand‘ (Vwgh, Lvwg, Justiz, Vfgh) sowie ‚Bienenwirtschaftsgesetz‘, ‚K-BiWG‘ (Entscheidungstexte): Die gefundenen Entscheidungen zum K-BiWG nennen in den Normangaben vor allem § 11 (Bienenrassen), § 5, § 12 und § 18; keine nennt § 4. Ob eine Entscheidung § 4 nebenbei behandelt, ist nicht an den Volltexten geprüft. Das Modell stützt sich auf keine Entscheidung.

## Befunde

* **Nur die den Flugöffnungen gegenüberliegende Grenze (`ktn_rueckseite_gilt_nicht`):** Für eine seitliche oder rückwärtige Grenze nennt § 4 Abs 1 keine Zahl.
* **Daneben gilt der Grundsatz des § 3 lit b** (‚keine unzumutbaren Belästigungen‘); er ist nicht modelliert.
* **20, 15 und 10 m, verringerbar nur ohne zu befürchtende Belästigung (`ktn_heim_stufen`, `ktn_reduktion_mit_hindernis`).** Ohne Hindernis (und bei sonstigen Nachbarn ohne die 3 m Höhe) kommt es auf die Wertung nicht an.
* **Die 3-m-Höhe allein lässt zwei Lesarten zu (`ktn_hoehe_ohne_hindernis`):** Ob der zweite Satz des Abs 2 auch die Belästigungsfreiheit verlangt, sagt ‚auch dann‘ nicht eindeutig. Fehlt sie oder ist sie offen, ist das Ergebnis offen.
* **Unter 20 Stöcken ist der Abstand zu anderen Wanderständen offen (`ktn_wander_unter_zwanzig`):** Ob die 200 m und 100 m an die Stockzahl anknüpfen, lässt der Satzbau offen.
* **Die Zustimmung der benachbarten Halter nimmt die Wanderzahlen weg (`ktn_wander_zustimmung`, `ktn_wander_heim_zustimmung`).**

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) § 4 Abs 1 misst von den Flugöffnungen zur gegenüberliegenden Grenze (`gegenueberFlugoeffnung`); für die anderen Grenzen nennt die Vorschrift nichts. (3) Hindernis, Höhe, Zustimmung und Bestand sind festgestellte Tatsachen. (4) Ob Belästigungen nicht zu befürchten sind, ist eine Wertung (`Grundlagen.Wertung`). (5) Die Frist des § 19 Abs 2 läuft vom 1. Jänner 2008 bis einschließlich 1. Juli 2008 (materielle Frist, `Grundlagen.MaterielleFrist`). (6) Ein Hindernis, die 3-m-Höhe und die Zustimmung wirken nur, soweit sie nach dem Wortlaut vorliegen (Docstring von `Lage`).

## Geltungsbeginn

§ 4 (`LKT40005217`) rechnet seit 1. Jänner 2008, dem Beginn der RIS-Fassung. Bestände, die damals schon standen, hatten nach § 19 Abs 2 sechs Monate Zeit: bis zum 1. Juli 2008 gilt für sie die Abstandsregel nach Abs 1 und 2 nicht. Das frühere Gesetz (LGBl Nr 16/1956) ist nicht modelliert; vor 2008 ist das Ergebnis `nichtModelliert`.

## Nicht modelliert

§ 1 bis § 3, § 4 Abs 4 (Beschränkung der Stockzahl durch Verordnung der Gemeinde), § 6, § 10, § 14 bis § 16, § 18, § 19 Abs 1,
3 bis 5 und 7 bis 10. Meldepflichten, Wanderung, Belegstellen und Strafen stehen in `KtnBiWG.Wanderung`, `KtnBiWG.Zucht` und
`KtnBiWG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4, 19 K-BiWG | `ktn_reduktion_mit_hindernis`, `ktn_hoehe_ohne_hindernis`

namespace AustrianLawLean.KtnBiWG.Bienenstand

open AustrianLawLean.Grundlagen.Mindestabstand
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-! ## Bienenstand zum Nachbargrundstück (§ 4 Abs 1 und 2) -/

/-- Art des Nachbargrundstücks nach § 4 Abs 1: `sensibel` lit a (20 m), `strasse` lit b (15 m), `sonst` lit c (10 m). -/
inductive Art where
  | sensibel
  | strasse
  | sonst
  deriving DecidableEq

/-- Festgestellte Tatsachen und die Wertung zu § 4 Abs 1 und 2. `hindernis`: ein Hindernis, das innerhalb der Abstände des Abs 1
liegt, die Flugöffnungen überragt, mindestens 2,5 m hoch ist und beiderseits wenigstens 2 m länger als die Flugfront ist (Abs 2);
`hoch3`: Flugöffnungen mindestens 3 m über dem Erdboden gegenüber unbebauten Grundstücken; `zustimmung`: Zustimmung der
Eigentümer und sonstigen Nutzungsberechtigten nach Abs 1 lit c; `ungestoert`: ‚Belästigungen nicht zu befürchten‘;
`gegenueberFlugoeffnung`: Die Grenze liegt den Flugöffnungen gegenüber (nur dorthin misst Abs 1). -/
structure Lage where
  art : Art
  hindernis : Bool
  hoch3 : Bool
  zustimmung : Bool
  ungestoert : Grundlagen.Wertung.Wertung
  gegenueberFlugoeffnung : Bool

/-- Grundabstand nach Abs 1. -/
def grund : Art → Nat
  | .sensibel => 20
  | .strasse => 15
  | .sonst => 10

/-- § 4 Abs 1 und 2. Die 3-m-Höhe (nur lit c) ohne Belästigungsfreiheit ist eine offene Lesart. -/
def heimRegel (l : Lage) : Abstandsregel :=
  if !l.gegenueberFlugoeffnung then .giltNicht
  else if l.art = .sonst ∧ l.zustimmung = true then .ohneMindestzahl
  else if l.art = .sonst ∧ l.hoch3 = true then
    (if l.ungestoert = .ja then .mindestens 4 else .offenZwischen 4 (grund l.art))
  else if l.hindernis then
    match l.ungestoert with
    | .ja => .mindestens (if l.art = .sonst then 4 else grund l.art - 5)
    | .nein => .mindestens (grund l.art)
    | .offen => .offenZwischen (if l.art = .sonst then 4 else grund l.art - 5) (grund l.art)
  else .mindestens (grund l.art)

/-- Musterfall: sonstiger Nachbar ohne Hindernis, Höhe und Zustimmung. -/
def musterLage : Lage := ⟨.sonst, false, false, false, .offen, true⟩

/-- § 4 Abs 1: 20, 15 und 10 m; ohne Hindernis und Höhe bleibt die Wertung außen vor. -/
theorem ktn_heim_stufen (w : Grundlagen.Wertung.Wertung) :
    heimRegel ⟨.sensibel, false, false, false, w, true⟩ = .mindestens 20 ∧
    heimRegel ⟨.strasse, false, false, false, w, true⟩ = .mindestens 15 ∧
    heimRegel ⟨.sonst, false, false, false, w, true⟩ = .mindestens 10 := by
  cases w <;> decide

/-- Anwendung mit offener Wertung. -/
example : heimRegel ⟨.sensibel, false, false, false, .offen, true⟩ = .mindestens 20 := (ktn_heim_stufen .offen).1

/-- § 4 Abs 2 Satz 1: Mit Hindernis sinkt der Abstand auf 15, 10 und 4 m, nur wenn Belästigungen nicht zu befürchten sind. -/
theorem ktn_reduktion_mit_hindernis :
    heimRegel ⟨.sensibel, true, false, false, .ja, true⟩ = .mindestens 15 ∧
    heimRegel ⟨.strasse, true, false, false, .ja, true⟩ = .mindestens 10 ∧
    heimRegel ⟨.sonst, true, false, false, .ja, true⟩ = .mindestens 4 ∧
    heimRegel ⟨.strasse, true, false, false, .nein, true⟩ = .mindestens 15 ∧
    heimRegel ⟨.strasse, true, false, false, .offen, true⟩ = .offenZwischen 10 15 ∧
    heimRegel ⟨.sonst, true, false, false, .offen, true⟩ = .offenZwischen 4 10 := by
  decide

/-- § 4 Abs 2 Satz 2: 4 m bei 3 m Höhe stehen nur fest, wenn auch Belästigungsfreiheit vorliegt. -/
theorem ktn_hoehe_ohne_hindernis :
    heimRegel { musterLage with hoch3 := true, ungestoert := .ja } = .mindestens 4 ∧
    heimRegel { musterLage with hoch3 := true, ungestoert := .nein } = .offenZwischen 4 10 := by
  decide

/-- § 4 Abs 1 lit c: Die Zustimmung wirkt nur gegenüber sonstigen Nachbarn. -/
theorem ktn_zustimmung_nur_sonst :
    heimRegel { musterLage with zustimmung := true } = .ohneMindestzahl ∧
    heimRegel { musterLage with art := .sensibel, zustimmung := true } = .mindestens 20 ∧
    heimRegel { musterLage with art := .strasse, zustimmung := true } = .mindestens 15 := by
  decide

/-- § 4 Abs 1: Zur seitlichen oder rückwärtigen Grenze nennt die Vorschrift keine Zahl. -/
theorem ktn_rueckseite_gilt_nicht (l : Lage) (h : l.gegenueberFlugoeffnung = false) : heimRegel l = .giltNicht := by
  simp [heimRegel, h]

/-- Anwendung: 1 m hinter dem Stand zu einer Schule. -/
example : heimRegel { musterLage with art := .sensibel, gegenueberFlugoeffnung := false } = .giltNicht :=
  ktn_rueckseite_gilt_nicht _ rfl

/-! ## Wanderbienenstände (§ 4 Abs 3) -/

/-- § 4 Abs 3: Abstand zum nächsten besiedelten Heimbienenstand. `stoecke`: Stöcke des neuen Wanderbienenstandes;
`heimMehrAls15`: der Heimbienenstand hat mehr als fünfzehn Stöcke. -/
def wanderHeimRegel (neuaufstellung : Bool) (stoecke : Nat) (heimMehrAls15 zustimmung : Bool) : Abstandsregel :=
  if !neuaufstellung then .giltNicht
  else if !heimMehrAls15 then .giltNicht
  else if stoecke < 20 then .giltNicht
  else if zustimmung then .ohneMindestzahl
  else .mindestens (if 50 < stoecke then 500 else 300)

/-- § 4 Abs 3: Abstand zu anderen Wanderbienenständen, `zuFlugoeffnungen` 200 m, sonst 100 m. Unter 20 Stöcken offen. -/
def wanderWanderRegel (neuaufstellung : Bool) (stoecke : Nat) (zuFlugoeffnungen zustimmung : Bool) : Abstandsregel :=
  if !neuaufstellung then .giltNicht
  else if zustimmung then .ohneMindestzahl
  else if stoecke < 20 then .offenZwischen 0 (if zuFlugoeffnungen then 200 else 100)
  else .mindestens (if zuFlugoeffnungen then 200 else 100)

/-- § 4 Abs 3 lit a und b: 20 und 50 Stöcke ergeben 300 m, 51 ergeben 500 m; 19 Stöcke oder ein Heimstand mit höchstens 15
Stöcken fallen nicht darunter. -/
theorem ktn_wander_300_500 :
    wanderHeimRegel true 20 true false = .mindestens 300 ∧ wanderHeimRegel true 50 true false = .mindestens 300 ∧
    wanderHeimRegel true 51 true false = .mindestens 500 ∧ wanderHeimRegel true 19 true false = .giltNicht ∧
    wanderHeimRegel true 60 false false = .giltNicht := by
  decide

/-- § 4 Abs 3: Ab 20 Stöcken 200 m zu den Flugöffnungen und 100 m nach den übrigen Seiten; darunter offen. -/
theorem ktn_wander_unter_zwanzig :
    wanderWanderRegel true 20 true false = .mindestens 200 ∧ wanderWanderRegel true 20 false false = .mindestens 100 ∧
    wanderWanderRegel true 19 true false = .offenZwischen 0 200 ∧
    wanderWanderRegel true 19 false false = .offenZwischen 0 100 ∧
    genuegt (wanderWanderRegel true 19 true false) 200 = some true ∧
    genuegt (wanderWanderRegel true 19 true false) 199 = none := by
  decide

/-- § 4 Abs 3 (gibt nur die Definition wieder): Mit Zustimmung der benachbarten Halter nennt das Gesetz keine Zahl, was immer die Stockzahl ist. -/
theorem ktn_wander_zustimmung (stoecke : Nat) (front : Bool) :
    wanderWanderRegel true stoecke front true = .ohneMindestzahl := rfl

/-- Anwendung. -/
example : wanderWanderRegel true 60 true true = .ohneMindestzahl := ktn_wander_zustimmung 60 true

/-- § 4 Abs 3 (gibt nur die Definition wieder): Auch zum Heimbienenstand nennt das Gesetz bei Zustimmung keine Zahl (Musterfall 60 Stöcke). -/
theorem ktn_wander_heim_zustimmung : wanderHeimRegel true 60 true true = .ohneMindestzahl := by
  decide

/-- § 4 Abs 3: Außer bei Neuaufstellung gilt der Absatz nicht. -/
theorem ktn_wander_nur_neu :
    wanderHeimRegel false 60 true false = .giltNicht ∧ wanderWanderRegel false 60 true false = .giltNicht := by
  decide

/-! ## Stichtag und Übergang (§ 19 Abs 2) -/

/-- Beginn der gelesenen Fassung von § 4. -/
def fassungSection4 : Grundlagen.Datum := ⟨2008, 1, 1⟩

/-- Letzter Tag der sechs Monate nach dem Inkrafttreten (§ 19 Abs 2): Dienstag, 1. Juli 2008, kein Feiertag. -/
def fristEndeBestand : Grundlagen.Datum := fassungSection4.plusMonate 6

/-- § 4 Abs 1 und 2 am Stichtag; `bestand`: der Stand bestand beim Inkrafttreten. -/
def heimRegelAm (stichtag : Grundlagen.Datum) (bestand : Bool) (l : Lage) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection4 then .nichtModelliert
  else if bestand && inFrist (argKalender .offen) fristEndeBestand stichtag == .ja then .giltNicht
  else heimRegel l

/-- § 4 Abs 3 erster Abstand am Stichtag. -/
def wanderHeimRegelAm (stichtag : Grundlagen.Datum) (neuaufstellung : Bool) (stoecke : Nat) (heimMehrAls15 zustimmung : Bool) :
    Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection4 then .nichtModelliert
  else wanderHeimRegel neuaufstellung stoecke heimMehrAls15 zustimmung

/-- § 4 Abs 3 zweiter Abstand am Stichtag. -/
def wanderWanderRegelAm (stichtag : Grundlagen.Datum) (neuaufstellung : Bool) (stoecke : Nat) (zuFlugoeffnungen zustimmung : Bool) :
    Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection4 then .nichtModelliert
  else wanderWanderRegel neuaufstellung stoecke zuFlugoeffnungen zustimmung

/-- Grenztage: Beginn der Fassung und Ende der Übergangsfrist für Bestände. -/
theorem ktn_stichtag :
    heimRegelAm ⟨2007, 12, 31⟩ false musterLage = .nichtModelliert ∧
    heimRegelAm ⟨2008, 1, 1⟩ false musterLage = .mindestens 10 ∧
    heimRegelAm ⟨2008, 7, 1⟩ true musterLage = .giltNicht ∧ heimRegelAm ⟨2008, 7, 2⟩ true musterLage = .mindestens 10 ∧
    wanderHeimRegelAm ⟨2007, 12, 31⟩ true 60 true false = .nichtModelliert ∧
    wanderHeimRegelAm ⟨2008, 1, 1⟩ true 60 true false = .mindestens 500 ∧
    wanderWanderRegelAm ⟨2007, 12, 31⟩ true 60 true false = .nichtModelliert ∧
    wanderWanderRegelAm ⟨2008, 1, 1⟩ true 60 true false = .mindestens 200 := by
  decide

end AustrianLawLean.KtnBiWG.Bienenstand
