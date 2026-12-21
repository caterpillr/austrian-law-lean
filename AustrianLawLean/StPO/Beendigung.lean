import AustrianLawLean.StPO.Diversion
import AustrianLawLean.StPO.Fristberechnung84

/-!
# Einstellung und Rechtsmittelfristen (§§ 190, 191, 284, 294, 466 StPO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Strafprozeßordnung 1975
(Gesetzesnummer 10002326): § 31 (`NOR40279849`), § 84 (`NOR40124598`), § 190 (`NOR40267188`), § 191 (`NOR40092941`),
§ 284 (`NOR40267192`), § 294 (`NOR40267194`), § 463 (`NOR40093569`), § 466 (`NOR40267205`),
§ 467 (`NOR40166309`), § 489 (`NOR40181059`).

Zitate:
* **§ 84 Abs 1 Z 3 und 5 StPO:** „der Tag, von dem ab die Frist zu laufen hat, zählt nicht,“ und
  „Samstage, Sonntage, gesetzliche Feiertage und der Karfreitag sind ohne Einfluss auf Beginn und Lauf
  einer Frist; endet eine Frist an einem solchen Tag, so gilt der nächste Werktag als letzter Tag der Frist.“
* **§ 285 Abs 1 Satz 1 StPO:** „Der Beschwerdeführer hat das Recht, binnen vier Wochen nach der Anmeldung
  der Nichtigkeitsbeschwerde, wenn ihm eine Urteilsabschrift aber erst nach der Anmeldung des Rechtsmittels
  zugestellt wurde, binnen vier Wochen nach der Zustellung eine Ausführung seiner Beschwerdegründe beim
  Gericht in zweifacher Ausfertigung zu überreichen.“ (`NOR40124606`)
* **§ 190 StPO:** „Die Staatsanwaltschaft hat von der weiteren Verfolgung einer Straftat abzusehen
  und das Ermittlungsverfahren einzustellen, soweit und sobald sich ergibt, dass die dem
  Ermittlungsverfahren zu Grunde liegende Tat nicht mit gerichtlicher Strafe bedroht ist, die
  weitere Verfolgung des Beschuldigten sonst aus rechtlichen Gründen unzulässig wäre oder kein
  tatsächlicher Grund zu dessen weiterer Verfolgung besteht.“
* **§ 191 Abs 1 StPO:** „Von der Verfolgung einer Straftat, die nur mit Geldstrafe, mit einer
  Freiheitsstrafe bedroht ist, deren Höchstmaß drei Jahre nicht übersteigt, oder mit einer solchen
  Freiheitsstrafe und Geldstrafe hat die Staatsanwaltschaft abzusehen und das Ermittlungsverfahren
  einzustellen, wenn 1. in Abwägung der Schuld, der Folgen der Tat und des Verhaltens des
  Beschuldigten nach der Tat, insbesondere im Hinblick auf eine allfällige Schadensgutmachung,
  sowie weiterer Umstände, die auf die Strafbemessung Einfluss hätten, der Störwert der Tat als
  gering anzusehen wäre und 2. eine Bestrafung oder ein Vorgehen nach dem 11. Hauptstück nicht
  geboten erscheint, um den Beschuldigten von der Begehung strafbarer Handlungen abzuhalten oder der
  Begehung strafbarer Handlungen durch andere entgegen zu wirken.“
* **§ 284 Abs 1 StPO:** „Die Nichtigkeitsbeschwerde ist binnen drei Tagen nach Verkündung des
  Urteiles beim Landesgericht anzumelden. War der Angeklagte bei der Verkündung des Urteiles nicht
  gegenwärtig (§ 234), so ist sie binnen drei Tagen anzumelden, nachdem er vom Urteile verständigt
  wurde (§ 269).“
* **§ 284 Abs 3 Satz 1 StPO:** „Die Anmeldung der Nichtigkeitsbeschwerde hat aufschiebende
  Wirkung.“
* **§ 294 Abs 1 StPO:** „Die Berufung ist innerhalb der im § 284 bezeichneten Frist beim
  Landesgericht anzumelden. Sie hat aufschiebende Wirkung, es sei denn, daß der Angeklagte selbst
  erklärt, eine Freiheitsstrafe einstweilen antreten zu wollen.“
* **§ 294 Abs 2 Satz 2 StPO:** „Der Beschwerdeführer hat das Recht, binnen vier Wochen nach der
  Anmeldung der Berufung, wenn ihm eine Urteilsabschrift aber erst nach der Anmeldung des
  Rechtsmittels zugestellt wurde, binnen vier Wochen nach der Zustellung eine Ausführung seiner
  Beschwerdegründe beim Gericht in zweifacher Ausfertigung zu überreichen.“
