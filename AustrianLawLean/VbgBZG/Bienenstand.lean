import AustrianLawLean.Grundlagen.Mindestabstand

/-!
# Vorarlberger Bienenzuchtgesetz (VbgBZG): Mindestabstände des Bienenstandes und Wanderbienenstände (§ 2, § 3)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 24. Dezember 2026, CC BY 4.0. Bienenzuchtgesetz (Gesetzesnummer
`20000562`, LGBl.Nr. 20/1990, zuletzt geändert durch LGBl.Nr. 72/2022). Dokumentnummern der zitierten Bestimmungen:
§ 2 `LVB40042999`, § 3 `LVB40035283`, § 10 `LVB40043000` (Fassung vom 24. Dezember 2026).

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 2 Abs 1:** „Der Bienenstand muss zum Nachbargrundstück an jeder Stelle einen Mindestabstand von 2 m einhalten. Die Seite des Bienenstandes, auf der sich die Flugöffnung befindet, muss zum gegenüberliegenden Nachbargrundstück auf der gesamten Länge einen Mindestabstand von 7 m einhalten.“
* **§ 2 Abs 2:** „… so reduziert sich der Mindestabstand zu dem der Flugöffnung gegenüberliegenden Nachbargrundstück (Abs. 1 zweiter Satz) auf 5 m.“
* **§ 2 Abs 3:** „Gegenüber öffentlichen Verkehrsflächen und gegenüber Nachbargrundstücken, auf denen sich Schulen, Kinderbildungs- und -betreuungseinrichtungen, Krankenanstalten, Kuranstalten, Sport- und Spielflächen, Freibäder, Campingplätze und ähnlichen Zwecken dienende Einrichtungen befinden, muss der Bienenstand zum Nachbargrundstück an jeder Stelle einen Mindestabstand von 7 m einhalten.“
* **§ 2 Abs 4:** „Mit schriftlicher Zustimmung des Eigentümers und der sonst Nutzungsberechtigten … können die Bienenstände unter Einhaltung geringerer als der in Abs. 1 und 2 vorgesehenen Abstände zum Nachbargrundstück aufgestellt werden.“
* **§ 3 Abs 1:** „Wanderbienenstände sind in einem solchen Abstand von den Heimbienenständen aufzustellen, dass das Halten von Bienen in den Heimbienenständen nicht beeinträchtigt wird. Dieser Abstand hat mindestens 400 m zu betragen.“
* **§ 3 Abs 2:** „Der Abs. 1 gilt nicht, wenn der Wanderbienenstand innerhalb der letzten fünf Jahre vor der Errichtung des Heimbienenstandes benützt worden ist.“
* **§ 3 Abs 3:** „Der Abstand zwischen den einzelnen Wanderbienenständen muss mindestens 100 m betragen. Ist ein Wanderbienenstand mit mehr als 30 Bienenstöcken besetzt, so muss der Abstand zwischen den betroffenen Wanderbienenständen mindestens 200 m betragen.“
* **§ 10 Abs 2:** „Auf Heimbienenstände, die im Zeitpunkt des Inkrafttretens dieses Gesetzes bereits bestehen, findet § 2 keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS mit den Suchworten ‚Bienenzucht‘ und ‚Bienenstand‘ (Vwgh, Lvwg, Justiz, Vfgh) und mit der Norm
‚BienenzuchtG Vlbg 1990 §2‘ (Vwgh). Zu den heutigen Zahlen wurde nichts gefunden. Ergangen ist zur früheren Gliederung:

* VwGH 22. 9. 1992, 92/07/0132 (ECLI:AT:VWGH:1992:1992070132.X01): Aus § 1 Abs 1 kann »nicht … ein Anspruch auf größere als die im Gesetz vorgesehenen Abstände abgeleitet werden«. Der Rechtssatz kennt in § 2 Abs 3 eine Ausnahmebewilligung; die heutige Fassung hat dort die 7 m für sensible Nachbarn.
* VwGH 9. 7. 1992, 92/06/0062 (ECLI:AT:VWGH:1992:1992060062.X05): Für die Haltung von Bienen in Bauwerken gelten neben dem Bienenzuchtgesetz auch die baurechtlichen Abstände. Der Rechtssatz ist zum Vorarlberger Baugesetz 1972 ergangen.
* VfGH 25. 11. 1991, G205/91 (ECLI:AT:VFGH:1991:G205.1991): Individualantrag eines Nachbarn gegen §§ 2 und 8 zurückgewiesen; keine Aussage zu den Abständen.

