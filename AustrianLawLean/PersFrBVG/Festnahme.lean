import AustrianLawLean.PersFrBVG.Katalog
import AustrianLawLean.StPO.Haft
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Uhrzeit

/-!
# Festnahme: Befehl, Fristen in Stunden und Rechte des Festgenommenen (Art 4 PersFrBVG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Art 4 PersFrBVG (BGBl. Nr. 684/1988, Gesetzesnummer 10000950,
`NOR12012287`); Art 1 Abs 4 (`NOR12012284`) nur im Verweis. Keine kundgemachte künftige Fassung. **Rang:** Verfassungsrang.

Zitate:
* **Art 4 Abs 1:** „Eine Festnahme aus den Gründen des Art. 2 Abs. 1 Z 2 lit. b und c ist nur in Vollziehung eines begründeten richterlichen Befehls zulässig, der dem Betroffenen bei der
  Festnahme, spätestens aber innerhalb von 24 Stunden zuzustellen ist.“
* **Art 4 Abs 2:** „Bei Gefahr im Verzug sowie im Fall des Art. 2 Abs. 1 Z 2 lit. a darf eine Person auch ohne richterlichen Befehl festgenommen werden. Sie ist freizulassen, sobald sich
  ergibt, daß kein Grund zu ihrer weiteren Anhaltung vorhanden sei, sonst ohne unnötigen Aufschub, spätestens aber vor Ablauf von 48 Stunden, dem zuständigen Gericht zu übergeben.“
* **Art 4 Abs 3:** „Eine dem Gericht übergebene Person ist ohne Verzug vom Richter zur Sache und zu den Voraussetzungen der Anhaltung zu vernehmen.“
* **Art 4 Abs 4:** „Eine Festnahme aus den Gründen des Art. 2 Abs. 1 Z 2 lit. b und c wegen des Verdachtes einer mit finanzbehördlicher Strafe bedrohten Handlung ist nur in Vollziehung
  einer begründeten Anordnung eines gesetzlich zur Ausübung richterlicher Funktionen ermächtigten Beamten zulässig. Jedoch darf bei Gefahr im Verzug sowie im Falle des Art. 2 Abs. 1 Z 2
  lit. a eine Person auch ohne eine solche Anordnung festgenommen werden. Im übrigen gelten die Abs. 1 bis 3 mit der Maßgabe sinngemäß, daß der Festgenommene unverzüglich der zuständigen
  Finanzstrafbehörde zu übergeben ist.“
* **Art 4 Abs 5:** „Ein aus dem Grund des Art. 2 Abs. 1 Z 3 Festgenommener ist, wenn der Grund für die Festnahme nicht schon vorher wegfällt, unverzüglich der zuständigen Behörde zu übergeben.
  Er darf keinesfalls länger als 24 Stunden angehalten werden.“
* **Art 4 Abs 6:** „Jeder Festgenommene ist ehestens, womöglich bei seiner Festnahme, in einer ihm verständlichen Sprache über die Gründe seiner Festnahme und die gegen ihn erhobenen
  Anschuldigungen zu unterrichten.“
* **Art 4 Abs 7:** „Jeder Festgenommene hat das Recht, daß auf sein Verlangen ohne unnötigen Aufschub und nach seiner Wahl ein Angehöriger und ein Rechtsbeistand von der Festnahme verständigt werden.“

## Rechtsprechung

* **VfGH B260/96** (ECLI:AT:VFGH:1996:B260.1996, 2. 10. 1996, Rechtssatz im RIS gelesen): „Art4 Abs5 PersFrSchG 1988 läßt bei Festnahmen in Verwaltungsstrafverfahren eine maximale Anhaltedauer von 24
  Stunden zu.“ Das ist die Obergrenze des Abs 5 (`obergrenze_abs5`).
* **VfGH G155/91** (ECLI:AT:VFGH:1991:G155.1991, 5. 10. 1991, Volltext gelesen): Eine Regelung, die bei Verwaltungsübertretungen eine Anhaltung bis zu 48 Stunden zuließ, widerspricht Art 4 Abs 5 iVm Art 2 Abs 1
  Z 3; das Gesetz wurde aufgehoben (Praxisfall 19, `Praxisfaelle.HeeresdisziplinarHoechstdauer`).