* **§ 466 Abs 1, 2 und 4 StPO:** „Die Berufung ist binnen drei Tagen nach Verkündung des Urteiles
  beim Bezirksgericht anzumelden. […] (2) War der Angeklagte bei der Verkündung des Urteiles nicht
  anwesend, so ist die Berufung binnen drei Tagen anzumelden, nachdem er vom Urteile verständigt
  wurde. […] (4) Die Anmeldung der Berufung hat aufschiebende Wirkung.“

* **§ 31 Abs 3 Z 1 und Abs 4 Z 1 StPO:** „Dem Landesgericht als Schöffengericht obliegt, soweit es nicht
  als Geschworenengericht zuständig ist, das Hauptverfahren wegen 1. Straftaten, die mit einer fünf
  Jahre übersteigenden Freiheitsstrafe bedroht sind“; „Dem Einzelrichter des Landesgerichts obliegt,
  soweit nicht das Landesgericht als Geschworenen- oder Schöffengericht zuständig ist, das
  Hauptverfahren wegen 1. Straftaten, die mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht
  sind“.
* **§ 463 StPO:** „Gegen Urteile der Bezirksgerichte, die gegen einen Anwesenden ergangen sind, ist nur
  das Rechtsmittel der Berufung zulässig“.
* **§ 467 Abs 1 StPO:** „Der Beschwerdeführer hat das Recht, binnen vier Wochen nach der Anmeldung der
  Berufung, wenn ihm eine Urteilsabschrift aber erst nach der Anmeldung des Rechtsmittels zugestellt
  wurde, binnen vier Wochen nach der Zustellung eine Ausführung der Gründe seiner Berufung“.
