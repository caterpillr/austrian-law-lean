import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Jagdgesetz 2000: Ersatz von Jagd- und Wildschäden (§§ 74 bis 76, 79)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (CC BY 4.0). Kärntner Jagdgesetz 2000 (Gesetzesnummer 20000013): § 74
(`LKT40020212`, ab 18. März 2025), § 75 (`LKT40020213`, ab 18. März 2025), § 76 (`LKT40004256`, ab 6. Mai 2000), § 79
(`LKT40004259`), Anlage 1 (Übergangsrecht, `LKT40020222`).

Frühere Fassungen: § 74 (`LKT40004254`) und § 75 (`LKT40004255`) galten bis 2018 und kannten weder den Ausschluss geschützter
Wildarten noch Abs 3a; die Fassungen von 2018 (`LKT40012056`, `LKT40012057`) nahmen in § 74 Abs 2 Z 1 alle ganzjährig geschonten
Arten aus.
`ersatz` gibt deshalb vor dem 18. März 2025 `none`; auch die Fristfunktionen beantworten Vorgänge davor nicht (Stichtag ist
das jeweils auslösende Datum).

Zitate:
* **§ 74 Abs 4:** „Die gesetzliche Ersatzpflicht gemäß Abs. 2 Z 1 und Abs. 3 gilt nicht“, falls Bär, Luchs, Wolf, Biber,
  Fischotter oder sonstiges ganzjährig geschontes Wild den Schaden verursacht haben, dessen Bejagung nicht zugelassen ist.
* **§ 75 Abs 3 Satz 2:** „Bei Baumschulen und Niederpflanzungen besteht ein Anspruch auf Schadenersatz nur dann, wenn die
  Anlagen durch eine mindestens 1,50 m hohe Einfriedung entsprechend geschützt sind.“
* **Anlage 1 Art VI Abs 14:** „Einfriedungen von Baumschulen und Niederpflanzungen, die vor dem in Abs. 1 festgelegten
  Zeitpunkt errichtet worden sind“, schließen den Anspruch nicht aus, wenn sie mindestens 1,20 m hoch sind.
* **§ 76 Satz 1:** „Der Anspruch auf Ersatz des Wild- und Jagdschadens erlischt, wenn der Berechtigte ihn nicht binnen
  14 Tagen, bei Wildschäden an Wald nicht innerhalb von sechs Monaten, nachdem er von dem Schaden Kenntnis erhalten hat oder
  bei Anwendung gehöriger Sorgfalt hätte erhalten können,“ anzeigt oder anmeldet.
* **§ 76 Satz 2:** „Der Jagdausübungsberechtigte oder sein Bevollmächtigter (§ 79) hat den Wild- und Jagdschaden binnen einer
  Woche nach Erhalt der Verständigung mit dem Geschädigten zu besichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 74 und 75 in der modellierten Fassung ab 18. März 2025 (LGBl Nr 21/2025, Art III Abs 1: Tag nach der Kundmachung; eine
Übergangsregel zum Schadenersatz enthält Art III nicht). Ab LGBl Nr 13/2018 galt, dass die damals geänderten §§ 74 und 75 auf
später entstandene Schäden anzuwenden sind (Art II Abs 3). Art VI Abs 14 (Novelle LGBl Nr 7/2004, in Kraft 1. Jänner 2005)
lässt ältere Einfriedungen ab 1,20 m genügen (`einfriedungVor2005`).

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Krnt 2000 §76"` und `"JagdG Krnt §74"`; Justiz 0 Treffer, VwGH 6 und 13,
LVwG 6 und 6), 25. Dezember 2026.

* **VwGH Ra 2021/03/0043, 5. Oktober 2021** (ECLI:AT:VWGH:2021:RA2021030043.L03): Die Frist des § 76 ist eine
  materiell-rechtliche, das Erlöschen betreffende Frist.
* **VwGH Ro 2014/03/0073, 24. März 2015:** Die Haftung ist, außer für Schäden an Grundstücken, auf denen die Jagd ruht,
  verschuldensunabhängig; zur damaligen Fassung zählte auch geschontes Wild. Seit 2018 (damals in Abs 2 Z 1) bzw. 2025 (§ 74 Abs 4) sagt das Gesetz anderes.

## Lesarten

* Die Frist des § 76 ist materiell-rechtlich (VwGH Ra 2021/03/0043); § 33 Abs 2 AVG ist eine Regel für Verfahrensfristen. Fällt
  ihr Ende auf Samstag, Sonntag oder Feiertag, endet sie mit dem nächsten Werktag (§ 903 ABGB, Art 5 EuFrÜb, wie im Salzburger
  Modul; beim Karfreitag offen, der 24. Dezember rückt nicht).