## Befunde

* **Ein Abstand nach diesem Gesetz macht einen Stand nicht schon zulässig:** Für Bienen in Bauwerken bleiben nach VwGH 92/06/0062 (zum Baugesetz 1972) die baurechtlichen Abstände daneben. Die Funktionen sagen nur, ob diese Vorschrift entgegensteht.
* **Auf der Flugseite zählen 7 m, mit Flughindernis 5 m, auf den übrigen Seiten 2 m (`vbg_heim_hoechstens_sieben`):** Mehr als 7 m verlangt § 2 in keinem Fall.
* **Sensible Nachbarn bleiben bei 7 m (`vbg_sensibel_sieben`):** Auch mit Flughindernis und mit Zustimmung nach Abs 4, weil Abs 4 nur die Abstände aus Abs 1 und 2 nennt.
* **Der Bestandsschutz des § 10 Abs 2 gilt nur Heimbienenständen (`vbg_bestand_nur_heim`):** Ein Wanderbienenstand fällt unter § 2, auch wenn er schon stand.
* **400 m zum Heimbienenstand sind nur die Untergrenze (`vbg_wander_vierhundert_und_beeintraechtigung`):** Wer 400 m hält, aber die Bienenhaltung im Heimbienenstand beeinträchtigt, verfehlt § 3 Abs 1 Satz 1.

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) Die Zustimmung nach § 2 Abs 4 setzt keine Zahl. (3) Flugseite, Flughindernis, sensibler Nachbar, Zustimmung und Bestand sind festgestellte Tatsachen. (4) Ob die Haltung im Heimbienenstand beeinträchtigt wird, ist eine Wertung.

## Geltungsbeginn

§ 2 rechnet seit 1. Jänner 2023 (`LVB40042999`), § 3 seit 15. Juni 2018 (`LVB40035283`). Die Vorfassung von § 2 (`LVB40035282`, gelesen zum Stichtag 1. Jänner 2020) nennt in Abs 3 ‚Kindergärten‘ statt ‚Kinderbildungs- und -betreuungseinrichtungen‘; sie ist nicht modelliert. Vor diesen Tagen ist das Ergebnis `nichtModelliert`. § 10 Abs 2 nimmt Heimbienenstände aus, die beim Inkrafttreten des Gesetzes (1990) bestanden.

## Nicht modelliert

§ 1 (Allgemeines, Begriffe; das Verbot unzumutbarer Belästigungen in Abs 1), § 2 Abs 5 bis 7 (Anspruch des Nachbarn, Kennzeichnung, Aufsicht), § 3 Abs 4 (Anspruch auf Herstellung), § 4 (Beförderung), § 5 (Raubbienen), § 6 (Reinzuchtbelegstellen), § 7 (Überwachung), § 8 (Strafen), § 9 (Herstellung des rechtmäßigen Zustandes), Widerruf der Zustimmung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 3, 10 Vbg. Bienenzuchtgesetz | `vbg_sensibel_sieben`, `vbg_wander_vierhundert_und_beeintraechtigung`

namespace AustrianLawLean.VbgBZG.Bienenstand

open AustrianLawLean.Grundlagen.Mindestabstand
open AustrianLawLean.Grundlagen.Wertung

/-! ## Bienenstand zum Nachbargrundstück (§ 2 Abs 1 bis 4, § 10 Abs 2) -/

/-- Festgestellte Tatsachen zu § 2. `flugseite`: die Seite mit der Flugöffnung; `sensibel`: öffentliche Verkehrsfläche oder
Grundstück nach Abs 3; `hindernis`: Flughindernis nach Abs 2; `zustimmung`: schriftliche Zustimmung nach Abs 4; `heimbienenstand`
und `bestandVorInkrafttreten`: die beiden Merkmale des § 10 Abs 2. -/
structure Lage where
  flugseite : Bool
  sensibel : Bool
  hindernis : Bool
  zustimmung : Bool
  heimbienenstand : Bool
  bestandVorInkrafttreten : Bool