* **§ 489 Abs 1 StPO:** „Gegen die vom Landesgericht als Einzelrichter ausgesprochenen Urteile kann
  außer dem Einspruch gemäß § 427 Abs. 3 nur das Rechtsmittel der Berufung wegen der in § 281 Abs. 1
  Z 1a bis 5 und 6 bis 11 und § 468 Abs. 1 Z 1 und 2 aufgezählten Nichtigkeitsgründe oder gegen die im
  § 464 Z 2 und 3 genannten Aussprüche ergriffen werden. Für das Verfahren gelten die §§ 281, 282
  Abs. 2, 285 Abs. 2 bis Abs. 5, 465 bis 467, 469 bis 476 und 479 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "StPO §191"` und `"StPO §284"`, je `--gericht Justiz`.
* **OGH RS0124922** (Normen StPO § 8, § 191 Abs 1): »§ 191 StPO normiert ein amtswegig
  wahrzunehmendes, auf verfahrensökonomischen Überlegungen beruhendes prozessuales
  Verfolgungshindernis«. Das Modell führt die Einstellung nach § 191 als eigenen Ausgang
  (`einstellung191`); die weiteren Aussagen des Rechtssatzes (Feststellungen zur Tatbegehung sind
  tunlichst zu vermeiden) sind nicht modelliert.
* **OGH RS0099992** (Normen StPO § 284 Abs 1, § 285a Z 1): Hat der Angeklagte »nach Urteilsverkündung lediglich das Rechtsmittel der Berufung angemeldet«, liegt darin kein Verzicht auf weitere Rechtsmittel; unterlässt er aber »die fristgerechte Anmeldung auch der
  Nichtigkeitsbeschwerde«, ist eine dennoch ausgeführte Nichtigkeitsbeschwerde zurückzuweisen. Das
  Modell prüft nur die Fristen je Rechtsmittel getrennt (`anmeldungRechtzeitig`).

## Befunde

* **Einstellung geht der Diversion vor (`einstellung_vor_diversion`, `diversion_nur_ohne_einstellung`,
  `einstellung192_vor_diversion`):** Greift ein Grund des § 190, die Geringfügigkeit des § 191 oder
  meldet der Aufrufer über `Diversion.Fall.einstellungKommtInBetracht` eine Einstellung nach § 192
  (Voraussetzungen nicht modelliert), gibt es keine Diversion.
* **Die Geringfügigkeit endet bei drei Jahren (`geringfuegig_nie_ueber_3_jahren`):** Bei mehr als
  36 Monaten Höchstmaß gibt es nie eine Einstellung nach § 191, auch bei geringem Störwert. Bei
  genau 36 Monaten noch.
* **Drei Tage, gleich bei Berufung an jedem Gericht (`berufung_frist_gleich`):**
  Die Berufung ist am Kollegialgericht (§ 294 Abs 1 verweist auf § 284), am Einzelrichter (§ 489 Abs 1
  verweist sinngemäß auf §§ 465 bis 467) und am Bezirksgericht (§ 466 Abs 1) binnen drei Tagen
  anzumelden.
* **Keine Nichtigkeitsbeschwerde gegen Urteile des Einzelrichters und des Bezirksgerichts
  (`nichtigkeitsbeschwerde_nur_kollegialgericht`):** Gegen Urteile des Bezirksgerichts ist „nur das
  Rechtsmittel der Berufung zulässig“ (§ 463, bei Anwesenheit des Angeklagten), gegen Urteile des
  Landesgerichts als Einzelrichter nur die Berufung, auch wegen Nichtigkeitsgründen (§ 489 Abs 1).
  Das Modell antwortet dort mit `none`: Das Rechtsmittel ist unzulässig, nicht „ungeregelt“. Welcher
  Spruchkörper am Landesgericht entscheidet, folgt aus der Strafdrohung (`spruchkoerperLandesgericht`,
  § 31 Abs 3, 4).
* **Die Ausführungsfrist wartet auf die Urteilsabschrift (`ausfuehrungsfrist_mindestens_28_tage`):**
  Vier Wochen ab Anmeldung, bei späterer Zustellung der Urteilsabschrift ab dieser; fällt das Ende auf
  einen Samstag, Sonntag, Feiertag oder Karfreitag, endet die Frist am nächsten Werktag (§ 84 Abs 1 Z 5).
* **Anmelde- und Ausführungsfrist rechnet der Baustein der StPO (`beispiele_rechtsmittel`):** Beide
  laufen über `Fristberechnung84` (§ 84 Abs 1 Z 3 und 5), mit dem Kalender als Eingabe. Ein Urteil am
  Donnerstag, dem 10. Dezember 2026, kann noch am Montag, dem 14. Dezember, angefochten werden.

**Annahmen:** (1) Tage sind Kalendertage; der Kalender (Feiertage) ist Eingabe. `anmeldungTag` ist der
maßgebliche Tag (bei der Post die Aufgabe, § 84 Abs 1 Z 2, `Fristberechnung84.massgeblicherTag`).
(2) Vier Wochen sind sieben Tage je Woche ab dem Tag nach dem Beginn (Lesart von
`Fristberechnung84.wochenfristEnde`). (3) Wann kein
tatsächlicher Grund zur Verfolgung besteht, ob der Störwert gering ist und ob eine Bestrafung
geboten ist, sind Parameter. (4) Der Spruchkörper am Landesgericht folgt allein aus dem Höchstmaß der
Strafdrohung (§ 31 Abs 3 Z 1, Abs 4 Z 1); die Zuständigkeiten nach Deliktskatalog (§ 31 Abs 2, Abs 3
Z 2 bis 7, Abs 4 Z 2, 3) und die Zuständigkeit des Bezirksgerichts (§ 30) rechnet
`SachlicheZustaendigkeit.zustaendigkeit`, nicht dieses Modul.

## Nicht in diesem Modul

* Die Verständigung von der Einstellung und die Fortführung (§§ 193 bis 195; siehe
  `EinstellungFortfuehrung` und `AntragFortfuehrung`), die Einstellung durch das Gericht (§ 191 Abs 2),
  die Voraussetzungen des § 192 und das Absehen nach § 35c StAG.
* Die Nichtigkeitsbeschwerde im Einzelnen (Gründe, Ausführung nach § 285 samt Verlängerung; siehe
  `AusfuehrungNichtigkeitsbeschwerde` und `Nichtigkeitsgruende`), die Entlassung eines Freigesprochenen
  aus der Haft (§ 284 Abs 3 Satz 2, § 466 Abs 5), der vorzeitige Strafantritt (§ 466 Abs 6) und der
  Verzicht auf Rechtsmittel.
* Die Berufung im Einzelnen (siehe `BerufungBezirksgericht` und `BerufungOberlandesgericht`),
  Rechtsmittel gegen Beschlüsse (`Beschluesse`) und gegen Strafverfügungen (`Mandatsverfahren`), Urteile
  gegen einen abwesenden Angeklagten vor dem Bezirksgericht (§ 463 gilt nur bei Anwesenheit),
  Einspruch nach § 427 Abs 3 (`VerfahrenGegenAbwesende`), Jugendstrafsachen.
* Der vorzeitige Strafantritt (§ 466 Abs 6) dürfte beim Einzelrichter nach § 489 Abs 1 sinngemäß
  gelten; für ihn ist wie beim Bezirksgericht nur die aufschiebende Wirkung nach § 466 Abs 4
  modelliert.

## Mutationstest

Nach der Umstellung auf § 84 (21. Dezember 2026, `tools/mutiere.py`, `-j 2`, nur die geänderten
Definitionen `anmeldungRechtzeitig` und `ausfuehrungsfristEnde`): 6 Mutanten, 5 gültig, 5 getötet, 0
überlebt, 1 ungültig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 84, 190, 191, 284, 294, 463, 466, 467, 489 StPO, OGH RS0124922, RS0099992 | `diversion_nur_ohne_einstellung`, `einstellung192_vor_diversion`, `geringfuegig_nie_ueber_3_jahren`, `berufung_frist_gleich`, `nichtigkeitsbeschwerde_nur_kollegialgericht`, `ausfuehrungsfrist_mindestens_28_tage`

namespace AustrianLawLean.StPO.Beendigung

open StGB.AllgemeinerTeil Diversion
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StPO.Fristberechnung84 (tagesfristRechtzeitig wochenfristEnde fristende_nie_frueher)

/-! ## §§ 190, 191: Einstellung -/

/-- § 190 StPO: die drei Einstellungsgründe. -/
structure Einstellungsgruende where
  /-- Die Tat ist nicht mit gerichtlicher Strafe bedroht. -/
  nichtMitGerichtlicherStrafeBedroht : Bool := false
  /-- Die weitere Verfolgung wäre sonst aus rechtlichen Gründen unzulässig. -/
  rechtlichUnzulaessig : Bool := false
  /-- Es besteht kein tatsächlicher Grund zur weiteren Verfolgung. -/
  keinTatsaechlicherGrund : Bool := false
  deriving DecidableEq, Repr

/-- § 190 StPO: Liegt einer der Gründe vor, ist das Ermittlungsverfahren einzustellen. -/
def einstellungGeboten (g : Einstellungsgruende) : Bool :=
  g.nichtMitGerichtlicherStrafeBedroht || g.rechtlichUnzulaessig || g.keinTatsaechlicherGrund

/-- § 191 Abs 1 StPO: Einstellung wegen Geringfügigkeit. Die Straftat muss nur mit Geldstrafe oder mit
    Freiheitsstrafe bis höchstens drei Jahre (allein oder mit Geldstrafe) bedroht sein; dazu Z 1
    (Störwert gering) und Z 2 (Bestrafung oder Diversion nicht geboten; Wertungen, Parameter). -/
def geringfuegig (drohung : Strafdrohung) (stoerwertGering bestrafungOderDiversionGeboten : Bool) : Bool :=
  decide (drohung ≠ .straflos) && !hoechstmassUeber drohung 36 && stoerwertGering &&
    !bestrafungOderDiversionGeboten

/-- Ausgang des Ermittlungsverfahrens in der Reihenfolge §§ 190, 191, 198. -/
inductive Ausgang where
  /-- Einstellung nach § 190. -/
  | einstellung190
  /-- Einstellung wegen Geringfügigkeit nach § 191. -/
  | einstellung191
  /-- Einstellung nach § 192 oder aus einem anderen vom Aufrufer gemeldeten Grund
      (`Diversion.Fall.einstellungKommtInBetracht`); die Voraussetzungen sind nicht modelliert. -/
  | einstellung192
  /-- Rücktritt von der Verfolgung (Diversion) nach §§ 198 ff. -/
  | diversion
  /-- Keine Einstellung und keine Diversion: Das Verfahren geht weiter (die Anklage rechnet `AnklageErhebung`). -/
  | weiterVerfolgung
  deriving DecidableEq, Repr

/-- Die Reihenfolge der Beendigungsarten: erst § 190, dann § 191, dann die Diversion nach § 198 (die
    voraussetzt, dass „eine Einstellung des Verfahrens nach den §§ 190 bis 192 nicht in Betracht
    kommt“). Meldet der Aufrufer in `d.einstellungKommtInBetracht` eine Einstellung nach § 192, wird sie
    nicht verworfen, sondern als `einstellung192` ausgegeben. Die Diversionsprüfung läuft über
    `Diversion.ergebnis`. -/
def ausgang (g : Einstellungsgruende) (stoerwertGering bestrafungOderDiversionGeboten : Bool)
    (d : Diversion.Fall) : Ausgang :=
  if einstellungGeboten g then .einstellung190
  else if geringfuegig d.drohung stoerwertGering bestrafungOderDiversionGeboten then .einstellung191
  else if d.einstellungKommtInBetracht then .einstellung192
  else if Diversion.ergebnis d = .diversionGeboten then .diversion
  else .weiterVerfolgung

/-- Befund (§§ 190, 198): Ein Einstellungsgrund des § 190 geht jeder anderen Beendigung vor. -/
theorem einstellung_vor_diversion (g : Einstellungsgruende) (s b : Bool) (d : Diversion.Fall)
    (h : einstellungGeboten g = true) : ausgang g s b d = .einstellung190 := by
  simp [ausgang, h]

/-- Befund (§ 198 Abs 1): Eine Diversion gibt es nur, wenn weder § 190 noch § 191 noch eine vom
    Aufrufer gemeldete Einstellung (§ 192) greift. -/
theorem diversion_nur_ohne_einstellung (g : Einstellungsgruende) (s b : Bool) (d : Diversion.Fall)
    (h : ausgang g s b d = .diversion) :
    einstellungGeboten g = false ∧ geringfuegig d.drohung s b = false ∧
      d.einstellungKommtInBetracht = false := by
  unfold ausgang at h
  cases hg : einstellungGeboten g <;> cases hq : geringfuegig d.drohung s b <;>
    cases he : d.einstellungKommtInBetracht <;> simp_all

/-- Befund (§ 198 Abs 1, § 192): Eine vom Aufrufer gemeldete Einstellung wird nicht stillschweigend
    verworfen; ohne Grund des § 190 und ohne Geringfügigkeit ist sie der Ausgang. -/
theorem einstellung192_vor_diversion (g : Einstellungsgruende) (s b : Bool) (d : Diversion.Fall)
    (hg : einstellungGeboten g = false) (hq : geringfuegig d.drohung s b = false)
    (h : d.einstellungKommtInBetracht = true) : ausgang g s b d = .einstellung192 := by
  simp [ausgang, hg, hq, h]

/-- Befund (§ 191 Abs 1): Bei mehr als drei Jahren Höchstmaß gibt es nie eine Einstellung wegen
    Geringfügigkeit. -/
theorem geringfuegig_nie_ueber_3_jahren (d : Strafdrohung) (s b : Bool)
    (h : hoechstmassUeber d 36 = true) : geringfuegig d s b = false := by
  simp [geringfuegig, h]

/-- Nicht-Leerheit: Alle fünf Ausgänge kommen vor. Ein Ladendiebstahl (bis 6 Monate) mit geringem
    Störwert wird eingestellt; ohne geringen Störwert, aber ohne schwere Schuld, folgt die Diversion
    (ebenso bei 37 Monaten Höchstmaß, wo § 191 nicht mehr gilt, § 198 aber noch); bei schwerer Schuld
    oder über fünf Jahren geht das Verfahren weiter. -/
theorem beispiele_ausgang :
    ausgang { rechtlichUnzulaessig := true } false false { drohung := .freiheitsstrafeMonate 0 6 }
      = .einstellung190 ∧
    ausgang {} true false { drohung := .freiheitsstrafeMonate 0 6 } = .einstellung191 ∧
    ausgang {} false false { drohung := .freiheitsstrafeMonate 0 6 } = .diversion ∧
    ausgang {} true true { drohung := .freiheitsstrafeMonate 0 6 } = .diversion ∧
    ausgang {} false false { drohung := .freiheitsstrafeMonate 0 6, schwereSchuld := true }
      = .weiterVerfolgung ∧
    ausgang {} true false { drohung := .freiheitsstrafeMonate 0 37 } = .diversion ∧
    ausgang {} true false { drohung := .freiheitsstrafeMonate 0 61 } = .weiterVerfolgung ∧
    ausgang {} true false { drohung := .freiheitsstrafeMonate 0 36 } = .einstellung191 ∧
    ausgang {} true false { drohung := .nurGeldstrafe } = .einstellung191 ∧
    ausgang {} true false { drohung := .lebenslang } = .weiterVerfolgung ∧
    ausgang {} false false { drohung := .freiheitsstrafeMonate 0 6, einstellungKommtInBetracht := true }
      = .einstellung192 ∧
    Diversion.ergebnis { drohung := .freiheitsstrafeMonate 0 6, einstellungKommtInBetracht := true }
      = .einstellungVorrang := by
  decide

/-! ## §§ 284, 294, 466: Rechtsmittelfristen -/

/-- Das Gericht (der Spruchkörper), das das Urteil verkündet hat. -/
inductive Gericht where
  /-- Landesgericht als Einzelrichter (§ 31 Abs 4 StPO): Rechtsmittel nach § 489. -/
  | landesgerichtEinzelrichter
  /-- Landesgericht als Schöffen- oder Geschworenengericht (§ 31 Abs 2, 3 StPO): Rechtsmittel nach
      §§ 284, 294. -/
  | landesgerichtKollegial
  /-- Bezirksgericht: Rechtsmittel nach §§ 463, 466 (Urteil gegen einen Anwesenden). -/
  | bezirksgericht
  deriving DecidableEq, Repr

/-- § 31 Abs 3 Z 1 und Abs 4 Z 1 StPO: Welcher Spruchkörper des Landesgerichts entscheidet allein
    nach der Strafdrohung? Über fünf Jahre Höchstmaß: Schöffengericht (oder Geschworenengericht,
    beides hier `landesgerichtKollegial`); über ein Jahr bis fünf Jahre: Einzelrichter. `none`: bis zu
    einem Jahr Höchstmaß ist die Zuständigkeit allein nach der Strafdrohung nicht zu bestimmen
    (Bezirksgericht, § 30, oder Einzelrichter nach § 31 Abs 4 Z 2, 3; nicht modelliert). Die
    Zuständigkeiten nach Deliktskatalog (§ 31 Abs 2, Abs 3 Z 2 bis 7) bleiben außer Betracht. -/
def spruchkoerperLandesgericht (d : Strafdrohung) : Option Gericht :=
  if hoechstmassUeber d 60 then some .landesgerichtKollegial
  else if hoechstmassUeber d 12 then some .landesgerichtEinzelrichter
  else none

/-- Das Rechtsmittel gegen das Urteil. -/
inductive Rechtsmittel where
  | nichtigkeitsbeschwerde
  | berufung
  deriving DecidableEq, Repr

/-- Frist zur Anmeldung in Tagen: § 284 Abs 1 (Nichtigkeitsbeschwerde, Kollegialgericht), § 294 Abs 1
    (Berufung, Kollegialgericht, „innerhalb der im § 284 bezeichneten Frist“), § 489 Abs 1 mit § 466
    Abs 1 sinngemäß (Berufung gegen das Urteil des Einzelrichters), § 466 Abs 1 (Berufung,
    Bezirksgericht). `none`: Das Rechtsmittel ist gegen Urteile dieses Gerichts **nicht zulässig**
    (Nichtigkeitsbeschwerde gegen Urteile des Einzelrichters, § 489 Abs 1, und des Bezirksgerichts,
    § 463): nicht „ungeregelt“, sondern ausgeschlossen. -/
def anmeldefristTage : Gericht → Rechtsmittel → Option Nat
  | .landesgerichtKollegial, _ => some 3
  | .landesgerichtEinzelrichter, .berufung => some 3
  | .landesgerichtEinzelrichter, .nichtigkeitsbeschwerde => none
  | .bezirksgericht, .berufung => some 3
  | .bezirksgericht, .nichtigkeitsbeschwerde => none

/-- § 284 Abs 1 Satz 2, § 466 Abs 2: Beginn der Frist (als Tageszahl): die Verkündung des Urteils,
    wenn der Angeklagte dabei anwesend war, sonst die Verständigung vom Urteil. -/
def fristbeginn (anwesend : Bool) (verkuendungTag verstaendigungTag : Nat) : Nat :=
  if anwesend then verkuendungTag else verstaendigungTag

/-- Wurde das Rechtsmittel am maßgeblichen Tag `anmeldungTag` angemeldet, ist das rechtzeitig? Die
    Frist läuft nach § 84 Abs 1 Z 3 und 5 (`Fristberechnung84.tagesfristRechtzeitig`): Der Beginn zählt
    nicht, ein Ende am Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den nächsten Werktag. `none`:
    Das Rechtsmittel ist gegen Urteile dieses Gerichts unzulässig (siehe `anmeldefristTage`). -/
def anmeldungRechtzeitig (k : Fristkalender) (g : Gericht) (r : Rechtsmittel) (anwesend : Bool)
    (verkuendungTag verstaendigungTag anmeldungTag : Tag) : Option Bool :=
  (anmeldefristTage g r).map fun f =>
    tagesfristRechtzeitig k (fristbeginn anwesend verkuendungTag verstaendigungTag) f anmeldungTag

/-- § 294 Abs 2 Satz 2 (Kollegialgericht), § 467 Abs 1 (Bezirksgericht und, nach § 489 Abs 1
    sinngemäß, Einzelrichter): Ende der Frist zur Ausführung der Berufung: „binnen vier Wochen“ nach der
    Anmeldung, bei späterer Zustellung der Urteilsabschrift nach dieser; gerechnet nach § 84 Abs 1 Z 3
    und 5 (`Fristberechnung84.wochenfristEnde`). -/
def ausfuehrungsfristEnde (k : Fristkalender) (anmeldungTag : Tag) (zustellungAbschriftTag : Option Tag) : Tag :=
  wochenfristEnde k
    (match zustellungAbschriftTag with
      | some z => if anmeldungTag < z then z else anmeldungTag
      | none => anmeldungTag) 4

/-- Aufschiebende Wirkung der Anmeldung: § 284 Abs 3 (Nichtigkeitsbeschwerde, immer), § 294 Abs 1
    (Berufung am Kollegialgericht, außer der Angeklagte erklärt, die Freiheitsstrafe einstweilen
    antreten zu wollen), § 466 Abs 4 (Berufung am Bezirksgericht, immer, und nach § 489 Abs 1
    sinngemäß am Einzelrichter). `none`: Das Rechtsmittel ist gegen Urteile dieses Gerichts
    unzulässig. -/
def aufschiebend (g : Gericht) (r : Rechtsmittel) (angeklagterWillStrafeAntreten : Bool) : Option Bool :=
  match g, r with
  | .landesgerichtKollegial, .nichtigkeitsbeschwerde => some true
  | .landesgerichtKollegial, .berufung => some !angeklagterWillStrafeAntreten
  | .landesgerichtEinzelrichter, .berufung => some true
  | .landesgerichtEinzelrichter, .nichtigkeitsbeschwerde => none
  | .bezirksgericht, .berufung => some true
  | .bezirksgericht, .nichtigkeitsbeschwerde => none

/-- Befund (§ 294 Abs 1, § 489 Abs 1, § 466 Abs 1): Die Anmeldefrist der Berufung ist an jedem Gericht
    gleich. -/
theorem berufung_frist_gleich :
    anmeldefristTage .landesgerichtKollegial .berufung =
      anmeldefristTage .landesgerichtEinzelrichter .berufung ∧
    anmeldefristTage .landesgerichtKollegial .berufung = anmeldefristTage .bezirksgericht .berufung := by
  decide

/-- Befund (§ 463, § 489 Abs 1): Gegen Urteile des Einzelrichters und des Bezirksgerichts gibt es
    keine Nichtigkeitsbeschwerde; das Modell sagt weder „rechtzeitig“ noch „verspätet“, sondern
    „Rechtsmittel unzulässig“ (`none`). -/
theorem nichtigkeitsbeschwerde_nur_kollegialgericht (k : Fristkalender) (g : Gericht) (a v n : Nat) (b : Bool)
    (h : g ≠ .landesgerichtKollegial) :
    anmeldungRechtzeitig k g .nichtigkeitsbeschwerde b a v n = none ∧
    aufschiebend g .nichtigkeitsbeschwerde b = none := by
  cases g <;> simp_all [anmeldungRechtzeitig, anmeldefristTage, aufschiebend]

/-- Befund (§ 294 Abs 2, § 84 Abs 1 Z 5): Zwischen Anmeldung und Ende der Ausführungsfrist liegen nie
    weniger als 28 Tage. -/
theorem ausfuehrungsfrist_mindestens_28_tage (k : Fristkalender) (a : Tag) (z : Option Tag) :
    a + 28 ≤ ausfuehrungsfristEnde k a z := by
  unfold ausfuehrungsfristEnde wochenfristEnde
  refine Nat.le_trans ?_ (fristende_nie_frueher k _ _)
  cases z with
  | none => exact Nat.le_refl _
  | some z =>
    have h : a ≤ (if a < z then z else a) := by
      split
      next hz => exact Nat.le_of_lt hz
      next => exact Nat.le_refl _
    exact Nat.add_le_add_right h 28

/-- Befund (§ 284 Abs 1 Satz 2, § 84 Abs 1 Z 5): War der Angeklagte bei der Verkündung abwesend, läuft
    die Frist ab der Verständigung. Verständigung am Donnerstag, dem 10. Dezember 2026: der dritte Tag ist
    Sonntag, die Frist endet am Montag, dem 14. Dezember; am Dienstag ist sie abgelaufen. Verständigung am
    Montag, dem 14. Dezember: Ende am Donnerstag, dem 17. Dezember (ohne Verschiebung). -/
theorem abwesend_frist_ab_verstaendigung :
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtKollegial .berufung false
      (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 14) = some true ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtKollegial .berufung false
      (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 15) = some false ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtKollegial .berufung false
      (tagNr 2026 12 1) (tagNr 2026 12 14) (tagNr 2026 12 17) = some true ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtKollegial .berufung false
      (tagNr 2026 12 1) (tagNr 2026 12 14) (tagNr 2026 12 18) = some false := by
  decide +kernel

/-- Nicht-Leerheit zum Spruchkörper (§ 31 Abs 3 Z 1, Abs 4 Z 1): Ein Jahr Höchstmaß ist nicht mehr
    bestimmbar, 13 Monate Einzelrichter, fünf Jahre Einzelrichter, 61 Monate Schöffengericht,
    lebenslang Kollegialgericht. -/
theorem beispiele_spruchkoerper :
    spruchkoerperLandesgericht (.freiheitsstrafeMonate 0 12) = none ∧
    spruchkoerperLandesgericht (.freiheitsstrafeMonate 0 13) = some .landesgerichtEinzelrichter ∧
    spruchkoerperLandesgericht (.freiheitsstrafeMonate 0 60) = some .landesgerichtEinzelrichter ∧
    spruchkoerperLandesgericht (.freiheitsstrafeMonate 0 61) = some .landesgerichtKollegial ∧
    spruchkoerperLandesgericht .lebenslang = some .landesgerichtKollegial ∧
    spruchkoerperLandesgericht .nurGeldstrafe = none := by
  decide

/-- Nicht-Leerheit: Beispiele für jede Entscheidung, anwesender Angeklagter. Urteil am Dienstag, dem
    1. Dezember 2026: bis Freitag, den 4. Dezember, rechtzeitig. Urteil am Donnerstag, dem 10. Dezember: der
    dritte Tag ist Sonntag, noch Montag, der 14., ist rechtzeitig. Ausführung: ab Anmeldung 1. Dezember bis
    29. Dezember; bei Zustellung der Abschrift am 3. Dezember bis 31. Dezember; ab Anmeldung 4. Dezember 2026
    fällt das Ende auf den Feiertag 1. Jänner 2027 und rückt auf Montag, den 4. Jänner. -/
theorem beispiele_rechtsmittel :
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtKollegial .nichtigkeitsbeschwerde true (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 4) = some true ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtKollegial .nichtigkeitsbeschwerde true (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 5) = some false ∧
    anmeldungRechtzeitig (argKalender .offen) .bezirksgericht .berufung true (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 4) = some true ∧
    anmeldungRechtzeitig (argKalender .offen) .bezirksgericht .berufung true (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 5) = some false ∧
    anmeldungRechtzeitig (argKalender .offen) .bezirksgericht .berufung true (tagNr 2026 12 10) (tagNr 2026 12 10) (tagNr 2026 12 14) = some true ∧
    anmeldungRechtzeitig (argKalender .offen) .bezirksgericht .berufung true (tagNr 2026 12 10) (tagNr 2026 12 10) (tagNr 2026 12 15) = some false ∧
    ausfuehrungsfristEnde (argKalender .offen) (tagNr 2026 12 1) none = tagNr 2026 12 29 ∧
    ausfuehrungsfristEnde (argKalender .offen) (tagNr 2026 12 1) (some (tagNr 2026 12 3)) = tagNr 2026 12 31 ∧
    ausfuehrungsfristEnde (argKalender .offen) (tagNr 2026 12 3) (some (tagNr 2026 12 1)) = tagNr 2026 12 31 ∧
    ausfuehrungsfristEnde (argKalender .offen) (tagNr 2026 12 4) none = tagNr 2027 1 4 ∧
    aufschiebend .landesgerichtKollegial .nichtigkeitsbeschwerde false = some true ∧
    aufschiebend .landesgerichtKollegial .berufung false = some true ∧
    aufschiebend .landesgerichtKollegial .berufung true = some false ∧
    aufschiebend .bezirksgericht .berufung true = some true ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtEinzelrichter .berufung true (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 4) = some true ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtEinzelrichter .berufung true (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 5) = some false ∧
    anmeldungRechtzeitig (argKalender .offen) .landesgerichtEinzelrichter .nichtigkeitsbeschwerde true (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 4) = none ∧
    anmeldungRechtzeitig (argKalender .offen) .bezirksgericht .nichtigkeitsbeschwerde true (tagNr 2026 12 1) (tagNr 2026 12 1) (tagNr 2026 12 4) = none ∧
    aufschiebend .landesgerichtEinzelrichter .berufung true = some true := by
  decide +kernel

end AustrianLawLean.StPO.Beendigung