* Bei ruhender Jagd verweist § 75 Abs 6 auf das ABGB. `ersatz` sagt dann `nein`: nach dem Jagdgesetz ist nichts zu ersetzen;
  ob ein Anspruch nach dem ABGB besteht, ist nicht gesagt.

## Befunde

* **Ausnahmearten (`geschuetzte_arten_nie`):** Für Bär, Luchs, Wolf, Biber, Fischotter und nicht bejagbares geschontes Wild
  haftet der Jagdausübungsberechtigte nach diesem Gesetz nicht.
* **Alte Zäune (`alter_zaun_genuegt`):** Eine vor 2005 errichtete Einfriedung von 1,20 m hält den Anspruch bei Baumschulen
  aufrecht, eine neuere gleich hohe nicht.

## Nicht modelliert

* Höhe des Schadens (§ 75 Abs 1, 2 und 4), die Wildschadensverhütung (§§ 71 bis 73), die Schlichtungsstelle und ihr Verfahren
  (§§ 77, 78) und der Zuständigkeitswechsel zum Landesverwaltungsgericht.
* Der Anspruch auf Ersatz nach ABGB für Grundstücke, auf denen die Jagd ruht (§ 75 Abs 6).
* § 79 Abs 2 (die Gemeinde bestimmt den Bevollmächtigten, wenn der Jagdausübungsberechtigte ihn nicht binnen der festgesetzten
  acht Tage bekannt gibt).
* Die Fiktionen des § 74 Abs 3 über Rechtsverhältnisse bei Eigenjagd: Vereinbarungen gibt der Aufrufer in `vereinbarung` ein.
* § 75 Abs 3a Satz 2: ob Alm oder Weide darunter fällt (Wertung `almWeideAusnahme`), samt der Bedingung zum Wolf.
* § 75 Abs 5 Satz 2: das Ausmaß des Verlusts („in dem Umfang“); bei Mitverursachung gibt das Modell `offen`.
* Vorgänge vor dem 18. März 2025 (`none`), also auch die COVID-19-Fristenhemmung des Jahres 2020.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74 bis 76, 79 Kärntner Jagdgesetz 2000 | `geschuetzte_arten_nie`

namespace AustrianLawLean.KtnJG.Wildschaden

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion)

/-- Beginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2025, 3, 18⟩

/-! ## Haftung (§ 74) -/

/-- Wer den Schaden verursacht hat. -/
inductive Verursacher where
  /-- Jagdausübung: Jagdausübungsberechtigte, Jagdhilfspersonal, Jagdgäste und deren Jagdhunde. -/
  | jagd
  /-- Wild, soweit nicht in den folgenden Fällen. -/
  | wild
  /-- § 74 Abs 4 Z 1: Bär, Luchs, Wolf, Biber oder Fischotter. -/
  | baerLuchsWolfBiberOtter
  /-- § 74 Abs 4 Z 2: sonstiges ganzjährig geschontes Wild, dessen Bejagung nicht zugelassen ist. -/
  | geschontOhneBejagung
  deriving DecidableEq, Repr

/-- Was beschädigt wurde. -/
inductive Gegenstand where
  /-- Grund und Boden oder noch nicht eingebrachte Erzeugnisse, ohne die Fälle unten. -/
  | grundOderErzeugnis
  /-- § 75 Abs 3 Satz 1: Gärten, Weingärten, Alleen, einzelne junge Bäume, wertvolle Kulturen. -/
  | wertkultur
  /-- § 75 Abs 3 Satz 2: Baumschule oder Niederpflanzung. -/
  | baumschule
  /-- Haustier, Nutztier oder Fisch. -/
  | tier
  deriving DecidableEq, Repr