/-- § 2 Abs 1 bis 4 mit § 10 Abs 2. -/
def heimRegel (l : Lage) : Abstandsregel :=
  if l.heimbienenstand && l.bestandVorInkrafttreten then .giltNicht
  else if l.sensibel then .mindestens 7
  else if l.zustimmung then .ohneMindestzahl
  else if l.flugseite then .mindestens (if l.hindernis then 5 else 7)
  else .mindestens 2

/-- Musterfall: neuer Heimbienenstand, Flugseite, gewöhnlicher Nachbar. -/
def musterLage : Lage := ⟨true, false, false, false, true, false⟩

/-- § 2 Abs 1 Satz 2: Auf der Flugseite sind 6 m zu wenig und 7 m genug; auf den übrigen Seiten (Satz 1) genügen 2 m. -/
theorem vbg_flugseite_sieben :
    genuegt (heimRegel musterLage) 6 = some false ∧ genuegt (heimRegel musterLage) 7 = some true ∧
    genuegt (heimRegel { musterLage with flugseite := false }) 1 = some false ∧
    genuegt (heimRegel { musterLage with flugseite := false }) 2 = some true := by
  decide

/-- § 2 Abs 2: Das Flughindernis senkt nur die Flugseite auf 5 m; die übrigen Seiten bleiben bei 2 m. -/
theorem vbg_hindernis_fuenf :
    heimRegel { musterLage with hindernis := true } = .mindestens 5 ∧
    heimRegel { musterLage with flugseite := false, hindernis := true } = .mindestens 2 := by
  decide

/-- § 2 Abs 3 und 4: Ein sensibler Nachbar verlangt 7 m, was immer Hindernis und Zustimmung sagen. -/
theorem vbg_sensibel_sieben (l : Lage) (hs : l.sensibel = true) (hb : l.bestandVorInkrafttreten = false) :
    heimRegel l = .mindestens 7 := by
  simp [heimRegel, hs, hb]

/-- Anwendung: Hindernis und Zustimmung helfen gegenüber einer Schule nicht. -/
example : heimRegel ⟨false, true, true, true, true, false⟩ = .mindestens 7 :=
  vbg_sensibel_sieben _ rfl rfl

/-- § 2: Mehr als 7 m verlangt die Vorschrift in keinem Fall. -/
theorem vbg_heim_hoechstens_sieben (l : Lage) (m : Nat) (h : heimRegel l = .mindestens m) : m ≤ 7 := by
  unfold heimRegel at h
  repeat' split at h
  all_goals first
    | (injection h with h; subst h; decide)
    | cases h

/-- Anwendung: Die 5 m mit Hindernis liegen unter der Obergrenze. -/
example : (5 : Nat) ≤ 7 :=
  vbg_heim_hoechstens_sieben { musterLage with hindernis := true } 5 (by decide)

/-- § 10 Abs 2: Nur ein bestehender Heimbienenstand ist von § 2 ausgenommen, ein Wanderbienenstand nicht. -/
theorem vbg_bestand_nur_heim :
    heimRegel { musterLage with bestandVorInkrafttreten := true } = .giltNicht ∧
    heimRegel { musterLage with heimbienenstand := false, bestandVorInkrafttreten := true } = .mindestens 7 := by
  decide

/-- § 2 Abs 4 (gibt nur die Definition wieder): Mit schriftlicher Zustimmung nennt das Gesetz keine Zahl. -/
theorem vbg_zustimmung_ohne_zahl : heimRegel { musterLage with zustimmung := true } = .ohneMindestzahl := by
  decide

/-! ## Wanderbienenstände (§ 3) -/

/-- § 3 Abs 1 Satz 2 und Abs 2: Zahlenabstand zum Heimbienenstand. `altplatz`: Der Wanderbienenstand wurde innerhalb der letzten
fünf Jahre vor der Errichtung des Heimbienenstandes benützt; dann ‚gilt‘ Abs 1 nicht. -/
def wanderHeimRegel (altplatz : Bool) : Abstandsregel :=
  if altplatz then .giltNicht else .mindestens 400

/-- § 3 Abs 1 beide Sätze: 400 m und keine Beeinträchtigung des Heimbienenstandes. `none` beim Altplatz (Abs 2). -/
def wanderHeimZulaessig (altplatz : Bool) (abstand : Nat) (beeintraechtigt : Grundlagen.Wertung.Wertung) : Option Grundlagen.Wertung.Wertung :=
  mitBeeintraechtigung (wanderHeimRegel altplatz) abstand beeintraechtigt