* **VfGH B46/94** (ECLI:AT:VFGH:1994:B46.1994, 10. 10. 1994, Rechtssatz im RIS gelesen): Ein Dolmetscher wurde erstmals „mehr als drei Wochen nach der Festnahme“ der Beschwerdeführer zugezogen; sie wurden daher
  nicht „ehestens, womöglich bei (ihrer) Festnahme“ im Sinn des Art 4 Abs 6 unterrichtet. Der Fall zeigt die Wertung bei „ehestens“, das Modell rechnet sie nicht (`Rechte.unterrichtet`).
* **VfGH G187/2023** (ECLI:AT:VFGH:2023:G187.2023, 28. 9. 2023): Die Festnahme ist der „erste Akt“; für die Anhaltung danach gelten eigene 48-Stunden-Fristen im Strafverfahren (Einlieferung und Entscheidung,
  `StPO.Haft`). `anhaltung_hoechstens_96` verbindet die beiden Fristen.

## Rechenregel: Fristen nach Stunden

Das Gesetz nennt Stunden, keinen Kalendertag. Das Modell rechnet in Minuten seit Beginn des 1. Jänner 2000 (`Zeitpunkt.minuten`, wie `NISG.Meldung.Zeitpunkt`): 24 Stunden sind 1 440 Minuten, 48 Stunden 2 880. **Beginn** der
Frist ist der Zeitpunkt der Festnahme; das Gesetz sagt es für Abs 2 und 5 nicht ausdrücklich (Lesart, die den Schutzzweck trägt: Die Frist läuft, solange die Freiheit entzogen ist). Die Berechnung „von Moment zu
Moment“ entspricht § 84 Abs 1 Z 4 StPO („nach Stunden bestimmte Fristen sind von Moment zu Moment zu berechnen“, `NOR40124598`), den das PersFrBVG nicht ausdrücklich für anwendbar erklärt; es ist eine
**Anwendung nach Wortlaut und Zweck** (Spannung unten). **Grenzen beidseitig:** „innerhalb von 24 Stunden“ (Abs 1) und „keinesfalls länger als 24 Stunden“ (Abs 5) schließen die 24. Stunde selbst noch ein (`Stundenfrist`
mit `grenzeEingeschlossen = true`); „vor Ablauf von 48 Stunden“ (Abs 2) schließt die 48. Stunde aus (`grenzeEingeschlossen = false`). Beides ist Lesart des Wortlauts, kein Rechtssatz. Es gibt keine Verschiebung auf
den nächsten Werktag: Die Stunden laufen durch Nacht, Samstag, Sonntag und Feiertag (Lesart: Die Verfassung nennt keine Ausnahme, und die Verschiebung nach § 84 Abs 1 Z 5 StPO betrifft das Ende einer Tagesfrist, nicht eine nach Stunden bestimmte Frist).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Befehl (Abs 1, 2, 4):** Ob der Befehl „begründet“ ist und ob „Gefahr im Verzug“ vorliegt, sind Wertungen mit der Voreinstellung `offen`. Fehlt der taugliche Befehl **feststehend** und liegt Gefahr im Verzug **feststehend** nicht
  vor, ist die Festnahme nach Z 2 lit b und c unzulässig (`BefehlErgebnis.fehlt`); ist eines von beiden offen, bleibt es `offen`, nie „zulässig“.
* **„Ohne unnötigen Aufschub“ (Abs 2 und 7), „ohne Verzug“ (Abs 3), „ehestens“ (Abs 6), „unverzüglich“ (Abs 4 und 5):** Wertungen, nie `Bool := true`. Eine feststehende Überschreitung der Höchstfrist (die Rechenregel) schlägt jede
  offene Wertung (`uebergabe_hoechstfrist_schlaegt_offen`); ist die Höchstfrist eingehalten und der Aufschub nicht entschieden, ist das Ergebnis `offen`, nicht `rechtzeitig`.
* **Rechte (Abs 3, 6, 7):** `rechtePruefung` verbindet die Wertungen mit Kleene-„und“; ein feststehendes `nein` ergibt `nein`, auch bei anderen offenen Rechten, und ein `offen` wird nie zu `ja`.

## Befunde

* **Die drei Zahlen sind verschieden und nicht austauschbar (`abs5_strenger_als_abs2`, `abs2_laesst_mehr_zu_als_abs5`):** Wer nach Abs 5 festgenommen ist (Verwaltungsübertretung auf frischer Tat), darf höchstens 24 Stunden angehalten werden;
  wer nach Abs 2 festgenommen ist, muss vor Ablauf von 48 Stunden dem Gericht übergeben sein. Wer 25 Stunden angehalten wurde, erfüllt Abs 2, verletzt aber Abs 5.