/-- Der Sachverhalt. -/
structure Schaden where
  /-- Wer ihn verursacht hat. -/
  verursacher : Verursacher
  /-- Beschädigter Gegenstand. -/
  gegenstand : Gegenstand
  /-- Anderweitige Vereinbarung (§ 74 Abs 1). -/
  vereinbarung : Bool
  /-- Das Grundstück gehört zum Eigenjagdgebiet selbst (nicht angeschlossen, § 74 Abs 3 Satz 1 und 2): Die Ersatzpflicht richtet
      sich nach dem Rechtsverhältnis (`eigenjagdHaftung`). -/
  eigenjagd : Bool
  /-- § 75 Abs 3a Satz 2: Almschutzgebiet oder Weide im Anwendungsbereich des Alm- und Weideschutzgesetzes, wo die
      Vorkehrungen nicht verlangt werden (die Bedingung zum Wolf ist mitentschieden). -/
  almWeideAusnahme : Wertung
  /-- § 75 Abs 5 Satz 2: Maßnahmen oder Unterlassungen des Geschädigten haben den Schaden mitverursacht. -/
  mitverursacht : Wertung
  /-- Grundstück, auf dem die Jagd ruht. -/
  jagdRuht : Bool
  /-- Alle üblichen (§ 75 Abs 3) bzw. wirtschaftlich zumutbaren (Abs 3a) Vorkehrungen getroffen. -/
  vorkehrungen : Wertung := .offen
  /-- Höhe der Einfriedung in Zentimetern, `0` ohne Einfriedung (nur bei Baumschule und Niederpflanzung). -/
  zaunCm : Nat
  /-- Die Einfriedung wurde vor dem 1. Jänner 2005 errichtet (Anlage 1 Art VI Abs 14). -/
  einfriedungVor2005 : Bool
  /-- § 75 Abs 5: Schutzmaßnahmen unwirksam gemacht, behindert oder untersagt. -/
  massnahmeVereitelt : Bool
  deriving DecidableEq, Repr

/-- § 75 Abs 3 Satz 2 samt Anlage 1 Art VI Abs 14: Mindesthöhe der Einfriedung in Zentimetern. -/
def mindestZaunCm (vor2005 : Bool) : Nat := if vor2005 then 120 else 150

/-- §§ 74 und 75: Ist der Schaden nach dem Jagdgesetz zu ersetzen? Eine Mitverursachung lässt den Anspruch nur in ihrem Umfang
    entfallen, den das Modell nicht kennt (`offen`). `none` vor dem 18. März 2025, bei anderer Vereinbarung und im
    Eigenjagdgebiet. Auf Grundstücken, auf denen die Jagd ruht, ist nach dem Jagdgesetz nichts zu ersetzen: `nein` heißt nur das,
    Ersatz nach dem ABGB bleibt (§ 74 Abs 2 Z 1: Wildschaden; § 75 Abs 6: Schaden an solchen Grundstücken). -/
def ersatz (tag : Datum) (s : Schaden) : Option Wertung :=
  if Datum.lt tag geltungsbeginn || s.vereinbarung || s.eigenjagd then none
  else
    let teil : Wertung := if s.mitverursacht == .nein then .ja else .offen
    if s.jagdRuht then some .nein
    else match s.verursacher with
    | .jagd =>
      if s.gegenstand == .tier then some .nein
      else some .ja
    | .baerLuchsWolfBiberOtter => some .nein
    | .geschontOhneBejagung => some .nein
    | .wild =>
      if s.massnahmeVereitelt then some .nein
      else some <| Wertung.und teil <| match s.gegenstand with
        | .grundOderErzeugnis => .ja
        | .wertkultur => s.vorkehrungen
        | .tier => s.vorkehrungen.oder s.almWeideAusnahme
        | .baumschule => if mindestZaunCm s.einfriedungVor2005 ≤ s.zaunCm then s.vorkehrungen else .nein

/-- § 74 Abs 3: Wer für den Wildschaden an einem Gemeindejagdgebiet haftet. -/
inductive Haftender where
  /-- Der Pächter. -/
  | paechter
  /-- Die Gemeinde (Ausübung durch Jagdverwalter). -/
  | gemeinde
  deriving DecidableEq, Repr

/-- § 74 Abs 3 letzter Satz. -/
def gemeindejagd (jagdverwalter : Bool) : Haftender := if jagdverwalter then .gemeinde else .paechter

/-- § 74 Abs 3 Satz 2, vorbehaltlich § 74 Abs 1 und 4: Bei Grundstücken des Eigenjagdgebiets selbst haftet der Jagdausübungsberechtigte ohne anderweitige
    Regelung nur, wenn er den Schaden durch unzureichenden Abschuss verschuldet hat; bei angeschlossenen Grundstücken stets
    (Satz 3). Rechtsverhältnis und Vereinbarung gibt der Aufrufer an. -/
def eigenjagdHaftung (angeschlossen : Bool) (anderesBestimmt : Option Bool) (unzureichenderAbschuss : Wertung) : Wertung :=
  if angeschlossen then .ja
  else match anderesBestimmt with
    | some b => .ofBool b
    | none => unzureichenderAbschuss

/-! ## Anmeldung (§ 76) und Bevollmächtigter (§ 79) -/

/-- Liegt `tag` in der Frist mit dem rechnerischen Ende `ende` (mit Verschiebung nach § 903 ABGB, Art 5 EuFrÜb, **Lesart**)? -/
def bis (ende tag : Datum) : Wertung :=
  (Fristfunktion.zivilrecht.ende argKalender ende.toTag).rechtzeitig tag.toTag