/-- § 3 Abs 3: Abstand zwischen zwei Wanderbienenständen: 200 m, wenn einer der betroffenen mit mehr als 30 Bienenstöcken
besetzt ist, sonst 100 m. -/
def wanderWanderRegel (stoeckeEins stoeckeZwei : Nat) : Abstandsregel :=
  .mindestens (if 30 < stoeckeEins ∨ 30 < stoeckeZwei then 200 else 100)

/-- § 3 Abs 1: 399 m sind zu wenig; 400 m genügen der Zahl. -/
theorem vbg_wander_heim_400 :
    genuegt (wanderHeimRegel false) 399 = some false ∧ genuegt (wanderHeimRegel false) 400 = some true := by
  decide

/-- § 3 Abs 1 Satz 1: 400 m genügen nicht, wenn die Haltung im Heimbienenstand beeinträchtigt wird; bei offener Wertung bleibt das
Ergebnis offen. -/
theorem vbg_wander_vierhundert_und_beeintraechtigung :
    wanderHeimZulaessig false 400 .ja = some .nein ∧ wanderHeimZulaessig false 400 .nein = some .ja ∧
    wanderHeimZulaessig false 400 .offen = some .offen ∧ wanderHeimZulaessig false 399 .offen = some .nein := by
  decide

/-- § 3 Abs 2 (gibt nur die Definition wieder): Beim Altplatz beantwortet Abs 1 den Fall nicht. -/
theorem vbg_altplatz (abstand : Nat) (w : Grundlagen.Wertung.Wertung) : wanderHeimZulaessig true abstand w = none := rfl

/-- Anwendung: 100 m beim Altplatz. -/
example : wanderHeimZulaessig true 100 .nein = none := vbg_altplatz 100 .nein

/-- § 3 Abs 3: 30 Stöcke zählen noch nicht, 31 schon, auf jeder der beiden Seiten. -/
theorem vbg_wander_100_200 :
    wanderWanderRegel 30 30 = .mindestens 100 ∧ wanderWanderRegel 31 30 = .mindestens 200 ∧
    wanderWanderRegel 30 31 = .mindestens 200 := by
  decide

/-! ## Stichtag -/

/-- Beginn der gelesenen Fassung von § 2 (`LVB40042999`). -/
def fassungSection2 : Grundlagen.Datum := ⟨2023, 1, 1⟩

/-- Beginn der gelesenen Fassung von § 3 (`LVB40035283`). -/
def fassungSection3 : Grundlagen.Datum := ⟨2018, 6, 15⟩

/-- § 2 am Stichtag. -/
def heimRegelAm (stichtag : Grundlagen.Datum) (l : Lage) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection2 then .nichtModelliert else heimRegel l

/-- § 3 Abs 1 und 2 am Stichtag. -/
def wanderHeimRegelAm (stichtag : Grundlagen.Datum) (altplatz : Bool) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then .nichtModelliert else wanderHeimRegel altplatz

/-- § 3 Abs 3 am Stichtag. -/
def wanderWanderRegelAm (stichtag : Grundlagen.Datum) (stoeckeEins stoeckeZwei : Nat) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then .nichtModelliert else wanderWanderRegel stoeckeEins stoeckeZwei

/-- Grenztage von § 2. -/
theorem vbg_stichtag_section2 :
    heimRegelAm ⟨2022, 12, 31⟩ musterLage = .nichtModelliert ∧ heimRegelAm ⟨2023, 1, 1⟩ musterLage = .mindestens 7 := by
  decide

/-- Grenztage von § 3. -/
theorem vbg_stichtag_section3 :
    wanderHeimRegelAm ⟨2018, 6, 14⟩ false = .nichtModelliert ∧ wanderHeimRegelAm ⟨2018, 6, 15⟩ false = .mindestens 400 ∧
    wanderWanderRegelAm ⟨2018, 6, 14⟩ 31 1 = .nichtModelliert ∧ wanderWanderRegelAm ⟨2018, 6, 15⟩ 31 1 = .mindestens 200 := by
  decide

end AustrianLawLean.VbgBZG.Bienenstand