* **Grenzen beidseitig (`grenze_abs1_beidseitig`, `grenze_abs2_beidseitig`, `grenze_abs5_beidseitig`):** 24 Stunden und 0 Minuten sind bei Abs 1 und 5 noch rechtzeitig, 24 Stunden und 1 Minute nicht; 47 Stunden und 59 Minuten sind
  bei Abs 2 rechtzeitig, 48 Stunden nicht.
* **Eine spätere Prüfung kann die Frist nicht heilen (`haelt_mono`):** Was bei einem späteren Ende noch hält, hält auch bei einem früheren.
* **Anschluss an die StPO (`anhaltung_hoechstens_96`):** Wird eine Person innerhalb der Frist des Art 4 Abs 2 übergeben und entscheidet das Gericht innerhalb der Frist des § 174 StPO (`StPO.Haft.entscheidungsfristStunden`) nach der
  Einlieferung, liegen zwischen Festnahme und Entscheidung weniger als 96 Stunden. Die Zahl ist die Summe der beiden Fristen, nicht ein Rechtssatz.
* **Art 4 regelt den Befehl nur für Z 2 (`befehl_nur_bei_z2`):** Für die anderen Gründe verlangt Art 4 keinen Befehl; ob einfaches Recht einen verlangt (etwa § 171 StPO, `UbG`, `FPG`), steht dort.

## Nicht modelliert

* Die Zustellung des Befehls im Einzelnen, die Begründung, die Zuständigkeit des Richters, der Befehl nach `StPO.Haft`; Art 4 Abs 4 nur als Anforderung an den Beamten (ein richterlicher Befehl genügt erst recht: Lesart a fortiori, die der Wortlaut „nur … eines … Beamten“
  nicht ausspricht), die Übergabe an die Finanzstrafbehörde, Art 4 Abs 6 Satz 2 (Minderheitenrechte).
* Art 1 Abs 4 (Behandlung unter Achtung der Menschenwürde): keine Rechenregel; Sätze dazu wären Wertung des Einzelfalls.
* Der Verfall des Befehls, die Folgen einer rechtswidrigen Festnahme für das Strafverfahren (Beweisverwertung) und der Anspruch auf Genugtuung (`PersFrBVG.Genugtuung`).

## Spannungen

* **Art: Analogie.** Die Berechnung „von Moment zu Moment“ (§ 84 Abs 1 Z 4 StPO) und der Beginn mit der Festnahme sind auf Art 4 angewandt, obwohl das PersFrBVG nichts über die Berechnung sagt. Für die Grundrechtsbeschwerde ordnet
  § 10 GRBG die sinngemäße Anwendung der StPO an (`GRBG.Beschwerde`), für Art 4 PersFrBVG selbst nicht ausdrücklich. Wer die Frist anders beginnen lässt (etwa mit dem Beginn der Anhaltung nach einer Vorführung), kommt zu anderen
  Ergebnissen; der Beginn ist ein Parameter (`beginn`).
* **Art: Ergänzung.** Die Lesart, ein richterlicher Befehl genüge auch bei Finanzstrafsachen (Abs 4), ergänzt den Wortlaut a fortiori; sie ist hier angenommen, nicht belegt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PersFrBVG.Festnahme

open AustrianLawLean.Grundlagen (Datum Uhrzeit)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG.Katalog (Freiheitsgrund)

/-- Ein Zeitpunkt: Kalendertag und Uhrzeit (keine Zeitumstellung, kein Zeitzonenwechsel). -/
structure Zeitpunkt where
  /-- Kalendertag (ab dem Jahr 2000, siehe `Grundlagen.Datum.toTag`). -/
  datum : Datum
  /-- Uhrzeit (Minute des Tages). -/
  uhrzeit : Uhrzeit

/-- Minuten seit Mitternacht des 1. Jänner 2000: die Rechengröße für Fristen in Stunden. -/
def Zeitpunkt.minuten (z : Zeitpunkt) : Nat := z.datum.toTag * 1440 + z.uhrzeit.minute

/-- Der Zeitpunkt am Tag `d` um `h` Uhr `m` Minuten. -/
def Zeitpunkt.um (d : Datum) (h m : Nat) (hh : h < 24 := by decide) (hm : m < 60 := by decide) : Zeitpunkt :=
  ⟨d, Uhrzeit.um h m hh hm⟩

