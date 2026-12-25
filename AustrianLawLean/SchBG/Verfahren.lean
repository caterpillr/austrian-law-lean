import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Schülerbeihilfe: Zuständigkeit, Antrag und Entscheidung (§§ 13 bis 16 SchBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Schülerbeihilfengesetz 1983, BGBl. Nr. 455/1983
(Gesetzesnummer `10009531`), Art. II § 13 (`NOR40202733`), § 14 (`NOR40153551`), § 15 (`NOR40202737`),
§ 16 (`NOR40153554`). Historisch zum Vergleich: § 13 (`NOR40087596`, `NOR40019356`), § 14 (`NOR12128498`),
§ 16 (`NOR40136208`).

Zitate:
* **§ 14 Abs 2 SchBG:** „Sofern der Schüler minderjährig ist, sind die Anträge von den Erziehungsberechtigten
  einzubringen.“
* **§ 14 Abs 4 SchBG:** „Unvollständige Anträge sind zur Ergänzung zurückzustellen; bis zum Ablauf des
  Unterrichtsjahres nicht ergänzte Anträge gelten als zurückgezogen.“
* **§ 14 Abs 5 Satz 2 SchBG:** „Sofern das elterliche Einkommen maßgebend ist und der Antrag nicht von einem
  Elternteil (Wahlelternteil) gestellt wird, sind die Angaben der Familien- und Einkommensverhältnisse von einem
  Elternteil (Wahlelternteil) zu unterfertigen.“
* **§ 15 Abs 8 SchBG:** „Zum Zweck der Gewährung von Schülerbeihilfen verarbeitete Daten sind spätestens mit
  Ablauf des 31. Juli des der letzten Antragstellung siebentfolgenden Kalenderjahres zu löschen.“
* **§ 16 Abs 1 Satz 1 SchBG:** „Die Beihilfen gemäß §§ 9 und 11 sind jeweils für ein Schuljahr, an in Semester
  gegliederten Sonderformen für ein Halbjahr, zu gewähren.“
* **§ 16 Abs 5 SchBG:** „Wird der Bezug einer Beihilfe erschlichen, so ist der Bescheid, mit dem sie zuerkannt
  wird, nichtig.“
* **§ 16 Abs 7 SchBG:** „Das Verwaltungsgericht hat über Beschwerden in Schülerbeihilfenangelegenheiten ab
  Beschwerdevorlage binnen drei Monaten zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH 6. 5. 1996, 95/10/0195** (ECLI:AT:VWGH:1996:1995100195.X01): Zu § 14 Abs 2 ist für die Antragstellung
  nicht zu prüfen, ob sich aus dem bürgerlichen Recht eine beschränkte Handlungsfähigkeit mündiger Minderjähriger
  ergibt.
* **VwGH 6. 5. 1996, 95/10/0195** (ECLI:AT:VWGH:1996:1995100195.X02 und X03): § 14 Abs 2 gilt für
  verfahrenseinleitende Schriftsätze im weiten Sinn, damals auch die Berufung. Fehlt die Fertigung durch den
  gesetzlichen Vertreter, ist das ein Formgebrechen nach § 13 Abs 3 AVG; die Behörde hat einen Mängelbehebungsauftrag zu
  erteilen. Die Berufung in Schülerbeihilfensachen gibt es nicht mehr; die Übertragung auf den Antrag ist eine
  **Anwendung** (`antragsform`).
* **VwGH 25. 1. 1993, 92/10/0386** (ECLI:AT:VWGH:1993:1992100386.X01) zu § 16 Abs 2 und § 57 AVG: gegen den
  Mandatsbescheid gibt es nur die Vorstellung, nicht wahlweise die Berufung. Nicht als Funktion modelliert.
* Abfragen vom 25. 12. 2026 (`"SchBeihG 1983 §N"`, Rechtssätze): VwGH § 14 drei Treffer, § 16 einer, § 15 keiner;
  BVwG § 14 keiner.

## Befunde

* **Der unvollständige Antrag gilt erst mit dem Ablauf des Unterrichtsjahres als zurückgezogen
  (`ergaenzt_am_letzten_tag`):** Ergänzt am letzten Tag des Unterrichtsjahres bleibt der Antrag anhängig. Fällt
  dieser Tag auf einen Samstag oder Sonntag, sagt das Modell für den folgenden Werktag `offen`: Ob § 33 Abs 2 AVG
  auf diese Frist wirkt, ist eine **Lesart**.
* **Für medizinische Assistenzberufe ist der Landeshauptmann zuständig, für alle übrigen Schulen außerhalb
  der Ziffern 1 bis 3 die Bildungsdirektion (`bildungsdirektion_nur_uebrige`).**

## Geltungsbeginn

§ 26 Abs 19 Z 2: § 13 Z 1 und 4 traten mit 1. Jänner 2019 in Kraft (Bildungsreformgesetz 2017); davor hießen die
Behörden anders (Landesschulrat; bis Ende 2013 mit zweiter Instanz beim Bundesminister), `zustaendig` gibt dafür `none`.
§ 15 Abs 6 bis 8 treten nach § 26 Abs 20 Z 2 mit 25. Mai 2018 in Kraft (`loeschungSpaetestens` gibt davor `none`).
§ 16 Abs 7 gilt seit 1. Jänner 2014 (§ 26 Abs 16); `entscheidungsfristEnde` gibt für beide Fristen davor `none`, obwohl Abs 6 schon früher galt. § 14 Abs 4 gilt in dieser Fassung seit BGBl. I Nr. 54/1999
(§ 26 Abs 6 Z 1); `antragsstand` gibt für Unterrichtsjahre, die vor dem 1. September 1999 begannen, `none`.

## Nicht modelliert

* § 14 Abs 1 (jederzeit einbringbar; die Fahrtkostenbeihilfe ohne eigenen Antrag steht in `SchBG/Anspruch.lean`), Abs 3
  (Ort der Einbringung, Nachweise), Abs 5 Satz 1 (Formblätter), Abs 6 (elektronisches Verfahren samt Verordnung).
* § 15 Abs 1 bis 4 (Mitwirkungs- und Auskunftspflichten; die Vierwochenfrist des Abs 2 nennt keinen Beginn), Abs 6 und 7
  (Datenverarbeitung und Übermittlung; Anlage).
* § 14 Abs 4: ob der Postlauf einer Ergänzung zählt (§ 33 Abs 3 AVG); `ergaenzt` ist der maßgebliche Tag.
* § 16 Abs 1 (Zeitraum: Schuljahr, an Semester-Sonderformen Halbjahr) ohne eigene Funktion; Abs 5 (Nichtigkeit bei
  Erschleichung) ist eine Rechtsfolge der Wertung selbst, ohne eigene Rechnung.
* § 16 Abs 2 (Mandatsbescheid), Abs 3 (Berichtigung bei Datenfehlern), Abs 8 (Schriftverkehr).

* @nicht-modelliert 10009531/art2p14/abs1: Jederzeit einbringbar; die Fahrtkostenbeihilfe ohne eigenen Antrag steht in `SchBG/Anspruch.lean`.
* @nicht-modelliert 10009531/art2p14/abs5/satz1: Formblätter, Ordnungsvorschrift ohne genannte Rechtsfolge.
* @nicht-modelliert 10009531/art2p14/abs3: Ort der Einbringung und Nachweise, ohne eigene Rechtsfolge im Modell.
* @nicht-modelliert 10009531/art2p14/abs6: Elektronisches Verfahren, Einführung durch Verordnung.
* @nicht-modelliert 10009531/art2p15/abs1: Mitwirkungs- und Auskunftspflichten ohne eigene Rechnung.
* @nicht-modelliert 10009531/art2p15/abs2: Vierwochenfrist, für die der Text keinen Beginn nennt.
* @nicht-modelliert 10009531/art2p15/abs3: Zwangsstrafen ohne Betrag.
* @nicht-modelliert 10009531/art2p15/abs6: Befugnis zur Datenverarbeitung nach der Anlage.
* @nicht-modelliert 10009531/art2p15/abs7: Übermittlung von Daten durch Einrichtungen nach der Anlage.
* @nicht-modelliert 10009531/art2p16/abs1: Gewährungszeitraum (Schuljahr, Halbjahr); er geht als Monatszahl in `SchBG/Aenderung.lean` ein.
* @nicht-modelliert 10009531/art2p16/abs2: Zulässigkeit des Mandatsbescheids nach § 57 AVG ohne eigene Rechnung.
* @nicht-modelliert 10009531/art2p16/abs3: Berichtigung von Amts wegen, Ermessen.
* @nicht-modelliert 10009531/art2p16/abs5: Nichtigkeit folgt allein aus der Wertung der Erschleichung, ohne eigene Rechnung.
* @nicht-modelliert 10009531/art2p16/abs8: Schriftverkehr, Ordnungsvorschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 bis 16 SchBG, VwGH 95/10/0195 | `bildungsdirektion_nur_uebrige`, `ergaenzt_am_letzten_tag`, `loeschung_siebtes_jahr`

namespace AustrianLawLean.SchBG.Verfahren

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ## Zuständigkeit (§ 13) -/

/-- Die Schularten, die § 13 unterscheidet. -/
inductive Schulart where
  /-- Zentrallehranstalt (§ 13 Z 1). -/
  | zentrallehranstalt
  /-- land- und forstwirtschaftliche Bundesschule (Z 1). -/
  | lfwBundesschule
  /-- höhere land- und forstwirtschaftliche Privatschule (Z 1). -/
  | hoehereLfwPrivatschule
  /-- Forstfachschule (Z 1). -/
  | forstfachschule
  /-- land- und forstwirtschaftliche Schule, die nicht unter Z 1 fällt (Z 2). -/
  | sonstigeLfw
  /-- Schule für medizinische Assistenzberufe (Z 3). -/
  | medizinischeAssistenz
  /-- alle übrigen Schulen (Z 4). -/
  | uebrige
  deriving DecidableEq, Repr

/-- Die Behörden des § 13. -/
inductive Behoerde where
  | bundesministerBildung
  | landeshauptmann
  | bildungsdirektion
  deriving DecidableEq, Repr

/-- § 13 Z 1 bis 4: zuständige Behörde am Tag `stichtag`; `none` vor dem 1. Jänner 2019 (andere Behörden).

@key 10009531/art2p13 -/
def zustaendig (s : Schulart) (stichtag : Datum) : Option Behoerde :=
  if Datum.lt stichtag ⟨2019, 1, 1⟩ then none else some <|
    match s with
    | .zentrallehranstalt | .lfwBundesschule | .hoehereLfwPrivatschule | .forstfachschule => .bundesministerBildung
    | .sonstigeLfw | .medizinischeAssistenz => .landeshauptmann
    | .uebrige => .bildungsdirektion

/-- **Satz:** Für jeden Stichtag ab 2019 ist die Bildungsdirektion genau für die übrigen Schulen zuständig. -/
theorem bildungsdirektion_nur_uebrige (s : Schulart) (t : Datum) (h : Datum.lt t ⟨2019, 1, 1⟩ = false) :
    zustaendig s t = some .bildungsdirektion ↔ s = .uebrige := by
  cases s <;> simp [zustaendig, h]

/-- **Grenze beidseitig:** am 31. Dezember 2018 nicht modelliert, am 1. Jänner 2019 die neue Behörde. -/
theorem schbg_zustaendig_grenze :
    zustaendig .uebrige ⟨2018, 12, 31⟩ = none ∧ zustaendig .uebrige ⟨2019, 1, 1⟩ = some .bildungsdirektion ∧
    zustaendig .forstfachschule ⟨2019, 1, 1⟩ = some .bundesministerBildung ∧
    zustaendig .sonstigeLfw ⟨2019, 1, 1⟩ = some .landeshauptmann := by decide

example : zustaendig .uebrige ⟨2026, 9, 1⟩ = some .bildungsdirektion :=
  (bildungsdirektion_nur_uebrige .uebrige ⟨2026, 9, 1⟩ (by decide)).2 rfl

/-! ## Antrag (§ 14) -/

/-- Wie ein Antrag nach § 14 Abs 2 zu behandeln ist. -/
inductive Antragsform where
  /-- richtig eingebracht. -/
  | wirksam
  /-- für Volljährige, die andere vertreten, sagt § 14 Abs 2 nichts. -/
  | nichtGeregelt
  /-- Formgebrechen: Mängelbehebungsauftrag (§ 13 Abs 3 AVG), keine sofortige Zurückweisung. -/
  | maengelbehebung
  deriving DecidableEq, Repr

/-- Wer den Antrag einbringt. -/
inductive Einbringer where
  | schueler
  | erziehungsberechtigte
  | andere
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Ist der Schüler minderjährig, bringen die Erziehungsberechtigten den Antrag ein. Fehlt das, ist es
ein Formgebrechen (VwGH 95/10/0195, zur Berufung; **Anwendung** auf den Antrag).

@key 10009531/art2p14/abs2 -/
def antragsform (minderjaehrig : Bool) : Einbringer → Antragsform
  | .erziehungsberechtigte => if minderjaehrig then .wirksam else .nichtGeregelt
  | .schueler => if minderjaehrig then .maengelbehebung else .wirksam
  | .andere => if minderjaehrig then .maengelbehebung else .nichtGeregelt

/-- **Satz (ausgewiesen):** Ein volljähriger Schüler kann selbst einbringen; ein minderjähriger braucht die
Erziehungsberechtigten. -/
theorem antragsform_faelle :
    antragsform false .schueler = .wirksam ∧ antragsform false .erziehungsberechtigte = .nichtGeregelt ∧
    antragsform false .andere = .nichtGeregelt ∧ antragsform true .erziehungsberechtigte = .wirksam ∧
    antragsform true .schueler = .maengelbehebung ∧ antragsform true .andere = .maengelbehebung := by decide

/-- § 14 Abs 5 Satz 2: Muss ein Elternteil die Angaben zu Familie und Einkommen unterfertigen?

@key 10009531/art2p14/abs5/satz2 -/
def elternunterschriftNoetig (elterneinkommenMassgebend antragVonElternteil : Bool) : Bool :=
  elterneinkommenMassgebend && !antragVonElternteil

example : elternunterschriftNoetig true false = true := by decide
example : elternunterschriftNoetig true true = false := by decide
example : elternunterschriftNoetig false false = false := by decide

/-- Stand eines Antrags nach § 14 Abs 4. -/
inductive Antragsstand where
  /-- vollständig (auch rechtzeitig ergänzt): er ist zu erledigen. -/
  | zuErledigen
  /-- zur Ergänzung zurückgestellt, die Zeit läuft noch. -/
  | zurErgaenzung
  /-- gilt als zurückgezogen. -/
  | zurueckgezogen
  /-- hängt davon ab, ob ein Unterrichtsjahresende am Wochenende auf den Werktag rückt (**Lesart**). -/
  | offen
  deriving DecidableEq, Repr

/-- § 14 Abs 4: Stand des Antrags am Tag `heute`. `ergaenzt` ist der Tag der Ergänzung, falls eine erfolgt ist.
`none` für Unterrichtsjahre, die vor dem Jahr 2000 endeten, also vor dem 1. September 1999 begannen.

@key 10009531/art2p14/abs4 -/
def antragsstand (vollstaendig : Bool) (ergaenzt : Option Datum) (unterrichtsjahrEnde heute : Datum) :
    Option Antragsstand :=
  if Datum.lt unterrichtsjahrEnde ⟨2000, 1, 1⟩ then none
  else if vollstaendig then some .zuErledigen
  else
    let spaet := Grundlagen.Fristende.fristendeAvg33 unterrichtsjahrEnde
    match ergaenzt with
    | some d =>
      if Datum.le d unterrichtsjahrEnde then some .zuErledigen
      else if Datum.le d spaet then some .offen
      else some .zurueckgezogen
    | none =>
      if Datum.le heute unterrichtsjahrEnde then some .zurErgaenzung
      else if Datum.le heute spaet then some .offen
      else some .zurueckgezogen

/-- **Grenze beidseitig:** Das Unterrichtsjahr endet am Freitag, 2. Juli 2027. Ergänzt an diesem Tag bleibt
der Antrag anhängig, am Tag danach ist er zurückgezogen. -/
theorem ergaenzt_am_letzten_tag :
    antragsstand false (some ⟨2027, 7, 2⟩) ⟨2027, 7, 2⟩ ⟨2027, 7, 5⟩ = some .zuErledigen ∧
    antragsstand false (some ⟨2027, 7, 3⟩) ⟨2027, 7, 2⟩ ⟨2027, 7, 5⟩ = some .zurueckgezogen ∧
    antragsstand false none ⟨2027, 7, 2⟩ ⟨2027, 7, 2⟩ = some .zurErgaenzung ∧
    antragsstand false none ⟨2027, 7, 2⟩ ⟨2027, 7, 3⟩ = some .zurueckgezogen ∧
    antragsstand true none ⟨2027, 7, 2⟩ ⟨2027, 12, 1⟩ = some .zuErledigen := by decide +kernel

/-- **Wochenende:** Endet das Unterrichtsjahr am Samstag, 3. Juli 2027, ist am Montag, 5. Juli, offen, ob die
Frist mit § 33 Abs 2 AVG bis dahin läuft; am Dienstag ist der Antrag zurückgezogen. -/
theorem ergaenzt_wochenende :
    antragsstand false (some ⟨2027, 7, 5⟩) ⟨2027, 7, 3⟩ ⟨2027, 7, 9⟩ = some .offen ∧
    antragsstand false (some ⟨2027, 7, 6⟩) ⟨2027, 7, 3⟩ ⟨2027, 7, 9⟩ = some .zurueckgezogen ∧
    antragsstand false none ⟨1999, 7, 2⟩ ⟨1999, 9, 1⟩ = none := by decide +kernel

/-! ## Löschung der Daten (§ 15 Abs 8) -/

/-- § 15 Abs 8: spätester Löschtag zu einer letzten Antragstellung im Jahr `jahr`; `none`, wenn auch dieser Tag
vor dem 25. Mai 2018 läge.

@key 10009531/art2p15/abs8 -/
def loeschungSpaetestens (jahr : Nat) : Option Datum :=
  let d : Datum := ⟨jahr + 7, 7, 31⟩
  if Datum.lt d ⟨2018, 5, 25⟩ then none else some d

/-- **Beispiel:** Letzter Antrag 2026, Löschung bis 31. Juli 2033. -/
theorem loeschung_siebtes_jahr :
    loeschungSpaetestens 2026 = some ⟨2033, 7, 31⟩ ∧ loeschungSpaetestens 2011 = some ⟨2018, 7, 31⟩ ∧
    loeschungSpaetestens 2010 = none := by decide

/-! ## Entscheidung (§ 16) -/

/-- § 16 Abs 6 und 7, dieselbe Frist für die Behörde (ab Antrag) und das Verwaltungsgericht (ab Beschwerdevorlage):
drei Monate (§ 32 Abs 2 AVG: der Tag mit derselben Zahl), als Paar aus rechnerischem und nach § 33 Abs 2 AVG
verschobenem Ende; welches bei einer Höchstfrist der Behörde gilt, ist offen. `none` vor dem 1. Jänner 2014.

@key 10009531/art2p16/abs6
@key 10009531/art2p16/abs7 -/
def entscheidungsfristEnde (einlangen : Datum) : Option (Datum × Datum) :=
  if Datum.lt einlangen ⟨2014, 1, 1⟩ then none
  else
    let r := Datum.plusMonate einlangen 3
    some (r, Grundlagen.Fristende.fristendeAvg33 r)

/-- **Beispiele:** Antrag am 30. November: drei Monate später ist der letzte Februar (Klemmregel), ein Sonntag;
Antrag am 12. September 2026: Ende Samstag, 12. Dezember, verschoben 14. Dezember. -/
theorem schbg_frist_beispiele :
    entscheidungsfristEnde ⟨2026, 9, 15⟩ = some (⟨2026, 12, 15⟩, ⟨2026, 12, 15⟩) ∧
    entscheidungsfristEnde ⟨2026, 11, 30⟩ = some (⟨2027, 2, 28⟩, ⟨2027, 3, 1⟩) ∧
    entscheidungsfristEnde ⟨2026, 9, 12⟩ = some (⟨2026, 12, 12⟩, ⟨2026, 12, 14⟩) ∧
    entscheidungsfristEnde ⟨2013, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.SchBG.Verfahren