/-- Der frühere der Tage, an denen der Berechtigte Kenntnis hatte oder bei gehöriger Sorgfalt haben konnte. -/
def kenntnisTag (kenntnis erkennbar : Datum) : Datum := if Datum.lt erkennbar kenntnis then erkennbar else kenntnis

/-- § 76 Satz 1: Anzeige beim Jagdausübungsberechtigten oder Anmeldung bei der Gemeinde binnen 14 Tagen, bei Wildschäden an
    Wald binnen sechs Monaten. `wald`: ein **Wildschaden** an Wald; Jagdschäden auch am Wald haben 14 Tage. `none`, wenn die
    Frist vor dem 18. März 2025 begann oder die Meldung vor der Kenntnis liegt. -/
def anmeldungRechtzeitig (wald : Bool) (kenntnis erkennbar gemeldet : Datum) : Option Wertung :=
  let t := kenntnisTag kenntnis erkennbar
  if Datum.lt t geltungsbeginn || Datum.lt gemeldet kenntnis then none
  else some (bis (if wald then t.plusMonate 6 else t.plusTage 14) gemeldet)

/-- § 76 Satz 1: Ist der Anspruch nicht erloschen? Ein unverschuldetes unvorhergesehenes oder unabwendbares Ereignis muss der
    Berechtigte nachweisen. `none` wie bei `anmeldungRechtzeitig`. -/
def gewahrt (wald : Bool) (kenntnis erkennbar gemeldet : Datum) (entschuldigt : Wertung := .offen) : Option Wertung :=
  (anmeldungRechtzeitig wald kenntnis erkennbar gemeldet).map (·.oder entschuldigt)

/-- § 76 Satz 2: Besichtigung binnen einer Woche nach Erhalt der Verständigung. `none` bei Verständigung vor dem 18. März 2025
    und bei Besichtigung vor ihr. -/
def besichtigungRechtzeitig (verstaendigt besichtigt : Datum) : Option Wertung :=
  if Datum.lt verstaendigt geltungsbeginn || Datum.lt besichtigt verstaendigt then none
  else some (bis (verstaendigt.plusTage 7) besichtigt)

/-- § 79 Abs 1: Wer außerhalb der Gemeinde der Schlichtungsstelle wohnt, muss einen Bevollmächtigten mit Wohnsitz in der
    Gemeinde bestellen. -/
def bevollmaechtigterNoetig (wohnsitzInGemeinde : Bool) : Bool := !wohnsitzInGemeinde

/-! ## Sätze -/

/-- § 74 Abs 4: Für die ausgenommenen Arten besteht nie ein Ersatzanspruch nach diesem Gesetz. -/
theorem geschuetzte_arten_nie (tag : Datum) (s : Schaden)
    (h : s.verursacher = .baerLuchsWolfBiberOtter ∨ s.verursacher = .geschontOhneBejagung) (w : Wertung)
    (hw : ersatz tag s = some w) : w = .nein := by
  unfold ersatz at hw
  split at hw
  · cases hw
  · dsimp only at hw
    split at hw
    · exact (Option.some.inj hw).symm
    · rcases h with h | h <;> rw [h] at hw <;> exact (Option.some.inj hw).symm

/-- Ein rechtzeitig gemeldeter Schaden ist gewahrt, ohne dass es auf eine Entschuldigung ankommt. -/
theorem ktn_rechtzeitig_gewahrt (wald : Bool) (a b c : Datum) (e : Wertung)
    (h : anmeldungRechtzeitig wald a b c = some .ja) : gewahrt wald a b c e = some .ja := by
  unfold gewahrt
  rw [h]
  cases e <;> rfl

/-! ## Beispiele -/

/-- Verbiss an einer Wiese durch Rotwild. -/
def musterSchaden : Schaden :=
  { verursacher := .wild, gegenstand := .grundOderErzeugnis, vereinbarung := false, jagdRuht := false, zaunCm := 0,
    eigenjagd := false, almWeideAusnahme := .nein, mitverursacht := .nein,
    einfriedungVor2005 := false, massnahmeVereitelt := false }