/-- Eine Frist nach Stunden. `grenzeEingeschlossen` sagt, ob der Moment genau `stunden` Stunden nach dem Beginn noch rechtzeitig ist
    („innerhalb von“, „länger als“: ja; „vor Ablauf von“: nein). -/
structure Stundenfrist where
  /-- Zahl der Stunden. -/
  stunden : Nat
  /-- Ist der Moment genau `stunden` Stunden nach dem Beginn noch rechtzeitig? -/
  grenzeEingeschlossen : Bool
  deriving DecidableEq, Repr

/-- Rechnet in Minuten: Hält das Ende (`ende`) die Frist ab dem Beginn (`beginn`)? Ein Ende vor dem Beginn hält jede Frist (es gibt dort nichts zu rügen; ein solcher Fall ist ein Fehler der Eingabe). -/
def Stundenfrist.haeltMin (f : Stundenfrist) (beginn ende : Nat) : Bool :=
  if f.grenzeEingeschlossen then decide (ende ≤ beginn + f.stunden * 60) else decide (ende < beginn + f.stunden * 60)

/-- Hält das Ende (`ende`) die Frist ab dem Beginn (`beginn`)? -/
def Stundenfrist.haelt (f : Stundenfrist) (beginn ende : Zeitpunkt) : Bool := f.haeltMin beginn.minuten ende.minuten

/-- Art 4 Abs 1: Der Befehl ist „bei der Festnahme, spätestens aber innerhalb von 24 Stunden zuzustellen“. -/
def befehlZustellung : Stundenfrist := ⟨24, true⟩

/-- Art 4 Abs 2: Übergabe an das Gericht „spätestens aber vor Ablauf von 48 Stunden“. -/
def uebergabeGericht : Stundenfrist := ⟨48, false⟩

/-- Art 4 Abs 5: Der Festgenommene „darf keinesfalls länger als 24 Stunden angehalten werden“. -/
def anhaltungVerwaltungsuebertretung : Stundenfrist := ⟨24, true⟩

/-- **Satz (Obergrenze Abs 5, VfGH B260/96):** Bei einer Festnahme nach Art 2 Abs 1 Z 3 ist jede Anhaltung bis zu 24 Stunden zulässig, jede längere nicht. -/
theorem obergrenze_abs5 (beginn ende : Nat) :
    anhaltungVerwaltungsuebertretung.haeltMin beginn ende = true ↔ ende ≤ beginn + 24 * 60 := by
  unfold Stundenfrist.haeltMin anhaltungVerwaltungsuebertretung
  simp only [ite_true, decide_eq_true_eq]

/-- **Satz (Grenze beidseitig, Abs 1):** Genau 24 Stunden nach dem Beginn ist noch rechtzeitig, eine Minute später nicht. -/
theorem grenze_abs1_beidseitig (b : Nat) :
    befehlZustellung.haeltMin b (b + 1440) = true ∧ befehlZustellung.haeltMin b (b + 1441) = false := by
  simp [Stundenfrist.haeltMin, befehlZustellung]

/-- **Satz (Grenze beidseitig, Abs 2):** 47 Stunden und 59 Minuten nach dem Beginn sind noch rechtzeitig, 48 Stunden nicht mehr. -/
theorem grenze_abs2_beidseitig (b : Nat) :
    uebergabeGericht.haeltMin b (b + 2879) = true ∧ uebergabeGericht.haeltMin b (b + 2880) = false := by
  simp [Stundenfrist.haeltMin, uebergabeGericht]

/-- **Satz (Grenze beidseitig, Abs 5):** Genau 24 Stunden Anhaltung sind noch zulässig, eine Minute mehr nicht. -/
theorem grenze_abs5_beidseitig (b : Nat) :
    anhaltungVerwaltungsuebertretung.haeltMin b (b + 1440) = true ∧
      anhaltungVerwaltungsuebertretung.haeltMin b (b + 1441) = false := by
  simp [Stundenfrist.haeltMin, anhaltungVerwaltungsuebertretung]