example :
    ersatz ⟨2026, 6, 1⟩ musterSchaden = some .ja ∧
    ersatz ⟨2025, 3, 18⟩ musterSchaden = some .ja ∧
    ersatz ⟨2025, 3, 17⟩ musterSchaden = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with vereinbarung := true } = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .baerLuchsWolfBiberOtter } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .geschontOhneBejagung } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .jagd } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .jagd, gegenstand := .tier } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with verursacher := .jagd, jagdRuht := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with jagdRuht := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with jagdRuht := true, gegenstand := .tier } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with massnahmeVereitelt := true } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with eigenjagd := true } = none ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with mitverursacht := .ja } = some .offen ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .tier, vorkehrungen := .nein } = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .tier, vorkehrungen := .nein, almWeideAusnahme := .ja } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .tier } = some .offen ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .wertkultur, vorkehrungen := .ja } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .baumschule, zaunCm := 150, vorkehrungen := .ja } = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ { musterSchaden with gegenstand := .baumschule, zaunCm := 149, vorkehrungen := .ja } = some .nein := by
  decide

/-- Verbiss in einer Baumschule mit Einfriedung von `cm` Zentimetern und allen Vorkehrungen. -/
def musterBaumschule (cm : Nat) (vor2005 : Bool) : Schaden :=
  { musterSchaden with gegenstand := .baumschule, zaunCm := cm, einfriedungVor2005 := vor2005, vorkehrungen := .ja }

/-- § 75 Abs 3 und Anlage 1: 1,20 m genügen nur bei einer Einfriedung aus der Zeit vor 2005. -/
theorem alter_zaun_genuegt :
    ersatz ⟨2026, 6, 1⟩ (musterBaumschule 120 true) = some .ja ∧
    ersatz ⟨2026, 6, 1⟩ (musterBaumschule 119 true) = some .nein ∧
    ersatz ⟨2026, 6, 1⟩ (musterBaumschule 120 false) = some .nein := by
  decide

/-- Kenntnis am Montag, 1. Juni 2026: 14 Tage bis Montag, 15. Juni; sechs Monate bis Dienstag, 1. Dezember. Hätte man den
    Schaden schon am 25. Mai erkennen können, endet die kurze Frist am 8. Juni. -/
example :
    anmeldungRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some .ja ∧
    anmeldungRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = some .nein ∧
    anmeldungRechtzeitig false ⟨2026, 6, 1⟩ ⟨2026, 5, 25⟩ ⟨2026, 6, 9⟩ = some .nein ∧
    anmeldungRechtzeitig true ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ = some .ja ∧
    anmeldungRechtzeitig true ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ = some .nein ∧
    anmeldungRechtzeitig false ⟨2026, 6, 2⟩ ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ = none ∧
    anmeldungRechtzeitig false ⟨2025, 3, 17⟩ ⟨2025, 3, 17⟩ ⟨2025, 3, 18⟩ = none ∧
    gewahrt false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = some .offen ∧
    gewahrt false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ .nein = some .nein ∧
    besichtigungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = some .ja ∧
    besichtigungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ = some .nein ∧
    besichtigungRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ = none ∧
    besichtigungRechtzeitig ⟨2025, 3, 17⟩ ⟨2025, 3, 18⟩ = none := by
  decide +kernel

/-- Kenntnis am Samstag, 2. Mai 2026: 14 Tage enden rechnerisch am Samstag, 16. Mai, verschoben am Montag, 18. Mai. -/
example :
    anmeldungRechtzeitig false ⟨2026, 5, 2⟩ ⟨2026, 5, 2⟩ ⟨2026, 5, 18⟩ = some .ja ∧
    anmeldungRechtzeitig false ⟨2026, 5, 2⟩ ⟨2026, 5, 2⟩ ⟨2026, 5, 19⟩ = some .nein := by
  decide +kernel

example : gewahrt false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ .nein = some .ja :=
  ktn_rechtzeitig_gewahrt false _ _ _ _ (by decide +kernel)

example :
    gemeindejagd true = .gemeinde ∧ gemeindejagd false = .paechter ∧
    eigenjagdHaftung true none .nein = .ja ∧ eigenjagdHaftung false none .nein = .nein ∧
    eigenjagdHaftung false none .offen = .offen ∧ eigenjagdHaftung false (some true) .nein = .ja ∧
    bevollmaechtigterNoetig false = true ∧ bevollmaechtigterNoetig true = false := by
  decide

/-- Am ersten Tag der Fassung mit gleichen Daten und am letzten Tag der Besichtigungsfrist. -/
example :
    anmeldungRechtzeitig false ⟨2025, 3, 18⟩ ⟨2025, 3, 18⟩ ⟨2025, 3, 18⟩ = some .ja ∧
    besichtigungRechtzeitig ⟨2025, 3, 18⟩ ⟨2025, 3, 18⟩ = some .ja ∧
    besichtigungRechtzeitig ⟨2026, 6, 2⟩ ⟨2026, 6, 9⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.KtnJG.Wildschaden