/-- **Satz (Abs 5 ist strenger als Abs 2):** Was die 24 Stunden des Abs 5 hält, hält auch die 48 Stunden des Abs 2. -/
theorem abs5_strenger_als_abs2 (b e : Nat) (h : anhaltungVerwaltungsuebertretung.haeltMin b e = true) :
    uebergabeGericht.haeltMin b e = true := by
  simp only [Stundenfrist.haeltMin, anhaltungVerwaltungsuebertretung, uebergabeGericht, ite_true, ite_false,
    Bool.false_eq_true] at h ⊢
  have h' := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-- **Satz (Abs 2 lässt mehr zu als Abs 5):** Es gibt eine Anhaltung (25 Stunden), die Abs 2 hält und Abs 5 nicht: Die beiden Zahlen sind nicht austauschbar. -/
theorem abs2_laesst_mehr_zu_als_abs5 (b : Nat) :
    uebergabeGericht.haeltMin b (b + 1500) = true ∧ anhaltungVerwaltungsuebertretung.haeltMin b (b + 1500) = false := by
  simp [Stundenfrist.haeltMin, uebergabeGericht, anhaltungVerwaltungsuebertretung]

/-- **Satz (früher hält mehr):** Hält ein Ende die Frist, hält jedes frühere Ende sie auch. -/
theorem haelt_mono (f : Stundenfrist) (b e e' : Nat) (h : e' ≤ e) (hf : f.haeltMin b e = true) :
    f.haeltMin b e' = true := by
  unfold Stundenfrist.haeltMin at hf ⊢
  cases hg : f.grenzeEingeschlossen <;> simp [hg] at hf ⊢ <;> omega

/-- **Satz (Anschluss an die StPO):** Wird innerhalb der Frist des Art 4 Abs 2 übergeben (`uebergabe`) und entscheidet das Gericht innerhalb von `StPO.Haft.entscheidungsfristStunden` Stunden nach der Einlieferung
    (`entscheidung`), liegen zwischen Festnahme und Entscheidung weniger als 96 Stunden (5 760 Minuten). -/
theorem anhaltung_hoechstens_96 (festnahme uebergabe entscheidung : Nat) (h1 : uebergabeGericht.haeltMin festnahme uebergabe = true)
    (h2 : entscheidung ≤ uebergabe + StPO.Haft.entscheidungsfristStunden * 60) : entscheidung < festnahme + 96 * 60 := by
  simp only [Stundenfrist.haeltMin, uebergabeGericht, ite_false, Bool.false_eq_true] at h1
  have h1' := of_decide_eq_true h1
  simp only [StPO.Haft.entscheidungsfristStunden] at h2
  omega

/-! ## Der Befehl (Abs 1, 2, 4) -/

/-- Wer hat die Festnahme angeordnet? -/
inductive Anordnung where
  /-- Kein Befehl und keine Anordnung. -/
  | keine
  /-- Befehl eines Richters (Abs 1). -/
  | richter
  /-- Anordnung eines gesetzlich zur Ausübung richterlicher Funktionen ermächtigten Beamten (Abs 4, Finanzstrafsachen). -/
  | beamter
  deriving DecidableEq, Repr

/-- Die Lage einer Festnahme für die Prüfung des Befehls. -/
structure Festnahmelage where
  /-- Der Grund nach Art 2 Abs 1 (`PersFrBVG.Katalog`). -/
  grund : Freiheitsgrund
  /-- Art 4 Abs 4: Verdacht einer mit finanzbehördlicher Strafe bedrohten Handlung. -/
  finanzstrafsache : Bool := false
  /-- Wer hat die Festnahme angeordnet? -/
  anordnung : Anordnung := .keine
  /-- Art 4 Abs 1: Der Befehl ist begründet. -/
  begruendet : Wertung := .offen
  /-- Art 4 Abs 2: Gefahr im Verzug. -/
  gefahrImVerzug : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung des Befehlserfordernisses. `offen` ist weder „zulässig“ noch „unzulässig“. -/
inductive BefehlErgebnis where
  /-- Art 4 verlangt für diesen Grund keinen Befehl (andere Gründe als Z 2). -/
  | nichtGeregelt
  /-- Ein tauglicher, begründeter Befehl (bzw. eine Anordnung nach Abs 4) liegt vor. -/
  | mitBefehl
  /-- Z 2 lit a oder Gefahr im Verzug: die Festnahme ist auch ohne Befehl zulässig. -/
  | ohneBefehlZulaessig
  /-- Kein tauglicher Befehl und feststehend keine Gefahr im Verzug: unzulässig. -/
  | fehlt
  /-- Nicht entschieden: Begründung oder Gefahr im Verzug sind offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Hat die Anordnung die Art, die Art 4 für den Fall verlangt? Richter genügt immer (Abs 1); bei Finanzstrafsachen genügt auch der Beamte (Abs 4). -/
def Anordnung.tauglich (a : Anordnung) (finanz : Bool) : Bool :=
  match a with
  | .keine => false
  | .richter => true
  | .beamter => finanz

/-- Die Wertung „tauglicher Befehl“: Die Anordnung hat die verlangte Art und ist begründet. -/
def tauglicherBefehl (l : Festnahmelage) : Wertung :=
  if l.anordnung.tauglich l.finanzstrafsache then l.begruendet else .nein

/-- Art 4 Abs 1, 2 und 4: Z 2 lit b und c nur mit tauglichem Befehl, bei Gefahr im Verzug auch ohne; Z 2 lit a ohne Befehl; andere Gründe regelt Art 4 nicht. -/
def pruefeBefehl (l : Festnahmelage) : BefehlErgebnis :=
  match l.grund with
  | .beendigungDesAngriffs => .ohneBefehlZulaessig
  | .verfahrensentziehung | .tatverhinderung =>
    match tauglicherBefehl l with
    | .ja => .mitBefehl
    | .nein => match l.gefahrImVerzug with
      | .ja => .ohneBefehlZulaessig
      | .nein => .fehlt
      | .offen => .offen
    | .offen => match l.gefahrImVerzug with
      | .ja => .ohneBefehlZulaessig
      | _ => .offen
  | _ => .nichtGeregelt

/-- **Satz (Befehl nur bei Z 2):** Bei den Gründen außerhalb der Ziffer 2 regelt Art 4 keinen Befehl. -/
theorem befehl_nur_bei_z2 (l : Festnahmelage) (h : l.grund.istZ2 = false) : pruefeBefehl l = .nichtGeregelt := by
  obtain ⟨g, f, a, b, v⟩ := l
  cases g <;> simp_all [Freiheitsgrund.istZ2, Freiheitsgrund.ziffer, pruefeBefehl]

/-- **Satz (Z 2 lit a braucht keinen Befehl):** Bei Z 2 lit a ist die Festnahme ohne Befehl zulässig, gleich wie die Wertungen ausfallen. -/
theorem z2a_ohne_befehl (l : Festnahmelage) (h : l.grund = .beendigungDesAngriffs) : pruefeBefehl l = .ohneBefehlZulaessig := by
  simp [pruefeBefehl, h]

/-- **Satz (kein Befehl, keine Gefahr: unzulässig; Z 2 lit b und c):** Fehlt der Befehl feststehend (keine Anordnung) und liegt Gefahr im Verzug feststehend nicht vor, ist die Festnahme nach lit b und c unzulässig. -/
theorem ohne_befehl_ohne_gefahr_fehlt (l : Festnahmelage) (hg : l.grund = .verfahrensentziehung ∨ l.grund = .tatverhinderung)
    (ha : l.anordnung = .keine) (hv : l.gefahrImVerzug = .nein) : pruefeBefehl l = .fehlt := by
  rcases hg with hg | hg <;> simp [pruefeBefehl, tauglicherBefehl, Anordnung.tauglich, hg, ha, hv]

/-- **Satz (offen bleibt offen):** Ist die Begründung offen und Gefahr im Verzug nicht `ja`, ist das Ergebnis bei lit b und c `offen`: nie zulässig. -/
theorem befehl_offen_nie_zulaessig (l : Festnahmelage) (hg : l.grund = .verfahrensentziehung ∨ l.grund = .tatverhinderung)
    (ha : l.anordnung = .richter) (hb : l.begruendet = .offen) (hv : l.gefahrImVerzug ≠ .ja) : pruefeBefehl l = .offen := by
  rcases hg with hg | hg <;> cases hh : l.gefahrImVerzug <;> simp_all [pruefeBefehl, tauglicherBefehl, Anordnung.tauglich]

/-- **Satz (Gefahr im Verzug ersetzt den Befehl):** Steht Gefahr im Verzug fest, ist bei lit b und c auch ohne tauglichen Befehl keine Befehlsrüge möglich. -/
theorem gefahr_im_verzug_ersetzt_befehl (l : Festnahmelage) (hg : l.grund = .verfahrensentziehung ∨ l.grund = .tatverhinderung)
    (hv : l.gefahrImVerzug = .ja) : pruefeBefehl l = .mitBefehl ∨ pruefeBefehl l = .ohneBefehlZulaessig := by
  rcases hg with hg | hg <;> cases ht : tauglicherBefehl l <;> simp [pruefeBefehl, hg, hv, ht]

/-! ## Die Übergabe und die Rechte -/

/-- Ergebnis der Prüfung einer Übergabe nach Art 4 Abs 2 oder 5 oder einer Zustellung nach Abs 1. -/
inductive FristErgebnis where
  /-- Höchstfrist eingehalten und kein unnötiger Aufschub. -/
  | rechtzeitig
  /-- Die Höchstfrist ist überschritten: feststehender Mangel. -/
  | hoechstfristUeberschritten
  /-- Die Höchstfrist ist eingehalten, aber es gab unnötigen Aufschub. -/
  | unnoetigerAufschub
  /-- Die Höchstfrist ist eingehalten; ob unnötiger Aufschub vorlag, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 4 Abs 2 (und 5): Übergabe in der Höchstfrist `f`, „ohne unnötigen Aufschub“ (Wertung `aufschub`: `ja` heißt: es gab unnötigen Aufschub). Die Überschreitung der Höchstfrist schlägt die Wertung. -/
def pruefeFrist (f : Stundenfrist) (beginn ende : Zeitpunkt) (aufschub : Wertung) : FristErgebnis :=
  if f.haelt beginn ende then
    match aufschub with
    | .nein => .rechtzeitig
    | .ja => .unnoetigerAufschub
    | .offen => .offen
  else .hoechstfristUeberschritten

/-- **Satz (Überschreitung schlägt Offen):** Ist die Höchstfrist überschritten, steht der Mangel fest, gleich wie die Wertung „unnötiger Aufschub“ ausfällt. -/
theorem uebergabe_hoechstfrist_schlaegt_offen (f : Stundenfrist) (b e : Zeitpunkt) (hf : f.haelt b e = false) (w : Wertung) :
    pruefeFrist f b e w = .hoechstfristUeberschritten := by
  simp [pruefeFrist, hf]

/-- **Satz (rechtzeitig ist mehr als die Höchstfrist):** `rechtzeitig` gibt es nur, wenn die Höchstfrist hält und unnötiger Aufschub verneint ist; bei offener Wertung ist das Ergebnis `offen`. -/
theorem rechtzeitig_iff (f : Stundenfrist) (b e : Zeitpunkt) (w : Wertung) :
    pruefeFrist f b e w = .rechtzeitig ↔ f.haelt b e = true ∧ w = .nein := by
  unfold pruefeFrist
  cases hh : f.haelt b e <;> cases w <;> simp

/-- Die Rechte des Festgenommenen: Unterrichtung (Abs 6), Vernehmung durch den Richter (Abs 3), Verständigung auf Verlangen (Abs 7). Jede Wertung hat die Voreinstellung `offen`. -/
structure Rechte where
  /-- Abs 6: Der Festgenommene wurde „ehestens, womöglich bei seiner Festnahme, in einer ihm verständlichen Sprache“ unterrichtet. -/
  unterrichtet : Wertung := .offen
  /-- Abs 3: Eine dem Gericht übergebene Person wurde „ohne Verzug vom Richter zur Sache und zu den Voraussetzungen der Anhaltung“ vernommen; `ja` auch, wenn keine Übergabe erfolgte, weil die Person vorher freigelassen wurde. -/
  vernommenOhneVerzug : Wertung := .offen
  /-- Abs 7: Der Festgenommene hat die Verständigung eines Angehörigen und eines Rechtsbeistands verlangt. -/
  verstaendigungVerlangt : Bool := false
  /-- Abs 7: Die Verständigung geschah „ohne unnötigen Aufschub“ (nur wenn verlangt). -/
  verstaendigtOhneAufschub : Wertung := .offen
  deriving DecidableEq, Repr

/-- Abs 7: Ohne Verlangen entsteht keine Pflicht (`ja`); sonst entscheidet die Wertung. -/
def Rechte.verstaendigung (r : Rechte) : Wertung := if r.verstaendigungVerlangt then r.verstaendigtOhneAufschub else .ja

/-- Art 4 Abs 3, 6 und 7: Alle drei Rechte sind gewahrt (Kleene-„und“): ein feststehendes `nein` ergibt `nein`, `ja` nur, wenn alle drei `ja` sind. -/
def rechtePruefung (r : Rechte) : Wertung :=
  Wertung.und (Wertung.und r.unterrichtet r.vernommenOhneVerzug) r.verstaendigung

/-- **Satz (ein Mangel schlägt Offen):** Ist eines der drei Rechte feststehend verletzt, ist das Ergebnis `nein`, auch wenn die anderen offen sind. -/
theorem rechtePruefung_nein (r : Rechte) (h : r.unterrichtet = .nein ∨ r.vernommenOhneVerzug = .nein ∨ r.verstaendigung = .nein) :
    rechtePruefung r = .nein := by
  unfold rechtePruefung
  rcases h with h | h | h <;> rw [h] <;> cases r.unterrichtet <;> cases r.vernommenOhneVerzug <;> cases r.verstaendigung <;> rfl

/-- **Satz (ohne Verlangen keine Verständigungspflicht):** Wer die Verständigung nicht verlangt, kann sich nicht auf Abs 7 berufen: die Stufe ist `ja`. -/
theorem ohne_verlangen_keine_pflicht (r : Rechte) (h : r.verstaendigungVerlangt = false) : r.verstaendigung = .ja := by
  simp [Rechte.verstaendigung, h]

/-- **Satz (Rechte gewahrt heißt alle drei `ja`):** `ja` nur, wenn Unterrichtung, Vernehmung und Verständigung (soweit verlangt) `ja` sind. -/
theorem rechtePruefung_ja_iff (r : Rechte) :
    rechtePruefung r = .ja ↔ r.unterrichtet = .ja ∧ r.vernommenOhneVerzug = .ja ∧ r.verstaendigung = .ja := by
  unfold rechtePruefung
  cases r.unterrichtet <;> cases r.vernommenOhneVerzug <;> cases r.verstaendigung <;> simp [Wertung.und]

/-! ## Beispiele -/

/-- Beispiel: Festnahme am 11. Dezember 2026 um 10:00 Uhr; Übergabe nach 24 Stunden (Abs 5 hält), 24 Stunden und 1 Minute später nicht, Übergabe bei 47:59 an das Gericht (Abs 2) hält, bei 48:00 nicht. -/
example :
    let b := Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0
    anhaltungVerwaltungsuebertretung.haelt b (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 0) = true ∧
    anhaltungVerwaltungsuebertretung.haelt b (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 1) = false ∧
    uebergabeGericht.haelt b (Zeitpunkt.um ⟨2026, 12, 13⟩ 9 59) = true ∧
    uebergabeGericht.haelt b (Zeitpunkt.um ⟨2026, 12, 13⟩ 10 0) = false := by decide

/-- Beispiel: Die Frist läuft über die Monatsgrenze und das Jahresende (31. Dezember 2026, 23:00 Uhr, Übergabe am 2. Jänner 2027 um 22:59 Uhr: 47:59 Stunden). -/
example :
    uebergabeGericht.haelt (Zeitpunkt.um ⟨2026, 12, 31⟩ 23 0) (Zeitpunkt.um ⟨2027, 1, 2⟩ 22 59) = true ∧
    uebergabeGericht.haelt (Zeitpunkt.um ⟨2026, 12, 31⟩ 23 0) (Zeitpunkt.um ⟨2027, 1, 2⟩ 23 0) = false := by decide

/-- Beispiel: Z 2 lit b ohne Befehl und feststehend ohne Gefahr im Verzug: unzulässig; mit Gefahr im Verzug: ohne Befehl zulässig; Begründung offen: offen. -/
example :
    pruefeBefehl { grund := .verfahrensentziehung, gefahrImVerzug := .nein } = .fehlt ∧
    pruefeBefehl { grund := .verfahrensentziehung, gefahrImVerzug := .ja } = .ohneBefehlZulaessig ∧
    pruefeBefehl { grund := .tatverhinderung, anordnung := .richter } = .offen ∧
    pruefeBefehl { grund := .tatverhinderung, anordnung := .richter, begruendet := .ja } = .mitBefehl := by decide

/-- Beispiel: Bei Finanzstrafsachen genügt die Anordnung eines Beamten; bei anderen Strafsachen nicht. -/
example :
    pruefeBefehl { grund := .tatverhinderung, finanzstrafsache := true, anordnung := .beamter, begruendet := .ja } = .mitBefehl ∧
    pruefeBefehl { grund := .tatverhinderung, anordnung := .beamter, begruendet := .ja, gefahrImVerzug := .nein } = .fehlt := by decide

end AustrianLawLean.PersFrBVG.Festnahme
